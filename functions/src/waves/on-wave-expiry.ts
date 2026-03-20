import * as admin from "firebase-admin";
import { onSchedule } from "firebase-functions/v2/scheduler";
import { logger } from "firebase-functions/v2";
import { batchProcess } from "../utils/firestore-helpers";

const db = admin.firestore();

/**
 * onWaveExpiry — Scheduled every 5 minutes
 *
 * Queries waves with status 'sent' that have passed their expiresAt timestamp
 * and batch-updates them to status 'expired'. Idempotent — re-running on
 * already-expired waves is a no-op.
 *
 * SDD Section 5.1
 */
export const onWaveExpiry = onSchedule(
  {
    schedule: "every 5 minutes",
    memory: "256MiB",
    timeoutSeconds: 60,
  },
  async () => {
    const now = admin.firestore.Timestamp.now();

    const expiredWaves = await db
      .collection("waves")
      .where("status", "==", "sent")
      .where("expiresAt", "<=", now)
      .get();

    if (expiredWaves.empty) {
      logger.info("onWaveExpiry: No expired waves found");
      return;
    }

    const count = await batchProcess(
      expiredWaves.docs,
      () => ({
        status: "expired",
        deletedAt: admin.firestore.FieldValue.serverTimestamp(),
        deletedBy: "system",
      }),
      "onWaveExpiry"
    );

    logger.info(`onWaveExpiry: Expired ${count} waves`);
  }
);
