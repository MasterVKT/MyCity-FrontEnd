# Integration Issue Documentation Guide — MyCity Frontend

## Purpose

When frontend functionality is blocked by backend/API behavior, create a structured issue file to support fast cross-team resolution.

## Create issue when

- Endpoint is missing or changed unexpectedly
- API returns blocking `4xx/5xx`
- Request/response contract is broken
- Authentication/authorization fails unexpectedly
- Timeouts or unavailability affect critical paths

## Filename format

`BACKEND_ISSUE_[TYPE]_[DESCRIPTION]_[YYYYMMDD].md`

## Required sections

1. Summary
2. Functional context
3. Reproduction steps
4. Observed result
5. Expected result
6. Frontend technical analysis
7. User/business impact
8. Backend request and priority

## Recommended folder

`docs/backend-issues/`
