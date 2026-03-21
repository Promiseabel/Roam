import * as admin from "firebase-admin";
import { onSchedule } from "firebase-functions/v2/scheduler";
import { logger } from "firebase-functions/v2";

const db = admin.firestore();

/**
 * onSpontaneousCollabLifecycle -- Scheduled every 5 minutes
 *
 * Manages the lifecycle of spontaneous collabs:
 * 1. Inactivates collabs past their expiresAt or where a user checked out
 * 2. Sends wind-down warning 10 min before expiry
 * 3. Sends plan nudge 30 min after creation
 * 4. Completes inactive collabs after 24 hours
 *
 * SDD Section 5.3
 */
export const onSpontaneousCollabLifecycle = onSchedule(
  {
    schedule: "every 5 minutes",
    memory: "256MiB",
    timeoutSeconds: 60,
  },
  async () => {
    const now = admin.firestore.Timestamp.now();
    const nowMs = now.toMillis();

    // Query active spontaneous collabs
    const activeQuery = await db
      .collection("collabs")
      .where("origin", "==", "spontaneous")
      .where("status", "==", "active")
      .get();

    if (activeQuery.empty) {
      logger.info("No active spontaneous collabs found");
      // Still check cleanup below
    }

    let windDownCount = 0;
    let inactivatedCount = 0;
    let planNudgeCount = 0;

    for (const doc of activeQuery.docs) {
      try {
        const collab = doc.data();
        const collabId = doc.id;
        const expiresAt =
          (collab.expiresAt as admin.firestore.Timestamp)?.toMillis() ?? 0;
        const createdAt =
          (collab.createdAt as admin.firestore.Timestamp)?.toMillis() ?? 0;
        const tenMinMs = 10 * 60 * 1000;
        const thirtyMinMs = 30 * 60 * 1000;

        // 1. Inactivation check -- expiry passed
        if (nowMs >= expiresAt) {
          await db.runTransaction(async (transaction) => {
            const freshDoc = await transaction.get(doc.ref);
            if (freshDoc.data()?.status === "active") {
              transaction.update(doc.ref, {
                status: "inactive",
                inactiveAt: admin.firestore.FieldValue.serverTimestamp(),
                updatedAt: admin.firestore.FieldValue.serverTimestamp(),
              });
            }
          });

          // Create system_inactive message
          await db.collection("messages").add({
            collabId,
            senderId: "system",
            senderName: "Roam",
            senderPhotoUrl: null,
            text: "This connection is now read-only. You can still plan something for later.",
            type: "system_inactive",
            imageUrl: null,
            readAt: null,
            deletedAt: null,
            sentAt: admin.firestore.FieldValue.serverTimestamp(),
          });

          inactivatedCount++;
          continue; // Skip other checks for this collab
        }

        // 2. Check if either user checked out
        const userIds = collab.userIds as string[];
        const activeCheckIns = await db
          .collection("checkIns")
          .where("userId", "in", userIds)
          .where("status", "==", "active")
          .limit(2)
          .get();

        // Count how many users still have active check-ins
        const checkedInUserIds = new Set(
          activeCheckIns.docs.map((d) => d.data().userId as string)
        );
        const bothCheckedIn = userIds.every((id) => checkedInUserIds.has(id));

        if (!bothCheckedIn) {
          // At least one user checked out -- inactivate
          await db.runTransaction(async (transaction) => {
            const freshDoc = await transaction.get(doc.ref);
            if (freshDoc.data()?.status === "active") {
              transaction.update(doc.ref, {
                status: "inactive",
                inactiveAt: admin.firestore.FieldValue.serverTimestamp(),
                updatedAt: admin.firestore.FieldValue.serverTimestamp(),
              });
            }
          });

          await db.collection("messages").add({
            collabId,
            senderId: "system",
            senderName: "Roam",
            senderPhotoUrl: null,
            text: "This connection is now read-only. You can still plan something for later.",
            type: "system_inactive",
            imageUrl: null,
            readAt: null,
            deletedAt: null,
            sentAt: admin.firestore.FieldValue.serverTimestamp(),
          });

          inactivatedCount++;
          continue;
        }

        // 3. Wind-down check -- 10 min before expiry
        if (expiresAt - nowMs <= tenMinMs) {
          // Check if wind-down message already sent
          const existingWindDown = await db
            .collection("messages")
            .where("collabId", "==", collabId)
            .where("type", "==", "system_wind_down")
            .limit(1)
            .get();

          if (existingWindDown.empty) {
            await db.collection("messages").add({
              collabId,
              senderId: "system",
              senderName: "Roam",
              senderPhotoUrl: null,
              text: "Heads up -- this connection will become read-only soon. Plan something for later?",
              type: "system_wind_down",
              imageUrl: null,
              readAt: null,
              deletedAt: null,
              sentAt: admin.firestore.FieldValue.serverTimestamp(),
            });
            windDownCount++;
          }
        }

        // 4. Plan nudge -- 30 min after creation
        if (nowMs - createdAt >= thirtyMinMs) {
          const existingNudge = await db
            .collection("messages")
            .where("collabId", "==", collabId)
            .where("type", "==", "system_plan_nudge")
            .limit(1)
            .get();

          if (existingNudge.empty) {
            await db.collection("messages").add({
              collabId,
              senderId: "system",
              senderName: "Roam",
              senderPhotoUrl: null,
              text: "Enjoying the conversation? Plan something for later -->",
              type: "system_plan_nudge",
              imageUrl: null,
              readAt: null,
              deletedAt: null,
              sentAt: admin.firestore.FieldValue.serverTimestamp(),
            });
            planNudgeCount++;
          }
        }
      } catch (error) {
        logger.error(`Error processing collab ${doc.id}:`, { error });
        // Continue processing other collabs
      }
    }

    // 5. Cleanup: inactive -> completed after 24 hours
    const twentyFourHoursAgo = admin.firestore.Timestamp.fromMillis(
      nowMs - 24 * 60 * 60 * 1000
    );

    const staleInactive = await db
      .collection("collabs")
      .where("origin", "==", "spontaneous")
      .where("status", "==", "inactive")
      .where("inactiveAt", "<=", twentyFourHoursAgo)
      .get();

    let completedCount = 0;
    for (const doc of staleInactive.docs) {
      try {
        await db.runTransaction(async (transaction) => {
          const freshDoc = await transaction.get(doc.ref);
          if (freshDoc.data()?.status === "inactive") {
            transaction.update(doc.ref, {
              status: "completed",
              updatedAt: admin.firestore.FieldValue.serverTimestamp(),
            });
          }
        });
        completedCount++;
      } catch (error) {
        logger.error(`Error completing collab ${doc.id}:`, { error });
      }
    }

    logger.info(
      `Spontaneous collab lifecycle: windDown=${windDownCount}, inactivated=${inactivatedCount}, planNudge=${planNudgeCount}, completed=${completedCount}`
    );
  }
);
