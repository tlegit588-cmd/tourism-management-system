-- Emerald of the Equator — Cloudflare D1 schema
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS destinations (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  country TEXT NOT NULL,
  category TEXT NOT NULL,
  price REAL NOT NULL,
  rating REAL DEFAULT 4.5,
  duration TEXT,
  best_season TEXT,
  description TEXT,
  image TEXT,
  image_credit TEXT,
  image_license TEXT,
  image_source_url TEXT,
  image_license_url TEXT,
  latitude REAL,
  longitude REAL,
  location_verified INTEGER NOT NULL DEFAULT 0,
  location_notes TEXT,
  created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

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

CREATE TABLE IF NOT EXISTS packages (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,
  destination_id INTEGER,
  destination TEXT,
  category TEXT,
  price REAL NOT NULL,
  duration TEXT,
  max_group INTEGER DEFAULT 20,
  seats_left INTEGER DEFAULT 20,
  rating REAL DEFAULT 4.5,
  image TEXT,
  description TEXT,
  itinerary TEXT,
  inclusions TEXT,
  exclusions TEXT,
  FOREIGN KEY(destination_id) REFERENCES destinations(id)
);

CREATE TABLE IF NOT EXISTS guides (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  specialty TEXT,
  languages TEXT,
  experience INTEGER DEFAULT 3,
  rating REAL DEFAULT 4.5,
  tours_completed INTEGER DEFAULT 0,
  status TEXT DEFAULT 'Available',
  phone TEXT,
  email TEXT,
  photo TEXT,
  bio TEXT
);

CREATE TABLE IF NOT EXISTS customers (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  email TEXT UNIQUE,
  phone TEXT,
  country TEXT,
  total_bookings INTEGER DEFAULT 0,
  total_spent REAL DEFAULT 0,
  last_trip TEXT
);

CREATE TABLE IF NOT EXISTS bookings (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  booking_code TEXT UNIQUE,
  customer_id INTEGER,
  customer_name TEXT,
  email TEXT,
  phone TEXT,
  package_id INTEGER,
  package_title TEXT,
  destination TEXT,
  travel_date TEXT,
  travellers INTEGER DEFAULT 1,
  total_price REAL,
  status TEXT DEFAULT 'Pending',
  payment_status TEXT DEFAULT 'Pending',
  special_requests TEXT,
  created_at TEXT DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY(customer_id) REFERENCES customers(id),
  FOREIGN KEY(package_id) REFERENCES packages(id)
);

CREATE TABLE IF NOT EXISTS admins (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  email TEXT NOT NULL UNIQUE COLLATE NOCASE,
  password_hash TEXT NOT NULL,
  created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS admin_sessions (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  admin_id INTEGER NOT NULL,
  token_hash TEXT NOT NULL UNIQUE,
  expires_at INTEGER NOT NULL,
  last_used_at INTEGER NOT NULL,
  created_at TEXT DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY(admin_id) REFERENCES admins(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS admin_login_attempts (
  ip TEXT PRIMARY KEY,
  attempts INTEGER NOT NULL DEFAULT 0,
  window_started_at INTEGER NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_bookings_status ON bookings(status);
CREATE INDEX IF NOT EXISTS idx_packages_dest ON packages(destination_id);
CREATE INDEX IF NOT EXISTS idx_sessions_expiry ON admin_sessions(expires_at);

-- Sprint 2.0: provider onboarding

CREATE TABLE IF NOT EXISTS tourism_providers (
 id INTEGER PRIMARY KEY AUTOINCREMENT,
 name TEXT NOT NULL,
 provider_type TEXT NOT NULL CHECK (provider_type IN ('tour_operator','local_guide','experience_provider','community_organization')),
 island TEXT NOT NULL CHECK (island IN ('São Tomé','Príncipe')),
 locality TEXT, description TEXT,
 services TEXT NOT NULL DEFAULT '[]', languages TEXT NOT NULL DEFAULT '[]',
 website_url TEXT, email TEXT, phone TEXT, whatsapp TEXT,
 contact_consent INTEGER NOT NULL DEFAULT 0, profile_consent INTEGER NOT NULL DEFAULT 0,
 is_verified INTEGER NOT NULL DEFAULT 0,
 listing_status TEXT NOT NULL DEFAULT 'pending_review' CHECK (listing_status IN ('draft','pending_review','published','archived')),
 listing_source_url TEXT, verified_on TEXT, verification_contact TEXT, verification_method TEXT, verification_notes TEXT,
 created_at TEXT DEFAULT CURRENT_TIMESTAMP, updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
 UNIQUE(name,island)
);
CREATE INDEX IF NOT EXISTS idx_tourism_providers_public ON tourism_providers(listing_status,is_verified,profile_consent,provider_type,island);
