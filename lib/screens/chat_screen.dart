import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/chat_conversation.dart';
import '../services/chat_conversation_storage.dart';
import '../services/chat_service.dart';
import '../sofia_client.dart';
import '../theme/app_theme.dart';
import '../theme/home_theme.dart';
import 'sofia_call_screen.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

/// Intent used so that Enter (without Shift) sends the message.
class _SendMessageIntent extends Intent {
  const _SendMessageIntent();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<({String id, String role, String text})> _messages = [];
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _inputFocusNode = FocusNode();
  bool _loading = false;
  String? _currentConversationId;
  List<ChatConversation> _conversations = [];
  bool _conversationsLoaded = false;

  @override
  void initState() {
    super.initState();
    _inputFocusNode.addListener(_onInputFocusChange);
    _loadConversations();
  }

  Future<void> _loadConversations() async {
    final list = await ChatConversationStorage.loadConversations();
    if (mounted) setState(() { _conversations = list; _conversationsLoaded = true; });
  }

  void _onInputFocusChange() {
    if (_inputFocusNode.hasFocus) _scrollToBottom();
  }

  @override
  void dispose() {
    _inputFocusNode.removeListener(_onInputFocusChange);
    _inputFocusNode.dispose();
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String _firstUserMessageTitle() {
    for (final m in _messages) {
      if (m.role == 'user') {
        final t = m.text.trim();
        return t.length > 50 ? '${t.substring(0, 50)}…' : (t.isEmpty ? 'New chat' : t);
      }
    }
    return 'New chat';
  }

  Future<void> _persistCurrentConversation() async {
    const loadingId = 'loading';
    final messageList = _messages
        .where((m) => m.id != loadingId)
        .map((m) => ChatMessage(id: m.id, role: m.role, text: m.text))
        .toList();
    if (messageList.isEmpty) return;

    final title = _firstUserMessageTitle();
    final now = DateTime.now();
    String id = _currentConversationId ?? 'conv_${now.millisecondsSinceEpoch}';
    if (_currentConversationId == null) {
      if (mounted) setState(() => _currentConversationId = id);
    }
    DateTime createdAt = now;
    final existingIndex = _conversations.indexWhere((c) => c.id == id);
    if (existingIndex >= 0) createdAt = _conversations[existingIndex].createdAt;
    final conversation = ChatConversation(
      id: id,
      title: title,
      messages: messageList,
      createdAt: createdAt,
    );
    await ChatConversationStorage.addOrUpdate(conversation);
    await _loadConversations();
  }

  Future<void> _sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty || _loading) return;

    final userMessage = (
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      role: 'user',
      text: text,
    );

    setState(() {
      _messages.add(userMessage);
      _controller.clear();
      _loading = true;
    });
    _scrollToBottom();
    _persistCurrentConversation(); // save so we have a log even before assistant replies

    const loadingId = 'loading';
    setState(() {
      _messages.add((id: loadingId, role: 'assistant', text: '…'));
    });
    _scrollToBottom();

    try {
      final messagesForApi = _messages
          .where((m) => m.id != loadingId)
          .map((m) => (role: m.role, text: m.text))
          .toList();

      final reply =
          await ChatService.instance.sendMessage(messages: messagesForApi);

      if (!mounted) return;
      setState(() {
        _messages.removeWhere((m) => m.id == loadingId);
        _messages.add((
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          role: 'assistant',
          text: reply.isEmpty ? 'No response.' : reply,
        ));
        _loading = false;
      });
      _scrollToBottom();
      await _persistCurrentConversation();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _messages.removeWhere((m) => m.id == loadingId);
        _messages.add((
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          role: 'assistant',
          text: 'Error: ${e.toString().replaceAll(RegExp(r'^Exception:?\s*'), '')}',
        ));
        _loading = false;
      });
      _scrollToBottom();
      await _persistCurrentConversation();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to get reply: $e'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  void _openSofiaVoiceCall() {
    if (kIsWeb) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Voice call is available in the HeyBotti app on your phone. '
            'On the web you can use S.O.F.I.A. at sofia.heybotti.com',
          ),
        ),
      );
      return;
    }
    final navigator = Navigator.of(context);
    navigator.push<void>(
      PageRouteBuilder<void>(
        opaque: false,
        barrierColor: Colors.transparent,
        pageBuilder: (context, _, __) => SofiaCallScreen(
          floatingOverlay: true,
          onEnd: () => navigator.maybePop(),
        ),
      ),
    );
  }

  void _openConversationsMenu() async {
    await _loadConversations();
    if (!mounted) return;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _ConversationsSheet(
        conversations: _conversations,
        conversationsLoaded: _conversationsLoaded,
        onSelectNew: () {
          Navigator.of(context).pop();
          setState(() {
            _currentConversationId = null;
            _messages.clear();
          });
        },
        onSelectConversation: (ChatConversation c) {
          Navigator.of(context).pop();
          setState(() {
            _currentConversationId = c.id;
            _messages.clear();
            for (final m in c.messages) {
              _messages.add((id: m.id, role: m.role, text: m.text));
            }
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: HomeColors.background,
        gradient: RadialGradient(
          center: Alignment(0, -0.8),
          radius: 1.4,
          colors: [
            HomeColors.radialGradientTop,
            Color(0x080F2A4A),
            Colors.transparent,
          ],
          stops: [0.0, 0.4, 1.0],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          foregroundColor: HomeColors.textPrimary,
          title: const Text(
            'S.O.F.I.A.',
            style: TextStyle(
              color: HomeColors.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          actions: [
            IconButton(
              onPressed: _openConversationsMenu,
              icon: const Icon(Icons.menu, size: 24),
              tooltip: 'Previous conversations',
              style: IconButton.styleFrom(foregroundColor: HomeColors.textPrimary),
            ),
            Padding(
              padding: const EdgeInsets.only(right: HomeSpacing.screenPadding),
              child: IconButton(
                onPressed: _openSofiaVoiceCall,
                style: IconButton.styleFrom(
                  backgroundColor: HomeColors.glassCard,
                  foregroundColor: HomeColors.tealBright,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(HomeSpacing.radiusButton),
                  ),
                ),
                icon: const Icon(Icons.call, size: 24),
                tooltip: 'Call S.O.F.I.A.',
              ),
            ),
          ],
        ),
        body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: _messages.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.chat_bubble_outline,
                            size: 48,
                            color: HomeColors.textMuted,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Type a message below to begin.',
                            style: TextStyle(
                              color: HomeColors.textSecondary,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.fromLTRB(
                        HomeSpacing.screenPadding,
                        16,
                        HomeSpacing.screenPadding,
                        24,
                      ),
                      itemCount: _messages.length,
                      itemBuilder: (context, index) {
                        final m = _messages[index];
                        final isUser = m.role == 'user';

                        return Align(
                          alignment: isUser
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: isUser
                                  ? HomeColors.tealBright.withOpacity(0.9)
                                  : HomeColors.glassCard,
                              borderRadius: BorderRadius.only(
                                topLeft: const Radius.circular(18),
                                topRight: const Radius.circular(18),
                                bottomLeft: Radius.circular(isUser ? 18 : 6),
                                bottomRight: Radius.circular(isUser ? 6 : 18),
                              ),
                              boxShadow: isUser
                                  ? [
                                      BoxShadow(
                                        color: HomeColors.tealBright.withOpacity(0.2),
                                        blurRadius: 12,
                                        offset: const Offset(0, 4),
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Text(
                              m.text,
                              style: TextStyle(
                                color: isUser
                                    ? HomeColors.buttonText
                                    : HomeColors.textPrimary,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),

            // Input bar — glass style, no hard border
            Container(
              padding: const EdgeInsets.fromLTRB(
                HomeSpacing.screenPadding,
                12,
                HomeSpacing.screenPadding,
                12,
              ),
              decoration: BoxDecoration(
                color: HomeColors.background.withOpacity(0.6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 12,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                left: false,
                right: false,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Shortcuts(
                        shortcuts: const {
                          SingleActivator(LogicalKeyboardKey.enter): _SendMessageIntent(),
                        },
                        child: Actions(
                          actions: {
                            _SendMessageIntent: CallbackAction<_SendMessageIntent>(
                              onInvoke: (_) {
                                _sendMessage();
                                return KeyEventResult.handled;
                              },
                            ),
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: HomeColors.glassCard,
                              borderRadius: BorderRadius.circular(HomeSpacing.radiusButton),
                              boxShadow: [
                                BoxShadow(
                                  color: HomeColors.tealGlow.withOpacity(0.08),
                                  blurRadius: 12,
                                ),
                              ],
                            ),
                            child: TextField(
                              controller: _controller,
                              focusNode: _inputFocusNode,
                              textInputAction: TextInputAction.send,
                              spellCheckConfiguration:
                                  const SpellCheckConfiguration.disabled(),
                              enableSuggestions: false,
                              autocorrect: false,
                              decoration: InputDecoration(
                                hintText: 'Type your message…',
                                hintStyle: const TextStyle(
                                    color: HomeColors.textMuted),
                                filled: true,
                                fillColor: Colors.transparent,
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 14),
                              ),
                              style: const TextStyle(
                                  color: HomeColors.textPrimary),
                              maxLines: 4,
                              minLines: 1,
                              onSubmitted: (_) => _sendMessage(),
                              enabled: !_loading,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Material(
                      color: Colors.transparent,
                      child: IconButton(
                        onPressed: _loading ? null : _sendMessage,
                        style: IconButton.styleFrom(
                          minimumSize: const Size(48, 48),
                          foregroundColor: HomeColors.tealBright,
                          disabledForegroundColor: HomeColors.textMuted,
                        ),
                        icon: const Icon(Icons.arrow_upward, size: 24),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
    );
  }
}

/// Bottom sheet listing previous conversations and option to start a new one.
class _ConversationsSheet extends StatelessWidget {
  const _ConversationsSheet({
    required this.conversations,
    required this.conversationsLoaded,
    required this.onSelectNew,
    required this.onSelectConversation,
  });

  final List<ChatConversation> conversations;
  final bool conversationsLoaded;
  final VoidCallback onSelectNew;
  final void Function(ChatConversation) onSelectConversation;

  static String _formatDate(DateTime d) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final convDay = DateTime(d.year, d.month, d.day);
    if (convDay == today) {
      return 'Today ${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
    }
    final yesterday = today.subtract(const Duration(days: 1));
    if (convDay == yesterday) {
      return 'Yesterday ${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
    }
    return '${d.day}/${d.month}/${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: HomeColors.floatingNavBg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 24,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: HomeColors.textMuted,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Conversations',
                style: TextStyle(
                  color: HomeColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.add_circle_outline, color: HomeColors.tealBright),
              title: const Text('New conversation', style: TextStyle(color: HomeColors.tealBright)),
              onTap: onSelectNew,
            ),
            Divider(height: 1, color: HomeColors.textMuted.withOpacity(0.3)),
            Flexible(
              child: conversationsLoaded
                  ? (conversations.isEmpty
                      ? Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            'No previous conversations.',
                            style: TextStyle(color: HomeColors.textSecondary),
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          itemCount: conversations.length,
                          itemBuilder: (context, index) {
                            final c = conversations[index];
                            return ListTile(
                              leading: Icon(
                                Icons.chat_bubble_outline,
                                color: HomeColors.textSecondary,
                                size: 22,
                              ),
                              title: Text(
                                c.title,
                                style: const TextStyle(color: HomeColors.textPrimary),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              subtitle: Text(
                                _formatDate(c.createdAt),
                                style: TextStyle(
                                  color: HomeColors.textSecondary,
                                  fontSize: 12,
                                ),
                              ),
                              onTap: () => onSelectConversation(c),
                            );
                          },
                        ))
                  : const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(
                        child: CircularProgressIndicator(color: HomeColors.tealBright),
                      ),
                    ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

/// S.O.F.I.A. voice call sheet — design aligned with sofia.heybotti.com (dark + teal).
class _SofiaVoiceCallSheet extends StatefulWidget {
  const _SofiaVoiceCallSheet({required this.onClose});

  final VoidCallback onClose;

  @override
  State<_SofiaVoiceCallSheet> createState() => _SofiaVoiceCallSheetState();
}

class _SofiaVoiceCallSheetState extends State<_SofiaVoiceCallSheet> {
  bool _checking = false;
  String? _statusMessage;

  Future<void> _startCall() async {
    // gRPC (SecurityContext) is not supported in the browser — only on iOS/Android.
    if (kIsWeb) {
      setState(() {
        _statusMessage = 'Voice call is available in the HeyBotti app on your '
            'phone. On the web you can use S.O.F.I.A. at sofia.heybotti.com';
      });
      return;
    }
    setState(() {
      _checking = true;
      _statusMessage = null;
    });
    final client = SofiaClient();
    try {
      client.connect();
      final response = await client.checkAvailability(clientIp: '');
      if (!mounted) return;
      if (response.available && response.allowed) {
        await client.disconnect();
        if (!mounted) return;
        final navigator = Navigator.of(context);
        navigator.pop(); // close sheet
        if (!mounted) return;
        await navigator.push<void>(
          MaterialPageRoute(
            builder: (_) => SofiaCallScreen(
              onEnd: () => navigator.pop(),
            ),
          ),
        );
        return;
      }
      setState(() {
        _checking = false;
        _statusMessage = response.serverOverloaded
            ? 'Server busy. Try again later.'
            : 'Not available right now.';
      });
      await client.disconnect();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _checking = false;
        _statusMessage = _sofiaErrorMessage(e);
      });
    }
  }

  /// User-friendly message for S.O.F.I.A. connection errors (e.g. 502 = server-side).
  static String _sofiaErrorMessage(Object e) {
    final s = e.toString();
    if (s.contains('502')) {
      return 'S.O.F.I.A. server is temporarily unavailable (502). '
          'Please try again in a moment. If it persists, the server team needs to check '
          'sofia.heybotti.com and the gRPC backend.';
    }
    if (s.contains('503') || s.contains('unavailable')) {
      return 'S.O.F.I.A. is temporarily unavailable. Try again later.';
    }
    if (s.contains('connection refused') || s.contains('Failed host lookup')) {
      return 'Cannot reach S.O.F.I.A. Check your internet connection.';
    }
    if (s.contains('timeout') || s.contains('Timeout')) {
      return 'Connection to S.O.F.I.A. timed out. Try again.';
    }
    return 'Could not reach S.O.F.I.A.: ${e.toString()}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: HomeColors.floatingNavBg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 24,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: HomeColors.textMuted,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 24),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/images/heybotti_app_icon.png',
                  width: 64,
                  height: 64,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'S.O.F.I.A.',
                style: TextStyle(
                  color: HomeColors.textPrimary,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Voice call',
                style: TextStyle(
                  color: HomeColors.textSecondary,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 32),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: _checking ? null : _startCall,
                  borderRadius: BorderRadius.circular(56),
                  child: Container(
                    width: 112,
                    height: 112,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: HomeColors.tealBright.withOpacity(0.2),
                      boxShadow: [
                        BoxShadow(
                          color: HomeColors.tealBright.withOpacity(0.3),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: _checking
                        ? const Padding(
                            padding: EdgeInsets.all(28),
                            child: CircularProgressIndicator(
                              color: HomeColors.tealBright,
                              strokeWidth: 3,
                            ),
                          )
                        : const Icon(
                            Icons.call,
                            size: 48,
                            color: HomeColors.tealBright,
                          ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                _checking ? 'Checking…' : 'Tap to call',
                style: TextStyle(
                  color: HomeColors.textSecondary,
                  fontSize: 14,
                ),
              ),
              if (_statusMessage != null) ...[
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: HomeColors.glassCard,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    _statusMessage!,
                    style: const TextStyle(
                      color: HomeColors.textPrimary,
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
              const SizedBox(height: 24),
              TextButton(
                onPressed: widget.onClose,
                child: const Text('Close', style: TextStyle(color: HomeColors.tealBright)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
