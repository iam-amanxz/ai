---
title: "Release process"
status: draft
owner: {{OWNER}}
created: {{DATE}}
updated: {{DATE}}
---

# Release process

| Concern | Decision |
|---|---|
| Branching | <!-- trunk / GitHub flow --> |
| Versioning | <!-- semver / calver / none (continuous) --> |
| Environments | <!-- dev → staging → prod --> |
| Who can deploy | |
| Release notes | CHANGELOG.md, written for users |

## Checklist
- [ ] Tests green
- [ ] Migrations backward-compatible (see migrations.md)
- [ ] Feature flags set
- [ ] CHANGELOG updated
- [ ] Deploy (runbook: 06-operations/runbooks/deploy-and-rollback.md)
- [ ] Smoke check
