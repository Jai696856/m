# Obscura Dig

A pixel-art trivia digging game in one HTML file. Open `index.html` in any browser; nothing to install.

## How it plays

- Pick a world. Each expedition has **10 topics** ("Name a mammal", "Name a capital city", ...).
- Type any answer that fits. Every topic has a list of accepted answers sorted into five tiers of obscurity.
  The rarer your answer, the deeper your miner digs:

  | Tier | Name | Depth |
  |---|---|---|
  | 1 | Surface (everyone says it) | +10m |
  | 2 | Shallow | +25m |
  | 3 | Deep | +45m |
  | 4 | Abyss | +70m |
  | 5 | Core (almost nobody knows it) | +100m |

- Wrong answers, passes and running out of the 30-second timer dig 0m.
- After each answer you see a few deeper answers you could have given.
- Small typos, plurals, "the", "Mount", "River", "Sea" and similar words are forgiven.
- The best depth per world is saved in the browser.

## Worlds

| World | Biome | Topics |
|---|---|---|
| Wild Kingdom | Jungle Roots | mammals, birds, fish, insects, dog and cat breeds, reptiles, dinosaurs, sea creatures, Australian animals |
| World Atlas | Dune Sea | countries by continent, capitals, rivers, islands, languages, mountains, seas |
| Kitchen Cosmos | Sugar Strata | fruit, vegetables, cheese, pasta, herbs and spices, desserts, bread, nuts, world dishes, sauces |
| Science Lab | Frost Shelf | elements, moons, constellations, bones, organs, units, scientists, rocks, branches of science, space |
| Arts & Play | Ember Peak | instruments, sports, music genres, dances, colours, mythical creatures, gods, board games, painters, jobs |
| Mixed Mayhem | Prism Caves | 10 random topics from every world |

Each biome has its own six pixel layers, from the surface down to a glowing core.

## Adding topics

Topics live in the `TOPICS` object near the top of the script. Each one is
`T(question, options, tier1, tier2, tier3, tier4, tier5)`, where each tier is a comma-separated list and
`a|b` marks aliases of the same answer.
