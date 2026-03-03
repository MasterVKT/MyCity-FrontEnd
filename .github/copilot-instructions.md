# GitHub Copilot Instructions — MyCity Frontend

## Project

- App: MyCity
- Scope: Frontend mobile municipal (Flutter)
- Stack: Flutter, Provider, Material 3, Google Maps, Geolocator, HTTP

## Agent behavior

- Read impacted files before changing code.
- Keep implementation minimal and scoped.
- Output complete runnable code only.
- Keep consistency with existing UI/navigation/state architecture.

## Critical rules

### 1) Never hardcode server secrets in client

```dart
// ✅ CORRECT
const flutterwavePublicKey = String.fromEnvironment('FLW_PUBLIC_KEY');

// ❌ WRONG
const flutterwaveSecretKey = 'FLWSECK_TEST-...';
```

### 2) Use Provider for global state

```dart
// ✅ CORRECT
final unread = context.watch<MessageState>().unreadCount;

// ❌ WRONG
int unread = 0;
```

### 3) Use named routes for app navigation

```dart
// ✅ CORRECT
Navigator.pushNamed(context, '/messages');

// ❌ WRONG
Navigator.of(context).push(MaterialPageRoute(builder: (_) => PersonalMessagesPage()));
```

### 4) Keep `MainContainer` for primary sections

- Do not bypass global app shell for core tabs/pages.

### 5) Validate input and provide explicit feedback

- Every user submit path must validate required fields and show result feedback.

### 6) Handle async/network errors

- Use `try/catch`; present safe, user-friendly messages.

### 7) Document backend integration blockers

- Create file: `BACKEND_ISSUE_[TYPE]_[DESCRIPTION]_[YYYYMMDD].md`.

### 8) Respect current design system

- Keep Material 3 theme and current visual patterns.

## Quick quality checklist

- [ ] 8 critical rules respected
- [ ] No secrets in code
- [ ] Navigation/state consistency preserved
- [ ] Error handling + UX feedback present
- [ ] Analyze/build check done when relevant

## Detailed guides (reference)

- `.github/copilot-rules/integration-issue-documentation.md`
- `.github/copilot-rules/code-style-guide.md`
- `.github/copilot-rules/implementation-checklist.md`
