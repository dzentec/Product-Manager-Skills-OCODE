---
description: Create a Product Requirements Document (PRD) from a validated solution idea. Use after discovery, not before.
argument-hint: "<feature, solution, or initiative name>"
---

# /write-prd

Create a PRD for a solution that has survived discovery validation.

> **Anti-pattern:** Don't run `/write-prd` before `/discover`. A PRD for an unvalidated solution is a fiction document.

## Invocation

```text
/write-prd Login flow redesign for mobile
/write-prd Automated invoice reminders for freelancers
/write-prd Self-serve onboarding for SMB customers
```

## Workflow

### Step 1 — Gather Context
Before writing, ask the user for:

1. **Problem statement** — What problem does this solve? (Ideally from `/discover`)
2. **Target customer** — Who is this for? (Segment, persona)
3. **Success metric** — How will you know it worked? (1-3 measurable outcomes)
4. **Constraints** — Timeline, team size, integration limits?
5. **Scope decision** — What's explicitly OUT of scope?

---

### Step 2 — Write the PRD
Use `skills/prd-development/SKILL.md`.

Follow the standard PRD structure:

```markdown
# [Feature Name] PRD

## Problem Statement
[From discovery — why this, why now, why us]

## Goals & Success Metrics
| Metric | Current | Target | Timeline |
|---|---|---|---|
| [Metric 1] | [Baseline] | [Goal] | [Date] |

## Target Customer
[Persona, segment, JTBD]

## Solution Overview
[2-3 paragraph description of what we're building]

## User Stories
[From /write-prd → user-story skill]

## Out of Scope
[Explicit exclusions with brief rationale]

## Open Questions
[Unresolved decisions with owner and deadline]

## Assumptions & Risks
[Top 3-5 assumptions and what happens if they're wrong]
```

---

### Step 3 — Write User Stories
Use `skills/user-story/SKILL.md` for each major capability.

For each story:
```
As a [persona],
I want to [action],
So that [benefit].

Acceptance Criteria:
- Given [context], when [trigger], then [outcome]
```

---

### Step 4 — Identify Risks
Ask:
- What are the top 3 assumptions in this PRD?
- What would make you stop building this?
- What's the minimum to validate this with real users?

---

## Output Artifacts

- Full PRD (problem → goals → solution → stories → risks)
- 3-5 user stories with acceptance criteria
- Risk/assumption register

## Next Steps

- Run `/prioritize` if multiple solutions are competing for engineering time
- Share PRD for stakeholder review before sprint planning
- Reference from sprint planning as acceptance criteria source

---

## Skills Used

- `skills/prd-development/SKILL.md`
- `skills/user-story/SKILL.md`
