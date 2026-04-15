---
name: opportunity-solution-tree
description: Build an Opportunity Solution Tree from outcomes to opportunities, solutions, and tests. Use when a stakeholder request needs problem framing before you decide what to build.
intent: >-
  Guide product managers through creating an Opportunity Solution Tree (OST) by extracting target outcomes from stakeholder requests, generating opportunity options (problems to solve), mapping potential solutions, and selecting the best proof-of-concept (POC) based on feasibility, impact, and market fit. Avoids "feature factory" syndrome and premature convergence on ideas.
type: interactive
best_for:
  - "Moving from vague stakeholder requests to structured discovery"
  - "Clarifying vague OKRs or strategic goals"
  - "Aligning team on what outcomes you're driving before choosing solutions"
scenarios:
  - "Our exec says we need to improve trial-to-paid conversion. Help me map opportunities."
  - "A stakeholder requested a new mobile app. Help me reframe this as opportunities."
  - "We need to reduce churn. Use OST to explore the problem space."
---

Guide product managers through creating an Opportunity Solution Tree (OST): start with a desired outcome, explore multiple opportunity areas (customer problems), generate solution options for each, then select the best POC to validate first.

This is not a roadmap generator—it's a structured discovery process that prevents jumping to solutions before understanding the problem space.

### What is an OST?

An OST (Teresa Torres, *Continuous Discovery Habits*) connects four levels:

```
          Desired Outcome (1)
                 |
     +-----------+-----------+
     |           |           |
Opportunity  Opportunity  Opportunity (3 problem areas)
     |           |           |
   +-+-+       +-+-+       +-+-+
   | | |       | | |       | | |
  S1 S2 S3    S1 S2 S3    S1 S2 S3 (9 solution options)
      |
 Experiment (test before building)
```

### Why This Works
- **Outcome-driven:** Starts with business goal, not feature requests
- **Divergent before convergent:** Explores multiple opportunities before picking solutions
- **Problem-focused:** Opportunities are problems, not solutions disguised as problems
- **Testable:** Each solution maps to an experiment, not just "build it and ship"

### Anti-Patterns
- **Not a feature list:** "We should build dark mode" is not an opportunity
- **Not solution-first:** Don't start with "we should build X"—start with "customers struggle with Y"
- **Not waterfall planning:** OST is a discovery tool, not a project plan
- **Not a one-time exercise:** OSTs evolve as you learn from experiments

---

## Interactive Flow (5 Steps)

### Step 0: Gather Context

Before building the OST, share:
- The stakeholder request or strategic initiative
- Any existing materials (PRD drafts, OKRs, research findings)
- Product context (competitor reviews, support tickets, usage data)

---

### Question 1: Extract Desired Outcome

"What's the desired outcome for this initiative?"

1. **Revenue growth** — Increase ARR, expand revenue from existing customers
2. **Customer retention** — Reduce churn, increase activation, improve stickiness
3. **Customer acquisition** — Increase sign-ups, trial conversions, new user growth
4. **Product efficiency** — Reduce support costs, decrease time-to-value

Or describe your specific desired outcome (be measurable: "Increase trial-to-paid conversion from 15% to 25%").

---

### Question 2: Identify 3 Opportunity Areas

Based on the desired outcome and context, generate **3 opportunity areas** — each is a customer problem that *could* drive the outcome:

```markdown
Opportunity 1: [Name]
Problem: [Customer struggle, pain point, or unmet need]
Evidence: [Data, quotes, support tickets, research]

Opportunity 2: [Name]
Problem: [...]
Evidence: [...]

Opportunity 3: [Name]
Problem: [...]
Evidence: [...]
```

Ask: "Which opportunity feels most critical to explore first?"

---

### Question 3: Generate 3 Solutions per Selected Opportunity

For the selected opportunity, propose **3 solution ideas**:

```markdown
Solution 1: [Name]
What it is: [Brief description]
Hypothesis: "If we [do X], then [outcome] will change from [A] to [B]"
Experiment: [How to validate without full build]

Solution 2: [...]
Solution 3: [...]
```

---

### Question 4: Evaluate Solutions for POC (Feasibility × Impact × Market Fit)

Score each solution:

| Solution | Feasibility (1-5) | Impact (1-5) | Market Fit (1-5) | Total |
|---|---|---|---|---|
| Solution 1 | | | | |
| Solution 2 | | | | |
| Solution 3 | | | | |

- **Feasibility:** 1 = months of work, 5 = days/weeks
- **Impact:** 1 = minimal outcome movement, 5 = major shift
- **Market Fit:** 1 = customers don't care, 5 = customers actively request this

**Recommend the top POC** with rationale.

---

### Question 5: Define Experiment

"How will you test this solution?"

1. **A/B test** — Build MVP, split traffic, compare conversion vs. control
2. **Prototype + usability test** — Watch users attempt to use it, gather qualitative feedback
3. **Manual concierge test** — Run the solution manually with 20 users, no dev work

---

## Output Template

```markdown
# Opportunity Solution Tree

## Desired Outcome
Outcome: [Measurable goal]
Target Metric: [Specific number/percentage]
Why it matters: [Business rationale]

## Opportunity Map

### Opportunity 1: [Name]
Problem: [Description]
Evidence: [From research]

Selected Solutions:
1. [Solution A] — Hypothesis: ... — Experiment: ...
2. [Solution B] — ...
3. [Solution C] — ...

## Selected POC
Opportunity: [Name]
Solution: [Name]

Hypothesis: "If we [X], then [metric] will [change] from [A] to [B] because [reasoning]."
Experiment: [Type, participants, duration, success criteria]
Scores: Feasibility [X] × Impact [X] × Market Fit [X] = [Total]

## Next Steps
1. Build experiment: [Action]
2. Run experiment: [Action]
3. Measure: [Metric]
4. Decide: [Build if success | Kill if failure | Pivot to Solution 2]
```

---

## Common Pitfalls

### Pitfall 1: Opportunities Disguised as Solutions
**Symptom:** "Opportunity: We need a mobile app"
**Fix:** Reframe as customer problem: "Mobile-first users can't access the product on the go."

### Pitfall 2: Jumping to One Solution
**Symptom:** "We know the solution is [X], just need to build it"
**Fix:** Generate at least 3 solutions per opportunity. Force divergence before convergence.

### Pitfall 3: Vague Outcome
**Symptom:** "Desired Outcome: Improve user experience"
**Fix:** "Increase NPS from 30 to 50" or "Reduce onboarding drop-off from 60% to 40%."

### Pitfall 4: No Experiments
**Symptom:** Picking a solution and moving straight to roadmap
**Fix:** Every solution must map to an experiment before committing engineering.

### Pitfall 5: Analysis Paralysis
**Symptom:** Generating 20 opportunities, 50 solutions, never picking one
**Fix:** Limit to 3 opportunities, 3 solutions each. Pick a POC, run the experiment.

---

## References

- `skills/problem-framing-canvas/SKILL.md` — Frame the problem before building the OST
- `skills/discovery-interview-prep/SKILL.md` — Validate opportunities through customer interviews
- `skills/pol-probe-advisor/SKILL.md` — Choose the right validation experiment type
- Teresa Torres, *Continuous Discovery Habits* (2021)
