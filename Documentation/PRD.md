# Roam -- Product Requirements Document

| Field | Value |
|---|---|
| **Document Version** | 1.0 |
| **Status** | Draft |
| **Author** | Roam Product Team |
| **Date** | 2026-03-18 |
| **Last Updated** | 2026-03-18 |
| **Stakeholders** | Product, Engineering, Design, QA |
| **Platform** | iOS + Android (Flutter) |
| **Backend** | Firebase (Firestore, Auth, FCM, Storage) |

---

## Table of Contents

1. [Product Vision and Strategy](#1-product-vision-and-strategy)
2. [User Personas](#2-user-personas)
3. [Information Architecture](#3-information-architecture)
4. [Feature Specifications](#4-feature-specifications)
5. [User Flows](#5-user-flows)
6. [Non-Functional Requirements](#6-non-functional-requirements)
7. [Success Metrics and KPIs](#7-success-metrics-and-kpis)
8. [Open Questions and Decisions](#8-open-questions-and-decisions)
9. [Release Scope](#9-release-scope)
10. [Glossary](#10-glossary)

---

## 1. Product Vision and Strategy

### 1.1 Mission

Make real-world social connection effortless by helping people discover and meet others who are physically nearby right now.

### 1.2 Vision

Roam is the bridge between being alone in a crowded place and having someone to talk to. It turns shared physical spaces -- cafes, bars, parks, co-working spots -- into opportunities for genuine human connection, without the pressure of dating apps or the awkwardness of cold approaches.

### 1.3 Tagline

**"For all the people within reach."**

### 1.4 Target Market

**Primary:** Young adults aged 18--32 experiencing social drift -- post-college graduates, recent relocators, remote workers, and anyone who has moved to a new city and lost their built-in social infrastructure.

**Secondary:** Regulars at local venues who want to meet new people with shared interests in their usual spots.

**Market Context:**
- Dating apps dominate digital-to-physical connection but are romance-gated
- Social media connects people digitally but rarely produces real-world meetups
- No mainstream app exists for platonic, low-pressure, proximity-based social discovery

### 1.5 Competitive Positioning

| Competitor | Roam Differentiator |
|---|---|
| Bumble BFF | Roam is proximity-first, not swipe-first. You connect with people who are *already near you*, not people somewhere in your city. |
| Meetup | Roam is spontaneous. No RSVPs, no scheduled groups. Check in and see who is around right now. |
| Happn | Roam requires active check-in (no passive tracking). Connection is intentional, not accidental. |
| Instagram / Twitter | Roam produces real-world meetups, not followers. |

### 1.6 Core Design Principles

1. **Proximity is the product.** Every interaction requires physical co-location. No remote browsing of distant users.
2. **Low stakes, high signal.** Waves are cheap to send, free to ignore. Mutual waves prove intent before anything else unlocks.
3. **Privacy by default.** No exact location shared. No background tracking. First name only. Visible only when checked in.
4. **Ephemeral over permanent.** Waves expire. Check-ins end. The app reflects *right now*, not a permanent social graph.
5. **Meet, don't match.** Roam is not a dating app. Vibes replace bios. Collabs replace dates.

---

## 2. User Personas

### 2.1 Maya the Relocator

| Attribute | Detail |
|---|---|
| **Age** | 25 |
| **Context** | Moved to a new city 3 months ago for work. Knows coworkers but has no social circle outside the office. |
| **Behavior** | Works from cafes 3--4 days a week. Goes to the same few spots. Wishes she could meet people but finds it awkward to approach strangers. |
| **Frustration** | "I'm surrounded by people every day but I don't know any of them." |
| **Goal** | Find one or two people to grab coffee or lunch with regularly. |

**Jobs to Be Done:**
- When I'm working alone at a cafe, I want to know if anyone nearby is also open to meeting, so I can make a connection without the awkwardness of a cold approach.
- When I check in somewhere, I want to signal my vibe (Working, Chill, Open to meet), so only compatible people reach out.
- When someone waves at me, I want to see their vibe and name before deciding whether to wave back, so I feel in control.

### 2.2 Alex the Regular

| Attribute | Detail |
|---|---|
| **Age** | 28 |
| **Context** | Has lived in the city for years. Has a friend group but it's shrinking as people move away or couple up. |
| **Behavior** | Goes to the same bar and gym regularly. Recognizes faces but never talks to anyone new. |
| **Frustration** | "My social circle is getting smaller and I don't know how to grow it as an adult." |
| **Goal** | Meet new people at places he already goes, without it feeling forced. |

**Jobs to Be Done:**
- When I'm at my usual spot, I want to see who else is checked in and what their vibe is, so I can find someone worth waving at.
- When I get a mutual wave, I want chat to open immediately, so I can start talking without friction.
- When I want to meet up later, I want to plan something with where, when, and a note, so we can coordinate.

### 2.3 Jordan the Event Organizer

| Attribute | Detail |
|---|---|
| **Age** | 23 |
| **Context** | Naturally social. Loves bringing people together. Organizes informal hangouts at venues -- study sessions, jam sessions, casual meetups. |
| **Behavior** | Already creates events on Instagram stories but has no way to make them discoverable to strangers nearby. |
| **Frustration** | "I want to invite people I don't know yet. Instagram only reaches people who already follow me." |
| **Goal** | Create events that nearby strangers can discover and join spontaneously. |

**Jobs to Be Done:**
- When I'm at a venue, I want to create a quick event (name, vibe, duration), so nearby people can discover it on the map and join.
- When people join my event, I want to see who's there and wave at them, so connections happen naturally.
- When my event is at a venue, I want the event pin to merge with the venue pin on the map, so it doesn't clutter the view.

---

## 3. Information Architecture

### 3.1 Navigation Structure

Roam uses a bottom tab bar with four tabs:

```
[Discover]    [Waves]    [Collabs]    [Profile]
   Map         List        List        Settings
```

| Tab | Icon | Purpose | Badge |
|---|---|---|---|
| **Discover** | Compass/sparkle | Map with venue and event pins. Entry point for check-in. | None |
| **Waves** | Eye | List of incoming and sent waves, grouped by status. | Count of unread incoming waves |
| **Collabs** | People group | List of all collabs (Now, Planned, Recent, Past). Entry point for chat. | Count of active spontaneous + pending planned collabs |
| **Profile** | Person | User profile, preferences (notifications, privacy, blocked users), account. | None |

### 3.2 Screen Inventory

| # | Screen | Parent Tab | Access |
|---|---|---|---|
| 1 | Discover Map | Discover | Default landing screen |
| 2 | Venue Bottom Sheet | Discover | Tap venue pin on map |
| 3 | Venue Detail | Discover | Tap "Check in here" or tap venue name on sheet |
| 4 | Event Create Sheet | Discover | Tap FAB (floating action button) on map |
| 5 | Wave Sent Confirmation | Waves | After tapping "Wave" on venue detail |
| 6 | Mutual Wave Screen | Waves | When both users have waved |
| 7 | Plan Something | Collabs | Tap "Plan something" from spontaneous collab chat or mutual wave |
| 8 | Collab Request (Incoming) | Collabs | Tap incoming collab notification |
| 9 | Collab Confirmed | Collabs | After both parties confirm collab |
| 10 | Collab Chat | Collabs | Tap "Open" on confirmed collab |
| 11 | Waves List | Waves | Waves tab |
| 12 | Collabs List | Collabs | Collabs tab |
| 13 | Profile | Profile | Profile tab |
| 14 | Edit Profile | Profile | Tap "Edit profile" on profile screen |
| 15 | Notifications Settings | Profile | Tap "Notifications" on profile |
| 16 | Privacy Settings | Profile | Tap "Privacy" on profile |
| 17 | Blocked Users | Profile | Tap "Blocked users" on profile |

### 3.3 Primary Navigation Flows

```
Discover Map
  |-- Tap venue pin --> Venue Bottom Sheet
  |     |-- "Check in here" --> Venue Detail (checked in)
  |     |-- "Join this event" --> Venue Detail (event joined)
  |     |-- "Too far to check in" --> (disabled, shows distance message)
  |-- Tap FAB --> Event Create Sheet
  |-- Search bar --> Search results overlay

Venue Detail (checked in)
  |-- Select vibe chip --> Vibe set
  |-- Tap "Wave" on person --> Wave Sent Confirmation
  |     |-- Mutual wave detected --> Mutual Wave Screen
  |           |-- Auto-navigates to Spontaneous Collab Chat

Waves List
  |-- Incoming section
  |     |-- Mutual wave card --> Mutual Wave Screen
  |     |-- Pending wave card --> Wave detail (wave back option)
  |-- Sent section
        |-- Waiting card --> (no action, shows timer)

Collabs List
  |-- Now section --> Spontaneous collab chat (active)
  |-- Planned section --> Collab detail (chat, call, video)
  |-- Recent section --> Spontaneous collab chat (read-only) + "Plan something" CTA
  |-- Past section --> Collab detail (read-only)

Profile
  |-- "Edit profile" --> Edit Profile
  |-- "Notifications" --> Notification Settings
  |-- "Privacy" --> Privacy Settings
  |-- "Blocked users" --> Blocked Users List
  |-- "Log out" --> Authentication flow
```

---

## 4. Feature Specifications

### 4.1 Discover Map

**Purpose:** The home screen. Shows a Google Map with venue and event pins, letting users explore nearby activity and find places to check in.

#### User Stories

- As a user, I want to see a map of nearby venues with people checked in, so I can find active spots.
- As a user, I want to see anonymous headcounts on venue pins, so I know how busy a place is without seeing who's there.
- As a user, I want to search for a specific venue or event, so I can navigate directly to it.
- As a user, I want to distinguish venue pins from event pins at a glance, so I can find what I'm looking for.

#### UI Specification

**Map View:**
- Full-screen Google Map, centered on user's current location on first load
- Standard map controls (zoom, pan, compass)
- Search bar at top: placeholder text "Find a venue or event..."
- Legend in top-left: Venue (dark dot) and Event (pink dot) indicators
- FAB in bottom-right corner for event creation (pink calendar icon)

**Venue Pins:**
- Display venue category icon (coffee cup, beer mug, pizza slice, music note, etc.)
- Show anonymous headcount badge (e.g., "4", "7", "5")
- Heat glow effect: pink radial glow behind pins with higher activity (7+ people)
- Event badge: small pink dot overlay on venue pins that have an active event

**Event Pins:**
- Pink-colored pins (distinct from venue pins)
- Merge with venue pin when event is at a venue -- single pin with event badge

**Pin Interaction:**
- Tap any pin to open the Venue Bottom Sheet

#### Acceptance Criteria

```
GIVEN the user opens the Discover tab
WHEN the map loads
THEN the map centers on the user's current location
  AND venue pins appear within the visible map area
  AND each pin shows the venue category icon and anonymous headcount
  AND the map loads within 1.5 seconds

GIVEN a venue has 7 or more people checked in
WHEN the venue pin renders
THEN a pink heat glow effect appears behind the pin

GIVEN a venue has an active event
WHEN the venue pin renders
THEN a small pink event badge appears on the pin

GIVEN the user taps the search bar
WHEN the user types a query
THEN matching venues and events appear in a dropdown overlay
  AND tapping a result centers the map on that location and opens its bottom sheet

GIVEN the user taps the FAB button
WHEN the event create sheet opens
THEN the user can create a new event (see Section 4.5)
```

#### Error States

| State | Behavior |
|---|---|
| Location permission denied | Show prompt explaining why location is needed. Map loads at city-level zoom. Disable check-in functionality. |
| No venues in visible area | Show empty map. No pins rendered. No error message needed (user can zoom out or pan). |
| Network error on map load | Show cached map tiles if available. Show inline banner: "Couldn't load nearby venues. Pull to retry." |
| Google Maps API failure | Show fallback static map image with message: "Map unavailable. Try again later." |

---

### 4.2 Venue Check-In

**Purpose:** Gate all social features behind physical presence. Checking in to a venue makes the user visible to others at that venue and unlocks the ability to wave.

#### User Stories

- As a user, I want to check in to a venue I'm physically at, so I become visible to others here.
- As a user, I want to be prevented from checking in to a venue I'm not near, so the app stays honest.
- As a user, I want my previous check-in to end automatically when I check in somewhere new, so I don't appear at two places.

#### UI Specification

**Venue Bottom Sheet (within proximity):**
- Venue name, open/closed status, neighborhood, distance
- Anonymous headcount: "[icon] X people checked in"
- Active event card (if applicable) with "Join this event" button
- Primary CTA: "Check in here" (orange gradient button, full-width)

**Venue Bottom Sheet (outside proximity):**
- Same venue info and headcount
- Lock icon with message: "You need to be within proximity to check in"
- Disabled CTA: "Too far to check in" (faded, non-interactive)

**Post-Check-In:**
- Navigate to Venue Detail screen
- "Checked in" badge appears in top-right corner (green badge)
- Vibe picker becomes active
- People list becomes visible with Wave buttons

#### Business Rules

| Rule | Detail |
|---|---|
| Proximity gate | Check-in requires the user to be within the Google Places footprint polygon of the venue. If no polygon data is available, fall back to a 100m radius from the venue's coordinate center. |
| Single active check-in | A user can have exactly one active check-in at any time. Checking in to a new venue automatically ends the previous check-in. |
| Auto-checkout | No automatic time-based checkout in V1. The user remains checked in until they explicitly check out, check in elsewhere, or the app performs a periodic proximity re-validation (see Section 4.2.1). |
| Check-in propagation | Other users at the venue see the new check-in within 3 seconds. |
| Checkout behavior | Checking out immediately removes the user from the venue's people list. Any pending (non-mutual) waves sent by this user at this venue expire immediately. |

#### 4.2.1 Proximity Re-Validation

To prevent stale check-ins (user leaves without checking out):

- The app performs a background proximity check every 15 minutes while checked in.
- If the user is outside the venue footprint for two consecutive checks (30 minutes), the app auto-checks them out and sends a local notification: "You've been checked out of [Venue] since you left the area."
- This check uses significant-change location monitoring, not continuous GPS tracking.

#### Acceptance Criteria

```
GIVEN the user is within the venue's Google Places footprint
WHEN the user taps "Check in here"
THEN the user is checked in within 1 second
  AND the Venue Detail screen loads with the "Checked in" badge
  AND the vibe picker and people list are visible
  AND other users at the venue see the new check-in within 3 seconds

GIVEN the user is outside the venue's Google Places footprint
WHEN the user views the venue bottom sheet
THEN the CTA reads "Too far to check in" and is disabled
  AND a lock icon with proximity message is shown

GIVEN the user is checked in at Venue A
WHEN the user checks in at Venue B
THEN the check-in at Venue A ends immediately
  AND the user is removed from Venue A's people list
  AND pending outgoing waves at Venue A expire immediately

GIVEN the user has been outside the venue footprint for 30 minutes
WHEN the periodic proximity check fires
THEN the user is auto-checked out
  AND a local notification informs them
```

#### Edge Cases

| Scenario | Resolution |
|---|---|
| User is on the boundary of the footprint | Use a 10m buffer zone. If within buffer, allow check-in. |
| Venue has no Google Places footprint data | Fall back to 100m radius from venue coordinate center. |
| User's location services are imprecise (urban canyons, indoors) | Accept location accuracy up to 65m. If accuracy exceeds 65m, show: "Your location is imprecise. Move closer or check your GPS settings." |
| Two venues overlap geographically | User can check in to either. No conflict resolution needed; the check-in is explicit. |
| App is force-closed while checked in | Check-in persists. Next app open triggers a proximity re-validation. |

---

### 4.3 Venue Detail

**Purpose:** The social hub for a venue. Shows who's here, what vibe they're on, and lets users wave at others.

#### User Stories

- As a checked-in user, I want to set my vibe so others know my current mood and intent.
- As a checked-in user, I want to see a list of other people checked in with their vibes, so I can decide who to wave at.
- As a checked-in user, I want to wave at someone, so I can express interest in connecting.

#### UI Specification

**Screen Layout (top to bottom):**
1. **Hero image** -- venue photo (from Google Places or uploaded)
2. **"Checked in" badge** -- top-right, green
3. **Venue info** -- name, open/closed, neighborhood, distance
4. **Active event card** (if applicable) -- event name, creator, joined count, time remaining
5. **Vibe picker** -- "YOUR VIBE RIGHT NOW" label, chip grid
6. **People list** -- "X PEOPLE HERE" header, list of user cards

**Vibe Picker:**

| Vibe | Icon | Description |
|---|---|---|
| Chill | Coffee emoji | Relaxing, no specific agenda |
| Working | Laptop emoji | Focused, but open to brief interaction |
| Reading | Book emoji | Quiet activity |
| Listening | Music emoji | Enjoying music or a podcast |
| Social | Speech bubble emoji | Actively looking to chat |
| Open to meet | Sparkles emoji | Explicitly open to meeting new people |

- Single-select: only one vibe active at a time
- Tapping a selected vibe deselects it (no vibe set)
- Vibe selection persists for the duration of the check-in
- Vibe is visible to all other checked-in users at the same venue

**People List:**
- Each card shows: profile photo (circle), first name, vibe chip, time since check-in
- "Wave" button on the right side of each card (orange outline)
- Users who have already been waved at show "Waved" (disabled) instead
- The current user does not appear in the list
- Sorted by most recent check-in first

#### Acceptance Criteria

```
GIVEN the user is checked in to a venue
WHEN the Venue Detail screen loads
THEN the hero image, venue info, vibe picker, and people list are visible
  AND the vibe picker shows all 6 vibe options, none selected by default

GIVEN the user taps a vibe chip
WHEN the chip is selected
THEN the chip highlights (color fill)
  AND the user's vibe updates for other users within 2 seconds
  AND tapping the same chip again deselects it

GIVEN the user taps "Wave" next to another user's name
WHEN the wave is sent
THEN the button changes to "Waved" (disabled)
  AND the user navigates to the Wave Sent Confirmation screen
  AND the recipient receives a push notification within 500ms (if enabled)

GIVEN another user checks in to the same venue
WHEN the people list updates
THEN the new user appears at the top of the list within 3 seconds

GIVEN a user checks out of the venue
WHEN the people list updates
THEN that user is removed from the list immediately
```

#### Error States

| State | Behavior |
|---|---|
| No other people checked in | Show empty state: "No one else here yet. You're the first! Others will see you when they check in." |
| Venue photo unavailable | Show gradient placeholder matching venue category color. |
| Vibe update fails (network) | Revert chip selection. Show brief toast: "Couldn't update vibe. Try again." |

---

### 4.4 Wave System

**Purpose:** The core interaction primitive. A wave is a low-stakes, ephemeral signal of interest. Mutual waves unlock the ability to propose a Collab.

#### User Stories

- As a checked-in user, I want to wave at someone at my venue, so I can signal interest without commitment.
- As a user who received a wave, I want to wave back to create a mutual wave, so we can propose a Collab.
- As a user, I want waves to expire after 2 hours, so stale signals don't linger.
- As a user, I want to filter who can wave at me by vibe, so I only get waves from compatible people.

#### Wave Lifecycle

```
[User A waves at User B] --> Wave status: SENT (A's view) / RECEIVED (B's view)
         |
         |--> B does NOT wave back within 2 hours --> Wave status: EXPIRED
         |
         |--> B waves back --> Wave status: MUTUAL
                   |
                   |--> System auto-creates Spontaneous Collab (status: ACTIVE)
                   |--> Chat opens immediately with welcome system message
                   |--> "Plan something for later" available as upgrade path
```

#### UI Specification

**Wave Sent Confirmation Screen:**
- Large waving hand animation (centered)
- Title: "Wave sent to [Name]!"
- Subtitle: "If [Name] waves back, you'll get the chance to Collab and plan something."
- Info cards:
  - "Expires in 2 hours -- waves are ephemeral"
  - "Mutual wave --> Chat opens instantly"
  - "Chat opens immediately on mutual wave"
- CTA: "Back to venue"

**Mutual Wave Screen:**
- Both user avatars with handshake emoji between them
- Title: "It's a mutual wave!"
- Subtitle: "You and [Name] both waved. Chat is now open!"
- Brief celebration animation (2s) then auto-navigates to the spontaneous collab chat screen

**Waves List (Waves Tab):**
- Header: "Waves" with waving hand emoji, subtitle "Incoming and sent"
- Two sections:
  - **Incoming**: cards for waves received and mutual waves
    - Mutual wave cards: green left border, "[Name] / [Venue] / mutual wave" + "Mutual -- Chat open" badge
    - Received wave cards: "[Name] / [Venue] / [distance]" + "Waved at you" badge
  - **Sent**: cards for outgoing waves
    - Waiting cards: "[Name] / [Venue] / [time]" + "Waiting for wave back" badge

#### Business Rules

| Rule | Detail |
|---|---|
| Proximity requirement | Both users must be checked in to the same venue at the time the wave is sent. |
| Wave TTL | Non-mutual waves expire 2 hours after creation. The expiry timer starts when the wave is sent, regardless of when (or if) the recipient sees it. |
| Mutual wave persistence | Once a wave becomes mutual, a spontaneous Collab is auto-created. The mutual wave does not expire. |
| One wave per pair per venue | A user can send only one wave to a specific user at a specific venue. If the wave expires, the user can send a new wave (if both are still checked in). |
| Vibe filter gating | If the recipient has "Vibe match only" privacy enabled, the sender must have a vibe that is in the recipient's allowed vibes list. If the sender's vibe does not match, the "Wave" button is hidden for that person. |
| Wave on checkout | If User A sends a wave to User B, and User A checks out before the wave becomes mutual, the wave expires immediately. If the wave is already mutual, it persists. |
| Notification | Wave received triggers a push notification to the recipient (if enabled). |

#### Acceptance Criteria

```
GIVEN User A is checked in to Venue X
  AND User B is checked in to Venue X
WHEN User A taps "Wave" on User B's card
THEN a wave record is created with status SENT
  AND User A sees the Wave Sent Confirmation screen
  AND User B receives a push notification within 500ms
  AND the wave appears in User B's Waves list under "Incoming"
  AND the wave appears in User A's Waves list under "Sent"

GIVEN User A has waved at User B (status: SENT)
WHEN User B waves back at User A
THEN the wave status changes to MUTUAL
  AND a spontaneous Collab is auto-created with status ACTIVE
  AND both users are auto-navigated to the chat screen
  AND a system_welcome message appears in chat
  AND both users receive a push notification: "It's a mutual wave with [Name]!"

GIVEN a wave was sent 2 hours ago
  AND the wave is NOT mutual
WHEN the TTL expires
THEN the wave status changes to EXPIRED
  AND the wave is removed from both users' Waves lists
  AND no notification is sent for expiry

GIVEN User B has "Vibe match only" privacy enabled
  AND User B's allowed vibes include "Working" and "Chill"
  AND User A's current vibe is "Social"
WHEN User A views the people list at the same venue
THEN the "Wave" button is NOT shown next to User B's name

GIVEN User A has waved at User B (status: SENT)
WHEN User A checks out of the venue
THEN the wave expires immediately
  AND is removed from both users' Waves lists
```

#### Edge Cases

| Scenario | Resolution |
|---|---|
| User A waves at User B, then User B changes their vibe to one that doesn't match User A's privacy filter | The existing wave remains valid. Vibe filtering only applies at the moment of sending. |
| Both users wave at each other simultaneously | The system detects the pair and creates a single mutual wave. No duplicate wave records. |
| User waves at someone, then blocks them | The wave is immediately deleted. |
| User receives a wave from a blocked user | The wave is silently discarded. Neither user is notified. |

#### Empty States

| Context | Message |
|---|---|
| Waves list -- no waves | "No waves yet. Check in to a venue and wave at someone you'd like to meet." |
| Waves list -- all expired | "All your waves have expired. Check in and send new ones!" |

---

### 4.5 Events

**Purpose:** Let users create informal, spontaneous events at or near venues that others can discover on the map and join.

#### User Stories

- As a checked-in user, I want to create an event at my venue, so nearby people can discover it and join.
- As a user, I want to create an open-location event with a custom radius, so I can host things in parks or open spaces.
- As a user, I want to join an event at a venue, so I can participate in what's happening there.
- As a user, I want events to auto-expire after their duration, so the map stays current.

#### UI Specification

**Event Create Sheet (Bottom Sheet via FAB):**
- Title: "Create an Event" with party emoji
- Subtitle: "Drop a pin others can join"
- Fields:
  - **Event Name**: text input, 32 character max, placeholder "e.g. Rooftop hang"
  - **Vibe**: chip selector -- Social, Chill, Active, Music, Study (single select, required)
  - **Duration**: chip selector -- 30m, 1h, 2h, 4h (single select, required)
  - **At a Venue?**: toggle -- "Yes, at a venue" (default) or "No, open location"
    - If "Yes, at a venue": shows note "Radius inherited from venue footprint via Google Places"
    - If "No, open location": shows radius slider (25m--500m)
  - **Who Can See It?**: toggle -- "Public" (default) or "Link only"
- CTA: "Create Event -->" (pink gradient, full-width)

**Event on Map:**
- At-venue events: merge with venue pin, add pink event badge
- Open-location events: standalone pink event pin at creator's current location

**Event on Venue Bottom Sheet:**
- "HAPPENING NOW" section with event card
- Card shows: event icon, event name, creator name, time remaining, joined count
- "Join this event" button (pink)

**Event on Venue Detail:**
- Event banner card below venue info (same content as bottom sheet card)
- Joining an event also checks the user in to the venue (if at-venue event)

#### Business Rules

| Rule | Detail |
|---|---|
| Creation requirement | User must be checked in to a venue to create an at-venue event. Open-location events can be created from anywhere. |
| Name length | 32 characters maximum. |
| Duration options | 30 minutes, 1 hour, 2 hours, 4 hours. No custom duration. |
| Auto-expiry | Event automatically ends when its duration elapses. The event pin is removed from the map. Users who joined are NOT auto-checked out of the venue. |
| Pin merging | At-venue events merge with the venue pin on the map. The venue pin gains a pink event badge. Tapping shows both venue info and event info. |
| Radius (open location) | Slider from 25m to 500m in 25m increments. Determines the geographic area shown on the map and the check-in proximity gate. |
| Visibility | Public events appear on the map for all users. Link-only events are only accessible via a shared link (deep link). |
| One active event per user | A user can have one active (created) event at a time. |
| Joining | Joining an at-venue event also checks the user in to the venue (if not already). Joining an open-location event checks the user in to the event's geographic area. |
| Creator permissions | The event creator can see joined users and wave at them. No special moderation tools in V1. |

#### Acceptance Criteria

```
GIVEN the user taps the FAB on the Discover Map
WHEN the Event Create Sheet appears
THEN all fields (name, vibe, duration, location type, visibility) are visible
  AND the "Create Event" button is disabled until name, vibe, and duration are set

GIVEN the user fills in all required fields and taps "Create Event"
WHEN the event is created
THEN the event pin appears on the map within 2 seconds
  AND the user is checked in to the venue (if at-venue)
  AND the event appears in the venue's bottom sheet under "HAPPENING NOW"

GIVEN an at-venue event exists
WHEN a user views the venue on the map
THEN the venue pin shows a pink event badge
  AND tapping the pin shows both venue info and event info

GIVEN an event's duration has elapsed
WHEN the auto-expiry triggers
THEN the event is removed from the map
  AND the event card is removed from the venue bottom sheet
  AND users who joined remain checked in at the venue

GIVEN a user creates a link-only event
WHEN another user searches or browses the map
THEN the event does NOT appear on the map or in search
  AND the event is ONLY accessible via the shared deep link

GIVEN the event name exceeds 32 characters
WHEN the user types in the name field
THEN input is truncated at 32 characters
  AND a character counter shows "32/32"
```

#### Error States

| State | Behavior |
|---|---|
| Event creation fails (network) | Show toast: "Couldn't create event. Check your connection and try again." Fields remain populated. |
| User tries to create a second event | Show alert: "You already have an active event. End it before creating a new one." |
| Open-location event but GPS unavailable | Disable "Create Event" button. Show: "Location required to create an open-location event." |

---

### 4.6 Collab System

**Purpose:** The connection layer between users. Spontaneous collabs auto-create on mutual wave with immediate chat. Planned collabs let users propose a specific meetup with Where, When, and Note.

#### User Stories

- As a user with a mutual wave, I want chat to open immediately, so I can start talking without friction.
- As a user in a spontaneous collab, I want to be notified when the connection is winding down, so I can decide to plan something.
- As a user with an inactive spontaneous collab, I want to propose a planned collab, so we can meet up later.
- As a user with a mutual wave, I want to propose a planned Collab with a place, time, and note, so we can plan to meet.
- As a user who received a Collab request, I want to accept each detail or suggest changes, so I have input on the plan.
- As a user with a confirmed Collab, I want to chat with my Collab partner, so we can coordinate logistics.
- As a user with a confirmed Collab, I want to call or video-call my partner, so we can connect in real time.

#### Collab Lifecycle

**Spontaneous Collab (auto-created on mutual wave):**

```
[Mutual Wave] --> Auto-create Collab (origin: spontaneous, status: ACTIVE)
       |
       |--> Chat opens immediately with system_welcome message
       |--> system_plan_nudge sent after 30 minutes
       |--> Wind-down triggers (check-out, approaching 2hr cap):
       |         |--> system_wind_down message sent
       |         |--> Status: INACTIVE (chat becomes read-only)
       |         |--> "Plan something for later" CTA available
       |
       |--> User taps "Plan something" --> Creates PLANNED Collab (parentCollabId links back)
       |--> 24 hours after inactive --> Status: COMPLETED
```

**Planned Collab (user-proposed):**

```
[Mutual Wave or Spontaneous Collab] --> Propose Collab --> Status: PENDING
       |
       |--> Recipient confirms all fields --> Status: CONFIRMED
       |         |--> Chat unlocked (or continues from spontaneous)
       |         |--> Collab time arrives --> Status: ACTIVE
       |         |--> Collab completed --> Status: COMPLETED
       |
       |--> Recipient taps "I can't make it" --> Status: DECLINED
       |
       |--> Recipient suggests different details --> Status: PENDING (counter-proposal)
```

#### UI Specification

**Plan Something Screen:**
- Header: "Plan Something" with subtitle "Propose a meetup for later"
- Partner card: avatar, name, "Mutual wave - [Venue]" context
- Fields:
  - **Where**: toggle -- "In person" (default) / "Virtual"
    - In person: text input, placeholder "e.g. Grounded Coffee, same spot"
    - Virtual: text input, placeholder "e.g. Zoom, FaceTime"
  - **When**: date picker + time picker (defaults to "Today" + nearest half hour)
  - **Note** (optional): text area, placeholder "Add a note for [Name]..."
- CTA: "Send Plan -->" (teal gradient)
- Can be launched from spontaneous collab chat via inline CTA, or from mutual wave context
- When launched from a spontaneous collab, venue is pre-filled from the spontaneous collab context

**Collab Request Screen (Incoming):**
- Note: Planned collabs only. Spontaneous collabs do not have an incoming request screen.
- Header: "Collab Request" with subtitle "[Name] wants to plan something with you"
- Partner card: both avatars overlapping, "[Name] x [Name]", venue, timestamp, "Pending" badge
- Detail cards for each field (Where, When, Note):
  - Each shows the proposed value
  - Each has two actions: "Works" (thumbs up) and "Suggest different"
- Bottom actions: "Confirm Collab" (teal) and "I can't make it" (outline)
- "Confirm Collab" is enabled only when all fields are accepted

**Collab Confirmed Screen:**
- Note: Planned collabs only. Spontaneous collabs skip this screen -- chat opens immediately on mutual wave.
- Handshake emoji animation
- Title: "Collab confirmed!"
- Subtitle: "Chat is now unlocked. See you at [time]."
- Detail summary: Where and When
- Action cards:
  - "Chat unlocked with [Name]" -- "Open -->" button
  - "Call [Name]" -- "Available anytime"
  - "Video meet" -- "Available anytime"

**Collabs List (Collabs Tab):**
- Header: "Collabs" with handshake emoji, subtitle "Your plans and meetups"
- Four sections:
  - **Now**: Active spontaneous collabs (green left border, "Now" badge, chat open)
  - **Planned**: Confirmed/active planned collabs (teal left border, "Planned" badge)
  - **Recent**: Inactive spontaneous collabs (amber left border, "Recent" badge, "Plan something" CTA)
  - **Past**: Completed/declined/cancelled collabs (grey styling, "Done"/"Declined" badge)

**Collab Chat Screen:**
- Chat header: partner avatar, name, collab status badge, "Collab" link to collab detail
- System message types:
  - **system_welcome**: "Hey! You and [Name] are both at [Venue]. Start chatting!" (Mint background)
  - **system_wind_down**: "Heads up -- this connection will become read-only soon. Plan something for later?" (Amber background)
  - **system_inactive**: "This connection is now read-only. You can still plan something for later." (Silver background)
  - **system_plan_nudge**: "Enjoying the conversation? Plan something for later -->" (Mint outline)
- Standard chat UI: message bubbles (grey for received, orange for sent), timestamps
- Footer: text input "Say something..." with send button
- Footer text variants:
  - Active spontaneous: "Chat opened by mutual wave"
  - Wind-down: "Connection winding down - Plan something?"
  - Inactive/read-only: "This connection is now read-only"
  - Active planned: "Chat unlocked by Collab - stays open"
- Wind-down state: show amber banner "Connection winding down", inline "Plan something for later" CTA
- Inactive state: input field disabled, footer changes to "This connection is now read-only", "Plan something for later" button prominent

#### Business Rules

| Rule | Detail |
|---|---|
| Prerequisite | A Collab can only exist between two users with a mutual wave. |
| Auto-creation | On mutual wave, a spontaneous collab is auto-created with status ACTIVE and origin 'spontaneous'. |
| Inactivation triggers | Spontaneous collab becomes INACTIVE when (a) either user checks out, (b) 2-hour time cap reached, or (c) either user explicitly ends the connection. |
| Wind-down | 10 minutes before inactivation trigger, a system_wind_down message is sent. |
| Plan upgrade | Users can create a planned collab from a spontaneous collab. The planned collab's parentCollabId references the spontaneous collab. |
| Proposal fields | Where (required), When (required), Note (optional). Planned collabs only. |
| Where types | "In person" (free text location) or "Virtual" (free text meeting link/app). |
| When constraints | Must be in the future. Minimum 15 minutes from now. Maximum 7 days from now. |
| Confirmation | Both "Where" and "When" must be accepted (voted "Works") by the recipient for a planned Collab to be confirmed. |
| Counter-proposal | If the recipient taps "Suggest different" on a field, they enter a new value. The original proposer then sees the counter-proposal and votes. |
| Chat unlock | Spontaneous collabs: chat opens immediately on creation. Planned collabs: chat opens when status is confirmed. Inactive collabs: chat is read-only. |
| Call and video | Available on active collabs (any origin) and confirmed planned collabs. |
| Status transitions (spontaneous) | Active --> Inactive (check-out, 2hr cap, or manual end) --> Completed (24hr after inactive). |
| Status transitions (planned) | Pending --> Confirmed (all fields accepted) --> Active (collab time arrives) --> Completed (24 hours after collab time, or manual "Mark as done"). |
| Decline | Tapping "I can't make it" sets status to Declined. The mutual wave remains; a new Collab can be proposed. Planned collabs only. |
| One active Collab per pair | Two users can have only one non-Completed Collab at a time per origin type. |

#### Acceptance Criteria

**Spontaneous Collab flow:**

```
GIVEN two users have a mutual wave
WHEN the wave becomes mutual
THEN a spontaneous Collab is auto-created with status ACTIVE and origin 'spontaneous'
  AND both users see the chat screen with a system_welcome message
  AND the Collab appears in the "Now" section of the Collabs list

GIVEN a spontaneous Collab is active
WHEN either user checks out of the venue
THEN a system_wind_down message is sent to the chat
  AND after a brief grace period, the Collab status changes to INACTIVE
  AND the chat becomes read-only
  AND a "Plan something for later" CTA appears

GIVEN a spontaneous Collab is active
WHEN 2 hours have elapsed since creation
THEN the Collab status transitions to INACTIVE
  AND a system_inactive message is sent to the chat
  AND the chat becomes read-only

GIVEN a spontaneous Collab is inactive
WHEN either user taps "Plan something for later"
THEN the Plan Something screen opens with context pre-filled
  AND the new planned Collab references the spontaneous Collab via parentCollabId
```

**Planned Collab flow:**

```
GIVEN two users have a mutual wave
WHEN User A taps "Plan Something"
THEN the Plan Something screen appears with User B's info
  AND the "Send Plan" button is disabled until Where and When are set

GIVEN User A sends a Collab proposal
WHEN User B opens the Collab Request
THEN User B sees the proposed Where, When, and Note
  AND each field has "Works" and "Suggest different" options
  AND "Confirm Collab" is disabled until Where and When are both accepted

GIVEN User B accepts all fields and taps "Confirm Collab"
WHEN the Collab is confirmed
THEN both users see the Collab Confirmed screen
  AND chat is unlocked between the two users
  AND call and video meet options become available
  AND both users receive a push notification

GIVEN a Collab is confirmed
WHEN either user opens the chat
THEN the system message shows the Collab details (venue, date, time)
  AND messages appear in real-time (< 1 second delivery)
  AND the chat persists even after the Collab moves to Completed status

GIVEN User B taps "Suggest different" on the When field
WHEN User B enters a new time
THEN User A receives a notification about the counter-proposal
  AND User A sees the updated field with "Works" / "Suggest different" options

GIVEN User B taps "I can't make it"
WHEN the Collab is declined
THEN the Collab status changes to DECLINED
  AND the mutual wave remains active
  AND User A can propose a new Collab

GIVEN a Collab's scheduled time has passed
WHEN 24 hours elapse after the scheduled time
THEN the Collab status automatically transitions to COMPLETED
  AND chat remains accessible but call/video are disabled
```

#### Edge Cases

| Scenario | Resolution |
|---|---|
| User proposes a planned Collab, then the mutual wave is somehow invalidated (e.g., block) | The pending Collab is automatically declined and removed. |
| Both users try to propose a planned Collab simultaneously | The first proposal (by server timestamp) is accepted. The second user sees the incoming Collab request instead of their proposal form. |
| Collab time is in the past by the time recipient opens it | Show warning: "This Collab's time has passed. You can suggest a new time." |
| User deletes their account while a Collab is active | The Collab is automatically set to Completed. The other user sees a system message: "This user is no longer on Roam." Chat history is preserved but the partner name shows as "Deleted user." |
| Both users check out simultaneously | Spontaneous collab becomes inactive immediately, no wind-down period. |
| User opens a spontaneous collab chat that has become inactive while they were away | Sees read-only chat with system_inactive message and "Plan something for later" CTA. |

#### Empty States

| Context | Message |
|---|---|
| Collabs list -- no collabs | "No Collabs yet. Wave at someone and start a conversation!" |
| Collabs list -- only past | "All Collabs are done. Check in and wave at someone new." |

---

### 4.7 Call and Video

**Purpose:** Let confirmed Collab partners communicate in real time via voice or video call.

#### User Stories

- As a user with a confirmed Collab, I want to call my partner, so we can coordinate before meeting.
- As a user with a confirmed Collab, I want to video call my partner, so I can have a face-to-face conversation before meeting in person.

#### UI Specification

- Access from the Collab Confirmed screen or the Collab detail in the Collabs list
- "Call [Name]" card with phone icon, subtitle "Available anytime"
- "Video meet" card with camera icon, subtitle "Available anytime"
- Standard call UI: in-app calling interface with mute, speaker, end call controls
- Standard video UI: in-app video with camera toggle, mute, end call controls

#### Business Rules

| Rule | Detail |
|---|---|
| Availability | Only on active collabs (any origin) and confirmed planned collabs. Disabled on pending, inactive, and completed. |
| Technology | WebRTC peer-to-peer connection, with TURN server fallback. |
| Ringing | Incoming call shows full-screen call UI with accept/decline. Push notification if app is backgrounded. |
| Duration limit | No limit in V1. |
| Simultaneous calls | A user can be in only one call at a time. |

#### Acceptance Criteria

```
GIVEN a Collab is in Confirmed or Active status
WHEN the user taps "Call [Name]"
THEN the calling interface opens
  AND the partner receives a push notification and in-app ring
  AND the call connects when the partner accepts

GIVEN a Collab is in Done status
WHEN the user views the Collab detail
THEN the Call and Video meet options are hidden or disabled

GIVEN the user is already in a call
WHEN they try to start another call
THEN show alert: "You're already in a call. End the current call first."
```

---

### 4.8 Profile

**Purpose:** Let users present themselves with minimal but expressive information and manage their preferences.

#### User Stories

- As a user, I want to set my profile photo and first name, so others can identify me.
- As a user, I want to choose a banner (gradient or photo), so my profile feels personal.
- As a user, I want to select up to 4 vibe chips, so others get a sense of my interests.
- As a user, I want to manage notifications, privacy, and blocked users from my profile.

#### UI Specification

**Profile Screen:**
- Banner image (gradient or uploaded photo) spanning full width at top
- "Edit banner" button (top-right overlay on banner)
- Profile photo (circle, overlapping banner bottom edge), edit icon overlay
- "Edit profile" button
- First name (large text)
- Vibe chips (up to 4, displayed as colored pills)
- Preferences section:
  - "Notifications" row with chevron
  - "Privacy" row with current setting summary (e.g., "Everyone") and chevron
  - "Blocked users" row with chevron
- Account section:
  - "Log out" row (red text)

**Edit Profile Screen:**
- Navigation: "Cancel" (left), "Edit Profile" title (center), "Save" (right, teal text)
- Profile photo with "Change profile photo" link
- **Banner** section: 6 gradient presets in a 3x2 grid + "Upload my own photo" option
- **First Name**: text input (pre-filled)
- **Your Vibes**: chip grid of all available vibes, up to 4 selectable
  - Available vibes: Building, Sprinting, Coffee, Open to meet, Music, Reading, Running, Foodie, Gaming, Creative
- CTA: "Save changes" (orange gradient, full-width)

#### Business Rules

| Rule | Detail |
|---|---|
| First name only | No last name field. First name required, 1--20 characters. |
| Profile photo | Required during onboarding. Single photo only. Cropped to circle. Max 5MB, JPEG/PNG. |
| Banner | Defaults to first gradient preset. User can choose from 6 gradient presets or upload a custom photo. Banner photo max 10MB, JPEG/PNG. |
| Vibe chips | Up to 4 selected at a time. These are profile-level vibes (interests/personality), distinct from venue-level vibes (current mood). |
| Profile vibes vs. venue vibes | Profile vibes appear on the profile screen and represent general interests. Venue vibes are set per check-in and represent current state. They use overlapping but not identical sets. |

#### Acceptance Criteria

```
GIVEN the user is on the Profile screen
WHEN they tap "Edit profile"
THEN the Edit Profile screen opens with current values pre-filled

GIVEN the user selects 4 vibe chips
WHEN they try to select a 5th
THEN the 5th chip does not select
  AND a brief toast shows: "Maximum 4 vibes"

GIVEN the user changes their first name and taps "Save changes"
WHEN the save completes
THEN the Profile screen reflects the new name immediately
  AND the name change propagates to other users' views within 5 seconds

GIVEN the user taps "Cancel" on Edit Profile with unsaved changes
WHEN the confirmation dialog appears
THEN the user can choose "Discard changes" or "Keep editing"

GIVEN the user uploads a banner photo larger than 10MB
WHEN the upload is attempted
THEN the upload is rejected with message: "Photo must be under 10MB"
```

---

### 4.9 Notifications

**Purpose:** Keep users informed of social activity without overwhelming them. Every notification type can be individually toggled.

#### User Stories

- As a user, I want to receive push notifications for waves, Collabs, and messages, so I don't miss connections.
- As a user, I want to control which notification types I receive, so I'm not overwhelmed.
- As a user, I want a master toggle to mute all notifications, so I can go quiet when needed.

#### UI Specification

**Notification Settings Screen:**
- Header: back arrow + "Notifications"
- Master toggle: "All notifications" with subtitle "Turn off to mute everything" (orange card)
- Grouped toggles:

| Group | Toggle | Description |
|---|---|---|
| **Waves** | Wave received | Someone waved at you |
| | Mutual wave | Someone waved back |
| **Collabs** | Collab request | Someone proposed a Collab |
| | Collab confirmed | Your Collab was accepted |
| | Collab reminder | 30 min before your meetup |
| **Chat** | New message | Message in a Collab chat |
| **Events** | Event starting soon | An event you joined starts within 15 min |

#### Business Rules

| Rule | Detail |
|---|---|
| Default state | All notifications ON by default. |
| Master toggle | Turning off master toggle mutes all push notifications. Turning it back on restores previous per-type settings. |
| Per-type toggles | Each of the 7 types can be individually toggled. |
| Delivery | Firebase Cloud Messaging (FCM) for both iOS and Android. |
| Collab reminder timing | Fires 30 minutes before the scheduled Collab time. |
| Event starting soon timing | Fires 15 minutes before the event start time (for events the user has joined). |
| Badge counts | Waves tab badge: unread incoming waves. Collabs tab badge: unread pending Collab requests. |

#### Acceptance Criteria

```
GIVEN all notifications are enabled
WHEN the user turns off the master toggle
THEN all push notifications stop
  AND individual toggles are visually dimmed but retain their positions
  AND turning the master toggle back on restores previous settings

GIVEN the user has "Wave received" disabled
WHEN another user waves at them
THEN no push notification is sent
  AND the wave still appears in the Waves list (no data loss, just no push)

GIVEN a Collab is scheduled for 3:00 PM
  AND "Collab reminder" is enabled
WHEN the time reaches 2:30 PM
THEN a push notification is sent: "Reminder: Collab with [Name] at [Venue] in 30 minutes"
```

---

### 4.10 Privacy

**Purpose:** Give users control over who can initiate contact with them, while maintaining the principle that checked-in users are visible to others at the same venue.

#### User Stories

- As a user, I want to control who can wave at me, so I only receive waves from people whose vibes match mine.
- As a user, I want to understand that I'm always visible when checked in, so there are no surprises.

#### UI Specification

**Privacy Settings Screen:**
- Header: back arrow + "Privacy"
- Section: "WHO CAN WAVE AT ME"
  - Explanatory text: "You're always visible when checked in. This controls who can actually send you a wave."
  - Radio options:
    - **Everyone** (default): "Anyone checked in nearby can wave at you"
    - **Vibe match only**: "Only people with specific vibes can wave"
  - If "Vibe match only" selected: "ALLOWED VIBES" section with selectable chip grid
    - Available vibes: Working, Reading, Chill, Social, Listening, Open to meet, Active, Festive
    - Selected vibes are highlighted (orange/pink border)
    - Explanatory text: "Only people whose current vibe matches one of your selections can wave at you. Everyone else sees you but the wave button is disabled for them."
- Section: "ABOUT YOUR VISIBILITY"
  - Static text: "You appear on the venue's people list only when checked in. Your first name and vibe are visible. Checking out removes you immediately."

#### Business Rules

| Rule | Detail |
|---|---|
| Default | "Everyone" -- no wave restrictions. |
| Vibe match logic | The sender's current venue vibe must match at least one of the recipient's allowed vibes. Profile vibes are NOT considered -- only the active venue vibe. |
| Visibility | Privacy settings do NOT affect visibility. All checked-in users appear on the people list regardless of privacy settings. Only the wave button is gated. |
| No stealth mode | There is no way to be checked in but invisible. Checking out is the only way to disappear. |

#### Acceptance Criteria

```
GIVEN the user sets privacy to "Vibe match only"
  AND selects "Working" and "Chill" as allowed vibes
WHEN another user with vibe "Social" views the people list
THEN the "Wave" button is NOT shown next to this user
  AND the user is still visible in the list (name, photo, vibe)

GIVEN the user sets privacy to "Everyone"
WHEN any checked-in user views the people list
THEN the "Wave" button is shown next to this user regardless of vibe

GIVEN the user changes privacy settings
WHEN the settings are saved
THEN the change takes effect immediately for all future wave attempts
  AND existing sent/received waves are NOT affected retroactively
```

---

## 5. User Flows

### 5.1 Discovery to Collab (Core Flow)

This is the primary user journey from opening the app to meeting someone.

```
1. User opens app
   --> Discover Map loads, centered on current location

2. User sees venue pins with headcounts
   --> Taps a pin with activity (e.g., "Grounded Coffee - 4")

3. Venue Bottom Sheet opens
   --> Shows venue info, headcount, active event (if any)
   --> User is within proximity?
       YES --> "Check in here" button is active
       NO  --> "Too far to check in" (disabled) -- END (user must travel)

4. User taps "Check in here"
   --> Check-in created, previous check-in (if any) ends
   --> Venue Detail screen loads with "Checked in" badge

5. User selects a vibe (e.g., "Chill")
   --> Vibe chip highlights, visible to others

6. User browses the people list
   --> Sees other checked-in users with names, vibes, duration
   --> Finds someone interesting (e.g., Alex - Chill - 34m)

7. User taps "Wave" next to Alex
   --> Wave Sent Confirmation screen
   --> Alex receives push notification
   --> Wave expires in 2 hours if not returned

8. Alex waves back
   --> Wave becomes MUTUAL
   --> Both users see Mutual Wave Screen (celebration, 2s)
   --> Spontaneous Collab auto-created (status: ACTIVE)
   --> Both auto-navigate to chat

9. Chat opens immediately
   --> system_welcome message: "Hey! You and Alex are both at Grounded Coffee. Start chatting!"
   --> Users chat in real-time
   --> After 30 min, system_plan_nudge: "Enjoying the conversation? Plan something for later -->"

10. (Optional) User taps "Plan something for later"
    --> Plan Something screen
    --> Sets Where (In person - "Grounded Coffee, same spot")
    --> Sets When (Tomorrow, 3:00 PM)
    --> Adds optional Note ("Let's grab another coffee!")
    --> Taps "Send Plan"

11. (If planned) Alex confirms the plan
    --> Reviews Where, When, Note
    --> Taps "Works" on each field
    --> Taps "Confirm Collab"
    --> Chat continues with planned collab context

12. Users coordinate and meet
    --> "Should I grab us a table?"
    --> Meet in person
```

**Error Paths:**
- Step 3: User not near venue --> must physically travel
- Step 7: Alex has "Vibe match only" and user's vibe doesn't match --> Wave button hidden, user must change vibe or find someone else
- Step 7: Wave expires after 2 hours --> user can wave again if both still checked in
- Step 10: User doesn't plan anything --> spontaneous collab becomes inactive on check-out or 2hr cap
- Step 11: Alex taps "I can't make it" --> planned Collab declined, mutual wave persists, user can propose again
- Step 11: Alex taps "Suggest different" on When --> counter-proposal flow

### 5.2 Event Creation and Joining

```
1. User is checked in to a venue (or is at any location for open events)
   --> Taps FAB on Discover Map

2. Event Create Sheet opens
   --> User fills in:
       - Name: "Morning Jam Session" (32 chars max)
       - Vibe: Music
       - Duration: 2h
       - At a venue: Yes (radius inherited from Google Places)
       - Visibility: Public

3. User taps "Create Event"
   --> Event created
   --> Event pin merges with venue pin (pink badge)
   --> Event appears under "HAPPENING NOW" on venue bottom sheet

4. Other user browses map, sees venue with event badge
   --> Taps pin, sees venue bottom sheet with event card
   --> Taps "Join this event"
   --> Auto-checked in to venue
   --> Venue Detail shows event banner + people list

5. Event duration elapses (2h)
   --> Event auto-expires
   --> Event pin and card removed
   --> Checked-in users remain at venue
```

**Error Paths:**
- Step 2: User tries to create a second active event --> blocked with alert
- Step 2: Event name exceeds 32 chars --> truncated
- Step 4: User is outside venue proximity --> "Join this event" checks proximity, shows "Too far" if outside
- Step 4: Link-only event --> not visible on map, only accessible via shared link

### 5.3 Profile Setup and Editing

```
1. User navigates to Profile tab
   --> Sees current profile: banner, photo, name, vibe chips

2. User taps "Edit profile"
   --> Edit Profile screen with pre-filled values

3. User makes changes:
   --> Changes banner to gradient preset #3
   --> Updates first name
   --> Selects 3 vibe chips (deselects one, selects a new one)

4. User taps "Save changes"
   --> Changes saved
   --> Returns to Profile screen with updated values

Alternative: User taps "Cancel"
   --> If unsaved changes exist, confirmation dialog appears
   --> "Discard changes" --> returns to Profile, changes lost
   --> "Keep editing" --> stays on Edit Profile
```

### 5.4 Notification Handling

```
1. User receives push notification: "Alex waved at you at Grounded Coffee"
   --> User taps notification
   --> App opens to Waves tab, Incoming section
   --> Alex's wave card is highlighted

2. User taps Alex's wave card
   --> Wave detail / wave back option
   --> User taps "Wave back"
   --> Mutual Wave Screen appears

3. User receives push: "Collab reminder: Meet Alex at Grounded Coffee in 30 min"
   --> User taps notification
   --> App opens to Collab detail (Confirmed status)
   --> Chat, Call, Video options available
```

---

## 6. Non-Functional Requirements

### 6.1 Performance

| Metric | Target | Measurement |
|---|---|---|
| Map load (cold start) | < 1.5 seconds | Time from tab tap to all visible pins rendered |
| Map load (warm) | < 500ms | Time from tab tap to pins rendered with cached tiles |
| Wave delivery | < 500ms | Time from sender tap to recipient push notification |
| Check-in propagation | < 3 seconds | Time from check-in to appearance in other users' people lists |
| Chat message delivery | < 1 second | Time from send to recipient display |
| Venue bottom sheet open | < 300ms | Time from pin tap to sheet fully rendered |
| Search results | < 500ms | Time from keystroke to results displayed |
| Profile save | < 1 second | Time from tap to confirmation |

### 6.2 Security

| Requirement | Implementation |
|---|---|
| Authentication | Phone number verification via Firebase Auth (SMS OTP). Required for account creation. |
| Data encryption | All data encrypted in transit (TLS 1.3). Firestore data encrypted at rest by Firebase. |
| API security | All Firestore operations secured via Security Rules. No direct database access from client without auth. |
| Session management | Firebase Auth token refresh. Session expires after 30 days of inactivity. |
| Input validation | All user inputs validated on both client and server (Firestore Security Rules). |
| Rate limiting | Wave sending: max 20 per hour per user. Check-in: max 10 per hour. Event creation: max 5 per day. |

### 6.3 Privacy

| Requirement | Detail |
|---|---|
| No exact location sharing | Users' lat/lng coordinates are never exposed to other users. Only the venue name and proximity status are shared. |
| No background tracking | The app does not continuously track location. Significant-change monitoring is used only for proximity re-validation of active check-ins. |
| Minimal PII | First name only. No last name, no email displayed, no phone number displayed. |
| Data deletion | Users can delete their account. All personal data (profile, check-ins, waves, messages) is soft-deleted immediately and hard-deleted within 30 days. |
| Blocking | Blocked users cannot see the blocker in people lists, cannot send waves, and existing interactions are removed. Blocking is not visible to the blocked user. |
| GDPR / CCPA | Data export available on request. Consent for notifications is explicit. No third-party data sharing without consent. |

### 6.4 Accessibility

| Requirement | Detail |
|---|---|
| Screen reader | All interactive elements have semantic labels. Map pins announce venue name and headcount. |
| Color contrast | All text meets WCAG 2.1 AA contrast ratios (4.5:1 for body text, 3:1 for large text). |
| Touch targets | Minimum 44x44pt for all interactive elements. |
| Motion | Animations respect OS-level "Reduce Motion" setting. |
| Text scaling | UI supports system font size up to 200% without layout breaking. |
| Alternative map interaction | Venue list view available as alternative to map (V2 -- see Section 9). |

### 6.5 Scalability

| Dimension | V1 Target | Scaling Strategy |
|---|---|---|
| Concurrent users per venue | Up to 100 | Firestore real-time listeners with query scoping |
| Total registered users | Up to 50,000 | Single Firestore project |
| Venues in database | Up to 100,000 | Google Places API on-demand, cached locally |
| Messages per Collab | Up to 1,000 | Firestore subcollection with pagination |
| Map pins rendered | Up to 200 visible | Clustering for dense areas, viewport-based loading |

### 6.6 Reliability

| Requirement | Target |
|---|---|
| App crash rate | < 1% of sessions |
| Uptime (Firebase) | 99.95% (Firebase SLA) |
| Offline behavior | Map shows cached tiles. Check-in queued and retried on reconnect. Chat messages queued locally. |
| Data consistency | Firestore transactions for wave mutual-detection and check-in uniqueness. |

---

## 7. Success Metrics and KPIs

### 7.1 North Star Metric

**Confirmed Collabs per Week** -- the number of Collabs that reach Confirmed status per week. This directly measures whether Roam produces real-world meetups.

### 7.2 V1 Launch KPIs (First 90 Days)

| Category | Metric | Target | Rationale |
|---|---|---|---|
| **Acquisition** | Registered users | 5,000 | Minimum viable user base for network effects |
| | Daily active users (DAU) | 500 | 10% DAU/MAU ratio |
| **Activation** | Users who complete first check-in | 60% of registered | Measures onboarding effectiveness |
| | Users who send first wave | 40% of checked-in users | Measures core loop entry |
| **Engagement** | Check-ins per active user per week | 3+ | Measures habit formation |
| | Waves sent per active user per week | 5+ | Measures social engagement |
| | Mutual wave rate | 30%+ of received waves | Measures signal quality |
| **Conversion** | Collabs proposed per mutual wave | 50%+ | Measures intent to meet |
| | Collab confirmation rate | 60%+ of proposed | Measures plan quality |
| **Retention** | Week 1 retention | 40%+ | Measures initial value delivery |
| | Week 4 retention | 20%+ | Measures sustained value |
| **Quality** | App crash rate | < 1% | Measures stability |
| | Average app rating | 4.0+ | Measures satisfaction |

### 7.3 Leading Indicators to Watch

- **Time from check-in to first wave:** if > 5 minutes, the people list or vibe system isn't compelling enough
- **Wave-to-mutual ratio by vibe:** identifies which vibes correlate with connection success
- **Collab completion rate (users who actually meet):** hard to measure in V1, but a post-Collab "Did you meet?" prompt is a V2 consideration
- **Venue density:** minimum 3 active venues per neighborhood for the app to feel alive

---

## 8. Open Questions and Decisions

The BRD identified several open questions. Below are proposed resolutions for V1.

### 8.1 Onboarding Flow

**Question:** What does the onboarding experience look like?

**Proposed Resolution:**

```
1. Welcome screen with tagline
2. Phone verification (SMS OTP via Firebase Auth)
3. First name entry (required)
4. Profile photo capture/upload (required)
5. Vibe selection (select up to 4, optional but encouraged)
6. Location permission request (required for core functionality)
7. Notification permission request (recommended)
8. Brief tutorial overlay (3 screens: Check in --> Wave --> Collab)
9. Drop into Discover Map
```

- Total onboarding: 5--7 taps to reach the map
- No email or password required
- No social login in V1 (phone only)
- Tutorial can be dismissed and re-accessed from profile settings

### 8.2 Empty States

**Question:** What do screens look like when there's no data?

**Proposed Resolution:**

| Screen | Empty State |
|---|---|
| Discover Map (no nearby venues) | Map loads normally. No pins. No special message needed -- the map itself communicates "nothing here." |
| Venue Detail (no people) | "No one else here yet. You're the first! Others will see you when they check in." |
| Waves List (no waves) | Illustration + "No waves yet. Check in to a venue and wave at someone you'd like to meet." |
| Collabs List (no collabs) | Illustration + "No Collabs yet. Wave at someone and propose a plan to meet!" |
| Search (no results) | "No venues or events found for '[query]'. Try a different search." |

### 8.3 Wave Expiry UI

**Question:** How is wave expiry communicated to the user?

**Proposed Resolution:**
- Wave cards in the Waves list show a countdown timer (e.g., "1h 23m left")
- At 15 minutes remaining, the timer text turns orange
- At 5 minutes remaining, a subtle pulse animation on the timer
- When expired, the card fades out with a brief animation and is removed from the list
- No push notification for expiry (avoids negative notifications)
- Expired waves are soft-deleted and not shown in any UI

### 8.4 Collab Cancellation

**Question:** Can a confirmed Collab be cancelled?

**Proposed Resolution:**
- Either party can cancel a confirmed Collab before the scheduled time
- Cancellation action: three-dot menu on Collab detail --> "Cancel Collab"
- Confirmation dialog: "Cancel this Collab? [Name] will be notified."
- On cancellation:
  - Status changes to CANCELLED
  - Partner receives push notification: "[Name] cancelled your Collab"
  - Chat history is preserved but marked read-only
  - The mutual wave remains; a new Collab can be proposed
- No cancellation after the Collab time has passed (status transitions to Active/Done automatically)

### 8.5 Event Ownership and Editing

**Question:** Can event creators edit or end their events early?

**Proposed Resolution:**
- The event creator can:
  - **End event early**: three-dot menu on event card --> "End event." Event removed from map and venue sheet. Users remain checked in.
  - **Edit event name**: not allowed after creation (prevents bait-and-switch)
  - **Edit duration**: can extend by 30m, 1h, or 2h increments. Cannot shorten below elapsed time.
  - **Transfer ownership**: not supported in V1
- Non-creators cannot edit or end events

### 8.6 Report/Flag User Mechanism

**Question:** How do users report problematic behavior?

**Proposed Resolution:**
- Long-press on a user's name in the people list --> context menu with "Report" and "Block"
- Report categories: "Inappropriate behavior", "Harassment", "Spam/fake profile", "Other"
- Reporting automatically blocks the reported user
- Reports are stored in a `reports` Firestore collection for manual review
- No automated action on reports in V1 (manual review by team)
- V2: automated thresholds (e.g., 3 reports within 7 days --> temporary suspension)

### 8.7 Google Places API Tier

**Question:** Which Google Places API pricing tier is needed?

**Proposed Resolution:**
- **Basic tier** for V1:
  - Place Search (to find venues near user)
  - Place Details (for venue name, address, photos, open/closed status)
  - Place Photos (for venue hero images)
  - Geocoding (for open-location event pin placement)
- **Not needed in V1:**
  - Atmosphere data (reviews, ratings) -- Roam doesn't show ratings
  - Place Autocomplete -- search uses basic text matching against cached venues
- **Estimated cost:** ~$2--5 per 1,000 active users per month (based on average 10 venue lookups per session)
- Cache venue data aggressively (24-hour TTL) to minimize API calls

---

## 9. Release Scope

### 9.1 V1 -- Launch (Current Scope)

All features described in this document. The minimum viable product that delivers the core loop: Discover --> Check-in --> Wave --> Collab.

| Feature | Status |
|---|---|
| Discover Map with venue/event pins | Must have |
| Proximity-gated venue check-in | Must have |
| Venue detail with vibe picker and people list | Must have |
| Wave system (send, receive, mutual, expiry) | Must have |
| Collab system (propose, confirm, counter-propose) | Must have |
| Chat (text only, on confirmed Collabs) | Must have |
| Call and video (on confirmed Collabs) | Must have |
| Event creation (at-venue and open-location) | Must have |
| Profile (photo, name, banner, vibes) | Must have |
| Notification settings (7 types, per-type toggles) | Must have |
| Privacy settings (wave filtering by vibe) | Must have |
| Block and report | Must have |
| Phone verification onboarding | Must have |

### 9.2 V2 -- Growth (Post-Launch, 3--6 Months)

Features that increase engagement and retention after the core loop is validated.

| Feature | Rationale |
|---|---|
| Venue list view (alternative to map) | Accessibility; some users prefer lists over maps |
| Collab feedback ("Did you meet?") | Measures real-world outcomes; feeds success metrics |
| Venue favorites / saved venues | Reduces friction for regulars; drives repeat check-ins |
| Group Collabs (3--6 people) | Expands from 1:1 to group meetups; addresses event organizer persona |
| Push notification for nearby activity | "3 people just checked in near you" -- re-engagement trigger |
| Photo sharing in chat | Richer chat experience |
| Automated report thresholds | Reduces moderation burden |
| Event discovery feed | Dedicated events tab or section for browsing upcoming events |
| Deep link sharing for events and venues | Growth mechanic; invite friends to specific events |
| Onboarding tutorial improvements (based on data) | Reduces drop-off at each onboarding step |

### 9.3 V3 -- Expansion (6--12 Months)

Features that expand the product's reach and create sustainable engagement.

| Feature | Rationale |
|---|---|
| Venue partnerships and verified venues | Revenue opportunity; premium placement on map |
| Interest-based matching (beyond vibes) | Deeper compatibility signals |
| Recurring events | Weekly study groups, regular meetups |
| Collab history and social graph insights | "You've met 12 people through Roam" -- engagement and retention |
| City expansion tools (seeding, local ambassadors) | Solves cold-start in new markets |
| In-app venue reviews/tips | Owned content layer; reduces Google Places dependency |
| Multi-language support | Geographic expansion |
| Tablet and web support | Platform expansion |

---

## 10. Glossary

| Term | Definition |
|---|---|
| **Check-in** | The act of registering your presence at a venue within the app. Requires physical proximity. Makes you visible to others at that venue. |
| **Vibe (venue)** | A user's current mood or intent at a venue, selected from a predefined set (Chill, Working, Reading, Listening, Social, Open to meet). Active only during a check-in. |
| **Vibe (profile)** | A user's general interests or personality traits, selected during profile setup (Building, Sprinting, Coffee, Music, Reading, Running, Foodie, Gaming, Creative, Open to meet). Up to 4. |
| **Wave** | A low-stakes, ephemeral signal of interest sent from one checked-in user to another at the same venue. Expires after 2 hours if not reciprocated. |
| **Mutual Wave** | When both users have waved at each other. Auto-creates a spontaneous Collab and opens chat immediately. Does not expire. |
| **Collab** | A connection between two users. Spontaneous collabs are auto-created on mutual wave with immediate chat. Planned collabs include Where, When, and optional Note, requiring confirmation. |
| **Spontaneous Collab** | Auto-created connection on mutual wave. Chat opens immediately. Expires when users leave venue or after 2 hours. |
| **Planned Collab** | Traditional collab with proposed Where, When, and Note. Requires recipient confirmation before chat unlocks. |
| **Collab Status** | The lifecycle state of a Collab: Pending, Confirmed, Active, Inactive, Completed, Declined, or Cancelled. |
| **Wind-down** | Grace period before a spontaneous collab becomes inactive. Triggered by check-out or approaching the 2-hour time limit. |
| **Venue** | A physical location (cafe, bar, park, etc.) represented as a pin on the Discover Map. Sourced from Google Places. |
| **Event** | A time-limited, user-created gathering at a venue or open location. Visible on the map as a pin. Auto-expires after its duration. |
| **Proximity Gate** | The requirement that a user be physically within a venue's Google Places footprint (or 100m fallback radius) to check in. |
| **Heat Glow** | A visual effect (pink radial glow) on map pins indicating high activity (7+ people checked in). |
| **FAB** | Floating Action Button. The pink button on the Discover Map used to create events. |
| **Pin Merging** | When an at-venue event exists, its pin merges with the venue pin to avoid map clutter. The merged pin shows an event badge. |
| **TTL** | Time To Live. The 2-hour expiration window for non-mutual waves. |
| **Soft Delete** | Data is marked as deleted but retained in the database for a period (30 days) before permanent removal. |
| **Footprint** | The geographic boundary of a venue as defined by Google Places polygon data. Used for proximity gating. |

---

*End of document.*
