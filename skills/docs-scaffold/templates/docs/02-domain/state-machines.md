---
title: "State machines"
status: draft
owner: {{OWNER}}
created: {{DATE}}
updated: {{DATE}}
---

# State machines

<!-- Every entity with a status field belongs here. Enforce in code through one transition function; no ad-hoc status updates. -->

## <Entity>
```mermaid
stateDiagram-v2
  [*] --> Draft
  Draft --> Active: activate
  Active --> [*]
```

| From | Event / command | To | Guard | Side effects |
|---|---|---|---|---|
