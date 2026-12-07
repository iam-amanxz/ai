---
name: docs-scaffold
description: "Scaffold a complete, linked documentation system for a SaaS / product repo — strategy, product (roadmap, PRDs, use cases, stories), domain model (glossary, contexts, state machines, RBAC), design, architecture (ADRs, C4, ERD, API), engineering, operations (runbooks, env, backups), security & legal, go-to-market, and ledgers — as a numbered docs/ tree of templates with frontmatter and status. Three tiers: core, launch, full. Never overwrites. Use when the user says /docs-scaffold, 'scaffold docs', 'set up the docs folder', 'docs structure for this project', 'bootstrap documentation', 'add ADR/runbook/use case templates', or starts a new product and asks what documents it needs."
---

# /docs-scaffold

Lay down a documentation system a product can grow into: the right documents, in
the right places, each with a template that asks the right questions, a status,
and an owner. Then (optionally) fill the ones the code can answer.

```
/docs-scaffold                     # ask tier, then scaffold into ./docs
/docs-scaffold core|launch|full    # scaffold that tier
/docs-scaffold add <kind> "<title>"  # one new numbered doc: adr, usecase, prd, story, plan, runbook, incident, context, flow, retro
/docs-scaffold index               # regenerate the docs/README.md index only
/docs-scaffold list                # show the catalog and what's present / missing
```

## The tiers

Each tier includes the one before. `references/catalog.md` lists every document,
its tier, and why it exists — read it when the user asks "what's in each tier"
or "why do I need X".

| Tier | When | Roughly |
|---|---|---|
| `core` | Day one of any project | Vision, ICP, roadmap, glossary, domain model, use cases, ADRs, stack, ERD, API, standards, testing, env, runbook template, debt, ledgers, CLAUDE.md |
| `launch` | Before real users or money | + pricing, metrics, security model, data map, retention, legal checklist, backups, runbooks, incidents, observability, changelog, support |
| `full` | Growing product / team | + everything else: lean canvas, journeys, events, business rules, IA, copy, CI/CD, flags, SLOs, compliance, help center, retros |

**Default to `core`.** Empty templates are debt: a hundred blank files teach the
reader that the docs folder is noise. Recommend `launch` only if the product is
within weeks of real users, `full` only if asked.

## Workflow

### 1. Inspect (read-only)

- Find the repo root (`git rev-parse --show-toplevel`, else cwd).
- Look for existing docs: `docs/`, `doc/`, `adr/`, `CLAUDE.md`, `AGENTS.md`,
  `CHANGELOG.md`, `DESIGN.md`, any `*.md` with frontmatter.
- Note existing conventions: status vocabulary, ADR numbering, folder names.
  **Existing conventions win.** If the repo already has `docs/adr/` at a
  different path, tell the user and ask whether to scaffold around it (skip that
  section) rather than create a duplicate home.
- Determine `PROJECT` (package.json `name`, repo dir name, or ask) and `OWNER`
  (`git config user.name`, else ask).

### 2. Confirm

State in a few lines: tier, target directory, project/owner values, and the
dry-run counts. Run the script with `--dry-run` first and show the summary
(N to create, M skipped because they exist). Wait for a go unless the user
already said to proceed.

### 3. Scaffold

```bash
~/.claude/skills/docs-scaffold/scripts/scaffold.sh \
  --root <repo> --tier core --project "<name>" --owner "<owner>"
```

The script is deterministic: copies templates per `templates/manifest.tsv`,
substitutes `{{PROJECT}}`, `{{OWNER}}`, `{{DATE}}`, **never overwrites** (no-clobber,
reports skips), and writes the index into `docs/README.md` between
`<!-- index:start -->` / `<!-- index:end -->` markers. Run `--help` for flags.

Do not hand-write the tree instead of running the script; the script is what
keeps runs reproducible.

### 4. Wire it up

- **CLAUDE.md / AGENTS.md:** if the script skipped `CLAUDE.md` because one
  exists, add (with Edit) a short `## Docs` section pointing at `docs/README.md`
  and the glossary, domain model and ADR folder. Don't rewrite their file.
- **README.md:** if skipped, offer a one-line link to `docs/` — don't add it unasked.
- **Prettier / lint:** if the repo formats markdown, run its formatter on `docs/`.

### 5. Offer to fill (separate step, needs a yes)

Some docs can be filled from the code with evidence. Offer, don't do:

| Doc | Source of truth |
|---|---|
| `04-architecture/stack.md` | package manifests, lockfiles, Dockerfiles |
| `06-operations/environments.md` | `.env.example`, config loaders, `process.env`/`Bun.env` usage |
| `04-architecture/data-model.md` | schema files, migrations, ORM models |
| `04-architecture/api.md` | route definitions, OpenAPI files |
| `02-domain/glossary.md` | type names, table names, UI labels — **draft only, user confirms** |
| `06-operations/vendors.md` | SDK dependencies, env var prefixes |
| `05-engineering/standards.md` | prettier/eslint/tsconfig, folder layout |

Rules for filling:
- **Facts from code only.** Strategy, ICP, pricing, vision, legal: never invent.
  Leave the template prompts for the user.
- **Statuses describe reality** (same rule as `doc-hygiene`): a filled doc
  derived from code may become `current`; anything still mostly prompts stays `draft`.
- Put the evidence in the `note:` frontmatter field (e.g. `note: "from .env.example + src/config.ts"`).

### `add <kind> "<title>"`

```bash
scripts/scaffold.sh --root <repo> --add adr --title "Use SQLite for tenancy"
```

Creates the next-numbered file from that folder's `_template.md`
(`adr/0007-use-sqlite-for-tenancy.md`, `usecases/UC-012-….md`,
`incidents/2026-12-07-….md` (date-prefixed)), refreshes the index, and prints the path.
Then fill it with the user from the conversation — a new ADR or use case
written from what was just discussed is the point of this mode.

## Conventions the templates use

- **Frontmatter** (compatible with `doc-hygiene`):
  `title, status, owner, created, updated`, plus `related`, `supersedes`,
  `superseded_by`, `note` where useful.
- **Status vocabularies, closed, per type:**

  | Type | Vocabulary |
  |---|---|
  | plan, PRD, use case, story | `draft` → `approved` → `in-progress` → `shipped`, plus `parked`, `superseded` |
  | ADR | `proposed` → `accepted`, plus `superseded`, `deprecated` |
  | guide, spec, reference, runbook, ledger | `draft`, `current`, `stale` |
  | incident | `open` → `mitigated` → `closed` |

- **Guidance lives in HTML comments** (`<!-- … -->`) so it disappears when
  rendered and can be deleted once answered. Never leave fake example content
  that could be mistaken for a real decision.
- **IDs:** `ADR-0001`, `UC-001`, `ST-001`, `PRD-001`, `PLAN-001`. Cross-link by ID.
- **Links flow:** ICP → use case → story → test; use case → domain context →
  ADR; runbook → ADR behind the infra.

## Do not

- Overwrite, move, or "tidy" existing docs. Scaffolding is additive. Cleaning up
  is `doc-hygiene`'s job — suggest it if the existing docs are messy.
- Mark anything `current`/`accepted`/`shipped` at scaffold time (except the
  seeded ADR-0001, which records the decision to keep ADRs).
- Generate legal text (ToS, privacy policy). The legal folder is a checklist
  and a subprocessor register; the text comes from a lawyer or a vetted generator.
- Scaffold `full` by default.

## Related skills

`screen-design` has a richer `DESIGN.md` template. If it's available, offer to
replace the minimal `03-design/DESIGN.md` with it. `doc-hygiene` audits the tree
later. `ddd-review` checks code against `02-domain/`. `write-a-prd` / `prd-to-plan`
/ `prd-to-issues` produce documents that belong in `01-product/prds/` and
`05-engineering/plans/`.
