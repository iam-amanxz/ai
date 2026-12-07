---
title: "Multi-tenancy model"
status: draft
owner: {{OWNER}}
created: {{DATE}}
updated: {{DATE}}
---

# Multi-tenancy model

| Concern | Decision | ADR |
|---|---|---|
| Isolation (shared DB + tenant_id / schema / DB per tenant) | | |
| Enforcement point (query layer / RLS / middleware) | | |
| Tenant resolution (subdomain / header / token) | | |
| Cross-tenant users | | |
| Noisy-neighbour limits | | |
| Tenant data export / deletion | | |

## Isolation tests
<!-- How we prove tenant A cannot read tenant B. -->
