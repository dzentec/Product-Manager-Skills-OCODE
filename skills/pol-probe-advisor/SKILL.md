---
name: pol-probe-advisor
description: Select the right Proof of Life (PoL) probe based on hypothesis, risk, and resources. Use to match the validation method to the real learning goal, not tooling comfort.
intent: >-
  Guide product managers through selecting the right Proof of Life (PoL) probe type (of 5 flavors) based on their hypothesis, risk, and available resources. Ensures you match the cheapest prototype to the harshest truth — not the prototype you're most comfortable building.
type: interactive
best_for:
  - "Choosing the cheapest useful validation method for a risky idea"
  - "Matching a hypothesis to the right Proof of Life probe"
  - "Avoiding overbuilding before learning the harsh truth"
scenarios:
  - "Which Proof of Life probe should I use to test demand for this idea?"
  - "Help me pick the right validation method for an onboarding hypothesis"
  - "I have a risky AI concept. What PoL probe should I run first?"
---

Guide product managers through selecting the right **Proof of Life (PoL) probe** type based on hypothesis, risk, and resources.

**Golden Rule:** *"Use the cheapest prototype that tells the harshest truth."*

This is **not** a tool for deciding *if* you should validate (you should). It's a decision framework for choosing *how* to validate most effectively.

### The Core Problem: Method-Hypothesis Mismatch
PMs often choose validation methods based on tooling comfort ("I know Figma, so I'll design a prototype") rather than learning goal. Result: validate the wrong thing, miss the actual risk.

**Solution:** Work backwards from the hypothesis. Ask: "What specific risk am I eliminating? What's the cheapest path to harsh truth?"

---

### The 5 PoL Probe Flavors

| Type | Core Question | Best For | Timeline |
|---|---|---|---|
| **Feasibility Check** | "Can we build this?" | Technical unknowns, API dependencies, data integrity | 1-2 days |
| **Task-Focused Test** | "Can users complete this job without friction?" | Critical UI moments, field labels, decision points | 2-5 days |
| **Narrative Prototype** | "Does this workflow earn stakeholder buy-in?" | Storytelling, explaining complex flows, alignment | 1-3 days |
| **Synthetic Data Simulation** | "Can we model this without production risk?" | Edge cases, unknown-unknowns, statistical modeling | 2-4 days |
| **Vibe-Coded PoL Probe** | "Will this solution survive real user contact?" | Workflow/UX validation with real interactions | 2-3 days |

---

### Anti-Patterns
- **Not "build the prototype you're comfortable with"** — Match method to hypothesis, not skillset
- **Not "choose the most impressive option"** — Impressive ≠ informative
- **Not "default to code"** — Writing code should be your last resort, not your first

---

## Interactive Flow

### Step 0: Gather Context

Before recommending a probe, share:
1. **What hypothesis are you testing?** (If [we do X] for [persona], then [outcome])
2. **What specific risk are you eliminating?** (Technical feasibility? User task completion? Stakeholder alignment?)
3. **What's your timeline?** (Hours, 1-2 days, 3-5 days)
4. **What resources do you have?** (Engineering capacity, design tools, user access, budget)

---

### Step 1: Identify the Core Question

Which question are you really trying to answer?

1. **"Can we build this?"** — Technical feasibility, API integration, data availability
2. **"Can users complete this job without friction?"** — UI moments, navigation, decision points
3. **"Does this workflow earn stakeholder buy-in?"** — Complex flow explanation, leadership alignment
4. **"Can we model this without production risk?"** — Edge cases, simulations, prompt logic
5. **"Will this solution survive real user contact?"** — Semi-functional workflow with real interactions

---

### Probe Recommendations by Selection

#### → Option 1: "Can we build this?"
**Probe: Feasibility Check** (1-2 day spike-and-delete)

**Methods:** GenAI prompt chains, API sniff tests, data integrity sweeps, throwaway code
**Tools:** ChatGPT/Claude for prompt testing, Postman for APIs, Jupyter for data
**Disposal plan:** Delete all spike code after documenting findings

**Success criteria example:**
- Pass: API returns expected data format in <200ms
- Fail: API times out or data structure incompatible with schema

---

#### → Option 2: "Can users complete this job without friction?"
**Probe: Task-Focused Test** (2-5 days)

**Methods:** Optimal Workshop (tree testing, card sorting), Maze (prototype testing with heatmaps), Loom-recorded think-alouds
**Tools:** Optimal Workshop, UsabilityHub, Maze, Loom
**Disposal plan:** Archive session recordings, delete test prototype

**Success criteria example:**
- Pass: 80%+ users complete task in <2 minutes
- Fail: <60% completion or 3+ users stuck on same step

---

#### → Option 3: "Does this workflow earn stakeholder buy-in?"
**Probe: Narrative Prototype** (1-3 days)

**Methods:** Loom walkthroughs (screen recording + voiceover), slideware storyboards, AI-generated explainer videos
**Tools:** Loom (fast, free), Sora/Synthesia (text-to-video), PowerPoint/Figma
**Disposal plan:** Archive video, document feedback, delete supporting files

**Why NOT Vibe-Coded:** If you need people to *understand* a concept, video is cheaper and faster than building something they interact with.

---

#### → Option 4: "Can we model this without production risk?"
**Probe: Synthetic Data Simulation** (2-4 days)

**Methods:** Synthetic user behavior scripts, Monte Carlo simulations, prompt chain testing
**Tools:** DataStax LangFlow, Python + Faker library, Locust/k6 for load testing
**Disposal plan:** Delete synthetic data, archive findings, document edge cases

---

#### → Option 5: "Will this solution survive real user contact?"
**Probe: Vibe-Coded PoL Probe** (2-3 days)

⚠️ **Warning:** This is the riskiest probe type. It looks real enough to confuse momentum with maturity. Use only when other methods won't suffice.

**Methods:** ChatGPT Canvas (quick UI) + Replit (host) + Airtable (fake database) + Loom (record sessions)
**Disposal plan:** Delete all code after user sessions, archive recordings, document learnings

**What this fixes:** You need real user contact with a semi-functional workflow to catch UX/workflow signals.

---

## Example: Catching the Wrong Probe Choice

**Situation:** "We should build a polished Figma prototype to test our onboarding flow"
**Actual risk:** Technical feasibility — "Can our AI auto-tag support tickets?"

**Agent flags:** Your instinct is to design, but the risk is technical. Use a **Feasibility Check** instead — run 100 past support tickets through GPT-4, measure error rate. Skip the Figma entirely.

**Outcome:** Error rate was 18%. Decided NOT to build feature. Saved 6 weeks of development.

---

## Common Pitfalls

### Pitfall 1: Choosing Based on Tooling Comfort
**Fix:** Answer the core question *first*, then pick the method.

### Pitfall 2: Defaulting to Code
**Fix:** Ask "What's the cheapest prototype that tells the harshest truth?" Usually it's NOT code.

### Pitfall 3: Confusing Vibe-Coded Probes with MVPs
**Fix:** Set a disposal date before building. Vibe-Coded probes are Frankensoft by design — delete after learning.

### Pitfall 4: Testing Multiple Things at Once
**Fix:** One probe, one hypothesis. If you have 3 hypotheses, run 3 probes.

### Pitfall 5: Skipping Success Criteria
**Fix:** Write pass/fail/learn criteria *before* building. "We'll know it when we see it" is not a success criterion.

---

## References

- `skills/problem-framing-canvas/SKILL.md` — Frame problem before choosing validation method
- `skills/opportunity-solution-tree/SKILL.md` — Use PoL probes in Step 4 (experiment selection)
- Dean Peters, [*Vibe First, Validate Fast, Verify Fit*](https://deanpeters.substack.com/p/vibe-first-validate-fast-verify-fit) (2025)
- Marty Cagan, *Inspired* (2014) — Prototype flavors framework
