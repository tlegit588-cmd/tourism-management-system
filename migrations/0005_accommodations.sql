-- Sprint 1.8: accommodation directory.
-- Safe to apply once to an existing database. For a fresh database, schema.sql
-- already includes this table; do not run this migration after schema.sql.
CREATE TABLE IF NOT EXISTS accommodations (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  island TEXT NOT NULL CHECK (island IN ('São Tomé','Príncipe')),
  locality TEXT,
  accommodation_type TEXT NOT NULL,
  description TEXT,
  amenities TEXT NOT NULL DEFAULT '[]',
  price_from REAL,
  price_currency TEXT NOT NULL DEFAULT 'EUR',
  website_url TEXT,
  email TEXT,
  phone TEXT,
  whatsapp TEXT,
  booking_url TEXT,
  image TEXT,
  image_credit TEXT,
  image_license TEXT,
  image_source_url TEXT,
  image_license_url TEXT,
  latitude REAL,
  longitude REAL,
  location_verified INTEGER NOT NULL DEFAULT 0,
  is_verified INTEGER NOT NULL DEFAULT 0,
  listing_status TEXT NOT NULL DEFAULT 'pending_review' CHECK (listing_status IN ('draft','pending_review','published','archived')),
  listing_source_url TEXT,
  verification_notes TEXT,
  created_at TEXT DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(name,island)
);

CREATE INDEX IF NOT EXISTS idx_accommodations_public ON accommodations(listing_status,is_verified,island);
