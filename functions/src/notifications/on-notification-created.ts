import * as admin from "firebase-admin";
import {
  onDocumentCreated,
  FirestoreEvent,
  QueryDocumentSnapshot,
} from "firebase-functions/v2/firestore";
import { logger } from "firebase-functions/v2";
import { getDocument } from "../utils/firestore-helpers";

const db = admin.firestore();

interface UserData {
  id: string;
  fcmToken?: string | null;
  firstName?: string;
}

/**
 * onNotificationCreated — Firestore onCreate trigger on notifications/{notificationId}
 *
 * Looks up the recipient's FCM token and sends a push notification.
 * Handles stale tokens by clearing them from the user document.
 *
 * SDD Section 5.5
 */
export const onNotificationCreated = onDocumentCreated(
  {
    document: "notifications/{notificationId}",
    memory: "256MiB",
    timeoutSeconds: 30,
  },
  async (
    event: FirestoreEvent<
      QueryDocumentSnapshot | undefined,
      { notificationId: string }
    >
  ) => {
    const snap = event.data;
    if (!snap) {
      logger.warn("onNotificationCreated: No data in event");
      return;
    }

    const notification = snap.data();
    const notificationId = snap.id;
    const userId = notification.userId as string;
    const type = notification.type as string;
    const title = (notification.title as string) ?? "";
    const body = (notification.body as string) ?? "";
    const payload = (notification.payload as Record<string, string>) ?? {};
    const imageUrl = notification.imageUrl as string | null;

    logger.info(
      `Notification created: ${notificationId} (type: ${type}) for user ${userId}`
    );

    // Look up recipient's FCM token
    const user = await getDocument<UserData>("users", userId);
    if (!user) {
      logger.warn(`User ${userId} not found, skipping FCM push`);
      return;
    }

    const fcmToken = user.fcmToken;
    if (!fcmToken) {
      logger.info(
        `User ${userId} has no FCM token, skipping push (notification persisted in Firestore)`
      );
      return;
    }

    // Build FCM message
    const message: admin.messaging.Message = {
      token: fcmToken,
      notification: {
        title,
        body,
        ...(imageUrl ? { imageUrl } : {}),
      },
      data: {
        ...payload,
        notificationId,
        type,
      },
      android: {
        notification: {
          channelId: "roam_default",
          priority: "high",
        },
      },
      apns: {
        payload: {
          aps: {
            sound: "default",
          },
        },
      },
    };

    try {
      await admin.messaging().send(message);
      logger.info(`FCM push sent for notification ${notificationId}`);
    } catch (error: unknown) {
      const errorCode =
        error instanceof Error && "code" in error
          ? (error as { code: string }).code
          : "";

      if (errorCode === "messaging/registration-token-not-registered") {
        // Stale token — clear it from the user document
        logger.warn(
          `Stale FCM token for user ${userId}, clearing from user document`
        );
        await db.collection("users").doc(userId).update({
          fcmToken: null,
        });
      } else {
        // Other FCM error — log but don't fail (notification is persisted)
        logger.error(
          `FCM push failed for notification ${notificationId}`,
          { error }
        );
      }
    }
  }
);
