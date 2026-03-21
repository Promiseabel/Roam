import * as admin from "firebase-admin";
import { onSchedule } from "firebase-functions/v2/scheduler";
import { logger } from "firebase-functions/v2";

const db = admin.firestore();

/**
 * onCollabStatusTransition -- Scheduled every 15 minutes
 *
 * Handles planned collab lifecycle transitions:
 * 1. Confirmed -> Active: when scheduled time has passed
 * 2. Active -> Completed: 24 hours after scheduled time
 *
 * Only processes planned collabs (origin != 'spontaneous').
 * Spontaneous collabs are handled by onSpontaneousCollabLifecycle.
 *
 * SDD Section 5.3
 */
export const onCollabStatusTransition = onSchedule(
  {
    schedule: "every 15 minutes",
    memory: "256MiB",
    timeoutSeconds: 60,
  },
  async () => {
    const now = Date.now();
    const twentyFourHoursMs = 24 * 60 * 60 * 1000;

    let activatedCount = 0;
    let completedCount = 0;

    // 1. Confirmed -> Active: planned collabs where scheduled time has passed
    const confirmedCollabs = await db
      .collection("collabs")
      .where("origin", "==", "planned")
      .where("status", "==", "confirmed")
      .get();

    for (const doc of confirmedCollabs.docs) {
      try {
        const collab = doc.data();

        const whenStr = collab.when as string;
        const whenMs = Date.parse(whenStr);
        if (isNaN(whenMs)) continue;

        if (now >= whenMs) {
          await doc.ref.update({
            status: "active",
            updatedAt: admin.firestore.FieldValue.serverTimestamp(),
          });
          activatedCount++;
        }
      } catch (error) {
        logger.error(`Error activating collab ${doc.id}:`, { error });
      }
    }

    // 2. Active -> Completed: planned collabs where 24h elapsed since scheduled time
    const activeCollabs = await db
      .collection("collabs")
      .where("origin", "==", "planned")
      .where("status", "==", "active")
      .get();

    for (const doc of activeCollabs.docs) {
      try {
        const collab = doc.data();

        const whenStr = collab.when as string;
        const whenMs = Date.parse(whenStr);
        if (isNaN(whenMs)) continue;

        if (now >= whenMs + twentyFourHoursMs) {
          await doc.ref.update({
            status: "completed",
            updatedAt: admin.firestore.FieldValue.serverTimestamp(),
          });
          completedCount++;
        }
      } catch (error) {
        logger.error(`Error completing collab ${doc.id}:`, { error });
      }
    }

    logger.info(
      `Collab status transitions: activated=${activatedCount}, completed=${completedCount}`
    );
  }
);
