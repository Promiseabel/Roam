import * as admin from "firebase-admin";
import {
  onDocumentCreated,
  FirestoreEvent,
  QueryDocumentSnapshot,
} from "firebase-functions/v2/firestore";
import { logger } from "firebase-functions/v2";
import { createNotification } from "../utils/notification-helpers";

const db = admin.firestore();

/**
 * onWaveCreated — Firestore onCreate trigger on waves/{waveId}
 *
 * Detects mutual waves: when a new wave is created, checks if a reciprocal
 * wave exists (same venue, opposite direction, status 'sent'). If found,
 * marks both waves as 'mutual' in a transaction. Creates notifications
 * for wave_mutual (both users) or wave_received (recipient only).
 *
 * SDD Section 5.4
 */
export const onWaveCreated = onDocumentCreated(
  {
    document: "waves/{waveId}",
    memory: "256MiB",
    timeoutSeconds: 30,
  },
  async (
    event: FirestoreEvent<QueryDocumentSnapshot | undefined, { waveId: string }>
  ) => {
    const snap = event.data;
    if (!snap) {
      logger.warn("onWaveCreated: No data in event");
      return;
    }

    const newWave = snap.data();
    const newWaveId = snap.id;

    const fromUserId = newWave.fromUserId as string;
    const toUserId = newWave.toUserId as string;
    const venueId = newWave.venueId as string;
    const fromUserName = (newWave.fromUserName as string) ?? "Someone";
    const venueName = (newWave.venueName as string) ?? "a venue";

    logger.info(
      `Wave created: ${newWaveId} from ${fromUserId} to ${toUserId} at ${venueId}`
    );

    // Query for reciprocal wave
    const reciprocalQuery = await db
      .collection("waves")
      .where("fromUserId", "==", toUserId)
      .where("toUserId", "==", fromUserId)
      .where("venueId", "==", venueId)
      .where("status", "==", "sent")
      .limit(1)
      .get();

    if (!reciprocalQuery.empty) {
      // Mutual wave detected — update both in a transaction
      const reciprocalSnap = reciprocalQuery.docs[0];
      const reciprocalWaveId = reciprocalSnap.id;
      const reciprocalData = reciprocalSnap.data();
      const reciprocalFromUserName =
        (reciprocalData.fromUserName as string) ?? "Someone";

      logger.info(
        `Mutual wave detected: ${newWaveId} <-> ${reciprocalWaveId}`
      );

      await db.runTransaction(async (transaction) => {
        // Re-read both documents inside the transaction
        const newRef = db.collection("waves").doc(newWaveId);
        const recipRef = db.collection("waves").doc(reciprocalWaveId);
        const newDoc = await transaction.get(newRef);
        const recipDoc = await transaction.get(recipRef);

        // Only proceed if both still exist and are in 'sent' status
        if (
          newDoc.exists &&
          recipDoc.exists &&
          newDoc.data()?.status === "sent" &&
          recipDoc.data()?.status === "sent"
        ) {
          const mutualUpdate = {
            status: "mutual",
            mutualAt: admin.firestore.FieldValue.serverTimestamp(),
          };
          transaction.update(newRef, mutualUpdate);
          transaction.update(recipRef, mutualUpdate);
        } else {
          logger.warn("Mutual wave update skipped: status already changed");
        }
      });

      // Auto-create spontaneous collab
      const userIds = [fromUserId, toUserId].sort();
      const collabRef = db.collection("collabs").doc();
      const collabId = collabRef.id;

      const now = admin.firestore.Timestamp.now();
      const twoHoursMs = 2 * 60 * 60 * 1000;
      const expiresAt = admin.firestore.Timestamp.fromMillis(
        now.toMillis() + twoHoursMs
      );

      // Get user photos from wave data
      const fromUserPhotoUrl =
        (newWave.fromUserPhotoUrl as string) ?? null;
      const toUserPhotoUrl =
        (reciprocalData.fromUserPhotoUrl as string) ?? null;
      const toUserName = reciprocalFromUserName;

      await collabRef.set({
        userIds,
        proposerId: fromUserId,
        waveId: newWaveId,
        where: venueName,
        when: "Now",
        format: "other",
        status: "active",
        origin: "spontaneous",
        proposerName: fromUserName,
        recipientName: toUserName,
        proposerPhotoUrl: fromUserPhotoUrl,
        recipientPhotoUrl: toUserPhotoUrl,
        chatId: collabId,
        note: null,
        parentCollabId: null,
        lastMessageText: null,
        lastMessageAt: null,
        confirmedAt: null,
        inactiveAt: null,
        expiresAt,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        deletedAt: null,
      });

      // Create system_welcome message
      await db.collection("messages").add({
        collabId,
        senderId: "system",
        senderName: "Roam",
        senderPhotoUrl: null,
        text: `You're both at ${venueName} right now. Say hey!`,
        type: "system_welcome",
        imageUrl: null,
        readAt: null,
        deletedAt: null,
        sentAt: admin.firestore.FieldValue.serverTimestamp(),
      });

      logger.info(
        `Spontaneous collab created: ${collabId} for wave ${newWaveId}`
      );

      // Notify both users about the mutual wave
      await Promise.allSettled([
        createNotification({
          userId: fromUserId,
          type: "mutualWave",
          title: "It's mutual!",
          body: `You and ${reciprocalFromUserName} waved at each other at ${venueName}`,
          payload: {
            waveId: newWaveId,
            venueId,
            collabId,
          },
        }),
        createNotification({
          userId: toUserId,
          type: "mutualWave",
          title: "It's mutual!",
          body: `You and ${fromUserName} waved at each other at ${venueName}`,
          payload: {
            waveId: reciprocalWaveId,
            venueId,
            collabId,
          },
        }),
      ]);

      logger.info(`Mutual wave notifications sent for ${newWaveId}`);
    } else {
      // No reciprocal wave — notify recipient of incoming wave
      await createNotification({
        userId: toUserId,
        type: "waveReceived",
        title: "New wave!",
        body: `${fromUserName} waved at you at ${venueName}`,
        payload: {
          waveId: newWaveId,
          venueId,
        },
      });

      logger.info(`Wave received notification sent to ${toUserId}`);
    }
  }
);
