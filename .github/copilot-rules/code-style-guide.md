# Code Style Guide — MyCity Frontend

## Conventions

- Keep code simple and aligned with current project style.
- Use Dart naming conventions (`PascalCase`, `camelCase`, `snake_case.dart`).
- Prefer `const` constructors where possible.

## Architecture consistency

- Keep global state in Provider/ChangeNotifier.
- Use named routes from `MaterialApp.routes`.
- Preserve `MainContainer` for core sections.

## Reliability

- Add validation in user input flows.
- Handle async errors with `try/catch`.
- Show user-friendly messages (`SnackBar`, `Dialog`).

## Security

- Never commit server secrets in frontend.
- Keep sensitive data out of logs.
