import * as admin from "firebase-admin";

// Initialize Firebase Admin SDK
admin.initializeApp();

// ── Wave Functions ──────────────────────────────────────────────────────────
export { onWaveCreated } from "./waves/on-wave-created";
export { onWaveExpiry } from "./waves/on-wave-expiry";

// ── Check-In Functions ──────────────────────────────────────────────────────
export { onCheckInExpiry } from "./checkins/on-checkin-expiry";

// ── Notification Functions ──────────────────────────────────────────────────
export { onNotificationCreated } from "./notifications/on-notification-created";
