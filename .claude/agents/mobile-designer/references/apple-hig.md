# Apple HIG Deep Reference

Load when: designing iOS-specific UI, working with SF Symbols, Materials/vibrancy, dark mode, app icons, motion, or any iOS-native component. Covers the full Apple Human Interface Guidelines foundation and components sections.

---

## FOUR HIG PRINCIPLES (expanded)

**Clarity**: Text legible at every size. Icons precise, unambiguous. Generous whitespace groups related content and lets primary elements breathe. Every element earns its place.

**Deference**: UI controls support tasks rather than competing with content. Translucency and blur hint at context beneath without obscuring it. Color reinforces interactivity, not decoration.

**Depth**: Modal sheets slide up — so they slide back down. Views pushed right slide back left. Every motion follows physics. Users always feel where they came from and where they are.

**Consistency**: SF Symbols for standard concepts. Native components for navigation. System gestures untouched. Users apply existing iOS knowledge immediately — zero learning curve for conventions.

---

## TYPOGRAPHY — FULL SPEC

### Font Family
- **SF Pro Text**: body, labels, sizes ≤ 19pt
- **SF Pro Display**: headings, titles, sizes ≥ 20pt (slightly different optical metrics — matters at large sizes)
- **SF Pro Rounded**: friendly, casual contexts
- **SF Mono**: code, technical data, monospace requirements
- **New York**: serif companion for editorial/reading contexts

### Full Type Scale
| Style | Default | Weight | Line Height | Use |
|---|---|---|---|---|
| Large Title | 34pt | Bold | 41pt | Top-level screens (collapsible) |
| Title 1 | 28pt | Bold | 34pt | Major headings |
| Title 2 | 22pt | Bold | 28pt | Section headings |
| Title 3 | 20pt | Semibold | 25pt | Sub-section headings |
| Headline | 17pt | Semibold | 22pt | Content emphasis |
| Body | 17pt | Regular | 22pt | Primary content |
| Callout | 16pt | Regular | 21pt | Secondary content |
| Subheadline | 15pt | Regular | 20pt | Supporting text |
| Footnote | 13pt | Regular | 18pt | Metadata, timestamps |
| Caption 1 | 12pt | Regular | 16pt | Labels, captions |
| Caption 2 | 11pt | Regular | 13pt | Absolute minimum |

### Typography Rules
- Use **text styles** (`.body`, `.headline`), never fixed sizes — Dynamic Type must work
- **Avoid**: Ultralight, Thin, Light weights — low accessibility, especially on dark backgrounds
- **3–4 hierarchy levels max** per screen: fewer = visual flatness; more = confusion
- Vary **weight before size** for subtle hierarchy distinctions
- **Limit typefaces**: SF Pro family only, or add one custom font for headings maximum
- Never use bold for body copy — reserve bold/semibold for headings and emphasis

---

## COLOR SYSTEM

### Semantic Colors — Always Use
Never hardcode hex values for system colors. They auto-adapt to dark mode, high contrast, and accessibility settings.

**Backgrounds:**
```
systemBackground          → primary background (white ↔ near-black)
secondarySystemBackground → grouped lists, cards
tertiarySystemBackground  → nested content areas
```

**Text/Labels:**
```
label                     → primary text
secondaryLabel            → supporting text (~60% opacity)
tertiaryLabel             → hints, placeholders (~30% opacity)
quaternaryLabel           → very subtle
```

**Interactive:**
```
systemBlue    → links, interactive elements (never hardcode #007AFF)
systemRed     → destructive actions, errors
systemGreen   → success, confirmation
systemOrange  → warnings
systemGray    → disabled, secondary
```

**Fills (UI element backgrounds):**
```
systemFill           → thin elements (sliders, switches)
secondarySystemFill  → medium elements (selected state backgrounds)
tertiarySystemFill   → large elements (input fields)
```

### Color Rules
1. **Reserve brand accent color for interactive elements only** — trains users "this color = tappable"
2. **Never use color as the only signal** — always pair with icon, label, or shape (8% of men are color blind)
3. **Never use the same color for different meanings**
4. **Never hardcode system colors** — they change between OS versions

### Dark Mode
- Use semantic system colors — they swap automatically
- Custom colors: always provide both light and dark variants in asset catalog
- Backgrounds: `#121212`–`#1E1E1E` (not pure `#000000` — too harsh, visually disconnected)
- Desaturate colors slightly — neon/saturated colors feel aggressive against dark backgrounds
- **Test contrast in both modes** — most failures happen in dark mode
- For nav bars: light mode ~92–96% opacity blur; dark mode `#1C1C1E` reduced translucency

### iOS Dark Mode Exact Values (when you need specific values)
```
Primary background (dark):  #1C1C1E
Secondary background (dark): #2C2C2E
Tertiary background (dark):  #3A3A3C
System blue (dark):          #0A84FF  (not #007AFF)
System red (dark):           #FF453A
System green (dark):         #32D74B
```

---

## MATERIALS & VIBRANCY

Materials are iOS's system for creating depth through translucency and blur — a core part of the visual language, not decoration.

### How It Works
A **material** blurs + tints the content behind it. **Vibrancy** applied on top pulls colors forward from behind the material, making text and symbols glow with ambient color.

### Material Thickness Levels
| Material | Opacity | When to Use |
|---|---|---|
| `.ultraThinMaterial` | Minimal | Subtle overlay, background context is important |
| `.thinMaterial` | Light | Light separation: overlaid toolbars, controls |
| `.regularMaterial` | Medium | Standard sheets, sidebars, popovers |
| `.thickMaterial` | Heavy | Strong separation needed |
| `.ultraThickMaterial` | Maximum | Context behind is unimportant |

### Usage Rules
- Use materials for: **navigation bars, tab bars, sheets, sidebars, popovers, overlaid toolbars**
- Thicker = better text contrast; thinner = more background context visible
- Prefer **SF Symbols over full-color icons on material backgrounds** — they work with vibrancy automatically; full-color images may not have sufficient contrast
- Don't use materials where background adds no value — use opaque backgrounds
- **Liquid Glass** (iOS 26+): next-generation material with dynamic tinting and fluid responsiveness; all standard system components will adopt it

### Vibrancy Label Levels (for text on material)
```
.primary    → highest contrast, main labels
.secondary  → medium contrast, supporting text
.tertiary   → low contrast, hint text
.quaternary → only on thick/regular materials (avoid on thin — too low contrast)
```

### iOS Depth: Layering Not Shadows
iOS achieves depth through layering, not heavy drop shadows (that's Material Design):
- Modal sheets layered above content
- Blur revealing underlying content
- Scale + parallax on home screen
- Dimmed scrim for modals (content beneath visible but receded)

---

## SF SYMBOLS

6,000+ icons that integrate seamlessly with SF Pro. Use them for all standard concepts.

### Why SF Symbols
- Auto-match weight and size of surrounding text
- Adapt to dark mode, vibrancy, and accessibility automatically
- Support 9 weights and 3 scales
- Rendering modes: Monochrome, Hierarchical, Palette, Multicolor, Variable Color

### Rendering Modes
| Mode | How | When |
|---|---|---|
| **Monochrome** | Single color, adapts to tint | Nav bars, toolbars, default |
| **Hierarchical** | Primary/Secondary/Tertiary depth | When depth adds meaning |
| **Palette** | Custom colors per layer | Brand colors needed |
| **Multicolor** | Full color, predefined | System symbols with inherent color meaning |
| **Variable Color** | Represents changing values | Signal strength, battery |

### Rules
- Use standard symbols for standard functions — users recognize them across all apps:
  - `trash` = delete, `square.and.arrow.up` = share, `plus` = add, `magnifyingglass` = search
- **Don't customize locked symbols** — those depicting Apple products/features are locked
- **Always provide `accessibilityLabel`** — symbols are not visible to VoiceOver
- Use `.automatic` rendering mode to let the system pick the preferred rendering
- SF Symbols app: browse symbols, preview weights, check usage restrictions before using

---

## NAVIGATION COMPONENTS (Full Spec)

### Tab Bar
- Height: 49pt + bottom safe area
- Icon size: 25pt
- Active: filled icon + brand tint color
- Inactive: outline icon + gray
- Never put actions (compose, create) in tab bar — use FAB or nav bar button
- iPadOS 18+: support tab-to-sidebar toggle with `NavigationSplitView`

### Navigation Bar
- Standard height: 44pt
- Large title height: 96pt (collapses on scroll to 44pt)
- Title: centered on iOS, left-aligned on macOS
- Back button: always chevron.left + previous screen title (truncated if needed)
- Trailing actions: max 2 icons; use `...` overflow beyond that
- Large title style: use on top-level screens; standard on all others

### Bottom Sheet (UISheetPresentationController)
```swift
let sheet = viewController.sheetPresentationController
sheet?.detents = [.medium(), .large()]
sheet?.prefersGrabberVisible = true
sheet?.prefersScrollingExpandsWhenScrolledToEdge = false
```
- Snap points: `.medium()` (half height), `.large()` (full height), custom `.custom()`
- Grabber handle: always visible for draggable sheets
- Dismiss: swipe down, tap scrim, or explicit close button

### Contextual Menu (Long-Press)
```swift
.contextMenu {
    Button("Copy", systemImage: "doc.on.doc") { }
    Button("Share", systemImage: "square.and.arrow.up") { }
    Divider()
    Button("Delete", systemImage: "trash", role: .destructive) { }
}
```

---

## APP ICONS (iOS 18+)

### Three Required Variants
1. **Light**: default; vibrant colors; clear shapes on bright background
2. **Dark**: subdued palette; omit background — Apple adds it automatically
3. **Tinted**: grayscale design; Apple applies user's chosen tint color

For tinted icon: grayscale designs work best because Apple overlays the user's accent color.

### Design Rules
- **Simple**: one concept, legible at 29×29px
- **No text**: illegible at small sizes; rejected at App Store review
- **No transparency**: all pixels fully opaque (alpha = rejection)
- **No Apple products**: no iPhone, Mac, system UI elements
- **No rounded corners**: Apple masks automatically — adding your own compounds the curve
- **No screenshots**: interface screenshots inside icons = instant rejection
- Rich visual detail: use shading, texture, highlighting to communicate concept
- 1024×1024px master in Xcode asset catalog — Apple generates all needed sizes
- **Icon Composer** (Xcode 16): tool for creating layered icons compatible with Liquid Glass

### Consistency Across Variants
- Dark and tinted icons must be recognizably the same icon
- Preserve shape and concept; adapt color palette
- Dark: harmonize colors to match soft light icon; not too bright
- Test all three variants on an actual device — simulator can mislead

---

## MOTION (Full Spec)

### Motion Principles
1. **Realism**: motion obeys physics. A view that slides in from the right slides back right — never disappears.
2. **Purpose**: every animation communicates something. If you can't explain what it communicates, remove it.
3. **Spring physics**: iOS uses spring animations, not linear/ease. They feel alive. Use `.spring()` in SwiftUI; `UISpringTimingParameters` in UIKit.
4. **Timing hierarchy**: critical feedback 100–200ms; navigation transitions 250–350ms; elaborate reveals 400–500ms.

### Standard iOS Transitions
| Transition | Trigger | Direction |
|---|---|---|
| Push | Drill down | Slides in from right |
| Pop | Back | Slides out to right |
| Modal cover | Present full-screen | Slides up from bottom |
| Sheet | Present half-screen | Slides up from bottom |
| Cross-dissolve | Context switch (no hierarchy) | Fades |
| Scale + fade | Alert, popover | Scales from origin |

### Reduce Motion — Required Support
```swift
@Environment(\.accessibilityReduceMotion) var reduceMotion

var transition: AnyTransition {
    reduceMotion ? .opacity : .slide
}
```

Replacements:
- Slide transitions → cross-dissolve
- Parallax → static
- Bounce spring → simple fade
- Autoplaying content → paused

### Haptics (Full Spec)
| Type | Use |
|---|---|
| `.light` | Toggle switches, chip selections |
| `.medium` | Button taps, action confirms |
| `.heavy` | Errors, destructive confirms |
| `.success` | Completed: sent, saved, purchased |
| `.warning` | Caution states |
| `.error` | Failed actions, network errors |
| `.selectionChanged` | Picker scrolling, slider adjustments |

---

## COMPONENTS (iOS Native)

### Lists
- Min row height: 44pt
- Icon/avatar left margin: 72pt from screen edge
- Primary text: 17pt `.body`
- Secondary text: 15pt `.subheadline`, `secondaryLabel` color
- Disclosure chevron: right edge, only when navigable
- Swipe trailing = destructive (delete, remove); leading = positive (archive, mark read)

### Buttons
```
Primary (filled)  → 1 per screen, bottom of screen, full-width or prominent
Secondary (tinted) → Supporting action
Tertiary (plain)  → Lowest priority, inline
Destructive       → Red tint, requires confirmation
```

### Inputs
- Label above field always — placeholder disappears on focus
- Input height: 44–56pt
- Error: red border + red message below (never shake alone)
- Keyboard type must match: `.emailAddress`, `.phonePad`, `.numberPad`, `.URL`
- Always allow tap-outside keyboard dismissal

### Alerts
- Reserve for irreversible or safety-critical actions only
- Max 2–3 buttons; destructive = red, listed last, never default
- Cancel always available and listed first for destructive alerts
