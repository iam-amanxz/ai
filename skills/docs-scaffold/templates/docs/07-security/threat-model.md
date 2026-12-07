---
title: "Security model and threat model"
status: draft
owner: {{OWNER}}
created: {{DATE}}
updated: {{DATE}}
---

# Security model and threat model

## Assets
<!-- What an attacker wants: customer data, credentials, money, availability. -->

## Authentication
| Concern | Decision |
|---|---|
| Method (password / magic link / OAuth / SSO) | |
| Session storage and expiry | |
| MFA | |
| Password reset | |
| API keys | |

## Authorization
See [RBAC](../02-domain/rbac.md) and [tenancy](../04-architecture/tenancy.md).

## Threats (STRIDE-lite)
| Threat | Example here | Mitigation | Tested? |
|---|---|---|---|
| Spoofing | | | |
| Tampering | | | |
| Repudiation | | | |
| Information disclosure | <!-- cross-tenant reads --> | | |
| Denial of service | | | |
| Elevation of privilege | | | |

## Secrets handling
## Dependency and supply-chain checks
