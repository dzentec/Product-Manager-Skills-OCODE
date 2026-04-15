---
description: Run a structured discovery flow from problem framing through opportunity mapping and validation planning.
argument-hint: "<problem, opportunity, or feature area>"
---

# /discover

Run a full discovery loop without manually stitching together skills.

## Invocation

```text
/discover Reduce onboarding drop-off for new SMB users
/discover Why are enterprise customers churning after 6 months?
/discover We want to enter the HR analytics market
```

## Workflow

Follow these steps in sequence. At each step, read the referenced skill before proceeding.

### Step 1 — Frame the Problem
Use `skills/problem-framing-canvas/SKILL.md`.

Ask the user:
- What is the problem as they understand it (symptoms, not solutions)?
- Why hasn't it been solved yet?
- What assumptions might they be making?

**Checkpoint:** Produce a refined problem statement and a "How Might We" question before moving to Step 2.

---

### Step 2 — Plan Discovery Research
Use `skills/discovery-interview-prep/SKILL.md`.

Ask the user:
- What is the research goal (problem validation, churn investigation, feature prioritization)?
- Who is the target customer segment?
- What constraints exist (time, customer access)?

Generate an interview plan tailored to their constraints.

**Checkpoint:** Confirm target user and business outcome before moving to Step 3.

---

### Step 3 — Map Opportunities
Use `skills/opportunity-solution-tree/SKILL.md`.

Walk through the Opportunity Solution Tree:
- Desired outcome → opportunity nodes → solution nodes
- Map 2-3 opportunity areas from the HMW question

**Checkpoint:** Produce a prioritized list of opportunity areas.

---

### Step 4 — Select Validation Probes
Use `skills/pol-probe-advisor/SKILL.md`.

For each top opportunity:
- Identify the key assumption to test
- Recommend a Probe-of-Light (PoL) experiment
- Prioritize the top 2-3 experiments by risk × effort

**Checkpoint:** Prioritize top 2-3 assumptions by risk. Choose fast experiments before committing engineering.

---

### Step 5 — Synthesize Execution Plan
Use `skills/discovery-process/SKILL.md`.

Produce a concrete discovery plan:
- Research schedule (who to talk to, when)
- Experiment backlog (ordered by risk)
- Decision criteria (what would make you build vs. kill)

---

## Output Artifacts

- Refined problem statement + HMW question
- Customer interview plan
- Opportunity Solution Tree (top 3 nodes)
- Validation experiment backlog (prioritized)

## Next Steps

- Run `/write-prd` for the most promising validated solution
- Run `/prioritize` when multiple solution paths survive validation
- Run `/strategy` if this discovery reveals a positioning opportunity

---

## Skills Used

- `skills/problem-framing-canvas/SKILL.md`
- `skills/discovery-interview-prep/SKILL.md`
- `skills/opportunity-solution-tree/SKILL.md`
- `skills/pol-probe-advisor/SKILL.md`
- `skills/discovery-process/SKILL.md`
