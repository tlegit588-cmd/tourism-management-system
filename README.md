# Emerald of the Equator

Tourism discovery and management platform focused on Sao Tome and Principe.

## Stack

- Cloudflare Workers with static asset delivery
- Cloudflare D1
- HTML, Tailwind CSS and JavaScript
- MapLibre GL JS (planned integration)

## Repository layout

- `public/` — browser application
- `worker.js` — API and static asset entry point
- `schema.sql` — D1 database schema
- `seed.sql` — starter/demo records
- `wrangler.toml` — Cloudflare Worker, assets and D1 configuration

## Setup

1. Install Node.js (LTS).
2. Run `npm install`.
3. Authenticate with `npx wrangler login`.
4. Create the D1 database: `npx wrangler d1 create tourism-db`.
5. Copy the returned database ID into `wrangler.toml`, replacing the placeholder.
6. Apply the schema: `npm run db:setup`.
7. Review `seed.sql` before running it. It currently contains sample destinations outside Sao Tome and Principe and illustrative guide records. Do not use those records as verified production listings.
8. Start locally with `npm run dev`.
9. Deploy with `npm run deploy` only after the security and production-readiness checklist below is complete.

## API currently scaffolded

- GET `/api/health`
- GET `/api/destinations`
- GET `/api/packages`
- GET/POST `/api/bookings`
- PATCH `/api/bookings/:id`
- GET/POST `/api/guides`
- GET `/api/customers`
- GET `/api/reports`
- POST/DELETE `/api/admin/tours`

## Production-readiness warning

This repository begins from an uploaded prototype. The current API does not yet enforce administrator authentication/authorization, exposes customer and booking data through public read endpoints, and uses permissive CORS. Booking cancellation and seat allocation also need transactional and validation improvements. Do not deploy this API for public production use until these issues are fixed and tested.

The D1 database ID is intentionally left as a placeholder. Never commit secrets or credentials.

## Project direction

The first release focuses on Sao Tome and Principe: destinations, attractions, accommodation, tour operators, guides, booking enquiries and an administrator workspace. International expansion can follow after the local platform is stable.
