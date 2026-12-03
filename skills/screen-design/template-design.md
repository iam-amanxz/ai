# Design directions

<!-- The project's own design doc. Short on purpose: the philosophy lives in the screen-design skill; this file holds
     this project's choices and the screens built. Copy what you need; delete what doesn't apply. -->

How <product> looks and behaves, and why. Read this before designing or changing a screen. The built screens
<name two> are the reference implementations.

## The one rule

**Design for what people come to do, not for the data.** Before building a screen, write down who opens it and the
first thing they need to know or do. Lead with that. A list of records is one view, never the default.

## Who and where

| Who | What they come to do | Device and situation |
|---|---|---|
| <role> | <jobs, not screens> | <phone between classes / desk all day / …> |

## Principles

<The skill's principles, in this project's words, with one example each from this product. Add any of its own.>

## Navigation

<Platforms and their navigation (sidebar / bottom bar / tabs); groups and order; one entry per job; how sibling
screens are reached.>

## Concepts as built

| Concept | Use it for | Built in |
|---|---|---|
| <e.g. Needs attention> | <here> | <file or screen> |

## Visual language

- **Components:** <library, where the theme lives; change colours there, never in screens>.
- **Brand:** <primary, ink, accents, background; what each is for>.
- **Status tones:** <good / needs action / problem / information / ended, and where labels come from>.
- **Density:** <default, and where the dense mode is>.
- **Words:** <language and spelling, tone, date format, time format, numbers and money>.
- **Platforms:** <wide vs narrow translations decided for this project>.

## Screen catalogue

| Screen | Leads with | State |
|---|---|---|
| <name (route)> | <the arrival answer, then what follows> | Planned / Built |

## Before shipping a screen

<The skill's checklist, plus this project's own items (help files, tests, accessibility, RTL…).>
