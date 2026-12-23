# {{ORDER}} {{STACK}} [{{FEATURE}}] {{TITLE}}

- **Tracker**: {{STORY_KEY_OR_LINK}}
- **Parent epic**: {{EPIC_KEY_OR_NAME}}
- **Stack**: {{STACK}}
- **Estimate**: For the team to estimate

## Story

As a {{ROLE}}, I want {{CAPABILITY}}, so that {{BENEFIT}}.

## Context

{{CONTEXT}}

**Out of scope**: {{OUT_OF_SCOPE}}

**Design / spec**: {{DESIGN_LINK}}

## Acceptance criteria

<!--
  One observable behaviour per scenario, 3-8 distinct behaviours in total; a table of
  examples under one scenario counts as one only when every row is the same rule with
  different data. Cover the happy path, alternative paths, the error path, boundaries and
  empty states, and permissions. Concrete values only. A limit or number you were not given
  is an open question, not a guess.
-->

**AC1. {{SCENARIO_TITLE}}**
- Given {{PRECONDITION}}
- When {{ACTION}}
- Then {{OBSERVABLE_RESULT}}

## Edge cases not covered here

<!--
  Edge cases you considered (see references/edge-case-catalog.md) and left out of this
  story, each with where it goes: a neighbouring story (by ORDER), a new story, an open
  question, or an accepted risk. Leave out probes that cannot happen in this story. Write
  "none identified" only after running the sweep.
-->

| Edge case | Why not here | Goes to |
| :--- | :--- | :--- |
| {{EDGE_CASE}} | {{REASON}} | {{NEIGHBOURING_STORY_NEW_STORY_OPEN_QUESTION_OR_ACCEPTED_RISK}} |

## Test cases

<!--
  Derived from the criteria. Every AC has at least one test case and every test case
  traces to an AC.
-->

| ID | AC | Type | Preconditions and data | Steps | Expected result | Level |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| TC-{{ORDER}}-01 | AC1 | Functional | {{PRECONDITIONS_AND_DATA}} | {{STEPS}} | {{EXPECTED_RESULT}} | {{UNIT_INTEGRATION_E2E_MANUAL}} |

## Links

<!--
  Real items only: an existing key, or a sibling's ORDER in the same epic. Every link is
  two-way and the direction is checked. A dependency with no ticket goes under
  "External dependencies", not here.
-->

| Link | Item | Why |
| :--- | :--- | :--- |
| Parent | {{EPIC_KEY_OR_NAME}} | {{WHY}} |
| Depends on | {{UPSTREAM_STORY}} | {{WHY_IT_MUST_BE_DONE_FIRST}} |
| Blocks | {{DOWNSTREAM_STORY}} | {{WHY_IT_WAITS_ON_THIS}} |
| Relates to | {{RELATED_STORY}} | {{SHARED_AREA_OR_CONTRACT}} |

**External dependencies** (owner): {{EXTERNAL_DEPENDENCIES}}

## Non-functional notes

<!--
  Only what applies: accessibility target, performance budget, security and privacy,
  analytics events, feature flag. The team's Definition of Done is not restated here; list
  only story-specific done items. Write "none" if nothing applies.
-->

{{NON_FUNCTIONAL_NOTES_OR_NONE}}

## Open questions

{{OPEN_QUESTIONS_BULLETS}}

## Definition of ready

- [ ] Title follows `ORDER STACK [FEATURE] Title`
- [ ] Role and benefit are specific
- [ ] Acceptance criteria are testable and cover happy, alternative, error and boundary paths
- [ ] Edge cases are covered, or listed as not covered with where they go
- [ ] Test cases trace to every criterion
- [ ] Links are real, two-way and acyclic, and agree with ORDER
- [ ] Open questions are resolved or each has an owner
- [ ] Small enough to finish in one sprint, and estimated by the team
