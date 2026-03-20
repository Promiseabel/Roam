import * as admin from "firebase-admin";
import { logger } from "firebase-functions/v2";

const db = admin.firestore();

/**
 * Process documents in batches using Firestore batch writes.
 *
 * Each batch can contain up to 499 operations (Firestore limit is 500).
 * Processing continues even if individual batches fail.
 *
 * @param docs - Array of document snapshots to process
 * @param updateFn - Function that returns the update data for each document
 * @param tag - Logging tag for identifying the caller
 * @returns Number of successfully processed documents
 */
export async function batchProcess(
  docs: admin.firestore.QueryDocumentSnapshot[],
  updateFn: (
    doc: admin.firestore.QueryDocumentSnapshot
  ) => Record<string, unknown> | null,
  tag: string
): Promise<number> {
  const BATCH_SIZE = 499;
  let processed = 0;

  for (let i = 0; i < docs.length; i += BATCH_SIZE) {
    const chunk = docs.slice(i, i + BATCH_SIZE);
    const batch = db.batch();
    let opsInBatch = 0;

    for (const doc of chunk) {
      const data = updateFn(doc);
      if (data !== null) {
        batch.update(doc.ref, data);
        opsInBatch++;
      }
    }

    if (opsInBatch > 0) {
      try {
        await batch.commit();
        processed += opsInBatch;
      } catch (error) {
        logger.error(`[${tag}] Batch commit failed for chunk starting at ${i}`, {
          error,
        });
      }
    }
  }

  return processed;
}

/**
 * Read a typed Firestore document by collection and ID.
 *
 * @returns The document data or null if not found
 */
export async function getDocument<T extends admin.firestore.DocumentData>(
  collection: string,
  docId: string
): Promise<(T & { id: string }) | null> {
  const snap = await db.collection(collection).doc(docId).get();
  if (!snap.exists) return null;
  return { id: snap.id, ...snap.data() } as T & { id: string };
}

/**
 * Get the Firestore instance for direct access.
 */
export function getDb(): admin.firestore.Firestore {
  return db;
}
