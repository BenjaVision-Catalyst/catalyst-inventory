# ThatGame catalog migration coverage

The ThatGame catalog builds in GT and on the GemStone 3.7.5 Seaside
DevKit. The same source supplies the catalog and the Gear runtime used
in both checks.

| Area | Reconciled coverage |
| --- | --- |
| Weapons | All 316 statistics rows and all 141 named or exotic detail rows resolve to catalog definitions. The catalog has 323 weapons, including six signature weapons and the detail-only Archivist. The 174 base weapon generation fixture still matches its verified baseline. |
| Wearables | 37 brand sets and 28 classified sets contribute 325 standard pieces. All 85 in-scope named and exotic wearables are present, for 410 wearable definitions. The 12 holster rows were excluded. |
| Gadgets | 43 variants across 12 families, 272 stat tracks, 17 damage applicability profiles with 23 canonical attribute links, 43 Expertise rules, nine Overcharge effects, and 12 specialization gadget mods. |
| Mods and sockets | 256 modification definitions cover weapon attachments, factory fittings, wearable mods and gadget mods. Socket tests cover direct compatibility, hard value limits and specialization changes. |
| Talents and calculations | 359 talents have their individual descriptions. Scoped calculation groups, independent amplifiers, caps, and mixed set bonuses are covered by the Gear tests. |
| Specializations | Six specializations account for all 100 perk rows. There are 42 direct equipment rewards and 58 executable perks. The weapon, gadget and mod rewards, six grenade profiles, and armor kit effects use canonical catalog objects. |
| Expertise | All 323 weapons, 410 wearables and 43 gadgets have authored Expertise support. A player's earned level applies to carried copies of the same definition. |
| Loot | 125 sources link 341 distinct definitions through 518 memberships. The catalog retains 5 blueprint-gated memberships and 14 stated drop chances. |
| Handheld tools | The Laser Block Cutter and Loose-Material Collector use the two main handheld positions. Each has one major and one minor roll for equip testing. |
| Totals | 1,040 item definitions, 60 item types, 89 attributes, 69 stat rules, and 149 pools. The eight item tiers are defined. |

## ACF weapon models

All 323 weapon definitions resolve to a FullSample skeletal mesh. Authoring
sets the default on the weapon type and specifies each signature weapon’s
model alongside its definition. Gear Inventory weapon cards expose the
resolved Unreal asset path as `weaponModelAsset`.

| ACF model | Assigned weapons |
| --- | --- |
| Pistol | Pistols |
| Rifle | Assault rifles, rifles, marksman rifles, light machine guns, submachine guns, the Minigun and TAC-50 |
| Shotgun | Shotguns, auxiliary shotguns, both signature launchers and the K8 flamethrower |
| Recurve bow | Crossbow |

FirstPlanet draws Gateway-owned weapons using the matching stock ACF item in
standalone Play-in-Editor. Inventory applies model references on confirmed
loadouts. The Gear snapshot backfill assigns missing models to matching legacy
weapons without regenerating their level, attributes, fittings or talents.

## Verification

- The complete Gear and Inventory suites passed 576 tests in GT after the portability changes.
- The Metacello baseline resolves without the retired packages. The Rowan Core and ThatGame manifests reference existing source packages.
- Independent model verification of fixed definitions, scoped bonuses, deterministic weapon generation, gadget values, specialization selections, and gated loot generation.
- The catalog audit found zero validation errors. The Gear model, runtime and ThatGame authoring packages contain no references to the legacy workbook classes or worksheet coordinates.
- The 316 weapon rows reconcile to 1,575 numeric fields for rate of fire, base magazine capacity, empty reload time, damage and optimal range. Six fields in the source incorporate a named talent. Calculating with the equipped talent reproduces those values, including source rounding. Underboss's five workbook fields are blank. Its launch profile uses the approved balance values recorded in the migration ledger.

- A clean Seaside DevKit copy loaded all 52 Inventory, catalog and Gear Runtime packages through linked Topaz and Tonel. All 6,011 methods compiled. The smoke checks covered Inventory row lookup, nonfinite number rejection, catalog validation and the 1,038-item and 125-loot-pool census. They also covered Underboss generation and equipment, weapon stat calculation, a confirmed event and release pinning through a second publication.

## Assumptions and remaining source gaps

- Six gadget tracks retain their base values through 42 formerly blank tier adjustments. The 72 written adjustments now resolve to numeric values. Banshee Pulse exposes Charge Speed independently of Cooldown. All gadget stat tracks now resolve to numeric values through Overcharge. Assault and Sniper Turret fire rates match base PvE DPS within one damage point per second.
- All six signature weapons carry fixed base combat and ammunition profiles. Each full grant supplies 3,000,000 base PvE damage to one target. Every 12 confirmed points earns one full grant, with excess carried forward. Tip of the Spear’s direct grants are independent. The ledger records other authored tuning, including the 5% value for My Home is My Castle.
- Loot selects equally among eligible entries once a reward has been requested. The host applies reported drop chances and encounter eligibility separately. Standard loot excludes named gear. Mission Exotic Rewards provides provisional mission boss or completion drops, and Ember Engine follows the classified Light Zone and Dark Zone sources. Underboss joins Mission Exotic Rewards. Impetus drops through a separate Galveston High-End pool, preserving the BTSU Datagloves Exotic roll.
- The Watch bonus table describes account progression. Its values are retained in the migration ledger for future host integration. Level-dependent tier roll scaling and the Prototype conversion recipe remain in the progression scope previously deferred. The ledger retains the source Prototype caps and the ambiguous cells.
- Rowan loading and restart verification for an encounter using the full ThatGame catalog remain open.

The migration ledger contains the workbook coordinates, balance decisions and source gaps. [Migration ledger](thatgame-catalog-migration.md)
