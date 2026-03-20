# Roam Brand & Design Reference

## Colors

| Name | HEX | Token | Usage |
|---|---|---|---|
| **Tangerine** | `#FF5C35` | `ColorTokens.tangerine` | Primary brand, CTAs, icons, interactive elements |
| **Hot Pink** | `#FF3D8A` | `ColorTokens.hotPink` | Events accent, emphasis, alerts |
| **Jade** | `#00C896` | `ColorTokens.jade` | Collabs accent, success, active states |
| **Ink** | `#0B0C14` | `ColorTokens.ink` | Primary dark background |
| **Ink Surface** | `#12141F` | `ColorTokens.inkSurface` | Cards, elevated surfaces |
| **Ink 3** | `#1C1E2E` | `ColorTokens.ink3` | Secondary surface, modal backgrounds |
| **Silver** | `#A3A8C3` | `ColorTokens.silver` | Secondary text, labels, metadata |
| **Cloud White** | `#F4F5FF` | `ColorTokens.cloudWhite` | Primary text on dark backgrounds |
| **Warm Cream** | `#FAF7F2` | `ColorTokens.warmCream` | Light theme scaffold background |
| **Brand Gradient** | `linear-gradient(135deg, #FF5C35 0%, #FF3D8A 60%, #00C896 100%)` | `BrandGradient` | Logo, CTAs, hero text |

> **Source of truth:** BRD (`Context/Roam_BRD_v1.docx`). In code, use `ColorTokens.*`.

## Typography

| Typeface | Weight | Usage |
|---|---|---|
| **Syne** | ExtraBold 800, Bold 700, SemiBold 600 | Display headings, logo, section titles |
| **DM Sans** | Regular 400, Medium 500, SemiBold 600 | Body text, UI labels, buttons |
| **Space Mono** | Regular 400, Bold 700 | Code, metadata labels, tags, timestamps |

## Buttons

- **Shape**: pill (border-radius: 100px)
- **Primary**: brand gradient background, white text
- **Outline**: transparent BG, 1.5px Tangerine border, Tangerine text
- **Ghost**: `rgba(255,255,255,0.07)` BG, Cloud White text
- **Danger**: `rgba(255,61,138,0.15)` BG, 1.5px Hot Pink border, Hot Pink text

## Spacing

Base unit: **4px**. All spacing must be multiples of 4.
Scale: 4 / 8 / 12 / 16 / 24 / 32 / 48 / 64 / 80px

## Motion

| Type | Spec |
|---|---|
| **Entrance** | Fade in + 8px upward translate, 300ms ease-out cubic |
| **Page transitions** | Horizontal slide, spring physics (stiffness 280, damping 24) |
| **Button press** | Scale to 0.96 |
| **Success** | Jade glow pulse |
| **Error** | Hot Pink + shake (3 cycles, 6px) |
