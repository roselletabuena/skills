# Story variants

Read this when the request is a spike, a story with no screen, a story the user already has,
or a technical enabler. The title format, links and quality gate in `SKILL.md` still apply.

## Spike

Use when an unknown blocks sizing or starting. A spike ends in an answer, not in shippable
code.

```markdown
# <ORDER> <STACK> [<FEATURE>] Find out whether <question>

- **Question**: one sentence, answerable yes or no, or by choosing between options
- **Why it blocks**: what cannot be sized or started until it is answered
- **Time box**: for the team to set. The spike stops at the box even if unanswered
- **Output**: a written answer with evidence and a recommendation, not production code
- **Decision it informs**: who decides, and between which options
- **Done when**: the answer is written and shared, and the follow-on stories are drafted or
  the epic is changed
```

There are no Given/When/Then criteria. If the spike would end in production code, it is a
story. Set the tracker's issue type to Spike if the project has one.

## Stories with no screen

Name a real role in "As a", never "the system". The role changes what the criteria must cover.

| Kind | Role to name | Criteria to include |
|---|---|---|
| **Enabler** | The developer, operator or user who benefits | A testable before-and-after, not "refactor X". Never a layer slice that delivers nothing alone |
| **API or `BE`** | A named caller: "the mobile app", "a partner integrator" | The contract (status codes, response shape, error format), authorisation, idempotency on retry, pagination and limits, backwards compatibility, rate limiting |
| **Data, pipeline or migration** | An analyst, a downstream consumer or the operator | Reconciliation against the source (counts, checksums), handling of bad records, a safe re-run, backfill, rollback, volume |
| **Infrastructure** | The on-call engineer or the developer | Deploy, rollback, failure of a dependency, observability (metric, log, alert), permissions, cost |
| **Removal or deprecation** | The consumers of the thing being removed | No remaining callers, data archived or migrated, redirects, notice period, how users are told |

A **bug** is not a story. Offer a bug report (steps, expected, actual, environment). If the
bug shows a criterion that a shipped story was missing, say which one, so it is added.

## Job stories

Only when the project already uses them: "When <situation>, I want to <motivation>, so I can
<outcome>". Keep the same title format, criteria and links. Do not mix forms within an epic.

## Refining an existing story

When the user hands you a story and asks you to improve it:

1. Read it, its parent epic and its siblings.
2. Run the quality gate on it and note what fails.
3. Write the revised story, keeping the original's **key, ORDER and intent**.
4. List each change and the reason, briefly, so the author can reject any of them.
5. If a change alters meaning (scope, role or benefit), ask before making it.
6. Put anything you cannot resolve under open questions. Never edit the tracker ticket, and
   never edit someone else's story to make yours fit.

## Splitting by edge-case seam

When the edge-case sweep (`edge-case-catalog.md`) pushes a story past about 8 distinct
behaviours, split along the seam rather than cutting the edge cases. Keep the core path and
whatever threatens data, money or security in the first story, and move the variations into a
follow-up that depends on it (simple, then complex). Do not drop a risky edge case to make a
story fit.
