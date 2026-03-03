# Integration Issue Documentation — MyCity Frontend

## When to create an issue file

Create a backend issue file when frontend behavior is blocked by backend/API problems:

- Missing endpoint or wrong route
- Unexpected `4xx/5xx` response
- Contract mismatch (missing/invalid fields)
- Auth/permission failures
- Timeout or severe latency on critical flow

## File naming

`BACKEND_ISSUE_[TYPE]_[DESCRIPTION]_[YYYYMMDD].md`

Recommended types: `AUTH`, `API`, `CONTRACT`, `PERF`, `SECURITY`, `DATA`.

## Location

`docs/backend-issues/`

## Required structure

1. Summary
2. Functional context
3. Reproduction steps
4. Observed result
5. Expected result
6. Frontend technical analysis
7. User/business impact
8. Backend expectation + priority

## Minimal template

```markdown
# BACKEND_ISSUE_[TYPE]_[DESCRIPTION]_[YYYYMMDD]

## 1) Summary
- Date:
- Author:
- Frontend module:

## 2) Functional context
- Feature:

## 3) Reproduction steps
1.
2.
3.

## 4) Observed result
- HTTP code:
- Error message:

## 5) Expected result
- Expected app behavior:

## 6) Frontend technical analysis
- Endpoint:
- Method:
- Headers:
- Body:

## 7) User/business impact
- Severity: Blocking/Major/Minor

## 8) Backend expectation + priority
- Requested fix:
- Priority: P0/P1/P2
```
