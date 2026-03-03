# Code Style Guide — MyCity Flutter Frontend

## General

- Keep implementation concise and maintainable.
- Follow existing module organization and naming.
- Avoid introducing new architecture patterns unless requested.

## Naming

- Class/enum: `PascalCase`
- Variable/function: `camelCase`
- File: `snake_case.dart`

## Widget and state patterns

- Use `Provider` + `ChangeNotifier` for global state.
- Keep navigation route-based for main flows.
- Use `StatefulWidget` only for necessary local UI state.

## Reliability and UX

- Validate required input fields.
- Wrap async network operations in `try/catch`.
- Show user-friendly feedback for success/failure.

## Security

- Never put backend secrets in source code.
- Escalate backend blockers with `BACKEND_ISSUE_...` documentation.
