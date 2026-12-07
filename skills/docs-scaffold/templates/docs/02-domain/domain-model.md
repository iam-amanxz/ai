---
title: "Domain model"
status: draft
owner: {{OWNER}}
created: {{DATE}}
updated: {{DATE}}
---

# Domain model

<!-- The business, not the database. Read with glossary.md. Each context gets its own file in contexts/. -->

## Context map
```mermaid
flowchart LR
  Identity --> Workspace
  Workspace --> Billing
```
<!-- Replace with real contexts. Label arrows with the relationship: upstream/downstream, shared kernel, anti-corruption layer, published events. -->

| Context | Responsibility | Owns | Detail |
|---|---|---|---|
| | | | contexts/<name>.md |

## Global invariants
<!-- Rules that span contexts. Each one should have a test. -->
1.

## Cross-context flows
<!-- Which events/APIs connect contexts. Link events.md. -->
