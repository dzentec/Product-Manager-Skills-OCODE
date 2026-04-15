---
description: Select what to build next using the right prioritization method for your context and constraints.
argument-hint: "<candidate initiatives, constraints, and decision context>"
---

# /prioritize

Prioritize initiatives with context-aware rigor. Not one-size-fits-all scoring.

## Invocation

```text
/prioritize Q2 backlog for activation, retention, and pricing experiments
/prioritize We have 12 requests and one sprint
/prioritize 5 roadmap candidates — help me choose the right 2 for Q3
```

## Workflow

### Step 1 — Choose the Right Framework
Use `skills/prioritization-advisor/SKILL.md`.

The advisor will ask:
- How many items are you prioritizing? (<5, 5-20, 20+)
- What's the primary decision driver? (Impact, effort, confidence, strategy alignment)
- Do you have data on customer value? (Quantitative vs. qualitative)
- Is there a politically mandatory item in the list?

**Framework options the advisor will recommend from:**

| Framework | Best for |
|---|---|
| RICE (Reach × Impact × Confidence ÷ Effort) | Data-rich environments, many items |
| ICE (Impact × Confidence × Ease) | Fast scoring, early-stage products |
| Weighted scoring | When multiple criteria must be balanced |
| Now/Next/Later | Strategic horizon planning, roadmap communication |
| Kano model | Feature tiers (basic, performance, delighters) |
| MoSCoW | Must/Should/Could/Won't for scope negotiation |

---

### Step 2 — Score the Items
Apply the chosen framework to each initiative:

1. For each item, ask the user to rate or estimate each dimension
2. Calculate composite scores
3. Produce a ranked table

**Output:** Ranked initiative table with scores and rationale

---

### Step 3 — Surface the Tradeoffs
After initial ranking:

- Identify any **confidence-impact inversions** (high-impact but low-confidence bets at the top)
- Flag **irreversible decisions** — these need more evidence before committing
- Call out **assumptions that would flip the ranking** if wrong

**Checkpoint:** Separate reversible from irreversible decisions. Identify assumptions that could flip ranking outcomes.

---

### Step 4 — Final Recommendation
Produce a recommendation with:

```markdown
## Recommendation

**Build next:** [Item A]
**Rationale:** [Why this wins on [scoring dimension]]
**Key assumption:** [What we're betting on]
**Risk:** [What happens if assumption is wrong]

**Defer:** [Item B] — revisit after [trigger/milestone]
**Kill (or descope):** [Item C] — not worth the trade-off because [reason]
```

---

## Output Artifacts

- Framework recommendation with rationale
- Scored and ranked initiative table
- Explicit tradeoffs and follow-up actions
- Decision record (what was chosen and why)

## Next Steps

- Run `/discover` for top risky bets before committing engineering
- Run `/plan-roadmap` for approved initiatives
- Run `/write-prd` for the immediate next initiative

---

## Skills Used

- `skills/prioritization-advisor/SKILL.md`
