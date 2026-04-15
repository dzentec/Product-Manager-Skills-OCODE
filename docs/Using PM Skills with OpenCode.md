# Using PM Skills with OpenCode

> The complete guide to getting professional PM work done via OpenCode.

---

## Installation

### 1. Prerequisites

- OpenCode installed ([GitHub](https://github.com/anomalyco/opencode))
- This folder (`PM Skiils/`) accessible from your terminal

### 2. Open in OpenCode

```bash
cd "d:\Tasks\My\PM Skiils"
opencode
```

OpenCode reads `AGENTS.md` automatically. No additional setup needed.

### 3. Get All 47 Skills Locally (Optional)

The kit ships with 8 skills locally. To get all 47:

```bash
git clone https://github.com/deanpeters/Product-Manager-Skills.git /tmp/pm-skills-source
cp -r /tmp/pm-skills-source/skills/* skills/
```

---

## Basic Usage

### Slash Commands

Type any command in the chat:

```
/discover We're losing SMB customers in the first 30 days after onboarding
/prioritize We have 12 requests for Q3 and 2 engineers
/write-prd Automated invoice reminders for freelancers
/plan-roadmap H2 analytics roadmap with retention as the primary OKR
/strategy How do we position against Notion for ops teams?
/leadership-transition I'm moving from Senior PM to Director of Product next month
/pm-help I'm not sure where to start
```

### Use Skills Directly

Reference a skill file in chat for more focused work:

```
Using skills/jobs-to-be-done/SKILL.md, help me understand what our freelance customers 
are really trying to accomplish. Ask me one question at a time.
```

### Load Remote Skills (if not cloned locally)

```
Read https://raw.githubusercontent.com/deanpeters/Product-Manager-Skills/main/skills/director-readiness-advisor/SKILL.md
and use it to diagnose where I am in my PM→Director transition.
I'm 3 months into a new Director role at a 50-person SaaS company.
```

---

## Workflows

### Discovery Workflow

**When:** You have a problem area but haven't validated it with customers yet.

1. `/discover <problem area>` — Runs the full discovery loop
2. Work through each step with the agent (it will guide you)
3. Outputs: Framed problem, interview plan, opportunity map, experiment backlog
4. **Then:** `/write-prd` for the most validated solution, or `/prioritize` if multiple survive

```
/discover Why are enterprise customers churning 6 months after signing?
```

---

### PRD Workflow

**When:** You have a validated solution and need an engineering-ready document.

> ⚠️ Run `/discover` first if you haven't validated the solution with customers.

1. `/write-prd <feature description>` — Starts the 8-phase PRD workflow
2. The agent asks questions phase-by-phase (problem, users, solution, metrics, stories)
3. Output: Complete PRD with user stories and acceptance criteria
4. Share with stakeholders before sprint planning

```
/write-prd Self-serve onboarding for SMB customers (validated — see discovery notes)
```

---

### Prioritization Workflow

**When:** Multiple initiatives are competing for limited engineering time.

1. `/prioritize <context>`
2. Agent recommends a framework (RICE, ICE, Now/Next/Later, etc.) based on your situation
3. Scores your items with you
4. Output: Ranked list with explicit tradeoffs and a decision record

```
/prioritize We have 5 roadmap candidates, 1 sprint, and want to optimize for activation
```

---

### Leadership Transition Workflow

**When:** You're preparing for, or navigating, a PM leadership step-up.

1. `/leadership-transition` — Starts the diagnostic
2. Agent walks through altitude-horizon gap, readiness assessment, and 30-60-90 plan
3. Run quarterly for recalibration

```
/leadership-transition I'm a Senior PM interviewing for my first Director role next week
```

---

## Tips for Better Results

### Give Real Context

Vague input → vague output. Include:
- Customer segment ("SMB, <10 employees, self-serve")
- Metric context ("trial-to-paid conversion at 15%, target 25%")
- Constraints ("1 sprint, 2 engineers, no design support until Q4")
- What you already know ("We've done 6 interviews, main theme is...")

**Example:**
```
/prioritize We have 3 roadmap candidates for Q3:
1. Guest checkout (affects 30% of users)
2. Mobile app (requested by 200+ customers)
3. API v2 (needed for 2 enterprise deals)
We have 3 engineers and 12 weeks. Optimize for revenue.
```

### Use One-Question Turns

If the agent asks multiple questions at once, tell it:
```
Ask me one question at a time and wait for my response.
```

### Pause and Pick Up Later

You can always resume:
```
We were working on the onboarding PRD. The problem statement is done.
Continue from Phase 3 (Target Users & Personas).
```

### Reference Your Own Documents

You can paste content directly:
```
Here's the discovery interview transcript from last week: [paste]
Using skills/interview-synthesis/SKILL.md, help me turn this into insights.
```

---

## Troubleshooting

| Issue | Fix |
|---|---|
| Command not found | Verify `.opencode/commands/` folder exists; check file name matches |
| Agent gives generic response | Add more specific context (segment, metric, constraint) |
| Skill not loading | Check `skills/<name>/SKILL.md` path; clone repo for all 47 skills |
| Agent skips educational sections | Say: "Include the 'Why This Works' explanations as you go" |
| Too much output at once | Say: "Pause after each step and ask me to continue" |

---

## Project Structure

```
d:\Tasks\My\PM Skiils\
├── AGENTS.md                    ← Agent instructions (auto-loaded by OpenCode)
├── README.md                    ← Project overview
├── START_HERE.md                ← Quick start for non-technical users
│
├── .opencode/
│   ├── commands/                ← 7 slash commands
│   │   ├── discover.md
│   │   ├── strategy.md
│   │   ├── write-prd.md
│   │   ├── plan-roadmap.md
│   │   ├── prioritize.md
│   │   ├── leadership-transition.md
│   │   └── pm-help.md
│   └── skills/
│       └── pm-core/
│           └── index.md         ← Skills index (compact reference)
│
├── skills/                      ← Local skill library (8 skills)
│   ├── discovery-interview-prep/SKILL.md
│   ├── problem-framing-canvas/SKILL.md
│   ├── prioritization-advisor/SKILL.md
│   ├── pol-probe-advisor/SKILL.md
│   ├── opportunity-solution-tree/SKILL.md
│   ├── jobs-to-be-done/SKILL.md
│   ├── user-story/SKILL.md
│   ├── prd-development/SKILL.md
│   └── altitude-horizon-framework/SKILL.md
│
└── catalog/
    ├── skills-by-type.md        ← Full skill index (47 skills, local + links)
    └── commands.md              ← Command quick reference
```

---

## License

Original skills: [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) · [deanpeters/Product-Manager-Skills](https://github.com/deanpeters/Product-Manager-Skills)  
OpenCode adaptation: same license applies.
