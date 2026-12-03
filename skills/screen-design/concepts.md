# Concepts

The recurring shapes a task-first screen takes. Each is a job, not a component: the project's design doc says which
control does it on each platform. Use a concept when it serves the screen's arrival question; never to fill space.

| Concept | Its job | Rules that make it work |
|---|---|---|
| **Arrival answer** | The top of a screen answering "where are we / what's next / what needs me" | One idea, said in words and a figure or two; the state of now (this week, today's position) stands out; countdowns where timing matters |
| **Identity header** | A screen about one thing (a person, a project, an organisation) opens with who or what it is | Name, the few facts that identify it, its state; actions on the thing sit here |
| **Needs attention** | Problems as a short to-do list | Each item says what's wrong in plain words and carries its own fix; ordered by what blocks most; absent when empty |
| **Glance figures** | Key numbers that each lead somewhere | A figure only with meaning (against a target, a change, a consequence); tapping it opens the slice it counts |
| **Picture of the shape** | Time, structure, sequence, place, proportion | Today / now marked; the picture is navigable (tap a part to open it) |
| **Act in context** | Reading or changing a record without losing your place | A layer over the screen (side panel on wide, bottom sheet or pushed view on narrow); returning lands exactly where you were |
| **Fix-it run** | Working through many records that need the same fix | One at a time, with progress ("4 of 12"), skip and next; ends by saying what's done |
| **Small create** | Making something small (a date, a tag, a note) | A short form in a layer; only the fields needed now, the rest later |
| **Guided flow** | A long or branching job (setting up, grouping, applying) | Steps named up front, one decision per step, the check before saving, can go back without losing work |
| **Readiness** | "Can this go ahead?" (publish, submit, launch) | The checks that pass and fail; each failure links to where it's fixed; checks not yet applicable shown as waiting; the go button only when nothing blocks |
| **Waiting on decisions** | Things that need someone's yes or no | Who decides, how long it's waited, the decision in place; why you can't act when you can't |
| **Many records** | Search, filter, sort and browse a large set | One search, filters with counts, one sort; layouts (cards, dense list, picture) share the same search and filters; the dense list is the power view, not the default |
| **Choice and now** | Making the chosen or current thing unmistakable | Fill plus mark (not a thin outline alone); "now" labelled, not just coloured |
| **Status** | Saying a thing's state anywhere it appears | The label always says the state; a small set of tones (good, needs action, problem, information, ended) used the same everywhere; one source for labels and tones |
| **Confirm** | Guarding what can't be undone | Title names the thing as a question; one line on what happens and whether it can be undone; the button is the verb, coloured by consequence |
| **Waiting (loading)** | Data on its way | Show nothing for the first few hundred milliseconds; then a quiet outline in the shape of what's coming; never one big grey block or a bare spinner for long waits |
| **Failed** | Something didn't load or save | What happened in plain words, what to do, Try again; technical detail folded away |
| **Lost** | A destination that doesn't exist or is no longer there | Say what was asked for; offer back, home, and likely matches |
| **First use** | A screen with nothing in it yet | What will appear here, why it's useful, the one action that starts it |
| **No access** | The person can't see or do this | Say why and who can grant it; hide what they can never use rather than greying it everywhere |
| **Help in place** | What a screen is for and how to do its jobs | Opens beside or over the screen without leaving it; written per screen and kept current with it; searchable as "How do I…" |
| **Nesting without boxes** | Grouping inside a group | Inside a bordered area, items are spaced rows, dividers or soft tints, not more borders |

## Translating across platforms

The concept stays, the control changes. Decide these once per project and write them in its design doc:

| Concept | Wide screen (desktop, web) | Narrow screen (phone) |
|---|---|---|
| Navigation | Sidebar or top bar, collapsible | Bottom bar of four or five, the rest one level in |
| Act in context | Side panel | Bottom sheet or pushed view with a clear way back |
| Many records | Filters panel, cards or dense list | Search first, filters in a sheet as removable chips, cards |
| Picture of the shape | Horizontal timeline, wide tree | Vertical timeline, collapsible tree |
| Primary action | Top right of the screen | Thumb's reach: bottom of the screen or a floating action |
| Kept state | The address (URL) | Navigation state and deep links |
| Targets | Pointer-sized, with hover | 44 pt or more; no meaning that depends on hover |
