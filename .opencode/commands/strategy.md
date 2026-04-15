---
description: Build a product strategy — positioning, vision, and strategic bets — from market signals and customer insights.
argument-hint: "<product area, market, or strategic challenge>"
---

# /strategy

Build a clear product strategy before writing roadmaps or PRDs.

## Invocation

```text
/strategy Position our analytics product against Tableau for ops teams
/strategy We need a product vision for our new B2B offering
/strategy What should our platform strategy be for 2026?
```

## Workflow

### Step 1 — Understand the Job to Be Done
Use `skills/jobs-to-be-done/SKILL.md`.

Ask:
- What is the customer trying to accomplish?
- What current solutions do they use (and why do they fire them)?
- What "functional, social, emotional" jobs are they hiring your product for?

**Output:** JTBD statement + current solution landscape

---

### Step 2 — Competitive Positioning
Ask the user:
- Who are the 2-3 main competitors in this space?
- How do customers describe the difference between products?
- What is your current positioning (or lack thereof)?

**Reference:** Use `skills/positioning-statement/SKILL.md` if available locally, or the Geoffrey Moore "Crossing the Chasm" positioning template:

```
For [target customer], who [has a need],
[product name] is a [product category]
that [key benefit / reason to buy].
Unlike [competitor/alternative],
our product [primary differentiation].
```

**Output:** Draft positioning statement

---

### Step 3 — Strategic Bets
Ask:
- Given the JTBD and competitive landscape, what are 2-3 strategic bets?
- What would you have to believe for each bet to be correct?
- Which bet has the most evidence?

**Output:** Strategic bet table with assumptions + evidence

---

### Step 4 — Product Vision
Synthesize into a product vision statement:

```
[Company] believes that [target customer] deserves [desired future state].
We will get there by [strategic approach], validated when [measurable outcome].
```

---

## Output Artifacts

- JTBD statement + competitor landscape
- Positioning statement (Moore format)
- Strategic bets table (bet → assumption → evidence)
- Product vision statement (1 paragraph)

## Next Steps

- Run `/plan-roadmap` to translate strategy into a roadmap
- Run `/discover` if strategic bets need more evidence
- Run `/write-prd` for the first strategic initiative

---

## Skills Used

- `skills/jobs-to-be-done/SKILL.md`
- `skills/positioning-statement/SKILL.md` (if available)
- `skills/product-vision/SKILL.md` (if available)
