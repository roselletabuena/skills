---
name: epic-creator
description: Write a well-formed agile epic - a user-outcome problem statement, measurable success metrics with honest baselines, explicit scope and non-goals, epic-level acceptance criteria, and thin vertical-slice child stories - and optionally create it in Jira or GitHub Issues. Use this whenever the user asks to write, draft, create, plan or break down an epic (including a migration, platform or compliance epic), turns a feature idea, PRD or spec into trackable work, or says "we need an epic for ...". Do not use it for a single story, task or bug report (say it is not an epic instead), and do not pad an epic with invented metrics, layer-by-layer tasks, or a solution that has no stated problem.
compatibility: Works standalone, or with an issue-tracker MCP server (Jira, GitHub Issues) to create the tickets
license: MIT
---

# Creating epics

A bad epic fails quietly and expensively. It is a bucket of tasks with no outcome, a
solution with no problem, a goal nobody can measure, or a project too big to ever close -
and every story under it inherits the flaw. The way through is to decide whether the work
is an epic at all, write the outcome before the plan, and slice it into stories that each
deliver something end to end.

## 1. Decide whether it is an epic

| Level | Test | Typical size |
|---|---|---|
| Initiative / theme | A strategic goal that spans several epics | Several quarters |
| **Epic** | Delivers one user or business outcome, splits into roughly 3-12 stories, has one owner, and can be declared done | Weeks to one quarter |
| Story | One user-visible increment a single team finishes within a sprint | Days |
| Task / bug | Work with no standalone user value | Hours to days |

If the request is really a story or task, say so and offer to write that instead of
inflating it. If it is an initiative, propose the first epic and list the others as
candidates. A label such as "Tech debt", "Backend" or "Q4 work" is a bucket, not an epic -
nothing ever finishes it. Ask what outcome is hiding inside it.

Technical, compliance and migration work **can** be an epic, when its outcome is a measurable
property of the system or the business, it has a named beneficiary, and it has an end state
("the legacy database is retired and no customer data was lost"). Name the epic's type up
front (user-facing feature, enabler or migration, compliance or fixed-date, experiment),
because the type changes what each section below must say. See
`references/epic-edge-cases.md`.

## 2. Gather context

- Read the repo and docs for the product's own vocabulary and for **existing epics**; match
  their format and directory. When the epic changes existing behaviour, read the relevant
  code so the slicing reflects what is really there.
- With a tracker MCP server, search for duplicates and a parent initiative. Link to them
  rather than recreating them.
- Ask only for what you cannot infer, in **one batch of at most four questions**: who the
  user is, the problem or desired outcome, how success will be measured, and hard
  constraints (deadline, compliance, dependencies). If they go unanswered, or the session
  is non-interactive, proceed and record each gap as a labelled assumption.

## 3. Write the epic

| Section | Rule |
|---|---|
| **Title** | An outcome-focused verb phrase ("Let enterprise admins sign in with their company identity provider"). Never "Phase 2", a component name, or a tracker label. |
| **Problem and why now** | Whose pain, what evidence, why this quarter. No solution in this section. |
| **Users** | Named roles or personas, not "users". |
| **Outcome hypothesis** | "We believe [change] for [users] will [outcome]. We will know we are right when [metric moves]." |
| **Success metrics** | Each has a baseline, target, by-when and how it is measured; include a leading and a lagging signal where possible, and at least one **guardrail** that must not get worse (support load, error rate, latency, churn), whose target is "no worse than baseline" until a threshold is given, never one you made up. A baseline or target you were not given is written **"to be measured"**, never a made-up number, and wherever you write it, it gets an owner and a story that measures it: a baseline nobody collects stays unknown. |
| **Decision rule** | What the team will do if the metric moves, does not move, or a guardrail breaks (keep, iterate, roll back, stop), and when the outcome is reviewed (a period after full rollout that the team sets). Without it the epic ends at "shipped", not at "learned". |
| **Scope** | In scope, out of scope, non-goals. Out of scope is never empty: name what a reasonable reader would assume is included. |
| **Epic acceptance criteria** | Done conditions at the outcome level, testable, with no implementation detail. Include the cleanup that closes the loop: flags removed, the old path retired, docs updated. |
| **Cross-cutting needs** | Security and privacy, accessibility, performance and reliability, observability, analytics events, rollout and rollback (flag, staged, how to undo), migration and backwards compatibility, localisation, support and docs, cost. Write "not applicable" rather than omitting a line. |
| **Dependencies, risks, assumptions, open questions** | Name an owner for each dependency and what happens if it is late. Give each risk a likelihood, an impact and a mitigation or trigger. State the riskiest assumption and which story tests it first. |

Keep it to *what* and *why*. The *how* belongs to the stories and their specs; name a
technology only when it is a real constraint.

## 4. Slice into child stories

Slice **vertically**: each story cuts through every layer it needs and delivers something a
user can see or a reviewer can verify end to end. Stories named "database schema", "build
the API", "frontend", "write tests" or "Phase 2" are horizontal slices - nothing works
until all of them land, so nothing can be shown, tested or cut.

- **First story is a walking skeleton**: the thinnest end-to-end path, even if crude, built
  on a stand-in for anything still undecided (one hard-coded provider, one default target) so
  it does not wait. Spikes and instrumentation stories are listed after it and start in
  parallel ("Depends on: none"). A spike goes first only when the skeleton truly cannot start
  without its answer, and the draft says why.
- **Order by value and risk.** Put the riskiest assumption early. A genuine unknown becomes
  a time-boxed spike with a question to answer, not a story with a vague estimate.
- **Instrument early.** A metric whose baseline is "to be measured" needs a story that
  measures it, listed after the skeleton and started alongside it, or a skeleton that emits
  the event. An epic that cannot show its outcome cannot be closed.
- **Mark the cut line.** Tag each story **Core** (without it the outcome does not happen) or
  **Enhancement** (it improves the outcome). When a date is fixed, scope is what flexes, and
  Enhancements go first.
- **3-12 stories.** Fewer usually means it is a story; more means split the epic and say
  where the seam is.
- Each story is independently shippable or demonstrable, in the form below.

```markdown
### S1. <title> (walking skeleton)
As a <role>, I want <capability>, so that <benefit>.
- Acceptance: <2-4 headline criteria>
- Depends on: <story or external dependency, or "none">
- Proves / risk: <what unknown this slice removes, or "none">
- Tier: Core | Enhancement
```

Splitting patterns (workflow steps, business-rule variations, data variations, interfaces,
operations, simple-then-complex) and before/after examples are in
`references/slicing-patterns.md`. Read it when a story will not split cleanly. To find the
slices from scratch, lay the user's journey out step by step and cut the thinnest path across
it (story mapping, in `references/methods.md`). For a migration or other enabler, slice by
cohort, consumer or parallel run rather than by phase; `references/slicing-patterns.md` has
the patterns.

## 5. Run the quality gate

Check the draft against this before showing it, and fix rather than apologise:

| Check | If it fails |
|---|---|
| The *why* is clear without reading the stories | Rewrite the problem section; move solution text out of it |
| At least one metric measures an outcome, not "ship X" | Replace the output with the change it should cause |
| Out of scope is non-empty and specific | Name the nearby things that are deliberately excluded |
| Every story is a vertical slice | Re-slice with `references/slicing-patterns.md` |
| There is a done condition, so the epic can be closed | Add acceptance criteria, or split the epic |
| 3-12 stories | Too few: it is a story. Too many: split the epic |
| A guardrail metric exists, and every unknown baseline has an owner and a story that measures it | Add the guardrail; add the instrumentation story |
| A decision rule and a review point exist | State what happens if the metric does not move |
| Stories are tagged Core or Enhancement, so the cut line is visible | Tag them; if everything is Core, challenge it |
| The epic's type and its edge cases are swept: fixed date, several teams, existing users and data, rollout and rollback | Read `references/epic-edge-cases.md` and add what is missing |
| No invented numbers, names, dates or stakeholders | Replace with "to be measured" or an open question |

## 6. Deliver

Use the host project's own epic template if one exists (an `epics/` directory, `.github/ISSUE_TEMPLATE`,
or earlier epics); otherwise fill `templates/epic-template.md`. Show the draft in the
conversation. Write it to a file only if the user asks or the repo already keeps epics in a
directory, and say where you put it.

## 7. Create it in a tracker (optional)

Only when a tracker MCP server is available **and** the user has approved the final draft.
Tickets are visible to the whole team and tedious to undo.

1. Preview what will be created ("1 epic + N stories in <project>", with titles). Wait for
   a yes unless the user already said to go ahead.
2. Check for duplicates, then read the project's issue types and parent fields from the
   server's metadata. Do not guess field IDs or assume the tracker has an "Epic" type.
3. Create the epic first, then each story linked to it, in slicing order. The epic body goes
   in the epic's description; each story's acceptance criteria in its own. Follow the
   project's story-title convention; if `user-story-creator` is installed, use it for the
   titles, criteria, test cases and the links between stories.
4. **Create only.** Never edit, re-rank, transition or close existing tickets.
5. If a call fails partway, stop, report which keys exist, and ask before retrying. A blind
   retry creates duplicates.

Field mapping for Jira and GitHub Issues is in `references/tracker-mapping.md`.

## Report

Give the epic (or the created keys and links), the assumptions you made, the open
questions, and any quality-gate check you could not satisfy. The gaps are the useful part: a
user who thinks a metric was real when you left it "to be measured" will plan around a
number that does not exist.

## Guardrails

- **Never invent** baselines, metrics, dates, stakeholders or customer evidence. Unknown is
  a valid value; a fabricated number gets planned around.
- **Never slice by technical layer** or by phase, and never end a story list with a
  "testing" or "hardening" story that holds all the verification.
- **Never promise a fixed date and a fixed scope together.** Say which one flexes, and mark
  the stories that can be cut.
- **Never leave an outcome metric without a guardrail.** A lone target invites gaming it, or
  hitting it at the user's expense.
- **Never create or modify tickets without confirmation.**
- **Never bury the problem under the solution.** If you cannot state who is hurt and how,
  you do not yet have an epic.
- **If you cannot tell whether it is an epic**, say so and ask. A story called an epic costs
  the team more than a clarifying question does.
