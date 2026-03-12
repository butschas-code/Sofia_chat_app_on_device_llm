import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/chat_conversation.dart';

const String _keyConversations = 'chat_conversations';
const int _maxConversations = 200;

/// Persists a full log of chat conversations. Newest conversations first.
class ChatConversationStorage {
  ChatConversationStorage._();

  static Future<SharedPreferences> get _prefs async =>
      SharedPreferences.getInstance();

  /// Returns all conversations, newest first.
  static Future<List<ChatConversation>> loadConversations() async {
    final prefs = await _prefs;
    final jsonStr = prefs.getString(_keyConversations);
    if (jsonStr == null || jsonStr.isEmpty) return [];
    try {
      final list = jsonDecode(jsonStr) as List<dynamic>? ?? [];
      final conversations = list
          .map((e) => ChatConversation.fromJson(e as Map<String, dynamic>))
          .toList();
      conversations.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return conversations;
    } catch (_) {
      return [];
    }
  }

  /// Saves the full list of conversations (replaces existing).
  static Future<void> _saveAll(List<ChatConversation> conversations) async {
    final prefs = await _prefs;
    final list = conversations.map((c) => c.toJson()).toList();
    await prefs.setString(_keyConversations, jsonEncode(list));
  }

  /// Adds or updates one conversation and persists. Keeps newest first; trims to [_maxConversations].
  static Future<void> addOrUpdate(ChatConversation conversation) async {
    final list = await loadConversations();
    final index = list.indexWhere((c) => c.id == conversation.id);
    if (index >= 0) {
      list[index] = conversation;
    } else {
      list.insert(0, conversation);
    }
    list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final trimmed = list.length > _maxConversations
        ? list.sublist(0, _maxConversations)
        : list;
    await _saveAll(trimmed);
  }

  /// Removes a conversation by id.
  static Future<void> delete(String id) async {
    final list = await loadConversations();
    list.removeWhere((c) => c.id == id);
    await _saveAll(list);
  }
}
