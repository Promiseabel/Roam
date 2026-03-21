import * as admin from "firebase-admin";
import {
  onDocumentCreated,
  FirestoreEvent,
  QueryDocumentSnapshot,
} from "firebase-functions/v2/firestore";
import { logger } from "firebase-functions/v2";
import { batchProcess } from "../utils/firestore-helpers";

const db = admin.firestore();

/**
 * onUserBlocked — Firestore onCreate trigger on users/{uid}/blockedUsers/{blockedUserId}
 *
 * When a user blocks another user:
 * 1. Expire all active/pending waves between the two users
 * 2. Cancel all pending collabs between the two users
 *
 * No notification is sent.
 */
export const onUserBlocked = onDocumentCreated(
  {
    document: "users/{uid}/blockedUsers/{blockedUserId}",
    memory: "256MiB",
    timeoutSeconds: 60,
  },
  async (
    event: FirestoreEvent<
      QueryDocumentSnapshot | undefined,
      { uid: string; blockedUserId: string }
    >
  ) => {
    const snap = event.data;
    if (!snap) {
      logger.warn("onUserBlocked: No data in event");
      return;
    }

    const blockerUid = event.params.uid;
    const blockedUserId = event.params.blockedUserId;

    logger.info(
      `User ${blockerUid} blocked ${blockedUserId} — cleaning up waves and collabs`
    );

    // 1. Expire active/pending waves between the two users (both directions)
    const [wavesSentByBlocker, wavesSentByBlocked] = await Promise.all([
      db
        .collection("waves")
        .where("fromUserId", "==", blockerUid)
        .where("toUserId", "==", blockedUserId)
        .where("status", "in", ["sent", "mutual"])
        .get(),
      db
        .collection("waves")
        .where("fromUserId", "==", blockedUserId)
        .where("toUserId", "==", blockerUid)
        .where("status", "in", ["sent", "mutual"])
        .get(),
    ]);

    const allWaveDocs = [
      ...wavesSentByBlocker.docs,
      ...wavesSentByBlocked.docs,
    ];

    if (allWaveDocs.length > 0) {
      const expiredWaves = await batchProcess(
        allWaveDocs,
        () => ({
          status: "expired",
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        }),
        "onUserBlocked:waves"
      );
      logger.info(`Expired ${expiredWaves} waves between ${blockerUid} and ${blockedUserId}`);
    }

    // 2. Cancel pending/confirmed collabs involving both users
    // Query collabs where userIds array contains the blocker
    const collabsQuery = await db
      .collection("collabs")
      .where("userIds", "array-contains", blockerUid)
      .where("status", "in", ["pending", "confirmed"])
      .get();

    // Filter to only collabs that also include the blocked user
    const relevantCollabs = collabsQuery.docs.filter((doc) => {
      const userIds = doc.data().userIds as string[];
      return userIds.includes(blockedUserId);
    });

    if (relevantCollabs.length > 0) {
      const cancelledCollabs = await batchProcess(
        relevantCollabs,
        () => ({
          status: "cancelled",
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        }),
        "onUserBlocked:collabs"
      );
      logger.info(
        `Cancelled ${cancelledCollabs} collabs between ${blockerUid} and ${blockedUserId}`
      );
    }

    logger.info(
      `Block cleanup complete: ${blockerUid} -> ${blockedUserId}`
    );
  }
);
