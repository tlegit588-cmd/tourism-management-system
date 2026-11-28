-- Migration 0006: Sprint 1.9 accommodation verification enrichment.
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
