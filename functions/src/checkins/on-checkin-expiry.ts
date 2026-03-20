import * as admin from "firebase-admin";
import { onSchedule } from "firebase-functions/v2/scheduler";
import { logger } from "firebase-functions/v2";

const db = admin.firestore();

/**
 * onCheckInExpiry — Scheduled every 30 minutes
 *
 * Safety-net for check-ins that were not auto-checked-out by the client's
 * proximity re-validation. Queries active check-ins past their 24-hour
 * expiresAt timestamp and expires them, decrementing venue activeCheckInCount
 * and clearing the user's activeCheckInId.
 *
 * Each check-in is processed independently — one failure does not block others.
 *
 * SDD Section 5.2
 */
export const onCheckInExpiry = onSchedule(
  {
    schedule: "every 30 minutes",
    memory: "256MiB",
    timeoutSeconds: 120,
  },
  async () => {
    const now = admin.firestore.Timestamp.now();

    const expiredCheckIns = await db
      .collection("checkIns")
      .where("status", "==", "active")
      .where("expiresAt", "<=", now)
      .get();

    if (expiredCheckIns.empty) {
      logger.info("onCheckInExpiry: No expired check-ins found");
      return;
    }

    logger.info(
      `onCheckInExpiry: Processing ${expiredCheckIns.size} expired check-ins`
    );

    let successCount = 0;
    let failCount = 0;

    // Process each check-in independently
    const results = await Promise.allSettled(
      expiredCheckIns.docs.map(async (checkInDoc) => {
        const checkIn = checkInDoc.data();
        const checkInId = checkInDoc.id;
        const userId = checkIn.userId as string;
        const venueId = checkIn.venueId as string;

        try {
          await db.runTransaction(async (transaction) => {
            // 1. Expire the check-in
            const checkInRef = db.collection("checkIns").doc(checkInId);
            transaction.update(checkInRef, {
              status: "expired",
              checkedOutAt: admin.firestore.FieldValue.serverTimestamp(),
              deletedAt: admin.firestore.FieldValue.serverTimestamp(),
              deletedBy: "system",
            });

            // 2. Decrement venue activeCheckInCount (guard against going below 0)
            const venueRef = db.collection("venues").doc(venueId);
            const venueDoc = await transaction.get(venueRef);
            if (
              venueDoc.exists &&
              (venueDoc.data()?.activeCheckInCount ?? 0) > 0
            ) {
              transaction.update(venueRef, {
                activeCheckInCount:
                  admin.firestore.FieldValue.increment(-1),
              });
            }

            // 3. Clear user's activeCheckInId if it matches this check-in
            const userRef = db.collection("users").doc(userId);
            const userDoc = await transaction.get(userRef);
            if (userDoc.exists && userDoc.data()?.activeCheckInId === checkInId) {
              transaction.update(userRef, { activeCheckInId: null });
            }
          });

          logger.debug(
            `onCheckInExpiry: Expired check-in ${checkInId} (user: ${userId}, venue: ${venueId})`
          );
        } catch (error) {
          logger.error(
            `onCheckInExpiry: Failed to expire check-in ${checkInId}`,
            { error }
          );
          throw error;
        }
      })
    );

    for (const result of results) {
      if (result.status === "fulfilled") {
        successCount++;
      } else {
        failCount++;
      }
    }

    logger.info(
      `onCheckInExpiry: Completed. Success: ${successCount}, Failed: ${failCount}`
    );
  }
);
