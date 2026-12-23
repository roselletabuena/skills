# Epic types, edge cases and metric pitfalls

Read this when the epic is not a plain user-facing feature, when a quality-gate check keeps
failing, and before delivering. Each row says what to do, so the draft handles the case
instead of ignoring it.

## Epic types: what changes

| Type | The outcome is | Beneficiary to name | Done means | Watch for |
|---|---|---|---|---|
| **User-facing feature** | A change in user behaviour: more tasks completed, more adoption, less effort | The user role | The metric moved, or the review decided to iterate or stop | A solution with no stated problem |
| **Enabler or migration** (platform upgrade, leaving a legacy system, reliability work) | A measurable property of the system or business: an old system retired, fewer incidents, lower cost or latency | The team that lives with it (on-call, data, support) and the customers it protects | The old path is turned off and the property is measured, not "work was done" | A refactor with no end state, and a phase plan in place of slices. Define where it stops, how old and new run side by side, the cutover and the rollback, and slice by cohort or consumer (see "Migrations and other enablers" in `slicing-patterns.md`) |
| **Compliance or fixed-date** (regulation, contract clause, audit, certification, event) | An obligation met, with evidence a reviewer can check | The business, the auditor, the people whose data is covered | The evidence exists and the named approver has accepted it | Inventing the rule: name where the obligation comes from, or ask. The date is fixed, so scope is what flexes |
| **Experiment or discovery** | A question answered | The person waiting on the decision | A written decision: build, change or stop | Building before learning. Time-box it and give kill criteria |
| **Cost or efficiency** | Lower unit cost or effort at the same quality | Whoever carries the cost | The unit cost fell and quality held | No guardrail on quality |

If the epic is a mix (a migration with a regulatory date), pick the type that decides *done*
and treat the other as a constraint.

## Edge cases

| Situation | What to do |
|---|---|
| The request is a solution ("add SSO", "build a dashboard") | Write the problem from the user's side and mark it an assumption. Keep the solution in scope only if it is a real constraint. If you cannot say who is hurt, ask (impact mapping, in `methods.md`). |
| A fixed date (law, contract, event) | The date is fixed, so scope flexes. Name the minimum that meets the obligation, tag stories Core or Enhancement, and say plainly what is cut first if the date slips. |
| Several teams or owners | One accountable owner for the outcome. Slice by capability, not by team, and tag each story with the team that does it. Put the cross-team contract in an early story and give every cross-team dependency an owner. |
| It changes behaviour that existing users or data depend on | Read the current code. List the behaviours that must not change as regression criteria. Cover migration of existing data, the default for existing users, backwards compatibility and how users are told. |
| It must go live gradually | State the rollout (flag, percentage, cohort), who can turn it off, what happens to data created under the new path if it is rolled back, and the flag's removal as a closing condition. |
| The outcome cannot be measured today | The baseline is "to be measured" and a story adds the instrumentation. If it cannot be measured at all, say the outcome is qualitative and name the evidence that stands in for it (support-ticket themes, interviews), without making up a number. |
| The metric takes too long to move | Add a leading signal that moves sooner, and set the review point after the lagging one can be seen. |
| It depends on a decision nobody has made (pricing, legal, vendor, architecture) | Record an open question with an owner and a needed-by point, and put a decision story or spike early. Do not assume the answer. |
| It depends on a third party | Name the owner, what happens if they are late, and a fallback. Exercise the integration in the walking skeleton, not at the end. |
| It touches personal or regulated data | Note what data, retention, consent and residency, and put the legal or security review in dependencies. Flag it for review; do not state a legal conclusion. |
| Personas or stakeholders conflict | Pick one primary user, treat the others as constraints or out of scope, and record the trade-off. |
| The problem is unvalidated (no evidence anyone has it) | Say the evidence is missing and do not invent any. Make the first story a learning slice, such as a prototype or interviews, before a build. |
| It would exceed about 12 stories or a quarter | Split at the seam where an outcome could ship alone, write the first epic and list the others as candidates. Never "Part 1" and "Part 2". |
| It overlaps an existing epic | Link, do not duplicate. Propose narrowing the scope or merging. |
| It may be stopped or deprioritised midway | Vertical slices make this safe. State what the product looks like if the epic stops after the walking skeleton and after each Core story. |
| An epic already exists and needs changes | The skill is create-only. Show the proposed changes as a diff and let the user apply them. |

## Metric pitfalls

| Pitfall | Example | Fix |
|---|---|---|
| Output instead of outcome | "Ship SSO" | The change it should cause: "Share of enterprise logins that use SSO" |
| No guardrail | "Increase sign-ups" while activation quietly falls | Pair every target with a metric that must not get worse |
| Guardrail with an invented threshold | "Failures stay under 0.1%" with no data behind it | The target is "no worse than baseline" until the baseline is measured. Do not state a threshold nobody gave you |
| Vanity metric | Page views, total registered users | A ratio or a cohort that reflects behaviour: activated within 7 days, active per account |
| Not attributable | Seasonality or another release moves it too | Name a baseline period, a comparison group or a staged rollout, so the change can be told apart |
| Nobody collects the baseline | "Baseline: to be measured", and then nothing | An owner and a story that measures it, early |
| Measure becomes the target | Support tickets closed per day | Pair with a quality signal, such as reopened tickets |
| Too many | Eight headline metrics | One outcome metric, a leading signal and one or two guardrails |

## Before delivering: a short sweep

Ask these, and write the answer or "not applicable" where the epic does not need it:

- Who is **not** served: roles, plans, locales, assistive technology?
- What happens to existing users and data on day one?
- How is it turned off, and what happens to what it created?
- How will we know it works in production (a metric, an alert, who looks)?
- What does it cost to run, and who pays?
- Which reviews (security, privacy, legal) are needed, and how long do they take?
- What would make us stop?

Then run a pre-mortem (`methods.md`): it is the review date and the epic failed, so what are
the three likeliest reasons? Each becomes a risk, an assumption to test or an open question.

## Closing the epic

An epic closes on its outcome review, not on its last merge. It is closed when the epic
acceptance criteria are met, the flag is removed (or its permanent state decided), the old
path is retired, docs and runbooks are updated, and the review has been held and its decision
recorded (keep, iterate, stop). Leftover Enhancements are either ticketed as a new epic or
dropped on purpose.
