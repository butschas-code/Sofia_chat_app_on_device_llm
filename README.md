# HeyBotti Business Assistant (Flutter)

Flutter app for HeyBotti Business Assistant: Supabase Auth, HTTP chat (LLM), and S.O.F.I.A. 2.0 voice (gRPC VoiceService — CheckAvailability, StartCall). No Supabase anon key for S.O.F.I.A.

## Prerequisites

- **Flutter SDK** 3.22+ ([flutter.dev](https://flutter.dev))
- **Supabase project** (backend and auth)

## Setup

### 1. Install dependencies

```bash
flutter pub get
```

### 2. Configure Supabase

Auth and backend use Supabase. Set your project URL and anon key:

**Option A – Dart define (recommended for CI / no secrets in repo)**

```bash
flutter run --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co --dart-define=SUPABASE_ANON_KEY=your_anon_key
```

**Option B – Edit config**

In `lib/supabase_config.dart`, set the `defaultValue` for `supabaseUrl` and `supabaseAnonKey` (get them from Supabase Dashboard → Settings → API). Do not commit real keys if the repo is public.

### 3. Run the app

```bash
flutter run
```

Select a device or simulator. Use **Login** / **Create account** with email and password (Supabase Auth).

## Production build

### Android

Login requires a valid Supabase anon key. Build with:

```bash
flutter build apk --release --dart-define=SUPABASE_ANON_KEY=your_supabase_anon_key
# or for App Bundle (Play Store):
flutter build appbundle --release --dart-define=SUPABASE_ANON_KEY=your_supabase_anon_key
```

Without `SUPABASE_ANON_KEY`, the app shows "invalid api key" / "Login is not configured" on the login screen. Get the key from Supabase Dashboard → Settings → API.

### iOS

```bash
flutter build ios --release
```

Then open `ios/Runner.xcworkspace` in Xcode and archive for TestFlight or App Store.

### Web

```bash
flutter build web
```

## Project structure

```
lib/
├── main.dart              # Entry, Supabase init, MaterialApp
├── auth_gate.dart         # Auth state → Login or AppShell
├── supabase_config.dart   # Supabase URL and anon key
├── sofia_client.dart      # S.O.F.I.A. 2.0 gRPC VoiceService (no auth)
├── theme/
│   └── app_theme.dart
├── services/
│   ├── auth_service.dart  # Supabase Auth (sign in, sign up, sign out, JWT)
│   ├── chat_service.dart  # HTTP chat to CHAT_BASE_URL/chat
│   └── api_client*.dart  # HTTP client for API
├── generated/             # Dart code from proto (see scripts/generate_proto.sh)
└── screens/
    ├── login_screen.dart
    ├── chat_screen.dart
    ├── dashboard_screen.dart
    ├── settings_screen.dart
    └── ...
```

## Regenerating gRPC code (S.O.F.I.A. 2.0)

Proto: `lib/proto/sofia.proto` (VoiceService: StartCall, CheckAvailability). After editing:

```bash
# Install once: brew install protobuf && dart pub global activate protoc_plugin
./scripts/generate_proto.sh
```

## Troubleshooting

- **App won’t start / auth errors**: Ensure `SUPABASE_ANON_KEY` is set (dart-define or in `supabase_config.dart`) and matches your Supabase project.
- **Chat not replying**: Chat uses HTTP to CHAT_BASE_URL/chat (see web/config.json). S.O.F.I.A. voice uses gRPC (sofia_client.dart) with no auth.
- **Invalid login credentials**: Use a user created in Supabase (Dashboard → Authentication → Users) or sign up via the app.
