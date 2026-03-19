# Roam Terminology Reference

## App Identity

- **Name**: Roam (always capitalized, never "Reach", never "Orbit")
- **Tagline**: "for all the people within reach"

## Core Terms

| Term | Definition | Usage Notes |
|---|---|---|
| **Roam** | The app itself | Brand name in all UI, code, docs |
| **Vibe** | User's current mood/intent at a venue | Single-select from 6 options at check-in |
| **Wave** | Low-stakes signal of interest to another checked-in user | Ephemeral, 2hr TTL, same-venue only |
| **Mutual Wave** | Both users have waved at each other | Unlocks Collab CTA, does not expire |
| **Collab** | A plan to meet (Where + When + Note) | Requires mutual wave first |
| **Check-in** | Active presence at a venue or event | Proximity-gated, one active at a time |
| **Venue** | A Google Places location (cafe, bar, gym, park) | Pins on Discover map |
| **Event** | User-created gathering at or near a venue | Has duration, auto-expires |
| **Poke** | Lightweight nudge (no notification in V1) | Nice-to-have, not yet implemented |

## Vibe Options (enum: `VibeType`)

```
chill       → "Chill"
working     → "Working"
reading     → "Reading"
listening   → "Listening"
social      → "Social"
openToMeet  → "Open to Meet"
```

## Collab Statuses (enum: `CollabStatus`)

```
pending    → Proposed, awaiting confirmation
confirmed  → Both parties committed
active     → Happening now
completed  → Done
declined   → Recipient said no
cancelled  → Either party cancelled
```

## Collab Formats (enum: `CollabFormat`)

```
coffee, walk, lunch, drinks, activity, other
```

## Wave Statuses (enum: `WaveStatus`)

```
sent       → One-directional wave sent
mutual     → Both users waved
expired    → 2hr TTL elapsed, no mutual
dismissed  → User dismissed the wave
```

## Check-In Statuses (enum: `CheckInStatus`)

```
active     → Currently checked in
expired    → Safety-net 24hr expiry
checkedOut → User checked out
```

## Event Visibility (enum: `EventVisibility`)

```
public   → Visible to all on map
vibeOnly → Visible only to matching vibes
```

## Notification Types (enum: `NotificationType`)

```
waveReceived, mutualWave, collabRequest, collabConfirmed,
collabReminder, newMessage, eventStartingSoon
```

## Report Reasons (enum: `ReportReason`)

```
harassment, spam, inappropriateContent, fakeProfile, other
```

## Retired / Wrong Terms -- Never Use These

| Wrong | Correct |
|---|---|
| "Reach" (as app name) | **Roam** |
| "Orbit" | Not a Roam term |
| "Layer" | Not a Roam term |
| "Match" | **Mutual Wave** |
| "Date" | **Collab** |
| "Swipe" | **Wave** |
| "Profile browsing" | **Check-in discovery** |
