---
title: "Database migration strategy"
status: draft
owner: {{OWNER}}
created: {{DATE}}
updated: {{DATE}}
---

# Database migration strategy

## Rules
- Migrations are forward-only; rollback = a new migration.
- Expand → migrate → contract for breaking changes (add column, backfill, switch reads, drop later).
- No destructive change in the same deploy as the code that stops using it.
- Long backfills run as jobs, not in the migration.

| Concern | Decision |
|---|---|
| Tool | |
| Naming | |
| Run by | |
| Tested how | |
