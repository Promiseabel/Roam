import * as admin from "firebase-admin";

// Initialize Firebase Admin SDK
admin.initializeApp();

// ── Wave Functions ──────────────────────────────────────────────────────────
export { onWaveCreated } from "./waves/on-wave-created";
export { onWaveExpiry } from "./waves/on-wave-expiry";

// ── Check-In Functions ──────────────────────────────────────────────────────
export { onCheckInExpiry } from "./checkins/on-checkin-expiry";

// ── Message Functions ─────────────────────────────────────────────────────
export { onMessageCreated } from "./messages/on-message-created";

// ── Collab Functions ─────────────────────────────────────────────────────
export { onSpontaneousCollabLifecycle } from "./collabs/on-spontaneous-collab-lifecycle";
export { onCollabReminder } from "./collabs/on-collab-reminder";
export { onCollabStatusTransition } from "./collabs/on-collab-status-transition";

// ── Call Functions ──────────────────────────────────────────────────────────
export { generateAgoraToken } from "./calls/generate-agora-token";

// ── Event Functions ────────────────────────────────────────────────────────
export { onEventExpiry } from "./events/on-event-expiry";
export { onEventReminder } from "./events/on-event-reminder";

// ── User Functions ─────────────────────────────────────────────────────────
export { onUserBlocked } from "./users/on-user-blocked";
export { onAccountDeletion } from "./users/on-account-deletion";

// ── Notification Functions ──────────────────────────────────────────────────
export { onNotificationCreated } from "./notifications/on-notification-created";
