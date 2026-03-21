import * as admin from "firebase-admin";
import { onCall, HttpsError } from "firebase-functions/v2/https";
import { logger } from "firebase-functions/v2";
import { defineString } from "firebase-functions/params";
// eslint-disable-next-line @typescript-eslint/no-var-requires
const { RtcTokenBuilder, RtcRole } = require("agora-token");

const db = admin.firestore();

// Agora credentials from environment config
const agoraAppId = defineString("AGORA_APP_ID");
const agoraAppCertificate = defineString("AGORA_APP_CERTIFICATE");

/**
 * generateAgoraToken — HTTP callable
 *
 * Generates a short-lived Agora RTC token for voice/video calls.
 * Verifies the caller is a participant of the collab and the collab
 * status is 'confirmed' or 'active'.
 *
 * SDD Section 8.4
 */
export const generateAgoraToken = onCall(
  {
    memory: "256MiB",
    timeoutSeconds: 10,
  },
  async (request) => {
    // Verify authentication
    if (!request.auth) {
      throw new HttpsError("unauthenticated", "Must be authenticated");
    }

    const uid = request.auth.uid;
    const collabId = request.data?.collabId as string;

    if (!collabId) {
      throw new HttpsError("invalid-argument", "collabId is required");
    }

    // Read collab and verify access
    const collabSnap = await db.collection("collabs").doc(collabId).get();
    if (!collabSnap.exists) {
      throw new HttpsError("not-found", "Collab not found");
    }

    const collab = collabSnap.data()!;
    const userIds = collab.userIds as string[];
    const status = collab.status as string;

    // Verify caller is a participant
    if (!userIds.includes(uid)) {
      throw new HttpsError(
        "permission-denied",
        "Not a participant of this collab"
      );
    }

    // Verify collab status allows calls
    if (status !== "confirmed" && status !== "active") {
      throw new HttpsError(
        "failed-precondition",
        "Calls are only available on confirmed or active collabs"
      );
    }

    // Generate token
    const channelName = `collab_${collabId}`;
    const role = RtcRole.PUBLISHER;
    const tokenExpirationInSeconds = 3600; // 1 hour
    const privilegeExpirationInSeconds = 3600;

    const appId = agoraAppId.value();
    const appCertificate = agoraAppCertificate.value();

    const token = RtcTokenBuilder.buildTokenWithUid(
      appId,
      appCertificate,
      channelName,
      0, // uid 0 = dynamic user assignment
      role,
      tokenExpirationInSeconds,
      privilegeExpirationInSeconds
    );

    logger.info(
      `Agora token generated for collab ${collabId} by user ${uid}`
    );

    return {
      token,
      channelName,
      appId,
    };
  }
);
