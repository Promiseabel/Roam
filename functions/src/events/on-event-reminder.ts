import * as admin from "firebase-admin";
import { onSchedule } from "firebase-functions/v2/scheduler";
import { logger } from "firebase-functions/v2";
import { createNotification } from "../utils/notification-helpers";

const db = admin.firestore();

/**
 * onEventReminder -- Scheduled every 5 minutes
 *
 * Sends "starting soon" reminder notifications for events
 * that begin in the next 15-20 minutes.
 * Idempotent -- checks for existing reminder before creating.
 *
 * SDD Section 5.3
 */
export const onEventReminder = onSchedule(
  {
    schedule: "every 5 minutes",
    memory: "256MiB",
    timeoutSeconds: 60,
  },
  async () => {
    const now = Date.now();
    const fifteenMin = 15 * 60 * 1000;
    const twentyMin = 20 * 60 * 1000;

    // Query active events
    const activeEvents = await db
      .collection("events")
      .where("status", "==", "active")
      .get();

    let reminderCount = 0;

    for (const doc of activeEvents.docs) {
      try {
        const event = doc.data();
        const eventId = doc.id;
        const startsAt =
          (event.startsAt as admin.firestore.Timestamp)?.toMillis() ?? 0;
        const timeUntil = startsAt - now;

        // Only events starting in 15-20 min window
        if (timeUntil > fifteenMin && timeUntil <= twentyMin) {
          // Check for existing reminder
          const existingReminder = await db
            .collection("notifications")
            .where("type", "==", "eventStartingSoon")
            .where("payload.eventId", "==", eventId)
            .limit(1)
            .get();

          if (existingReminder.empty) {
            const attendeeIds = (event.attendeeIds as string[]) ?? [];
            const eventName = (event.name as string) ?? "An event";

            await Promise.allSettled(
              attendeeIds.map((userId) =>
                createNotification({
                  userId,
                  type: "eventStartingSoon",
                  title: "Event starting soon!",
                  body: `${eventName} starts in about 15 minutes`,
                  payload: { eventId },
                })
              )
            );

            reminderCount++;
          }
        }
      } catch (error) {
        logger.error(`Error processing event reminder ${doc.id}:`, { error });
      }
    }

    logger.info(`Event reminders sent: ${reminderCount}`);
  }
);
