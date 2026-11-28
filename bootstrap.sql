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

-- ============================================================
-- STARTER DATA: researched destinations, accommodation leads,
-- and tourism-provider leads. Review safeguards are preserved.
-- ============================================================

-- Emerald of the Equator — curated São Tomé and Príncipe destination starter catalogue
-- Research reviewed 2026-11-28.
-- Each location_verified=1 entry has coordinates published by PTRS (Plataforma de Turismo
-- Responsável e Sustentável de São Tomé e Príncipe). Descriptions are based on the
-- official national tourism portal. Source URLs are retained in location_notes.
-- No operator ratings, prices, schedules, or availability are invented.
-- This file seeds researched destinations, accommodation discovery candidates and
-- tourism-provider discovery candidates. Accommodation/provider records remain
-- pending_review, unverified and unpublished. It does not create fictitious packages
-- or guide profiles. Running this file adds rows; it does not delete existing records.

INSERT INTO destinations
(name,country,category,price,rating,duration,best_season,description,image,latitude,longitude,location_verified,location_notes)
VALUES
('Lagoa Azul','São Tomé and Príncipe','Beach',0,NULL,NULL,NULL,
 'A sheltered bay on the northwest coast of São Tomé, near the Lagoa Azul lighthouse. The national tourism portal describes its clear turquoise water as suitable for swimming and snorkelling.',
 NULL,0.40710,6.61023,1,
 'Coordinates: PTRS destination map, Lagoa Azul (0.40710, 6.61023): https://ptrs-st.org/guia-sao-tome-e-principe/?ponto=mapa-poi-lagoa-azul | Description: official tourism portal https://turismo.gov.st/en'),

('Roça Monte Café – Coffee Museum','São Tomé and Príncipe','Heritage',0,NULL,NULL,NULL,
 'A historic coffee plantation in the mountains of Mé-Zóchi. The site includes a coffee museum and offers insight into the island’s coffee-growing heritage.',
 NULL,0.29975,6.64027,1,
 'Coordinates: PTRS destination map, Roça Monte Café (0.29975, 6.64027): https://ptrs-st.org/guia-sao-tome-e-principe/?ponto=mapa-poi-roca-monte-cafe | Description: official tourism portal https://turismo.gov.st/en/downtown-sao-tome'),

('Bom Sucesso Botanical Garden','São Tomé and Príncipe','Nature',0,NULL,NULL,NULL,
 'A botanical garden in the mountains of central São Tomé and an access point to Obô Natural Park. The garden supports education, conservation and botanical research.',
 NULL,0.28905,6.61216,1,
 'Coordinates: PTRS destination map, Jardim Botânico de Bom Sucesso (0.28905, 6.61216): https://ptrs-st.org/guia-sao-tome-e-principe/?ponto=mapa-poi-jardim-botanico | Description: official tourism portal https://turismo.gov.st/en/downtown-sao-tome'),

('Obô Natural Park – São Tomé','São Tomé and Príncipe','Nature',0,NULL,NULL,NULL,
 'A protected forest landscape covering much of central and southern São Tomé, known for tropical forest, endemic species and nature trails. Visitors should arrange appropriate local guidance before entering remote areas.',
 NULL,0.20812,6.54787,1,
 'Coordinates: PTRS destination map, Parque Natural Obô de São Tomé (0.20812, 6.54787): https://ptrs-st.org/guia-sao-tome-e-principe/?ponto=mapa-poi-parque-obo | Description: official tourism portal https://turismo.gov.st/en/downtown-sao-tome'),

('Pico Cão Grande','São Tomé and Príncipe','Nature',0,NULL,NULL,NULL,
 'An iconic needle-shaped volcanic formation in southern São Tomé, within Obô Natural Park. The summit is reported at 663 metres; this listing is for the landmark viewpoint/area, not a claim that climbing access is available.',
 NULL,0.11819,6.56636,1,
 'Coordinates: PTRS destination map, Pico Cão Grande (0.11819, 6.56636): https://ptrs-st.org/guia-sao-tome-e-principe/?ponto=mapa-poi-pico-cao-grande | Description and elevation: official tourism portal https://turismo.gov.st/en'),

('São Nicolau Waterfall','São Tomé and Príncipe','Waterfall',0,NULL,NULL,NULL,
 'A well-known waterfall in the Mé-Zóchi highlands, reached beyond the Saudade plantation area and surrounded by lush vegetation. Water flow and access conditions may vary.',
 NULL,0.28607,6.62528,1,
 'Coordinates: PTRS destination map, Cascata de São Nicolau (0.28607, 6.62528): https://ptrs-st.org/guia-sao-tome-e-principe/?ponto=mapa-poi-cascata-sao-nicolau | Description: official tourism portal https://turismo.gov.st/en/organiser-mon-sejour/que-faire-sao-tome-e-principe/nature-and-adventure-activities'),

('Ilhéu das Rolas','São Tomé and Príncipe','Island',0,NULL,NULL,NULL,
 'A small volcanic islet south of São Tomé, crossed by the Equator. The islet is associated with marine and coastal nature experiences; boat transfers and access should be confirmed locally.',
 NULL,-0.00494,6.52046,1,
 'Coordinates: PTRS destination map, Ilhéu das Rolas (-0.00494, 6.52046): https://ptrs-st.org/guia-sao-tome-e-principe/?ponto=mapa-poi-ilheu-rolas | Description: official tourism portal https://turismo.gov.st/en/pourquoi-sao-tome-et-principe/nature/island-paradise'),

('Roça Sundy','São Tomé and Príncipe','Heritage',0,NULL,NULL,NULL,
 'A historic cocoa plantation where Arthur Eddington carried out the 1919 solar-eclipse observations associated with the experimental test of Einstein’s theory of relativity. Its historic main house and plantation buildings form part of Príncipe’s cultural heritage.',
 NULL,1.669514,7.383142,1,
 'Coordinates: georeferenced Roça Sundy main-house point, Wikimedia Commons category record (1.669514, 7.383142): https://commons.wikimedia.org/wiki/Category:Ro%C3%A7a_Sundy; corroborating geosite study: https://link.springer.com/article/10.1007/s12371-023-00887-w. Map pin is a landmark point, not an estate boundary.'),

('Praia Banana','São Tomé and Príncipe','Beach',0,NULL,NULL,NULL,
 'Príncipe’s well-known crescent-shaped beach, identified by the national tourism portal for its clear water and palm-lined shoreline. Confirm local access, sea conditions and any applicable community guidance before visiting.',
 NULL,1.69039,7.44201,1,
 'Coordinates: OpenStreetMap beach feature (1.69039, 7.44201), surfaced by Mapcarta: https://mapcarta.com/17168216. Photo camera position independently recorded near the beach at 1.689590, 7.441092: https://commons.wikimedia.org/wiki/File:Praia_Banana_-_panoramio.jpg.'),

('Praia Grande – Príncipe','São Tomé and Príncipe','Beach',0,NULL,NULL,NULL,
 'Príncipe’s large beach, described by the national tourism portal as lying between Ponta Café and Ponta do Pico Negro, near the Bibi River mouth and Neves Ferreira. The portal identifies it as a sea-turtle nesting area; visitors must follow conservation guidance and never disturb nesting turtles.',
 NULL,1.66971,7.44797,1,
 'Coordinates: OpenStreetMap beach feature (1.66971, 7.44797), surfaced by Mapcarta: https://mapcarta.com/17167890. Feature selected by cross-checking the official tourism portal description of Praia Grande: https://turismo.gov.st/en/organiser-mon-sejour/que-faire-sao-tome-e-principe/nature-and-adventure-activities. OSM feature point, not surveyed beach boundary.'),

('Pico Papagaio','São Tomé and Príncipe','Nature',0,NULL,NULL,NULL,
 'A forested peak in Príncipe’s Natural Park, described by the national tourism portal as approximately 700 metres high. The Natural Parks authority identifies a marked Pico Papagaio trail; access is regulated and requires an accredited park guide.',
 NULL,1.6104,7.3918,1,
 'Coordinates: OpenStreetMap natural=peak node 2509046780 (1.6104, 7.3918), surfaced by Mapcarta: https://mapcarta.com/N2509046780. Trail/access guidance: https://parques.st/trilhas/. The Commons photograph shows Pico Papagaio rising behind Santo António, not a summit close-up.'),

('Oquepipi Waterfall','São Tomé and Príncipe','Waterfall',0,NULL,NULL,NULL,
 'A waterfall and natural pool on Príncipe, reached by a rainforest trail. The Natural Parks authority describes Oquê Pipi as a 30-metre waterfall and requires visitors on park trails to be accompanied by an accredited guide and follow current access rules.',
 NULL,1.597778,7.413889,1,
 'Coordinates converted from the published geosite coordinates 1°35′52″N, 7°24′50″E in the peer-reviewed study: https://link.springer.com/article/10.1007/s12371-023-00887-w. Official trail/access guidance: https://parques.st/trilhas/.'),

('Santo António – Príncipe','São Tomé and Príncipe','Culture',0,NULL,NULL,NULL,
 'The principal town and administrative centre of Príncipe. The official tourism guide highlights the Government Palace, Praça Marcelo da Veiga and the town streets as cultural points of interest.',
 NULL,1.638611,7.420556,1,
 'Coordinates: administrative-centre reference for Santo António in the UK Government São Tomé and Príncipe Toponymic Factfile (1°38′19″N, 7°25′14″E): https://assets.publishing.service.gov.uk/media/68aee1d3969253904d155896/Sao_Tome_and_Principe_Toponymic_Factfile.pdf. Checked against Commons geotagged town photographs.');

-- Sprint 1.7: media attribution metadata. Only reuse images with an explicit licence.
UPDATE destinations SET
 image='https://upload.wikimedia.org/wikipedia/commons/a/af/SUN_-_Main_house_of_Roca_Sundy%2C_Pr%C3%ADncipe%2C_Sao_Tome_and_Pr%C3%ADncipe%2C_2021.jpg',
 image_credit='Josep M. Gracia', image_license='CC BY-SA 4.0',
 image_source_url='https://commons.wikimedia.org/wiki/File:SUN_-_Main_house_of_Roca_Sundy,_Principe,_Sao_Tome_and_Principe,_2021.jpg',
 image_license_url='https://creativecommons.org/licenses/by-sa/4.0/'
WHERE name='Roça Sundy' AND country='São Tomé and Príncipe';

UPDATE destinations SET
 image='https://upload.wikimedia.org/wikipedia/commons/c/c5/Praia_Banana_-_panoramio.jpg',
 image_credit='Adelino Manuel Pinheiro Marques da Silva', image_license='CC BY-SA 3.0',
 image_source_url='https://commons.wikimedia.org/wiki/File:Praia_Banana_-_panoramio.jpg',
 image_license_url='https://creativecommons.org/licenses/by-sa/3.0/'
WHERE name='Praia Banana' AND country='São Tomé and Príncipe';

UPDATE destinations SET
 image='https://upload.wikimedia.org/wikipedia/commons/4/4f/Pico_Papagaio_%2820504263334%29.jpg',
 image_credit='David Stanley', image_license='CC BY 2.0',
 image_source_url='https://commons.wikimedia.org/wiki/File:Pico_Papagaio_(20504263334).jpg',
 image_license_url='https://creativecommons.org/licenses/by/2.0/'
WHERE name='Pico Papagaio' AND country='São Tomé and Príncipe';

UPDATE destinations SET
 image='https://upload.wikimedia.org/wikipedia/commons/3/3f/Street_in_Santo_Antonio_-_Principe_2015.jpg',
 image_credit='David Stanley', image_license='CC BY 2.0',
 image_source_url='https://commons.wikimedia.org/wiki/File:Street_in_Santo_Antonio_-_Principe_2015.jpg',
 image_license_url='https://creativecommons.org/licenses/by/2.0/'
WHERE name='Santo António – Príncipe' AND country='São Tomé and Príncipe';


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
;

-- Sprint 1.9: enrich candidate records with facts published by property operators.
-- These are source-checked directory details, NOT direct operator confirmations.
-- Keep all records pending_review and unverified until the operator confirms the listing.
UPDATE accommodations SET
  description='Operator-published property profile: hotel beside Lagarto Beach, with a restaurant, swimming pool and tropical gardens. Confirm current listing details directly before publication.',
  amenities='["Restaurant","Swimming pool","Tropical gardens","Breakfast","Wi-Fi","Airport transfers"]',
  website_url='https://www.principecollection.com/en/hotels/omali',
  email='info.omali@principecollection.com',
  phone='+239 980 2595/96',
  booking_url='https://www.principecollection.com/en/contact',
  listing_source_url='https://www.principecollection.com/en/hotels/omali',
  verification_notes='Sprint 1.9: official Príncipe Collection property and contact pages reviewed. Published contact: info.omali@principecollection.com; +239 980 2595/96. Amenities are limited to those stated on the operator website. Public web evidence is not direct operator confirmation; keep is_verified=0 and pending_review until onboarding confirmation.'
WHERE name='Omali Lodge' AND island='São Tomé';

UPDATE accommodations SET
  description='Operator-published eco-lodge at Roça de Porto Alegre with bungalow accommodation, restaurant and bar. The official website describes nearby nature and water-based activities; confirm current details with the operator.',
  amenities='["Bungalows","Private bathrooms","Restaurant","Bar","Surf lessons","Diving","Seasonal turtle watching","Mountain biking","Guided forest walks","Fishing","Boat trips","Wi-Fi"]',
  website_url='https://www.hotelpraiainhame.com/en/',
  email='reservas@hotelpraiainhame.com',
  phone='+239 9916552',
  booking_url='https://www.hotelpraiainhame.com/en/hotel-contacts.html',
  listing_source_url='https://www.hotelpraiainhame.com/en/',
  verification_notes='Sprint 1.9: official Praia Inhame website and contact page reviewed. Published reservations contact: reservas@hotelpraiainhame.com; +239 9916552. Amenities/activities are taken from the operator website. Public web evidence is not direct operator confirmation; keep is_verified=0 and pending_review until onboarding confirmation.'
WHERE name='Praia Inhame Eco Lodge' AND island='São Tomé';

UPDATE accommodations SET
  description='Operator-published five-star tented-villa beach retreat on Príncipe, with a restaurant, wellness facilities and guided experiences. Confirm current listing details directly before publication.',
  amenities='["Tented villas","Restaurant","Swimming pool","Wellness centre","Guided experiences","Airport transfers","Breakfast","Wi-Fi"]',
  website_url='https://www.principecollection.com/en/hotels/sundy-praia',
  email='info.sundypraia@principecollection.com',
  phone='+239 999 5000',
  booking_url='https://www.principecollection.com/en/contact',
  listing_source_url='https://www.principecollection.com/en/hotels/sundy-praia',
  verification_notes='Sprint 1.9: official Príncipe Collection property and contact pages reviewed. Published contact: info.sundypraia@principecollection.com; +239 999 5000. Amenities are limited to those stated on the operator website. Public web evidence is not direct operator confirmation; keep is_verified=0 and pending_review until onboarding confirmation.'
WHERE name='Sundy Praia' AND island='Príncipe';

UPDATE accommodations SET
  description='Operator-published beach resort on Príncipe with beachfront and pool-view bungalows, restaurant, pool and wellness facilities. Confirm current listing details directly before publication.',
  amenities='["Beachfront bungalows","Swimming pool","Restaurant","Bar","Wellness centre","Guided experiences","Airport transfers","Breakfast","Wi-Fi"]',
  website_url='https://www.principecollection.com/en/hotels/bom-bom',
  email='info.bombom@principecollection.com',
  phone='+239 996 9990',
  booking_url='https://www.principecollection.com/en/contact',
  listing_source_url='https://www.principecollection.com/en/hotels/bom-bom',
  verification_notes='Sprint 1.9: official Príncipe Collection property and contact pages reviewed. Published contact: info.bombom@principecollection.com; +239 996 9990. Amenities are limited to those stated on the operator website. Public web evidence is not direct operator confirmation; keep is_verified=0 and pending_review until onboarding confirmation.'
WHERE name='Bom Bom Island Resort' AND island='Príncipe';

UPDATE accommodations SET
  description='Operator-published heritage hotel on Príncipe with 15 rooms, restaurant, swimming pool, bar and panoramic views. Confirm current listing details directly before publication.',
  amenities='["Heritage hotel","15 rooms","Restaurant","Swimming pool","Bar","Guided experiences","Airport transfers","Breakfast","Wi-Fi"]',
  website_url='https://www.principecollection.com/en/hotels/belo-monte',
  email='info.belomonte@principecollection.com',
  phone='+239 996 0482',
  booking_url='https://www.principecollection.com/en/contact',
  listing_source_url='https://www.principecollection.com/en/hotels/belo-monte',
  verification_notes='Sprint 1.9: official Príncipe Collection property and contact pages reviewed. Published contact: info.belomonte@principecollection.com; +239 996 0482. Amenities are limited to those stated on the operator website. Public web evidence is not direct operator confirmation; keep is_verified=0 and pending_review until onboarding confirmation.'
WHERE name='Hotel Roça Belo Monte' AND island='Príncipe';

UPDATE accommodations SET
  description='The operator currently states that Roça Sundy is temporarily closed for refurbishment. Do not present it as open or bookable; recheck the operator announcement before changing its status.',
  website_url='https://www.principecollection.com/en/hotels/roca-sundy',
  email='info.rocasundy@principecollection.com',
  phone='+239 997 7521',
  booking_url='https://www.principecollection.com/en/contact',
  listing_source_url='https://www.principecollection.com/en/hotels/roca-sundy',
  verification_notes='Sprint 1.9 status warning: official operator website explicitly says Roça Sundy is temporarily closed for refurbishment and gives no reopening date. Contact published by operator: info.rocasundy@principecollection.com; +239 997 7521. Keep unpublished and unverified; recheck reopening before onboarding.'
WHERE name='Hotel Roça Sundy' AND island='Príncipe';

-- Deliberately do not set is_verified=1 or listing_status='published'.


-- Sprint 2.0: unverified provider discovery candidates; not public by default.
INSERT OR IGNORE INTO tourism_providers (name,provider_type,island,locality,description,services,languages,contact_consent,profile_consent,is_verified,listing_status,listing_source_url,verification_notes) VALUES ('HB Travel','tour_operator','São Tomé','Rua de Moçambique','Travel agency candidate listed in the national tourism directory.','[]','[]',0,0,0,'pending_review','https://visitsaotomeprincipe.st/en/node/37','Discovery lead only. Current operation, authority to represent, profile permission, contacts and services require direct confirmation.');
INSERT OR IGNORE INTO tourism_providers (name,provider_type,island,locality,description,services,languages,contact_consent,profile_consent,is_verified,listing_status,listing_source_url,verification_notes) VALUES ('Mistral Voyages','tour_operator','São Tomé','Praia Lagarto','Travel agency candidate listed in the national tourism directory.','[]','[]',0,0,0,'pending_review','https://visitsaotomeprincipe.st/en/node/37','Discovery lead only. Current operation, authority to represent, profile permission, contacts and services require direct confirmation.');
INSERT OR IGNORE INTO tourism_providers (name,provider_type,island,locality,description,services,languages,contact_consent,profile_consent,is_verified,listing_status,listing_source_url,verification_notes) VALUES ('Multiviagens','tour_operator','São Tomé','Rua 3 de Fevereiro','Travel agency candidate listed in the national tourism directory.','[]','[]',0,0,0,'pending_review','https://visitsaotomeprincipe.st/en/node/37','Discovery lead only. Current operation, authority to represent, profile permission, contacts and services require direct confirmation.');
INSERT OR IGNORE INTO tourism_providers (name,provider_type,island,locality,description,services,languages,contact_consent,profile_consent,is_verified,listing_status,listing_source_url,verification_notes) VALUES ('SAT Guru Travel','tour_operator','São Tomé','Rua Viriato da Cruz N°1','Travel agency candidate listed in the national tourism directory.','[]','[]',0,0,0,'pending_review','https://visitsaotomeprincipe.st/en/node/37','Discovery lead only. Current operation, authority to represent, profile permission, contacts and services require direct confirmation.');
INSERT OR IGNORE INTO tourism_providers (name,provider_type,island,locality,description,services,languages,contact_consent,profile_consent,is_verified,listing_status,listing_source_url,verification_notes) VALUES ('Travel Dreams STP','tour_operator','São Tomé','Rua da Guiné','Travel agency candidate listed in the national tourism directory.','[]','[]',0,0,0,'pending_review','https://visitsaotomeprincipe.st/en/node/37','Discovery lead only. Current operation, authority to represent, profile permission, contacts and services require direct confirmation.');
INSERT OR IGNORE INTO tourism_providers (name,provider_type,island,locality,description,services,languages,contact_consent,profile_consent,is_verified,listing_status,listing_source_url,verification_notes) VALUES ('Media Travel STP','tour_operator','São Tomé','Avenida Marginal 12 de Julho','Travel agency candidate listed in the national tourism directory.','[]','[]',0,0,0,'pending_review','https://visitsaotomeprincipe.st/en/node/37','Discovery lead only. Current operation, authority to represent, profile permission, contacts and services require direct confirmation.');
INSERT OR IGNORE INTO tourism_providers (name,provider_type,island,locality,description,services,languages,contact_consent,profile_consent,is_verified,listing_status,listing_source_url,verification_notes) VALUES ('Explore STP Incoming (DMC)','tour_operator','São Tomé','Rua Patrice Lumumba','Tourism agency / incoming DMC candidate listed in the national tourism directory.','[]','[]',0,0,0,'pending_review','https://visitsaotomeprincipe.st/en/node/37','Discovery lead only. Current operation, authority to represent, profile permission, contacts and services require direct confirmation.');
INSERT OR IGNORE INTO tourism_providers (name,provider_type,island,locality,description,services,languages,contact_consent,profile_consent,is_verified,listing_status,listing_source_url,verification_notes) VALUES ('Navetur-Equador','tour_operator','São Tomé','Rua Viriato da Cruz','Tourism agency candidate listed in the national tourism directory.','[]','[]',0,0,0,'pending_review','https://visitsaotomeprincipe.st/en/node/37','Discovery lead only. Current operation, authority to represent, profile permission, contacts and services require direct confirmation.');
INSERT OR IGNORE INTO tourism_providers (name,provider_type,island,locality,description,services,languages,contact_consent,profile_consent,is_verified,listing_status,listing_source_url,verification_notes) VALUES ('Eventur Ecotravel','tour_operator','São Tomé','Largo das Nações Unidas','Tourism agency candidate listed in the national tourism directory.','[]','[]',0,0,0,'pending_review','https://visitsaotomeprincipe.st/en/node/37','Discovery lead only. Current operation, authority to represent, profile permission, contacts and services require direct confirmation.');
INSERT OR IGNORE INTO tourism_providers (name,provider_type,island,locality,description,services,languages,contact_consent,profile_consent,is_verified,listing_status,listing_source_url,verification_notes) VALUES ('Ban Be Non Tours','tour_operator','São Tomé','Avenida Marginal 12 de Julho','Tourism agency candidate listed in the national tourism directory.','[]','[]',0,0,0,'pending_review','https://visitsaotomeprincipe.st/en/node/37','Discovery lead only. Current operation, authority to represent, profile permission, contacts and services require direct confirmation.');
INSERT OR IGNORE INTO tourism_providers (name,provider_type,island,locality,description,services,languages,contact_consent,profile_consent,is_verified,listing_status,listing_source_url,verification_notes) VALUES ('São Férias','tour_operator','São Tomé','Avenida Kwame N’Krumah','Travel agency candidate listed in the national tourism directory.','[]','[]',0,0,0,'pending_review','https://visitsaotomeprincipe.st/en/node/37','Discovery lead only. Current operation, authority to represent, profile permission, contacts and services require direct confirmation.');
INSERT OR IGNORE INTO tourism_providers (name,provider_type,island,locality,description,services,languages,contact_consent,profile_consent,is_verified,listing_status,listing_source_url,verification_notes) VALUES ('Cacau Tour STP','tour_operator','São Tomé','Monte Café, Trindade','Tourism agency candidate listed in the national tourism directory.','[]','[]',0,0,0,'pending_review','https://visitsaotomeprincipe.st/en/node/37','Discovery lead only. Current operation, authority to represent, profile permission, contacts and services require direct confirmation.');
INSERT OR IGNORE INTO tourism_providers (name,provider_type,island,locality,description,services,languages,contact_consent,profile_consent,is_verified,listing_status,listing_source_url,verification_notes) VALUES ('Associação Lussua Local Tour And Guide','community_organization','São Tomé','Monte Café, Mé-Zóchi','PTRS network candidate described as providing tourist guides in Obô Park.','[]','[]',0,0,0,'pending_review','https://ptrs-st.org/en/agua-grande-me-zochi-district-network/','Discovery lead only. Current operation, authority to represent, profile permission, contacts and services require direct confirmation.');

-- Sprint 2.0: Príncipe accredited-guide association candidate.
INSERT OR IGNORE INTO tourism_providers (name,provider_type,island,locality,description,services,languages,contact_consent,profile_consent,is_verified,listing_status,listing_source_url,verification_notes) VALUES ('Associação dos Guias Turísticos do Príncipe','community_organization','Príncipe','Príncipe','The Natural Parks authority describes the association as coordinating accredited eco-guides for park visits.','[]','[]',0,0,0,'pending_review','https://parques.st/guias/','Discovery lead only. Current operation, authority to represent, profile permission, contacts and services require direct confirmation.');
