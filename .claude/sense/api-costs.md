# API Cost Strategy & Alternatives

## Current Setup (Dev/Launch)
- Google Maps SDK for map rendering (10,000 free Essentials calls/mo)
- Google Places API for venue search/autocomplete/details (Pro SKU, paid)
- Firestore-first caching (7-day TTL) minimizes API calls
- API key via `--dart-define=PLACES_API_KEY=<key>`

## Google Maps Platform Pricing (Post-Feb 2025)
- $200/mo free credit was REMOVED in Feb 2025
- Essentials SKUs: 10,000 free calls/mo, then pay-as-you-go
- Nearby Search is a "Pro" SKU (not in free tier)
- Starter plan: $100/mo for 50K calls
- Essentials plan: $275/mo for 100K calls

## Migration Plan (When Costs Matter)

### Phase 1: Swap venue data to Foursquare Places API
- 100M+ POIs, richer social/venue data than Google (bars, cafes, restaurants)
- Free tier for testing, custom pricing for production
- Only changes VenueRepositoryImpl — rest of app untouched
- Better fit for a social discovery app like Roam

### Phase 2: Pre-seed with Overture Maps (free bulk data)
- 64M+ venues from Meta/Microsoft/AWS/TomTom, completely free
- Bulk GeoParquet download — import into Firestore for target cities
- Eliminates runtime API calls for known areas
- Combine with Foursquare for autocomplete/fresh data

### Phase 3 (Optional): Replace Google Maps widget
- flutter_map + OpenStreetMap tiles = zero map rendering cost
- Less polished than Google Maps, more setup
- Consider Mapbox as middle ground (free tier + custom styling)

## Architecture Note
VenueRepository interface isolates all Places API usage.
Swapping providers only touches VenueRepositoryImpl — no other files.
