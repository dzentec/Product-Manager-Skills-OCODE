---
name: jobs-to-be-done
description: Uncover customer jobs, pains, and gains in a structured JTBD format. Use when clarifying unmet needs, repositioning a product, or improving discovery and messaging.
intent: >-
  Systematically explore what customers are trying to accomplish (functional, social, emotional jobs), the pains they experience, and the gains they seek. Use this framework to uncover unmet needs, validate product ideas, and ensure your solution addresses real motivations—not just surface-level feature requests.
type: component
best_for:
  - "Early-stage discovery before you know the solution"
  - "Validating product-market fit"
  - "Competitive analysis — what are customers hiring competitors for?"
  - "Marketing messaging — speak to jobs, not features"
scenarios:
  - "Help me understand what our SMB customers are really trying to accomplish"
  - "Why are enterprise users hiring our competitor instead of us?"
  - "I need to write product messaging for a new segment"
---

Systematically explore what customers are trying to accomplish (functional, social, emotional jobs), the pains they experience, and the gains they seek.

This is not a survey—it's a structured lens for understanding *why* customers "hire" your product and what would make them "fire" it.

### The Three-Part JTBD Structure

**1. Customer Jobs**
- **Functional jobs:** Tasks customers need to perform (e.g., "send an invoice")
- **Social jobs:** How customers want to be perceived (e.g., "look professional to clients")
- **Emotional jobs:** Emotional states customers seek or avoid (e.g., "feel confident in my work")

**2. Pains**
- **Challenges:** Obstacles customers face
- **Costliness:** What's too expensive in time, money, or effort
- **Common mistakes:** Errors customers make that could be prevented
- **Unresolved problems:** Gaps in current solutions

**3. Gains**
- **Expectations:** What would exceed current solutions
- **Savings:** Time, money, or effort reductions that delight
- **Adoption factors:** What increases likelihood of switching
- **Life improvement:** How a solution makes life easier or more enjoyable

### Why This Structure Works
- **Separates job from solution:** "Communicate with my team" (job) ≠ "email" (solution)
- **Reveals underlying motivations:** Functional job may be "track expenses," but emotional job is "feel in control of finances"
- **Surfaces hidden competition:** Customers "hire" non-obvious alternatives (pen and paper, spreadsheets, workarounds)
- **Prioritizes by intensity:** Not all pains are equal—focus on the most acute

### Anti-Patterns
- **Not a feature wishlist:** "I want AI, automation, and dashboards" is not a job
- **Not demographics:** "Millennials want mobile-first" is a persona trait, not a job
- **Not generic:** "Be more productive" is too vague—dig into *which* tasks and *why*
- **Not one-dimensional:** Focusing only on functional jobs misses social/emotional motivations

---

## Step 1: Define Context

Before exploring JTBD, clarify:
- **Target customer segment:** Who are you studying? (reference `skills/proto-persona/SKILL.md`)
- **Situation:** In what context does the job arise? (e.g., "When managing a project deadline...")
- **Current solutions:** What do they use today? (competitors, workarounds, doing nothing)

---

## Step 2: Explore Customer Jobs

### Functional Jobs
**Ask:** "What tasks are you trying to complete?"

```markdown
Functional Jobs:
- [Task 1 — verb-driven, solution-agnostic]
- [Task 2]
- [Task 3]
```

Quality checks:
- **Verb-driven:** "Coordinate tasks" not "have a dashboard"
- **Solution-agnostic:** "Communicate with remote teammates" not "use Slack"
- **Specific:** "Track business expenses for tax deductions" not "manage finances"

### Social Jobs
**Ask:** "How do you want to be perceived by others?"

```markdown
Social Jobs:
- [How customer wants to be perceived — who is the audience?]
```

Examples: "Be seen as a strategic thinker by my exec team" · "Appear responsive and reliable to clients"

### Emotional Jobs
**Ask:** "What emotional state do you want to achieve or avoid?"

```markdown
Emotional Jobs:
- [Emotional state sought or avoided]
```

Examples: "Feel confident I'm not missing important details" · "Avoid the anxiety of manual data entry errors"

---

## Step 3: Identify Pains

```markdown
Pains:
  Challenges:
    - [Obstacle 1]
  Costliness (time/money/effort):
    - [What's too expensive]
  Common mistakes:
    - [Frequent preventable error]
  Unresolved problems:
    - [Gap in current solutions]
```

---

## Step 4: Uncover Gains

```markdown
Gains:
  Expectations (what would delight):
    - [Expectation 1]
  Savings (time/money/effort):
    - [Saving 1]
  Adoption factors (why they'd switch):
    - [Factor 1]
  Life improvement:
    - [How life gets better]
```

---

## Step 5: Prioritize and Validate

- **Rank pains by intensity:** Which pains are acute vs. mild annoyances?
- **Identify must-have vs. nice-to-have gains:** What would drive adoption?
- **Cross-reference personas:** Do different segments have different jobs/pains/gains?
- **Validate with data:** Survey a broader audience to confirm JTBD insights

---

## Example

**Context:** Freelancers who invoice 5+ clients monthly

```markdown
Functional Jobs:
- Track billable hours across multiple clients
- Generate and send professional invoices
- Follow up on late payments without awkward conversations

Social Jobs:
- Look professional and reliable to clients
- Appear organized and in control of their business

Emotional Jobs:
- Feel confident money isn't slipping through the cracks
- Avoid the anxiety of chasing late payments manually

Pains:
  Challenges: Tools don't talk to each other (time tracker ≠ invoicing tool)
  Costliness: Creating invoices manually takes 2-3 hours per month
  Unresolved: No tool follows up on late payments automatically

Gains:
  Savings: Reduce invoice creation from 2 hours to 10 minutes
  Life improvement: Could take on more clients without more admin overhead
```

---

## Common Pitfalls

### Pitfall 1: Confusing Jobs with Solutions
**Symptom:** "I need to use Slack" / "I need AI analytics"
**Fix:** Ask "Why?" 5 times. "I need Slack" → "To communicate" → "To avoid project delays."

### Pitfall 2: Generic Jobs
**Symptom:** "Be more productive" / "Save time"
**Fix:** "Save time" → "Reduce time spent generating monthly reports from 8 hours to 1 hour."

### Pitfall 3: Ignoring Social/Emotional Jobs
**Symptom:** Only documenting functional jobs
**Fix:** Explicitly ask "How would solving this make you feel?" or "Who would notice if you solved this?"

### Pitfall 4: Fabricating JTBD Without Research
**Symptom:** Filling out the template based on assumptions
**Fix:** Conduct switch interviews, contextual inquiries, or problem validation interviews first.

### Pitfall 5: Treating All Pains as Equal
**Symptom:** Listing 20 pains without prioritization
**Fix:** Ask "If we only solved one pain, which would have the biggest impact?"

---

## References

- `skills/proto-persona/SKILL.md` — Defines who has these jobs/pains/gains
- `skills/problem-statement/SKILL.md` — JTBD informs the "Trying to" and "But" sections
- `skills/discovery-interview-prep/SKILL.md` — Use to gather JTBD data through interviews
- Clayton Christensen, *Competing Against Luck* (2016)
- Tony Ulwick, *Outcome-Driven Innovation* (2016)
- Alexander Osterwalder, *Value Proposition Canvas* (2014)
