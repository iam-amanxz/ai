---
title: "Data model"
status: draft
owner: {{OWNER}}
created: {{DATE}}
updated: {{DATE}}
---

# Data model

<!-- Storage view of 02-domain/. Tables, keys, ownership. Derived from schema/migrations; keep in sync. -->

## ERD
```mermaid
erDiagram
  TENANT ||--o{ USER : has
```

## Tables
| Table | Owning context | Purpose | Tenant-scoped? | Soft delete? | PII? |
|---|---|---|---|---|---|

## Conventions
<!-- IDs (uuid/ulid/int), timestamps, naming, soft delete, audit columns, money as integer minor units. -->

## Indexes and constraints that encode rules
<!-- Unique constraints, check constraints, FKs that enforce invariants. -->
