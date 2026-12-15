# Caerulea terrain

## B2.6.6 — Combined terrain validation

The final pass kept the approved generation settings unchanged. The ten seeds
listed under dry land validation were generated from scratch in Factorio 2.1.27
with Space Age 2.1.27, RExtended 2.5.10 and RESpace 0.0.1. A separate test mod
created Caerulea directly. No discovery, travel or production changes were needed.

### Distribution after starting area protection

Each 512 × 512 starting square sits inside a 2,048 × 2,048 regional square.
Only the regional squares contribute to the combined 41,943,040 tiles below.
All seven tiles appeared in every starting square and every regional square.

| Terrain | Target | Measured |
|---|---:|---:|
| Mineral Rock | 35% | 35.44% |
| Fractured Slate | 15% | 15.06% |
| Mineral Gravel | 8% | 7.98% |
| Crystalline Ground | 7% | 7.10% |
| Mineral Shore | 5% | 4.85% |
| Shallow Mineral Lake | 7% | 6.61% |
| Deep Mineral Lake | 23% | 22.97% |

Combined water coverage was 29.58%, within the 25–35% acceptance range.
Local coverage ranged from 22.58% on seed 42 to 41.38% on seed 55555.
The regional sample used tile centers eight tiles apart, with the classification
order described in B2.6.4. All five regions occurred on each seed.

| Region | Target share | Sampled share | Water within region |
|---|---:|---:|---:|
| Mineral Plains | 40% | 39.66% | 13.23% |
| Mineral Lake Districts | 25% | 25.53% | 57.91% |
| Crystalline Highlands | 15% | 14.95% | 9.67% |
| Crystalline Valleys | 15% | 15.13% | 30.35% |
| Mineral Archipelagos | 5% | 4.73% | 74.34% |

### Gameplay and compatibility

- All ten starts passed the B2.6.5 clearance, access and placement checks.
  Connected 8 × 8 blocks clear of water and cliffs covered 70.89–92.85% of
  the dry tiles per seed. Narrower paths can also be walkable.
- Each land type supported a belt, pipe, assembling machine 1 and solar panel
  at a tested position on every seed. Only Mineral Cliffs occurred naturally
  as entities. No ordinary water, resources, enemies or vegetation appeared.
- Each save reloaded. The offshore pump supplied Pressurized Water to a pipe,
  Cliff Explosives removed a cliff and both powered Water Condenser tiers
  produced ordinary water. Tests granted the existing Atmospheric Processing R1
  and Advanced Water Condenser research and supplied power externally. This
  checks machine operation, leaving progression and power supply for later.
- Samples on Nauvis, Vulcanus, Fulgora, Gleba and Aquilo contained no Caerulea
  tiles or Mineral Cliffs. All three locales had the same 12 nonempty entries.
- Comparing Factorio prototype dumps with and without RESpace found identical
  definitions for all 959 recipes, 404 technologies and 43 fluids. Existing
  prototypes changed only by adding mineral lake names to tile transitions
  and placement lists. Landfill accepts shallow water and Foundation accepts
  both depths. B2.6.3 records the separate blueprint and robot tests.

### Graphical review and tuning

The Factorio graphics benchmark rendered seed 12345 in daylight. The first
pass showed nearly black Fractured Slate and too little contrast between
Crystalline Ground and Mineral Shore. The revised temporary palette uses
the texture variants from `ice-rough` for slate and adjusts the five land tints.
The slate keeps its normal ground collision, movement and sounds. Map colors,
tile placement scores, cliff settings and starting layouts are unchanged.

The second pass covered the 2,048-tile overview, the 512-tile starting area,
the pump bank, a fractured plateau and a mixed shoreline at two zoom levels.
The cliff gaps, pale shore and two lake depths were visible. No missing textures
or broken transitions were apparent in those views. The textures remain
placeholders, particularly the icy pattern on the slate and the brown cliff
faces. Manual cursor placement of Landfill and Foundation remains unverified.

After the visual change, a repeat of seed 12345 matched the original tile counts
and cliff count. The engine reported 90% solar power, pressure 1,500 hPa,
gravity 15 m/s², a 28,800-tick day and Mineral Resonance 100 on Caerulea.
Mineral Resonance was zero on Nauvis.

## B2.6.5 — Starting area and Mineral Cliffs

The map seed selects one of three layouts and rotates or mirrors its local axes.
Each has a 50-tile landing zone, a 120-tile dry industrial radius and a 150-tile
cliff exclusion radius. The two clear expansion routes extend in opposite
directions from the landing point. Their provisional dimensions are 44 tiles
wide and 400 tiles long per side.

| Layout | Starting lake | Future Quartz center | Future Azurium center |
|---|---|---:|---:|
| Lakeside Plains | Centered along one side | 154 tiles | 183 tiles |
| Crystalline Basin | Offset toward a corner | 153 tiles | 180 tiles |
| Highland Border | Opposite a broader slate outcrop | 163 tiles | 201 tiles |

The lake's near bank includes a straight stretch for pumps. The rest follows
the local mineral noise. The rock and forest anchors bias the land toward
gravel and crystalline ground. The distances above describe provisional site
centers. B3 and B4 will supply deposits, rocks and crystal formations.

The native `cliff-caerulea` prototype uses temporarily tinted base cliff sprites
and standard Cliff Explosives. Contours follow the existing relief, with an
additional bias along valley rims. The cliff gap field interrupts the ridges
and plateau outlines. Placement avoids the starting lake, mine sites and both
expansion routes. RExtended's Tree Rock Eraser targets trees and a list of rock
entities that excludes this cliff.

### Starting area validation

Factorio 2.1.27 with Space Age and RExtended 2.5.10 generated all three layouts
across the ten seeds listed in the dry land tests below. Each test covered a
2,048 × 2,048 area centered on the landing point.

- Every start had a dry 120-tile radius and no cliffs within 150 tiles. The
  cargo landing pad and rocket silo both passed placement checks.
- Both expansion routes, the two 22-tile-radius future mine sites and the
  sampled paths to them were clear of water and cliffs. Connected 8 × 8 blocks
  of clear land reached all four map edges on eight seeds and three edges on
  seeds 55555 and 42424242.
- The nearest starting lake bank was 139–144 tiles from the center. Each bank
  supported 30 consecutive alternative offshore pump positions. After reloading
  each save, one pump supplied Pressurized Water to a pipe and standard Cliff
  Explosives removed a generated Mineral Cliff.
- Across the same seeds and areas, Caerulea had 23,644 cliff segments compared
  with 39,642 on default Nauvis, or 59.64% of Nauvis density. Water covered
  29.58% of Caerulea after applying the starting area rules.

These headless checks cover the sampled seeds. See B2.6.6 for rendered views.

## B2.6.4 — Geographical regions

Two broad seeded fields modify the existing basins and local rock patterns.
Geology moves from valleys through plains to highlands. Wetness gradually shifts
that inland terrain toward lake districts, then archipelagos. Each transition
blends the water level, relief and mineral concentration over the same interval.
The seven tile types and both lake reclamation rules apply in every region.

- **Mineral Plains** favor open Mineral Rock with occasional pools.
- **Mineral Lake Districts** raise the waterline across the existing basins.
- **Crystalline Highlands** favor Fractured Slate and lower water levels.
- **Crystalline Valleys** favor Crystalline Ground between wetter basins.
- **Mineral Archipelagos** have the highest water level. Local relief breaks
  the flooded terrain into islands, channels and submerged ridges.

The provisional region thresholds and terrain biases live in the `regions` table
in `Terrain-Settings.lua`. Thresholds use noise units. The region maps for review
show boundaries at the midpoint of each blend. These boundaries are only for
measurement and visualization. Terrain generation uses the full continuous blend.
Individual seeds can have very different local proportions.

### Regional validation

Factorio 2.1.27 generated ten fresh Caerulea surfaces with Space Age and
RExtended 2.5.10, using the seeds listed in the dry land tests below.
For each 2,048 × 2,048 area, the test sampled the region weights and the actual
tile every eight tiles in both directions. Each of the 655,360 points counted
once. Wetness selected archipelagos first, then lake districts. Elsewhere,
geology selected highlands, valleys or the remaining plains.

| Region | Target share | Sampled share | Target water | Sampled water within region |
|---|---:|---:|---:|---:|
| Mineral Plains | 40% | 39.66% | 5–15% | 13.36% |
| Mineral Lake Districts | 25% | 25.54% | 45–65% | 58.90% |
| Crystalline Highlands | 15% | 14.94% | 5–15% | 9.85% |
| Crystalline Valleys | 15% | 15.13% | 20–40% | 31.13% |
| Mineral Archipelagos | 5% | 4.72% | 65–85% | 75.79% |

The independent full count of 41,943,040 tiles measured 30.10% water across
the ten areas, within the combined 25–35% target. Individual samples ranged
from 22.96% on seed 42 to 42.13% on seed 55555. All five regions occurred in
each sampled area. Fractured Slate covered 40.99% of sampled highland points
and Crystalline Ground covered 19.52% of sampled valley points.

Every seed retained a dry 120-tile central radius. Each save reloaded and a
standard offshore pump delivered Pressurized Water to a pipe on a natural
shoreline. The standard planets showed no Caerulea tiles in the sampled areas.
The isolated test scripts generated the review maps from tile and noise data.
The subsequent B2.6.6 pass checked transitions in the graphical client.

## B2.6.3 — Mineral lakes

Both lake depths supply RExtended's `pressurized-water-r1` through the standard
offshore pump. Both block walking and ordinary construction. The default cover
is the material automatic placement selects when a building needs solid ground.

| Tile | Map color | Landfill | Foundation | Default cover | Surface target |
|---|---|---|---|---|---:|
| Shallow Mineral Lake | `#006486` | Yes | Yes | Landfill | 7% |
| Deep Mineral Lake | `#003E68` | No | Yes | Foundation | 23% |

The basin field has its own seed offset. Its height relative to the waterline
selects deep water, shallow water and the dry Mineral Shore band. These thresholds
are provisional noise values. The physical width of each band varies with slope.
Near the origin, the starting layout blends the regional basins into the dry
mainland, the expansion routes and the dedicated mineral lake.

The temporary graphics use the base water and deepwater prototypes with custom
effect colors. The land tiles use the base dry dirt shoreline masks. Reclaimed
tiles use the game's shared water transitions.

## Land terrain

Mineral Rock is the fallback inland. Higher relief favors Fractured Slate.
Mineral concentration separates gravel from crystalline ground, with a bias
toward crystalline ground in low areas.

| Land tile | Map color | Temporary Space Age texture | Approved share of eventual surface |
|---|---|---|---:|
| Mineral Rock | `#626872` | `snow-flat` | 35% |
| Fractured Slate | `#737A84` | `ice-rough` | 15% |
| Mineral Gravel | `#858B91` | `snow-lumpy` | 8% |
| Crystalline Ground | `#698B99` | `snow-crests` | 7% |
| Mineral Shore | `#82AAB5` | `snow-flat` | 5% |

Each tile uses normal ground collision and movement, rocky sounds, a temporary
tint and the source texture's edge masks. The engine draws the transitions.
The map colors are independent of texture lighting and tint.

## Implementation

The Lua modules are under `prototypes/Planets/Caerulea/`.

- `Terrain-Settings.lua` lists the approved colors and provisional noise parameters.
- `Noise-Expressions.lua` blends regional wetness and geology with local relief,
  mineral concentration and basin height.
- `Tiles.lua` registers the tiles and assigns scores, drawing order and textures.
- `Starting-Area.lua` shapes the landing zone, lake, routes and future sites.
- `Cliffs.lua` defines the cliff prototype and the contour and gap expressions.
- `Map-Gen.lua` enables the seven Caerulea tiles and Mineral Cliffs. Ordinary
  entity and decorative autoplace lists are empty at this stage.
- `Tile-Placement.lua` extends the allowed tile lists of Landfill and Foundation.
- `Caerulea.lua` attaches the map settings to the planet.

Use fresh surfaces to compare revisions because previously generated chunks retain
their terrain.

## Mineral lake validation — B2.6.3

The same ten seeds and sample sizes used in the dry land tests below produced
30.09% water overall, ranging from 26.90% to 32.96% per regional sample. All
ten samples fell within the 25–35% test range. The 120-tile central radius
stayed dry on every seed.

| Terrain | Target | Observed |
|---|---:|---:|
| Mineral Rock | 35% | 34.87% |
| Fractured Slate | 15% | 14.81% |
| Mineral Gravel | 8% | 8.06% |
| Crystalline Ground | 7% | 7.18% |
| Mineral Shore | 5% | 4.99% |
| Shallow Mineral Lake | 7% | 6.91% |
| Deep Mineral Lake | 23% | 23.18% |

On each seed the isolated test located a dry bank with the intake facing shallow
water, placed an offshore pump and pipe, then reloaded the save. After 60 ticks
the connected pipe contained Pressurized Water. The seven Caerulea tiles were
absent from the sampled areas of the other five planets.

On seed 12345 a separate test built a controlled shoreline with both depths
exposed. Both supplied Pressurized Water. Tile blueprints and construction robots
placed Landfill on shallow water and Foundation on both depths. Deep water rejected
the Landfill blueprint. A pump on reclaimed ground also supplied Pressurized Water.
Robot deconstruction restored the original depths. A character mining Landfill
also restored shallow water. B2.6.6 covers graphical shoreline transitions.

## Dry land validation — B2.6.1 and B2.6.2

Factorio and Space Age 2.1.27 loaded RESpace 0.0.1 with RExtended 2.5.10.
An isolated test script created Caerulea through `game.planets.caerulea.create_surface()`
and generated chunks around the origin. The test used world seeds 12345, 7, 42,
1234567, 314159, 9001, 55555, 20261215, 246810 and 42424242.

All five tiles appeared in each 512 × 512 starting sample and each 2,048 × 2,048
regional sample. The regional counts include the starting samples once.

| Tile | Target within land | Observed across 41,943,040 tiles |
|---|---:|---:|
| Mineral Rock | 50.0% | 51.3% |
| Fractured Slate | 21.4% | 20.0% |
| Mineral Gravel | 11.4% | 11.3% |
| Crystalline Ground | 10.0% | 10.1% |
| Mineral Shore | 7.1% | 7.3% |

The checks found only the five expected tiles and zero entities or decoratives
in the sampled regions. The engine accepted placement checks for a transport belt,
pipe, assembling machine 1 and solar panel at one position per terrain per seed.
No Caerulea tiles appeared in the sampled areas of the five standard planets.
The save for seed 42424242 reloaded and ran for five ticks. A separate fresh save
also succeeded with the production mod files alone.

Map previews use tile IDs exported from seed 12345 and the approved map colors.
See B2.6.6 for the later graphical review of land tints and terrain transitions.
