# Heybotti Flutter App — Performance & Analysis Report

**Date:** February 2025  
**Scope:** Full codebase analysis, static analysis, performance and architecture review.

---

## 1. Executive Summary

| Category            | Status   | Notes                                      |
|---------------------|----------|--------------------------------------------|
| Static analysis     | 57 issues| 1 error, 2 warnings, 54 info (fixable)      |
| Architecture        | Caution  | Routing and AuthService usage inconsistent |
| Runtime performance | Good     | ListView.builder, disposal; some hotspots  |
| Asset / bundle      | Good     | Few assets; one deprecated API in theme   |
| Tests               | Broken   | Widget test references non-existent MyApp  |

**Priority fixes:** Wire GoRouter (or remove `context.go`), use single AuthService from Provider, fix test, then clean analyzer info/warnings.

---

## 2. Static Analysis (flutter analyze)

**Total: 57 issues** (1 error, 2 warnings, 54 info)

### 2.1 Error (must fix)

| File                | Issue |
|---------------------|--------|
| `test/widget_test.dart:16` | `The name 'MyApp' isn't a class` — test uses `MyApp()` but app exposes `HeybottiApp`. Counter assertions also don’t match the app. |

**Fix:** Point the test at `HeybottiApp` (wrapped with `Provider`/`MaterialApp` as in `main.dart`) and assert on real UI (e.g. AuthGate / login), or replace with a minimal smoke test.

### 2.2 Warnings

| File                | Issue |
|---------------------|--------|
| `lib/app_router.dart:1` | Unused import: `package:flutter/material.dart`. |
| `lib/services/chat_service.dart:17` | Dead null-aware: left operand can’t be null, so `?? ...` never runs (e.g. `x ?? y` when `x` is non-nullable). |

**Fix:** Remove the unused import; simplify the null-coalescing chain in `ChatResponse.fromJson` so the right-hand side can be reached when intended.

### 2.3 Info (performance / style)

- **prefer_const_constructors / prefer_const_literals_to_create_immutables**  
  Many widgets/lists could be `const`. Adding `const` reduces rebuild cost and keeps the tree more stable.  
  **Files:** auth_gate, chat_screen, dashboard_screen, home_screen, login_screen, settings_screen, welcome_screen, workflows_screen, theme/app_theme, shell.

- **deprecated_member_use: `withOpacity`**  
  `Color.withOpacity()` is deprecated; use `Color.withValues(alpha: ...)` (or equivalent) to avoid precision loss.  
  **Files:** chat_screen, dashboard_screen, home_screen, login_screen, app_shell, theme/app_theme, main_shell.

**Recommendation:** Fix the error and warnings first, then run `dart fix --apply` and address remaining lints (e.g. add `const`, replace `withOpacity`).

---

## 3. Architecture & Correctness

### 3.1 Routing (critical)

- **Current:** `main.dart` uses `MaterialApp(home: const AuthGate())`. There is no `MaterialApp.router` and no `GoRouter` (or `appRouter`) in the widget tree.
- **Usage:** `AppShell` and `HomeScreen` call `context.go('/home')`, `context.go('/chat')`, `context.go('/dashboard')`. These require a `GoRouter` ancestor; otherwise they throw at runtime.
- **Conclusion:** Either:
  - **Intended:** Use declarative routing: switch to `MaterialApp.router(routerConfig: appRouter)` and move auth + shell logic into router redirects/builders, or
  - **Not intended:** Remove `go_router` and use `Navigator.pushNamed` / custom tab state only.

**Recommendation:** Decide on a single routing model and wire it in `main.dart` (e.g. `MaterialApp.router(routerConfig: appRouter)` and adapt `AuthGate`/`AppShell` to the router).

### 3.2 AuthService usage

- **Provider:** `main.dart` registers a single `AuthService` with `ChangeNotifierProvider(create: (_) => AuthService(), ...)`.
- **HomeScreen:** Uses `AuthService().currentUser?.email` and `AuthService().signOut()`. Each `AuthService()` is a **new instance**, not the one provided. So:
  - Email shown may be wrong (new instance has no guarantee of same state).
  - `signOut()` on a new instance signs out Firebase but does not notify the Provider’s instance, so the UI may not update as expected.
- **Others:** Login, Dashboard, Settings use `context.read<AuthService>()` correctly for sign-in/sign-out.

**Recommendation:** In `HomeScreen` (and anywhere else that needs auth), use the provided instance: `context.read<AuthService>().currentUser?.email` and `context.read<AuthService>().signOut()`. Ensure `HomeScreen` is under the same `ChangeNotifierProvider` that provides `AuthService`.

### 3.3 API clients

- **ApiClient** (services): Points at a VPS base URL (`ApiClientPlatform.baseUrl`). Used by `ChatService` for `/chat`.
- **ApiService** (services): Same-origin (empty base URL), `POST /chat`, JSON, no hardcoded keys. Not used by `ChatService` yet.
- **Risk:** Two ways to call “chat” (VPS vs same-origin). With Firebase Hosting rewrite to a Cloud Function, same-origin + `ApiService` is the intended pattern; `ChatService` still uses `ApiClient` and thus the VPS URL.

**Recommendation:** Align chat with hosting/security: have `ChatService` use `ApiService` (same-origin) so all traffic goes through Firebase Hosting → Cloud Function → backend. Deprecate or remove direct VPS usage from the app.

---

## 4. Performance

### 4.1 What’s in good shape

- **Chat list:** Uses `ListView.builder` and a single `ScrollController`. No unbounded in-memory list of widgets; only visible items are built.
- **Disposal:** Chat screen disposes `TextEditingController`, `ScrollController`, and `FocusNode` in `dispose()`.
- **Keyboard:** `resizeToAvoidBottomInset: true` and scroll-to-bottom on send/focus; layout is keyboard-safe.
- **Tab transitions:** `AnimatedSwitcher` with 240 ms and keyed by path; no animation on first load. Reasonable for 3 tabs.
- **Theme:** Single `ThemeData` (app theme), no per-screen theme override. Design tokens (colors, radius, spacing) are centralized.

### 4.2 BackdropFilter (glass blur)

- **Usage:** Bottom nav (app_shell), glass cards (home_screen), login input containers (login_screen). Blur sigma up to 20.
- **Cost:** `BackdropFilter` is GPU-heavy; large sigma and large clipped area increase cost. Most impactful on low-end devices and web.
- **Recommendation:** Keep blur where it matters (e.g. nav bar); consider reducing sigma (e.g. 12–16) or simplifying glass on list/cards. Optionally reduce blur on web only via `kIsWeb`.

### 4.3 Images

- **Current:** `Image.asset('assets/images/heybotti_logo_round.png')` with fixed width/height (e.g. 40, 100). No `cacheWidth`/`cacheHeight`.
- **Effect:** Flutter may decode at full resolution; for small display size this wastes memory and decode time.
- **Recommendation:** Use `cacheWidth`/`cacheHeight` (e.g. 80 and 160 for 40 and 100 logical pixels with device pixel ratio 2) to reduce decode and memory.

### 4.4 Rebuilds

- **AuthGate:** `StreamBuilder<User?>` rebuilds on every auth state change; scope is appropriate.
- **HomeScreen:** Stateless; rebuilds when parent rebuilds. No obvious over-rebuild.
- **ChatScreen:** Stateful; `setState` only on message send/error and loading. List is built in one place; no per-message `setState`.
- **Provider:** Single `AuthService`; only screens that `context.read`/`context.watch` will rebuild on `notifyListeners`. Settings uses `watch`, so it’s correct; HomeScreen bypasses Provider (see above).

### 4.5 Build size / dependencies

- **Dependencies:** flutter, firebase_core, firebase_auth, google_sign_in, go_router, provider, shared_preferences, dio, native_dio_adapter. No obvious heavy UI or analytics bloat.
- **Assets:** Two PNGs declared; no asset-heavy bundles. Unused assets (e.g. Login.png, .psd) can be removed from the repo or from `assets` to avoid packaging.

---

## 5. Security & Configuration

- **Firebase:** Options loaded from `firebase_options.dart` (platform-specific). No API keys in repo from the analyzed files.
- **ApiService:** No hardcoded keys; same-origin only. Good for web.
- **ApiClientPlatform:** Contains a literal VPS host/port. Prefer environment/config or build-time substitution so the app doesn’t ship a fixed backend URL.

---

## 6. Test & Quality

- **Widget test:** References `MyApp` and counter UI that don’t exist. Fails analyzer and would fail at runtime.
- **Coverage:** No other tests found. Chat, auth, and API layers are good candidates for unit/widget tests once routing and AuthService are fixed.

---

## 7. Actionable Checklist

| Priority | Action |
|----------|--------|
| P0      | Fix routing: use `MaterialApp.router(routerConfig: appRouter)` and adapt auth/shell, or remove `go_router` and use Navigator only. |
| P0      | Use single AuthService: in HomeScreen (and elsewhere) use `context.read<AuthService>()` for `currentUser` and `signOut()`. |
| P0      | Fix test: use `HeybottiApp` (with necessary providers) and assert on real screens or replace with a minimal smoke test. |
| P1      | Remove unused import in `app_router.dart` and fix dead null-aware in `chat_service.dart`. |
| P1      | Run `dart fix --apply` and add `const` where suggested; replace `withOpacity` with `withValues(alpha: ...)`. |
| P2      | Add `cacheWidth`/`cacheHeight` to `Image.asset` for logo assets. |
| P2      | Consider reducing BackdropFilter sigma or disabling on web for lower-end devices. |
| P2      | Align ChatService with ApiService (same-origin) and Firebase Hosting rewrite; remove or isolate direct VPS URL. |
| P3      | Remove or exclude unused assets (e.g. Login.png, .psd) from build. |
| P3      | Add unit/widget tests for auth, chat send flow, and API error handling. |

---

## 8. Summary

The app has a clear structure (auth gate, shell, themed screens) and uses list and controller lifecycle correctly. The main risks are **routing** (GoRouter not wired in `main.dart`) and **AuthService** usage (new instance on HomeScreen). Addressing those plus the analyzer error and warnings will stabilize behavior and build quality. Applying the analyzer info (const, deprecated APIs) and the performance tweaks above will keep the app in good shape as it grows.
