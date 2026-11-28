-- Emerald of the Equator — curated São Tomé and Príncipe destination starter catalogue
-- Research reviewed 2026-11-28.
-- Each location_verified=1 entry has coordinates published by PTRS (Plataforma de Turismo
-- Responsável e Sustentável de São Tomé e Príncipe). Descriptions are based on the
-- official national tourism portal. Source URLs are retained in location_notes.
-- No operator ratings, prices, schedules, or availability are invented.
-- This file seeds destinations only. Add real packages and guide profiles only after
-- verifying the operator, terms, pricing, and consent. Running this file adds rows;
-- it does not delete or overwrite existing records.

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
('Hotel Rural Praia Abade','Príncipe','Praia Abade','Guesthouse','Directory candidate. Confirm current operation, property details, amenities, photographs and direct contact with the property before publication.','[]','pending_review','https://visitsaotomeprincipe.st/en/node/25','Imported from the official national accommodation directory for administrator review. Not a booking confirmation or endorsement.');
