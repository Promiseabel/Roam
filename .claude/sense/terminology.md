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
| **Mutual Wave** | Both users have waved at each other | Auto-creates a spontaneous Collab and opens chat immediately |
| **Collab** | A connection between two users. Spontaneous collabs are auto-created on mutual wave with immediate chat. Planned collabs include Where + When + Note details. | Requires mutual wave first |
| **Spontaneous Collab** | Auto-created connection on mutual wave. Chat opens immediately. Expires when users leave venue or after 2 hours. | Origin: `spontaneous` |
| **Planned Collab** | Traditional collab with proposed Where, When, and Note. Requires recipient confirmation before chat unlocks. | Origin: `planned` |
| **Wind-down** | Grace period before a spontaneous collab becomes inactive. Triggered by check-out or approaching time limit. | System sends `system_wind_down` message |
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
inactive   → Chat read-only, connection winding down or expired
completed  → Done
declined   → Recipient said no
cancelled  → Either party cancelled
```

## Collab Origins (enum: `CollabOrigin`)

```
spontaneous → Auto-created on mutual wave, immediate chat
planned     → User-proposed with Where/When/Note, requires confirmation
```

## System Message Types (enum: `SystemMessageType`)

```
system_welcome    → Warm greeting when spontaneous collab chat opens
system_wind_down  → Warning that connection is about to become inactive
system_inactive   → Connection is now read-only
system_plan_nudge → Suggestion to "Plan something for later"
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
