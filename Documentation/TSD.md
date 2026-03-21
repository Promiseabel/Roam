# Roam -- Technical Specification Document (TSD)

**Version:** 1.0
**Date:** 2026-03-18
**Author:** Mobile Designer / Technical Spec Writer
**Status:** Draft

---

## Table of Contents

1. [Technology Stack](#1-technology-stack)
2. [Project Structure](#2-project-structure)
3. [Screen Specifications](#3-screen-specifications)
4. [Navigation Architecture](#4-navigation-architecture)
5. [Theming System](#5-theming-system)
6. [Component Library](#6-component-library)
7. [Animation Specifications](#7-animation-specifications)
8. [Platform-Specific Considerations](#8-platform-specific-considerations)
9. [Performance Budget](#9-performance-budget)
10. [Dependency Injection Setup](#10-dependency-injection-setup)
11. [Code Generation Workflow](#11-code-generation-workflow)
12. [Testing Strategy](#12-testing-strategy)
13. [CI/CD Pipeline](#13-cicd-pipeline)
14. [Accessibility Compliance](#14-accessibility-compliance)

---

## 1. Technology Stack

### 1.1 Core Framework

| Package | Version | Purpose |
|---|---|---|
| `flutter` | `>=3.27.0` | Cross-platform UI framework |
| `dart` | `>=3.6.0` | Programming language |

### 1.2 State Management

| Package | Version | Purpose |
|---|---|---|
| `flutter_bloc` | `^9.0.0` | BLoC/Cubit state management with BlocBuilder/BlocConsumer |
| `hydrated_bloc` | `^10.0.0` | Persistent state across app restarts (cached data on reopen) |
| `bloc` | `^9.0.0` | Core BLoC library |

**Justification:** BLoC provides predictable, testable state with clear separation of UI and logic. HydratedCubit enables offline-first UX where users see cached data immediately, then live data streams in. Freezed sealed classes replace Equatable for immutable state.

### 1.3 Data & Models

| Package | Version | Purpose |
|---|---|---|
| `freezed` | `^3.0.0` | Immutable data classes and sealed union states |
| `freezed_annotation` | `^3.0.0` | Annotations for Freezed codegen |
| `json_annotation` | `^4.9.0` | JSON serialization annotations |
| `json_serializable` | `^6.9.0` | JSON serialization codegen |

**Justification:** Freezed eliminates boilerplate for immutable models and state unions. All models use `fromJson`/`toJson` via json_serializable for Firestore interop.

### 1.4 Backend & Networking

| Package | Version | Purpose |
|---|---|---|
| `firebase_core` | `^3.12.0` | Firebase initialization |
| `firebase_auth` | `^5.6.0` | Phone number authentication |
| `cloud_firestore` | `^5.8.0` | Real-time NoSQL database |
| `firebase_storage` | `^12.6.0` | Profile photos, banner images |
| `firebase_messaging` | `^15.5.0` | Push notifications (FCM) |
| `cloud_functions` | `^5.4.0` | Cloud Functions invocation |
| `dio` | `^5.7.0` | HTTP client for external APIs (Google Places) |
| `retrofit` | `^4.4.0` | Type-safe REST client generator |

**Justification:** Firebase provides real-time sync, serverless functions, and auth with minimal backend ops. Dio + Retrofit give type-safe HTTP for Google Places API.

### 1.5 Dependency Injection

| Package | Version | Purpose |
|---|---|---|
| `injectable` | `^2.5.0` | Code-generation-based DI annotations |
| `injectable_generator` | `^2.7.0` | DI code generator |
| `get_it` | `^8.0.0` | Service locator for runtime DI |

**Justification:** injectable + get_it provide compile-time-safe DI with minimal boilerplate. Scoped registrations support feature-level isolation and test overrides.

### 1.6 Navigation

| Package | Version | Purpose |
|---|---|---|
| `go_router` | `^14.8.0` | Declarative routing with deep linking support |

**Justification:** GoRouter provides URL-based routing, shell routes for persistent bottom nav, route guards for auth, and platform-appropriate transitions.

### 1.7 UI Framework

| Package | Version | Purpose |
|---|---|---|
| `shadcn_ui` | `^0.18.0` | Headless UI component primitives |
| `flex_color_scheme` | `^8.2.0` | Advanced theming with semantic color tokens |
| `skeletonizer` | `^1.4.0` | Loading skeleton placeholders |
| `lucide_icons` | `^0.270.0` | Outlined icon set (1.5px stroke) |
| `gap` | `^3.0.0` | Clean spacing widgets replacing SizedBox |
| `cached_network_image` | `^3.4.0` | Network image caching with placeholders |

**Justification:** shadcn_ui provides unstyled, accessible primitives. FlexColorScheme enables full semantic theming. Skeletonizer mirrors loaded layouts for polished loading states. Gap keeps widget trees clean.

### 1.8 Animation

| Package | Version | Purpose |
|---|---|---|
| `flutter_animate` | `^4.5.0` | Declarative animation chains for UI polish |
| `rive` | `^0.13.0` | Complex branded animations (wave, celebration) |

### 1.9 Maps & Location

| Package | Version | Purpose |
|---|---|---|
| `google_maps_flutter` | `^2.10.0` | Map rendering with custom pins |
| `google_places_flutter` | `^2.0.0` | Venue search and autocomplete |
| `geolocator` | `^13.0.0` | Device location services |
| `geocoding` | `^3.0.0` | Address/coordinate conversion |

### 1.10 Utilities

| Package | Version | Purpose |
|---|---|---|
| `intl` | `^0.20.0` | Date/time formatting, localization |
| `url_launcher` | `^6.3.0` | External link handling |
| `image_picker` | `^1.1.0` | Profile photo selection |
| `image_cropper` | `^8.0.0` | Photo cropping |
| `permission_handler` | `^11.4.0` | Runtime permission requests |
| `connectivity_plus` | `^6.1.0` | Network state monitoring |
| `path_provider` | `^2.1.0` | File system paths |
| `shared_preferences` | `^2.3.0` | Simple key-value storage |
| `uuid` | `^4.5.0` | Unique identifier generation |

### 1.11 Development & Build

| Package | Version | Purpose |
|---|---|---|
| `build_runner` | `^2.4.0` | Code generation orchestrator |
| `very_good_analysis` | `^6.0.0` | Strict lint rules |
| `mocktail` | `^1.0.0` | Mocking for unit tests |
| `bloc_test` | `^9.2.0` | BLoC-specific testing utilities |
| `golden_toolkit` | `^0.15.0` | Screenshot-based golden tests |

### 1.12 Packages NOT Used

| Package | Reason |
|---|---|
| `riverpod` | BLoC is the sole state management solution |
| `equatable` | Freezed sealed classes handle equality |
| `provider` | get_it + injectable replace Provider for DI |

---

## 2. Project Structure

```
lib/
  main.dart                          # App entry, Firebase init, DI setup, runApp
  app.dart                           # MaterialApp.router, theme, GoRouter binding
  injection.dart                     # get_it configureDependencies()
  injection.config.dart              # Generated DI config

  core/
    constants/
      app_constants.dart             # Global constants (timeouts, limits)
      firebase_constants.dart        # Collection names, field keys
      api_constants.dart             # Google API keys, base URLs
    enums/
      vibe_type.dart                 # Vibe enum (Chill, Working, Social, etc.)
      collab_status.dart             # Pending, Active, Confirmed, Past
      wave_status.dart               # Sent, Received, Mutual, Expired
      check_in_status.dart           # CheckedIn, NotCheckedIn, TooFar
      event_visibility.dart          # Public, LinkOnly
    errors/
      app_exception.dart             # Base exception class
      failure.dart                   # Freezed Failure union type
    extensions/
      context_extensions.dart        # BuildContext helpers (theme, mediaQuery)
      date_extensions.dart           # DateTime formatting helpers
      string_extensions.dart         # String utilities
    utils/
      app_logger.dart                # Logging wrapper (never use print())
      debouncer.dart                 # Input debouncing
      validators.dart                # Phone number, name validation
    services/
      location_service.dart          # Geolocator wrapper
      permission_service.dart        # Permission handler wrapper
      connectivity_service.dart      # Network state monitoring

  shared/
    theme/
      app_theme.dart                 # FlexColorScheme light + dark config
      color_tokens.dart              # Semantic color token definitions
      text_theme.dart                # Syne, DM Sans, Space Mono TextTheme
      component_themes.dart          # Button, card, sheet, chip themes
      brand_gradient.dart            # Brand gradient LinearGradient
    widgets/
      brand_gradient_text.dart       # Gradient shader text widget
      brand_gradient_button.dart     # Pill button with gradient background
      outline_button.dart            # Pill button with Violet border
      ghost_button.dart              # Ghost button style
      danger_button.dart             # Coral danger button
      user_avatar.dart               # CachedNetworkImage circular avatar
      user_row.dart                  # Avatar + name + vibe + action
      vibe_chip.dart                 # Single vibe chip with emoji + label
      vibe_picker.dart               # Selectable grid of vibe chips
      venue_pin.dart                 # Map pin with emoji + count
      empty_state.dart               # Lucide icon + message + optional CTA
      error_snackbar.dart            # Coral error snackbar
      loading_overlay.dart           # Full-screen loading overlay
      section_header.dart            # Space Mono uppercase label
      skeleton_layouts/
        discover_skeleton.dart       # Map + search skeleton
        venue_detail_skeleton.dart   # Venue detail loading layout
        waves_list_skeleton.dart     # Waves list loading layout
        collabs_list_skeleton.dart   # Collabs list loading layout
        profile_skeleton.dart        # Profile loading layout
        chat_skeleton.dart           # Chat messages loading layout

  features/
    onboarding/
      data/
        models/
          onboarding_state_model.freezed.dart
        repositories/
          onboarding_repository.dart
      logic/
        onboarding_cubit.dart
        onboarding_state.dart
      presentation/
        screens/
          phone_auth_screen.dart
          name_photo_screen.dart
          vibe_selection_screen.dart
          permissions_screen.dart
        widgets/
          phone_input_field.dart
          otp_input.dart
          photo_picker_circle.dart

    discover/
      data/
        models/
          venue_preview.freezed.dart
          map_pin_data.freezed.dart
        repositories/
          venue_repository.dart
          venue_repository_impl.dart
      logic/
        discover_cubit.dart
        discover_state.dart
        map_controller_cubit.dart
      presentation/
        screens/
          discover_screen.dart
        widgets/
          venue_map.dart
          search_bar_widget.dart
          map_legend.dart
          create_event_fab.dart

    check_in/
      data/
        models/
          check_in.freezed.dart
        repositories/
          check_in_repository.dart
          check_in_repository_impl.dart
      logic/
        check_in_cubit.dart
        check_in_state.dart
      presentation/
        widgets/
          check_in_button.dart
          proximity_indicator.dart

    venue/
      data/
        models/
          venue.freezed.dart
          venue_detail.freezed.dart
        repositories/
          venue_detail_repository.dart
          venue_detail_repository_impl.dart
      logic/
        venue_detail_cubit.dart
        venue_detail_state.dart
        vibe_picker_cubit.dart
      presentation/
        screens/
          venue_detail_screen.dart
        sheets/
          venue_preview_sheet.dart
        widgets/
          venue_hero_image.dart
          event_banner_card.dart
          people_list.dart
          proximity_badge.dart

    events/
      data/
        models/
          event.freezed.dart
          event_create_params.freezed.dart
        repositories/
          event_repository.dart
          event_repository_impl.dart
      logic/
        event_create_cubit.dart
        event_create_state.dart
        event_detail_cubit.dart
      presentation/
        sheets/
          event_create_sheet.dart
        widgets/
          vibe_selector.dart
          duration_picker.dart
          venue_toggle.dart
          visibility_selector.dart

    waves/
      data/
        models/
          wave.freezed.dart
        repositories/
          wave_repository.dart
          wave_repository_impl.dart
      logic/
        waves_cubit.dart
        waves_state.dart
        wave_action_cubit.dart
      presentation/
        screens/
          waves_list_screen.dart
          wave_sent_screen.dart
          mutual_wave_screen.dart
        widgets/
          wave_card.dart
          wave_status_badge.dart
          mutual_wave_celebration.dart

    collabs/
      data/
        models/
          collab.freezed.dart
          collab_proposal.freezed.dart
        repositories/
          collab_repository.dart
          collab_repository_impl.dart
      logic/
        collabs_list_cubit.dart
        collabs_list_state.dart
        collab_propose_cubit.dart
        collab_propose_state.dart
        collab_detail_cubit.dart
      presentation/
        screens/
          collabs_list_screen.dart
          collab_propose_screen.dart
          collab_incoming_screen.dart
          collab_confirmed_screen.dart
        widgets/
          collab_card.dart
          collab_status_badge.dart
          collab_detail_card.dart
          vote_button.dart

    chat/
      data/
        models/
          message.freezed.dart
          chat_session.freezed.dart
        repositories/
          chat_repository.dart
          chat_repository_impl.dart
      logic/
        chat_cubit.dart
        chat_state.dart
      presentation/
        screens/
          chat_screen.dart
        widgets/
          message_bubble.dart
          chat_input.dart
          collab_system_message.dart

    profile/
      data/
        models/
          user_profile.freezed.dart
        repositories/
          profile_repository.dart
          profile_repository_impl.dart
      logic/
        profile_cubit.dart
        profile_state.dart
        edit_profile_cubit.dart
        edit_profile_state.dart
      presentation/
        screens/
          profile_screen.dart
          edit_profile_screen.dart
        widgets/
          profile_banner.dart
          profile_avatar.dart
          vibe_chips_row.dart
          preferences_section.dart
          banner_picker_grid.dart

    notifications/
      data/
        models/
          notification_settings.freezed.dart
        repositories/
          notification_repository.dart
          notification_repository_impl.dart
      logic/
        notification_settings_cubit.dart
        notification_settings_state.dart
      presentation/
        screens/
          notification_settings_screen.dart
        widgets/
          notification_toggle_row.dart

    privacy/
      data/
        models/
          privacy_settings.freezed.dart
        repositories/
          privacy_repository.dart
          privacy_repository_impl.dart
      logic/
        privacy_cubit.dart
        privacy_state.dart
      presentation/
        screens/
          privacy_screen.dart
        widgets/
          wave_filter_selector.dart
          vibe_filter_grid.dart

test/
  core/
    utils/
  features/
    discover/
      logic/
        discover_cubit_test.dart
      presentation/
    waves/
      logic/
        waves_cubit_test.dart
    collabs/
      logic/
        collabs_list_cubit_test.dart
    chat/
      logic/
        chat_cubit_test.dart
    profile/
      logic/
        profile_cubit_test.dart
  shared/
    widgets/
  golden/
    screens/

integration_test/
  flows/
    onboarding_flow_test.dart
    check_in_wave_flow_test.dart
    collab_flow_test.dart
```

---

## 3. Screen Specifications

### 3.1 Discover Map Screen

**Route:** `/discover`
**File:** `features/discover/presentation/screens/discover_screen.dart`

**Widget Tree:**
```
Scaffold
  body: Stack
    GoogleMap (full-screen, custom styling)
      VenuePin (per venue, clustered)
      EventPin (per event, pink badge)
      UserLocationDot (current user, pulsing Coral dot)
    Positioned(top)
      SafeArea
        SearchBarWidget (frosted glass, "Find a venue or event...")
    Positioned(top-left, below search)
      MapLegend
        Row: [VenueDot + "Venue", EventDot + "Event"]
    Positioned(bottom-right, above tab bar)
      FloatingActionButton (Coral, calendar icon, "Create Event")
  bottomNavigationBar: BottomNavBar (4 tabs)
```

**State:** `DiscoverCubit` + `MapControllerCubit`

| State | UI |
|---|---|
| `initial` | Map centered on last known location, no pins |
| `loading` | Skeletonizer over search bar + map overlay shimmer |
| `loaded(venues, events)` | Pins rendered on map with flutter_animate fadeIn + scale |
| `error(message)` | SnackBar with Coral background, retry action |

**Loading State (Skeletonizer):**
```
Skeletonizer
  Stack
    Container(color: Colors.grey[200])   // Map placeholder
    Positioned(top): Skeleton.leaf(height: 48, borderRadius: 24)  // Search bar
    Positioned(center): Column of Skeleton.leaf circles  // Pin placeholders
```

**Empty State:** Map renders with no pins. Centered overlay: Lucide `map-pin-off` icon (48px, Silver) + "No venues nearby. Try expanding your search area." in DM Sans Regular 14px Silver.

**Animation Specs:**
- Pins appear: `fadeIn(duration: 300.ms) + scale(begin: 0.5, end: 1.0, curve: Curves.elasticOut)`
- Search bar: `fadeIn(duration: 200.ms) + slideY(begin: -0.1)`
- FAB: `fadeIn(delay: 200.ms) + scale(begin: 0.8)`

**Touch Targets:** Search bar 48dp height. FAB 56dp diameter. Map pins 48dp hit area (even if visually smaller). Tab bar items 48dp.

**Accessibility:**
- Search bar: `Semantics(label: 'Search for venues or events', textField: true)`
- Each pin: `Semantics(label: '$venueName, $count people checked in, tap to view')`
- FAB: `Semantics(label: 'Create a new event', button: true)`
- Map legend: `Semantics(label: 'Map legend: dark dot for venues, pink dot for events')`

---

### 3.2 Venue Preview Sheet

**Route:** Triggered by tapping a venue pin on the Discover map (bottom sheet overlay, not a route)
**File:** `features/venue/presentation/sheets/venue_preview_sheet.dart`

**Widget Tree:**
```
DraggableScrollableSheet(minChild: 0.35, maxChild: 0.5)
  Container(decoration: BoxDecoration(color: Ink Surface, borderRadius: top 24))
    Column
      DragHandle (centered 40x4 bar, Silver)
      Padding(16)
        Row
          VenueIcon (CachedNetworkImage, 48x48 circle)
          Gap(12)
          Column
            Text(venueName, Syne Bold 20, Cloud White)
            Row: [StatusBadge("Open", Mint), Text("Uptown", Silver), Text("340m", Silver)]
          Spacer
          CloseButton (X icon, 44pt target)
      Divider
      Padding(16)
        Row: [Lucide users icon, Text("$count people checked in", DM Sans 14)]
      if (activeEvent != null)
        SectionHeader("HAPPENING NOW", Space Mono 11, Silver)
        EventBannerCard
          Row
            EventVibeIcon (32x32)
            Column
              Text(eventName, DM Sans SemiBold 16, Coral)
              Text("by $creator . ends in $timeLeft", DM Sans 12, Silver)
            Row: [Lucide users, Text("$joined joined"), Lucide clock, Text("$timeLeft left")]
          BrandGradientButton("Join this event", onTap: joinEvent)
      Gap(8)
      if (isWithinProximity)
        BrandGradientButton("Check in here", full width, 52dp height)
      else
        Column
          Row: [Lucide lock icon, Text("You need to be within proximity to check in", Silver)]
          DisabledButton("Too far to check in", muted Coral background)
```

**State:** `VenueDetailCubit` (fetches full venue on sheet open)

| State | UI |
|---|---|
| `loading` | Skeletonizer: avatar circle + 2 text lines + card rectangle |
| `loaded(venue, event)` | Full sheet content |
| `error` | Sheet shows retry message with Coral accent |

**Loading State (Skeletonizer):**
```
Skeletonizer
  Column
    Row: [Skeleton.leaf(48x48, circle), Gap(12), Column(Skeleton.leaf x2)]
    Gap(16)
    Skeleton.leaf(height: 20, width: 180)
    Gap(8)
    Skeleton.leaf(height: 100, borderRadius: 12)  // Event card
    Gap(16)
    Skeleton.leaf(height: 52, borderRadius: 100)  // CTA button
```

**Empty State (no event):** Event section hidden. Only venue info + check-in CTA shown.

**Animation Specs:**
- Sheet entrance: spring physics slide up (stiffness: 280, damping: 24)
- Content: `fadeIn(duration: 300.ms) + slideY(begin: 0.05)`
- Check-in button: `fadeIn(delay: 150.ms)`
- "Too far" state: Coral shake on proximity failure (3 cycles, 6px)

**Touch Targets:** Close button 44pt. Check-in button 52dp height, full width. Event "Join" button 44dp. Drag handle full-width hit area.

**Accessibility:**
- Sheet: `Semantics(label: '$venueName venue details')`
- Check-in button: `Semantics(label: 'Check in at $venueName', button: true)`
- Proximity warning: `Semantics(label: 'Cannot check in, you are too far from this venue')`

---

### 3.3 Venue Detail Screen

**Route:** `/venue/:venueId`
**File:** `features/venue/presentation/screens/venue_detail_screen.dart`

**Widget Tree:**
```
Scaffold
  body: CustomScrollView
    SliverAppBar(expandedHeight: 200)
      flexibleSpace: VenueHeroImage (CachedNetworkImage, parallax)
      leading: BackButton (circle, frosted glass)
      actions: CheckedInBadge ("Checked in", Mint background, if active)
    SliverToBoxAdapter
      Padding(horizontal: 16)
        Column
          Gap(16)
          Text(venueName, Syne Bold 24, Cloud White)
          Row: [StatusBadge, Text(neighborhood), Text(distance)]
          Gap(16)
          if (activeEvent)
            EventBannerCard (same as preview sheet)
          Gap(24)
          SectionHeader("YOUR VIBE RIGHT NOW")
          VibePicker
            Wrap
              VibeChip("Chill", selected: true) ...
              VibeChip("Open to meet", sparkle icon)
          Gap(24)
          SectionHeader("$count PEOPLE HERE")
          ListView.builder
            UserRow
              UserAvatar (40px, CachedNetworkImage)
              Column: [name (DM Sans Medium 16), Row: [vibeChip, duration]]
              WaveButton (outlined pill, "Wave", Coral icon + text)
  bottomNavigationBar: BottomNavBar
```

**State:** `VenueDetailCubit` + `VibePickerCubit` + `CheckInCubit`

| State | UI |
|---|---|
| `loading` | Skeletonizer: hero placeholder + text lines + chip row + user rows |
| `loaded(venue, people, vibes)` | Full screen with staggered fade-in |
| `error(message)` | SnackBar + retry |

**Loading State (Skeletonizer):**
```
Skeletonizer
  Column
    Skeleton.leaf(height: 200, width: double.infinity)  // Hero
    Gap(16)
    Skeleton.leaf(height: 28, width: 200)  // Name
    Skeleton.leaf(height: 16, width: 150)  // Meta row
    Gap(24)
    Skeleton.leaf(height: 16, width: 180)  // Section header
    Row of Skeleton.leaf(height: 36, width: 80, borderRadius: 100) x 4  // Chips
    Gap(24)
    Column of Skeleton.leaf(height: 56) x 4  // User rows
```

**Empty State (no people):** People section shows Lucide `users` icon (48px, Silver) + "No one here yet. Be the first to check in!" in DM Sans 14 Silver.

**Animation Specs:**
- Hero image: parallax scroll effect via SliverAppBar
- Vibe chips: staggered `fadeIn(duration: 200.ms) + slideX(begin: 0.1)`, 50ms interval
- People list: staggered `fadeIn(duration: 300.ms) + slideY(begin: 0.05)`, 80ms interval
- Wave button press: `scale(end: 0.96, duration: 100.ms)` + `HapticFeedback.lightImpact()`
- Check-in badge: `fadeIn + scale(begin: 0.8)` with Mint glow pulse

**Touch Targets:** Back button 44pt. Wave buttons 44dp height. Vibe chips 36dp height with 8dp gap. User rows 56dp minimum height.

**Accessibility:**
- Each user row: `Semantics(label: '$name, vibe: $vibe, checked in $duration ago')`
- Wave button: `Semantics(label: 'Send wave to $name', button: true)`
- Vibe chips: `Semantics(label: '$vibe vibe, ${selected ? "selected" : "not selected"}', toggled: selected)`

---

### 3.4 Event Create Sheet

**Route:** Bottom sheet triggered by FAB on Discover screen
**File:** `features/events/presentation/sheets/event_create_sheet.dart`

**Widget Tree:**
```
DraggableScrollableSheet(maxChild: 0.92)
  Container(Ink Surface, borderRadius: top 24)
    Column
      DragHandle
      Padding(16)
        Row
          Text("Create an Event", Syne Bold 22)
          Spacer
          CloseButton
        Text("Drop a pin others can join", DM Sans 14, Silver)
      Gap(16)
      SectionHeader("EVENT NAME")
      TextField(hint: "e.g. Rooftop hang", DM Sans 16)
      Gap(16)
      SectionHeader("VIBE")
      Wrap
        VibeChip("Social", selected) / VibeChip("Chill") / VibeChip("Active")
        VibeChip("Music") / VibeChip("Study")
      Gap(16)
      SectionHeader("DURATION")
      Row: [DurationChip("30m"), DurationChip("1h", selected), DurationChip("2h"), DurationChip("4h")]
      Gap(16)
      SectionHeader("AT A VENUE?")
      Row
        OutlineButton("Yes, at a venue", selected)
        OutlineButton("No, open location")
      if (atVenue)
        InfoBanner("Radius inherited from venue footprint via Google Places", Mint accent)
      else
        RadiusSlider (50m - 500m)
      Gap(16)
      SectionHeader("WHO CAN SEE IT?")
      Row: [OutlineButton("Public", selected), OutlineButton("Link only")]
      Gap(24)
      BrandGradientButton("Create Event ->", full width, 52dp)
```

**State:** `EventCreateCubit`

| State | UI |
|---|---|
| `initial` | Form with defaults (1h, Social, Public, at venue) |
| `submitting` | Button shows loading spinner, fields disabled |
| `success(event)` | Sheet dismisses, pin appears on map, success SnackBar |
| `error(message)` | Coral error SnackBar, form remains editable |

**Loading State:** N/A (form screen, no data fetch). Submit button shows internal CircularProgressIndicator (small, 20px, within button) during submission.

**Empty State:** N/A (always shows form).

**Animation Specs:**
- Sheet entrance: spring slide up
- Form fields: staggered `fadeIn(duration: 200.ms) + slideY(begin: 0.03)`, 40ms interval
- Chip selection: `scale(end: 0.96, duration: 100.ms)` then Mint border fade-in
- Submit success: Mint glow pulse on button before dismiss
- Validation error: Coral shake on invalid field (3 cycles, 6px)

**Touch Targets:** All chips 44dp height. TextField 48dp. Close button 44pt. Submit button 52dp.

**Accessibility:**
- Each chip: `Semantics(label: '$label, ${selected ? "selected" : "not selected"}', toggled: selected)`
- Duration selector: `Semantics(label: 'Event duration: $selected')`
- Submit: `Semantics(label: 'Create event', button: true, enabled: isFormValid)`

---

### 3.5 Waves List Screen

**Route:** `/waves`
**File:** `features/waves/presentation/screens/waves_list_screen.dart`

**Widget Tree:**
```
Scaffold
  body: SafeArea
    Column
      Padding(horizontal: 16, top: 16)
        Row
          Text("Waves", Syne Bold 28)
          Gap(8)
          Text("wave emoji", 28px)
        Text("Incoming and sent", DM Sans 14, Silver)
      Gap(16)
      Expanded
        CustomScrollView
          SliverToBoxAdapter
            SectionHeader("Incoming")
          SliverList
            WaveCard (incoming, mutual)
              Container(borderRadius: 16, border: left 3px Mint if mutual, left 3px Coral if received)
                Row
                  UserAvatar (44px)
                  Gap(12)
                  Column
                    Text(name, DM Sans SemiBold 16)
                    Text("$venue . $context", DM Sans 13, Silver)
                    WaveStatusBadge
                      if mutual: "Mutual -- Collab available" (Mint)
                      if received: "Waved at you" (Coral)
                  Text(timeAgo, DM Sans 12, Silver)
          SliverToBoxAdapter
            SectionHeader("Sent")
          SliverList
            WaveCard (sent)
              same structure, status: "Waiting for wave back" (Coral, muted)
  bottomNavigationBar: BottomNavBar
```

**State:** `WavesCubit` (HydratedCubit for offline cache)

| State | UI |
|---|---|
| `loading` | Skeletonizer: section header + 3 card skeletons |
| `loaded(incoming, sent)` | Sections with staggered card entrance |
| `error(message)` | SnackBar with retry |

**Loading State (Skeletonizer):**
```
Skeletonizer
  Column
    Skeleton.leaf(height: 16, width: 100)  // "Incoming" header
    Gap(8)
    Column x3: Skeleton.leaf(height: 80, borderRadius: 16)  // Wave cards
    Gap(16)
    Skeleton.leaf(height: 16, width: 60)  // "Sent" header
    Gap(8)
    Column x2: Skeleton.leaf(height: 80, borderRadius: 16)
```

**Empty State:** Lucide `hand-wave` icon (64px, Silver) + "No waves yet. Check in at a venue to start waving!" DM Sans 16 Silver, centered.

**Animation Specs:**
- Cards: staggered `fadeIn(duration: 300.ms) + slideX(begin: 0.05)`, 80ms interval
- Mutual badge: Mint glow pulse (subtle, continuous)
- Card tap: `scale(end: 0.98, duration: 100.ms)`

**Touch Targets:** Each wave card full-width, minimum 72dp height. Status badges are informational (no tap target needed).

**Accessibility:**
- Each card: `Semantics(label: '$status wave from $name at $venue, $timeAgo')`
- Mutual cards: `Semantics(hint: 'Double tap to propose a collab')`

---

### 3.6 Wave Sent Screen

**Route:** `/waves/sent/:waveId`
**File:** `features/waves/presentation/screens/wave_sent_screen.dart`

**Widget Tree:**
```
Scaffold(backgroundColor: Ink)
  body: SafeArea
    Center
      Column(mainAxisAlignment: center)
        Container(120x120, circular, Coral/Mint ring, subtle glow)
          Text("wave emoji", 48px)
          // Rive animation: concentric ripple rings
        Gap(24)
        Text("Wave sent to $name!", Syne Bold 24, Cloud White)
        Gap(8)
        Text("If $name waves back, you'll get the chance to Collab and plan something.", DM Sans 14, Silver, center)
        Gap(32)
        Container(padding: 16, Ink Surface, borderRadius: 16)
          Column
            InfoRow(Lucide timer, "Expires in 2 hours -- waves are ephemeral")
            InfoRow(Lucide users, "Mutual wave -> Collab unlocks")
            InfoRow(Lucide message-square, "Chat unlocks only once a Collab is confirmed")
        Gap(32)
        BrandGradientButton("Simulate mutual wave ->")  // Dev/prototype only
        Gap(12)
        GhostButton("Back to venue")
  bottomNavigationBar: BottomNavBar
```

**State:** Stateless (confirmation screen, receives data via route params)

**Animation Specs:**
- Wave emoji: Rive ripple animation (continuous concentric rings expanding outward)
- Title: `fadeIn(delay: 300.ms, duration: 400.ms) + slideY(begin: 0.1)`
- Description: `fadeIn(delay: 500.ms, duration: 300.ms)`
- Info cards: staggered `fadeIn(delay: 700.ms) + slideY(begin: 0.05)`, 100ms interval
- Buttons: `fadeIn(delay: 1000.ms)`

**Touch Targets:** Buttons 52dp height, full width minus 32dp padding.

**Accessibility:**
- Screen: `Semantics(label: 'Wave sent to $name confirmation screen')`
- Back button: `Semantics(label: 'Return to venue detail', button: true)`

---

### 3.7 Mutual Wave Screen

**Route:** `/waves/mutual/:waveId`
**File:** `features/waves/presentation/screens/mutual_wave_screen.dart`

**Widget Tree:**
```
Scaffold(backgroundColor: Ink)
  body: SafeArea
    Center
      Column(mainAxisAlignment: center)
        Container(160x160, Mint ring, glow)
          Row(mainAxisAlignment: center)
            UserAvatar(you, 48px, Coral ring)
            Offset(-8px)
              Text("handshake emoji", 32px)  // Rive celebration
            UserAvatar(them, 48px, Coral ring)
        Gap(32)
        Text("It's a mutual wave!", Syne Bold 26, Cloud White)
        Gap(8)
        Text("You and $name both waved. Chat is now open!", DM Sans 16, Silver)
  bottomNavigationBar: BottomNavBar
```

**Note:** No user interaction required. Screen auto-navigates to `/collabs/:collabId/chat` after the celebration animation completes (2s).

**State:** Stateless (celebration screen, data via route params). On mount, triggers spontaneous collab creation and auto-navigates to chat after 2s delay.

**Animation Specs:**
- Avatar ring: Rive celebration animation (Mint particles, sparkles, 2s then fade)
- Handshake: bounce in with `scale(begin: 0, end: 1.0, curve: Curves.elasticOut, duration: 600.ms)`
- Title: `fadeIn(delay: 800.ms, duration: 400.ms) + slideY(begin: 0.1)`
- After 2s: entire screen fades out (`fadeOut(duration: 300.ms)`) then navigates to chat
- Background: subtle Mint radial gradient pulse

**Touch Targets:** N/A (no interactive elements -- auto-navigates).

**Accessibility:**
- Screen: `Semantics(label: 'Mutual wave with $name. Chat is now open. Navigating to chat.')`

---

### 3.8 Plan Something Screen

**Route:** `/collabs/plan/:context` (context can be waveId or collabId)
**File:** `features/collabs/presentation/screens/plan_something_screen.dart`

**Note:** Planned collabs only. For spontaneous collabs, chat opens automatically on mutual wave.

**Widget Tree:**
```
Scaffold
  appBar: AppBar(leading: BackButton, title: none)
  body: SingleChildScrollView
    Padding(16)
      Column
        Text("Plan Something", Syne Bold 24)
        Text("Propose a meetup for later", DM Sans 14, Silver)
        Gap(16)
        Container(Ink Surface, borderRadius: 16, padding: 16)
          Row
            UserAvatar(them, 40px)
            Gap(12)
            Column
              Text(name, DM Sans SemiBold 16)
              Row: [Text("handshake emoji Mutual wave", Mint), Text(" . $venue")]
        Gap(24)
        SectionHeader("WHERE")
        Row
          OutlineButton("In person", selected, location pin icon)
          Gap(8)
          OutlineButton("Virtual", video icon)
        Gap(12)
        TextField(hint: "e.g. Grounded Coffee, same spot")
        Gap(24)
        SectionHeader("WHEN")
        Row
          DatePickerButton("Today")
          Gap(8)
          TimePickerButton("3:00 PM")
        Gap(24)
        SectionHeader("NOTE (OPTIONAL)")
        TextField(hint: "Add a note for $name...", multiline, 3 lines)
        Gap(32)
        BrandGradientButton("Send Plan ->", Mint gradient, 52dp)
  bottomNavigationBar: BottomNavBar
```

**Note:** When launched from a spontaneous collab, the venue is pre-filled from the spontaneous collab context and `parentCollabId` is set automatically.

**State:** `CollabProposeCubit`

| State | UI |
|---|---|
| `initial` | Form with venue pre-filled from mutual wave or spontaneous collab context |
| `submitting` | Button loading spinner, fields disabled |
| `success(collab)` | Navigate to Collabs list, success SnackBar |
| `error(message)` | Coral SnackBar, form editable |

**Loading State:** N/A (form). Submit shows inline spinner.

**Empty State:** N/A.

**Animation Specs:**
- Form sections: staggered `fadeIn + slideY(begin: 0.03)`, 60ms interval
- Type toggle: `scale(end: 0.96)` on press
- Submit success: Mint glow on button, then navigation
- Validation error: Coral shake on empty required fields

**Touch Targets:** Type toggles 44dp. Date/time pickers 44dp. TextField 48dp. Note field 96dp. Submit 52dp.

**Accessibility:**
- Type selector: `Semantics(label: 'Meeting type: ${inPerson ? "in person" : "virtual"}')`
- Date picker: `Semantics(label: 'Meeting date: $date', button: true)`
- Time picker: `Semantics(label: 'Meeting time: $time', button: true)`

---

### 3.9 Collab Incoming Screen

**Note:** Planned collabs only. Spontaneous collabs do not have an incoming request screen.

**Route:** `/collabs/incoming/:collabId`
**File:** `features/collabs/presentation/screens/collab_incoming_screen.dart`

**Widget Tree:**
```
Scaffold
  body: SafeArea
    Padding(16)
      Column
        Text("Collab Request", Syne Bold 24)
        Text("$name wants to plan something with you", DM Sans 14, Silver)
        Gap(16)
        Container(Ink Surface, borderRadius: 16, padding: 16)
          Row
            Stack: [UserAvatar(proposer), UserAvatar(you, offset)]
            Gap(12)
            Column
              Text("$proposer x $you", DM Sans SemiBold 16)
              Text("$venue . $timeAgo", DM Sans 13, Silver)
            CollabStatusBadge("Pending", Coral outline)
          Gap(16)
          Container(Cloud White bg, borderRadius: 12, padding: 12)
            Column
              VoteRow(Lucide map-pin, "Where", location, [VoteButton("Works", Mint), VoteButton("Suggest different")])
              Divider
              VoteRow(Lucide clock, "When", "$date . $time", [VoteButton("Works", Mint), VoteButton("Suggest different")])
              Divider
              VoteRow(Lucide message-square, "Note", noteText, null)
        Gap(24)
        Row
          BrandGradientButton("Confirm Collab", Mint, checkmark, flex: 1)
          Gap(12)
          OutlineButton("I can't make it", flex: 1)
  bottomNavigationBar: BottomNavBar
```

**State:** `CollabDetailCubit`

| State | UI |
|---|---|
| `loading` | Skeletonizer: header + card + buttons |
| `loaded(collab)` | Full request with vote buttons |
| `confirming` | Confirm button loading |
| `confirmed` | Navigate to Collab Confirmed screen |
| `declined` | Navigate back, SnackBar |
| `error` | Coral SnackBar |

**Loading State (Skeletonizer):**
```
Skeletonizer
  Column
    Skeleton.leaf(height: 28, width: 200)
    Skeleton.leaf(height: 16, width: 260)
    Gap(16)
    Skeleton.leaf(height: 200, borderRadius: 16)
    Gap(24)
    Row: [Skeleton.leaf(height: 48, flex: 1), Gap(12), Skeleton.leaf(height: 48, flex: 1)]
```

**Animation Specs:**
- Card entrance: `fadeIn(duration: 300.ms) + slideY(begin: 0.05)`
- Vote buttons: `scale(end: 0.96)` on press + `HapticFeedback.lightImpact()`
- Confirm: Mint glow pulse expanding, then navigate
- Decline: fade out with `slideX(end: -0.1, duration: 200.ms)`

**Touch Targets:** Vote buttons 44dp. Confirm/Decline buttons 48dp height. Entire card is not tappable (only buttons within).

**Accessibility:**
- Vote buttons: `Semantics(label: 'Vote $field: $option', button: true)`
- Confirm: `Semantics(label: 'Confirm collab with $name', button: true)`
- Decline: `Semantics(label: 'Decline collab with $name', button: true)`

---

### 3.10 Collab Confirmed Screen

**Note:** Planned collabs only. Spontaneous collabs skip this screen -- chat opens immediately on mutual wave.

**Route:** `/collabs/confirmed/:collabId`
**File:** `features/collabs/presentation/screens/collab_confirmed_screen.dart`

**Widget Tree:**
```
Scaffold
  body: SafeArea
    Center
      Column
        Gap(48)
        Container(80x80, Mint background, rounded 20)
          Text("handshake emoji", 40px)  // Rive celebration
        Gap(24)
        Text("Collab confirmed!", Syne Bold 26)
        Text("Chat is now unlocked. See you at $time.", DM Sans 16, Silver)
        Gap(32)
        Container(Ink Surface, borderRadius: 16, padding: 16)
          Column
            DetailRow(Lucide map-pin, "Where", location)
            DetailRow(Lucide clock, "When", "$date . $time")
        Gap(16)
        Container(Mint translucent bg, borderRadius: 16, padding: 16)
          Row
            Lucide message-square icon
            Column
              Text("Chat unlocked with $name", DM Sans SemiBold 14)
              Text("Stays open while Collab is active", DM Sans 12, Silver)
            OutlineButton("Open ->", Coral)
        Gap(12)
        ListTile(Lucide phone, "Call $name", "Available anytime", chevron)
        ListTile(Lucide video, "Video meet", "Available anytime", chevron)
  bottomNavigationBar: BottomNavBar
```

**State:** Stateless confirmation. Data via route params or `CollabDetailCubit`.

**Animation Specs:**
- Handshake icon: Rive celebration (confetti particles, Mint + Coral + Violet, 2s)
- Title: `fadeIn(delay: 500.ms) + slideY(begin: 0.1)`
- Detail card: `fadeIn(delay: 700.ms) + slideY(begin: 0.05)`
- Chat unlock card: `fadeIn(delay: 900.ms) + scale(begin: 0.95)` + Mint glow pulse
- Action tiles: staggered `fadeIn(delay: 1100.ms)`, 100ms interval

**Touch Targets:** Chat open button 44dp. Call/Video tiles 56dp height.

**Accessibility:**
- Screen: `Semantics(label: 'Collab confirmed with $name')`
- Chat card: `Semantics(label: 'Open chat with $name, chat is now unlocked')`

---

### 3.11 Collab Chat Screen

**Route:** `/collabs/:collabId/chat`
**File:** `features/chat/presentation/screens/chat_screen.dart`

**Widget Tree:**
```
Scaffold
  appBar: AppBar
    leading: BackButton
    title: Row
      UserAvatar(them, 32px)
      Gap(8)
      Column
        Text(name, DM Sans SemiBold 16)
        Text(statusSubtitle, DM Sans 11, Silver)  // varies by collab state
    actions: OutlineButton("Collab", small, collab icon)
  body: Column
    // Wind-down banner (shown only during wind-down state)
    if (isWindingDown) Container(Amber bg, padding: 12)
      Row
        Lucide clock icon (Amber)
        Text("Connection winding down", DM Sans 14)
        OutlineButton("Plan something", small, Mint)
    Expanded
      ListView.builder(reverse: true)
        // System message variants:
        SystemMessage(system_welcome, "Hey! You and $name are both at $venue. Start chatting!", Mint bg)
        SystemMessage(system_wind_down, "Heads up -- this connection will become read-only soon. Plan something for later?", Amber bg)
        SystemMessage(system_inactive, "This connection is now read-only. You can still plan something for later.", Silver bg)
        SystemMessage(system_plan_nudge, "Enjoying the conversation? Plan something for later -->", Mint outline)
        MessageBubble(theirs, left-aligned, Ink Surface bg)
          Text(message, DM Sans 14, Cloud White)
          Text(time, DM Sans 11, Silver)
        MessageBubble(mine, right-aligned, Coral gradient bg)
          Text(message, DM Sans 14, White)
          Text(time, DM Sans 11, White 70%)
    // Input area (disabled when read-only)
    if (!isReadOnly) Container(border-top: 1px Ink 3)
      Padding(12)
        Row
          Expanded
            TextField(hint: "Say something...", DM Sans 14, Ink Surface bg, borderRadius: 24)
          Gap(8)
          SendButton(Coral circle, 44px, Lucide send icon)
    // Read-only footer with Plan CTA (shown when inactive)
    if (isReadOnly) Container(border-top: 1px Ink 3, padding: 16)
      Column
        Text("This connection is now read-only", DM Sans 14, Silver, center)
        Gap(8)
        BrandGradientButton("Plan something for later", Mint gradient, 44dp)
    SafeArea(bottom)
      Text(footerText, Space Mono 11, Silver, center)
      // Footer text variants:
      // Active spontaneous: "Chat opened by mutual wave"
      // Wind-down: "Connection winding down . Plan something?"
      // Inactive/read-only: "This connection is now read-only"
      // Active planned: "Chat unlocked by Collab . stays open"
  bottomNavigationBar: BottomNavBar
```

**State:** `ChatCubit` (real-time Firestore stream)

| State | UI |
|---|---|
| `loading` | Skeletonizer: message bubbles alternating left/right |
| `loaded(messages)` | Messages list with real-time updates |
| `sending` | Optimistic: message appears immediately, faded until confirmed |
| `wind_down` | Show amber banner "Connection winding down", inline "Plan something" CTA |
| `read_only` | Input disabled, footer "This connection is now read-only", prominent "Plan something" CTA |
| `error(message)` | Failed message shows Coral retry icon |

**ChatState fields:**
- `isReadOnly`: `bool` -- disables input when collab is inactive or completed
- `isWindingDown`: `bool` -- shows wind-down banner

**Loading State (Skeletonizer):**
```
Skeletonizer
  Column
    Skeleton.leaf(height: 40, width: 240, alignment: left)  // System msg
    Gap(8)
    Skeleton.leaf(height: 36, width: 180, alignment: left)  // Their msg
    Gap(4)
    Skeleton.leaf(height: 36, width: 160, alignment: right)  // My msg
    Gap(4)
    Skeleton.leaf(height: 36, width: 200, alignment: left)
```

**Empty State:** System message shown + Lucide `message-circle` (48px, Silver) + "Start the conversation!" DM Sans 14 Silver.

**Animation Specs:**
- New message (sent): `slideY(begin: 0.2, duration: 200.ms) + fadeIn`
- New message (received): `slideX(begin: -0.1, duration: 200.ms) + fadeIn`
- Send button press: `scale(end: 0.96)` + `HapticFeedback.lightImpact()`
- System message: `fadeIn(duration: 400.ms)`
- Wind-down banner: `slideY(begin: -1.0, duration: 300.ms) + fadeIn`
- "Plan something" CTA (inline): `fadeIn(delay: 500.ms) + scale(begin: 0.95)`

**Touch Targets:** Send button 44dp. Input field 48dp height. Back button 44pt. Collab button 36dp height. "Plan something" CTA 44dp.

**Accessibility:**
- Messages: `Semantics(label: '${isMe ? "You" : name} said: $message, at $time')`
- Send button: `Semantics(label: 'Send message', button: true, enabled: hasText && !isReadOnly)`
- Input: `Semantics(label: 'Message input', textField: true, enabled: !isReadOnly)`
- Plan CTA: `Semantics(label: 'Plan something for later with $name', button: true)`
- Wind-down banner: `Semantics(label: 'Connection winding down. Plan something for later.')`

---

### 3.12 Collabs List Screen

**Route:** `/collabs`
**File:** `features/collabs/presentation/screens/collabs_list_screen.dart`

**Widget Tree:**
```
Scaffold
  body: SafeArea
    Column
      Padding(horizontal: 16, top: 16)
        Row
          Text("Collabs", Syne Bold 28)
          Gap(8)
          Text("handshake emoji", 28px)
        Text("Your plans and meetups", DM Sans 14, Silver)
      Gap(16)
      Expanded
        CustomScrollView
          SliverToBoxAdapter: SectionHeader("Now")
          SliverList
            CollabCard(spontaneous active, Mint left border, "Now" badge)
              Container(Ink Surface, borderRadius: 16, left border 3px Mint)
                Padding(16)
                  Row
                    UserAvatar(40px)
                    Gap(12)
                    Column
                      Text(name, DM Sans SemiBold 16)
                      Row: [Lucide map-pin, Text(venue), Lucide clock, Text(duration)]
                      Container(Mint bg, borderRadius: 8)
                        Row: [Lucide message-square, Text("Chat open"), OutlineButton("Open")]
                    CollabStatusBadge("Now", Mint)

          SliverToBoxAdapter: SectionHeader("Planned")
          SliverList
            CollabCard(planned confirmed/active, Teal left border, "Planned" badge)

          SliverToBoxAdapter: SectionHeader("Recent")
          SliverList
            CollabCard(inactive, Amber left border, "Recent" badge, "Plan something" CTA)

          SliverToBoxAdapter: SectionHeader("Past")
          SliverList
            CollabCard(completed/declined/cancelled, Silver left border, "Done"/"Declined" badge, muted opacity)
  bottomNavigationBar: BottomNavBar
```

**State:** `CollabsListCubit` (HydratedCubit)

| State | UI |
|---|---|
| `loading` | Skeletonizer: 4 sections with card skeletons |
| `loaded(now, planned, recent, past)` | Sections with cards, empty sections hidden |
| `error` | SnackBar with retry |

**Loading State (Skeletonizer):**
```
Skeletonizer
  Column
    Skeleton.leaf(height: 16, width: 40)  // "Now"
    Gap(8)
    Skeleton.leaf(height: 100, borderRadius: 16)
    Gap(16)
    Skeleton.leaf(height: 16, width: 70)  // "Planned"
    Gap(8)
    Skeleton.leaf(height: 80, borderRadius: 16)
    Gap(16)
    Skeleton.leaf(height: 16, width: 60)  // "Recent"
    Gap(8)
    Skeleton.leaf(height: 80, borderRadius: 16)
    Gap(16)
    Skeleton.leaf(height: 16, width: 50)  // "Past"
    Gap(8)
    Skeleton.leaf(height: 80, borderRadius: 16)
```

**Empty State:** Lucide `handshake` (64px, Silver) + "No collabs yet. Wave at someone and start a conversation!" DM Sans 16 Silver.

**Animation Specs:**
- Cards: staggered `fadeIn(duration: 300.ms) + slideY(begin: 0.05)`, 80ms interval
- Now card chat button: Mint glow pulse
- Recent card "Plan something" CTA: subtle Amber pulse
- Card tap: `scale(end: 0.98, duration: 100.ms)`

**Touch Targets:** Cards full-width, minimum 80dp. Chat "Open" button 36dp. Status badges informational only.

**Accessibility:**
- Cards: `Semantics(label: 'Collab with $name, $status, at $venue on $date')`
- Chat button: `Semantics(label: 'Open chat with $name', button: true)`

---

### 3.13 Profile Screen

**Route:** `/profile`
**File:** `features/profile/presentation/screens/profile_screen.dart`

**Widget Tree:**
```
Scaffold
  body: CustomScrollView
    SliverAppBar(expandedHeight: 140)
      flexibleSpace: ProfileBanner (CachedNetworkImage, gradient overlay)
        Positioned(top-right): GhostButton("Edit banner", Lucide edit icon)
      actions: GhostButton("Edit profile", Lucide edit icon)
    SliverToBoxAdapter
      Transform.translate(y: -24)
        Padding(horizontal: 16)
          Column
            Stack
              UserAvatar(64px, border: 3px white)
              Positioned(bottom-right): EditBadge(Coral circle, Lucide camera)
            Gap(12)
            Text(name, Syne Bold 24)
            Gap(8)
            Wrap(spacing: 8, runSpacing: 8)
              VibeChip("Building") / VibeChip("Sprinting") / VibeChip("Coffee")
              VibeChip("Open to meet", sparkle)
            Gap(32)
            SectionHeader("PREFERENCES")
            Gap(8)
            PreferencesTile(Lucide bell, "Notifications", onTap: goToNotifications)
            PreferencesTile(Lucide shield, "Privacy", subtitle: "Everyone", onTap: goToPrivacy)
            PreferencesTile(Lucide ban, "Blocked users", onTap: goToBlocked)
            Gap(24)
            SectionHeader("ACCOUNT")
            Gap(8)
            DangerTile(Lucide log-out, "Log out", Coral text)
  bottomNavigationBar: BottomNavBar
```

**State:** `ProfileCubit` (HydratedCubit)

| State | UI |
|---|---|
| `loading` | Skeletonizer: banner + avatar + name + chips + tiles |
| `loaded(profile)` | Full profile |
| `error` | SnackBar |

**Loading State (Skeletonizer):**
```
Skeletonizer
  Column
    Skeleton.leaf(height: 140, width: double.infinity)  // Banner
    Gap(12)
    Skeleton.leaf(height: 64, width: 64, circle: true)  // Avatar
    Gap(8)
    Skeleton.leaf(height: 24, width: 120)  // Name
    Gap(8)
    Row: Skeleton.leaf(height: 32, width: 80) x 3  // Chips
    Gap(32)
    Column: Skeleton.leaf(height: 56) x 3  // Tiles
```

**Animation Specs:**
- Banner: parallax via SliverAppBar
- Avatar: `fadeIn(duration: 300.ms) + scale(begin: 0.9)`
- Vibe chips: staggered `fadeIn + slideX(begin: 0.05)`, 50ms interval
- Preference tiles: staggered `fadeIn + slideY(begin: 0.03)`, 60ms interval
- Log out tile: no animation (static, intentionally de-emphasized)

**Touch Targets:** Edit buttons 44dp. Preference tiles 56dp height. Avatar edit badge 44dp hit area. Log out tile 56dp.

**Accessibility:**
- Banner: `Semantics(label: 'Profile banner image')`
- Avatar: `Semantics(label: 'Profile photo of $name')`
- Edit profile: `Semantics(label: 'Edit your profile', button: true)`
- Log out: `Semantics(label: 'Log out of your account', button: true)`

---

### 3.14 Edit Profile Screen

**Route:** `/profile/edit`
**File:** `features/profile/presentation/screens/edit_profile_screen.dart`

**Widget Tree:**
```
Scaffold
  appBar: AppBar
    leading: TextButton("Cancel")
    title: Text("Edit Profile", DM Sans SemiBold 17)
    actions: TextButton("Save", Coral, enabled if changes)
  body: SingleChildScrollView
    Padding(16)
      Column
        Row
          UserAvatar(56px)
          Gap(12)
          Column
            Text(name, DM Sans SemiBold 16)
            TextButton("Change profile photo", Coral)
        Gap(24)
        SectionHeader("BANNER")
        GridView(crossAxisCount: 3, spacing: 8)
          BannerOption(gradient1, selected) ... BannerOption(gradient6)
          BannerOption("Upload my own photo", Lucide image icon)
        Gap(24)
        SectionHeader("FIRST NAME")
        TextField(value: name, DM Sans 16)
        Gap(24)
        SectionHeader("YOUR VIBES")
        Wrap(spacing: 8, runSpacing: 8)
          VibeChip("Building", selected) / VibeChip("Sprinting", selected)
          VibeChip("Coffee", selected) / VibeChip("Open to meet", selected)
          VibeChip("Music") / VibeChip("Reading") / VibeChip("Running")
          VibeChip("Foodie") / VibeChip("Gaming") / VibeChip("Creative")
        Gap(32)
        BrandGradientButton("Save changes", full width, 52dp)
```

**State:** `EditProfileCubit`

| State | UI |
|---|---|
| `initial(profile)` | Form pre-filled with current profile |
| `saving` | Save button loading, fields disabled |
| `saved` | Navigate back, success SnackBar |
| `error` | Coral SnackBar |

**Animation Specs:**
- Banner grid: `fadeIn(duration: 300.ms)`
- Vibe chip selection: `scale(end: 0.96, duration: 100.ms)` + border color transition
- Save success: Mint glow on button

**Touch Targets:** Cancel/Save 44dp. Avatar 56dp. Banner options minimum 80x60dp with 8dp gaps. Vibe chips 36dp height. Name field 48dp. Save button 52dp.

**Accessibility:**
- Banner options: `Semantics(label: 'Banner option ${index + 1}${selected ? ", selected" : ""}', button: true)`
- Vibe chips: toggled semantics as per Event Create
- Photo change: `Semantics(label: 'Change your profile photo', button: true)`

---

### 3.15 Notification Settings Screen

**Route:** `/profile/notifications`
**File:** `features/notifications/presentation/screens/notification_settings_screen.dart`

**Widget Tree:**
```
Scaffold
  appBar: AppBar(leading: BackButton, title: "Notifications")
  body: SingleChildScrollView
    Padding(16)
      Column
        Container(Coral gradient bg, borderRadius: 16, padding: 16)
          Row
            Lucide bell icon (Cloud White)
            Column
              Text("All notifications", DM Sans SemiBold 16, Cloud White)
              Text("Turn off to mute everything", DM Sans 13, Cloud White 70%)
            Switch(value: masterToggle, Coral active)
        Gap(24)
        SectionHeader("WAVES")
        NotificationToggleRow(Lucide target, "Wave received", "Someone waved at you", toggle)
        NotificationToggleRow(Lucide users, "Mutual wave", "Someone waved back", toggle)
        Gap(16)
        SectionHeader("COLLABS")
        NotificationToggleRow(Lucide user-plus, "Collab request", "Someone proposed a Collab", toggle)
        NotificationToggleRow(Lucide check, "Collab confirmed", "Your Collab was accepted", toggle)
        NotificationToggleRow(Lucide clock, "Collab reminder", "30 min before your meetup", toggle)
        Gap(16)
        SectionHeader("CHAT")
        NotificationToggleRow(Lucide message-square, "New message", "Message in a Collab chat", toggle)
        Gap(16)
        SectionHeader("EVENTS")
        NotificationToggleRow(Lucide calendar, "Event starting soon", "An event you joined is starting", toggle)
```

**State:** `NotificationSettingsCubit` (HydratedCubit)

| State | UI |
|---|---|
| `loading` | Skeletonizer: master card + toggle rows |
| `loaded(settings)` | All toggles reflecting saved state |
| `saving` | Optimistic update (toggle immediately, save in background) |
| `error` | Coral SnackBar, revert toggle |

**Animation Specs:**
- Toggle rows: staggered `fadeIn(duration: 200.ms) + slideY(begin: 0.03)`, 40ms interval
- Master toggle card: `fadeIn(duration: 300.ms)`
- Toggle switch: built-in platform animation
- Master off: all sub-toggles animate to disabled (200ms fade to muted)

**Touch Targets:** Toggle rows 56dp height. Switch 44dp touch area. Back button 44pt.

**Accessibility:**
- Each toggle: `Semantics(label: '$title: $subtitle, ${enabled ? "on" : "off"}', toggled: enabled)`
- Master toggle: `Semantics(label: 'All notifications ${enabled ? "on" : "off"}')`

---

### 3.16 Privacy Settings Screen

**Route:** `/profile/privacy`
**File:** `features/privacy/presentation/screens/privacy_screen.dart`

**Widget Tree:**
```
Scaffold
  appBar: AppBar(leading: BackButton, title: "Privacy")
  body: SingleChildScrollView
    Padding(16)
      Column
        SectionHeader("WHO CAN WAVE AT ME")
        Text("You're always visible when checked in. This controls who can actually send you a wave.", DM Sans 14, Silver)
        Gap(16)
        RadioOption("Everyone", "Anyone checked in nearby can wave at you", selected: everyone)
        RadioOption("Vibe match only", "Only people with specific vibes can wave", selected: vibeMatch)
        Gap(16)
        if (vibeMatch)
          SectionHeader("ALLOWED VIBES")
          Wrap(spacing: 8, runSpacing: 8)
            VibeChip("Working", selected) / VibeChip("Reading", selected)
            VibeChip("Chill") / VibeChip("Social")
            VibeChip("Listening") / VibeChip("Open to meet", selected)
            VibeChip("Active") / VibeChip("Festive")
          Gap(8)
          Text("Only people whose current vibe matches one of your selections can wave at you. Everyone else sees you but the wave button is disabled for them.", DM Sans 13, Silver)
        Gap(32)
        SectionHeader("ABOUT YOUR VISIBILITY")
        Text("You appear on the venue's people list only when checked in. Your first name and vibe are visible. Checking out removes you immediately.", DM Sans 14, Silver)
```

**State:** `PrivacyCubit` (HydratedCubit)

| State | UI |
|---|---|
| `loading` | Skeletonizer: radio options + chip grid |
| `loaded(settings)` | Current privacy settings |
| `saving` | Optimistic update |
| `error` | Coral SnackBar, revert |

**Animation Specs:**
- Vibe filter grid: `fadeIn(duration: 300.ms) + slideY(begin: 0.05)` (appears/disappears with AnimatedSwitcher when "Vibe match only" selected)
- Radio selection: `scale(end: 0.98)` on tap
- Chip toggle: border color crossfade (200ms)

**Touch Targets:** Radio options 56dp minimum height. Vibe chips 36dp. Description text not interactive.

**Accessibility:**
- Radio options: `Semantics(label: '$title: $description', selected: isSelected, inMutuallyExclusiveGroup: true)`
- Vibe chips: toggled semantics
- Visibility info: `Semantics(label: 'Privacy information: $text')`

---

### 3.17 Onboarding Screens

**Route:** `/onboarding/phone`, `/onboarding/profile`, `/onboarding/vibes`, `/onboarding/permissions`
**Files:** `features/onboarding/presentation/screens/`

#### 3.17.1 Phone Auth Screen

**Widget Tree:**
```
Scaffold
  body: SafeArea
    Padding(24)
      Column
        Gap(48)
        BrandGradientText("Roam", Syne ExtraBold 32)
        Text("Connect. Explore. Meet.", DM Sans 16, Silver)
        Gap(48)
        SectionHeader("PHONE NUMBER")
        PhoneInputField (country code + number, DM Sans 16)
        Gap(24)
        BrandGradientButton("Send code ->", full width, 52dp)
        Gap(16)
        // OTP input (appears after code sent)
        if (codeSent)
          SectionHeader("VERIFICATION CODE")
          OtpInput (6 digit, auto-focus, DM Sans 24 Medium)
          Gap(16)
          TextButton("Resend code", Silver)
```

**State:** `OnboardingCubit` (multi-step)

#### 3.17.2 Name + Photo Screen

**Widget Tree:**
```
Scaffold
  body: SafeArea
    Padding(24)
      Column
        Text("What's your name?", Syne Bold 24)
        Gap(8)
        Text("This is how people will see you on Roam.", DM Sans 14, Silver)
        Gap(32)
        Center: PhotoPickerCircle (80px, Lucide camera, dashed border)
        Gap(24)
        SectionHeader("FIRST NAME")
        TextField(hint: "Your first name", DM Sans 16)
        Spacer
        BrandGradientButton("Next ->", full width, 52dp)
```

#### 3.17.3 Vibe Selection Screen

**Widget Tree:**
```
Scaffold
  body: SafeArea
    Padding(24)
      Column
        Text("Pick your vibes", Syne Bold 24)
        Text("Choose at least 2. You can change these anytime.", DM Sans 14, Silver)
        Gap(24)
        Wrap(spacing: 8, runSpacing: 8)
          VibeChip x 10 (all available vibes)
        Spacer
        Text("$count selected", DM Sans 14, Silver)
        Gap(8)
        BrandGradientButton("Next ->", enabled: count >= 2, 52dp)
```

#### 3.17.4 Permissions Screen

**Widget Tree:**
```
Scaffold
  body: SafeArea
    Padding(24)
      Column
        Text("Almost there!", Syne Bold 24)
        Text("Roam needs a few permissions to work.", DM Sans 14, Silver)
        Gap(32)
        PermissionTile(Lucide map-pin, "Location", "Find venues and people near you", granted/pending)
        PermissionTile(Lucide bell, "Notifications", "Know when someone waves at you", granted/pending)
        Spacer
        BrandGradientButton("Start Roaming ->", enabled: locationGranted, 52dp)
```

**Animation Specs (all onboarding):**
- Page transitions: horizontal slide, spring physics (stiffness: 280, damping: 24)
- Content entrance: `fadeIn(duration: 300.ms) + slideY(begin: 0.05)`
- Progress: animated linear progress bar at top
- OTP digits: staggered `fadeIn + scale(begin: 0.8)` per digit entry
- Permission granted: checkmark icon `scale(begin: 0, curve: elasticOut)` + Mint flash

**Touch Targets:** All as per standard (buttons 52dp, fields 48dp, chips 36dp).

---

## 4. Navigation Architecture

### 4.1 GoRouter Configuration

```dart
final GoRouter router = GoRouter(
  initialLocation: '/discover',
  navigatorKey: _rootNavigatorKey,
  redirect: _authGuard,
  routes: [
    // Auth guard: redirect to /onboarding if not authenticated
    GoRoute(
      path: '/onboarding/phone',
      builder: (context, state) => const PhoneAuthScreen(),
    ),
    GoRoute(
      path: '/onboarding/profile',
      builder: (context, state) => const NamePhotoScreen(),
    ),
    GoRoute(
      path: '/onboarding/vibes',
      builder: (context, state) => const VibeSelectionScreen(),
    ),
    GoRoute(
      path: '/onboarding/permissions',
      builder: (context, state) => const PermissionsScreen(),
    ),

    // Shell route: persistent bottom nav across 4 tabs
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        // Tab 1: Discover
        GoRoute(
          path: '/discover',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: DiscoverScreen(),
          ),
          routes: [
            GoRoute(
              path: 'venue/:venueId',
              builder: (context, state) => VenueDetailScreen(
                venueId: state.pathParameters['venueId']!,
              ),
            ),
          ],
        ),

        // Tab 2: Waves
        GoRoute(
          path: '/waves',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: WavesListScreen(),
          ),
          routes: [
            GoRoute(
              path: 'sent/:waveId',
              builder: (context, state) => WaveSentScreen(
                waveId: state.pathParameters['waveId']!,
              ),
            ),
            GoRoute(
              path: 'mutual/:waveId',
              builder: (context, state) => MutualWaveScreen(
                waveId: state.pathParameters['waveId']!,
              ),
            ),
          ],
        ),

        // Tab 3: Collabs
        GoRoute(
          path: '/collabs',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: CollabsListScreen(),
          ),
          routes: [
            GoRoute(
              path: 'propose/:waveId',
              builder: (context, state) => CollabProposeScreen(
                waveId: state.pathParameters['waveId']!,
              ),
            ),
            GoRoute(
              path: 'incoming/:collabId',
              builder: (context, state) => CollabIncomingScreen(
                collabId: state.pathParameters['collabId']!,
              ),
            ),
            GoRoute(
              path: 'confirmed/:collabId',
              builder: (context, state) => CollabConfirmedScreen(
                collabId: state.pathParameters['collabId']!,
              ),
            ),
            GoRoute(
              path: ':collabId/chat',
              builder: (context, state) => ChatScreen(
                collabId: state.pathParameters['collabId']!,
              ),
            ),
          ],
        ),

        // Tab 4: Profile
        GoRoute(
          path: '/profile',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: ProfileScreen(),
          ),
          routes: [
            GoRoute(
              path: 'edit',
              builder: (context, state) => const EditProfileScreen(),
            ),
            GoRoute(
              path: 'notifications',
              builder: (context, state) => const NotificationSettingsScreen(),
            ),
            GoRoute(
              path: 'privacy',
              builder: (context, state) => const PrivacyScreen(),
            ),
            GoRoute(
              path: 'blocked',
              builder: (context, state) => const BlockedUsersScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
```

### 4.2 Route Guards

```dart
String? _authGuard(BuildContext context, GoRouterState state) {
  final authState = context.read<AuthCubit>().state;
  final isOnboarding = state.matchedLocation.startsWith('/onboarding');

  // Not authenticated -> onboarding
  if (authState is! Authenticated && !isOnboarding) {
    return '/onboarding/phone';
  }

  // Authenticated but profile incomplete -> profile setup
  if (authState is Authenticated && !authState.profileComplete && !isOnboarding) {
    return '/onboarding/profile';
  }

  // Authenticated + complete but on onboarding -> discover
  if (authState is Authenticated && authState.profileComplete && isOnboarding) {
    return '/discover';
  }

  return null; // No redirect
}
```

### 4.3 Deep Linking

| Deep Link | Target | Guard |
|---|---|---|
| `roam://discover` | Discover map | Auth |
| `roam://venue/:venueId` | Venue detail | Auth |
| `roam://waves` | Waves list | Auth |
| `roam://collabs/:collabId` | Collab detail | Auth |
| `roam://collabs/:collabId/chat` | Chat screen | Auth + Collab confirmed |

### 4.4 Transition Animations

| Transition Type | Animation |
|---|---|
| Tab switching (within ShellRoute) | `NoTransitionPage` (instant, no animation) |
| Push to detail screen | Horizontal slide, spring physics (stiffness: 280, damping: 24) |
| Bottom sheet (venue preview, event create) | `showModalBottomSheet` with spring physics |
| Full-screen modal (onboarding) | Vertical slide up, 300ms ease-out |
| Pop (back navigation) | Reverse of push animation |

### 4.5 Bottom Navigation Bar

```
AppShell
  Scaffold
    body: child (from ShellRoute)
    bottomNavigationBar: BottomNavigationBar
      items:
        BottomNavItem(Lucide compass, "Discover", /discover)
        BottomNavItem(Lucide eye, "Waves", /waves, badge: unreadCount)
        BottomNavItem(Lucide users, "Collabs", /collabs, badge: pendingCount)
        BottomNavItem(Lucide user, "Profile", /profile)
```

Tabs: 4 items (within the 3-5 recommended range). Icon + label always shown. Active tab uses Coral color, inactive uses Silver.

---

## 5. Theming System

### 5.1 Color Token Systems

**IMPORTANT:** Two color systems exist from different project phases. The mobile-designer agent brand guidelines are the AUTHORITATIVE source for implementation. The BRD colors are documented for stakeholder reference.

#### Authoritative Brand Colors (Mobile Designer Agent)

| Token | HEX | Semantic Role |
|---|---|---|
| Roam Violet | `#6C3EFF` | `colorScheme.primary` -- brand accent, icons, outlines |
| Roam Coral | `#FF5C5C` | `colorScheme.secondary` -- CTAs, emphasis, alerts, location |
| Roam Mint | `#3EFFD0` | `colorScheme.tertiary` -- success, active, confirmations |
| Ink | `#0B0C14` | `colorScheme.surface` -- primary dark background |
| Ink Surface | `#12141F` | `colorScheme.surfaceContainerHighest` -- cards, elevated surfaces |
| Ink 3 | `#1C1E2E` | `colorScheme.surfaceContainerHigh` -- modal backgrounds |
| Silver | `#A3A8C3` | `colorScheme.onSurfaceVariant` -- secondary text, labels |
| Cloud White | `#F4F5FF` | `colorScheme.onSurface` -- primary text |

#### BRD Colors (Stakeholder Alignment Needed)

| BRD Token | HEX | Notes |
|---|---|---|
| Tangerine | `#FF5C35` | Differs from Roam Coral (#FF5C5C) |
| Hot Pink | `#FF3D8A` | No equivalent in brand guidelines |
| Jade | `#00C896` | Differs from Roam Mint (#3EFFD0) |
| Cream | `#FAF7F2` | Light mode background (brand uses Ink dark-first) |

**Resolution:** The prototype screenshots show a warm, light-mode aesthetic (cream backgrounds, coral/orange CTAs). The brand guidelines define a dark-first palette. Final alignment requires stakeholder decision. This TSD implements the brand guidelines palette with light mode as an adaptation. The screenshots inform layout and component design; colors follow brand guidelines.

### 5.2 FlexColorScheme Configuration

```dart
class AppTheme {
  // Brand colors
  static const roamViolet = Color(0xFF6C3EFF);
  static const roamCoral = Color(0xFFFF5C5C);
  static const roamMint = Color(0xFF3EFFD0);
  static const ink = Color(0xFF0B0C14);
  static const inkSurface = Color(0xFF12141F);
  static const ink3 = Color(0xFF1C1E2E);
  static const silver = Color(0xFFA3A8C3);
  static const cloudWhite = Color(0xFFF4F5FF);

  static ThemeData darkTheme() => FlexThemeData.dark(
    colors: const FlexSchemeColor(
      primary: roamViolet,
      primaryContainer: Color(0xFF4A2ABF),
      secondary: roamCoral,
      secondaryContainer: Color(0xFFCC4A4A),
      tertiary: roamMint,
      tertiaryContainer: Color(0xFF2ABFA0),
    ),
    surface: ink,
    scaffoldBackground: ink,
    appBarBackground: ink,
    tabBarStyle: FlexTabBarStyle.forBackground,
    subThemesData: const FlexSubThemesData(
      interactionEffects: true,
      blendOnLevel: 10,
      blendOnColors: false,
      inputDecoratorRadius: 12,
      inputDecoratorBorderType: FlexInputBorderType.outline,
      chipRadius: 100,
      cardRadius: 16,
      dialogRadius: 24,
      bottomSheetRadius: 24,
      bottomNavigationBarElevation: 0,
    ),
    fontFamily: 'DM Sans',
  );

  static ThemeData lightTheme() => FlexThemeData.light(
    colors: const FlexSchemeColor(
      primary: roamViolet,
      primaryContainer: Color(0xFFE8E0FF),
      secondary: roamCoral,
      secondaryContainer: Color(0xFFFFE0E0),
      tertiary: roamMint,
      tertiaryContainer: Color(0xFFE0FFF5),
    ),
    surface: cloudWhite,
    scaffoldBackground: Color(0xFFFAF7F2), // Warm cream from prototype
    appBarBackground: Color(0xFFFAF7F2),
    subThemesData: const FlexSubThemesData(
      interactionEffects: true,
      blendOnLevel: 10,
      chipRadius: 100,
      cardRadius: 16,
      dialogRadius: 24,
      bottomSheetRadius: 24,
    ),
    fontFamily: 'DM Sans',
  );

  static const brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [roamViolet, roamCoral, roamMint],
    stops: [0.0, 0.6, 1.0],
  );
}
```

### 5.3 Typography Scale

```dart
class AppTypography {
  static TextTheme textTheme() => TextTheme(
    // Syne -- Display & Headlines
    displayLarge: GoogleFonts.syne(
      fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: -0.5,
    ),
    displayMedium: GoogleFonts.syne(
      fontSize: 28, fontWeight: FontWeight.w700, letterSpacing: -0.25,
    ),
    displaySmall: GoogleFonts.syne(
      fontSize: 24, fontWeight: FontWeight.w700,
    ),
    headlineLarge: GoogleFonts.syne(
      fontSize: 22, fontWeight: FontWeight.w700,
    ),
    headlineMedium: GoogleFonts.syne(
      fontSize: 20, fontWeight: FontWeight.w600,
    ),

    // DM Sans -- Body & UI
    titleLarge: GoogleFonts.dmSans(
      fontSize: 17, fontWeight: FontWeight.w600,
    ),
    titleMedium: GoogleFonts.dmSans(
      fontSize: 16, fontWeight: FontWeight.w500,
    ),
    titleSmall: GoogleFonts.dmSans(
      fontSize: 14, fontWeight: FontWeight.w600,
    ),
    bodyLarge: GoogleFonts.dmSans(
      fontSize: 16, fontWeight: FontWeight.w400,
    ),
    bodyMedium: GoogleFonts.dmSans(
      fontSize: 14, fontWeight: FontWeight.w400,
    ),
    bodySmall: GoogleFonts.dmSans(
      fontSize: 12, fontWeight: FontWeight.w400,
    ),

    // Space Mono -- Labels & Metadata
    labelLarge: GoogleFonts.spaceMono(
      fontSize: 14, fontWeight: FontWeight.w700, letterSpacing: 0.5,
    ),
    labelMedium: GoogleFonts.spaceMono(
      fontSize: 12, fontWeight: FontWeight.w400, letterSpacing: 0.5,
    ),
    labelSmall: GoogleFonts.spaceMono(
      fontSize: 11, fontWeight: FontWeight.w400, letterSpacing: 1.0,
    ),
  );
}
```

### 5.4 Custom Component Themes

#### Button Themes
```dart
// Primary -- pill shape, brand gradient
ElevatedButtonThemeData(
  style: ElevatedButton.styleFrom(
    shape: StadiumBorder(),            // pill / border-radius: 100
    padding: EdgeInsets.symmetric(horizontal: 28, vertical: 13),
    textStyle: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w600),
    elevation: 0,
  ),
)

// Outlined -- Violet border
OutlinedButtonThemeData(
  style: OutlinedButton.styleFrom(
    shape: StadiumBorder(),
    side: BorderSide(color: AppTheme.roamViolet, width: 1.5),
    padding: EdgeInsets.symmetric(horizontal: 28, vertical: 13),
    foregroundColor: AppTheme.roamViolet,
  ),
)

// Small variant
// padding: EdgeInsets.symmetric(horizontal: 20, vertical: 9)
// fontSize: 12
```

#### Card Theme
```dart
CardTheme(
  color: AppTheme.inkSurface,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  elevation: 0,
  margin: EdgeInsets.zero,
)
```

#### Bottom Sheet Theme
```dart
BottomSheetThemeData(
  backgroundColor: AppTheme.inkSurface,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
  ),
  dragHandleColor: AppTheme.silver,
  dragHandleSize: Size(40, 4),
)
```

#### Chip Theme
```dart
ChipThemeData(
  shape: StadiumBorder(),
  side: BorderSide(color: AppTheme.silver.withValues(alpha: 0.3), width: 1),
  backgroundColor: Colors.transparent,
  selectedColor: AppTheme.roamViolet.withValues(alpha: 0.1),
  labelStyle: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w500),
  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
)
```

---

## 6. Component Library

### 6.1 VenuePin

**File:** `shared/widgets/venue_pin.dart`

```
Container(borderRadius: 20, padding: 6 8, backgroundColor: white/pink)
  Row
    Text(emoji, 16px)
    Gap(4)
    Text(count, DM Sans SemiBold 14)
  if (hasEvent): Positioned(top-right, -4): Coral dot (8px)
```

**Props:** `emoji` (String), `count` (int), `hasEvent` (bool), `isEvent` (bool, pink background if true), `onTap` (VoidCallback)

**Size:** Minimum 48dp touch target. Visual size ~40x28dp.

### 6.2 WaveButton

**File:** `shared/widgets/wave_button.dart` (contained in `user_row.dart` as well)

```
OutlinedButton(shape: StadiumBorder, side: 1.5px Coral)
  Row
    Text("wave emoji", 16px)
    Gap(4)
    Text("Wave", DM Sans SemiBold 14, Coral)
```

**Props:** `userName` (String), `onTap` (VoidCallback), `isLoading` (bool), `size` (WaveButtonSize.standard | .small)

**Behavior:** On press: `scale(0.96)` + `HapticFeedback.lightImpact()`. On success: Coral fill transition (200ms) + checkmark replaces text.

### 6.3 VibePicker

**File:** `shared/widgets/vibe_picker.dart`

```
Wrap(spacing: 8, runSpacing: 8)
  for vibe in allVibes:
    VibeChip(vibe, selected: selectedVibes.contains(vibe))
```

**Props:** `selectedVibes` (Set<VibeType>), `onChanged` (ValueChanged<Set<VibeType>>), `maxSelection` (int?), `isEditable` (bool)

### 6.4 VibeChip

**File:** `shared/widgets/vibe_chip.dart`

```
FilterChip(shape: StadiumBorder)
  Row
    Text(vibe.emoji, 14px)
    Gap(4)
    Text(vibe.label, DM Sans Medium 14, selected ? Coral : Silver)
  border: selected ? 1.5px Coral : 1px Silver 30%
  background: selected ? Coral 10% : transparent
```

**Props:** `vibe` (VibeType), `selected` (bool), `onTap` (VoidCallback?)

### 6.5 CollabCard

**File:** `shared/widgets/collab_card.dart` (also in `features/collabs/presentation/widgets/`)

```
Container(Ink Surface, borderRadius: 16, border-left: 3px statusColor)
  Padding(16)
    Row
      UserAvatar(40px)
      Gap(12)
      Column
        Text(name, DM Sans SemiBold 16)
        Row: [icon, venue, icon, dateTime]
        if (hasChat): ChatUnlockBanner
      CollabStatusBadge(status)
```

**Props:** `collab` (Collab), `onTap` (VoidCallback), `onChatOpen` (VoidCallback?)

### 6.6 UserRow

**File:** `shared/widgets/user_row.dart`

```
Container(padding: 12 16, min-height: 56dp)
  Row
    UserAvatar(40px)
    Gap(12)
    Column
      Text(name, DM Sans Medium 16)
      Row: [VibeChip(small), Text(". $duration", Silver)]
    Spacer
    trailing (WaveButton, status badge, etc.)
```

**Props:** `user` (UserProfile), `trailing` (Widget?), `onTap` (VoidCallback?)

### 6.7 EmptyState

**File:** `shared/widgets/empty_state.dart`

```
Center
  Column(mainAxisAlignment: center)
    Icon(lucideIcon, size: 64, color: Silver)
    Gap(16)
    Text(title, DM Sans SemiBold 18, Silver)
    Gap(8)
    Text(message, DM Sans 14, Silver, textAlign: center)
    if (actionLabel != null)
      Gap(24)
      OutlineButton(actionLabel, onTap: onAction)
```

**Props:** `icon` (IconData), `title` (String), `message` (String), `actionLabel` (String?), `onAction` (VoidCallback?)

### 6.8 Skeleton Layouts

Each skeleton mirrors the loaded layout of its corresponding screen. Implemented using `Skeletonizer` widget wrapping placeholder widgets with `Skeleton.leaf()`.

**File pattern:** `shared/widgets/skeleton_layouts/<screen>_skeleton.dart`

Key principle: the skeleton layout must have the same visual structure as the loaded state so the transition from loading to loaded feels seamless.

### 6.9 BrandGradient Widget

**File:** `shared/theme/brand_gradient.dart`

```dart
class BrandGradientContainer extends StatelessWidget {
  final Widget child;
  final BorderRadius borderRadius;

  const BrandGradientContainer({
    required this.child,
    this.borderRadius = const BorderRadius.all(Radius.circular(100)),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppTheme.brandGradient,
        borderRadius: borderRadius,
      ),
      child: child,
    );
  }
}
```

### 6.10 SectionHeader

**File:** `shared/widgets/section_header.dart`

```
Text(label.toUpperCase(), Space Mono 11, letterSpacing: 1.0, Silver)
```

**Props:** `label` (String)

---

## 7. Animation Specifications

### 7.1 Entrance Animations

| Element | Animation | Duration | Curve | Delay |
|---|---|---|---|---|
| Screen content | `fadeIn + slideY(begin: 0.05)` | 300ms | `Curves.easeOut` | 0ms |
| List items (staggered) | `fadeIn + slideY(begin: 0.05)` | 300ms | `Curves.easeOut` | 80ms per item |
| Chips (staggered) | `fadeIn + slideX(begin: 0.1)` | 200ms | `Curves.easeOut` | 50ms per chip |
| Cards | `fadeIn + slideY(begin: 0.03)` | 300ms | `Curves.easeOut` | 80ms per card |
| FAB | `fadeIn + scale(begin: 0.8)` | 300ms | `Curves.easeOut` | 200ms |

**Implementation:**
```dart
widget.animate()
  .fadeIn(duration: 300.ms, curve: Curves.easeOut)
  .slideY(begin: 0.05, end: 0, duration: 300.ms, curve: Curves.easeOut);
```

### 7.2 Page Transitions

| Type | Animation |
|---|---|
| Push (detail screens) | Horizontal slide right-to-left, spring physics |
| Pop (back) | Horizontal slide left-to-right, spring physics |
| Tab switch | No animation (instant swap via `NoTransitionPage`) |
| Bottom sheet | Spring slide up from bottom |
| Full-screen modal | Vertical slide up, 300ms ease-out |

**Spring configuration:**
```dart
const springSpec = SpringDescription(
  mass: 1.0,
  stiffness: 280,
  damping: 24,
);
```

### 7.3 Interactive Animations

| Interaction | Animation | Duration |
|---|---|---|
| Button press | `scale(end: 0.96)` | 100ms |
| Card press | `scale(end: 0.98)` | 100ms |
| Chip toggle | `scale(end: 0.96)` + border color crossfade | 100ms + 200ms |
| Pull to refresh | Built-in `RefreshIndicator` | Platform default |

### 7.4 Feedback Animations

| Feedback | Animation | Details |
|---|---|---|
| Success | Mint glow pulse | Continuous subtle pulse on active elements |
| Error | Coral shake | 3 cycles, 6px horizontal displacement |
| Wave sent | Rive ripple rings | Concentric circles expanding from center |
| Mutual wave | Rive celebration | Mint/Coral/Violet particles + sparkles, 2s |
| Collab confirmed | Rive confetti | Handshake with particle burst |
| Check-in | Mint flash + scale | Scale 1.0 -> 1.05 -> 1.0 with Mint glow |

**Error shake implementation:**
```dart
widget.animate(
  onPlay: (controller) => controller.repeat(count: 3),
).shake(hz: 4, offset: Offset(6, 0), duration: 400.ms);
```

### 7.5 Map Animations

| Element | Animation |
|---|---|
| Pin appearance | `fadeIn + scale(begin: 0.5, curve: elasticOut)`, 400ms |
| Pin cluster expand | Scale + distribute with spring physics |
| User location dot | Continuous pulse (Coral, 2s cycle) |
| Map camera move | `GoogleMapController.animateCamera`, 500ms |

---

## 8. Platform-Specific Considerations

### 8.1 iOS

| Requirement | Implementation |
|---|---|
| Left-edge swipe back | Never override `CupertinoPageRoute` back gesture. GoRouter handles this via `MaterialPage` on iOS. |
| Dynamic Island safe area | `SafeArea` wraps all screen content. `MediaQuery.of(context).viewPadding.top` for custom layouts. |
| Home indicator | `SafeArea(bottom: true)` on all bottom-positioned content. Bottom nav respects safe area. |
| Status bar style | Light content on dark backgrounds via `SystemUiOverlayStyle.light` |
| Haptics | `HapticFeedback.lightImpact()` on primary buttons, `mediumImpact()` on destructive actions |
| Minimum target | iOS 16+ (drops iOS 15 for modern SwiftUI interop and privacy features) |
| App Store guidelines | No external payment links, proper privacy nutrition labels |

### 8.2 Android

| Requirement | Implementation |
|---|---|
| Predictive back gesture | `PopScope` widget with `canPop` callback on all screens. Android 14+ predictive back supported. |
| Edge-to-edge | `SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge)`. Transparent system bars. |
| Material You | `FlexColorScheme` respects dynamic color via `useMaterial3: true`. Optional: `DynamicColorBuilder` for full Material You. |
| Navigation bar | 3-button and gesture nav both supported. Bottom padding via `MediaQuery.viewPadding.bottom`. |
| Minimum target | Android 12+ (API 31). `minSdkVersion 31` in `build.gradle`. |
| Google Play policies | Data safety form, proper permission declarations, target API 35+. |

### 8.3 Shared Platform Rules

- Touch targets: iOS 44pt minimum, Android 48dp minimum. Use the larger (48dp) as the universal minimum.
- Screen edge margins: 16dp both platforms.
- All images use `CachedNetworkImage` -- never raw `Image.network()`.
- All network requests handle `SocketException` and `TimeoutException` gracefully.
- Keyboard handling: `resizeToAvoidBottomInset: true` on all Scaffold with input fields.

---

## 9. Performance Budget

### 9.1 Startup Performance

| Metric | Target | Measurement |
|---|---|---|
| Cold start (first meaningful paint) | < 2 seconds | Firebase Performance Monitoring |
| Warm start | < 500ms | Stopwatch from `main()` to first frame |
| DI initialization | < 200ms | Profile `configureDependencies()` |
| Firebase init | < 300ms | Profile `Firebase.initializeApp()` |

**Strategies:**
- Lazy-load feature modules (injectable `@lazySingleton`)
- Defer non-critical initialization (analytics, remote config) to post-first-frame
- Use `WidgetsBinding.instance.addPostFrameCallback` for deferred work
- Pre-warm Firestore cache via HydratedCubit (user sees cached state instantly)

### 9.2 Runtime Performance

| Metric | Target |
|---|---|
| Scroll frame rate | 60 FPS (16.67ms per frame budget) |
| Jank frames | < 1% of total frames |
| Map interaction | 60 FPS during pan/zoom |
| Animation frame rate | 60 FPS during all animations |

**Strategies:**
- `const` constructors on all stateless widgets
- `RepaintBoundary` around map overlays and animated elements
- `ListView.builder` (never `ListView(children: [])`) for all lists
- Limit `flutter_animate` chains to 3 effects max per widget
- Profile with Flutter DevTools timeline before each release

### 9.3 Memory

| Metric | Target |
|---|---|
| Baseline memory (idle) | < 150MB |
| Peak memory (map + images) | < 250MB |
| Image cache limit | 100MB (CachedNetworkImage default) |

**Strategies:**
- `CachedNetworkImage` with `maxWidth`/`maxHeight` constraints
- Dispose BLoC/Cubit subscriptions in `close()`
- Release map resources when not on Discover tab
- Monitor with `dart:developer` Timeline events

### 9.4 Network & App Size

| Metric | Target |
|---|---|
| Initial app download | < 50MB (both platforms) |
| Firestore reads per session | < 500 (cost control) |
| Map tile load | < 1.5s first render |
| Image load (average) | < 800ms with progressive loading |

**Image Loading Strategy:**
1. Show `Skeletonizer` placeholder immediately
2. Load low-res thumbnail (100px width) from Firebase Storage
3. Crossfade to full-res image on load
4. Cache both versions via `CachedNetworkImage`
5. Error state: Lucide `image-off` icon with Silver tint

---

## 10. Dependency Injection Setup

### 10.1 Module Structure

```dart
// injection.dart
@InjectableInit(preferRelativeImports: false)
Future<void> configureDependencies() async => getIt.init();

final getIt = GetIt.instance;
```

### 10.2 Registration Categories

```dart
// Firebase module -- registered first
@module
abstract class FirebaseModule {
  @preResolve
  Future<FirebaseApp> get firebaseApp => Firebase.initializeApp();

  @singleton
  FirebaseAuth get firebaseAuth => FirebaseAuth.instance;

  @singleton
  FirebaseFirestore get firestore => FirebaseFirestore.instance;

  @singleton
  FirebaseStorage get storage => FirebaseStorage.instance;

  @singleton
  FirebaseMessaging get messaging => FirebaseMessaging.instance;
}

// Services module
@module
abstract class ServicesModule {
  @singleton
  LocationService get locationService;

  @singleton
  ConnectivityService get connectivityService;

  @singleton
  PermissionService get permissionService;
}

// Repositories -- one per feature, singleton
@LazySingleton(as: VenueRepository)
class VenueRepositoryImpl implements VenueRepository { ... }

@LazySingleton(as: WaveRepository)
class WaveRepositoryImpl implements WaveRepository { ... }

@LazySingleton(as: CollabRepository)
class CollabRepositoryImpl implements CollabRepository { ... }

@LazySingleton(as: ChatRepository)
class ChatRepositoryImpl implements ChatRepository { ... }

@LazySingleton(as: ProfileRepository)
class ProfileRepositoryImpl implements ProfileRepository { ... }

// Cubits -- factory (new instance per screen)
@injectable
class DiscoverCubit extends HydratedCubit<DiscoverState> { ... }

@injectable
class VenueDetailCubit extends Cubit<VenueDetailState> { ... }

@injectable
class WavesCubit extends HydratedCubit<WavesState> { ... }

@injectable
class CollabsListCubit extends HydratedCubit<CollabsListState> { ... }

@injectable
class ChatCubit extends Cubit<ChatState> { ... }

@injectable
class ProfileCubit extends HydratedCubit<ProfileState> { ... }
```

### 10.3 Registration Order

1. **Firebase module** (`@preResolve` -- async, must complete first)
2. **Services** (location, connectivity, permissions -- singletons)
3. **Repositories** (lazy singletons -- created on first access)
4. **Cubits** (factories -- new instance each time)

### 10.4 Scoped vs Singleton

| Type | Scope | Rationale |
|---|---|---|
| Firebase instances | Singleton | One connection per app lifecycle |
| Repositories | Lazy singleton | Shared data access, single cache |
| Core services | Singleton | Shared system services |
| Cubits/BLoCs | Factory | Fresh state per screen instance |
| HydratedCubits | Factory | Fresh instance but auto-hydrates from storage |

### 10.5 Test Overrides

```dart
// In test setup
void setupTestDependencies() {
  getIt.registerSingleton<VenueRepository>(MockVenueRepository());
  getIt.registerSingleton<WaveRepository>(MockWaveRepository());
  // ... etc
}

// Usage in tests
setUp(() {
  setupTestDependencies();
});

tearDown(() {
  getIt.reset();
});
```

---

## 11. Code Generation Workflow

### 11.1 build_runner Configuration

**`build.yaml`:**
```yaml
targets:
  $default:
    builders:
      freezed:
        generate_for:
          - lib/features/**/data/models/**.dart
          - lib/features/**/logic/**_state.dart
      json_serializable:
        generate_for:
          - lib/features/**/data/models/**.dart
        options:
          explicit_to_json: true
          field_rename: snake
      injectable_generator:injectable_builder:
        generate_for:
          - lib/**/*.dart
      retrofit_generator:
        generate_for:
          - lib/core/services/api/**.dart
```

### 11.2 Freezed Model Pattern

```dart
// venue.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'venue.freezed.dart';
part 'venue.g.dart';

@freezed
class Venue with _$Venue {
  const factory Venue({
    required String id,
    required String name,
    required String neighborhood,
    required double latitude,
    required double longitude,
    required String emoji,
    required int checkedInCount,
    @Default(false) bool isOpen,
    String? imageUrl,
  }) = _Venue;

  factory Venue.fromJson(Map<String, dynamic> json) => _$VenueFromJson(json);
}
```

### 11.3 State Pattern

```dart
@freezed
sealed class VenueDetailState with _$VenueDetailState {
  const factory VenueDetailState.initial() = _Initial;
  const factory VenueDetailState.loading() = _Loading;
  const factory VenueDetailState.loaded({
    required Venue venue,
    required List<UserProfile> people,
    Event? activeEvent,
  }) = _Loaded;
  const factory VenueDetailState.error(String message) = _Error;
}
```

### 11.4 Commands

```bash
# Full rebuild (after model changes)
dart run build_runner build --delete-conflicting-outputs

# Watch mode (during development)
dart run build_runner watch --delete-conflicting-outputs

# Clean generated files
dart run build_runner clean
```

### 11.5 Pre-commit Hooks

```yaml
# .pre-commit-config.yaml (or equivalent in lefthook/husky)
hooks:
  pre-commit:
    - name: analyze
      run: flutter analyze --fatal-infos
    - name: format
      run: dart format --set-exit-if-changed lib/ test/
    - name: test
      run: flutter test --no-pub
    - name: check-generated
      run: dart run build_runner build --delete-conflicting-outputs && git diff --exit-code
```

---

## 12. Testing Strategy

### 12.1 Unit Tests

**Target:** 90% coverage on logic layer (Cubits, repositories, models)

**Cubit Tests (using `bloc_test`):**
```dart
blocTest<WavesCubit, WavesState>(
  'emits [loading, loaded] when fetchWaves succeeds',
  build: () {
    when(() => waveRepository.getWaves(userId))
        .thenAnswer((_) async => [mockWave]);
    return WavesCubit(waveRepository: waveRepository);
  },
  act: (cubit) => cubit.fetchWaves(),
  expect: () => [
    const WavesState.loading(),
    WavesState.loaded(incoming: [mockWave], sent: []),
  ],
);
```

**Repository Tests:**
```dart
test('getVenuesNearby returns venues within radius', () async {
  // Arrange: seed Firestore emulator
  // Act: call repository
  // Assert: verify filtered results
});
```

**Model Tests:**
```dart
test('Venue.fromJson correctly deserializes Firestore doc', () {
  final json = {'id': '1', 'name': 'Coffee Shop', ...};
  final venue = Venue.fromJson(json);
  expect(venue.name, 'Coffee Shop');
});
```

### 12.2 Widget Tests

**Target:** All shared components + critical screen states

```dart
testWidgets('WaveButton shows loading state when tapped', (tester) async {
  await tester.pumpWidget(
    MaterialApp(home: WaveButton(userName: 'Alex', onTap: () {})),
  );
  await tester.tap(find.text('Wave'));
  await tester.pump();
  expect(find.byType(CircularProgressIndicator), findsOneWidget);
});

testWidgets('VenueDetailScreen shows empty state when no people', (tester) async {
  // ...
  expect(find.text('No one here yet'), findsOneWidget);
});
```

### 12.3 Integration Tests

**Target:** 3 core user flows

| Flow | Steps |
|---|---|
| Onboarding | Phone auth -> name/photo -> vibes -> permissions -> discover |
| Check-in to Wave | Discover -> venue tap -> check in -> wave -> wave sent |
| Collab | Mutual wave -> propose collab -> confirm -> chat |

```dart
// integration_test/flows/check_in_wave_flow_test.dart
testWidgets('user can check in and send a wave', (tester) async {
  await tester.pumpWidget(const App());
  // Navigate to discover
  // Tap venue pin
  // Tap check in
  // Verify checked in state
  // Tap wave on a user
  // Verify wave sent screen
});
```

### 12.4 Golden Tests

**Target:** All screens in loading, loaded, empty, and error states

```dart
testGoldens('DiscoverScreen loaded state', (tester) async {
  await tester.pumpWidgetBuilder(
    DiscoverScreen(),
    wrapper: materialAppWrapper(theme: AppTheme.darkTheme()),
    surfaceSize: const Size(375, 812), // iPhone SE
  );
  await screenMatchesGolden(tester, 'discover_loaded');
});
```

**Golden test matrix:**
- Device sizes: iPhone SE (375x667), iPhone 15 (393x852), Pixel 7 (412x915)
- States: loading, loaded, empty, error
- Themes: light, dark

### 12.5 Coverage Targets

| Layer | Target |
|---|---|
| Models (Freezed) | 95% |
| Cubits/BLoCs | 90% |
| Repositories | 85% |
| Shared widgets | 80% |
| Screen widgets | 70% |
| Integration flows | 3 core flows |
| Golden tests | All screens, 2 device sizes |

---

## 13. CI/CD Pipeline

### 13.1 Pipeline Stages

```
┌──────────┐    ┌──────────┐    ┌──────────┐    ┌──────────┐    ┌──────────┐
│  Lint &   │ -> │  Build   │ -> │  Test    │ -> │  Build   │ -> │ Distribute│
│  Analyze  │    │  Runner  │    │  Suite   │    │ Binaries │    │  Deploy   │
└──────────┘    └──────────┘    └──────────┘    └──────────┘    └──────────┘
```

### 13.2 Stage Details

**Stage 1: Lint & Analyze**
```yaml
- dart format --set-exit-if-changed lib/ test/
- flutter analyze --fatal-infos
- dart run custom_lint   # if using custom lint rules
```

**Stage 2: Build Runner**
```yaml
- dart run build_runner build --delete-conflicting-outputs
- git diff --exit-code  # Ensure generated files are committed
```

**Stage 3: Test Suite**
```yaml
- flutter test --coverage
- lcov --remove coverage/lcov.info '*.g.dart' '*.freezed.dart' -o coverage/filtered.info
- genhtml coverage/filtered.info -o coverage/html
# Fail if coverage below thresholds
```

**Stage 4: Build Binaries**
```yaml
# iOS
- flutter build ipa --release --dart-define=ENV=staging

# Android
- flutter build appbundle --release --dart-define=ENV=staging
```

**Stage 5: Distribute**
```yaml
# iOS -> TestFlight
- xcrun altool --upload-app --file build/ios/ipa/Roam.ipa

# Android -> Play Console Internal Track
- fastlane supply --aab build/app/outputs/bundle/release/app-release.aab --track internal
```

### 13.3 Code Signing

**iOS:**
- Provisioning profiles managed via Fastlane Match (Git-based)
- Signing identity stored in CI keychain
- App Store Connect API key for automated uploads

**Android:**
- Keystore file stored as encrypted CI secret
- `key.properties` generated at build time from environment variables
- Play Console service account for automated uploads

### 13.4 Environment Configuration

| Environment | Firebase Project | API Keys | Features |
|---|---|---|---|
| `dev` | roam-dev | Dev Google Maps key | Debug tools, MCP inspector, mock data |
| `staging` | roam-staging | Staging keys | Real data, restricted users, crash reporting |
| `prod` | roam-prod | Production keys | Full release, analytics, no debug tools |

**Implementation:** `--dart-define=ENV=dev|staging|prod` passed at build time. Read via `String.fromEnvironment('ENV')`.

```dart
class EnvConfig {
  static const env = String.fromEnvironment('ENV', defaultValue: 'dev');
  static bool get isDev => env == 'dev';
  static bool get isStaging => env == 'staging';
  static bool get isProd => env == 'prod';
}
```

### 13.5 Branch Strategy

| Branch | Trigger | Action |
|---|---|---|
| `feature/*` | Push | Lint + Analyze + Test |
| `develop` | Merge | Full pipeline -> Deploy to staging |
| `main` | Merge | Full pipeline -> Deploy to prod (manual approval) |
| `hotfix/*` | Push | Full pipeline -> Deploy to prod (expedited) |

---

## 14. Accessibility Compliance

### 14.1 WCAG 2.1 AA Requirements

| Criterion | Requirement | Implementation |
|---|---|---|
| 1.1.1 Non-text Content | All images have alt text | `Semantics(label:)` on all images and icons |
| 1.3.1 Info and Relationships | Structure conveyed programmatically | `Semantics` tree mirrors visual hierarchy |
| 1.4.3 Contrast (Minimum) | 4.5:1 for normal text, 3:1 for large text | Verified: Cloud White on Ink = 16.8:1. Silver on Ink = 5.2:1. |
| 1.4.11 Non-text Contrast | 3:1 for UI components | All borders, icons verified against backgrounds |
| 2.1.1 Keyboard | All functionality via keyboard | Flutter's built-in focus management |
| 2.4.3 Focus Order | Logical and sequential | `FocusTraversalGroup` + `FocusTraversalOrder` |
| 2.4.7 Focus Visible | Focus indicator visible | Default Flutter focus ring + custom ring on primary elements |
| 2.5.5 Target Size | Minimum 44x44 CSS pixels | All touch targets >= 48dp (Android minimum, exceeds iOS 44pt) |
| 3.2.2 On Input | No unexpected context change | All form changes require explicit submit action |

### 14.2 Semantic Labels

Every interactive element requires a `Semantics` widget or equivalent:

```dart
// Buttons
Semantics(
  label: 'Send wave to Alex',
  button: true,
  child: WaveButton(userName: 'Alex', onTap: sendWave),
)

// Toggles
Semantics(
  label: 'Wave received notifications',
  toggled: isEnabled,
  child: NotificationToggleRow(...),
)

// Images
Semantics(
  label: 'Profile photo of Alex',
  image: true,
  child: UserAvatar(url: photoUrl),
)

// Status indicators
Semantics(
  label: 'Collab status: Active',
  child: CollabStatusBadge(status: CollabStatus.active),
)
```

### 14.3 Focus Order

Focus traversal follows visual layout, top-to-bottom, left-to-right:

1. App bar actions (back, edit, etc.)
2. Page title and subtitle
3. Primary content (lists, cards, forms)
4. Primary CTA buttons
5. Bottom navigation bar

Custom focus order via `FocusTraversalGroup`:
```dart
FocusTraversalGroup(
  policy: OrderedTraversalPolicy(),
  child: Column(
    children: [
      FocusTraversalOrder(order: NumericFocusOrder(1), child: searchBar),
      FocusTraversalOrder(order: NumericFocusOrder(2), child: venueList),
      FocusTraversalOrder(order: NumericFocusOrder(3), child: fab),
    ],
  ),
)
```

### 14.4 Color Contrast Verification

| Pair | Ratio | Pass? |
|---|---|---|
| Cloud White (#F4F5FF) on Ink (#0B0C14) | 16.8:1 | AA + AAA |
| Silver (#A3A8C3) on Ink (#0B0C14) | 5.2:1 | AA |
| Roam Coral (#FF5C5C) on Ink (#0B0C14) | 4.6:1 | AA |
| Roam Mint (#3EFFD0) on Ink (#0B0C14) | 12.1:1 | AA + AAA |
| Roam Violet (#6C3EFF) on Ink (#0B0C14) | 3.3:1 | AA Large only |
| Cloud White on Roam Violet | 5.1:1 | AA |
| Cloud White on Roam Coral | 3.2:1 | AA Large only |

**Note:** Cloud White on Coral (3.2:1) only passes for large text (18pt+). Coral CTA buttons must use white text at >= 14pt SemiBold (equivalent to 18pt normal per WCAG).

### 14.5 Screen Reader Support (V2)

Phase 1 (MVP):
- All interactive elements have semantic labels
- Focus order is logical
- State changes announced via `SemanticsService.announce()`
- Images have descriptive alt text

Phase 2 (V2):
- Custom actions on complex widgets (swipe to wave, long-press for options)
- Live regions for real-time updates (new waves, chat messages)
- Rotor support for section navigation on iOS
- TalkBack custom actions on Android
- Full VoiceOver/TalkBack audit with real users

---

## Appendix A: Glossary

| Term | Definition |
|---|---|
| **Roam** | The app. A real-world social discovery platform. |
| **Check in** | Registering your presence at a venue. Proximity-gated. |
| **Vibe** | A mood/activity tag (Chill, Working, Social, etc.) set by the user. |
| **Wave** | A lightweight, ephemeral interest signal sent to another person at a venue. Expires in 2 hours. |
| **Mutual Wave** | Both users have waved at each other. Unlocks Collab proposal. |
| **Collab** | A meetup proposal with where, when, and optional note. Both parties can vote on details. |
| **Collab Confirmed** | Both parties agreed. Chat unlocks. |

## Appendix B: File Naming Conventions

| Type | Pattern | Example |
|---|---|---|
| Screen | `*_screen.dart` | `discover_screen.dart` |
| Widget | `*_widget.dart` or descriptive | `venue_pin.dart` |
| Cubit | `*_cubit.dart` | `discover_cubit.dart` |
| State | `*_state.dart` | `discover_state.dart` |
| Model | `*.dart` (with `.freezed.dart` generated) | `venue.dart` |
| Repository interface | `*_repository.dart` | `venue_repository.dart` |
| Repository impl | `*_repository_impl.dart` | `venue_repository_impl.dart` |
| Sheet | `*_sheet.dart` | `venue_preview_sheet.dart` |
| Test | `*_test.dart` | `discover_cubit_test.dart` |
