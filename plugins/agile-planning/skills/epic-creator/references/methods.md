# Methods behind the epic

Read this when the request is vague, slicing is stuck, or the metrics feel soft. Each method
answers a question the skill needs answered. Use the lightest one that does the job, not all
of them.

| Method | Reach for it when | How it shows up in the epic |
|---|---|---|
| **Impact mapping** (Gojko Adzic) | The request is a solution and the goal is unclear | Walk Why (the goal), Who (the people who can help or hinder it), How (the behaviour change needed from them), What (the deliverables). Goal and actors fill Problem and Users, the behaviour change fills the hypothesis, and deliverables become scope and stories. A deliverable with no path back to the goal is out of scope. |
| **Jobs to be done** | Personas feel artificial | Write the situation and the motivation: "When ..., I want to ..., so I can ...". Use it to sharpen Problem and Users. |
| **Outcome hypothesis** (Lean UX) | Always | The "We believe ... We will know ..." sentence in the template. If you cannot finish the second sentence, the outcome is not yet measurable. |
| **HEART** (Happiness, Engagement, Adoption, Retention, Task success) with goals, signals and metrics | Choosing user-centred metrics | Pick the one or two dimensions the epic moves. For each, state the goal, the signal that shows it and the metric. The other dimensions become guardrails. |
| **Guardrail metrics** | Any numeric target | Pair each target with a metric that must not get worse. |
| **Story mapping** (Jeff Patton) | Slicing is stuck | Lay the user's steps across in order, list the options under each step, then draw the thinnest path across as the walking skeleton. Later slices are the next passes. |
| **Walking skeleton** (tracer bullet) | Always, for the first story | The thinnest end-to-end path, crude but real, that proves the layers connect. |
| **Pre-mortem** (Gary Klein) | The risk section is thin | "It is the review date and this failed. Why?" List the three likeliest reasons. Each becomes a risk, an assumption to test or an open question. |
| **Kano and MoSCoW** | Marking the cut line | Core is what the outcome cannot do without (must, basic expectation). Enhancement is should or could. "Won't" goes under non-goals. If everything is a must, challenge it. |
| **Appetite** (Shape Up) | Scope keeps growing to fill the time | State how much time the outcome is worth, then shape the scope to fit. Cut scope; do not extend time. |
| **Opportunity solution tree** (Teresa Torres) | Several solutions could serve one outcome | Keep solutions as options under the outcome. The epic commits to one and records why. |
| **Enabler epics** (as in SAFe: exploration, architecture, infrastructure, compliance) | Migration, platform or compliance work | See the types table in `epic-edge-cases.md`. |
| **RICE or WSJF** | Choosing between epics, not inside one | Out of scope for this skill. Most inputs are unknown at drafting time, so do not invent scores. Say they are the next step if several candidates compete. |
