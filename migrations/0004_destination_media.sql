-- Sprint 1.7: destination media attribution and Príncipe map coordinates.
-- Apply once to an existing database created before Sprint 1.7.
ALTER TABLE destinations ADD COLUMN image_credit TEXT;
ALTER TABLE destinations ADD COLUMN image_license TEXT;
ALTER TABLE destinations ADD COLUMN image_source_url TEXT;
ALTER TABLE destinations ADD COLUMN image_license_url TEXT;

UPDATE destinations SET latitude=1.669514,longitude=7.383142,location_verified=1,
 location_notes='Coordinates: georeferenced Roça Sundy main-house point, Wikimedia Commons category record: https://commons.wikimedia.org/wiki/Category:Ro%C3%A7a_Sundy; corroborating geosite study: https://link.springer.com/article/10.1007/s12371-023-00887-w. Landmark point, not estate boundary.',
 image='https://upload.wikimedia.org/wikipedia/commons/a/af/SUN_-_Main_house_of_Roca_Sundy%2C_Pr%C3%ADncipe%2C_Sao_Tome_and_Pr%C3%ADncipe%2C_2021.jpg',
 image_credit='Josep M. Gracia',image_license='CC BY-SA 4.0',
 image_source_url='https://commons.wikimedia.org/wiki/File:SUN_-_Main_house_of_Roca_Sundy,_Principe,_Sao_Tome_and_Principe,_2021.jpg',
 image_license_url='https://creativecommons.org/licenses/by-sa/4.0/'
WHERE name='Roça Sundy' AND country='São Tomé and Príncipe';

UPDATE destinations SET latitude=1.69039,longitude=7.44201,location_verified=1,
 location_notes='Coordinates: OpenStreetMap beach feature surfaced by Mapcarta: https://mapcarta.com/17168216. Photo viewpoint independently geotagged near beach: https://commons.wikimedia.org/wiki/File:Praia_Banana_-_panoramio.jpg.',
 image='https://upload.wikimedia.org/wikipedia/commons/c/c5/Praia_Banana_-_panoramio.jpg',
 image_credit='Adelino Manuel Pinheiro Marques da Silva',image_license='CC BY-SA 3.0',
 image_source_url='https://commons.wikimedia.org/wiki/File:Praia_Banana_-_panoramio.jpg',
 image_license_url='https://creativecommons.org/licenses/by-sa/3.0/'
WHERE name='Praia Banana' AND country='São Tomé and Príncipe';

UPDATE destinations SET latitude=1.66971,longitude=7.44797,location_verified=1,
 location_notes='Coordinates: OpenStreetMap beach feature surfaced by Mapcarta: https://mapcarta.com/17167890. Feature cross-checked against official tourism portal location description: https://turismo.gov.st/en/organiser-mon-sejour/que-faire-sao-tome-e-principe/nature-and-adventure-activities. OSM point, not surveyed beach boundary.',
 image=NULL,image_credit=NULL,image_license=NULL,image_source_url=NULL,image_license_url=NULL
WHERE name='Praia Grande – Príncipe' AND country='São Tomé and Príncipe';

UPDATE destinations SET latitude=1.6104,longitude=7.3918,location_verified=1,
 location_notes='Coordinates: OpenStreetMap natural=peak node 2509046780 surfaced by Mapcarta: https://mapcarta.com/N2509046780. Trail/access guidance: https://parques.st/trilhas/.',
 image='https://upload.wikimedia.org/wikipedia/commons/4/4f/Pico_Papagaio_%2820504263334%29.jpg',
 image_credit='David Stanley',image_license='CC BY 2.0',
 image_source_url='https://commons.wikimedia.org/wiki/File:Pico_Papagaio_(20504263334).jpg',
 image_license_url='https://creativecommons.org/licenses/by/2.0/'
WHERE name='Pico Papagaio' AND country='São Tomé and Príncipe';

UPDATE destinations SET latitude=1.597778,longitude=7.413889,location_verified=1,
 location_notes='Coordinates converted from 1°35′52″N, 7°24′50″E in peer-reviewed geosite study: https://link.springer.com/article/10.1007/s12371-023-00887-w. Official trail/access guidance: https://parques.st/trilhas/.',
 image=NULL,image_credit=NULL,image_license=NULL,image_source_url=NULL,image_license_url=NULL
WHERE name='Oquepipi Waterfall' AND country='São Tomé and Príncipe';

UPDATE destinations SET latitude=1.638611,longitude=7.420556,location_verified=1,
 location_notes='Coordinates: Santo António administrative-centre reference in UK Government São Tomé and Príncipe Toponymic Factfile: https://assets.publishing.service.gov.uk/media/68aee1d3969253904d155896/Sao_Tome_and_Principe_Toponymic_Factfile.pdf. Cross-checked with geotagged Commons town photographs.',
 image='https://upload.wikimedia.org/wikipedia/commons/3/3f/Street_in_Santo_Antonio_-_Principe_2015.jpg',
 image_credit='David Stanley',image_license='CC BY 2.0',
 image_source_url='https://commons.wikimedia.org/wiki/File:Street_in_Santo_Antonio_-_Principe_2015.jpg',
 image_license_url='https://creativecommons.org/licenses/by/2.0/'
WHERE name='Santo António – Príncipe' AND country='São Tomé and Príncipe';
