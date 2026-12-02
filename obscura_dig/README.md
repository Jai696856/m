# Obscura Deep

A pixel-art guessing game in one HTML file, set at sea. A boat lowers your diver on a rope, and the rarer
your answer, the deeper the diver sinks. Open `index.html` in any browser; nothing to install.

## How it plays

Each topic ("Name a mammal", "Name a capital city", ...) has a list of accepted answers sorted into five
levels of obscurity:

| Level | Example (mammal) | Depth |
|---|---|---|
| Splash | dog | +10m |
| Shallows | giraffe | +25m |
| Twilight | armadillo | +45m |
| Midnight | pangolin | +70m |
| Abyss | solenodon | +100m |

Wrong answers, passes and running out of time sink 0m. After each answer the game shows a few deeper
answers you could have given. The full list of your answers, with the deepest possible answer for each
topic, appears on the results screen at the end.

Small typos, plurals, "the", "Mount", "River", "Sea" and similar words are forgiven.

## Modes

| Mode | Rules |
|---|---|
| Classic | 10 topics, 30 seconds each. Best depth per sea is saved. |
| Blitz | 10 topics, 15 seconds each. |
| Daily Dive | The same 10 topics for everyone on a given day. The first try is scored; copy your result as an emoji grid to share. |
| Survival | Endless topics, 25 seconds each. 3 air tanks; every miss costs one. |
| Duel | Two players on one device take turns over 10 topics, each with their own diver. Deepest diver wins. |

## Online rooms

In the published claude.ai version, **Play online** lets friends dive together:

1. Enter a diver name and press **Create room**. You get a 5-letter room code.
2. Friends open the game, type the code and press **Join room**.
3. The host picks the mode (Race, Blitz or Survival) and the sea, then presses **Start dive**. After a 3-second countdown everyone gets the same topics.
4. During the dive a live scoreboard shows everyone's depth, and markers at the left edge show where the other divers are.
5. The results screen ranks the room. The host's **Play again** starts the next round for everyone.

Rooms use the claude.ai artifact room service, so they need the claude.ai link and a signed-in viewer. Opened as a
local file, the game shows the solo modes only.

## Seas

| Sea | Theme | Topics |
|---|---|---|
| Wild Kingdom | Coral Reef | mammals, birds, fish, insects, sharks and whales, pets, dog and cat breeds, reptiles, dinosaurs, sea creatures, Australian animals |
| World Atlas | Open Ocean | countries by continent, capitals, US cities, landmarks, rivers, islands, languages, mountains, seas |
| Kitchen Cosmos | Soda Sea | fruit, vegetables, cheese, pasta, herbs and spices, desserts, bread, nuts, world dishes, sauces, candy, drinks |
| Science Lab | Polar Sea | elements, moons, constellations, bones, organs, units, scientists, rocks, branches of science, space, weather, shapes |
| Arts & Play | Volcanic Sea | instruments, sports, music genres, dances, colours, mythical creatures, gods, board games, painters, jobs, superheroes, composers |
| Random Sea | Glow Lagoon | topics from every sea |

60 topics and roughly 11,000 accepted answers. The art is in a 32-bit-era 2D style: double-resolution pixels, smooth colour gradients, light rays, shaded canyon walls and detailed sprites. Each sea has its own colours, six depth zones, fish, turtles,
jellyfish, sharks, whales, anglerfish, a shipwreck in the midnight zone and treasure on the seabed.

## Adding topics

Topics live in the `TOPICS` object in the script. Each one is
`T(question, options, tier1, tier2, tier3, tier4, tier5)`, where each tier is a comma-separated list and
`a|b` marks aliases of the same answer.
