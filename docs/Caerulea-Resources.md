# Caerulea resources

## B3.1 — Resource prototypes and mining

Both finite deposits use Factorio's existing `basic-solid` category. Each
operation yields one existing RExtended item before productivity bonuses.
Neither deposit requires mining fluid. RESpace leaves drill and character
prototypes unchanged.

| Resource | Prototype | Mining result | Base mining time |
|---|---|---|---:|
| Blue Quartz | `caerulea-blue-quartz` | `blue-quartz-r1` | 1 s |
| Azurium Crystal | `caerulea-azurium` | `azurium-crystal-r1` | 1.5 s |

`prototypes/Planets/Caerulea/Resources.lua` reuses the item icons and temporarily
borrows stone graphics for the depletion stages. Neither prototype has autoplace.
The test mod placed individual deposits on Caerulea. Normal maps will have no
crystal deposits until the placement steps are implemented.

### Validation

Factorio and Space Age 2.1.27 ran separate tests on seed 12345 with the installed
RExtended 2.5.10 package and the local 2.5.11 source. Each run checked all six
planet surfaces before placing test resources. The standard character mined
both crystals and a control deposit of iron ore.

After save and reload, the burner, electric, R2, R3 and Big Mining Drills each
delivered the expected items to chests and exhausted all three test deposits.
All 15 combinations passed on each version.

With RExtended 2.5.10, a second test compared output after 900 ticks on larger
deposits. A 100% mining productivity bonus doubled output without increasing
depletion in all 15 cases. Prototype comparisons with RESpace enabled and disabled
confirmed identical mining drills, characters, resource categories, recipes,
technologies and fluids.

### Approved placement targets for later steps

Blue Quartz and Azurium account for 55% and 45% of deposit count respectively.
Together they should cover 3–5% of dry land. The starting deposits will contain
750,000 Blue Quartz and 600,000 Azurium at default richness. Keep approximately
16 tiles between different resources where practical.

| Size | Approximate diameter | Total units | Frequency |
|---|---:|---:|---:|
| Small | 15–25 tiles | 100,000–350,000 | 25% |
| Medium | 25–45 tiles | 350,000–1,000,000 | 40% |
| Large | 45–70 tiles | 1,000,000–3,000,000 | 25% |
| Massive | 70–100 tiles | 3,000,000–8,000,000 | 10% |
