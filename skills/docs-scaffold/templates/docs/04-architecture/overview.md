---
title: "Architecture overview"
status: draft
owner: {{OWNER}}
created: {{DATE}}
updated: {{DATE}}
---

# Architecture overview (C4)

## 1. System context
<!-- {{PROJECT}}, its users, and the external systems it talks to. -->
```mermaid
flowchart LR
  User((User)) --> App[{{PROJECT}}]
  App --> Ext[(External service)]
```

## 2. Containers
<!-- Deployable units: web app, API, worker, database, queue, cache. Tech + responsibility. -->
| Container | Tech | Responsibility | Talks to |
|---|---|---|---|

## 3. Components
<!-- Only for containers where it helps. Map to bounded contexts in 02-domain/. -->

## Key flows
<!-- Sequence diagrams for the 2–3 flows that matter most (signup, payment, core job). -->

## Key decisions
<!-- Links to ADRs. -->
