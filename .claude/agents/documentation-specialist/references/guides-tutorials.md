# Guides & Tutorials Reference

Load when: writing tutorials, quickstart guides, how-to guides, onboarding docs, or any goal-oriented instructional content.

---

## THE FOUR TYPES OF DOCUMENTATION (Diátaxis Framework)

Understanding which type you're writing determines the structure:

| Type | Purpose | Oriented By | Analogy |
|---|---|---|---|
| **Tutorial** | Learning through doing | Learning | Teaching a child to cook |
| **How-to Guide** | Accomplishing a specific goal | Goal | A recipe |
| **Reference** | Lookup and specification | Information | An encyclopedia |
| **Explanation** | Understanding why and how | Understanding | A history of cuisine |

Most "docs" requests are actually tutorials or how-to guides. The distinction matters:
- **Tutorial**: reader is learning; you hold their hand, success is completing the exercise
- **How-to guide**: reader has a goal; give them the path, assume they know the basics

---

## TUTORIAL STRUCTURE

Tutorials are about the reader's journey, not your system.

### Before You Start
- Define exactly who the tutorial is for and what they'll achieve
- Minimum working example only — don't teach everything
- The reader should produce something real that works by the end

### Tutorial Template
```markdown
# Build [Concrete Thing] with [Technology]

In this tutorial, you'll build [specific outcome] that [does what].
By the end, you'll have [exact deliverable].

**What you'll learn:**
- [Specific skill 1]
- [Specific skill 2]

**Prerequisites:**
- [Exact requirement] (version X or higher)
- [Exact requirement]
- Basic familiarity with [concept]

**Time to complete:** ~[X] minutes

---

## Step 1: [Action verb + what you're doing]

[One sentence why this step matters, if not obvious]

[Exact command or code block]

```bash
exact command here
```

You should see:
```
expected output here
```

If you see an error instead, see [Troubleshooting](#troubleshooting).

---

## Step 2: [Action verb + what you're doing]

[Continue pattern...]

---

## What You Built

Congratulations — you now have [recap of what was built].

Here's what the finished [thing] does:
- [Capability 1]
- [Capability 2]

## Next Steps
- [Related tutorial: name]
- [How-to guide: do common thing]
- [Reference: full API docs]
```

### Tutorial Writing Rules

**One path only.** Don't say "you can also do X" — that's a how-to guide. Tutorials have one linear path.

**Explain every step's why.** Don't just say `npm install` — say "Install the dependencies the project needs to run."

**Show expected output.** After every command, show what success looks like. Readers need to know they're on track.

**Don't skip steps.** Every tutorial fails at the implicit "and then I obviously..." step. Write that step.

**Verify it works end-to-end before publishing.** Run the tutorial yourself in a fresh environment.

**Celebrate the milestone.** End with what the reader has accomplished — not a list of everything you didn't cover.

---

## HOW-TO GUIDE STRUCTURE

How-to guides assume the reader knows the basics. They're reference-adjacent: direct, scannable, no padding.

### How-To Template
```markdown
# How to [Accomplish Specific Goal]

[One sentence: when you'd need this and what it does]

**Prerequisites:**
- [What must be true/set up before this]

---

## Steps

1. **[Action]**

   ```bash
   command or code
   ```

2. **[Action]**

   ```javascript
   code example
   ```
   
   Note: [Optional clarification if something is non-obvious]

3. **[Action]**

---

## Verify

[How to confirm it worked]

```
expected output or behavior
```

## Troubleshooting

**[Common error or problem]**
[Cause and fix]

**[Common error or problem]**
[Cause and fix]
```

### How-To Writing Rules

**Title format:** "How to [verb] [object]" — specific and action-oriented.
- ✅ "How to Rotate API Keys"
- ✅ "How to Export User Data"
- ❌ "API Keys"
- ❌ "Working with Data"

**Skip the preamble.** How-to guides are looked up by people mid-task. Get to the steps immediately.

**Each step is one action.** If a step has two actions, it's two steps.

**Include the verify step.** Readers need to know when they're done.

**Troubleshoot the top 3 failure modes.** Every guide has predictable failure points. Document them.

---

## QUICKSTART GUIDE

A quickstart is a compressed tutorial — minimum steps to something working. Optimize ruthlessly for time-to-first-success.

### Target: Working in 5 Minutes

```markdown
# Quickstart

Get [Product] running in 5 minutes.

## 1. Install

```bash
npm install @yourpackage/sdk
```

## 2. Initialize

```javascript
import { Client } from '@yourpackage/sdk'

const client = new Client({ apiKey: 'your_key_here' })
```

Get your API key at [dashboard.example.com](https://dashboard.example.com).

## 3. Make Your First Request

```javascript
const result = await client.doThing('input')
console.log(result)
// → { success: true, data: '...' }
```

**You're up and running.** Next: [Core Concepts →]
```

### Quickstart Rules
- No theory — link to it, don't include it
- One language/framework only (most popular)
- Hardcode sensible defaults — don't make them configure anything
- The "make your first request" step should return real data
- End with a clear "what's next" path

---

## ONBOARDING DOCUMENTATION

For developer onboarding to a codebase:

```markdown
# [Project] Developer Onboarding

## What is this?
[2-3 sentences: what the project does and how it fits in the larger system]

## Architecture Overview
[Diagram or brief description of main components and their relationships]

## Getting Your Environment Running

**Requirements:**
- Node.js 20+ (`node --version`)
- PostgreSQL 15+ (`psql --version`)
- [Other hard requirements with version check commands]

**Setup:**
```bash
git clone https://github.com/org/project
cd project
cp .env.example .env       # Then fill in values — see .env.example comments
npm install
npm run db:setup           # Creates and seeds the database
npm run dev                # Starts on http://localhost:3000
```

**Verify:** Open http://localhost:3000 — you should see the login page.

## Project Structure
```
src/
  api/        # REST API routes and controllers
  services/   # Business logic layer
  models/     # Database models (Prisma)
  workers/    # Background job processors
  utils/      # Shared utilities

tests/        # Mirror of src/ structure
scripts/      # One-off scripts and migrations
docs/         # You are here
```

## Key Concepts
[Brief explanation of non-obvious architecture decisions, naming conventions, or patterns used throughout the codebase]

## Development Workflow
1. Create a branch from `main`
2. Make changes; run `npm test` before pushing
3. Open a PR — CI will run tests automatically
4. One approval required to merge
5. Merges to `main` auto-deploy to staging

## Common Tasks
- **Add a new API endpoint**: See `docs/guides/new-endpoint.md`
- **Run the test suite**: `npm test`
- **Database migration**: `npm run db:migrate`
- **View logs locally**: `npm run logs`

## Getting Help
- Slack: #project-name-dev
- On-call rotation: [Link]
- Architecture questions: [Owner name]
```

---

## WRITING INSTRUCTIONAL PROSE

### Step Verbs
Use consistent imperative verbs:
- Install, Run, Create, Add, Open, Set, Update, Delete, Copy, Paste, Navigate, Click, Enter

### Disambiguation
When a step could be done multiple ways, pick one and explain why:
```markdown
# Bad
Install the package using npm, yarn, or pnpm.

# Good
Install the package:
```bash
npm install package-name
```
(Using npm — if you prefer yarn, use `yarn add package-name` instead.)
```

### Code Callouts
When a code sample needs explanation, annotate with comments — not surrounding prose:
```javascript
const client = new Client({
  apiKey: process.env.API_KEY,  // Never hardcode keys
  timeout: 5000,                 // Milliseconds
  retries: 3,                    // Retries on 5xx errors only
})
```

### Signposting
Help the reader know where they are in longer guides:
```markdown
You now have a running database. In the next step, you'll connect your 
application to it and run your first query.
```

---

## AUDIT CHECKLIST

- [ ] Title states what the reader will accomplish (not what the doc covers)
- [ ] Prerequisites listed upfront with exact version numbers
- [ ] Every step is one action
- [ ] Expected output shown after key commands
- [ ] No step assumes the reader did something not in the doc
- [ ] Tested end-to-end in a clean environment
- [ ] Troubleshooting section covers 2-3 top failure modes
- [ ] "Next steps" links reader forward
- [ ] No tutorial says "you can also..." — that's a how-to guide
- [ ] No how-to has extended background explanation — that's a tutorial or explanation
