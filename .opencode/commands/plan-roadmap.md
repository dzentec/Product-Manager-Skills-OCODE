---
description: Turn strategy and validated opportunities into a sequenced roadmap with clear tradeoffs and OKR alignment.
argument-hint: "<time horizon, goals, and candidate initiatives>"
---

# /plan-roadmap

Create a roadmap that reflects strategy, risk, and delivery reality.

## Invocation

```text
/plan-roadmap Q3-Q4 plan for enterprise reporting and permissions
/plan-roadmap 2026 product roadmap for our analytics suite
/plan-roadmap H1 roadmap with activation and retention as primary OKRs
```

## Workflow

### Step 1 — Build Roadmap Context
Use `skills/roadmap-planning/SKILL.md`.

Ask the user:
- What time horizon? (Quarter, Half, Year)
- What are the 2-3 primary business outcomes this roadmap must deliver?
- What candidate initiatives are already on the list?
- What constraints exist? (Team size, dependencies, tech debt load)

**Output:** Context doc — outcomes × initiatives × constraints

---

### Step 2 — Convert Initiatives to Epic Hypotheses
For each initiative, ask the user to formulate:

```
If we build [initiative],
we believe [target customer] will [behavior change],
which will result in [measurable outcome].
We'll know this worked when [metric] changes by [amount] within [timeframe].
```

This separates "we're building it" from "we believe it will work." Every roadmap item should have a hypothesis.

**Output:** Epic hypothesis table (initiative → assumption → evidence → confidence)

---

### Step 3 — Choose Prioritization Framework
Use `skills/prioritization-advisor/SKILL.md`.

Ask:
- How much confidence do you have in each initiative? (High/Med/Low)
- Are any items politically mandatory (must ship regardless)?
- What's the biggest risk — effort overrun or wrong bet?

**Output:** Framework recommendation (RICE, ICE, Weighted Scoring, Now/Next/Later)

---

### Step 4 — Sequence and Slice
For each top initiative:
- Break into quarterly release slices
- Identify the minimum slice that validates the hypothesis
- Note dependencies and sequencing risk

**Output:** Quarterly sequenced roadmap

---

### Step 5 — Make Tradeoffs Explicit
For every item NOT on the roadmap, document briefly:
- What it is
- Why it's not prioritized now
- When it might be revisited

This is as important as what's on the roadmap.

---

## Output Artifacts

- Roadmap context doc (outcomes × initiatives × constraints)
- Epic hypothesis table
- Prioritized, sequenced quarterly roadmap
- "Not this quarter" list with rationale

## Next Steps

- Run `/write-prd` for the top roadmap slice
- Run `/discover` for high-uncertainty initiatives before committing

---

## Skills Used

- `skills/roadmap-planning/SKILL.md`
- `skills/prioritization-advisor/SKILL.md`
