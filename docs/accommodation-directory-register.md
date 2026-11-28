# Accommodation directory — Sprint 1.8

## Source and review policy

The official national tourism accommodation directory lists 22 properties and guest houses across São Tomé and Príncipe:

https://visitsaotomeprincipe.st/en/node/25

The responsible and sustainable tourism platform separately presents accommodation candidates including Roça Verde Retreat, Monte Café Lodge, Praia Inhame and Praia Jalé Lodge:

https://ptrs-st.org/en/accommodation/

The 22 records imported into the admin workspace are **candidate listings**, not endorsements or confirmed active properties. All are stored with `listing_status='pending_review'` and `is_verified=0`. The public API excludes them until an administrator confirms current operation, property identity, contact details and listing content, then marks the property verified and publishes it.

No nightly prices, ratings, amenities, property images, email addresses, telephone numbers or booking links have been invented. The admin form provides fields for collecting those details directly from each property.

## Candidate register

| Property | Island | Directory locality | Type | Review state |
|---|---|---|---|---|
| Pestana São Tomé | São Tomé | São Tomé city | Hotel | Pending |
| Miramar by Pestana | São Tomé | São Tomé city | Hotel | Pending |
| Omali Lodge | São Tomé | Praia do Lagarto | Hotel | Pending |
| Hotel Praia | São Tomé | Praia Lagarto | Hotel | Pending |
| S. H. Boutique Hotel | São Tomé | Vila Dolores | Boutique hotel | Pending |
| Mucumbli Eco Lodge | São Tomé | Neves / Ponta Figo | Eco-lodge | Pending |
| Hotel Central | São Tomé | Rua de Angola, São Tomé | Hotel | Pending |
| Hotel Agôsto Neto | São Tomé | Avenida Amílcar Cabral, São Tomé | Hotel | Pending |
| Praia Inhame Eco Lodge | São Tomé | Porto Alegre | Eco-lodge | Pending |
| Roça Santo António Ecolodge | São Tomé | Roça de Santo António | Heritage stay | Pending |
| Emoyeni Gardens | São Tomé | Estrada de Pantufo, São Tomé | Guesthouse | Pending |
| Club Santana Beach & Resort | São Tomé | Santana | Resort | Pending |
| Hotel Avenida | São Tomé | São Tomé city | Hotel | Pending |
| Hotel Kenito | São Tomé | Campo de Milho | Hotel | Pending |
| Sweet Guest House | São Tomé | Vila Dolores, São Tomé | Guesthouse | Pending |
| S. Pedro Guest House | São Tomé | São Pedro, São Tomé | Guesthouse | Pending |
| Eden Valley | São Tomé | Madalena | Guesthouse | Pending |
| Hotel Roça Sundy | Príncipe | Santo António / Roça Sundy | Heritage stay | Pending |
| Sundy Praia | Príncipe | Praia Sundy, Roça Sundy | Eco-resort | Pending |
| Bom Bom Island Resort | Príncipe | Bom Bom Island | Resort | Pending |
| Hotel Roça Belo Monte | Príncipe | Belo Monte | Heritage hotel | Pending |
| Hotel Rural Praia Abade | Príncipe | Praia Abade | Guesthouse | Pending |

## Publishing checklist

Before changing a candidate to Published:

1. Contact the property or its authorized representative and confirm it is currently operating.
2. Confirm its preferred public name, island, locality and accommodation type.
3. Obtain current contact details and the official booking/enquiry URL.
4. Confirm room/rate information before entering an indicative nightly price.
5. Collect amenity details from the property, not assumptions.
6. Use property-owned photographs or images with a clear reuse licence and record the creator, licence and source.
7. Verify latitude and longitude separately before enabling a map location.
8. Mark the property verified and set listing status to Published only after review.

Property verification and map-coordinate verification are separate controls. A property can be published without a map marker, but an unverified property cannot be published.
