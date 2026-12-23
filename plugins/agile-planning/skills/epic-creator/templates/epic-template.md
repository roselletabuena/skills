# {{EPIC_TITLE}}

- **Owner**: {{OWNER}}
- **Type**: {{USER_FACING_FEATURE_ENABLER_COMPLIANCE_OR_EXPERIMENT}}
- **Status**: Draft
- **Target window**: {{TARGET_WINDOW}}
- **Tracker**: {{EPIC_KEY_OR_LINK}}

## Problem and why now

{{PROBLEM}}

## Users

{{USERS}}

## Outcome hypothesis

We believe {{CHANGE}} for {{USERS}} will {{OUTCOME}}.
We will know we are right when {{SIGNAL}}.

## Success metrics

<!--
  Write "to be measured" for any baseline or target you were not given. Never invent one.
  An unknown baseline needs an owner and a story that measures it (name both in "How
  measured"). Include at least one guardrail: a metric that must not get worse.
-->

| Metric | Type | Baseline | Target | By when | How measured |
| :--- | :--- | :--- | :--- | :--- | :--- |
| {{METRIC}} | Leading / Lagging / Guardrail | {{BASELINE}} | {{TARGET}} | {{BY_WHEN}} | {{HOW_MEASURED}} |

## Decision rule and review

- If the metric moves as hoped: {{DECISION_IF_SUCCESS}}
- If it does not move: {{DECISION_IF_NO_CHANGE}}
- If a guardrail breaks: {{DECISION_IF_GUARDRAIL_BREAKS}}
- Outcome review: {{REVIEW_POINT}}

## Scope

**In scope**

{{IN_SCOPE_BULLETS}}

**Out of scope**

{{OUT_OF_SCOPE_BULLETS}}

**Non-goals**

{{NON_GOALS_BULLETS}}

## Epic acceptance criteria

<!--
  Outcome-level and testable. Include the cleanup that closes the loop: flags removed, the
  old path retired, docs and runbooks updated.
-->

- [ ] {{EPIC_ACCEPTANCE_CRITERION}}

## Cross-cutting needs

<!--
  Write "not applicable" rather than deleting a row.
-->

| Area | Need |
| :--- | :--- |
| Security | {{SECURITY}} |
| Privacy and compliance | {{PRIVACY_AND_COMPLIANCE}} |
| Accessibility | {{ACCESSIBILITY}} |
| Performance and reliability | {{PERFORMANCE_AND_RELIABILITY}} |
| Observability | {{OBSERVABILITY}} |
| Analytics | {{ANALYTICS}} |
| Rollout and rollback | {{ROLLOUT_AND_ROLLBACK}} |
| Migration and compatibility | {{MIGRATION_AND_COMPATIBILITY}} |
| Localisation | {{LOCALISATION}} |
| Docs and support | {{DOCS_AND_SUPPORT}} |
| Cost | {{COST}} |

## Dependencies, risks, assumptions

**Dependencies** (with owner, and what happens if it is late)

{{DEPENDENCIES_BULLETS}}

**Risks**

| Risk | Likelihood | Impact | Mitigation or trigger |
| :--- | :--- | :--- | :--- |
| {{RISK}} | Low / Medium / High | Low / Medium / High | {{MITIGATION_OR_TRIGGER}} |

**Assumptions** (the riskiest first, and the story that tests it)

{{ASSUMPTIONS_BULLETS}}

**Open questions**

{{OPEN_QUESTIONS_BULLETS}}

## Child stories

<!--
  Repeat this block once per story. Vertical slices only, riskiest assumption early.
  Mark a spike as "Spike" and state the question it answers and its time box.
  Tier: Core if the outcome cannot happen without it, Enhancement if it improves the outcome.
  When the date is fixed, Enhancements are cut first.
-->

### {{STORY_ID}}. {{STORY_TITLE}}

As a {{ROLE}}, I want {{CAPABILITY}}, so that {{BENEFIT}}.

- **Acceptance**: {{STORY_ACCEPTANCE_HEADLINES}}
- **Depends on**: {{STORY_DEPENDENCIES}}
- **Proves / risk**: {{STORY_RISK}}
- **Tier**: Core / Enhancement
