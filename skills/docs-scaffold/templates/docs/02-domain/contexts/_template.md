---
title: "Context: {{TITLE}}"
status: draft
owner: {{OWNER}}
created: {{DATE}}
updated: {{DATE}}
---

# Context: {{TITLE}}

## Responsibility
<!-- One paragraph. What this context decides; what it deliberately does not. -->

## Model
```mermaid
classDiagram
  class AggregateRoot {
    +id
    +command()
  }
```

## Aggregates
| Aggregate | Root entity | Contains | Consistency boundary |
|---|---|---|---|

## Entities and value objects
| Name | Kind (entity / value) | Key attributes | Notes |
|---|---|---|---|

## Invariants
<!-- Must always hold. Phrase as testable statements. -->
1.

## Commands → events
| Command | Who may call (RBAC) | Rejects when | Emits |
|---|---|---|---|

## Integrations
<!-- Upstream / downstream contexts and external systems. -->
