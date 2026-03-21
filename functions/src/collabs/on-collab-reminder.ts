import * as admin from "firebase-admin";
import { onSchedule } from "firebase-functions/v2/scheduler";
import { logger } from "firebase-functions/v2";
import { createNotification } from "../utils/notification-helpers";

const db = admin.firestore();

/**
 * onCollabReminder -- Scheduled every 5 minutes
 *
 * Sends reminder notifications for upcoming planned collabs.
 * Triggers when a confirmed collab's scheduled time is 30-35 minutes away.
 * Idempotent -- checks for existing reminder before creating.
 *
 * SDD Section 5.3
 */
export const onCollabReminder = onSchedule(
  {
    schedule: "every 5 minutes",
    memory: "256MiB",
    timeoutSeconds: 60,
  },
  async () => {
    const now = Date.now();
    const thirtyMin = 30 * 60 * 1000;
    const thirtyFiveMin = 35 * 60 * 1000;

    // Query confirmed planned collabs only
    const confirmedCollabs = await db
      .collection("collabs")
      .where("origin", "==", "planned")
      .where("status", "==", "confirmed")
      .get();

    let reminderCount = 0;

    for (const doc of confirmedCollabs.docs) {
      try {
        const collab = doc.data();
        const collabId = doc.id;
        const whenStr = collab.when as string;

        // Try to parse the 'when' field as a date
        const whenMs = Date.parse(whenStr);
        if (isNaN(whenMs)) continue; // Skip if 'when' is not a parseable date

        const timeUntil = whenMs - now;

        // Only process if within the 30-35 minute window
        if (timeUntil > thirtyMin && timeUntil <= thirtyFiveMin) {
          // Check for existing reminder notification
          const existingReminder = await db
            .collection("notifications")
            .where("type", "==", "collabReminder")
            .where("payload.collabId", "==", collabId)
            .limit(1)
            .get();

          if (existingReminder.empty) {
            const userIds = collab.userIds as string[];
            const where = (collab.where as string) ?? "your planned spot";

            await Promise.allSettled(
              userIds.map((userId) =>
                createNotification({
                  userId,
                  type: "collabReminder",
                  title: "Plan coming up!",
                  body: `Your plan at ${where} starts in about 30 minutes`,
                  payload: { collabId },
                })
              )
            );

            reminderCount++;
          }
        }
      } catch (error) {
        logger.error(`Error processing collab reminder ${doc.id}:`, { error });
      }
    }

    logger.info(`Collab reminders sent: ${reminderCount}`);
  }
);
