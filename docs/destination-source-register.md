# Sprint 1.6 — Destination source register

Research date: 2026-11-28.

The coordinate values below are transcribed from individual PTRS destination entries.
They represent mapped points, not surveyed property boundaries.

| Destination | Latitude | Longitude | Coordinate source |
|---|---:|---:|---|
| Lagoa Azul | 0.40710 | 6.61023 | [PTRS map entry](https://ptrs-st.org/guia-sao-tome-e-principe/?ponto=mapa-poi-lagoa-azul) |
| Roça Monte Café – Coffee Museum | 0.29975 | 6.64027 | [PTRS map entry](https://ptrs-st.org/guia-sao-tome-e-principe/?ponto=mapa-poi-roca-monte-cafe) |
| Bom Sucesso Botanical Garden | 0.28905 | 6.61216 | [PTRS map entry](https://ptrs-st.org/guia-sao-tome-e-principe/?ponto=mapa-poi-jardim-botanico) |
| Obô Natural Park – São Tomé | 0.20812 | 6.54787 | [PTRS map entry](https://ptrs-st.org/guia-sao-tome-e-principe/?ponto=mapa-poi-parque-obo) |
| Pico Cão Grande | 0.11819 | 6.56636 | [PTRS map entry](https://ptrs-st.org/guia-sao-tome-e-principe/?ponto=mapa-poi-pico-cao-grande) |
| São Nicolau Waterfall | 0.28607 | 6.62528 | [PTRS map entry](https://ptrs-st.org/guia-sao-tome-e-principe/?ponto=mapa-poi-cascata-sao-nicolau) |
| Ilhéu das Rolas | -0.00494 | 6.52046 | [PTRS map entry](https://ptrs-st.org/guia-sao-tome-e-principe/?ponto=mapa-poi-ilheu-rolas) |

## Description sources

- [Official tourism portal](https://turismo.gov.st/en)
- [Downtown São Tomé: Roça Monte Café, Bom Sucesso Botanical Garden, Obô Natural Park and waterfalls](https://turismo.gov.st/en/downtown-sao-tome)
- [Nature and adventure activities: São Nicolau Waterfall](https://turismo.gov.st/en/organiser-mon-sejour/que-faire-sao-tome-e-principe/nature-and-adventure-activities)
- [Nature / island heritage: Ilhéu das Rolas](https://turismo.gov.st/en/pourquoi-sao-tome-et-principe/nature/island-paradise)
- [Lagoa Azul](https://turismo.gov.st/en)
- [UNESCO — Príncipe Biosphere Reserve](https://www.unesco.org/en/mab/island-principe)

## Verification scope

The public map's existing verification flag is specifically a **coordinate/map-point check**.
It is not a certification of access, safety, hours, amenities, operator status, conservation
rules, travel time, or booking availability. Confirm those details with local authorities
or the relevant community/operator before publishing them as visitor instructions.

The current curated seed intentionally does not add fictional guides, ratings, package
prices, durations, or availability. Existing database records are not altered by changing
this seed file; review and back up a live database before any separate cleanup.

## Sprint 1.7 — Príncipe coordinate verification and destination media

All six Príncipe records now have a representative map point. The exact evidence and
limitations are documented in each record's internal `location_notes`.

| Destination | Latitude | Longitude | Evidence |
|---|---:|---:|---|
| Roça Sundy | 1.669514 | 7.383142 | Geotagged main-house point on [Wikimedia Commons](https://commons.wikimedia.org/wiki/Category:Ro%C3%A7a_Sundy); corroborating [geosite study](https://link.springer.com/article/10.1007/s12371-023-00887-w) |
| Praia Banana | 1.690390 | 7.442010 | [OpenStreetMap beach feature](https://mapcarta.com/17168216), with nearby geotagged photo |
| Praia Grande – Príncipe | 1.669710 | 7.447970 | [OpenStreetMap beach feature](https://mapcarta.com/17167890), cross-checked with official tourism location description |
| Pico Papagaio | 1.610400 | 7.391800 | [OpenStreetMap peak node](https://mapcarta.com/N2509046780) |
| Oquê Pipi Waterfall | 1.597778 | 7.413889 | Peer-reviewed study coordinates 1°35′52″N, 7°24′50″E |
| Santo António – Príncipe | 1.638611 | 7.420556 | UK Government [Toponymic Factfile](https://assets.publishing.service.gov.uk/media/68aee1d3969253904d155896/Sao_Tome_and_Principe_Toponymic_Factfile.pdf) |

Map points are representative geographic references, not survey-grade boundaries.
The official Príncipe guide supports destination identity and context:
https://turismo.gov.st/en/principe-island. The Natural Parks authority identifies
Oquê Pipi and Pico Papagaio trails and requires accredited guides for park trails:
https://parques.st/trilhas/.

### Licensed destination photographs

- Roça Sundy — Josep M. Gracia, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/), [source](https://commons.wikimedia.org/wiki/File:SUN_-_Main_house_of_Roca_Sundy,_Principe,_Sao_Tome_and_Principe,_2021.jpg).
- Praia Banana — Adelino Manuel Pinheiro Marques da Silva, [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/), [source](https://commons.wikimedia.org/wiki/File:Praia_Banana_-_panoramio.jpg).
- Pico Papagaio — David Stanley, [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/), [source](https://commons.wikimedia.org/wiki/File:Pico_Papagaio_(20504263334).jpg). The image shows the peak behind Santo António.
- Santo António — David Stanley, [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/), [source](https://commons.wikimedia.org/wiki/File:Street_in_Santo_Antonio_-_Principe_2015.jpg).

No photo is currently assigned to Praia Grande or Oquê Pipi because the sources
reviewed did not provide a clearly reusable destination-specific image. Official
tourism/park images were located, but their reuse terms were not explicit.
