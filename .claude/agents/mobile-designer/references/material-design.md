# Material Design 3 Reference

Load when: designing Android UI, working with Jetpack Compose, Flutter Material widgets, Web Material components, dynamic color, elevation, M3 motion, or auditing Android UI against MD3 spec.

**Not for:** macOS/iOS native apps (use apple-hig.md), Windows apps (use Fluent Design).

---

## THREE PILLARS

| Pillar | Meaning | Practice |
|---|---|---|
| **Personal** | Adapts to user preference | Dynamic Color from wallpaper |
| **Adaptive** | Works across all devices | Responsive layout, foldable support |
| **Expressive** | Rich visual language | Large corner radii, bold color, motion |

**vs Apple HIG:** Material does addition (expressive, bold, larger radii). Apple does subtraction (minimal, content-first, restrained). Material's corner radii are the largest of any major design system.

---

## COLOR SYSTEM (Dynamic Color)

### Tonal Palette Architecture
M3 generates a complete color scheme from a single **Source Color**:
```
Source Color (seed)
  → Primary Palette     (13 tones: 0–100)
  → Secondary Palette   (13 tones)
  → Tertiary Palette    (13 tones)
  → Neutral Palette     (13 tones)
  → Neutral Variant Palette (13 tones)
  → Error Palette       (13 tones)
```

### Key Color Roles
| Role | Light Tone | Dark Tone | Use |
|---|---|---|---|
| Primary | 40 | 80 | Main interactive elements (FAB, buttons) |
| On Primary | 100 | 20 | Text/icons on Primary |
| Primary Container | 90 | 30 | Secondary emphasis containers |
| On Primary Container | 10 | 90 | Content on Primary Container |
| Secondary | 40 | 80 | Secondary interactive elements |
| Tertiary | 40 | 80 | Contrast, accent emphasis |
| Surface | 99 | 6 | Page main background |
| Surface Variant | 90 | 30 | Cards, blocks |
| On Surface | 10 | 90 | Primary text |
| On Surface Variant | 30 | 80 | Secondary text |
| Outline | 50 | 60 | Borders |
| Outline Variant | 80 | 30 | Weak borders, dividers |
| Error | `#B3261E` | `#F2B8B5` | Error states |
| Background | 99 | 6 | Window background |

### Dynamic Color (Material You) — Android 12+
```kotlin
// Jetpack Compose
val colorScheme = if (dynamicColor && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
    if (darkTheme) dynamicDarkColorScheme(context)
    else dynamicLightColorScheme(context)
} else {
    if (darkTheme) DarkColorScheme
    else LightColorScheme
}

MaterialTheme(colorScheme = colorScheme) { /* ... */ }
```

Always provide a fallback static color scheme for Android 11 and below.

### Generating Your Color Scheme
Use [Material Theme Builder](https://m3.material.io/theme-builder):
- Input one Source Color → auto-generates full Light/Dark scheme
- Export as Compose tokens, CSS custom properties, or Figma tokens
- Use `MaterialTheme` (Compose) or `Theme.Material3` (XML Views)

---

## TYPOGRAPHY

### Font Stack
```
Android:  Roboto (system default)
Web:      'Roboto', system-ui, sans-serif
Flutter:  Roboto (Android) / SF Pro (iOS) — auto-adapted
```

### Full Type Scale
| Role | Size | Weight | Line Height | Letter Spacing | Use |
|---|---|---|---|---|---|
| Display Large | 57sp | Regular | 64sp | -0.25sp | Hero numbers, massive titles |
| Display Medium | 45sp | Regular | 52sp | 0 | Large titles |
| Display Small | 36sp | Regular | 44sp | 0 | Sub-large titles |
| Headline Large | 32sp | Regular | 40sp | 0 | Page titles |
| Headline Medium | 28sp | Regular | 36sp | 0 | Section titles |
| Headline Small | 24sp | Regular | 32sp | 0 | Card titles |
| Title Large | 22sp | Regular | 28sp | 0 | Top App Bar title |
| Title Medium | 16sp | Medium | 24sp | +0.15sp | Tabs, nav labels |
| Title Small | 14sp | Medium | 20sp | +0.1sp | Small titles |
| Body Large | 16sp | Regular | 24sp | +0.5sp | Default body text |
| Body Medium | 14sp | Regular | 20sp | +0.25sp | Secondary body |
| Body Small | 12sp | Regular | 16sp | +0.4sp | Supplemental text |
| Label Large | 14sp | Medium | 20sp | +0.1sp | Button labels |
| Label Medium | 12sp | Medium | 16sp | +0.5sp | Badges |
| Label Small | 11sp | Medium | 16sp | +0.5sp | Timestamps, captions |

**vs Apple iOS:** Material Body Large = 16sp; Apple Body = 17pt. Material is slightly smaller but wider with more letter-spacing. Material uses Medium weight heavily; Apple prefers Regular.

---

## SHAPE SYSTEM

M3 uses a 6-level shape scale (in dp):

| Level | Radius | Used On |
|---|---|---|
| None | 0dp | — |
| Extra Small | 4dp | Text Field, Menu, Tooltip |
| Small | 8dp | Chip, Snackbar, Search |
| Medium | 12dp | Card, Search Bar, List Item |
| Large | 16dp | FAB, Navigation Drawer, Sheet |
| Extra Large | 28dp | Dialog, Bottom Sheet, Date Picker |
| Full | 50% (circle) | FAB Mini, Icon Button, Avatar |

**vs iOS:** Material = largest radii (Dialog 28dp, Button 20dp). Apple = moderate (Dialog ~14px, Card 12–16pt). Fluent = smallest (Dialog 8px). Material's softness is a deliberate brand choice.

---

## ELEVATION SYSTEM

M3 uses **Surface Tint** (Primary color overlay) instead of heavy shadows:

| Level | Tint Opacity | Shadow | Use |
|---|---|---|---|
| 0 | 0% | None | Surface base |
| 1 | 5% | Faint | Cards (Filled), Navigation Bar |
| 2 | 8% | Slight | Elevated Cards |
| 3 | 11% | Medium | FAB, Snackbar, Top App Bar scrolled |
| 4 | 12% | — | Rarely used |
| 5 | 14% | Visible | Navigation Drawer |

```css
/* Surface Tint implementation */
.elevation-1 {
  background: linear-gradient(
    rgba(var(--md-primary-rgb), 0.05),
    rgba(var(--md-primary-rgb), 0.05)
  ), var(--md-surface);
}
```

**Dark mode critical**: shadows are nearly invisible on dark backgrounds. Surface Tint is the *only* way to communicate elevation in dark mode. Don't skip it.

---

## COMPONENTS — FULL SPEC

### Buttons
| Type | Height | Corner Radius | Use |
|---|---|---|---|
| Filled | 40dp | 20dp (full round) | Primary action |
| Outlined | 40dp | 20dp | Secondary action |
| Text | 40dp | 20dp | Low-priority action |
| Tonal | 40dp | 20dp | Between Filled and Outlined |
| FAB Mini | 40dp | 12dp | Secondary floating action |
| FAB | 56dp | 16dp | Primary floating action |
| Extended FAB | 56dp | 16dp | FAB with label text |
| Icon Button | 40×40dp | 20dp | Icon-only action |

### Text Fields
| Type | Height | Corner | Feature |
|---|---|---|---|
| Filled | 56dp | Top 4dp only | Bottom underline |
| Outlined | 56dp | 4dp all sides | Full border |

Both types: label floats above on focus/fill; placeholder shows in empty unfocused state.

### Cards
| Type | Corner | Elevation | Differentiation |
|---|---|---|---|
| Filled | 12dp | 0 | Background color difference |
| Elevated | 12dp | Level 1 | Drop shadow |
| Outlined | 12dp | 0 | Border |

### Navigation Components
| Component | Height/Width | Items | Best For |
|---|---|---|---|
| Navigation Bar | 80dp height | 3–5 | Phone portrait |
| Navigation Rail | 80dp width | 3–7 | Phone landscape, small tablet |
| Navigation Drawer (modal) | 360dp width | Any | Large tablet, desktop |
| Navigation Drawer (permanent) | 360dp width | Any | Desktop always-visible |

### Other Components
| Component | Key Spec |
|---|---|
| Bottom Sheet | Top corners 28dp radius |
| Dialog | 28dp radius, elevation 3 |
| Chip | 8dp radius |
| Snackbar | 4dp radius, auto-dismiss |
| Top App Bar | Various heights (small: 64dp, medium: 112dp, large: 152dp) |
| Navigation Bar indicator | 64×32dp pill, 16dp radius |

### Touch Targets
```
Minimum:     48×48dp
Recommended: 56×56dp (FAB)
Min gap:     8dp between targets
```

---

## NAVIGATION PATTERNS

### Device → Pattern Mapping
| Device | Navigation | Component |
|---|---|---|
| Phone portrait | Bottom | Navigation Bar (3–5 items) |
| Phone landscape | Side | Navigation Rail |
| Small tablet | Side | Navigation Rail |
| Large tablet | Permanent side | Navigation Drawer |
| Foldable (folded) | Side | Navigation Rail |
| Foldable (unfolded) | Permanent side | Navigation Drawer |
| Desktop/Web | Permanent side | Navigation Drawer |

### Navigation Bar Anatomy
```
┌─────────────────────────────────────┐
│              Content                │
├──────┬──────┬──────┬──────┬────────┤
│  🏠   │  🔍   │  ➕   │  💬   │  👤    │
│ Home │Search│ Add  │ Chat │Profile │
└──────┴──────┴──────┴──────┴────────┘
  Active item shows: icon + label + pill indicator (64×32dp)
  Inactive: icon + label (no indicator)
```

### Adaptive Navigation (Foldable Support)
```kotlin
// Compose with WindowSizeClass
val windowSizeClass = calculateWindowSizeClass(this)
when (windowSizeClass.widthSizeClass) {
    WindowWidthSizeClass.Compact -> BottomNavigationBar()
    WindowWidthSizeClass.Medium -> NavigationRail()
    WindowWidthSizeClass.Expanded -> NavigationDrawer()
}
```

---

## MOTION SYSTEM

### Duration Scale
| Name | Duration | Use |
|---|---|---|
| Short 1 | 50ms | Select/deselect |
| Short 2 | 100ms | Simple state change |
| Short 3 | 150ms | Small component appears |
| Short 4 | 200ms | Standard interaction |
| Medium 1 | 250ms | Panel expand |
| Medium 2 | 300ms | Standard transition |
| Medium 3 | 350ms | Complex transition |
| Medium 4 | 400ms | Full-screen transition |
| Long 1–2 | 450–500ms | Emphasis animations |
| Extra Long 1–4 | 700–1000ms | Rare; very complex |

### Easing Curves
```css
/* Standard easing */
--md-standard:             cubic-bezier(0.2, 0, 0, 1);
--md-standard-decelerate:  cubic-bezier(0, 0, 0, 1);
--md-standard-accelerate:  cubic-bezier(0.3, 0, 1, 1);

/* Emphasized (more expressive) */
--md-emphasized:            cubic-bezier(0.2, 0, 0, 1);
--md-emphasized-decelerate: cubic-bezier(0.05, 0.7, 0.1, 1);
--md-emphasized-accelerate: cubic-bezier(0.3, 0, 0.8, 0.15);
```

### Transition Patterns
| Pattern | Trigger | Example |
|---|---|---|
| Container Transform | Element expands to page | Card → detail screen |
| Shared Axis | Same-level navigation | Tab switching (slides) |
| Fade Through | Unrelated screen switch | Bottom nav switching |
| Fade | Simple appear/disappear | Dialog, Snackbar |

---

## DARK THEME

### Core Rules
```
Background / Surface: #1C1B1F  (Neutral Tone 6 — not pure black #000000)
On Surface:           #E6E1E5  (not pure white #FFFFFF)
```

| Rule | Practice |
|---|---|
| No pure black | Use `#1C1B1F` (Neutral Palette Tone 6) |
| No large white areas | Surface Tint replaces white cards |
| Desaturate colors | Primary uses Tone 80 in dark (brighter than light's Tone 40) |
| Surface Tint essential | Only way to show elevation hierarchy in dark |

**vs Apple Dark Mode:** Apple uses `#1E1E1E` (neutral); Material uses `#1C1B1F` (slight purple cast from Neutral palette). Both avoid pure black. Both desaturate colors in dark mode.

---

## M3 AUDIT CHECKLIST

### Design
- [ ] Color scheme uses M3 roles (Primary/Secondary/Tertiary + Surface series)
- [ ] Buttons: full round corners (20dp radius)
- [ ] Cards: 12dp corner radius
- [ ] Dialogs: 28dp corner radius
- [ ] Touch targets ≥ 48dp
- [ ] Type scale matches M3 (Body Large = 16sp)
- [ ] Elevation uses Surface Tint, not shadows
- [ ] Navigation matches device size class

### Dark Theme
- [ ] Surface not pure black (uses Neutral Tone 6)
- [ ] On Surface not pure white
- [ ] Primary uses Tone 80 in dark mode
- [ ] Surface Tint visible on elevated surfaces
- [ ] Contrast ≥ 4.5:1 in dark mode

### Android Implementation
- [ ] Dynamic Color supported on Android 12+ (API 31)
- [ ] Static fallback for Android 11 and below
- [ ] Uses `MaterialTheme` (Compose) or `Theme.Material3` (XML)
- [ ] Window size classes implemented for adaptive navigation
