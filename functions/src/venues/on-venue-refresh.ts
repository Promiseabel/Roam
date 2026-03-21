import * as admin from "firebase-admin";
import { onSchedule } from "firebase-functions/v2/scheduler";
import { defineSecret } from "firebase-functions/params";
import { logger } from "firebase-functions/v2";

const db = admin.firestore();

// Google Places API key stored in Secret Manager
const placesApiKey = defineSecret("PLACES_API_KEY");

const BATCH_SIZE = 50;
const STALE_DAYS = 7;

/**
 * onVenueRefresh — Scheduled daily at 03:00 UTC
 *
 * Queries venues where lastRefreshedAt is older than 7 days,
 * then refreshes each from the Google Places API (New).
 *
 * Processes in batches of 50 to respect Google Places API rate limits.
 * Per-venue error handling — one failure does not block others.
 * If a venue returns 404 (place closed), marks it but does not delete.
 *
 * SDD Section 5.8
 */
export const onVenueRefresh = onSchedule(
  {
    schedule: "every day 03:00",
    timeZone: "UTC",
    memory: "512MiB",
    timeoutSeconds: 300,
    secrets: [placesApiKey],
  },
  async () => {
    const cutoff = admin.firestore.Timestamp.fromDate(
      new Date(Date.now() - STALE_DAYS * 24 * 60 * 60 * 1000)
    );

    const staleVenues = await db
      .collection("venues")
      .where("lastRefreshedAt", "<", cutoff)
      .get();

    if (staleVenues.empty) {
      logger.info("onVenueRefresh: No stale venues found");
      return;
    }

    logger.info(
      `onVenueRefresh: Processing ${staleVenues.size} stale venues`
    );

    let successCount = 0;
    let failCount = 0;

    // Process in batches of 50
    for (let i = 0; i < staleVenues.docs.length; i += BATCH_SIZE) {
      const batch = staleVenues.docs.slice(i, i + BATCH_SIZE);

      const results = await Promise.allSettled(
        batch.map(async (venueDoc) => {
          const venueData = venueDoc.data();
          const placeId = venueData.placeId as string;

          try {
            const placeDetails = await fetchPlaceDetails(
              placeId,
              placesApiKey.value()
            );

            if (!placeDetails) {
              // Place not found — mark as possibly closed
              await venueDoc.ref.update({
                possibleClosure: true,
                lastRefreshedAt:
                  admin.firestore.FieldValue.serverTimestamp(),
              });
              logger.warn(
                `onVenueRefresh: Place ${placeId} not found — marked as possibly closed`
              );
              return;
            }

            // Update venue with fresh data
            await venueDoc.ref.update({
              name: placeDetails.displayName || venueData.name,
              address:
                placeDetails.formattedAddress || venueData.address,
              types: placeDetails.types || venueData.types,
              ...(placeDetails.photoUri && {
                photoUrl: placeDetails.photoUri,
              }),
              ...(placeDetails.location && {
                location: new admin.firestore.GeoPoint(
                  placeDetails.location.latitude,
                  placeDetails.location.longitude
                ),
              }),
              possibleClosure: false,
              lastRefreshedAt:
                admin.firestore.FieldValue.serverTimestamp(),
            });
          } catch (error) {
            logger.error(
              `onVenueRefresh: Failed to refresh venue ${placeId}`,
              { error }
            );
            throw error;
          }
        })
      );

      for (const result of results) {
        if (result.status === "fulfilled") {
          successCount++;
        } else {
          failCount++;
        }
      }

      // Small delay between batches to avoid rate limiting
      if (i + BATCH_SIZE < staleVenues.docs.length) {
        await new Promise((resolve) => setTimeout(resolve, 1000));
      }
    }

    logger.info(
      `onVenueRefresh: Complete. Success: ${successCount}, Failed: ${failCount}`
    );
  }
);

/**
 * Fetch place details from Google Places API (New).
 * Returns null if the place is not found.
 */
async function fetchPlaceDetails(
  placeId: string,
  apiKey: string
): Promise<PlaceDetails | null> {
  const url = `https://places.googleapis.com/v1/places/${placeId}`;
  const fields =
    "displayName,formattedAddress,types,photos,location";

  const response = await fetch(url, {
    method: "GET",
    headers: {
      "X-Goog-Api-Key": apiKey,
      "X-Goog-FieldMask": fields,
    },
  });

  if (response.status === 404) {
    return null;
  }

  if (!response.ok) {
    throw new Error(
      `Google Places API error: ${response.status} ${response.statusText}`
    );
  }

  const data = (await response.json()) as Record<string, unknown>;

  // Extract first photo reference if available
  let photoUri: string | undefined;
  const photos = data.photos as Array<Record<string, unknown>> | undefined;
  if (photos && photos.length > 0) {
    const photoName = photos[0].name as string;
    photoUri = `https://places.googleapis.com/v1/${photoName}/media?maxWidthPx=800&key=${apiKey}`;
  }

  const displayName = data.displayName as
    | Record<string, unknown>
    | undefined;
  const location = data.location as
    | { latitude: number; longitude: number }
    | undefined;

  return {
    displayName: (displayName?.text as string) || undefined,
    formattedAddress: data.formattedAddress as string | undefined,
    types: data.types as string[] | undefined,
    photoUri,
    location: location || undefined,
  };
}

interface PlaceDetails {
  displayName?: string;
  formattedAddress?: string;
  types?: string[];
  photoUri?: string;
  location?: { latitude: number; longitude: number };
}
