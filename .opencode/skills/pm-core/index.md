# PM Skills Index — Core Context

> This file is loaded as context for the OpenCode agent. It provides a compact index of all 47 PM skills with their types and trigger descriptions.

---

## How to Use Skills

Each skill lives at `skills/<skill-name>/SKILL.md`. Reference a skill in chat:

```
Using skills/prioritization-advisor/SKILL.md, help me choose between RICE and ICE for a 12-item backlog.
```

Or invoke a command that chains multiple skills:
```
/discover Reduce onboarding drop-off for new SMB users
```

---

## Interactive Skills (20)
*Ask adaptive questions, offer numbered recommendations.*

| Skill | Trigger — use when... |
|---|---|
| `discovery-interview-prep` | Preparing for customer discovery interviews with goal, segment, and constraints |
| `problem-framing-canvas` | Need to clarify a messy problem before solutioning (MITRE framework) |
| `prioritization-advisor` | Choosing what to build next — selects the right framework for your context |
| `pol-probe-advisor` | Selecting the right validation experiment (Probe-of-Light) |
| `director-readiness-advisor` | Preparing, interviewing, newly landed, or recalibrating as a Director |
| `vp-cpo-readiness-advisor` | Navigating the Director→VP/CPO leadership transition |
| `feature-investment-advisor` | Evaluating financial returns on a feature investment |
| `acquisition-channel-advisor` | Choosing customer acquisition channels for growth |
| `finance-based-pricing-advisor` | Setting pricing strategy grounded in financial metrics |
| `context-engineering-advisor` | Designing AI product context architecture |
| `agent-orchestration-advisor` | Designing multi-agent workflow coordination |
| `business-health-diagnostician` | Assessing SaaS business health across 32 key metrics |
| `channel-performance-advisor` | Diagnosing acquisition channel performance issues |
| `epic-breakdown-advisor` | Breaking oversized epics into shippable slices |
| `workshop-facilitation` | Facilitating any structured discovery or planning workshop |

---

## Component Skills (20)
*Individual deliverables — templates and artifacts.*

| Skill | Trigger — use when... |
|---|---|
| `user-story` | Writing user stories with proper acceptance criteria |
| `jobs-to-be-done` | Defining what customers are trying to accomplish and why alternatives fail |
| `problem-statement` | Formalizing a validated problem for PRDs or roadmaps |
| `proto-persona` | Creating a lightweight research persona for discovery targeting |
| `positioning-statement` | Writing competitive positioning (Geoffrey Moore format) |
| `opportunity-hypothesis` | Turning an insight into a testable opportunity statement |
| `epic-hypothesis` | Turning a roadmap initiative into a falsifiable hypothesis |
| `recommendation-canvas` | Documenting a product decision with rationale and tradeoffs |
| `okr-framework` | Writing well-formed Objectives and Key Results |
| `saas-finance-metrics` | Template covering 32 essential SaaS financial metrics |
| `saas-unit-economics` | Unit economics calculations (CAC, LTV, payback period) |
| `saas-growth-metrics` | Growth accounting: new, retained, expanded, churned MRR |
| `altitude-horizon-framework` | PM→Director transition mental model: altitude/horizon axes |
| `product-vision` | Writing a product vision statement |
| `stakeholder-mapping` | Mapping stakeholders by interest and influence |
| `competitive-analysis` | Structured competitor research template |
| `acceptance-criteria` | Writing Given/When/Then acceptance criteria |
| `interview-synthesis` | Synthesizing customer interview findings into insights |
| `release-notes` | Writing clear and compelling release notes |
| `metrics-selection` | Choosing the right success metric for an initiative |

---

## Workflow Skills (7)
*Multi-step end-to-end processes.*

| Skill | Trigger — use when... |
|---|---|
| `discovery-process` | Running a full end-to-end product discovery cycle |
| `prd-development` | Writing a complete Product Requirements Document |
| `roadmap-planning` | Building a sequenced, outcome-aligned product roadmap |
| `opportunity-solution-tree` | Mapping desired outcomes → opportunities → solutions → experiments |
| `workshop-facilitation` | Facilitating any structured PM workshop or working session |
| `executive-onboarding-playbook` | 30-60-90 day playbook for VP/CPO transitions |
| `skill-creator` | Creating new PM skills for this library (meta-skill) |

---

## Available Commands (7 slash commands)

| Command | Skills that power it |
|---|---|
| `/discover` | problem-framing-canvas, discovery-interview-prep, opportunity-solution-tree, pol-probe-advisor, discovery-process |
| `/strategy` | jobs-to-be-done, positioning-statement, product-vision |
| `/write-prd` | prd-development, user-story, acceptance-criteria |
| `/plan-roadmap` | roadmap-planning, epic-hypothesis, prioritization-advisor |
| `/prioritize` | prioritization-advisor, feature-investment-advisor, recommendation-canvas |
| `/leadership-transition` | altitude-horizon-framework, director-readiness-advisor, vp-cpo-readiness-advisor, executive-onboarding-playbook |
| `/pm-help` | All skills (interactive finder) |

---

## Skill Format Reference

All skills have this YAML frontmatter:
```yaml
---
name: skill-name
description: "One-line trigger description (≤200 chars)"
intent: >-
  Richer purpose for the agent (2-3 sentences)
type: component | workflow | interactive
best_for:
  - "Situation 1"
scenarios:
  - "Example invocation"
---
```

**Naming rules:** `name` ≤ 64 chars, folder name must match `name`.
