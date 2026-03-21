import * as admin from "firebase-admin";
import { onCall, HttpsError } from "firebase-functions/v2/https";
import { logger } from "firebase-functions/v2";
import { batchProcess } from "../utils/firestore-helpers";

const db = admin.firestore();

/**
 * onAccountDeletion — HTTP callable
 *
 * Soft-deletes a user's account and cleans up all related data:
 * 1. Soft-delete user doc (set deletedAt)
 * 2. Expire all active check-ins
 * 3. Expire all active waves (sent or received)
 * 4. Cancel all pending/confirmed collabs
 * 5. Delete Cloud Storage files at users/{uid}/
 * 6. Revoke FCM token
 *
 * All operations are idempotent — safe to retry.
 */
export const onAccountDeletion = onCall(
  {
    memory: "512MiB",
    timeoutSeconds: 120,
  },
  async (request) => {
    // Verify authentication
    if (!request.auth) {
      throw new HttpsError(
        "unauthenticated",
        "Must be signed in to delete account."
      );
    }

    const uid = request.auth.uid;

    logger.info(`Account deletion requested by ${uid}`);

    // 1. Soft-delete user document
    const userRef = db.collection("users").doc(uid);
    const userDoc = await userRef.get();

    if (!userDoc.exists) {
      logger.warn(`User doc ${uid} not found — may already be deleted`);
      return { success: true, message: "Account already deleted." };
    }

    await userRef.update({
      deletedAt: admin.firestore.FieldValue.serverTimestamp(),
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      fcmToken: null,
    });

    logger.info(`User doc ${uid} soft-deleted`);

    // 2. Expire all active check-ins
    const checkInsQuery = await db
      .collection("checkIns")
      .where("userId", "==", uid)
      .where("status", "==", "active")
      .get();

    if (checkInsQuery.docs.length > 0) {
      const expiredCheckIns = await batchProcess(
        checkInsQuery.docs,
        () => ({
          status: "expired",
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        }),
        "onAccountDeletion:checkIns"
      );
      logger.info(`Expired ${expiredCheckIns} check-ins for ${uid}`);
    }

    // 3. Expire all active waves (both sent and received)
    const [sentWaves, receivedWaves] = await Promise.all([
      db
        .collection("waves")
        .where("fromUserId", "==", uid)
        .where("status", "in", ["sent", "mutual"])
        .get(),
      db
        .collection("waves")
        .where("toUserId", "==", uid)
        .where("status", "in", ["sent", "mutual"])
        .get(),
    ]);

    const allWaveDocs = [...sentWaves.docs, ...receivedWaves.docs];

    if (allWaveDocs.length > 0) {
      const expiredWaves = await batchProcess(
        allWaveDocs,
        () => ({
          status: "expired",
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        }),
        "onAccountDeletion:waves"
      );
      logger.info(`Expired ${expiredWaves} waves for ${uid}`);
    }

    // 4. Cancel all pending/confirmed collabs
    const collabsQuery = await db
      .collection("collabs")
      .where("userIds", "array-contains", uid)
      .where("status", "in", ["pending", "confirmed", "active"])
      .get();

    if (collabsQuery.docs.length > 0) {
      const cancelledCollabs = await batchProcess(
        collabsQuery.docs,
        () => ({
          status: "cancelled",
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        }),
        "onAccountDeletion:collabs"
      );
      logger.info(`Cancelled ${cancelledCollabs} collabs for ${uid}`);
    }

    // 5. Delete Cloud Storage files at users/{uid}/
    try {
      const bucket = admin.storage().bucket();
      const [files] = await bucket.getFiles({ prefix: `users/${uid}/` });

      if (files.length > 0) {
        await Promise.allSettled(
          files.map((file) => file.delete())
        );
        logger.info(`Deleted ${files.length} storage files for ${uid}`);
      }
    } catch (error) {
      // Non-fatal — storage may not have files
      logger.warn(`Storage cleanup failed for ${uid}`, { error });
    }

    // 6. Delete Firebase Auth account
    try {
      await admin.auth().deleteUser(uid);
      logger.info(`Auth account deleted for ${uid}`);
    } catch (error) {
      // Non-fatal — account may already be deleted
      logger.warn(`Auth deletion failed for ${uid}`, { error });
    }

    logger.info(`Account deletion complete for ${uid}`);

    return { success: true, message: "Account deleted successfully." };
  }
);
