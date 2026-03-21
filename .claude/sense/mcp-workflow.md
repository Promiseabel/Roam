# MCP Flutter Inspector Workflow

## Run Command

```bash
flutter run --debug --dart-define=ENABLE_MCP_TOOLS=true --dart-define=PLACES_API_KEY=AIzaSyBDDnOAvyYy4dtgMwqFeb-BTAw8RGgeBU0 --host-vmservice-port=8182 --dds-port=8181 --disable-service-auth-codes -d iPhone -v > flutter_logs.txt 2>&1
```

## MCP Debug Tools

| Tool | What it does |
|---|---|
| `navigate_to_route` | Navigate to any GoRouter path (e.g. `/discover`, `/waves`, `/profile`) |
| `list_routes` | List all available routes in the app |
| `tap_widget` | Tap a widget by its `ValueKey` string |
| `double_tap_widget` | Double tap a widget by `ValueKey` (two taps < 300ms) |
| `long_press_widget` | Long press a widget by its `ValueKey` string |
| `tap_coordinates` | Tap at raw (x, y) screen coords -- no ValueKey needed |
| `enter_text` | Type text into focused input (triggers `onChanged`) |
| `ime_action` | Send keyboard action: done, next, search, go, send |
| `scroll_widget` | Scroll/drag at a widget (by key) or screen center |
| `swipe_widget` | Swipe with fling velocity (left/right/up/down) |
| `drag_drop` | Drag from one widget to another (or to x/y coords) |
| `pinch_zoom` | Two-finger pinch zoom (scale 0.5-3.0) |
| `wait_for_widget` | Check if a widget with a given `ValueKey` is present |
| `get_screenshots` | Take a screenshot of the current screen (built-in) |
| `hot_reload_flutter` | Hot reload after code changes (built-in) |
| `get_app_errors` | Get recent runtime errors (built-in) |

## Widget ValueKeys for Automation

| Key | Widget | Screen |
|---|---|---|
| `phone_input` | Phone number text field | Onboarding: Phone Auth |
| `otp_input` | OTP code input | Onboarding: OTP Verify |
| `name_input` | First name text field | Onboarding: Name+Photo |
| `photo_picker` | Profile photo picker | Onboarding: Name+Photo |
| `vibe_grid` | Vibe selection grid | Onboarding: Vibe Selection |
| `onboarding_continue` | Continue/Next button | Onboarding (all steps) |
| `search_bar` | Venue/event search field | Discover |
| `map_view` | Google Map widget | Discover |
| `create_event_fab` | FAB (calendar icon) | Discover |
| `check_in_button` | Check In Here CTA | Venue Preview Sheet |
| `vibe_picker` | Vibe selection chips | Venue Detail |
| `wave_button` | Wave button on user row | Venue Detail |
| `plan_something_cta` | Plan Something CTA | Chat (inactive collab) |
| `collab_where_input` | Where field | Collab Propose |
| `collab_when_date` | Date picker | Collab Propose |
| `collab_when_time` | Time picker | Collab Propose |
| `collab_note_input` | Note text field | Collab Propose |
| `send_collab` | Send Collab button | Collab Propose |
| `confirm_collab` | Confirm button | Collab Incoming |
| `chat_input` | Message text field | Chat |
| `chat_send` | Send message button | Chat |
| `edit_profile_button` | Edit Profile button | Profile |
| `bottom_nav` | Bottom navigation bar | All main screens |

## Visual Iteration Loop -- THIS IS YOUR EYES

Screenshots are how you **see** the actual app. Never ship UI changes without visual verification.

**Full iteration workflow:**
1. `list_routes` -- discover available screens
2. `navigate_to_route` -- go to the target screen
3. `get_screenshots` -- see the current state (save to `.claude/sense/screenshots/`)
4. Make code changes
5. `hot_reload_flutter` -- apply changes
6. `get_screenshots` -- verify the result
7. Compare before/after -- iterate until the UI matches brand guidelines
8. Repeat for every screen

**Screenshot every screen you change.** Navigate to it, screenshot before, make changes, hot reload, screenshot after. This is non-negotiable for UI work.

**Interaction example:**
```
1. navigate_to_route -> go to /discover
2. get_screenshots -> see map with venue pins
3. tap_coordinates (on a venue pin) -> open venue preview sheet
4. tap_widget (key: "check_in_button") -> check in
5. tap_widget (key: "vibe_picker") -> select a vibe
6. tap_widget (key: "wave_button") -> wave at someone
7. get_screenshots -> verify wave sent state
```

**Key routes for full-app review:**
```
/auth, /onboarding, /discover, /waves, /collabs, /profile, /profile/edit, /profile/privacy
```
