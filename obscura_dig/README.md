# Obscura Deep

A pixel-art guessing game in one HTML file, set at sea: a boat lowers your diver on a rope, and rarer answers send them deeper. Open `index.html` in any browser; nothing to install.

## How it plays

- Pick a world. Each expedition has **10 topics** ("Name a mammal", "Name a capital city", ...).
- Type any answer that fits. Every topic has a list of accepted answers sorted into five tiers of obscurity.
  The rarer your answer, the deeper your diver sinks:

  | Tier | Name | Depth |
  |---|---|---|
  | 1 | Splash (everyone says it) | +10m |
  | 2 | Shallows | +25m |
  | 3 | Twilight | +45m |
  | 4 | Midnight | +70m |
  | 5 | Abyss (almost nobody knows it) | +100m |

- Wrong answers, passes and running out of the 30-second timer sink 0m.
- After each answer you see a few deeper answers you could have given.
- Small typos, plurals, "the", "Mount", "River", "Sea" and similar words are forgiven.
- The best depth per sea is saved in the browser.

## Seas

| Sea | Theme | Topics |
|---|---|---|
| Wild Kingdom | Coral Reef | mammals, birds, fish, insects, dog and cat breeds, reptiles, dinosaurs, sea creatures, Australian animals |
| World Atlas | Open Ocean | countries by continent, capitals, rivers, islands, languages, mountains, seas |
| Kitchen Cosmos | Soda Sea | fruit, vegetables, cheese, pasta, herbs and spices, desserts, bread, nuts, world dishes, sauces |
| Science Lab | Polar Sea | elements, moons, constellations, bones, organs, units, scientists, rocks, branches of science, space |
| Arts & Play | Volcanic Sea | instruments, sports, music genres, dances, colours, mythical creatures, gods, board games, painters, jobs |
| Random Dive | Glow Lagoon | 10 random topics from every sea |

Each sea has its own colours, sea life and six depth zones, from sunny shallows down to a dark trench.

## Adding topics

Topics live in the `TOPICS` object near the top of the script. Each one is
`T(question, options, tier1, tier2, tier3, tier4, tier5)`, where each tier is a comma-separated list and
`a|b` marks aliases of the same answer.
