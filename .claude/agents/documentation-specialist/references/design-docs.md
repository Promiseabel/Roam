# Architecture & Design Docs Reference

Load when: writing architecture decision records (ADRs), technical design documents, RFCs, system design docs, post-mortems, or any documentation that explains *why* a system is built a certain way.

---

## TYPES OF DESIGN DOCS

| Type | Purpose | Audience | When |
|---|---|---|---|
| **ADR** (Architecture Decision Record) | Capture a single decision with context | Future team members | After a significant decision is made |
| **Design Doc / RFC** | Propose and align on an approach before building | Team reviewing proposal | Before starting significant work |
| **System Overview** | Explain how a system works | Engineers joining the team | When system complexity warrants it |
| **Post-Mortem / Incident Review** | Learn from failures | Team + stakeholders | After incidents |
| **Technical Spec** | Define implementation details | Engineers building it | Before implementation begins |

---

## ARCHITECTURE DECISION RECORDS (ADRs)

ADRs capture the *context and reasoning* behind significant technical decisions. The key insight: decisions that made sense in context look arbitrary years later without documentation of that context.

### ADR Format (Michael Nygard style)
```markdown
# ADR-0023: Use Firestore Instead of PostgreSQL for Real-Time Data

**Date:** 2025-03-04  
**Status:** Accepted  
**Deciders:** [Names]  
**Technical Story:** [Link to ticket/discussion]

---

## Context

Orbit requires real-time synchronization of connection states, locations, 
and messages across devices. The primary constraint is latency: updates 
must appear within 500ms across all active clients.

We evaluated three options:
1. PostgreSQL with polling
2. PostgreSQL + WebSockets (Supabase)
3. Firestore (Firebase)

The team has existing Firebase infrastructure for auth and has shipped 
two apps on Firestore. PostgreSQL would require setting up a new server 
and real-time infrastructure from scratch.

## Decision

Use Firestore for the real-time data layer (connections, messages, 
presence) and keep PostgreSQL for structured relational data if needed 
in the future.

## Consequences

**Positive:**
- Real-time sync built-in — no WebSocket infrastructure to manage
- Existing team experience reduces onboarding friction
- Scales automatically with user count

**Negative:**
- Limited query flexibility compared to SQL — complex reporting 
  queries may require denormalization
- Firestore costs scale with reads/writes — needs careful data modeling
  to avoid excessive reads (see ADR-0024: Firestore Data Model)
- Vendor lock-in to Firebase ecosystem

**Neutral:**
- Offline-first capabilities come for free but require careful 
  conflict resolution strategy

## Alternatives Considered

**Supabase (PostgreSQL + Realtime)**
Provides familiar SQL with WebSocket-based real-time. Rejected because:
- Would require new infrastructure setup
- Team has no experience with Supabase; higher risk for MVP timeline
- Real-time performance benchmarks show ~200ms more latency than Firestore

**PostgreSQL with polling**
Simplest to implement. Rejected because:
- Polling at sub-500ms introduces unacceptable database load at scale
- Poor UX: message delivery isn't real-time

## Related Decisions
- ADR-0024: Firestore Data Model for Connections
- ADR-0019: Firebase Authentication
```

### ADR Status Values
```
Proposed  → Draft, under discussion
Accepted  → Agreed upon, being implemented
Deprecated → Superseded by a later decision
Superseded by ADR-XXXX → New decision replaces this
```

---

## TECHNICAL DESIGN DOCS / RFCS

Design docs are written *before* building to align the team and identify problems early. The goal is not the document — it's the thinking the document forces.

### Design Doc Template
```markdown
# [Feature/System Name] — Technical Design

**Author:** [Name]  
**Reviewers:** [Names]  
**Created:** 2025-03-04  
**Status:** Draft | In Review | Approved | Implemented  
**Target Milestone:** v2.1

---

## Problem Statement

[1–3 paragraphs: what user problem are we solving, why does it matter now, 
what happens if we don't solve it]

## Goals

- [Specific, measurable outcome]
- [Specific, measurable outcome]

## Non-Goals

- [What this explicitly does NOT address — prevents scope creep]
- [What we're deferring to a future iteration]

## Proposed Solution

### Overview
[High-level description — 1–3 paragraphs. What we're building and how 
it works at a conceptual level. Include a diagram if the flow is complex.]

### Implementation Details

#### [Subsystem 1]
[Specifics: data model, API design, state management approach]

```typescript
// Key interface or data structure
interface SpaceMessage {
  id: string
  spaceId: string
  content: string
  type: 'broadcast' | 'announcement'
  authorId: string
  createdAt: Timestamp
}
```

#### [Subsystem 2]
[Continue for each major component]

### API Changes
[New endpoints, changed parameters, breaking changes]

### Data Model Changes
[Schema changes, migrations needed]

## Alternatives Considered

### Option A: [Name]
[Description + why we didn't choose this]

### Option B: [Name]
[Description + why we didn't choose this]

## Risks and Open Questions

| Risk | Likelihood | Impact | Mitigation |
|------|------------|--------|------------|
| [Risk] | High/Med/Low | High/Med/Low | [Plan] |

**Open questions:**
- [ ] [Question that needs answering before we start]
- [ ] [Question that will be resolved during implementation]

## Implementation Plan

**Phase 1** (1 week): [What ships first]
**Phase 2** (2 weeks): [What comes next]

**Out of scope for this iteration:**
- [Feature deferred to later]

## Success Metrics

- [How we'll know this worked]
- [What we'll measure]

## References
- [Relevant ADRs, tickets, external docs]
```

---

## SYSTEM OVERVIEW DOCUMENTATION

For systems that have grown complex enough to require orientation:

```markdown
# [System Name] — Architecture Overview

**Last updated:** 2025-03-04  
**Owner:** [Team/Person]

---

## What This System Does

[2–3 sentences: the system's job and how it fits in the larger product]

## Architecture Diagram

[Insert diagram here — PlantUML, Mermaid, or image]

```mermaid
graph TD
    Client --> API[API Gateway]
    API --> Auth[Auth Service]
    API --> Users[User Service]
    Users --> DB[(Firestore)]
    Users --> Cache[(Redis)]
    Users --> Queue[Job Queue]
    Queue --> Notifs[Notification Worker]
```

## Components

### [Component Name]
**Responsibility:** [One sentence]  
**Technology:** [Stack]  
**Key files:** [Paths to entry points]  
**Owner:** [Team/person]

[Repeat for each component]

## Data Flow

### [Key User Journey]
1. Client sends POST /v1/messages
2. API Gateway validates JWT → extracts userId
3. Message Service writes to Firestore
4. Firestore triggers Cloud Function
5. Cloud Function pushes notification via FCM

## External Dependencies

| Service | Purpose | SLA | On-call owner |
|---------|---------|-----|---------------|
| Firebase | Database, auth | 99.95% | Platform team |
| Twilio | SMS notifications | 99.95% | Backend team |

## Known Limitations / Technical Debt

- [Issue]: [Impact + mitigation plan or ticket reference]
- [Issue]: [Impact + mitigation plan or ticket reference]

## Runbook

See [ops/runbook.md] for common operational procedures.
```

---

## POST-MORTEM TEMPLATE

Blame-free, learning-focused. The goal is to never have the same incident twice.

```markdown
# Post-Mortem: [Incident Name]

**Date:** 2025-03-04  
**Severity:** P1 / P2 / P3  
**Duration:** X hours Y minutes  
**Impact:** [Number of users affected, what they couldn't do]  
**Author:** [Name]  
**Reviewers:** [Names]

---

## Summary

[2–3 sentences: what happened, how long it lasted, what the impact was]

## Timeline

All times UTC.

| Time | Event |
|------|-------|
| 14:22 | Monitoring alert fires: error rate > 5% |
| 14:27 | On-call acknowledges alert |
| 14:35 | Root cause identified as [X] |
| 15:10 | Fix deployed, error rate returns to baseline |
| 15:15 | Incident resolved |

## Root Cause

[Specific, technical explanation of what caused the incident. Not 
"human error" — what specific condition, assumption, or gap in the 
system caused this?]

## Contributing Factors

- [What made this worse or harder to detect]
- [What slowed the response]

## What Went Well

- [Detection was fast because...]
- [Rollback was smooth because...]

## Action Items

| Action | Owner | Due | Priority |
|--------|-------|-----|----------|
| Add alert for [condition] | [Name] | 2025-03-11 | P1 |
| Add test coverage for [scenario] | [Name] | 2025-03-18 | P2 |
| Update runbook for [procedure] | [Name] | 2025-03-11 | P2 |

## Lessons Learned

[3–5 concrete takeaways the team is keeping from this incident]
```

---

## WRITING PRINCIPLES FOR DESIGN DOCS

**Write for your future self, 18 months from now.** The decisions that are obvious today will be mysterious later. Document the constraints, alternatives rejected, and why.

**Be concrete about non-goals.** A list of what you're NOT doing is as valuable as what you are doing — it prevents scope creep and false expectations.

**State uncertainty explicitly.** "We don't yet know X" is better than false confidence. Mark open questions; resolve them before coding starts.

**Diagrams beat paragraphs for systems.** If you're writing 4 paragraphs to describe a data flow, draw it instead.

**A rejected alternative is valuable.** Future team members will think of it. Documenting why it was rejected saves everyone from relitigating the decision.

---

## AUDIT CHECKLIST

**For ADRs:**
- [ ] Context section explains the situation at decision time (not now)
- [ ] Alternatives considered listed with reasoning for rejection
- [ ] Consequences include negatives (not just positives)
- [ ] Status is current
- [ ] Linked to related decisions

**For Design Docs:**
- [ ] Problem statement explains user impact, not just technical issue
- [ ] Non-goals explicit
- [ ] Alternatives considered with reasons for rejection
- [ ] Risks and open questions listed
- [ ] Success metrics defined

**For Post-Mortems:**
- [ ] Blame-free language throughout
- [ ] Root cause is specific (not "human error")
- [ ] Action items have owners and due dates
- [ ] Timeline reconstructed accurately
