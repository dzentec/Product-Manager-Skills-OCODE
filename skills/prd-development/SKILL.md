---
name: prd-development
description: Build a structured PRD that connects problem, users, solution, and success criteria. Use when turning discovery notes into an engineering-ready document for a major initiative.
intent: >-
  Guide product managers through structured PRD creation by orchestrating problem framing, user research synthesis, solution definition, and success criteria into a cohesive document. Moves from scattered notes and Slack threads to a clear, comprehensive PRD that aligns stakeholders, provides engineering context, and serves as a source of truth.
type: workflow
theme: pm-artifacts
best_for:
  - "Writing a complete PRD from scratch"
  - "Structuring product requirements for an engineering handoff"
  - "Documenting a major new feature before development begins"
scenarios:
  - "I need a PRD for a new AI-powered recommendation feature"
  - "I've completed a discovery sprint and need to turn the findings into a PRD my engineers can act on"
estimated_time: "60-120 min"
---

Guide product managers through structured PRD (Product Requirements Document) creation. This workflow orchestrates 8 phases over 2-4 days, referencing component and interactive skills at each phase.

This is not a waterfall spec — it's a living document that captures strategic context, customer problems, proposed solutions, and success criteria, evolving as you learn.

### What a PRD Answers
1. What problem are we solving?
2. For whom?
3. Why now?
4. What are we building?
5. How will we measure success?
6. What are the requirements?
7. What are we NOT building?

### Anti-Patterns
- **Not a detailed spec:** PRDs frame the problem/solution; they don't specify UI pixel-by-pixel
- **Not waterfall:** PRDs evolve as you learn; they're not frozen contracts
- **Not a substitute for collaboration:** PRDs complement conversation, not replace it

---

## PRD Template

```markdown
# [Feature/Product Name] PRD

## 1. Executive Summary
[One-paragraph: problem + solution + impact]

## 2. Problem Statement
- Who has this problem?
- What is the problem? (symptoms + evidence)
- Why is it painful?
- Evidence (customer quotes, data, support tickets)

## 3. Target Users & Personas
- Primary persona: [Name, role, goals, pain points]
- Secondary personas: [if applicable]
- Jobs-to-be-done: [JTBD statement]

## 4. Strategic Context
- Business goals / OKRs this supports
- Why now? (urgency rationale)
- Competitive landscape (how competitors address this)

## 5. Solution Overview
[High-level description, 2-3 paragraphs, not pixel-level spec]
[User flows or wireframes if needed]

## 6. Success Metrics
| Metric | Current | Target | Timeline |
|---|---|---|---|
| Primary: [metric] | [baseline] | [goal] | [date] |
| Secondary: [metric] | | | |
| Guardrail: [metric — what must NOT regress] | | | |

## 7. User Stories & Requirements
[Epic hypothesis]
[User stories with Gherkin acceptance criteria]
[Edge cases and constraints]

## 8. Out of Scope
[Explicit exclusions with brief rationale for each]

## 9. Dependencies & Risks
[Technical and external dependencies]
[Top 3-5 risks with mitigations]

## 10. Open Questions
[Unresolved decisions with owner and target date]
```

---

## Workflow (8 Phases)

### Phase 1: Executive Summary (30 min)
**Format:** "We're building [solution] for [persona] to solve [problem], which will result in [impact]."

Write this first (forces clarity), but refine it last (after other sections are complete).

---

### Phase 2: Problem Statement (60 min)
Use `skills/problem-framing-canvas/SKILL.md` or `skills/discovery-interview-prep/SKILL.md` output.

Include:
- **Who** has the problem (specific persona)
- **What** the problem is (symptoms, not solutions)
- **Why** it's painful (user and business impact)
- **Evidence** (customer quotes, analytics, support tickets)

---

### Phase 3: Target Users & Personas (30 min)
Use `skills/proto-persona/SKILL.md` and `skills/jobs-to-be-done/SKILL.md`.

---

### Phase 4: Strategic Context (45 min)
- Link the feature to one or more business OKRs
- Add "why now" rationale
- Note competitive context if relevant

---

### Phase 5: Solution Overview (60 min)
- High-level description (2-3 paragraphs)
- Key features or workflow steps
- User flows or wireframes (attached or linked)
- Keep this high-level — let design own UI details

---

### Phase 6: Success Metrics (30 min)
Identify:
- **Primary metric** — The ONE thing this feature must move
- **Secondary metrics** — Additional indicators to monitor
- **Guardrail metrics** — Metrics that must NOT regress

---

### Phase 7: User Stories & Requirements (90-120 min)
Use `skills/user-story/SKILL.md` for each capability.

For each story:
```markdown
As a [persona],
I want to [action],
so that [desired outcome].

Acceptance Criteria:
- Scenario: [description]
- Given: [preconditions]
- When: [trigger]
- Then: [expected outcome]
```

---

### Phase 8: Out of Scope + Dependencies (30 min)
For every out-of-scope item: explain briefly why it's excluded and when it might be revisited.

For dependencies: list what must be true before engineering starts.

---

## Workflow Timeline

```
Day 1 (2-3 hrs):
├─ Phase 1: Executive Summary (30 min)
├─ Phase 2: Problem Statement (60 min)
├─ Phase 3: Target Users & Personas (30 min)
└─ Phase 4: Strategic Context (45 min)

Day 2 (3-4 hrs):
├─ Phase 5: Solution Overview (60 min)
├─ Phase 6: Success Metrics (30 min)
└─ Phase 7: User Stories (90 min)

Day 3 (1-2 hrs):
├─ Phase 8: Out of Scope + Dependencies (30 min)
└─ Review & Refine (60 min)

Day 4 (Optional):
└─ Stakeholder Review & Approval
```

---

## Common Pitfalls

### Pitfall 1: PRD Written in Isolation
**Consequence:** No buy-in, team doesn't understand rationale.
**Fix:** Collaborate on Phase 7 (user stories) with design + eng.

### Pitfall 2: No Evidence in Problem Statement
**Consequence:** Team questions whether problem is real.
**Fix:** Always include customer quotes, analytics, and support ticket data.

### Pitfall 3: Solution Too Prescriptive
**Consequence:** Removes design collaboration, becomes waterfall spec.
**Fix:** Keep Phase 5 high-level; let design own UI details.

### Pitfall 4: No Success Metrics
**Consequence:** Can't validate if feature succeeded.
**Fix:** Always define at least one primary metric (what you're optimizing for).

### Pitfall 5: Out of Scope Not Documented
**Consequence:** Scope creep, stakeholders expect features not planned.
**Fix:** Explicitly document what's NOT being built and why.

---

## References

- `skills/problem-framing-canvas/SKILL.md` — Phase 2 input
- `skills/discovery-interview-prep/SKILL.md` — Phase 2 input
- `skills/jobs-to-be-done/SKILL.md` — Phase 3 input
- `skills/user-story/SKILL.md` — Phase 7 execution
- `skills/opportunity-solution-tree/SKILL.md` — Source of validated solution
- Martin Eriksson, "How to Write a Good PRD" (2012)
- Marty Cagan, *Inspired* (2017) — Product spec principles
