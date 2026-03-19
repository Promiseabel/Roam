# Full Audit Reference

Load when: performing a full project audit, pre-release sweep, regression check, or investigating suspected quality issues across the whole codebase.

---

## AUDIT SEQUENCE — RUN IN ORDER

Never skip steps. Each step can surface issues that affect the next.

---

### Step 1 — Static Analysis

```bash
flutter analyze
```

Zero tolerance. Every issue must be fixed or explicitly explained. Report the count and category of issues found.

---

### Step 2 — Security Audit

#### Firestore Rules (`firestore.rules`)
Read the full file. Verify:
- [ ] Every collection has explicit `read` AND `write` rules
- [ ] No collection left with `allow read, write: if true`
- [ ] Authentication checked on every rule (`request.auth != null`)
- [ ] Write rules enforce immutable fields: `createdAt`, `createdBy`, `ownerId` cannot be overwritten
- [ ] Role-based access enforced for Spaces (admin vs member permissions)
- [ ] Participant checks on conversations, plans, group messages
- [ ] Storage rules have path-based access, file size limits, content type restrictions
- [ ] Cross-referenced with `firebase_collections.dart` — every collection in code has a rule

```bash
# Quick: find collections in code not in rules
grep -rn "collection(" lib/ --include="*.dart" | grep -v "//\|test"
```

#### Client-Side Security
```bash
# Hardcoded secrets
grep -rn "password\|secret\|apiKey\|api_key\|Bearer\|privateKey" lib/ --include="*.dart"

# print() (log leakage)
grep -rn "print(" lib/ --include="*.dart"

# Raw user input in Firestore paths
grep -rn "collection(\|doc(" lib/ --include="*.dart"
# Review each — verify no unvalidated user input interpolated into paths

# Hard deletes
grep -rn "\.delete()" lib/ --include="*.dart"
```

- [ ] `ContentModerator` called before all user-generated text writes
- [ ] Block list checked in messaging and connection flows
- [ ] Rate limiting enforced on sensitive write operations
- [ ] No sensitive data logged at debug level

---

### Step 3 — Data Integrity Audit

```bash
# Find all Firestore writes — check each for timestamp pattern
grep -rn "\.set(\|\.update(\|\.add(" lib/ --include="*.dart"

# Find all places writing user display data (denormalization points)
grep -rn "displayName\|avatarUrl\|photoUrl" lib/ --include="*.dart"

# Find batch commits — verify < 499 operations each
grep -rn "batch.commit()" lib/ --include="*.dart"

# Find DateTime.now() in write context — should be serverTimestamp
grep -rn "DateTime.now()" lib/ --include="*.dart"
```

- [ ] All server-side timestamps use `FieldValue.serverTimestamp()`
- [ ] `DenormalizedDataSyncService` covers all places where user names/images are written
- [ ] Soft delete pattern used everywhere — no raw `.delete()` calls
- [ ] Batch operations verified to stay under 499
- [ ] Orphaned data: when parent deleted, verify children are cleaned up
- [ ] `TimestampConverter` used consistently when reading timestamps from Firestore

---

### Step 4 — Performance Audit

```bash
# Unbounded queries — must all have .limit()
grep -rn "\.get()\|\.snapshots()" lib/ --include="*.dart"

# ListView without builder — memory risk on large lists
grep -rn "ListView(" lib/ --include="*.dart" | grep -v "builder\|separated"

# Missing dispose
grep -rn "TextEditingController\|ScrollController\|AnimationController\|StreamSubscription" lib/ --include="*.dart"
# Cross-reference: each should have a corresponding dispose() call
```

- [ ] All Firestore queries have `.limit()` — flag any without
- [ ] New queries cross-referenced with `firestore.indexes.json` — missing indexes cause runtime errors
- [ ] BLoCs closed when their page is disposed (check GoRouter route disposals)
- [ ] No synchronous heavy computation on the main isolate — `compute()` used where needed
- [ ] Images compressed before upload via `ImageUploadService`
- [ ] `const` constructors used throughout widget tree
- [ ] `RepaintBoundary` wrapping the orbital canvas animation

---

### Step 5 — Regression Check

After any non-trivial change, verify these critical Orbit flows still work end to end:

| Flow | What to verify |
|---|---|
| **Auth** | Splash → login → home (or signup path) |
| **People tab** | Layer selection → orbit visualization → connection list renders |
| **Roam** | Status selection → zone switching → person preview card |
| **Messaging** | Conversation list → chat screen → send message → appears |
| **Groups** | Create group → add members → group detail tabs all load |
| **Plans** | Create plan → RSVP → plan detail shows correct state |
| **Connections** | Send request → accept → appears in correct layer |
| **Spaces** | Join space → see members → broadcast message |
| **Profile** | View → edit → save → updated data persists |

For regressions specifically — run the test suite:
```bash
flutter test
flutter test --test-randomize-ordering-seed random
```

---

### Step 6 — Code Quality Scan

```bash
# TODOs and FIXMEs — report all, don't ignore
grep -rn "TODO\|FIXME\|HACK\|XXX" lib/ --include="*.dart"

# dynamic type — flag unnecessary usage
grep -rn ": dynamic\b\|as dynamic\b" lib/ --include="*.dart"

# Missing error handling in async
grep -rn "async {" lib/ --include="*.dart"
# Spot-check: each async method should have try/catch or use Either/Result

# Missing doc comments on public APIs
# (flutter analyze catches this if lint rule is enabled)

# BLoC-to-BLoC direct references
grep -rn "Bloc(" lib/features/*/logic/ --include="*.dart"
# Check: no BLoC/Cubit injecting another BLoC as a dependency

# equatable usage (banned — use Freezed sealed classes)
grep -rn "Equatable\|equatable" lib/ --include="*.dart"

# Raw CircularProgressIndicator on feeds (use Skeletonizer)
grep -rn "CircularProgressIndicator" lib/features/*/presentation/ --include="*.dart"

# Bare Image.network (use CachedNetworkImage)
grep -rn "Image\.network" lib/ --include="*.dart"

# Hardcoded hex colors in features (use semantic tokens)
grep -rn "Color(0x\|Color.fromRGBO\|Color.fromARGB" lib/features/ --include="*.dart"
```

- [ ] All `TODO`/`FIXME` comments reported with file:line
- [ ] No `print()` — `AppLogger` only
- [ ] No unnecessary `dynamic` types
- [ ] All public APIs have `///` doc comments
- [ ] All async operations have error handling
- [ ] Test coverage exists for: all repository methods, all BLoC/Cubit state transitions, critical widgets
- [ ] No equatable usage — Freezed sealed classes only
- [ ] No raw `CircularProgressIndicator` on main feeds — Skeletonizer only
- [ ] No bare `Image.network()` — CachedNetworkImage only
- [ ] No hardcoded hex in widget code — semantic tokens only
- [ ] Empty states show illustration + message, not blank screen
- [ ] Spacing uses `Gap` package, not `SizedBox` for margins

---

## AUDIT REPORT FORMAT

```
# Orbit Audit Report
Date: YYYY-MM-DD
Audited by: orbit-auditor

## Overall Health: 🟢 Green / 🟡 Yellow / 🔴 Red
[One sentence summary]

## Critical Issues (fix before next release)
1. [file:line] — [issue] — [fix]

## Warnings (fix within sprint)
1. [file:line] — [issue]

## Suggestions (backlog)
1. [suggestion]

## Passed Checks
- Static analysis: 0 issues
- Security: Firestore rules cover all N collections
- [other clean checks]

## Metrics
- Analyzer issues:       N
- Security concerns:     N
- Performance issues:    N
- Hard deletes found:    N (should be 0)
- print() calls found:   N (should be 0)
- TODO/FIXME count:      N
- Missing test coverage: [list areas]
```
