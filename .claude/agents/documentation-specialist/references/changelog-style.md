# Changelog & Release Notes Reference

Load when: writing changelogs, release notes, migration guides, deprecation notices, or communicating what changed between versions.

---

## WHY CHANGELOGS MATTER

A changelog is a promise to your users: "here's exactly what changed and what it means for you." Bad changelogs erode trust. Good changelogs reduce support burden and build credibility.

The changelog is not for you — it's for the person upgrading at 11pm who needs to know if this release breaks anything.

---

## KEEP A CHANGELOG FORMAT

Use [keepachangelog.com](https://keepachangelog.com) as the baseline — it's become the de facto standard.

```markdown
# Changelog

All notable changes to this project will be documented here.

Format: [Semantic Versioning](https://semver.org)

---

## [Unreleased]

### Added
- New feature descriptions go here before release

---

## [2.1.0] — 2025-03-04

### Added
- `User.deactivate()` method for soft-deleting accounts
- Support for webhook retry configuration (see [Webhooks guide])

### Changed
- `createMessage()` now accepts `replyToId` parameter for threaded replies
- Response time for `/v1/users` reduced from ~200ms to ~45ms

### Deprecated
- `User.archive()` is deprecated in favor of `User.deactivate()`. Will be 
  removed in v3.0. See [Migration guide].

### Fixed
- Fixed crash when `createdAt` was null in user list responses
- Fixed rate limit headers not being set on 4xx responses

### Security
- Updated `jsonwebtoken` dependency to address CVE-2024-XXXX

---

## [2.0.0] — 2025-01-15

### Breaking Changes
[See 2.0 Migration Guide]

- `POST /v1/messages` now requires `conversationId` in the request body
  (previously inferred from the URL path)
- `User.groups` has been renamed to `User.circles`
- Removed `GET /v1/legacy/users` (deprecated since v1.5)

### Added
...
```

### Change Categories

| Category | Use When |
|---|---|
| **Added** | New features or capabilities |
| **Changed** | Existing behavior changed (non-breaking) |
| **Deprecated** | Features being sunset in a future version |
| **Removed** | Features removed in this version |
| **Fixed** | Bug fixes |
| **Security** | Security-related changes |
| **Breaking** | Changes requiring user action to upgrade |

---

## WRITING GOOD CHANGELOG ENTRIES

### The Formula
```
[What changed] + [What it means for the user (if not obvious)]
```

**Examples:**
```markdown
# BAD — vague, user-unfocused
- Performance improvements
- Bug fixes
- Various internal refactors

# GOOD — specific, user-focused
- Message list now loads 3× faster by prefetching the first page on navigation
- Fixed crash when opening a conversation that had been deleted by another member
- `sendMessage()` no longer silently drops messages when offline — they now queue and send on reconnect
```

### Breaking Changes — Full Treatment
Breaking changes deserve extra documentation. Never just list them — explain the migration path:

```markdown
### Breaking: `authenticate()` now returns a Promise

**Before (v1.x):**
```javascript
const token = authenticate(userId, password)
console.log(token) // synchronous
```

**After (v2.0):**
```javascript
const token = await authenticate(userId, password)
console.log(token) // now async
```

**Why:** The underlying auth service now supports MFA, which requires 
a network round-trip. Synchronous auth was no longer possible.

**Migration:** Add `await` before all `authenticate()` calls and wrap in async functions.
```

---

## RELEASE NOTES (User-Facing)

Release notes are changelog entries translated for non-technical audiences. Same information, different voice.

### Template
```markdown
# Release v2.1 — What's New

## Highlights

### Threaded Replies
You can now reply directly to specific messages in a conversation. 
Tap and hold any message, then select "Reply." The thread stays 
grouped so conversations are easier to follow.

### Faster Message Loading
Message history loads significantly faster — most conversations 
open in under half a second.

---

## Bug Fixes
- Fixed an issue where notifications would sometimes not clear after 
  reading a message
- Fixed the camera button not appearing on older Android devices

## Under the Hood
- Improved performance for large contact lists (500+ contacts)
- Reduced battery usage when the app is in the background

---

*Release date: March 4, 2025 · Version 2.1.0*
*[View full technical changelog] · [Report an issue]*
```

### User-Facing Language Rules
- **Past tense**: "Added...", "Fixed...", "Improved..."
- **Active**: "You can now..." not "It is now possible to..."
- **Specific outcomes**: "Opens in under 0.5s" not "performance improvements"
- **No jargon**: "We fixed a crash" not "Patched null pointer exception in MessageListAdapter"
- **Benefit-first**: "Send files up to 100MB" not "Increased file size limit"

---

## DEPRECATION NOTICES

Deprecations need a clear structure:

```markdown
### Deprecated: `User.archive()`

`User.archive()` is deprecated as of v2.1 and will be removed in v3.0.

**Use instead:** `User.deactivate()`

**Why:** `archive()` only hid the user from lists; `deactivate()` properly 
revokes access tokens and removes them from all active sessions.

**Timeline:**
- v2.1 (now): `archive()` logs a deprecation warning
- v2.5 (Q3 2025): `archive()` will throw a deprecation error
- v3.0 (2026): `archive()` removed

**Migration:**
```javascript
// Before
await user.archive()

// After  
await user.deactivate()
// Note: deactivate() also revokes sessions — check if you need to 
// re-invite the user later
```
```

---

## MIGRATION GUIDES

For major version upgrades, write a dedicated migration guide separate from the changelog:

```markdown
# Migrating from v1 to v2

**Estimated time:** 30–60 minutes for most projects

## What Changed

v2 is a major release with several breaking changes to the authentication 
and messaging APIs. Most applications will need changes in 2–3 places.

## Step-by-Step Migration

### 1. Update the Package

```bash
npm install @yourpackage/sdk@^2.0
```

### 2. Update Authentication

**Before:**
```javascript
const token = authenticate(userId, password)
```

**After:**
```javascript
const token = await authenticate(userId, password)
```

Files to change: any file that calls `authenticate()`.

### 3. Update Message Sending

[Continue for each breaking change...]

## Validation

After completing the migration, run:

```bash
npm test
```

And verify [specific behaviors] still work as expected.

## Getting Help

If you hit issues during migration, [link to support channel].
```

---

## SEMANTIC VERSIONING QUICK REFERENCE

```
MAJOR.MINOR.PATCH

MAJOR: Breaking change — users must update their code
MINOR: New feature, backward-compatible
PATCH: Bug fix, backward-compatible

Examples:
1.0.0 → 1.0.1  Bug fix
1.0.1 → 1.1.0  New feature added
1.1.0 → 2.0.0  Breaking change
```

When in doubt: if any existing code would break with the update, it's MAJOR.

---

## AUDIT CHECKLIST

- [ ] Every entry describes what changed AND what it means for users
- [ ] Breaking changes have before/after code examples
- [ ] Breaking changes have an explicit migration path
- [ ] Deprecations include timeline and replacement
- [ ] Entries are user-focused (not internal implementation details)
- [ ] Version number follows semver
- [ ] Date included in each release header
- [ ] [Unreleased] section for work-in-progress
- [ ] Security fixes reference CVE numbers where applicable
