---
name: user-story
description: Create user stories with Mike Cohn format and Gherkin acceptance criteria. Use when turning user needs into development-ready work with clear outcomes and testable conditions.
intent: >-
  Create clear, concise user stories that combine Mike Cohn's user story format with Gherkin-style acceptance criteria. Use this to translate user needs into actionable development work that focuses on outcomes, ensures shared understanding between product and engineering, and provides testable success criteria.
type: component
theme: pm-artifacts
best_for:
  - "Writing user stories with proper acceptance criteria"
  - "Converting requirements into development-ready stories"
  - "Establishing story quality standards across your team"
scenarios:
  - "I need to write a user story for a new notification system in our B2B SaaS app"
  - "Convert this PRD requirement into a properly formatted user story with Gherkin acceptance criteria"
estimated_time: "5-10 min"
---

Create clear, concise user stories that combine Mike Cohn's user story format with Gherkin-style acceptance criteria. Use this to translate user needs into actionable development work that focuses on outcomes, ensures shared understanding between product and engineering, and provides testable success criteria.

This is not a feature spec—it's a conversation starter that captures *who* benefits, *what* they're trying to do, *why* it matters, and *how* you'll know it works.

### The Mike Cohn + Gherkin Format

**Use Case (Mike Cohn format):**
```
As a [user persona/role], I want to [action], so that [desired outcome].
```

**Acceptance Criteria (Gherkin format):**
```
Scenario: [Brief description]
Given: [Initial context or preconditions]
And Given: [Additional preconditions]
When: [Event that triggers the action]
Then: [Expected outcome]
```

### Why This Structure Works
- **User-centric:** Forces focus on who benefits and why
- **Outcome-focused:** "So that" emphasizes value delivered, not just the action
- **Testable:** Gherkin acceptance criteria are concrete and verifiable
- **Conversational:** Story is the opening for discussion, not the final spec
- **Shared language:** Product, engineering, and QA all understand the format

### Anti-Patterns
- **Not a task:** "As a developer, I want to refactor the database" → this is a tech task
- **Not a feature list:** "I want dashboards, reports, and analytics" → too big, needs splitting
- **Not vague:** "I want a better experience" → unmeasurable, no clear outcome
- **Not a contract:** Stories are placeholders for conversation, not locked-in specs

---

## Step 1: Gather Context

Before writing a story, have:
- **User persona:** Who is this for? (reference `skills/proto-persona/SKILL.md`)
- **Problem understanding:** What need does this address?
- **Desired outcome:** What does success look like?
- **Constraints:** Technical, time, or scope limitations

---

## Step 2: Write the Use Case

Fill in the template:

```markdown
### User Story [ID]:

**Summary:** [Brief, value-focused title — "Enable Google login to reduce signup friction"]

#### Use Case:
- **As a** [specific persona, not just "user"]
- **I want to** [action the user takes]
- **so that** [motivation / desired outcome]
```

**Quality checks:**
- "As a" is specific: "trial user" not "user"
- "I want to" is an action the *user* takes, not a feature you're shipping
- "So that" explains *why* the user cares (not just restating the action)

**Good example:**
> As a trial user visiting the app for the first time, I want to log in using my Google account, so that I can access the app without creating and remembering a new password.

**Bad example:**
> As a user, I want a login button, so that I can log in. ← restates the action

---

## Step 3: Write Acceptance Criteria

```markdown
#### Acceptance Criteria:
- **Scenario:** [Human-readable description of the scenario]
- **Given:** [Initial context or precondition]
- **and Given:** [Additional preconditions — stack as many as needed]
- **When:** [The one event that triggers the action — matches "I want to"]
- **Then:** [The one expected outcome — matches "so that"]
```

**Rules:**
- Multiple **Given** lines are fine — preconditions stack
- **Only one When** — if you need multiple, split the story
- **Only one Then** — if you need multiple, split the story
- Alignment: When ↔ "I want to"; Then ↔ "so that"

**Red flags:**
- Multiple Whens/Thens → scope creep, split the story
- Vague Then: "Then performance improves" → make it specific: "Then the page loads in under 2 seconds"

---

## Example: Complete User Story

```markdown
### User Story 042:

**Summary:** Enable Google login for trial users to reduce signup friction

#### Use Case:
- **As a** trial user visiting the app for the first time
- **I want to** log in using my Google account
- **so that** I can access the app without creating and remembering a new password

#### Acceptance Criteria:
- **Scenario:** First-time trial user logs in via Google OAuth
- **Given:** I am on the login page
- **and Given:** I have a Google account
- **When:** I click the "Sign in with Google" button and authorize the app
- **Then:** I am logged into the app and redirected to the onboarding flow
```

---

## Common Pitfalls

### Pitfall 1: Technical Tasks as User Stories
**Symptom:** "As a developer, I want to refactor the API..."
**Fix:** No user outcome = not a user story. Use an engineering task ticket instead.

### Pitfall 2: "As a User" (Too Generic)
**Symptom:** Every story starts with "As a user"
**Fix:** Be specific: "As a trial user," "As a paid subscriber," "As an admin"

### Pitfall 3: "So That" Restates "I Want To"
**Symptom:** "I want to click save, so that I can save my work"
**Fix:** Dig into motivation: "so that I don't lose progress if the page crashes"

### Pitfall 4: Multiple When/Then Statements
**Symptom:** 5 "When" statements and 5 "Then" statements
**Fix:** Split the story. Each When/Then pair should be its own story.

### Pitfall 5: Untestable Acceptance Criteria
**Symptom:** "Then the user has a better experience"
**Fix:** "Then the page loads in under 2 seconds" or "Then the success toast appears within 1 second"

---

## References

- `skills/prd-development/SKILL.md` — User stories are written as part of PRD Phase 7
- `skills/problem-statement/SKILL.md` — Stories should address validated problems
- `skills/proto-persona/SKILL.md` — Defines the "As a [persona]" section
- Mike Cohn, *User Stories Applied* (2004)
- Gherkin (Cucumber) — Given/When/Then format
- INVEST criteria (Independent, Negotiable, Valuable, Estimable, Small, Testable)
