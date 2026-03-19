# Inclusion, Privacy & RTL Reference

Load when: localization, RTL layout, permission design, privacy, data handling, inclusive language, or designing for global audiences.

---

## INCLUSION — HIG Principle

Inclusive apps put people first. They communicate respectfully and present content that everyone can access and understand.

### Language & Copy
- Use **plain language** — target 8th grade reading level in all UI copy
- Avoid idioms and metaphors that don't translate across cultures
- Use **gender-neutral language** — "they/them" or "you" by default
- Never blame the user in error messages ("Something went wrong" not "You entered an invalid value")
- Error messages must include recovery paths: "Enter a valid email address like name@example.com"
- Avoid urgency language in non-urgent contexts ("Don't miss out!", "Last chance!")

### Imagery & Representation
- Use diverse representations of people: age, ethnicity, ability, body type
- Avoid stereotypes in illustrations, sample content, and placeholder data
- When using human photos/illustrations, represent your actual user base
- Sample data (names, faces) should reflect global diversity, not a single demographic

---

## RIGHT-TO-LEFT (RTL) LAYOUT

### Scale of Impact
Over **400 million people** use RTL scripts (Arabic, Hebrew, Farsi, Urdu). Yet 36% of translated apps fail to properly format RTL navigation and controls. RTL support is not optional for global apps.

### iOS RTL Support
iOS automatically mirrors layouts for RTL locales when you use Auto Layout and SwiftUI — but custom drawing and hardcoded constraints break it.

**What mirrors automatically:**
- Navigation bar (back button moves to right, title right-aligned)
- Tab bar (tab order reverses)
- Table/List swipe actions (swap sides)
- Auto Layout leading/trailing constraints
- SwiftUI `HStack` and `Spacer` ordering
- SF Symbols with directional variants (see below)

**What you must fix manually:**
- Hardcoded `.left` / `.right` → use `.leading` / `.trailing`
- `CGRect` with hardcoded x positions
- Custom drawing in `drawRect`
- Gradient directions
- Animations that slide in from a fixed side

### SwiftUI RTL Pattern
```swift
// ✅ RTL-safe: uses environment
@Environment(\.layoutDirection) var layoutDirection

// ✅ Auto-mirrors in RTL
HStack {
    Image(systemName: "person.fill")
    Text("Profile")
    Spacer()
    Image(systemName: "chevron.right")  // Use chevron.right — SF Symbols mirrors this
}
```

### SF Symbols: Mirror or Don't Mirror?
**Mirror in RTL** (directional — implies movement or reading direction):
- `chevron.left` / `chevron.right`
- `arrow.left` / `arrow.right`
- `play.fill` (becomes ▷ → ◁)
- `backward.fill` / `forward.fill`
- `text.alignleft` / `text.alignright`
- `speaker.wave.2` (sound waves face leading edge)

**Do NOT mirror in RTL** (universal — no directional meaning):
- `heart`, `star`, `house`, `gear`, `bell`, `magnifyingglass`
- `checkmark`, `xmark`, `plus`, `minus`
- Logos, faces, clocks, maps
- Symmetric symbols

```swift
// SF Symbols with explicit mirroring
Image(systemName: "chevron.right")
    .environment(\.layoutDirection, .rightToLeft)
    // SF Symbols handles mirroring automatically for directional symbols
```

### Android RTL Support
```xml
<!-- Use start/end instead of left/right -->
android:paddingStart="16dp"   <!-- not paddingLeft -->
android:paddingEnd="16dp"     <!-- not paddingRight -->
android:layout_marginStart="8dp"
android:textAlignment="viewStart"

<!-- Force RTL for testing -->
adb shell settings put global debug.force_rtl 1
```

```kotlin
// Jetpack Compose: uses LayoutDirection automatically
// Padding in Compose:
Modifier.padding(start = 16.dp, end = 16.dp)  // mirrors in RTL
```

### Testing RTL
- iOS: Settings → General → Language & Region → add Arabic or Hebrew
- Android: Developer Options → Force RTL layout
- Check every screen — pay special attention to:
  - Navigation direction (stack should build right-to-left)
  - Custom illustrations (figures should face the reading direction)
  - Form fields (text input direction)
  - Progress indicators (should fill right-to-left)
  - Sliders (min on right, max on left)

---

## LOCALIZATION BEST PRACTICES

### Date, Time, Number Formats
Always use system formatters — never hardcode format strings:

```swift
// iOS — uses device locale automatically
let formatter = DateFormatter()
formatter.dateStyle = .medium
formatter.timeStyle = .short
let display = formatter.string(from: date)
// US: "Jan 15, 2025 at 3:45 PM"
// DE: "15. Jan. 2025 um 15:45"
// JP: "2025/01/15 15:45"
```

| Region | Date Format | Time |
|---|---|---|
| US | MM/DD/YYYY | 12-hour (AM/PM) |
| EU (most) | DD/MM/YYYY | 24-hour |
| Japan/China | YYYY/MM/DD | 24-hour |
| ISO 8601 | YYYY-MM-DD | Universally understood in technical contexts |

### Currency
```swift
let formatter = NumberFormatter()
formatter.numberStyle = .currency
formatter.locale = Locale.current  // Handles symbol, placement, decimal separator
```

### String Length Expansion
Languages expand significantly from English:
| Language | Average Expansion |
|---|---|
| German | +30% |
| Finnish | +35% |
| Arabic | -20% (contractive) |
| Russian | +15% |
| Portuguese | +20% |

Design UI to handle ±35% string length. Test all labels in German as a stress test.

### Culturally Sensitive Icons
| Symbol | Issue |
|---|---|
| Thumbs up 👍 | Offensive in parts of Middle East |
| Checkmark ✓ | Means "wrong" in Japan/Sweden (circle ○ = correct) |
| Mailbox flag 🚩 | Culturally specific to US |
| Hand gestures | Vary widely in meaning across cultures |
| Owl 🦉 | Bad omen in some cultures |

Rule: when in doubt, use text labels rather than relying on icons alone for critical meaning.

---

## PRIVACY DESIGN

### Apple's Privacy Principles
Privacy is a core Apple value and a design requirement. From the HIG: "Be transparent about the data and resources you require. Request only what you need."

### Permission Design Rules

**1. Ask in context, not at launch**
Context-relevant permission requests see **28% higher grant rates** than at-launch requests. 72% of users will uninstall apps due to privacy concerns.

```
❌ App opens → [Allow Notifications?] → [Allow Location?] → App content
✅ App opens → User taps "Find Nearby" → [Allow Location to show people near you?]
```

**2. Explain the benefit, not the technical need**
82% of users want a clear reason before granting access. Compelling explanations increase grant rates by up to 81%.

```
❌ "Allow access to camera"
❌ "We need your location to enhance your experience"
✅ "Allow Camera to scan QR codes and take profile photos"
✅ "Allow Location to show Orbit members near you in real time"
```

**3. Request only what you need**
Apps requesting fewer than 5 permissions see 25% higher install rates. 87% of Android apps and 60% of iOS apps request permissions they don't need.

**4. Never use dark patterns**
Don't disguise permission requests as informational dialogs. Don't make "Decline" harder to find than "Allow". Respect the user's decision.

### Permission Timing Guide
| Permission | Best Moment |
|---|---|
| Location | First time user taps a map or proximity feature |
| Camera | First time user taps "Take Photo" |
| Contacts | First time user tries to invite or sync contacts |
| Notifications | After onboarding, when user has seen the app's value |
| Microphone | First time user initiates a voice feature |
| Photos | First time user tries to select or share a photo |

### iOS Permission Purpose Strings (NSUsageDescription)
Every permission requires a purpose string in `Info.plist`. These appear in the system dialog.

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Allow Location to show Orbit members near you in real time</string>

<key>NSCameraUsageDescription</key>
<string>Allow Camera to scan QR codes and take profile photos</string>

<key>NSContactsUsageDescription</key>
<string>Allow Contacts to find friends already on Orbit</string>

<key>NSPhotoLibraryUsageDescription</key>
<string>Allow Photos to set your profile photo or share images</string>
```

Format: short, specific, benefit-focused, no app name (iOS shows it automatically).

### Graceful Permission Denial
Always build a fallback path:
```swift
// Never crash or dead-end on denial
switch CLLocationManager.authorizationStatus() {
case .denied, .restricted:
    showLocationPermissionBanner() // Inline banner explaining what they're missing
    loadContentWithoutLocation()   // Core experience still works
case .authorizedWhenInUse, .authorizedAlways:
    loadNearbyContent()
default: break
}
```

### App Privacy Nutrition Labels
Every iOS app must accurately declare:
- Data collected (location, contacts, usage data, etc.)
- Whether data is linked to identity
- Whether data is used for tracking

Inaccurate labels = App Store rejection.

### Android Permission Best Practices
```kotlin
// Check before requesting
if (ContextCompat.checkSelfPermission(context, Manifest.permission.CAMERA)
    != PackageManager.PERMISSION_GRANTED) {
    
    // Show rationale if user previously denied
    if (shouldShowRequestPermissionRationale(Manifest.permission.CAMERA)) {
        showPermissionRationaleDialog() // Explain why before requesting again
    } else {
        requestPermissionLauncher.launch(Manifest.permission.CAMERA)
    }
}
```

### ATT (App Tracking Transparency) — iOS 14.5+
Required before any cross-app tracking:
```swift
ATTrackingManager.requestTrackingAuthorization { status in
    // status: .authorized, .denied, .restricted, .notDetermined
}
```
Ask after onboarding, when the user understands your app's value. Never ask on first launch.
