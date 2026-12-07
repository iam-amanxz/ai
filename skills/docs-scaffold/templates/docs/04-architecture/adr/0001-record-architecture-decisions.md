---
title: "ADR-0001: Record architecture decisions"
status: accepted
owner: {{OWNER}}
created: {{DATE}}
updated: {{DATE}}
---

# ADR-0001: Record architecture decisions

## Context
Decisions get made in chats, PRs and heads, and the reasons are lost. Agents and
future maintainers need the *why* to avoid undoing deliberate choices.

## Decision
We will record significant technical decisions as ADRs in `docs/04-architecture/adr/`,
numbered sequentially, using `_template.md`. An accepted ADR is not edited; it is
superseded by a new one.

## Consequences
Every decision that is costly to reverse gets a short document. The decision ledger
(`09-ledgers/decisions.md`) indexes them alongside non-technical decisions.
