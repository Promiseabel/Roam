import * as admin from "firebase-admin";
import {
  onDocumentUpdated,
  FirestoreEvent,
  Change,
  QueryDocumentSnapshot,
} from "firebase-functions/v2/firestore";
import { logger } from "firebase-functions/v2";
import { batchProcess } from "../utils/firestore-helpers";

const db = admin.firestore();

/**
 * onUserProfileUpdated — Firestore onUpdate trigger on users/{uid}
 *
 * When a user's firstName or photoUrl changes, propagate the update
 * to all denormalized copies across active check-ins, waves, and collabs.
 *
 * Processes in batches of 500 documents. Batch failures do not block
 * subsequent batches — eventual consistency is acceptable.
 *
 * SDD Section 5.7
 */
export const onUserProfileUpdated = onDocumentUpdated(
  {
    document: "users/{uid}",
    memory: "512MiB",
    timeoutSeconds: 120,
  },
  async (
    event: FirestoreEvent<
      Change<QueryDocumentSnapshot> | undefined,
      { uid: string }
    >
  ) => {
    if (!event.data) {
      logger.warn("onUserProfileUpdated: No data in event");
      return;
    }

    const before = event.data.before.data();
    const after = event.data.after.data();
    const uid = event.params.uid;

    const firstNameChanged = before.firstName !== after.firstName;
    const photoUrlChanged = before.photoUrl !== after.photoUrl;

    if (!firstNameChanged && !photoUrlChanged) {
      logger.debug(`onUserProfileUpdated: No relevant changes for ${uid}`);
      return;
    }

    logger.info(
      `onUserProfileUpdated: Propagating changes for ${uid} ` +
        `(name: ${firstNameChanged}, photo: ${photoUrlChanged})`
    );

    const updates: Record<string, unknown> = {};
    if (firstNameChanged) {
      updates.userName = after.firstName;
    }
    if (photoUrlChanged) {
      updates.userPhotoUrl = after.photoUrl;
    }

    let totalProcessed = 0;

    // 1. Update active check-ins where userId == uid
    try {
      const checkIns = await db
        .collection("checkIns")
        .where("userId", "==", uid)
        .where("status", "==", "active")
        .get();

      if (!checkIns.empty) {
        const checkInUpdates: Record<string, unknown> = {};
        if (firstNameChanged) checkInUpdates.userName = after.firstName;
        if (photoUrlChanged) checkInUpdates.userPhotoUrl = after.photoUrl;

        const count = await batchProcess(
          checkIns.docs,
          () => ({
            ...checkInUpdates,
            updatedAt: admin.firestore.FieldValue.serverTimestamp(),
          }),
          "onUserProfileUpdated:checkIns"
        );
        totalProcessed += count;
        logger.info(`Updated ${count} check-ins for user ${uid}`);
      }
    } catch (error) {
      logger.error("onUserProfileUpdated: Failed to update check-ins", {
        error,
      });
    }

    // 2. Update active waves where fromUserId == uid
    try {
      const wavesSent = await db
        .collection("waves")
        .where("fromUserId", "==", uid)
        .where("status", "in", ["sent", "mutual"])
        .get();

      if (!wavesSent.empty) {
        const count = await batchProcess(
          wavesSent.docs,
          () => ({
            ...(firstNameChanged && { fromUserName: after.firstName }),
            ...(photoUrlChanged && { fromUserPhotoUrl: after.photoUrl }),
            updatedAt: admin.firestore.FieldValue.serverTimestamp(),
          }),
          "onUserProfileUpdated:wavesSent"
        );
        totalProcessed += count;
        logger.info(`Updated ${count} sent waves for user ${uid}`);
      }
    } catch (error) {
      logger.error("onUserProfileUpdated: Failed to update sent waves", {
        error,
      });
    }

    // 3. Update active waves where toUserId == uid
    try {
      const wavesReceived = await db
        .collection("waves")
        .where("toUserId", "==", uid)
        .where("status", "in", ["sent", "mutual"])
        .get();

      if (!wavesReceived.empty) {
        const count = await batchProcess(
          wavesReceived.docs,
          () => ({
            ...(firstNameChanged && { toUserName: after.firstName }),
            ...(photoUrlChanged && { toUserPhotoUrl: after.photoUrl }),
            updatedAt: admin.firestore.FieldValue.serverTimestamp(),
          }),
          "onUserProfileUpdated:wavesReceived"
        );
        totalProcessed += count;
        logger.info(`Updated ${count} received waves for user ${uid}`);
      }
    } catch (error) {
      logger.error("onUserProfileUpdated: Failed to update received waves", {
        error,
      });
    }

    // 4. Update active/confirmed collabs where uid is in userIds
    try {
      const collabs = await db
        .collection("collabs")
        .where("userIds", "array-contains", uid)
        .where("status", "in", ["pending", "confirmed", "active"])
        .get();

      if (!collabs.empty) {
        const count = await batchProcess(
          collabs.docs,
          (doc) => {
            const data = doc.data();
            const collabUpdates: Record<string, unknown> = {
              updatedAt: admin.firestore.FieldValue.serverTimestamp(),
            };

            // Update the correct participant's denormalized fields
            if (data.creatorId === uid) {
              if (firstNameChanged)
                collabUpdates.creatorName = after.firstName;
              if (photoUrlChanged)
                collabUpdates.creatorPhotoUrl = after.photoUrl;
            }
            if (data.recipientId === uid) {
              if (firstNameChanged)
                collabUpdates.recipientName = after.firstName;
              if (photoUrlChanged)
                collabUpdates.recipientPhotoUrl = after.photoUrl;
            }

            return collabUpdates;
          },
          "onUserProfileUpdated:collabs"
        );
        totalProcessed += count;
        logger.info(`Updated ${count} collabs for user ${uid}`);
      }
    } catch (error) {
      logger.error("onUserProfileUpdated: Failed to update collabs", {
        error,
      });
    }

    logger.info(
      `onUserProfileUpdated: Complete for ${uid}. Total updated: ${totalProcessed}`
    );
  }
);
