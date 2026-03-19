# Build & Pre-Commit Workflow Reference

Load when: fixing build errors, running analysis, fixing analyzer warnings, managing code generation, running tests, or doing a pre-commit check.

---

## COMMAND REFERENCE

```bash
# Code generation (run after ANY model change)
dart run build_runner build --delete-conflicting-outputs

# Static analysis (must be zero issues before committing)
flutter analyze

# Tests (all must pass before committing)
flutter test

# Single test file
flutter test test/features/connections/connections_bloc_test.dart

# Tests with coverage
flutter test --coverage
```

---

## BUILD FIX WORKFLOW

Run in this order. Don't skip steps.

### Step 1 — Code Generation
If any `.freezed` model file was modified (in `features/*/data/` or `lib/data/models/`):
```bash
dart run build_runner build --delete-conflicting-outputs
```
Verify no `.g.dart` files are stale. Stale generated files cause silent runtime errors that are hard to trace.

### Step 2 — Static Analysis
```bash
flutter analyze
```

**Zero issues required.** Fix every single one. Common fixes:

| Issue | Fix |
|---|---|
| Missing `const` | Add `const` to constructor |
| Missing trailing comma | Add trailing comma on last arg |
| Unused import | Remove the import |
| Unused variable | Remove or use the variable |
| `print()` call | Replace with `AppLogger.debug(...)` |
| Missing doc comment on public API | Add `/// Description` above the declaration |
| Type issue / inference failure | Add explicit type annotation |
| Deprecated API | Check Flutter docs for replacement |

After any fix, re-run `flutter analyze` — one fix can reveal new issues.

### Step 3 — Tests
```bash
flutter test
```

**All tests must pass.** If a test fails:
1. Read the test file — understand what it's asserting
2. Read the implementation — understand what changed
3. Determine: is the test wrong (outdated expectation) or is the code wrong (regression)?
4. **Prefer fixing the code.** Only update test expectations if the old behavior was genuinely wrong.
5. Never delete a test to make it pass.

Re-run after every fix.

---

## PRE-COMMIT CHECKLIST

Run this sequence before every commit:

### 1. Code Generation
```bash
# Only if .freezed model files were touched (features/*/data/ or lib/data/models/)
dart run build_runner build --delete-conflicting-outputs
```

### 2. Static Analysis
```bash
flutter analyze
# Must output: "No issues found!"
```

### 3. Tests
```bash
flutter test
# Must output: "All tests passed!"
```

### 4. Documentation Check
If the change affects user-facing features or architecture:
- Update relevant files in `Documentation/`
- Ensure terminology is consistent: Layer, Space, Orb, Connection, Broadcast, Plan

### 5. Git Staged Review
```bash
git diff --staged --stat
git diff --staged
```

Verify:
- [ ] No credentials, API keys, or secrets
- [ ] No `.env` files staged
- [ ] No unrelated changes mixed in
- [ ] No debug code: `print()`, commented-out blocks, `// TODO: remove`
- [ ] No `.g.dart` files that are out of sync with their source

### 6. Firestore Rules (if `firestore.rules` was modified)
- [ ] Every collection has an explicit auth check
- [ ] No collection left with `allow read, write: if true`
- [ ] Cross-referenced with `firebase_collections.dart`

---

## PRE-COMMIT REPORT FORMAT

After completing all checks, output exactly this:

```
# Pre-Commit Check

## Results
- Code generation: PASS / SKIPPED (no model changes) / FAIL
- Analysis:        PASS (0 issues) / FAIL (N issues)
- Tests:           PASS (N passed) / FAIL (N failed)
- Documentation:   UP TO DATE / UPDATED / NEEDS UPDATE
- Staged review:   CLEAN / ISSUES FOUND

## Ready to commit: YES / NO

[If NO — list exactly what needs fixing before commit]
```

---

## COMMON BUILD RUNNER ISSUES

**Conflict error:**
```bash
# Error: "Found N declared outputs which already exist on disk."
dart run build_runner build --delete-conflicting-outputs
# The --delete-conflicting-outputs flag resolves this
```

**Watch mode (during active development):**
```bash
dart run build_runner watch --delete-conflicting-outputs
# Automatically regenerates on file save — useful when iterating on models
```

**Partial generation (specific file):**
```bash
# Not supported — build_runner always processes the full project
# Just run the full build command
```

---

## ANALYZER SEVERITY LEVELS

| Level | Example | Policy |
|---|---|---|
| **Error** | Type mismatch, undefined method | Fix immediately — won't compile |
| **Warning** | Dead code, deprecated API | Fix before commit |
| **Info** | Style suggestions | Fix before commit |
| **Hint** | `prefer_const_constructors` | Fix before commit |

**All levels are treated the same: fix before committing.** The goal is always zero issues, not zero errors.

---

## ADDING NEW PACKAGES

```bash
flutter pub add package_name
flutter pub add --dev dev_package_name

# After adding: check for version conflicts
flutter pub deps
flutter analyze  # some packages introduce new lint rules
```

Always verify the package version is compatible with:
- Current Flutter SDK version
- Other Firebase packages (keep Firebase packages version-aligned)
- `build_runner` and `freezed` versions if adding codegen packages
