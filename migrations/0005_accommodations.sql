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

-- Sprint 1.8: accommodation candidates from the official national tourism directory.
-- All records remain pending_review; public API excludes them until property details
-- and operator contact have been verified and an administrator publishes the listing.
INSERT OR IGNORE INTO accommodations
(name,island,locality,accommodation_type,description,amenities,listing_status,listing_source_url,verification_notes)
VALUES
('Pestana São Tomé','São Tomé','São Tomé city','Hotel','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('Miramar by Pestana','São Tomé','São Tomé city','Hotel','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('Omali Lodge','São Tomé','Praia do Lagarto','Hotel','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('Hotel Praia','São Tomé','Praia Lagarto','Hotel','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('S. H. Boutique Hotel','São Tomé','Vila Dolores','Boutique hotel','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('Mucumbli Eco Lodge','São Tomé','Neves / Ponta Figo','Eco-lodge','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('Hotel Central','São Tomé','Rua de Angola, São Tomé','Hotel','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('Hotel Agôsto Neto','São Tomé','Avenida Amílcar Cabral, São Tomé','Hotel','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('Praia Inhame Eco Lodge','São Tomé','Porto Alegre','Eco-lodge','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('Roça Santo António Ecolodge','São Tomé','Roça Santo António','Heritage stay','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('Emoyeni Gardens','São Tomé','Estrada de Pantufo, São Tomé','Guesthouse','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('Club Santana Beach & Resort','São Tomé','Santana','Resort','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('Hotel Avenida','São Tomé','São Tomé city','Hotel','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('Hotel Kenito','São Tomé','Campo de Milho','Hotel','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),

('Sweet Guest House','São Tomé','Vila Dolores, São Tomé','Guesthouse','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('S. Pedro Guest House','São Tomé','São Pedro, São Tomé','Guesthouse','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('Eden Valley','São Tomé','Madalena','Guesthouse','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('Hotel Roça Sundy','Príncipe','Santo António / Roça Sundy','Heritage stay','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('Sundy Praia','Príncipe','Praia Sundy, Roça Sundy','Eco-resort','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('Bom Bom Island Resort','Príncipe','Bom Bom Island','Resort','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('Hotel Roça Belo Monte','Príncipe','Belo Monte','Heritage hotel','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('Hotel Rural Praia Abade','Príncipe','Praia Abade','Guesthouse','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.'),
('Hotel Rural Praia Abade','Príncipe','Praia Abade','Guesthouse','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.');
