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
 * onMessageCreated — Firestore onCreate trigger on messages/{messageId}
 *
 * Updates the parent collab's lastMessageText and lastMessageAt.
 * Creates a notification for the other participant.
 * Skips system messages.
 *
 * SDD Section 5.6
 */
export const onMessageCreated = onDocumentCreated(
  {
    document: "messages/{messageId}",
    memory: "256MiB",
    timeoutSeconds: 30,
  },
  async (
    event: FirestoreEvent<QueryDocumentSnapshot | undefined, { messageId: string }>
  ) => {
    const snap = event.data;
    if (!snap) return;

    const message = snap.data();
    const messageType = message.type as string;
    const senderId = message.senderId as string;
    const collabId = message.collabId as string;
    const text = message.text as string;
    const senderName = (message.senderName as string) ?? "Someone";

    // Skip system messages — no notification or collab update needed
    if (messageType.startsWith("system")) {
      logger.info(`Skipping system message: ${snap.id}`);
      return;
    }

    // Update parent collab with last message info
    const collabRef = db.collection("collabs").doc(collabId);
    const collabSnap = await collabRef.get();

    if (!collabSnap.exists) {
      logger.warn(`Collab not found for message: ${collabId}`);
      return;
    }

    const truncatedText =
      text.length > 100 ? text.substring(0, 100) + "..." : text;

    await collabRef.update({
      lastMessageText: truncatedText,
      lastMessageAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    // Notify the OTHER participant
    const collab = collabSnap.data()!;
    const userIds = collab.userIds as string[];
    const recipientId = userIds.find((id: string) => id !== senderId);

    if (recipientId) {
      await createNotification({
        userId: recipientId,
        type: "newMessage",
        title: senderName,
        body: truncatedText,
        payload: { collabId },
        imageUrl: (message.senderPhotoUrl as string) ?? undefined,
      });
    }

    logger.info(`Message sync complete: ${snap.id} in collab ${collabId}`);
  }
);
