# Gemini Style Guide — MyCity Frontend

**Version**: 1.0

**Project**: MyCity (Flutter frontend municipal app)

## Project context

- Frontend-only mobile app for municipal services.
- Stack: Flutter, Provider, Material 3, Maps, Geolocator, HTTP.
- Architecture centered on `main.dart` routes + feature modules in `lib/`.

## Operating principles

- Read impacted files first.
- Implement minimal, scoped, production-ready code.
- Preserve existing navigation/state/UI architecture.
- Avoid unrelated refactors.

## Critical rules

### 1) Never hardcode server secrets in frontend

```dart
// ✅ CORRECT
const flutterwavePublicKey = String.fromEnvironment('FLW_PUBLIC_KEY');

// ❌ WRONG
const flutterwaveSecretKey = 'FLWSECK_TEST-...';
```

### 2) Use Provider for global state

```dart
// ✅ CORRECT
final unread = context.watch<NotificationState>().unreadCount;

// ❌ WRONG
int unread = 0;
```

### 3) Use named routes

```dart
// ✅ CORRECT
Navigator.pushNamed(context, '/services');

// ❌ WRONG
Navigator.of(context).push(MaterialPageRoute(builder: (_) => ServicePage()));
```

### 4) Keep `MainContainer` for primary sections

- Do not bypass app shell for core pages.

### 5) Validate user input and show explicit feedback

- Required fields must be validated before submit.
- Success/error feedback must be visible to user.

### 6) Handle async/network errors with `try/catch`

- Show safe user-facing messages.

### 7) Document backend blockers

- Create `BACKEND_ISSUE_[TYPE]_[DESCRIPTION]_[YYYYMMDD].md`.

### 8) Respect Material 3 design system already in project

- Reuse existing patterns and avoid arbitrary visual changes.

## Quick checklist

- [ ] 8 critical rules respected
- [ ] No secrets committed
- [ ] Navigation/state architecture preserved
- [ ] Error handling + feedback implemented
- [ ] Analyze/build check done when relevant

## Detailed references

- `.gemini/rules/integration-issue-documentation.md`
- `.gemini/rules/code-style-guide.md`
- `.gemini/rules/implementation-checklist.md`
