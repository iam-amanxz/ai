---
title: "CI/CD pipeline"
status: draft
owner: {{OWNER}}
created: {{DATE}}
updated: {{DATE}}
---

# CI/CD pipeline

| Stage | Trigger | Steps | Gate | Config file |
|---|---|---|---|---|
| CI | PR | install, lint, typecheck, test | must pass | |
| Deploy staging | merge to main | | | |
| Deploy prod | | | | |

## Secrets in CI
<!-- Where stored, who can read. -->
