# Tourism provider onboarding register — Sprint 2.0

## Purpose and evidence rules

This register records discovery candidates for tour operators, local guides, experience providers and community organisations in São Tomé and Príncipe. A directory listing is a lead only. It does not establish that a provider is currently operating, licensed, available, endorsed by Emerald of the Equator, or willing to have a profile published.

Every imported record starts with:
- `listing_status = pending_review`
- `is_verified = 0`
- `profile_consent = 0`
- `contact_consent = 0`
- no direct phone, WhatsApp or email details

Do not publish an individual guide's name, photograph, biography or personal contact details until the person has given permission for the exact information and channel to be shown. Public availability of a phone number on another website is not consent for this platform to republish it.

## Tour operator and agency discovery candidates

The national tourism directory's agency category lists the following candidates in São Tomé. These are imported as pending-review organisations, without contact data:

| Candidate | Directory locality | Source |
|---|---|---|
| HB Travel | Rua de Moçambique | [National tourism agency directory](https://visitsaotomeprincipe.st/en/node/37) |
| Mistral Voyages | Praia Lagarto | [National tourism agency directory](https://visitsaotomeprincipe.st/en/node/37) |
| Multiviagens | Rua 3 de Fevereiro | [National tourism agency directory](https://visitsaotomeprincipe.st/en/node/37) |
| SAT Guru Travel | Rua Viriato da Cruz N°1 | [National tourism agency directory](https://visitsaotomeprincipe.st/en/node/37) |
| Travel Dreams STP | Rua da Guiné | [National tourism agency directory](https://visitsaotomeprincipe.st/en/node/37) |
| Media Travel STP | Avenida Marginal 12 de Julho | [National tourism agency directory](https://visitsaotomeprincipe.st/en/node/37) |
| Explore STP Incoming (DMC) | Rua Patrice Lumumba | [National tourism agency directory](https://visitsaotomeprincipe.st/en/node/37) |
| Navetur-Equador | Rua Viriato da Cruz | [National tourism agency directory](https://visitsaotomeprincipe.st/en/node/37) |
| Eventur Ecotravel | Largo das Nações Unidas | [National tourism agency directory](https://visitsaotomeprincipe.st/en/node/37) |
| Ban Be Non Tours | Avenida Marginal 12 de Julho | [National tourism agency directory](https://visitsaotomeprincipe.st/en/node/37) |
| São Férias | Avenida Kwame N’Krumah | [National tourism agency directory](https://visitsaotomeprincipe.st/en/node/37) |
| Cacau Tour STP | Monte Café, Trindade | [National tourism agency directory](https://visitsaotomeprincipe.st/en/node/37) |

## Community and experience-provider lead

| Candidate | Publicly described role | Source |
|---|---|---|
| Associação Lussua Local Tour And Guide | PTRS district network entry describes tourist guides in Obô Park and gives Monte Café / Mé-Zóchi as locality | [PTRS district network](https://ptrs-st.org/en/agua-grande-me-zochi-district-network/) |

The PTRS source also describes local experience routes such as the Spice Route at Monte Café, the Organic Cocoa Route at Neves and the Homem da Capa Trail in Obô Natural Park. These routes are useful leads for identifying participating community hosts and guides; they are not treated as independent provider profiles or confirmed offers in this database. See [PTRS experiences](https://ptrs-st.org/en/experiences/).

## Príncipe guide association lead

| Candidate | Publicly described role | Source |
|---|---|---|
| Associação dos Guias Turísticos do Príncipe | The Natural Parks authority says the association coordinates accredited eco-guides assigned to visits in the Príncipe Natural Park | [Natural Parks — Guides](https://parques.st/guias/) |

This is an organisational discovery lead, not a direct confirmation that the association has joined the platform. Contact the association through an official channel and obtain permission before publishing a profile or contact route.

## Guide verification and protected-area access

The National Parks authority's guide information distinguishes the two islands:
- For São Tomé, the page advises visitors to use agencies with certified guides or PTRS, noting that a formal organised guide association is not yet in place on the island.
- For Príncipe park trails, it describes booking coordination through the Association of Tourist Guides of Príncipe and says accredited eco-guides are assigned for visits.

Source: [Natural Parks of São Tomé and Príncipe — Guides](https://parques.st/guias/).

The national tourism portal also maintains a page titled “Accredited Tourist Guides”: [Guide directory](https://visitsaotomeprincipe.st/en/node/410). Individual names and phone numbers from that page have deliberately not been imported into the public-facing database. An administrator may create an individual guide record only after confirming identity, current accreditation/status, profile permission and contact-sharing permission directly.

## Direct onboarding checklist

Before a provider can be marked verified and published:

1. Confirm the legal/public identity of the provider and the person authorised to represent it.
2. Confirm current operation and the island/locality served.
3. Confirm the provider's role: tour operator, local guide, experience provider or community organisation.
4. For guides, verify any applicable accreditation and protected-area access requirements with the responsible authority or association. Do not infer licence status from a directory listing.
5. Obtain explicit permission to publish the provider profile and its description.
6. Obtain separate permission for each direct contact channel to be displayed (email, telephone and WhatsApp).
7. Confirm services, languages, group limits, operating areas and any restrictions directly with the provider.
8. Obtain approved photographs and record image creator/licence/source before adding images.
9. Record confirmation date, representative/role and verification method in the admin workspace.
10. Publish only when verification and profile consent are recorded. Contact channels remain hidden unless contact consent is also recorded.

## Database and privacy controls

- Provider candidates are seeded as `pending_review`, unverified and without profile/contact consent.
- The public API returns only `published`, `is_verified=1`, `profile_consent=1` records.
- Public email, phone and WhatsApp are returned only when `contact_consent=1`.
- Internal verification notes, representative details and source-review metadata are never returned by the public API.
- Existing `guides` table/API remains unchanged for backward compatibility; new provider onboarding uses `tourism_providers`.
- The migration creates the new table and index; it does not alter or delete existing guide, tour, booking or accommodation records.
