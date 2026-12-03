# Principles

Each principle: the idea, the question that tests it, what breaking it looks like, and how it reads on a small
screen. They apply on every platform; only the controls change.

## 1. Lead with the answer

The top of a screen answers the question people arrive with. A calendar opens on "where are we now" (this term, this
week, what's next and how far away); a home screen on "what needs me".

- **Test:** cover everything below the first view. Could the person act, or leave satisfied?
- **Broken:** a title, then filters, then a grid; the answer has to be worked out from rows.
- **Small screens:** the first view is even smaller, so the answer is one or two lines, not a dashboard.

## 2. Show state, not records

Progress, status, counts with meaning ("3 sign-offs left", "closes in 13 days"), relative time, what changed and
what's next. A record's raw fields are the detail, not the headline.

- **Test:** does each figure on screen tell the person something they'd act on?
- **Broken:** "Created: 2026-11-04T09:12", "Status: 2", a count with no comparison or consequence.

## 3. Act where you look

Edit in place or in a layer over the screen; the next action sits beside the thing it acts on. Leaving the screen to
make a change is the exception.

- **Test:** count the screens between seeing a problem and fixing it. One is the goal.
- **Broken:** "Go to Settings to change this", an edit page that loses your place in the list.
- **Small screens:** a bottom sheet, swipe actions or an inline control; on a wide screen a side panel.

## 4. Guide, don't dump

Problems arrive as a short to-do list, each with its own fix, never as a red column the person has to scan. When
nothing needs doing, show nothing: no card saying all is well. (A screen whose whole job is to list problems may say
"All in order" in one line.)

- **Test:** for each problem the screen can show, is there a way to fix it from there?
- **Broken:** a validation report, warnings without actions, a permanent "No issues" banner.

## 5. Picture what has a shape

Time as a timeline, structure as a tree, a sequence as steps, a place as its floors, a whole as its parts sized by
weight. Reach for a picture when the shape is the insight; a list when it isn't.

- **Test:** is there a relationship (when, inside what, how much of) that a list hides?
- **Small screens:** a vertical timeline, a collapsible tree, a progress ring; the picture shrinks, it doesn't vanish.

## 6. Calm by default

One primary action per view, quiet secondary ones, room to breathe. Meaning never rests on colour alone; the words
say it. Time and dates as people say them, in the project's chosen format.

- **Test:** is it obvious which one thing to press? Would it still make sense in greyscale?
- **Broken:** three equally loud buttons, red and green as the only signal, machine timestamps.

## 7. Every state is designed

Empty, loading, failed, no access and "lots" each say what is happening and what to do next. Nothing is left blank.

- **Test:** switch off the network, empty the data, load ten thousand rows. Does each say something useful?
- **Broken:** a spinner forever, a blank screen, "Error 500", an empty list with no first step.

## 8. Few screens, one place per job

One screen per subject. Distinct views of the same subject are tabs or segments; related screens are reached from
each other, not from a growing menu. Each job has one way in.

- **Test:** can a new user find where a job is done in one guess?
- **Broken:** a navigation with every entity as a link; the same job doable from three places, each slightly different.
- **Small screens:** fewer top-level destinations still (a bottom bar holds four or five).

## 9. Views switch, filters slice

Different ways of seeing a thing (map, list, timeline) are views. Subsets of the same things ("active", "mine",
"unassigned") are filters: combinable, clearable, all in one place, with sensible defaults shown as chosen filters the
person can clear. Never make a subset a tab.

## 10. State worth keeping is kept

Anything worth sharing or coming back to (the selected period, view, filters that matter, the open record) survives
a reload and can be linked or restored: in the URL on the web, in navigation state or deep links on mobile.

## 11. Ask before what a stray tap can't undo

Removing, ending, publishing, deciding for someone else: ask once, naming the thing and saying what happens and
whether it can be undone, with the verb on the button. Reversible quick changes don't ask. Prefer undo over
confirmation where undo is possible.

## 12. Words people use

Plain sentences in the users' own vocabulary, not the database's. Say what it is and why it matters ("Timetabling
needs both to place classes in the right rooms"). No internal codes as the headline; no ids anyone has to type.
Choices are picked from real options, never typed as identifiers.
