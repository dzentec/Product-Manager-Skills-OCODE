# PM Skills for OpenCode

> **47 battle-tested PM frameworks** — adapted for [OpenCode](https://github.com/anomalyco/opencode).  
> Fork: [dzentec/Product-Manager-Skills-OCODE](https://github.com/dzentec/Product-Manager-Skills-OCODE) · Original: [deanpeters/Product-Manager-Skills](https://github.com/deanpeters/Product-Manager-Skills) · CC BY-NC-SA 4.0

---

## Quick Deploy (any new project)

### Windows (PowerShell)

```powershell
# One-liner — deploys core skills to current directory
irm https://raw.githubusercontent.com/dzentec/Product-Manager-Skills-OCODE/main/bootstrap.ps1 | iex

# Or with options:
.\bootstrap.ps1 -ProjectDir "D:\Projects\MyProduct" -SkillsPreset core
.\bootstrap.ps1 -SkillsPreset full     # all 47 skills (needs git)
.\bootstrap.ps1 -SkillsPreset minimal  # AGENTS.md + commands only
```

### Mac / Linux

```bash
# One-liner
curl -fsSL https://raw.githubusercontent.com/dzentec/Product-Manager-Skills-OCODE/main/bootstrap.sh | bash

# Or with options:
bash bootstrap.sh --dir /path/to/project --preset core
bash bootstrap.sh --preset full      # all 47 skills (needs git)
bash bootstrap.sh --preset minimal   # AGENTS.md + commands only
```

### Presets

| Preset | What you get | When to use |
|---|---|---|
| `core` | 7 commands + 9 local skills (default) | Starting a new PM project |
| `full` | 7 commands + all 47 local skills | Deep PM work, full library access |
| `minimal` | 7 commands + AGENTS.md only | Lightweight, reference GitHub skills on demand |

---

## After Bootstrap — Open in OpenCode

```bash
cd your-project
opencode
```

Then type:

```
/pm-help I need to understand why enterprise customers churn
/discover Reduce onboarding drop-off for new SMB users
/prioritize We have 12 requests and one sprint
```

---

## What This Is

A library of 47 Product Management skills that teach **both you and your AI agent** how to do PM work at a professional level. You learn the *why*. Your agent executes the *how*. Everyone gets better.

Built on frameworks from Teresa Torres, Geoffrey Moore, Amazon, MITRE, and more.

---

## Available Commands

| Command | What it does | Skills it uses |
|---|---|---|
| `/discover` | Full discovery loop: problem → opportunities → validation | discovery-interview-prep, problem-framing-canvas, opportunity-solution-tree, pol-probe-advisor, discovery-process |
| `/strategy` | Strategic positioning and product strategy | jobs-to-be-done, competitive-analysis, product-vision |
| `/write-prd` | Create a PRD for a validated solution | prd-development, user-story, acceptance-criteria |
| `/plan-roadmap` | Build a roadmap with OKRs | roadmap-planning, okr-framework, stakeholder-mapping |
| `/prioritize` | Prioritize backlog with the right framework | prioritization-advisor, rice-scoring, kano-model |
| `/leadership-transition` | PM→Director or Director→VP/CPO coaching | altitude-horizon-framework, director-readiness-advisor, vp-cpo-readiness-advisor |
| `/pm-help` | Interactive skill finder | (all skills) |

---

## Skill Library

**47 skills** across three types:

| Type | Count | Example |
|---|---|---|
| Component | 20 | `user-story`, `jobs-to-be-done`, `epic-hypothesis` |
| Interactive | 20 | `prioritization-advisor`, `pol-probe-advisor`, `director-readiness-advisor` |
| Workflow | 7 | `prd-development`, `discovery-process`, `roadmap-planning` |

→ See [`catalog/skills-by-type.md`](catalog/skills-by-type.md) for the full list.

---

## Design Philosophy

> **ABC — Always Be Coaching**

Every skill serves two audiences equally:
1. **The human PM** — building judgment and understanding *why* the framework works
2. **The AI agent** — executing the work at a professional level

Stripping explanation to tighten output is a defect, not an improvement.

---

## Docs

- [`START_HERE.md`](START_HERE.md) — 60-second onboarding
- [`docs/Using PM Skills with OpenCode.md`](docs/Using%20PM%20Skills%20with%20OpenCode.md) — Full guide
- [`catalog/skills-by-type.md`](catalog/skills-by-type.md) — Complete skill library
- [`catalog/commands.md`](catalog/commands.md) — Command reference

---

## License

CC BY-NC-SA 4.0 · Original: [deanpeters/Product-Manager-Skills](https://github.com/deanpeters/Product-Manager-Skills)
