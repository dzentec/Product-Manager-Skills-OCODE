---
name: problem-framing-canvas
description: Guide teams through MITRE's Problem Framing Canvas. Use when you need a clearer problem statement before jumping to solutions.
intent: >-
  Guide product managers through the MITRE Problem Framing Canvas process by asking structured questions across three phases: Look Inward (examine your own assumptions and biases), Look Outward (understand who experiences the problem and who doesn't), and Reframe (synthesize insights into an actionable problem statement and "How Might We" question). Use this to ensure you're solving the right problem before jumping to solutions.
type: interactive
best_for:
  - "Clarifying a messy problem before solutioning"
  - "Surfacing assumptions and overlooked stakeholders"
  - "Creating a bias-resistant problem statement in a workshop"
scenarios:
  - "Run a Problem Framing Canvas for our mobile retention issue"
  - "Help me reframe this stakeholder request before we build anything"
  - "We need a clearer problem statement for onboarding drop-off"
---

Guide product managers through the MITRE Problem Framing Canvas — a three-phase structured process for understanding any problem before proposing solutions.

This is not a solution brainstorm—it's a problem framing tool that broadens perspective, challenges assumptions, and produces a clear, equity-driven problem statement.

### The Three Phases

```
┌─────────────────────────────────────────────────────┐
│ PHASE 1: LOOK INWARD                                │
│ - What is the problem? (symptoms)                  │
│ - Why haven't we solved it?                        │
│ - How are we part of the problem?                  │
└─────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────┐
│ PHASE 2: LOOK OUTWARD                               │
│ - Who experiences the problem? When/where?         │
│ - Who else has it? Who doesn't?                    │
│ - Who's been left out?                             │
│ - Who benefits when problem exists/doesn't?        │
└─────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────┐
│ PHASE 3: REFRAME                                    │
│ - Stated another way, the problem is: [restatement]│
│ - How might we [action] as we aim to [objective]?  │
└─────────────────────────────────────────────────────┘
```

### Why This Works
- **Broadens perspective:** Forces you to look beyond your own assumptions
- **Equity-driven:** Centers marginalized voices and asks "who's been left out?"
- **Challenges biases:** Requires explicit examination of assumptions before framing problem
- **Actionable output:** Produces HMW statement ready for solution exploration

### Anti-Patterns
- **Not a solution brainstorm:** Canvas frames the problem; solutions come later
- **Not a feature request list:** Focuses on underlying problems, not surface symptoms
- **Not a one-person exercise:** Requires diverse perspectives to challenge groupthink

---

## Phase 1: Look Inward

**Q1: What is the problem? (Describe symptoms)**

1. Customer pain point — "Customers struggle with [specific task/outcome]"
2. Business metric problem — "We're seeing [metric decline]"
3. Stakeholder request — "Stakeholders say we need [feature/change]"
4. Observed behavior — "We've noticed [pattern/trend]"

---

**Q2: Why haven't we solved it?**

1. It's new — Problem recently emerged
2. It's hard — Technically complex or resource-intensive
3. It's low priority — Other initiatives took precedence
4. Lack of resources — Not enough budget, people, or time
5. Lack of authority — Can't make the decision or get buy-in
6. A systemic inequity — Problem disproportionately affects marginalized groups

---

**Q3: How are we part of the problem?**

1. Assuming we know what customers want — Not validated with real users
2. Optimizing for ourselves, not users — Building what's easy for us
3. Overlooking specific user segments — Focused on majority, ignored edge cases
4. Solution-first thinking — Jumped to "we need [feature X]" before understanding root problem

---

## Phase 2: Look Outward

**Q4: Who experiences the problem? When, where, consequences?**

Prompt the user to describe:
- **Who:** Specific personas, user segments, or roles
- **When:** Triggering events or contexts
- **Where:** Physical or digital locations
- **Consequences:** Impact on users (time lost, missed deadlines, churn)

---

**Q5: Who else has this problem? Who doesn't?**

- Who else has it: Other companies, industries, or domains with similar problems
- How do they deal with it: Workarounds, solutions, or adaptations
- Who doesn't have it: Counter-examples (what makes them different?)

---

**Q6: Who's been left out? Who benefits?**

- Who's been left out: Marginalized voices, edge cases, overlooked stakeholders
- Who benefits when problem exists: Who gains from the status quo?
- Who benefits when problem doesn't exist: Who loses if problem is solved?

---

## Phase 3: Reframe

**Q7: Restate the problem**

Template:
> "The problem is: [Who] struggles to [accomplish what] because [root cause], which leads to [consequence]. This affects [specific segments] and has been overlooked because [bias/assumption from Phase 1]."

Example:
> "The problem is: Non-technical small business owners struggle to activate our product during onboarding because we use jargon-heavy UI, which leads to 60% abandonment within 24 hours. This disproportionately affects solopreneurs and has been overlooked because our team optimizes for enterprise users."

---

**Q8: Create "How Might We" statement**

Template:
> "How might we [action that addresses the problem] as we aim to [objective/desired condition]?"

Example:
> "How might we guide non-technical users through onboarding with plain-language prompts as we aim to increase activation from 40% to 70%?"

---

## Output: Problem Framing Canvas

```markdown
# Problem Framing Canvas: [Problem Name]

## Phase 1: Look Inward
**Problem (symptoms):** [Q1]
**Why unsolved:** [Q2]
**How we're part of it:** [Q3]

## Phase 2: Look Outward
**Who experiences it:** [Q4 — Who/When/Where/Consequences]
**Who else has it:** [Q5]
**Who's been left out:** [Q6]
**Who benefits:** [Q6]

## Phase 3: Reframe
**Stated another way:** [Q7 restatement]
**How Might We:** [Q8 HMW statement]

## Next Steps
1. Validate with users: `skills/discovery-interview-prep/SKILL.md`
2. Map opportunities: `skills/opportunity-solution-tree/SKILL.md`
3. Formalize: `skills/problem-statement/SKILL.md`
```

---

## Common Pitfalls

### Pitfall 1: Skipping "Look Inward"
**Consequence:** Groupthink persists, assumptions unchallenged.
**Fix:** Force explicit discussion of assumptions and biases (Q2-Q3).

### Pitfall 2: Ignoring "Who Benefits" Question
**Consequence:** Miss political dynamics, resistance to change.
**Fix:** Always ask "Who loses if this problem is solved?"

### Pitfall 3: Generic Problem Statement
**Consequence:** HMW statement isn't actionable.
**Fix:** Make problem specific (who, what, when, consequence, root cause).

### Pitfall 4: HMW Statement Too Narrow
**Symptom:** "How might we add a mobile app?"
**Fix:** Keep HMW broad: "How might we enable mobile-first users to access core workflows on any device?"

---

## References

- `skills/discovery-interview-prep/SKILL.md` — Validate reframed problem with customers
- `skills/opportunity-solution-tree/SKILL.md` — Use HMW to generate solution options
- MITRE Innovation Toolkit, "Problem Framing Canvas v3" (2021)
- Stanford d.school, "How Might We" statements
