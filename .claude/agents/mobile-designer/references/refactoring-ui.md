# Refactoring UI — Visual Design Reference

Load when: building any new screen, refining existing UI, reviewing visual hierarchy, choosing colors, spacing, or typography, or when a screen "doesn't look right" but you can't pinpoint why.

**Source**: Refactoring UI by Adam Wathan & Steve Schoger — distilled into actionable rules for Reach's Flutter/dark-mode context.

---

## 1. START WITH CONTENT, NOT CHROME

- Design the feature (content, data, interactions) before adding visual polish.
- Start with too much white space, then remove — never the other way around.
- Work in grayscale first to nail hierarchy, then add color.
- Don't add UI chrome (borders, shadows, icons) until the content alone proves insufficient.

---

## 2. VISUAL HIERARCHY

### The Three Levers

Hierarchy is controlled by combining **size**, **weight/emphasis**, and **color/contrast** — never rely on size alone.

| Lever | Primary content | Secondary content | Tertiary content |
|---|---|---|---|
| **Color** | `darkText` (high contrast) | `darkTextSecondary` | `darkTextTertiary` |
| **Weight** | 600–700 (SemiBold/Bold) | 400–500 (Regular/Medium) | 400 (Regular) |
| **Size** | Larger text slot | Base text slot | Smaller text slot |

**Rules:**

- Use 2 font weights max for most UI (normal + bold). Reach uses 400/500 for body, 600/700 for emphasis.
- Never go below font weight 400 for UI text — thin/light weights only work at large display sizes.
- To de-emphasize text, use lighter color instead of smaller font size.
- De-emphasize by reducing contrast, not by making text smaller — small text is an accessibility issue.
- For dark backgrounds: use lower-opacity white or a muted color, NOT grey text (grey on dark looks disabled).

### Labels

- **Labels are a last resort.** If the data speaks for itself (e.g., "janedoe@email.com" is obviously an email), skip the label.
- When labels are needed, de-emphasize the label and emphasize the value — the data matters more.
- Combine label + value when possible (e.g., "12 left in stock" instead of "In Stock: 12").
- For dense UIs where labels are unavoidable, make labels small, uppercase, letter-spaced, and in secondary color.

### Button Hierarchy

Every screen should have a clear action hierarchy:

| Level | Reach Implementation | When |
|---|---|---|
| **Primary** | `FilledButton` (Violet bg, white text) | One per section max — the main action |
| **Secondary** | `OutlinedButton` (Violet border) | Important but not primary |
| **Tertiary** | `TextButton` (no background) | Low-priority or "nice to have" actions |

**Critical rule (ADOPTED):** Destructive actions (delete, remove, leave) MUST use **secondary or tertiary** styling (OutlinedButton or TextButton), NOT FilledButton with danger color. The `buttonDanger` filled style is reserved ONLY for confirmation dialogs where the destructive action is the sole primary action (e.g., a "Delete Circle?" dialog with Cancel + Delete). Everywhere else — list item swipe actions, settings page "Leave Space" buttons, profile "Remove Connection" — use OutlinedButton or TextButton with danger text color.

### Semantics Over Style

- Don't use heading text styles just because something is a heading — use hierarchy.
- Bold doesn't always mean bigger. Sometimes bold + same-size is clearer than bigger + lighter.
- Active nav items should be distinct via color/weight, not just by being bold.

---

## 3. SPACING & LAYOUT

### Spacing System

Define a constrained spacing scale and use nothing else. Adjacent values should differ by at least 25%.

**Reach's scale (updated)**: `4 / 8 / 12 / 16 / 24 / 32 / 48 / 64 / 96 / 128`

The previous top-end (`64 / 80`) had only a 25% jump — right at the usability boundary. Per the guide, adjacent values should differ by >25% so each step feels meaningful. The updated scale replaces 80 with 96 (50% jump from 64) and adds 128 (33% jump from 96) for hero sections, onboarding screens, and large empty states. This ensures every spacing token is a distinct, deliberate choice.

### Applying Spacing

- **Start with too much space**, then tighten. White space should be removed, not added.
- More space **between groups** than within them — this creates visual grouping.
- Form labels should be closer to their input than to the previous field.
- Dense UIs (dashboards, tables) need tighter spacing; marketing/content pages need more.
- Padding inside a component should be proportional to the component's size — a small pill badge needs less padding than a large card.

### Layout Principles

- Don't force everything onto a grid. Grids are a tool, not a religion.
- Use **fixed widths** for sidebars and constrained components. Let the content area flex.
- Set **max-widths** on content to prevent it from stretching too wide on large screens.
- Don't shrink elements until necessary — give them full width until the layout actually requires shrinking.
- **Line length**: 45–75 characters per line for readability. On mobile, the screen width naturally constrains this.

### Relative Sizing Doesn't Scale

- Don't scale padding/margin/spacing proportionally with font size.
- Large elements should use proportionally less padding than small elements — a 48px heading doesn't need 2x the padding of a 16px body text.
- Button padding should be absolute (e.g., `horizontal: 28, vertical: 13`), NOT percentage-based.
- Icons, avatars, and badges should have fixed sizes — not percentage-based.

### Ambiguous Spacing

When elements are too evenly spaced, the layout looks flat and unclear. Fix by:
- Adding more space between unrelated groups
- Reducing space within groups
- Using borders, background colors, or dividers to separate sections — but only after spacing alone fails

---

## 4. TYPOGRAPHY

### Type Scale

Use a hand-crafted scale, not a mathematical ratio. Adjacent sizes should feel distinct.

**Reach uses TextTheme slots** via FlexColorScheme (Syne for display/headline, DM Sans for body/label, Space Mono for metadata). The principle still applies: ensure each slot in the theme is visually distinct from its neighbors.

### Line Height

Line-height is **inversely proportional** to font size and **proportional** to line length:

| Context | Line-height |
|---|---|
| Body text (14–16px), narrow column | ~1.5 |
| Body text (14–16px), wide column | ~1.75–2.0 |
| Small text (12px) | ~1.75 |
| Large headings (24px+) | ~1.25 |
| Display text (36px+) | ~1.0–1.1 |

**Rule**: The bigger the text, the less line spacing it needs. Headlines at 1.5 line-height look awkward — tighten to 1.0–1.25.

### Letter Spacing

- Trust the typeface designer's defaults for body text — don't adjust.
- **Tighten headlines**: Syne is a display font, but if using DM Sans for any large titles, consider `-0.02em` to `-0.05em` letter-spacing.
- **Widen all-caps text**: When using uppercase labels (e.g., Space Mono tags), add `+0.05em` letter-spacing for readability.

### Text Alignment

- **Left-align** almost everything. This is the default for readability.
- Center-align only for short, independent blocks (headings, empty-state messages, card titles under icons).
- If centered text is longer than 2–3 lines, left-align it instead.
- **Right-align numbers** in tables/lists so decimal points line up.
- **Baseline-align** when mixing font sizes on the same line (e.g., price + currency symbol).

### Links in UI

- Not every tappable element needs a colored/underlined treatment.
- In link-heavy interfaces, use heavier font weight or darker color instead of accent color for links.
- Reserve the bold accent-colored treatment for links in body text where they need to stand out.

---

## 5. COLOR

### Palette Structure

A complete color palette has three categories, each needing **multiple shades** (5–10 per hue):

| Category | Reach Implementation | Shades needed |
|---|---|---|
| **Neutrals (greys)** | `darkBg`, `darkBgSecondary`, `darkBgTertiary`, `darkText`, `darkTextSecondary`, `darkTextTertiary` | 8–10 |
| **Primary** | `primary` (Violet `#6C3EFF`) | 5–10 (light through dark) |
| **Accent/Semantic** | `accent` (Coral), `mint`, `success`, `error`, `warning`, `info` | 5–10 each |

### Defining Shades

1. Pick the **base color** (the shade that works as a button background).
2. Pick the **darkest shade** (text on light backgrounds, or dark accents).
3. Pick the **lightest shade** (tinted backgrounds for alerts/badges).
4. Fill in the gaps — aim for 9 shades labeled 100–900.
5. As lightness increases (toward white), **increase saturation** to prevent washed-out tints.
6. As lightness decreases (toward black), also **increase saturation** or **rotate hue** toward the nearest dark hue (0°, 120°, 240°) for richer darks.

### Hue Rotation for Richness

- To make a lighter shade feel more vibrant (not washed out), rotate the hue toward the nearest bright hue: **60° (yellow), 180° (cyan), or 300° (magenta)**.
- To make a darker shade feel rich (not dull), rotate the hue toward the nearest dark hue: **0° (red), 120° (green), or 240° (blue)**.
- Keep rotation under 20–30° or it becomes a different color entirely.

### Greys Are Not Truly Grey

Reach's dark surfaces already use saturated greys (e.g., `#0B0C14`, `#12141F`, `#1C1E2E` — all have a blue-violet tint). This is correct — it makes the palette feel cohesive with the brand.

- **Cool greys** (blue-tinted) feel modern and technical — this is Reach's approach.
- Maintain consistent temperature across all grey shades. If darkBg has a blue hue, lighter greys should too.
- Increase saturation for lighter and darker greys to maintain visual temperature.

### Colored Backgrounds + Text

**Never use grey text on colored backgrounds.** Instead:

- Hand-pick a same-hue color with reduced saturation and adjusted lightness.
- For dark backgrounds with light text: use a color that shares the background's hue but is much lighter.
- **Never use white text with reduced opacity** — it looks muddy on images and busy backgrounds.

### Accessibility

- Normal text: minimum **4.5:1** contrast ratio.
- Large text (18px+ or 14px+ bold): minimum **3:1** contrast ratio.
- Flip the contrast when needed: instead of white text on a dark colored badge, try dark colored text on a light tinted badge — much easier to achieve accessible contrast.
- **Don't rely on color alone** — always add a secondary indicator (icon, text, shape) for state changes. This helps colorblind users.

---

## 6. DEPTH & ELEVATION

### Reach Context

Reach supports both **dark mode** and **light mode**. In dark mode, shadows are less visible so depth relies more on surface color hierarchy and borders. In light mode, shadows become a critical depth cue and should be used more broadly. The full elevation system applies to BOTH themes — adjust shadow opacity per theme (darker/more opaque for light mode, subtler for dark mode).

### Light Source Model

- Light comes from above. Raised elements have lighter top edges, darker bottom shadows.
- Inset elements have darker top edges (shadowed) and lighter bottom edges.
- Use this model for buttons (raised state with top highlight) and inputs (inset with top shadow).

### Shadow / Elevation System

Define 5 elevation levels and use them consistently across both themes:

| Level | Use | Light mode shadow | Dark mode shadow |
|---|---|---|---|
| **xs** | Buttons, subtle card lift | `0 1px 3px hsla(0,0%,0%,.12)` + `0 1px 2px hsla(0,0%,0%,.24)` | `0 1px 3px hsla(0,0%,0%,.3)` |
| **sm** | Cards, list items | `0 3px 6px hsla(0,0%,0%,.15)` + `0 2px 4px hsla(0,0%,0%,.12)` | `0 3px 6px hsla(0,0%,0%,.4)` |
| **md** | Dropdowns, popovers, FAB | `0 5px 15px hsla(0,0%,0%,.2)` + `0 3px 6px hsla(0,0%,0%,.10)` | `0 5px 15px hsla(0,0%,0%,.5)` |
| **lg** | Bottom sheets, drawers | `0 15px 25px hsla(0,0%,0%,.15)` + `0 5px 10px hsla(0,0%,0%,.5)` | `0 15px 25px hsla(0,0%,0%,.6)` |
| **xl** | Modals, fullscreen dialogs | `0 20px 40px hsla(0,0%,0%,.2)` | `0 20px 40px hsla(0,0%,0%,.7)` |

**Light mode**: Use shadows broadly — cards, buttons, elevated surfaces all benefit. Apply the two-shadow technique (direct + ambient) for polish.

**Dark mode**: Shadows are less visible against dark backgrounds. Use them for overlays (modals, sheets, FABs). For cards and list items, prefer surface color hierarchy (`darkBg` → `darkBgSecondary`) as the primary depth cue, with optional subtle xs/sm shadows for extra lift.

### Two-Shadow Technique

Professional shadows combine two shadows: a large soft one (simulates direct light) and a small tight one (simulates ambient shadow underneath). This gives more natural-looking depth.

### Depth Without Shadows (Complementary Techniques)

These work in BOTH themes and supplement the shadow system:

- **Color**: lighter surfaces feel closer, darker feel further. Dark mode: `darkBg` → `darkBgSecondary` → `darkBgTertiary`. Light mode: white → light grey → medium grey.
- **Overlap**: elements that cross boundaries between two backgrounds feel layered.
- **Solid color offsets**: short vertical offset shadow with no blur (a flat-design technique for subtle depth — works especially well in light mode).

### Interactive Elevation

- On press: reduce elevation (scale down, reduce shadow) — this is Reach's `buttonPressScale: 0.96` pattern.
- On drag: increase elevation (larger shadow) to show the element is lifted.

---

## 7. IMAGES

### User-Uploaded Content

Highly relevant for Reach (user avatars, shared photos):

- **Control shape and size**: Always use fixed containers with `BoxFit.cover` — never display user images at intrinsic aspect ratio.
- **Prevent background bleed**: When a user's avatar has a background similar to the app's, the image loses its edge. Fix with a subtle **inset box shadow** (`box-shadow: inset 0 0 0 1px hsla(0,0%,0%,.1)`) rather than a visible border.

### Icons

- Use icons at their **intended size** (16–32px for Lucide). Don't scale 24px icons to 48px — they look chunky.
- If you need a larger icon presence, place the icon inside a colored shape (circle, rounded square).
- Don't scale icons down below their intended size either — they lose clarity.
- Icons are visually "heavy" compared to text — soften them with a lighter/secondary color.

### Text Over Images

When placing text over photos (background images in headers, cards):

1. **Add semi-transparent overlay** — dark overlay for light text, light overlay for dark text.
2. **Lower image contrast** and increase brightness to reduce dynamics.
3. **Colorize**: desaturate image, then overlay a brand color with multiply blend mode.
4. **Text shadow**: large blur radius, no offset — creates a subtle glow for readability.

---

## 8. COMPONENT-LEVEL DECISIONS (Reach-Specific)

### Borders vs. Shadows vs. Background

Reach's dark mode uses **borders** (`violetBorder`) as the primary way to define elements. The guide's hierarchy:

1. **Box shadow** — subtle, doesn't alter layout (least intrusive)
2. **Background color difference** — creates soft grouping
3. **Border** — most explicit separation (Reach's default)

For Reach: use background color difference (`darkBgSecondary` on `darkBg`) as the first choice for grouping, borders for explicit boundaries, and save shadows for elevated UI (modals, sheets).

### Empty States

When a screen has no data, don't leave it blank. Use:
- A relevant Lucide icon at intended size (not scaled up)
- A short, warm message in secondary text color
- An optional action button if there's a clear next step

### Reducing Borders

When a UI has too many borders making it feel "boxy":
- Use spacing to create separation instead
- Use background color changes
- Add borders only to the edge that needs definition (e.g., bottom of a list item, not all four sides)

---

## QUICK REFERENCE — COMMON MISTAKES

| Mistake | Fix |
|---|---|
| All text same size, using bold for emphasis | Use color + weight, not just size |
| Grey text on colored/dark backgrounds | Hand-pick a same-hue muted color |
| Even spacing everywhere | More space between groups, less within |
| Centered text blocks > 3 lines | Left-align |
| Scaling icons beyond intended size | Enclose in a background shape instead |
| Proportional button padding | Use fixed padding values |
| Line-height 1.5 on headlines | Reduce to 1.0–1.25 for display text |
| Using opacity for light text on dark bg | Use actual color values instead |
| Borders everywhere for separation | Try spacing or background color first |
| Equally prominent buttons on a screen | Establish clear primary/secondary/tertiary |
