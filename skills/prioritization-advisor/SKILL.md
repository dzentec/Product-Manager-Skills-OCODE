---
name: prioritization-advisor
description: Choose a prioritization framework based on stage, team context, and stakeholder needs. Use when deciding between RICE, ICE, value/effort, or another scoring approach.
intent: >-
  Guide product managers in choosing the right prioritization framework by asking adaptive questions about product stage, team context, decision-making needs, and stakeholder dynamics. Use this to avoid "framework whiplash" or applying the wrong framework. Outputs a recommended framework with implementation guidance tailored to your context.
type: interactive
best_for:
  - "Choosing the right prioritization framework for a team or stage"
  - "Deciding between RICE, ICE, value/effort, and similar models"
  - "Reducing debate about how to prioritize competing work"
scenarios:
  - "Which prioritization framework should my startup use right now?"
  - "Help me choose between RICE and value/effort for roadmap planning"
  - "We keep arguing about prioritization. Recommend a framework."
---

Guide product managers in choosing the right prioritization framework by asking adaptive questions about product stage, team context, decision-making needs, and stakeholder dynamics.

This is not a scoring calculator—it's a **decision guide** that matches prioritization frameworks to your specific situation.

### Framework Landscape

**Scoring frameworks:**
- **RICE** (Reach, Impact, Confidence, Effort) — Data-driven, requires metrics
- **ICE** (Impact, Confidence, Ease) — Lightweight, gut-check scoring
- **Value vs. Effort** (2×2 matrix) — Quick wins vs. strategic bets
- **Weighted Scoring** — Custom criteria with stakeholder input

**Strategic frameworks:**
- **Kano Model** — Classify features by customer delight (basic, performance, delight)
- **Opportunity Scoring** — Rate importance vs. satisfaction gap
- **MoSCoW** (Must, Should, Could, Won't) — Forcing function for hard choices

**Contextual frameworks:**
- **Cost of Delay** — Urgency-based (time-sensitive features)
- **Now / Next / Later** — Horizon-based (strategic communication)
- **Story Mapping** — User journey-based (narrative flow)

### Why This Works
- **Context-aware:** Matches framework to product stage, team maturity, data availability
- **Anti-dogmatic:** No single "best" framework—it depends on your situation
- **Actionable:** Provides implementation steps, not just framework names

### Anti-Patterns
- **Not a universal ranking:** Frameworks aren't "better" or "worse"—they fit different contexts
- **Not a replacement for strategy:** Frameworks execute strategy; they don't create it
- **Not set-it-and-forget-it:** Reassess as your product matures

---

## Interactive Flow (4 Adaptive Questions)

### Question 1: Product Stage

"What stage is your product in?"

1. **Pre-product/market fit** — Searching for PMF; experimenting rapidly; unclear what customers want (need speed)
2. **Early PMF, scaling** — Found initial PMF; growing fast; adding features to retain/expand (balancing speed + quality)
3. **Mature product, optimization** — Established market; incremental improvements; competing on quality/features (data-driven)
4. **Multiple products/platform** — Portfolio of products; cross-product dependencies; complex stakeholder needs

---

### Question 2: Team Context

"What's your team and stakeholder environment like?"

1. **Small team, limited resources** — 3-5 engineers, 1 PM, need to focus ruthlessly (need simple, fast framework)
2. **Cross-functional team, aligned** — Product, design, engineering aligned; clear goals (can use data-driven frameworks)
3. **Multiple stakeholders, misaligned** — Execs, sales, customers all have opinions; need transparent process
4. **Large org, complex dependencies** — Multiple teams, shared roadmap, cross-team dependencies

---

### Question 3: Decision-Making Need

"What's the primary challenge you're trying to solve with prioritization?"

1. **Too many ideas, unclear which to pursue** — Backlog is 100+ items; need to narrow to top 10
2. **Stakeholders disagree on priorities** — Sales wants features, execs want strategic bets, engineering wants tech debt
3. **Lack of data-driven decisions** — Prioritizing by gut feel; want metrics-based process
4. **Hard tradeoffs between strategic bets vs. quick wins** — Balancing long-term vision vs. short-term needs

---

### Question 4: Data Availability

"How much data do you have to inform prioritization?"

1. **Minimal data** — New product, no usage metrics, few customers to survey (gut-based frameworks)
2. **Some data** — Basic analytics, customer feedback, but no rigorous data collection (lightweight scoring)
3. **Rich data** — Usage metrics, A/B tests, customer surveys, clear success metrics (data-driven frameworks)

---

## Recommendation Output Template

```markdown
# Prioritization Framework Recommendation

**Your context:**
- Product Stage: [Q1]
- Team Context: [Q2]
- Decision Need: [Q3]
- Data Availability: [Q4]

## Recommended Framework: [Framework Name]

**Why this fits:**
- [Rationale tied to product stage]
- [Rationale tied to team context]
- [Rationale tied to data availability]

**How to implement:**
1. [Step 1 with example]
2. [Step 2 with example]
3. [Step 3 — calculate or decide]
4. [Step 4 — review and adjust]

**Example scoring table:**
| Item | [Dim 1] | [Dim 2] | [Dim 3] | Score |
|---|---|---|---|---|
| Feature A | ... | ... | ... | ... |

**Alternative if this doesn't fit:** [Second-choice framework + rationale]

**Reassess when:** [Trigger conditions]
```

---

## Worked Example: Good Fit (Early PMF → RICE)

**Answers:** Early PMF + cross-functional aligned team + wants data-driven decisions + has some data

**Recommendation: RICE**

| Feature | Reach | Impact | Confidence | Effort | RICE |
|---|---|---|---|---|---|
| Email reminders | 5,000 | 2 | 70% | 1 | 7,000 |
| Mobile app | 10,000 | 3 | 60% | 6 | 3,000 |
| Dark mode | 8,000 | 1 | 90% | 0.5 | 14,400 |

**Priority:** Dark mode > Email reminders > Mobile app (despite mobile having high Reach/Impact, Effort kills the score)

---

## Worked Example: Wrong Fit Caught (Pre-PMF + RICE = No)

**Answers:** Pre-PMF + small team + too many ideas + minimal data

**Recommendation: ICE or Value/Effort Matrix** — Not RICE.

Why not RICE: No usage data to estimate Reach; overhead is too heavy for a 3-person team searching for PMF.

---

## Common Pitfalls

### Pitfall 1: Wrong Framework for Stage
**Symptom:** Pre-PMF startup using weighted scoring with 10 criteria.
**Fix:** Pre-PMF = ICE or Value/Effort; Scaling = RICE; Mature = Opportunity Scoring or Kano.

### Pitfall 2: Framework Whiplash
**Symptom:** Switching frameworks every quarter.
**Fix:** Stick with one framework for 6-12 months. Reassess only when stage/context changes.

### Pitfall 3: Treating Scores as Gospel
**Symptom:** "Feature A scored 8,000; Feature B scored 7,999, so A wins."
**Fix:** Use frameworks as input, not automation. PM judgment overrides scores when needed.

### Pitfall 4: Solo PM Scoring
**Symptom:** PM scores features alone, presents to team.
**Fix:** Collaborative scoring sessions — PM, design, and engineering score together.

### Pitfall 5: No Framework At All
**Symptom:** "We prioritize by whoever shouts loudest."
**Fix:** Pick *any* framework. Even imperfect structure beats HiPPO (Highest-Paid Person's Opinion).

---

## References

- `skills/user-story/SKILL.md` — Prioritized features become user stories
- `skills/roadmap-planning/SKILL.md` — Framework output feeds into roadmap
- Intercom, *RICE Prioritization* (2016)
- Noriaki Kano, *Kano Model* (1984)
