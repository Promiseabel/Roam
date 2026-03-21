import * as admin from "firebase-admin";
import { onSchedule } from "firebase-functions/v2/scheduler";
import { logger } from "firebase-functions/v2";
import { batchProcess } from "../utils/firestore-helpers";

const db = admin.firestore();

/**
 * onEventExpiry -- Scheduled every 15 minutes
 *
 * Expires active events past their expiresAt timestamp.
 * Uses soft-delete pattern (status -> "expired").
 *
 * SDD Section 5.3
 */
export const onEventExpiry = onSchedule(
  {
    schedule: "every 15 minutes",
    memory: "256MiB",
    timeoutSeconds: 60,
  },
  async () => {
    const now = admin.firestore.Timestamp.now();

    const expiredEvents = await db
      .collection("events")
      .where("status", "==", "active")
      .where("expiresAt", "<=", now)
      .get();

    if (expiredEvents.empty) {
      logger.info("No events to expire");
      return;
    }

    const expiredCount = await batchProcess(
      expiredEvents.docs,
      () => ({
        status: "expired",
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      }),
      "onEventExpiry"
    );

    logger.info(`Expired ${expiredCount} events`);
  }
);
