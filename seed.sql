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
 'A historic plantation on Príncipe associated with Arthur Eddington’s 1919 eclipse expedition, an important episode in the history of the experimental confirmation of Einstein’s theory of relativity.',
 NULL,NULL,NULL,0,
 'Description source: official Príncipe tourism guide https://turismo.gov.st/en/principe-island | No coordinate point added: verify an exact site pin before publishing a map marker.'),

('Praia Banana','São Tomé and Príncipe','Beach',0,NULL,NULL,NULL,
 'One of Príncipe’s best-known beaches, noted by the national tourism portal for its curved shoreline and clear water. Confirm local access and conditions before visiting.',
 NULL,NULL,NULL,0,
 'Description source: official Príncipe tourism guide https://turismo.gov.st/en/principe-island and https://turismo.gov.st/en/organiser-mon-sejour/que-faire-sao-tome-e-principe/water-and-marine-activities | No coordinate point added: verify an exact site pin before publishing a map marker.'),

('Praia Grande – Príncipe','São Tomé and Príncipe','Beach',0,NULL,NULL,NULL,
 'A large, relatively secluded beach on Príncipe. The national tourism portal identifies it as an important sea-turtle nesting area; observe wildlife guidance and avoid disturbing nesting sites.',
 NULL,NULL,NULL,0,
 'Description source: official Príncipe tourism guide https://turismo.gov.st/en/principe-island | No coordinate point added: verify an exact site pin before publishing a map marker.'),

('Pico Papagaio','São Tomé and Príncipe','Nature',0,NULL,NULL,NULL,
 'A forested peak in Príncipe’s Natural Park, described by the national tourism portal as approximately 700 metres high. A summit hike should be planned with local guidance and current access information.',
 NULL,NULL,NULL,0,
 'Description source: official Príncipe tourism guide https://turismo.gov.st/en/principe-island | No coordinate point added: verify an exact site pin before publishing a map marker.'),

('Oquepipi Waterfall','São Tomé and Príncipe','Waterfall',0,NULL,NULL,NULL,
 'A waterfall in the Autonomous Region of Príncipe with a freshwater pool. Confirm access, water conditions and local guidance before visiting.',
 NULL,NULL,NULL,0,
 'Description source: official Príncipe tourism guide https://turismo.gov.st/en/principe-island | No coordinate point added: verify an exact site pin before publishing a map marker.'),

('Santo António – Príncipe','São Tomé and Príncipe','Culture',0,NULL,NULL,NULL,
 'The principal town on Príncipe. The official tourism guide highlights the Government Palace, Praça Marcelo da Veiga and the town’s streets as points of cultural interest.',
 NULL,NULL,NULL,0,
 'Description source: official Príncipe tourism guide https://turismo.gov.st/en/principe-island | No coordinate point added: verify an exact town-centre or attraction pin before publishing a map marker.');
