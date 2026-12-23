# Finding the edge cases

Read this for any story that takes input, handles money, depends on time, touches shared
data or involves more than one person, and before the quality gate. Happy paths write
themselves; the defects live in the cases nobody wrote down.

## How to run the sweep

1. **Map the rules first** (Example Mapping, from Matt Wynne). Put the story at the top, then
   each business rule, then one concrete example per rule, then every **question** you cannot
   answer. Rules become criteria, examples become test data, and questions become open
   questions. The questions matter most: each is an edge case nobody has decided yet.
2. **Walk the probes below**, only the ones that could plausibly apply.
3. **Filter for proportion.** A probe earns a criterion if it can happen in this story and its
   failure would matter: lost data, wrong money, a security or privacy leak, a stuck user, a
   legal exposure. A harmless one goes to the deferred list. Thirty generic scenarios hide the
   five that matter.
4. **Record the outcome of each probe that could happen here**: a criterion (AC#), an open
   question, a neighbouring or new story, or an accepted risk. The ones that are not criteria
   go under **Edge cases not covered here** in the story. A probe that cannot happen in this
   story is dropped, not listed: a long list of "not applicable" rows is padding too.

## Probes

| Area | Probes |
|---|---|
| **Input** (the CORRECT checklist from *Pragmatic Unit Testing*: Conformance, Ordering, Range, Reference, Existence, Cardinality, Time) | Empty, null, whitespace only. Minimum, maximum, one past each. Wrong format. Leading and trailing spaces. Duplicates. Special characters, Unicode, emoji, right-to-left text, very long strings. Numbers: zero, negative, decimals and rounding, overflow. Pasted and autofilled values. Files: wrong type, empty, oversized, corrupt. |
| **Cardinality** (zero, one, many) | None (the empty state), exactly one (singular wording), many (pagination, performance). First and last item. |
| **State and lifecycle** | First use versus returning. Already done. A related item that was deleted, archived or deactivated. Data that changed after it was loaded. Abandoned halfway and resumed. Cancel and undo. Reopened. |
| **Concurrency and repetition** | Double click or double submit. The same action in two tabs or devices. Two people editing one record (last write wins, or a conflict message?). Retry after a timeout without creating a duplicate. A race between a check and the action it guards. |
| **Failure and environment** | Network lost mid-action. Timeout. Slow response (loading state). Dependency down (degraded mode). **Partial failure**: step 2 of 3 fails, so what is undone? Session expires mid-flow. Browser back, refresh or deep link. Offline. Rate limited. |
| **Time** | Timezones (stored versus shown). Daylight saving changes. Month end and leap day. Expiry to the exact second. Clock skew between systems. Scheduled versus immediate. Past and future dates. |
| **Money and quantity** | Currency and rounding rules. Tax. Partial refunds. Negative balances. Very large amounts. Limits. Idempotency key so a retry does not charge twice. |
| **Permissions and identity** | Each role. Signed out. Signed in but not allowed (including by direct URL or API, not just a hidden button). Another tenant's data. Suspended or deactivated account. Role changed mid-session. |
| **Security and abuse** (ask: how would a bad actor use this?) | Markup or script in free text. An error message that reveals whether an account exists. Repeated requests (brute force, scraping). Tampering with IDs or hidden fields. Sensitive data in URLs, logs or error text. Replaying an old request or link. |
| **Privacy and compliance** | What personal data is collected, for how long, with what consent. Deletion and export requests. Audit trail. Data residency. Flag for review; do not state a legal conclusion. |
| **Accessibility and inclusion** (the usual baseline is WCAG 2.2 AA; use the team's stated target) | Keyboard only. Visible focus and sensible focus order. Names and live announcements for screen readers. Contrast. Zoom to 200 percent and reflow. Reduced motion. Error identified by more than colour. Plain-language messages. |
| **Localisation** | Text that grows in translation. Date, number and currency formats. Right-to-left layout. Plurals. Names with one word, an apostrophe or non-Latin characters. Address formats. |
| **Platform** | The team's browser, device and OS matrix. Touch versus mouse. Small screens. Slow connections. Older app versions still in use. Backwards-compatible API changes. |
| **Data and migration** | Existing records with null or legacy values. Backfill. A schema change while the old version is still running. Large volumes. Import then export round trip. Duplicates. |
| **Operations** | How we know it works in production (a metric, a log, an alert). The flag on and off. Rollback. Whether support can see and repair a stuck case. |

## Turning a probe into a criterion

A probe is a question; a criterion is the decided answer, with a concrete value:

| Probe | Criterion seed |
|---|---|
| Double submit | Given a submission is in progress, when the customer presses Submit again, then only one record is created and the control stays disabled until the response arrives. |
| Partial failure | Given step 2 of the checkout fails after step 1 succeeded, then the step 1 charge is reversed and the customer sees "We could not complete your order" with their basket intact. |
| Account enumeration | Given an email address with no account, when it is submitted, then the same confirmation message is shown as for a known address. |
| Stale data | Given another person changed the record after it was opened, when the customer saves, then the save is refused with a message that the record changed, and their edits are kept. |

Where a probe needs a number you were not given (a limit, a lifetime, a rate), the criterion
names the behaviour and the number is an **open question**, not a guess.

## Keeping it bounded

- Group variations into one criterion with a table of examples, instead of one scenario per
  value. A table holds **one rule with different data**. It is not a way to carry several
  rules in one criterion: "only admins can invite", "the control is hidden" and "a demoted
  admin is refused" are three behaviours, however neatly they sit in a table.
- One criterion per behaviour, not per probe: several probes often resolve to the same
  behaviour.
- Count honestly. If the distinct behaviours exceed 8, split the story rather than bundling.
- If the sweep gives more than about 8 distinct behaviours, the story is too big. Keep the
  core path and the edge cases that threaten data, money or security, and split the rest
  into a follow-up story (simple first, then complex).

## Worked sweep: `1.3 FS [Account] Reset a forgotten password by email`

The lifetimes, limits and policies below are open questions, not values to copy.

| Probe | Decision |
|---|---|
| Email address with no account | **AC2**: same confirmation as for a known address, so existence is not revealed |
| Link used a second time | **AC4**: "This link has already been used", with a way to request a new one |
| Link expired | **AC3**: "This link has expired" with a way to request a new one. Open question: how long a link lives |
| Two reset emails requested in a row | **AC5**: only the newest link works |
| Many requests for one address | **Open question**: the rate limit. Behaviour once set: a neutral message, no email |
| New password rules and reuse | **AC6**: examples table of passwords against accepted or rejected. Open question: the policy |
| Other signed-in sessions after a reset | **Open question**: sign them out? Recommended, because the reset may follow a compromise |
| Email delayed or never arrives | **Deferred**: "resend" belongs to `1.4 FS [Account]` |
| Account suspended | **Open question**: which message is shown |
| Screen reader | **AC7**: errors and the confirmation are announced |
| Timezones | **Not applicable**: the lifetime is a duration, not a calendar date |

Seven criteria cover the probes that matter. The rest are visible as decisions, which is the
point: a reviewer can disagree with any row. The "Not applicable" row is shown only to
illustrate the sweep; do not carry such rows into the story's "not covered" list.
