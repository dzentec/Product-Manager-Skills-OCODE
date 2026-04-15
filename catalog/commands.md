# PM Commands Catalog

> Quick reference for all 7 slash commands available in OpenCode.

---

## Commands at a Glance

| Command | Description | Skills | Outputs |
|---|---|---|---|
| `/discover` | Full discovery loop: problem → opportunities → validation | problem-framing-canvas, discovery-interview-prep, opportunity-solution-tree, pol-probe-advisor, discovery-process | Discovery plan, interview guide, OST, experiment backlog |
| `/strategy` | Strategic positioning and product strategy | jobs-to-be-done, positioning-statement, product-vision | JTBD statement, positioning statement, strategic bets, product vision |
| `/write-prd` | Create a PRD for a validated solution | prd-development, user-story, acceptance-criteria | Full PRD, user stories, risk register |
| `/plan-roadmap` | Build a roadmap with OKRs and sequencing | roadmap-planning, epic-hypothesis, prioritization-advisor | Epic hypotheses, quarterly roadmap, "not this quarter" list |
| `/prioritize` | Choose what to build next | prioritization-advisor, feature-investment-advisor, recommendation-canvas | Framework recommendation, ranked items, decision record |
| `/leadership-transition` | PM→Director, Director→VP/CPO coaching | altitude-horizon-framework, director-readiness-advisor, vp-cpo-readiness-advisor, executive-onboarding-playbook | Gap assessment, readiness diagnostic, 30-60-90 plan |
| `/pm-help` | Find the right skill for your situation | (interactive finder across all 47 skills) | Skill recommendation + invocation template |

---

## When to Use Which Command

```
I don't know if there's a problem → /pm-help → /discover
I know the problem, need to decide → /prioritize
I'm committed to a solution → /write-prd
I need to plan multiple initiatives → /plan-roadmap
I need a strategic direction → /strategy
I'm navigating a career change → /leadership-transition
I'm not sure what I need → /pm-help
```

---

## Command Format

All commands work in OpenCode chat with optional context:

```
/discover <problem area>
/prioritize <context>
/write-prd <feature or solution>
/plan-roadmap <context>
/strategy <product area>
/leadership-transition [optional: current → target role]
/pm-help <plain English description>
```

---

## Command Files

All commands are defined in `.opencode/commands/`:

```
.opencode/commands/
├── discover.md
├── strategy.md
├── write-prd.md
├── plan-roadmap.md
├── prioritize.md
├── leadership-transition.md
└── pm-help.md
```

---

## Next Steps After Commands

| After running... | Likely next command |
|---|---|
| `/discover` | `/write-prd` (if solution is validated), `/prioritize` (if multiple options) |
| `/strategy` | `/plan-roadmap` (translate strategy to roadmap) |
| `/write-prd` | Stakeholder review → sprint planning |
| `/plan-roadmap` | `/write-prd` (for top slice), `/discover` (for risky items) |
| `/prioritize` | `/discover` (for risky bets), `/plan-roadmap` (for approved items) |
| `/leadership-transition` | Re-run quarterly for recalibration |
