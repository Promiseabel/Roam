# Accessibility Reference

Full accessibility spec for iOS and Android. Load when: accessibility questions, VoiceOver, Dynamic Type, contrast, motor, Reduce Motion, or building any form/input.

---

## WHY IT MATTERS

15% of the global population has a disability. Apple reviews apps for accessibility compliance. Inaccessible apps face App Store rejection. Accessible design also benefits everyone — larger tap targets, clearer labels, better contrast improve usability for all users.

---

## VOICEOVER (iOS Screen Reader)

### Labels
- Every interactive element needs a meaningful `accessibilityLabel`
- Keep labels concise — don't include element type ("button", "image") — VoiceOver announces that automatically
- Use `accessibilityHint` for what an action *does* (not what it is)

```swift
// SwiftUI
Button(action: sendMessage) {
    Image(systemName: "paperplane.fill")
}
.accessibilityLabel("Send message")
.accessibilityHint("Sends your message to the conversation")

// Bad
.accessibilityLabel("Send message button") // redundant "button"
```

### Traits
Declare element type so VoiceOver announces it correctly:
- `.isButton` — tappable action
- `.isHeader` — section heading (users can navigate by heading)
- `.isLink` — opens external content
- `.isImage` — visual content
- `.isSelected` — current selection state
- `.isEnabled` / `.isDisabled`

### Grouping
Combine related elements so VoiceOver reads them as one:
```swift
VStack {
    Text("John Doe")
    Text("Last seen 2 minutes ago")
}
.accessibilityElement(children: .combine)
.accessibilityLabel("John Doe, last seen 2 minutes ago")
```

### Navigation Order
VoiceOver moves top-to-bottom, left-to-right. Use `.accessibilitySortPriority()` when visual layout doesn't match logical reading order.

### Testing VoiceOver
1. Enable in Settings → Accessibility → VoiceOver
2. Navigate your entire app using only swipe gestures
3. Every flow must be completable without seeing the screen

---

## DYNAMIC TYPE (iOS)

### Never hard-code font sizes
```swift
// ✅ Correct — scales with user settings
Text("Hello").font(.body)
Text("Title").font(.headline)

// ❌ Wrong — locked, inaccessible
Text("Hello").font(.system(size: 17))
```

### Text Styles That Scale
| Style | Default Size | Use For |
|---|---|---|
| `.largeTitle` | 34pt | Top-level screen titles |
| `.title` | 28pt | Section headings |
| `.title2` | 22pt | Sub-section headings |
| `.title3` | 20pt | Content headings |
| `.headline` | 17pt Semibold | Emphasized content |
| `.body` | 17pt | Primary content |
| `.callout` | 16pt | Secondary content |
| `.subheadline` | 15pt | Supporting text |
| `.footnote` | 13pt | Metadata |
| `.caption` | 12pt | Labels, captions |
| `.caption2` | 11pt | Absolute minimum |

### Test at Maximum Size
Always test at XXXL Accessibility text size:
- No text truncated that shouldn't be
- No layout overflow
- No buttons with clipped labels
- Use `minimumScaleFactor(0.8)` only as last resort for single-line constraints

### Custom Fonts That Scale
```swift
// Custom font that still respects Dynamic Type
Text("Hello")
    .font(.custom("YourFont-Regular", size: 17, relativeTo: .body))
```

---

## COLOR CONTRAST (WCAG 2.1)

| Text Type | Minimum | Target |
|---|---|---|
| Normal text (< 18pt) | 4.5:1 | 7:1 |
| Large text (≥ 18pt regular, ≥ 14pt bold) | 3:1 | 4.5:1 |
| UI components (icons, borders) | 3:1 | 4.5:1 |

**Test in BOTH light and dark mode.** A common failure: perfect contrast in light mode, broken in dark mode.

### Tools
- Xcode Accessibility Inspector (built-in)
- Apple's Color Contrast Calculator
- Enable "Increase Contrast" in Simulator to see how your app looks

### Never convey information through color alone
Always add a secondary signal: shape, icon, label, or pattern.

```
❌ Red border = error (color blind users miss this)
✅ Red border + error icon + error message below field
```

---

## REDUCE MOTION

### Check the Setting
```swift
// UIKit
UIAccessibility.isReduceMotionEnabled

// SwiftUI
@Environment(\.accessibilityReduceMotion) var reduceMotion
```

### Don't Remove — Replace
Removing all animation breaks meaning. Replace with reduced alternatives:

| Full Animation | Reduced Alternative |
|---|---|
| Slide transition | Cross-dissolve |
| Parallax effect | None (static) |
| Bounce spring | Simple linear fade |
| Expanding card | Fade in |
| Autoplaying video | Pause |

### Rule
Any state change that relies on animation to communicate meaning must have a non-animated fallback.

---

## MOTOR ACCESSIBILITY

- **Minimum 44×44pt touch targets** — smaller targets cause 25%+ tap error rates
- **Minimum 8pt gap** between all interactive targets
- **Support Switch Control** — all flows must be navigable
- **Avoid time-sensitive interactions** that can't be extended
- **Multi-finger gestures** for essential features = accessibility failure. Always provide a button alternative.

---

## COGNITIVE ACCESSIBILITY

- One primary action per screen maximum
- Use familiar, standard patterns — users shouldn't learn new conventions
- Clear error messages with specific recovery instructions ("Enter a valid email address" not "Invalid input")
- Never rely on sound alone — add visual + haptic
- Use plain language — aim for 8th grade reading level in UI copy

---

## ANDROID ACCESSIBILITY (TalkBack)

Equivalent to VoiceOver. Same principles apply:
```kotlin
// Jetpack Compose
Button(onClick = { sendMessage() }) {
    Icon(Icons.Default.Send, contentDescription = "Send message")
}
// contentDescription IS the accessibility label in Compose
```

- `contentDescription` on all `Icon`, `Image`, `IconButton`
- `semantics { heading() }` for section headers
- `clearAndSetSemantics` to replace automatic semantics when needed
- Test with TalkBack enabled in Android Accessibility settings

---

## XCODE AUDIT

Run before every release:
1. Product menu → Accessibility Inspector
2. Run Audit (lightning bolt icon)
3. Fix all red issues; review yellow warnings
4. Check contrast ratios for all text/background combinations
