# Code Style Guide — MyCity Flutter Frontend

## Core principles

- Keep changes minimal, focused, and readable.
- Follow existing architecture and naming patterns.
- Avoid unnecessary refactors.

## Naming

- Classes/enums: `PascalCase`
- Methods/variables: `camelCase`
- Files: `snake_case.dart`

## Widgets

- Prefer `StatelessWidget` when possible.
- Keep local UI state in `StatefulWidget` only when needed.
- Extract private widgets when `build()` grows too large.
- Use `const` constructors when possible.

## Provider

- Global state via `ChangeNotifier` + `Provider`.
- `watch` for reactive reads; `read` for actions.
- Do not duplicate global state locally.

## Navigation

- Keep route map centralized in `main.dart`.
- Prefer `Navigator.pushNamed` for app flows.

## Error handling

- Wrap async calls with `try/catch`.
- Show user-safe feedback (`SnackBar`/`Dialog`).
- Use `debugPrint` for diagnostic logs.

## Security

- No server secret in frontend source.
- If backend issue blocks frontend, document it in `BACKEND_ISSUE_...` file.
