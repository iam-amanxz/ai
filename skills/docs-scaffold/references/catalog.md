# Document catalog

Every document the skill can scaffold, its tier, and why it exists. Tiers are
cumulative: `launch` includes `core`, and `full` includes both. Paths are relative to `docs/`
unless marked root. `templates/manifest.tsv` is the machine-readable source of truth;
keep this file in sync with it.

## Root

| Doc | Tier | Why |
|---|---|---|
| `CLAUDE.md` (root) | core | Entry point for agents and future-you: commands, layout, rules, links into docs |
| `README.md` (root) | core | Five-minute quick start |
| `CHANGELOG.md` (root) | launch | User-facing history; builds trust and doubles as marketing |
| `README.md` | core | Docs index (auto-generated table between markers) plus the status vocabulary |

## 00 Strategy: why it exists

| Doc | Tier | Why |
|---|---|---|
| `vision.md` | core | Problem, vision, principles as trade-offs. Settles arguments before they start |
| `icp.md` | core | Who you build for, and who you don't (anti-ICP) |
| `competitors.md` | launch | Alternatives including "do nothing", and why customers switch |
| `risks.md` | launch | Assumptions you haven't proven yet, plus what could kill the project |
| `lean-canvas.md` | full | Business model on one page |
| `goals.md` | full | Quarterly outcomes with baseline, target and actual |

## 01 Product: what you build

| Doc | Tier | Why |
|---|---|---|
| `roadmap.md` | core | Now / next / later / not doing |
| `prds/_template.md` | core | Problem, scope, non-goals, domain impact, definition of done |
| `usecases/_template.md` | core | Full flows with alternate and exception paths, where the bugs live |
| `stories/_template.md` | core | Buildable slices; Given/When/Then becomes tests |
| `pricing.md` | launch | Plans and entitlements; the source of truth for feature gates in code |
| `metrics.md` | launch | Exact definitions of activation, MRR, churn and so on |
| `feedback.md` | launch | Requests counted and quoted, not remembered |
| `journeys.md` | full | Discover → activate → habit → upgrade, with the drop-off risk at each stage |
| `experiments.md` | full | Hypothesis → result → decision |

## 02 Domain: what the business is

| Doc | Tier | Why |
|---|---|---|
| `glossary.md` | core | One meaning per term across code, UI and docs |
| `domain-model.md` | core | Context map and the global invariants |
| `contexts/_template.md` | core | Per context: aggregates, invariants, commands → events |
| `state-machines.md` | core | Every status field's allowed transitions |
| `rbac.md` | core | Role × action matrix; tests assert it |
| `events.md` | full | Event contracts: producer, payload, consumers, version |
| `business-rules.md` | full | Calculations and policies, each with an example |

## 03 Design: how it looks and reads

| Doc | Tier | Why |
|---|---|---|
| `DESIGN.md` | core | Tokens, components, patterns, required screen states |
| `notifications.md` | launch | Every email, push and in-app message with its trigger |
| `ia.md` | full | Sitemap: screen → task → roles → use cases |
| `flows/_template.md` | full | A screen-by-screen walk through one use case |
| `copy.md` | full | Voice, tone, reusable strings |
| `a11y-i18n.md` | full | WCAG target, languages, RTL, formats |

## 04 Architecture: how it's built

| Doc | Tier | Why |
|---|---|---|
| `adr/_template.md` + `adr/0001-…` | core | The why behind every decision that's expensive to reverse |
| `overview.md` | core | C4 context and containers, plus the key flows |
| `stack.md` | core | Choices, versions, rejected alternatives |
| `data-model.md` | core | ERD, table ownership, PII and tenancy flags |
| `api.md` | core | Conventions: auth, pagination, errors, idempotency |
| `nfr.md` | launch | Latency, availability, RPO/RTO targets |
| `tenancy.md` | launch | Isolation model and how it's proven |
| `errors.md` | full | Error codes and what the user sees for each |
| `integrations.md` | full | Outbound calls, inbound webhooks, outbound webhooks |

## 05 Engineering: how you work

| Doc | Tier | Why |
|---|---|---|
| `standards.md` | core | Rules the tooling doesn't enforce |
| `testing.md` | core | What gets tested at which level, and what doesn't |
| `debt.md` | core | Deliberate shortcuts, each with its interest and a trigger to pay it off |
| `plans/_template.md` | core | Phased tracer-bullet implementation plans |
| `release.md` | launch | Branching, versioning, release checklist |
| `migrations.md` | launch | Expand → migrate → contract rules |
| `ci-cd.md` | full | Pipeline stages and gates |
| `flags.md` | full | Every flag with an owner and a removal date |
| `dependencies.md` | full | Rules for adding and updating packages, licences |

## 06 Operations: how it runs

| Doc | Tier | Why |
|---|---|---|
| `environments.md` | core | Every environment and every env var |
| `vendors.md` | core | Each third party: cost, data held, exit plan |
| `runbooks/_template.md` | core | Copy-pasteable steps written for when you're stressed |
| `runbooks/deploy-and-rollback.md`, `restore-from-backup.md`, `outage.md` | launch | The three runbooks you need before users arrive |
| `backups.md` | launch | What's backed up, RPO/RTO, and a log of restore tests |
| `observability.md` | launch | Logs, errors, uptime; every alert links a runbook |
| `incidents/_template.md` | launch | Blameless postmortems with action items |
| `costs.md` | launch | Spend per service and per customer, and what it becomes at 10× |
| `runbooks/rotate-secrets.md` | full | |
| `slo.md` | full | SLIs, SLOs, SLAs, error budget |
| `status-page.md` | full | Who posts what and when |

## 07 Security and legal: why customers trust it

| Doc | Tier | Why |
|---|---|---|
| `threat-model.md` | launch | Assets, authn decisions, STRIDE-lite threats |
| `data-map.md` | launch | Every piece of personal data: where it lives, why, and for how long |
| `retention.md` | launch | Deletion and export behaviour |
| `legal/README.md` | launch | Checklist of legal docs and where they live. **No generated legal text** |
| `legal/subprocessors.md` | launch | The public subprocessor list, derived from vendors.md |
| `audit-log.md` | full | Who did what, and who can see it |
| `compliance.md` | full | GDPR, PCI, SOC 2 status and evidence |
| `disclosure.md` | full | security.txt and a vulnerability reporting policy |

## 08 Go-to-market: how people find and use it

| Doc | Tier | Why |
|---|---|---|
| `positioning.md` | launch | Positioning statement and messaging pillars |
| `launch-plan.md` | launch | Pre-launch checklist and channels |
| `support-playbook.md` | launch | Triage, escalation, canned replies |
| `help-center.md` | full | Articles mapped to use cases and top support questions |
| `onboarding-emails.md` | full | A sequence that drives users to the activation event |
| `deprecation.md` | full | Notice periods for removals, breaking changes and price increases |

## 09 Ledgers: what happened

| Doc | Tier | Why |
|---|---|---|
| `decisions.md` | core | Every decision in one line, technical ones linked to ADRs |
| `progress.md` | core | What actually shipped |
| `devlog.md` | core | Per-session notes; cheap context for agents |
| `open-questions.md` | core | Unresolved decisions with deadlines; once answered they move to decisions.md |
| `finance.md` | launch | MRR, expenses, runway by month |
| `retros/_template.md` | full | Went well, went badly, what changes |

## Not scaffolded (lives elsewhere)

- **Stories at volume:** your tracker (Zoho Sprints, Linear, GitHub Issues). The template is for stories worth keeping.
- **OpenAPI spec:** next to the code; `api.md` points to it.
- **Legal text:** from a lawyer or a vetted generator.
- **Wireframes:** Figma or a design tool; `flows/` links to them.
