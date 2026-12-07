---
title: "Testing strategy"
status: draft
owner: {{OWNER}}
created: {{DATE}}
updated: {{DATE}}
---

# Testing strategy

| Level | What it covers | Tooling | Runs when |
|---|---|---|---|
| Unit | Domain invariants, business rules | | every commit |
| Integration | DB, API handlers, RBAC matrix | | every commit |
| E2E | Use-case main + key alternate flows | | PR / nightly |
| Contract | API / webhook payloads | | |

## Rules
- Every invariant in `02-domain/` has a test.
- Acceptance criteria (Given/When/Then) map to test names.
- Tenant isolation and RBAC have dedicated tests.

## Deliberately not tested
<!-- And why. -->
