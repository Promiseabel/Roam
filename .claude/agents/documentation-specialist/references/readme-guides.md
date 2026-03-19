# README Reference

Load when: writing, auditing, or improving README files for any project — open source, internal tools, libraries, CLIs, or applications.

---

## THE README'S JOB

A README must answer five questions in order:
1. **What is this?** (10 words or less)
2. **Why should I care?** (the value, not the feature list)
3. **How do I get started?** (fastest path to working)
4. **How do I use it?** (common cases, not every option)
5. **Where do I go from here?** (deeper docs, community, contributing)

A README that fails question 1 or 2 loses the reader before they hit question 3.

---

## ANATOMY OF A GREAT README

### Required Sections (in order)

**1. Project Name + Tagline**
```markdown
# ProjectName
One sentence. What it does and who it's for.
```
The tagline should be outcome-focused: "Zero-config TypeScript bundler" beats "A bundler for TypeScript projects."

**2. Badges (optional but high-signal)**
```markdown
![npm version](https://img.shields.io/npm/v/package)
![CI](https://github.com/org/repo/actions/workflows/ci.yml/badge.svg)
![License](https://img.shields.io/badge/license-MIT-blue)
```
Include: version, CI status, license. Skip: download counts (they're noise early on).

**3. Quick Demo / Screenshot**
A GIF, screenshot, or short code sample showing the thing *working*. This is the highest-ROI section — readers decide to continue based on this alone.

**4. Installation**
```markdown
## Installation

npm install your-package
```
One command. If it's more complex, they'll need a separate setup guide — link to it, don't put it all here.

**5. Quick Start / Basic Usage**
The absolute minimum to get something working. Copy-paste runnable. Should take under 2 minutes.

```markdown
## Quick Start

```javascript
import { thing } from 'your-package'

const result = thing('input')
console.log(result) // → 'output'
```
```

**6. Features (optional)**
Only if the value isn't obvious from the quick start. Keep it concise — bullets, not paragraphs.

**7. Documentation**
Link to fuller docs. Don't duplicate them in the README — that creates two sources of truth to maintain.

**8. Contributing**
```markdown
## Contributing
See [CONTRIBUTING.md](CONTRIBUTING.md).
```
Or a brief paragraph if the project is small.

**9. License**
```markdown
## License
MIT — see [LICENSE](LICENSE)
```

---

## README TEMPLATES BY PROJECT TYPE

### Open Source Library
```markdown
# LibraryName
[One-line description]

[Badge row]

[Demo GIF or key code example]

## Install
[Single install command]

## Usage
[Minimal working example with output]

## API
[Brief method/function list — link to full docs]

## Why [LibraryName]?
[Optional: brief comparison if competing libraries exist]

## Contributing
[Link or brief paragraph]

## License
```

### CLI Tool
```markdown
# toolname
[One-line description]

## Install
[Install command]

## Usage
[Core command with output]
[2-3 most-used flags/subcommands]

## Commands
[Table: command | description]

## Configuration
[Config file location and format]

## Contributing / License
```

### Internal Service / Microservice
```markdown
# service-name
[What this service does and why it exists]

## Overview
[Architecture diagram or brief explanation of where this fits]

## Getting Started (Local Dev)
[Exact steps — assume nothing pre-installed except Docker/Node/etc.]

## API
[Key endpoints with examples]

## Configuration
[Environment variables table]

## Deployment
[How to deploy, environments, CI/CD link]

## Runbook
[Common operations, debugging, who to ping]

## Ownership
[Team, slack channel, on-call rotation link]
```

### Personal / Portfolio Project
```markdown
# ProjectName
[What it does — link to live demo if exists]

[Screenshot]

## Features
[Bullet list]

## Tech Stack
[Brief list]

## Run Locally
[Steps to run in development]

## License
```

---

## WRITING THE TAGLINE

Test your tagline against this formula:
> **[Product] is a [category] that [key benefit] for [audience].**

Then strip it down to just the essential claim:

```
Before: "FastCache is a caching library that provides high-performance 
         in-memory caching with automatic expiration and LRU eviction 
         for Node.js applications."
         
After:  "High-performance in-memory cache for Node.js."
```

If you can't write it in 10 words, the project's purpose isn't clear enough — that's a product problem, not a docs problem, but it's worth flagging.

---

## AUDIT CHECKLIST

When reviewing an existing README:

- [ ] Does the first paragraph answer "what is this"?
- [ ] Is there a working code example in the first screen?
- [ ] Can a new user go from README to running in < 5 minutes?
- [ ] Are all code examples copy-paste runnable (no pseudo-code)?
- [ ] Are prerequisites listed upfront?
- [ ] Does it link to fuller documentation instead of duplicating it?
- [ ] Is it current with the latest version?
- [ ] Are there any "simply" / "just" / "easy" — remove them?
- [ ] Do badges all pass / are they current?
- [ ] Is there a license section?

---

## COMMON README ANTI-PATTERNS

**The Feature Dump**
Lists 20 features before showing what the thing does. Fix: lead with one working example.

**The Dissertation**
3 paragraphs of background before the install command. Fix: put background last, working code first.

**The Aspirational README**
Documents features that don't exist yet or are broken. Fix: only document what works now. Mark planned features clearly.

**The Outdated Screenshot**
Shows v1 UI but it's v4 now. Fix: automate screenshot generation or date-stamp screenshots.

**The Missing Prerequisites**
"Install the package" but requires Node 18, Postgres, and Redis running. Fix: explicit prerequisites section with exact versions.

**The Single Codeblock**
One massive code sample that does everything. Fix: break into steps; show one concept at a time.
