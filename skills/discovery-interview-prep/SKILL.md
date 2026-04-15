---
name: discovery-interview-prep
description: Plan customer discovery interviews with the right goal, segment, constraints, and method. Use when preparing interviews for problem validation, churn research, or new product ideas.
intent: >-
  Guide product managers through preparing for customer discovery interviews by asking adaptive questions about research goals, customer segments, constraints, and methodologies. Use this to design effective interview plans, craft targeted questions, avoid common biases, and maximize learning from limited customer access—ensuring discovery interviews yield actionable insights rather than confirmation bias or surface-level feedback.
type: interactive
theme: discovery-research
best_for:
  - "Designing a customer discovery interview plan"
  - "Choosing the right interview methodology for your goals and constraints"
  - "Preparing for research with limited customer access"
scenarios:
  - "I need to interview 5 enterprise customers about why they churned in the last 90 days"
  - "I'm validating a new product idea with a 2-week deadline and cold outreach only"
  - "I want to understand why users aren't activating on our core feature"
estimated_time: "15-20 min"
---

Guide product managers through preparing for customer discovery interviews by asking adaptive questions about research goals, customer segments, constraints, and methodologies. Use this to design effective interview plans, craft targeted questions, avoid common biases, and maximize learning from limited customer access—ensuring discovery interviews yield actionable insights rather than confirmation bias or surface-level feedback.

This is not a script generator—it's a strategic prep process that outputs a tailored interview plan with methodology, question framework, and success criteria.

### The Discovery Interview Prep Flow
An interactive process that:
1. Gathers product/problem context (marketing materials, assumptions)
2. Defines research goals (what you're trying to learn)
3. Identifies target customer segment and access constraints
4. Recommends interview methodology (Jobs-to-be-Done, problem validation, switch interviews, etc.)
5. Generates interview framework with questions, biases to avoid, and success metrics

### Why This Works
- **Goal-driven:** Aligns interview approach to what you need to learn
- **Adaptive:** Adjusts methodology based on product stage (idea vs. existing product) and access constraints
- **Bias-aware:** Highlights common pitfalls (leading questions, confirmation bias, solution-first thinking)
- **Actionable:** Outputs interview guide ready to use

### Anti-Patterns (What This Is NOT)
- **Not a user testing script:** Discovery = learning problems; testing = validating solutions
- **Not a sales demo:** Don't pitch—listen and learn
- **Not surveys at scale:** Deep qualitative interviews (5-10 people), not broad surveys (100+ people)

### When to Use This
- Starting product discovery (validating problem space)
- Repositioning an existing product (understanding new market)
- Investigating churn or drop-off (retention interviews)
- Evaluating feature ideas before building
- Preparing for customer development sprints

### When NOT to Use This
- User testing a prototype (use usability testing frameworks instead)
- Quantitative research at scale (use surveys, analytics)
- When you already know the problem (move to solution validation)

---

### Facilitation Protocol
Use `workshop-facilitation` protocol for this skill:
- Session heads-up + entry mode (Guided, Context dump, Best guess)
- One-question turns with plain-language prompts
- Progress labels (e.g., Context Q1/4, Q2/4...)
- Numbered recommendations at decision points (3-5 options)
- Quick-select numbered response options including `Other (specify)`

This interactive skill asks **up to 4 adaptive questions**, offering **3-4 enumerated options** at each step.

---

### Step 0: Gather Context (Before Questions)

Before we design your interview plan, let's gather context:

**For Your Own Product (Existing or Planned):**
- Problem hypothesis or product concept description
- Target customer segment (if known)
- Existing research (support tickets, churn data, user feedback)
- Key assumptions you're trying to validate

**For Investigating an Existing Problem:**
- Customer complaints, support tickets, or churn reasons
- Hypotheses about why customers leave or struggle

**If Exploring a New Problem Space:**
- Find similar products or competitor reviews (G2, Capterra, Reddit)
- We'll use these to frame hypotheses

You can paste this content directly, or we can proceed with a brief description.

---

### Question 1: Research Goal

"What's the primary goal of these discovery interviews?"

**Offer 4 enumerated options:**

1. **Problem validation** — "Confirm that a problem exists and is painful enough to solve" (for new product ideas)
2. **Jobs-to-be-Done discovery** — "Understand what customers are trying to accomplish and why current solutions fail" (for product strategy)
3. **Retention/churn investigation** — "Figure out why customers leave or don't activate" (for existing products with churn issues)
4. **Feature prioritization** — "Validate which problems/features matter most to customers" (for roadmap planning)

Or describe your own research goal (be specific: what question are you trying to answer?).

---

### Question 2: Target Customer Segment

"Who are you interviewing? (Be as specific as possible.)"

**Offer 4 enumerated options (adapted based on Q1):**

1. **People who experience the problem regularly** — High pain frequency
2. **People who've tried to solve it** — Understand failures and alternatives  
3. **People in the target segment regardless of problem awareness** — Uncover latent needs
4. **People who've recently experienced the problem** — Fresh memory (e.g., churned in last 30 days)

Or describe your specific target segment (role, company size, behaviors).

---

### Question 3: Constraints

"What constraints are you working with?"

1. **Limited access** — Can only interview 5-10 customers in 2 weeks
2. **Existing customer base** — Have 100+ active customers, can recruit easily
3. **Cold outreach required** — No existing customers; recruit from LinkedIn/communities
4. **Internal stakeholders only** — Interview sales/support teams (proxy research)

---

### Question 4: Interview Methodology

"Based on your goal, target segment, and constraints, here are recommended approaches:"

1. **Problem validation interviews (Mom Test style)** — Ask about past behavior, not hypotheticals. "Tell me about the last time you [experienced the problem]."
2. **Jobs-to-be-Done (JTBD) interviews** — Focus on what customers are trying to accomplish. "What were you trying to get done? What alternatives did you consider?"
3. **Switch interviews** — Interview customers who recently switched from a competitor. "What prompted you to look for a new solution?"
4. **Timeline/journey mapping interviews** — Walk through their entire experience chronologically.

Choose a number, combine approaches (e.g., "1 & 2"), or describe your own methodology.

---

### Output: Interview Plan Template

After collecting responses, generate a tailored interview plan:

```markdown
# Discovery Interview Plan

**Research Goal:** [From Q1]
**Target Segment:** [From Q2]
**Constraints:** [From Q3]
**Methodology:** [From Q4]

## Core Questions (30-40 minutes)
1. [Question] — [Rationale]
   - Follow-up: [dig deeper]
   - Avoid: [leading version]

## Biases to Avoid
1. Confirmation bias: Don't ask "Don't you think X is a problem?"
2. Leading questions: Don't ask "Would you use this?"
3. Hypothetical questions: Don't ask "If we built Y, would you pay?"

## Success Criteria
✅ You hear specific stories, not generic complaints
✅ You uncover past behavior, not hypothetical wishes
✅ You identify patterns across 3+ interviews
✅ You're surprised by something
```

---

## Common Pitfalls

### Pitfall 1: Asking What Customers Want
**Symptom:** "What features do you want us to build?"
**Consequence:** You get feature requests, not problems. Customers don't know solutions.
**Fix:** Ask about past behavior: "Tell me about the last time you struggled with X."

### Pitfall 2: Pitching Instead of Listening
**Symptom:** Spending 20 minutes explaining your product idea.
**Consequence:** Customer feels obligated to be nice. No honest feedback.
**Fix:** Don't mention your solution until the last 5 minutes (if at all).

### Pitfall 3: Interviewing the Wrong People
**Symptom:** Interviewing friends or people who don't experience the problem.
**Consequence:** Polite feedback, not real insights.
**Fix:** Interview people who experience the problem regularly and recently.

### Pitfall 4: Stopping at 1-2 Interviews
**Symptom:** "We talked to 2 people, they liked it, let's build!"
**Consequence:** Small sample = confirmation bias.
**Fix:** Interview 5-10 people minimum. Look for patterns, not one-off feedback.

---

## References

- `skills/problem-framing-canvas/SKILL.md` — Frame problem before interviews
- `skills/jobs-to-be-done/SKILL.md` — JTBD methodology
- `skills/opportunity-solution-tree/SKILL.md` — Map opportunities after interviews
- Rob Fitzpatrick, *The Mom Test* (2013)
- Teresa Torres, *Continuous Discovery Habits* (2021)
