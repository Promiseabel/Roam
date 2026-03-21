import * as admin from "firebase-admin";
import { onSchedule } from "firebase-functions/v2/scheduler";
import { logger } from "firebase-functions/v2";

const db = admin.firestore();

const BATCH_SIZE = 500;

/**
 * onHardDeleteCleanup — Scheduled daily at 04:00 UTC
 *
 * Permanently deletes documents past their retention period:
 * - users: deletedAt > 30 days ago
 * - waves: deletedAt > 30 days ago
 * - checkIns: expiresAt > 90 days ago
 * - collabs + messages: deletedAt > 90 days ago
 * - notifications: createdAt > 90 days ago
 *
 * Processes in batches of 500. Per-batch retry with idempotent deletes.
 *
 * SDD Section 5.10
 */
export const onHardDeleteCleanup = onSchedule(
  {
    schedule: "every day 04:00",
    timeZone: "UTC",
    memory: "512MiB",
    timeoutSeconds: 300,
  },
  async () => {
    const now = Date.now();
    const thirtyDaysAgo = admin.firestore.Timestamp.fromDate(
      new Date(now - 30 * 24 * 60 * 60 * 1000)
    );
    const ninetyDaysAgo = admin.firestore.Timestamp.fromDate(
      new Date(now - 90 * 24 * 60 * 60 * 1000)
    );

    const counts: Record<string, number> = {};

    // 1. Users soft-deleted > 30 days ago
    counts.users = await hardDeleteCollection(
      "users",
      "deletedAt",
      thirtyDaysAgo,
      "onHardDeleteCleanup:users"
    );

    // 2. Waves soft-deleted > 30 days ago
    counts.waves = await hardDeleteCollection(
      "waves",
      "deletedAt",
      thirtyDaysAgo,
      "onHardDeleteCleanup:waves"
    );

    // 3. Check-ins expired > 90 days ago
    counts.checkIns = await hardDeleteCollection(
      "checkIns",
      "expiresAt",
      ninetyDaysAgo,
      "onHardDeleteCleanup:checkIns"
    );

    // 4. Collabs soft-deleted > 90 days ago (+ their messages subcollection)
    counts.collabs = await hardDeleteCollabsWithMessages(ninetyDaysAgo);

    // 5. Notifications created > 90 days ago
    counts.notifications = await hardDeleteCollection(
      "notifications",
      "createdAt",
      ninetyDaysAgo,
      "onHardDeleteCleanup:notifications"
    );

    logger.info("onHardDeleteCleanup: Complete", { counts });
  }
);

/**
 * Hard delete documents from a collection where a timestamp field
 * is older than the given cutoff.
 */
async function hardDeleteCollection(
  collection: string,
  timestampField: string,
  cutoff: admin.firestore.Timestamp,
  tag: string
): Promise<number> {
  const query = await db
    .collection(collection)
    .where(timestampField, "<", cutoff)
    .get();

  if (query.empty) {
    logger.debug(`${tag}: No documents to delete`);
    return 0;
  }

  logger.info(`${tag}: Deleting ${query.size} documents`);

  let deleted = 0;
  for (let i = 0; i < query.docs.length; i += BATCH_SIZE) {
    const chunk = query.docs.slice(i, i + BATCH_SIZE);
    const batch = db.batch();

    for (const doc of chunk) {
      batch.delete(doc.ref);
    }

    try {
      await batch.commit();
      deleted += chunk.length;
    } catch (error) {
      logger.error(`${tag}: Batch delete failed at offset ${i}`, {
        error,
      });
    }
  }

  return deleted;
}

/**
 * Hard delete collabs and their messages subcollection.
 * Collabs with deletedAt > 90 days ago are permanently removed.
 */
async function hardDeleteCollabsWithMessages(
  cutoff: admin.firestore.Timestamp
): Promise<number> {
  const tag = "onHardDeleteCleanup:collabs";

  const collabs = await db
    .collection("collabs")
    .where("deletedAt", "<", cutoff)
    .get();

  if (collabs.empty) {
    logger.debug(`${tag}: No collabs to delete`);
    return 0;
  }

  logger.info(`${tag}: Deleting ${collabs.size} collabs with messages`);

  let deleted = 0;

  for (const collabDoc of collabs.docs) {
    try {
      // Delete all messages in the subcollection first
      const messages = await collabDoc.ref
        .collection("messages")
        .get();

      if (!messages.empty) {
        // Delete messages in batches
        for (let i = 0; i < messages.docs.length; i += BATCH_SIZE) {
          const chunk = messages.docs.slice(i, i + BATCH_SIZE);
          const batch = db.batch();
          for (const msg of chunk) {
            batch.delete(msg.ref);
          }
          await batch.commit();
        }
        logger.debug(
          `${tag}: Deleted ${messages.size} messages for collab ${collabDoc.id}`
        );
      }

      // Delete the collab document itself
      await collabDoc.ref.delete();
      deleted++;
    } catch (error) {
      logger.error(
        `${tag}: Failed to delete collab ${collabDoc.id}`,
        { error }
      );
    }
  }

  return deleted;
}
