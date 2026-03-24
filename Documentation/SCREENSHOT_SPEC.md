# Roam — Screenshot Specification

## Required Screenshots

6 screenshots per device size, in the order shown below. Each screenshot should have a brief headline overlay using **Syne Bold** on the brand gradient background.

### Shot 1: Discover Map

| Field | Value |
|---|---|
| **Screen** | Discover tab with map view |
| **Content** | Map centered on a city area with 4-6 venue pins visible, bottom sheet partially showing nearest venues |
| **Headline** | "Discover venues nearby" |
| **Key elements** | Map pins (Tangerine color), venue cards in bottom sheet, search bar at top |

### Shot 2: Venue Detail

| Field | Value |
|---|---|
| **Screen** | Venue detail screen |
| **Content** | A cafe or bar with 3-5 checked-in people visible, each showing name + vibe chip |
| **Headline** | "See who's here" |
| **Key elements** | People list with vibe chips (Chill, Social, Working), Wave button visible, venue info header |

### Shot 3: Wave Sent

| Field | Value |
|---|---|
| **Screen** | Wave confirmation |
| **Content** | Wave sent animation / confirmation with the recipient's name and vibe |
| **Headline** | "Wave at someone interesting" |
| **Key elements** | Wave animation, Tangerine accent, recipient card |

### Shot 4: Mutual Wave

| Field | Value |
|---|---|
| **Screen** | Mutual wave celebration |
| **Content** | Celebration screen showing a mutual wave between two users, with Jade success colors |
| **Headline** | "It's mutual!" |
| **Key elements** | Jade glow, both user names, "Start chatting" CTA |

### Shot 5: Collab + Chat

| Field | Value |
|---|---|
| **Screen** | Collab detail with chat |
| **Content** | Active chat between two users with a collab card showing where/when details |
| **Headline** | "Plan to meet up" |
| **Key elements** | Chat bubbles, collab card (Jade accent), message input |

### Shot 6: Profile with Vibes

| Field | Value |
|---|---|
| **Screen** | Profile screen |
| **Content** | User profile showing name, photo, selected vibes as chips, and preferences |
| **Headline** | "Express yourself" |
| **Key elements** | Vibe chips (colorful), profile photo, edit button |

---

## Device Sizes

| Device | Resolution | Aspect Ratio | Required By |
|---|---|---|---|
| iPhone 6.7" (15 Pro Max) | 1290 x 2796 px | 9:19.5 | App Store (required) |
| iPhone 6.5" (11 Pro Max) | 1284 x 2778 px | 9:19.5 | App Store (required) |
| iPhone 5.5" (8 Plus) | 1242 x 2208 px | 9:16 | App Store (optional, recommended) |
| iPad 12.9" (Pro) | 2048 x 2732 px | 3:4 | App Store (if supporting iPad) |
| Android Phone | 1080 x 1920 px (min) | 9:16 | Play Store (required) |
| Android 7" Tablet | 1200 x 1920 px | 10:16 | Play Store (optional) |

## Design Guidelines

- **Background**: Use the brand dark theme (Ink `#0B0C14`) for all screenshots
- **Headlines**: Syne Bold, Cloud White (`#F4F5FF`), placed above or below the device frame
- **Accent colors**: Tangerine (`#FF5C35`) for primary actions, Jade (`#00C896`) for success states
- **No personal data**: Use test accounts with generic names ("Alex", "Jordan", "Sam")
- **Status bar**: Clean — full battery, strong signal, current time
- **Framing**: Optional device frame around screenshots (Apple/Google guidelines allow both)

## Production Notes

- Screenshots are a manual task requiring the app running with test data
- Use the MCP Flutter Inspector to capture pixel-perfect screenshots
- Ensure all UI elements are in their "loaded" state (no skeletons, no loading spinners)
- Test data should show a realistic but diverse set of vibes and user names
