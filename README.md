# Emerald of the Equator

Tourism discovery and management platform focused on São Tomé and Príncipe.

## Stack

- Cloudflare Workers with static asset delivery
- Cloudflare D1
- HTML, Tailwind CSS and JavaScript
- MapLibre GL JS for verified destination map markers

## Repository layout

- `public/index.html` — public destination discovery, tour catalogue and booking enquiry interface
- `public/admin.html` — authenticated administrator workspace
- `public/` — static browser assets
- `worker.js` — API and static asset entry point
- `schema.sql` — complete D1 schema for a new database
- `migrations/0002_admin_auth.sql` — authentication tables for an existing database
- `seed.sql` — starter/demo records; review before using
- `wrangler.toml` — Worker, assets and D1 configuration

## Setup

### Fresh D1 database

The current `schema.sql` is the complete schema for a new database. It includes destinations, bookings, administrator authentication, accommodation listings and tourism providers. The current `seed.sql` adds researched destination records and unverified accommodation/provider candidates.

1. Install dependencies: `npm install`.
2. Authenticate Wrangler: `npx wrangler login`.
3. Confirm that the D1 database `tourism-db` already exists and that its real ID is configured in `wrangler.toml`.
4. For a confirmed empty database only, run `npm run db:bootstrap`. This runs the complete schema first and then imports the starter records.
5. Verify the tables and starter record counts in D1 before proceeding.
6. Set the one-time administrator setup secret: `npx wrangler secret put ADMIN_SETUP_TOKEN`.
7. Deploy the Worker and create the first administrator using the instructions below.

`npm run db:bootstrap` is intended only for a new/empty database. Do not use it to upgrade an existing database. For an existing earlier database, inspect its current schema and apply only the missing additive migrations in order; never rerun an `ALTER TABLE` migration that has already been applied.

### Initialize D1 from the Cloudflare Dashboard (no local terminal)

For this repository's fresh/empty `tourism-db`, you can initialize the database directly in the Cloudflare dashboard:

1. Open **Workers & Pages → D1 SQL Database → tourism-db → Console**.
2. Open [`bootstrap.sql`](https://github.com/tlegit588-cmd/tourism-management-system/blob/main/bootstrap.sql) in GitHub and switch to the **Raw** view.
3. Copy the complete SQL file, paste it into the D1 Console, and select **Execute**.
4. Wait for execution to finish, then run the verification query below.

Run this only once against the confirmed empty database. The script creates the complete schema and imports the starter catalogue; it does not publish accommodation or provider candidates. Do not run the separate migrations after this fresh bootstrap.

Verify the imported tables and counts in the D1 Console:

```sql
SELECT name FROM sqlite_master WHERE type='table' ORDER BY name;
SELECT 'destinations' AS table_name, COUNT(*) AS total FROM destinations
UNION ALL SELECT 'accommodations', COUNT(*) FROM accommodations
UNION ALL SELECT 'tourism_providers', COUNT(*) FROM tourism_providers;
```

Expected starter counts: 13 destinations, 22 accommodation candidates and 14 tourism-provider candidates. All accommodation and provider candidates remain pending review and unpublished.

### Database commands

- `npm run db:setup` — create tables/indexes from the complete schema.
- `npm run db:seed` — add researched starter records; does not delete existing rows.
- `npm run db:bootstrap` — run schema then seed; fresh/empty databases only.
- `npm run db:migrate:auth` through `npm run db:migrate:providers` — targeted upgrades for the matching older schema only.

## First administrator

After deploying the Worker and applying the schema/migration, create a long random setup token and save it as the Worker secret `ADMIN_SETUP_TOKEN`. Send one request to `POST /api/admin/setup` with JSON `{"email":"your-admin-email","password":"a-unique-password-at-least-12-characters"}` and header `x-admin-setup-token: YOUR_SETUP_TOKEN`. The endpoint works only while no administrator exists. Store the setup token safely; remove or rotate the secret after the first administrator is created.

Sign in with `POST /api/admin/login` and JSON `{"email":"...","password":"..."}`. The Worker sets an HttpOnly, Secure, SameSite=Strict session cookie. Check the session with `GET /api/admin/me` and end it with `POST /api/admin/logout`.

## API access

Public:
- GET `/api/health`
- GET `/api/destinations`
- GET `/api/packages`
- GET `/api/guides` (public profile fields only)
- POST `/api/bookings` (creates a pending booking request)

Administrator session required:
- GET `/api/admin/me`
- POST `/api/admin/logout`
- GET `/api/bookings`
- PATCH `/api/bookings/:id`
- POST `/api/guides`
- GET `/api/customers`
- GET `/api/reports`
- POST/DELETE `/api/admin/tours`

## Security implemented in this sprint

- Passwords hashed with PBKDF2-SHA-256 and per-password random salts.
- Opaque random session tokens; only SHA-256 token hashes are stored in D1.
- HttpOnly, Secure, SameSite=Strict session cookie.
- One-time, secret-gated first administrator setup.
- Login attempt throttling by Cloudflare client IP.
- Admin-only access to bookings, customer records, reports, guide creation and tour management.
- Public guide endpoint excludes email and phone.
- Same-origin checks for state-changing browser requests; no wildcard CORS.
- Input validation, bounded request body size and generic server errors.
- Booking seat decrement and booking/customer writes executed in one D1 batch; cancellation restores seats only once.
- Tours with booking history cannot be deleted.

## Important remaining work

This is a security foundation, not a complete production security audit. Add monitoring, backup/restore procedures, formal privacy and retention policies, payment-provider integration (if needed), and end-to-end tests before accepting real customer data or payments. The public and administrator interfaces are now wired to the API endpoints in this repository. They still require browser-based end-to-end testing against a configured local D1 database before production use.

The D1 database ID is configured in `wrangler.toml`. Never commit secrets or credentials.

## Frontend pages

- Public website: `/`
- Administrator workspace: `/admin.html`
- The public catalogue filters destination and tour listings to São Tomé and Príncipe. Seed records are illustrative; verify every listing and operator before publication.
- Booking enquiries are pending requests only; the current interface does not collect payment or guarantee availability.

## Sprint 1.4 frontend improvements

- Added destination search and destination-category filtering.
- Added tour search, category filtering and price/name sorting.
- Added destination and tour detail dialogs, including itinerary display when available.
- Added a dedicated booking-enquiry confirmation dialog with a reference code and a clear pending-confirmation notice.
- Kept the public catalogue restricted to São Tomé and Príncipe.
- Map exploration is intentionally deferred: the current destination schema has no latitude/longitude fields, and map pins must use verified coordinates rather than guessed locations.

## Sprint 1.5 — Destination management and map

- Destination records now support latitude, longitude, a public map-marker verification flag, and internal verification notes.
- Administrators can create and edit São Tomé and Príncipe destination records from the dashboard.
- The public MapLibre map displays only records explicitly marked as location-verified and containing valid coordinate pairs.
- Unverified destinations remain in the destination catalogue but do not receive a map marker.
- The map uses OpenStreetMap raster tiles and includes contributor attribution. Review the OpenStreetMap tile usage policy and select an appropriate hosted tile provider before high-traffic production use.

### Database update

For an existing database created before Sprint 1.5, apply the additive migration after configuring a local or remote D1 database:

```bash
npm run db:migrate:destinations
```

For a brand-new database, `schema.sql` already contains the coordinate columns; do not run migration `0003` again.

### Coordinate verification

Enter latitude and longitude from a reliable mapping source. Tick the verification checkbox only after checking the location. Do not use approximate coordinates as published markers. The migration adds the fields but does not automatically geocode existing destinations or mark any existing coordinates as verified.

## Project direction

The first release focuses on São Tomé and Príncipe: destinations, attractions, accommodation, tour operators, guides, booking enquiries and an administrator workspace. International expansion can follow after the local platform is stable.

## Sprint 1.6 — Tourism content and destination verification

The starter catalogue contains 13 researched destination listings across both islands. Sprint 1.7 added checked map points for all six Príncipe entries:
Lagoa Azul, Roça Monte Café, Bom Sucesso Botanical Garden, Obô Natural Park,
Pico Cão Grande, São Nicolau Waterfall, Ilhéu das Rolas, Roça Sundy, Praia Banana,
Praia Grande, Pico Papagaio, Oquepipi Waterfall and Santo António.

- Descriptions are based on the national tourism portal (turismo.gov.st).
- São Tomé coordinate sources are recorded in each record's internal `location_notes`
  and include PTRS point records. Príncipe coordinate sources include geotagged
  Wikimedia Commons records, OpenStreetMap features surfaced by Mapcarta, a
  peer-reviewed geosite study, and the UK Government toponymic factfile.
- `location_verified=1` means the map point was checked against the cited
  geographic source. Some pins are feature points or representative town/landmark
  points, not surveyed boundaries. This flag does not certify opening hours, access,
  safety conditions, facilities, operator quality or current availability.
- Prices are set to zero as an undisclosed/unknown value; no ratings, trip durations,
  seasons or stock photos are fabricated. Confirm local access and conditions before
  publishing visitor instructions.
- The seed file intentionally does not create fictitious tour packages or guide
  profiles. Add real operators, guides and bookable experiences only after direct
  verification and consent.
- `seed.sql` is for a new/empty database or deliberate manual seeding. It only adds
  rows; it does not clean existing demo records. Back up and review an existing D1
  database before any cleanup or re-seeding.

Research sources:
- Official national tourism portal: https://turismo.gov.st/en
- Official Príncipe destination guide: https://turismo.gov.st/en/principe-island
- UNESCO — Príncipe Biosphere Reserve: https://www.unesco.org/en/mab/island-principe
- PTRS destination map: https://ptrs-st.org/guia-sao-tome-e-principe/

## Sprint 1.7 — Príncipe coordinates and destination media

- Added coordinate references for Roça Sundy, Praia Banana, Praia Grande,
  Pico Papagaio, Oquê Pipi Waterfall and Santo António.
- Geographic source and point limitations are stored in each destination's
  internal `location_notes`. Praia Grande uses an OpenStreetMap feature point;
  Oquê Pipi uses coordinates published in a peer-reviewed geosite study;
  Santo António uses the UK Government toponymic factfile.
- Added image attribution metadata: `image_credit`, `image_license`,
  `image_source_url` and `image_license_url`. Public cards and detail dialogs
  display the photographer/source and licence links.
- Four Príncipe listings have images with explicit Creative Commons licences:
  Roça Sundy (CC BY-SA 4.0), Praia Banana (CC BY-SA 3.0), Pico Papagaio
  (CC BY 2.0) and Santo António (CC BY 2.0).
- Praia Grande and Oquê Pipi remain image-free until a destination-specific
  photograph with confirmed reuse rights is available. Official tourism/park
  photographs were located but no clear reuse licence was found in the reviewed
  source pages, so they were not copied into the catalogue.
- Admins can enter an image URL, creator credit, licence name, source page and
  licence URL. The Worker accepts only HTTP/HTTPS image and attribution URLs.

### Database update

For an existing database created before Sprint 1.7, apply the additive migration once:

```bash
npm run db:migrate:media
```

For a brand-new database, `schema.sql` already contains the media columns and
`seed.sql` includes the updated destination data; do not run migration 0004.
The seed file only inserts records and applies destination updates; it does not
delete existing records. Back up and review existing D1 data before seeding.

## Sprint 1.8 — Accommodation directory

- Added a dedicated accommodation table for hotels, eco-lodges, guesthouses,
  resorts, heritage stays, apartments/villas and hostels on both islands.
- Added public and administrator API endpoints. The public API returns only
  records with both `listing_status='published'` and `is_verified=1`.
- The admin dashboard can create and edit listings, set their review status,
  record amenities, rates/currency, property contact/booking links, image credits
  and licence, location coordinates and internal verification notes.
- Publishing is blocked until the property is marked verified. Verifying a map
  location requires both latitude and longitude. Property verification and
  coordinate verification are separate checks.
- The starter seed includes accommodation candidates from the official national
  accommodation directory. They are all `pending_review`, have no invented
  rates, contact details, amenities or photos, and are not publicly bookable.
  Administrators must confirm current operation and direct property details before
  publishing. The source directory is https://visitsaotomeprincipe.st/en/node/25.

### Database update

For an existing database, apply the additive migration once:

```bash
npm run db:migrate:accommodations
```

For a brand-new database, use the updated `schema.sql` and then `seed.sql`;
do not run migration 0005 after creating the schema. The seed uses
`INSERT OR IGNORE` and does not delete existing data. See
[`docs/accommodation-directory-register.md`](docs/accommodation-directory-register.md)
for the 22 candidate properties and the publishing checklist.


## Sprint 1.9 — Accommodation verification and onboarding

- Reviewed official operator pages for Omali, Praia Inhame, Sundy Praia, Bom Bom,
  Belo Monte and Roça Sundy. Added only operator-published descriptions, contact
  details and amenity claims to the corresponding candidate records.
- Added migration `0006_accommodation_verification_enrichment.sql` for existing
  databases and matching idempotent updates in `seed.sql` for new databases.
- All enriched properties remain `pending_review` and `is_verified=0`: website
  evidence does not replace direct operator confirmation or final administrator review.
- Roça Sundy is explicitly flagged as temporarily closed for refurbishment by its
  operator; it must remain unpublished until reopening is confirmed.
- The admin accommodation list now surfaces contact and source links to support
  follow-up. No rates, photographs, coordinates or direct-confirmation claims were added.

For an existing database that already has Sprint 1.8 accommodation records, apply
this additive update once:

```bash
npm run db:migrate:accommodation-verification
```

For a new database, the same operator-sourced updates are included at the end of
`seed.sql`; do not run migration 0006 after seeding the fresh schema.


## Sprint 2.0 — Tour operators, local guides and experience providers

- Added a dedicated `tourism_providers` directory for tour operators, local guides, experience providers and community organisations.
- Admin endpoints: `GET/POST /api/admin/providers` and `PATCH /api/admin/providers/:id`.
- Public endpoint: `GET /api/providers` returns only records that are verified, published and have profile permission.
- Public email, phone and WhatsApp are withheld unless explicit contact-sharing consent is recorded.
- Publishing requires verification, profile permission, a confirmation date, a representative and a verification method. Directory research alone is not verification.
- Existing `guides` records and APIs remain unchanged for backward compatibility; new onboarding uses the dedicated table.
- Fourteen candidate organisations are imported as `pending_review`, without contact data or profile consent. Individual guide names and phone numbers are not imported from directories without direct permission.

For an existing database with migration 0006 applied, run `npm run db:migrate:providers` once. For a new database, use updated `schema.sql` and `seed.sql`; do not run migration 0007 again. See `docs/provider-onboarding-register.md`.
