# Backend Integration Issue Documentation — MyCity Frontend

## Trigger conditions

Create issue documentation when frontend is blocked by backend/API behavior:

- Missing endpoint
- Unexpected `4xx/5xx`
- API contract mismatch
- Auth/permission failure
- Timeout/unavailability in critical flow

## Required filename

`BACKEND_ISSUE_[TYPE]_[DESCRIPTION]_[YYYYMMDD].md`

## Required sections

1. Summary
2. Functional context
3. Reproduction steps
4. Observed result
5. Expected result
6. Frontend technical analysis
7. User/business impact
8. Backend expectation and priority

## Recommended location

`docs/backend-issues/`
