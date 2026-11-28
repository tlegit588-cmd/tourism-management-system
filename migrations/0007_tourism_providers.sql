-- Sprint 2.0 — Tour operators, local guides and experience providers
PRAGMA foreign_keys = ON;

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
