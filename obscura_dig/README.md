# Obscura Deep

A pixel-art guessing game in one HTML file, set at sea. A boat lowers your diver on a rope, and the rarer
your answer, the deeper the diver sinks. Open `index.html` in any browser; nothing to install.

## How it plays

Each topic ("Name a mammal", "Name a capital city", ...) has a list of accepted answers sorted into five
levels of obscurity:

| Level | Example (mammal) | Points | Depth |
|---|---|---|---|
| Splash | dog | +10 | +100m |
| Shallows | giraffe | +25 | +250m |
| Twilight | armadillo | +45 | +450m |
| Midnight | pangolin | +70 | +700m |
| Abyss | solenodon | +100 | +1,000m |

Depth is always 10 times your points (70 points = 700m down). Wrong answers, passes and running out of time score 0. The game never shows answers you didn't give:
the reveal shows your own answer and its tier, and the results screen at the end lists your answers.

**Auto-correction:** misspellings are fixed when you lock in: swapped, missing or extra letters, plural/singular
mix-ups and sound-alike spellings ("elefant", "rhinocerous", "orangatang", "pomegranite", "Einstien", "saxaphone").
Short words allow one slip, 6-8 letters two, longer words three. An "AUTO-CORRECTED" tag pops up on screen and in the reveal.
Plurals, "the", "Mount", "River", "Sea" and similar words are forgiven too.

**Do you mean …?** If an answer isn't on the list but is close to one, the game asks instead of
marking it wrong, for example "lambo" → *Do you mean Lamborghini?* It looks further than auto-correction:
bigger typos, shortened words, a typo near the start ("eifel" → Eiffel Tower) and a word inside a
longer answer ("stranger" → Stranger Things). A one-letter fix on a word of five letters or fewer
("house" → horse) is asked rather than auto-corrected. Press **Yes** (or Enter) to use the suggestion, or
**No** (or Esc) to keep what you typed, which then counts as a normal miss. Being asked never costs a try.

**Three tries:** a wrong answer isn't final. Each topic gives you three tries while the timer runs; only a pass, running out
of time or a third miss scores 0. The reveal lists the answers you missed.

## Modes

| Mode | Rules |
|---|---|
| Classic | 10 topics, 30 seconds each. Best depth per sea is saved. |
| Blitz | 10 topics, 15 seconds each. |
| Daily Dive | The same 10 topics for everyone on a given day. The first try is scored; copy your result as an emoji grid to share. |
| Survival | Endless topics, 25 seconds each. 3 air tanks; every miss costs one. |
| Duel | Two players on one device take turns over 10 topics, each with their own diver. Deepest diver wins. |

## Rooms and lock-in

Every dive starts in a room. The main menu only asks for your diver name, with **Create room** and **Join room**.

1. Press **Create room**. In the room the host picks the **game mode** (Classic, Blitz, Survival, Daily Dive or Duel)
   and the **map** (one of the five seas, or Random Sea), then presses **Start dive**.
2. To play with friends, share the 5-letter room code. Friends type it and press **Join room**. Everyone gets the same
   topics after a 3-second countdown. Duel is a two-players-on-one-device mode, so it is only available in a room by yourself.
   **Joining only works on the game's claude.ai link, opened while signed in**, because that page provides the live
   room connection. The link must be shared with your friends first (the artifact's **Share** menu); a downloaded or
   Google Drive copy can host a solo room but can't join one, and pressing **Join room** there says so.
3. **Lock in** your answer. In a room with others, nobody's answer or depth is shown until every diver has locked in
   (or run out of time). Then all answers are revealed together, with a "Room answers" list.
4. A live scoreboard shows everyone's depth and who has locked in, and markers at the left edge show where the other divers are.
   The results screen ranks the room; the host's **Play again** starts the next round for everyone.

Joining by code uses the claude.ai artifact room service, so it needs the claude.ai link and a signed-in viewer.
Opened as a local file, **Create room** makes a solo room; you can still type a code, and **Join room** explains
that joining needs the claude.ai link.

## Dive profile and leaderboard

When a run ends, the results screen draws your **dive profile**: one line that steps down after each topic, with depth growing downward. Each dot is coloured by the tier that answer reached, and hovering or tapping a dot shows the topic, your answer and the metres it earned. In a duel both players get their own line.

The **Deepest Divers** board on the menu (and on the results screen) lists every player's deepest single run, with the map and mode. Each signed-in player has one row and only their own best run is kept: a shallower dive doesn't replace it. It only works on the game's claude.ai link while signed in; elsewhere the board explains that instead. People who open a public link from outside the owner's organisation can see the board but can't post to it unless the owner gives them edit access. Scores are sent by each player's own browser, so they can't be fully trusted, and the artifact's owner can remove rows. Duels don't go on the board.

## Maps

Each map has its own theme, scenery and way of going down:

| Map | Theme | You go down by | Topics |
|---|---|---|---|
| Wild Kingdom | Fossil Dig | digging with a shovel through bone-filled dirt | mammals, birds, fish, insects, sharks and whales, pets, dog and cat breeds, reptiles, dinosaurs, sea creatures, Australian animals, trees, flowers, monkeys and apes, African animals, rodents, horse breeds, mushrooms, plants, baby animal names, snakes, butterflies and moths, rainforest animals, farm crops |
| World Atlas | Open Ocean | diving from a boat | countries by continent, capitals, US cities, landmarks, rivers, islands, languages, mountains, seas, European and Asian cities, lakes, volcanoes, famous streets, African and Latin American cities, currencies, national parks, UK and Irish towns, castles and palaces, bridges, waterfalls |
| Kitchen Cosmos | Candy Mine | mining with a pickaxe through frosting, cake and chocolate | fruit, vegetables, cheese, pasta, herbs and spices, desserts, bread, nuts, world dishes, sauces, candy, drinks, breakfast foods, pizza toppings, soups, kitchen tools, restaurant chains, cookies, sandwiches, cereals, ice cream flavours, cakes, Italian, Mexican and Japanese food |
| Science Lab | Glacier Drill | drilling down through snow and ice | elements, moons, constellations, bones, organs, units, scientists, rocks, branches of science, space, weather, shapes, stars, diseases, inventions, programming languages, tools, car brands, vehicles, tech companies and apps, muscles, game consoles and computers, maths words, medicines, spacecraft |
| Arts & Play | Volcano Mine | mining through ash, obsidian and lava | instruments, sports, music genres, dances, colours, mythical creatures, gods, board games, painters, jobs, superheroes, composers, video games, Pokémon, cartoon characters, authors, Disney and Pixar movies, TV shows, singers and bands, fairy tales and nursery rhymes, athletes, movies, toys, holidays and festivals, famous artworks |
| Random Mix | Crystal Caves | caving through glowing rock | topics from every map |

Underground maps have a mine headframe and winch at the surface, a tunnel carved as you descend, cave pockets, fossils,
gems, ore veins, moles, worms, beetles, glowing bugs and lava blobs.

125 topics and roughly 50,000 accepted answers. In solo games the topics you haven't played yet (on this device) come first, so you only see repeats once you've been through a whole map; rooms and the Daily Dive still give everyone the same topics. Apart from the four country topics, every topic has at least 135 answers. The art is in a 32-bit-era 2D style: double-resolution pixels, smooth colour gradients, light rays, shaded canyon walls and detailed sprites. Each sea has its own colours, six depth zones, fish, turtles,
jellyfish, sharks, whales, anglerfish, a shipwreck in the midnight zone and treasure on the seabed.

## Screen layout

During a round the map fills the screen. Depth (left) and score (right) sit in boxes at the top with the ten
topic squares between them, the menu and sound buttons sit just below, the topic is on a card mid-screen and
the bottom bar holds a round countdown dial, the answer box and the Lock in button (Pass and your tries are
underneath). A faint scanline overlay gives it a CRT look.

## Sound

Everything is made live in the browser with the Web Audio API, so there are no sound files.

- **Music**: a short looping chiptune for the menu and one for each map. It gets muffled and quieter the deeper you go.
- **Background sound**: waves and bubbles in the ocean, rumbles and dripping water underground.
- **Effects**: digging sounds that match the map's tool (shovel, pickaxe, drill or sonar), lock-in, try again, auto-corrected answers, a clank for a miss, countdown, players joining, button taps and a tier fanfare on arrival.
- The **Sound** button cycles between *all*, *effects only* and *off*, and remembers your choice.

## Adding topics

Topics live in the `TOPICS` object in the script. Each one is
`T(question, options, tier1, tier2, tier3, tier4, tier5)`, where each tier is a comma-separated list and
`a|b` marks aliases of the same answer. A topic can give fewer than five tiers; the build splits the last one so
every topic ends up with all five.
