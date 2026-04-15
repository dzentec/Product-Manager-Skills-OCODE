# PM Skills — OpenCode Agent Instructions

> **Source:** Adapted from [deanpeters/Product-Manager-Skills](https://github.com/deanpeters/Product-Manager-Skills) for the [OpenCode](https://github.com/anomalyco/opencode) agent architecture.

---

## Operating Philosophy — Pedagogic and Practical in Equal Measure

As much as this repo is for adding PM skills to your agent, it's equally tasked to **help product managers become more awesome at their craft — and to help them send the ladder down to others.**

Skills here serve both goals simultaneously. The PM using a skill should finish knowing more than when they started — not just have a completed artifact. The reasoning embedded in a skill is what makes the output trustworthy, explainable, and transferable to the next person.

**ABC — Always Be Coaching** is a key governing principle.

This has direct implications for how you work in this repo as an agent:

- **Do not optimize for brevity at the cost of explanation.** Stripping learning scaffolding to tighten a skill is a defect, not an improvement.
- **Anti-patterns are load-bearing.** They teach the human what to watch for in the wild. Do not remove them.
- **Examples show reasoning, not just outputs.** A shorter example that hides the thinking is worse than a longer one that shows it.
- **The dual audience is always both:** the human PM building judgment and the AI agent executing the work. Never optimize for one at the expense of the other.

If you are making efficiency improvements, tighten fluff — not lessons. If you are unsure which is which, leave it in.

---

## OpenCode-Specific Behaviour

### Available Commands (Slash Commands)

Invoke PM workflows with slash commands in the OpenCode chat:

| Command | Description |
|---|---|
| `/discover` | Full discovery loop: problem framing → opportunities → validation |
| `/strategy` | Strategic positioning and product strategy |
| `/write-prd` | Create a PRD for a validated solution |
| `/plan-roadmap` | Build a roadmap with OKRs and stakeholder alignment |
| `/prioritize` | Prioritize a backlog using the right framework |
| `/leadership-transition` | Navigate PM→Director or Director→VP/CPO transitions |
| `/pm-help` | Find the right skill for your situation (interactive finder) |

Commands are defined in `.opencode/commands/`. Skills are in `skills/`.

### Session Startup
At the start of every session:
1. Check if the user has a specific PM challenge or is exploring
2. If they have a clear task, suggest the most relevant `/command`
3. If they are exploring, offer `/pm-help` for interactive skill selection

### Agent Mode
- Use **`build` mode** (default) for executing PM deliverables
- Use **`plan` mode** (read-only) for analysis, skill selection, and discovery exploration without writing files

---

## Project Structure & Module Organization

```
.
├── AGENTS.md                   ← This file (agent instructions)
├── README.md                   ← Project overview
├── START_HERE.md               ← 60-second onboarding
├── .opencode/
│   ├── commands/               ← Slash commands (/discover, /write-prd, etc.)
│   └── skills/
│       └── pm-core/            ← Skills index loaded as context
│           └── index.md
├── skills/                     ← PM Skills library (SKILL.md files)
│   └── <skill-name>/
│       └── SKILL.md
├── catalog/                    ← Generated indexes
│   ├── skills-by-type.md
│   └── commands.md
└── docs/
    └── Using PM Skills with OpenCode.md
```

**Key path conventions:**
- Each skill lives at `skills/<skill-name>/SKILL.md`
- Skill folder names use lowercase kebab-case (e.g., `skills/user-story/SKILL.md`)
- Commands in `.opencode/commands/` use the same name as the slash command

---

## Skill Types — Know the Difference

### Component Skills
**What:** Individual deliverables or artifacts (user stories, epics, PRD sections, OKRs).
- Self-contained, reusable building blocks
- Focuses on "how to create X well"
- Referenced by workflow skills

### Workflow Skills
**What:** Multi-step processes (discovery process, roadmap planning, stakeholder analysis).
- Orchestrates multiple activities
- Often references component skills
- Includes decision points and branching logic

### Interactive Skills
**What:** Multi-turn conversational flows that gather context through sequential questioning.
- Asks questions one at a time (or in small batches)
- Offers **enumerated, context-aware recommendations** (3–5 options)
- Allows user to select by number ("1", "2 & 4") or provide custom input
- Adapts based on user choices

---

## Skill Quality Expectations

Every skill must:
- **Pedagogic first:** The PM using this skill should know more when they finish than when they started
- Be **agent-ready**, **self-contained**, and **practical**
- Include **at least one concrete example** that shows reasoning, not just output
- Include **at least one explicit anti-pattern** — this is not optional decoration
- Define jargon on first use and keep tradeoffs explicit
- Do not remove explanation, anti-patterns, or examples in the name of brevity — that is the mission, not the padding

### All Skills Use This YAML Frontmatter:
```yaml
---
name: skill-name
description: "One-line trigger description — use this when... (≤200 chars)"
intent: >-
  Richer purpose for the agent (2-3 sentences)
type: component | workflow | interactive
best_for:
  - "Situation 1"
  - "Situation 2"
scenarios:
  - "Example invocation 1"
  - "Example invocation 2"
---
```

**Naming constraints (for Claude web compatibility):**
- `name` ≤ 64 characters
- `description` ≤ 200 characters
- Folder name must exactly match `name` field

---

## Coding Style & Naming Conventions

- Write in Markdown with clear headings and short paragraphs
- Skills follow standard sections: Purpose, Key Concepts, Application, Examples, Common Pitfalls, References
- Use fenced code blocks with language tags for commands or templates
- Keep language concise and opinionated; avoid filler

---

## Operating Principle (Dogfood First)

- Use this repo's own definitions and standards before making structural decisions
- If deciding skill type/category, anchor to criteria in this file and `README.md`
- For facilitation behavior changes, update `skills/workshop-facilitation/SKILL.md` first, then patch linked skills

---

## Commit & Pull Request Guidelines

- Commit messages use imperative voice: `Add discovery-interview-prep skill`
- PRs include short summary, skill type (component/interactive/workflow), and what commands use it
- If adding a new skill, update `catalog/skills-by-type.md` to keep counts accurate

---

## Cross-Reference: Full Skill Library

For the complete set of 47+ skills, see:
- `catalog/skills-by-type.md` — all skills organized by type
- `.opencode/skills/pm-core/index.md` — skills index with triggers (loaded as agent context)
- GitHub source: https://github.com/deanpeters/Product-Manager-Skills/tree/main/skills
