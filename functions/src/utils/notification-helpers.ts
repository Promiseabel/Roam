import * as admin from "firebase-admin";
import { logger } from "firebase-functions/v2";

const db = admin.firestore();

/**
 * Notification types matching the Dart client's NotificationType enum names.
 * These MUST match the Dart enum's `.name` property (camelCase).
 */
export type NotificationType =
  | "waveReceived"
  | "mutualWave"
  | "collabRequest"
  | "collabConfirmed"
  | "collabReminder"
  | "newMessage"
  | "eventStartingSoon";

interface CreateNotificationParams {
  userId: string;
  type: NotificationType;
  title: string;
  body: string;
  payload?: Record<string, string>;
  imageUrl?: string;
}

/**
 * Create a notification document in Firestore.
 *
 * This triggers the onNotificationCreated function which handles FCM dispatch.
 */
export async function createNotification(
  params: CreateNotificationParams
): Promise<string> {
  const { userId, type, title, body, payload, imageUrl } = params;

  const docRef = await db.collection("notifications").add({
    userId,
    type,
    title,
    body,
    payload: payload ?? {},
    imageUrl: imageUrl ?? null,
    readAt: null,
    deletedAt: null,
    createdAt: admin.firestore.FieldValue.serverTimestamp(),
  });

  logger.info(`Notification created: ${type} for user ${userId}`, {
    notificationId: docRef.id,
  });

  return docRef.id;
}
