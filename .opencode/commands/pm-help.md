---
description: Find the right PM skill for your situation. Asks a few questions and recommends the best skill or command to use.
argument-hint: "<describe your PM challenge in plain English>"
---

# /pm-help

Interactive skill finder. Describe your situation in plain English and get specific recommendations.

## Invocation

```text
/pm-help I need to understand why enterprise customers churn after 6 months
/pm-help We have too many feature requests and don't know what to build
/pm-help I'm interviewing for a Director role next week
/pm-help We need to write a PRD but I'm not sure what the problem is yet
```

## Workflow

Ask the following questions **one at a time**. Use the answers to recommend the right command or skill.

---

### Question 1: What stage are you at?

1. **Exploring** — Not sure what to build or whether to build it (discovery phase)
2. **Deciding** — Know the problem, need to choose what to work on (prioritization)
3. **Defining** — Committed to a solution, need to write it up (PRD/spec)
4. **Planning** — Have initiatives, need to sequence them (roadmap)
5. **Positioning** — Need a strategy, vision, or competitive approach
6. **Growing** — Working on my PM career or leadership skills
7. **Other** — Something else (describe)

---

### Question 2 (adaptive based on Q1):

**If Exploring:**
"What are you trying to learn? Choose the closest description:"
1. Validate if a problem is real and painful enough to solve
2. Understand why customers churn or don't activate
3. Understand what customers are trying to accomplish (JTBD)
4. Explore a new market or opportunity space
5. Reframe a problem before jumping to solutions

**If Deciding:**
"What are you choosing between?"
1. Which features to build this sprint/quarter
2. Which of several strategy options to pursue
3. How to sequence a set of initiatives on a roadmap
4. Whether to build, buy, or partner

**If Defining:**
"Has the solution been validated with real customers?"
1. Yes — I have evidence this is the right solution
2. No — I'm writing a PRD for an unvalidated solution [⚠️ flag this]
3. Partially — I have some signal but not full validation

**If Planning:**
"What's the primary challenge?"
1. Choosing what goes on the roadmap
2. Communicating the roadmap to stakeholders
3. Aligning roadmap with OKRs

**If Growing:**
"What transition are you navigating?"
1. PM → Director (first management role)
2. Director → VP/CPO (executive transition)
3. Newly in a senior role, need 30-60-90 day plan
4. Preparing for a leadership interview

---

### Final: Make a Recommendation

Based on answers, recommend:

```markdown
## Recommended Starting Point

**Best command:** `/[command]`
**Why:** [1-2 sentence explanation tied to their situation]

**Key skill to reference:** `skills/[skill-name]/SKILL.md`
**What it does:** [trigger description]

**To try it now:**
```
/[command] [their situation in their words]
```

**Alternative if that's not quite right:**
- `/[command-2]` — [when to use instead]
- `skills/[skill-2]/SKILL.md` — [when to use directly]
```

---

## Skill Quick Reference

For urgent situations, recommend directly from this table:

| Situation | Skill or Command |
|---|---|
| I need to interview customers | `/discover` → `skills/discovery-interview-prep/SKILL.md` |
| I need to frame a problem | `skills/problem-framing-canvas/SKILL.md` |
| I need to map opportunities | `skills/opportunity-solution-tree/SKILL.md` |
| I need to understand JTBD | `skills/jobs-to-be-done/SKILL.md` |
| I need to prioritize | `/prioritize` → `skills/prioritization-advisor/SKILL.md` |
| I need to write a PRD | `/write-prd` → `skills/prd-development/SKILL.md` |
| I need user stories | `skills/user-story/SKILL.md` |
| I need a roadmap | `/plan-roadmap` → `skills/roadmap-planning/SKILL.md` |
| I need product strategy | `/strategy` → `skills/jobs-to-be-done/SKILL.md` |
| I need to validate an experiment | `skills/pol-probe-advisor/SKILL.md` |
| I'm moving into a Director role | `/leadership-transition` |
| I need to run a workshop | `skills/workshop-facilitation/SKILL.md` |

---

## Full Skill Catalog

See `catalog/skills-by-type.md` for all 47 skills organized by type.
