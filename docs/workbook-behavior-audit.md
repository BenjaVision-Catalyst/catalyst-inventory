# Workbook behavior audit

> Historical checkpoint for the retired workbook implementation. The recorded
> commands refer to the [archived Inventory revision](https://github.com/BenjaVision-Catalyst/catalyst-inventory/tree/fcb094c484b1da9b69de2171af49dfb9c84ee29e).

The Division 2 workbook is the balance source for the GT catalog. The
Specializations and Skill List tabs provide behavior text and numeric tracks.
Use outside evidence to clarify a missing or ambiguous rule, and record the
source beside the rule.

| Workbook evidence | Smalltalk coverage | Open source questions |
| --- | --- | --- |
| Specializations G16:H16, K16:L16, G36:H36, K35:L35, G55:H55, K55:L55 | Grenade profiles resolve statuses against eligible targets and known areas. Fragmentation reports damage and bleed. Cluster reports secondary detonations. | The workbook supplies no damage magnitudes, status durations, cluster count, or numeric radius for these entries. The dated Riot Foam radius below fills one gap. |
| Specializations G12:H12, K12:L12, G32:H32, K31:L31, G51:H51, K51:L51 | Tactician, Mender, Artificer, Banshee, Artillery and Striker have targeting and effect profiles. Known effect parameters come from the variant's effective tier stats, including selected upgrades. Striker applies the 10-metre ally range from Skill List D279 when given an ally distance. | Striker's tier-zero bonus is 5% per enemy. Skill List E277:K277 leaves the conversion from Buff Strength to damage unspecified. The workbook records a Buff Angle of 45 in D278 and leaves its geometric interpretation open. |
| Specializations G13:H14, K13:L14, G33:H34 | Liquid Cooling adds 10% to Artificer Duration. Carbon Fiber Frame records Scan Range as the supported target. Magnetic Disc records the workbook’s Health target. The catalog preserves all three original numeric annotations. | Carbon Fiber Frame has conflicting range units. Magnetic Disc has conflicting descriptions of the Health change. Both applied bonuses remain unspecified. |
| Skill List L49, L65, L69, L80, L257, L261, L266, L271, L277 | All nine named overcharge entries evaluate only during overcharge. Immunizing Serum reports 10 seconds of immunity on trap contact. Weakness Exploit grants 15% amplification against pulsed targets to the agent and allies. Shield Wall applies invulnerability to the shield. | Stacking with other Overcharge sources remains unspecified. |
| Gear Named + Exotics F101:G101 | BTSU Datagloves grant 15% Hive cooldown haste per Gadget tier. On Hive detonation, Transference Overclock refreshes the wearer’s Gadget cooldowns and grants 15 seconds of Overcharge. At tier six, allies receive the same effects and each recipient has a 120-second lockout for this talent. | The Haste calculation for the Overcharge tier and its interaction with other sources remain unspecified. |
| Gear Named + Exotics F81:G81 | Combat Medic supplies +80% manual revive speed, 50% shorter Weakened duration, and +45% Hive efficiency. Both revive participants receive 50% damage resistance during the revive and for 5 seconds after a successful Hive revive or 10 seconds after a successful manual revive. Successful revives grant +1 Gadget tier for 5 seconds below tier 6 or 15 seconds of Overcharge at tier 6. | Success while already Overcharged and stacking with other sources remain unspecified. |
| Gear Talents D44:F44 and Gear Named + Exotics F23:G23 | Energize and Perfect Energize grant +1 Gadget tier for 15 seconds on armor-kit use below tier 6 and grant Overcharge at tier 6. The cooldown is 60 seconds for Energize and 30 seconds for Perfect Energize. Axel uses the same Perfect Energize rule. | The Overcharge duration, behavior while already Overcharged, and cooldown interactions between sources remain unspecified. |
| Gear Named + Exotics F79:G79 | Acosta’s Go-Bag refunds the thrown grenade and grants +1 Gadget tier for 15 seconds below tier 6 or 15 seconds of Overcharge at tier 6. Activations have a 60-second cooldown. The rule also exposes the five passive capacity and attribute bonuses. | Behavior when already Overcharged and stacking with other sources remain unspecified. |
| Gearsets E31:G31 | Measured Assembly unlocks Huddle at four pieces. Each ally in Hive or Smart Cover range contributes +1 Gadget tier. Four qualifying seconds at tier 6 grant 15 seconds of Overcharge, with a 40-second cooldown or 25 with Hivemind. Huddle intercepts incoming mortars and enemy Gadgets in range. The interception cooldown is 10 seconds or 1 with Smart Cooperation. | The catalog records the reported 20% faster interception cooldown per nearby ally. Its stacking formula, cooldown floor, and interactions with other Overcharge sources remain unspecified. |
| Gearsets E23:G23 | Hard Wired unlocks Feedback Loop at four pieces. Using or canceling a Gadget subtracts 30 seconds from the other Gadget’s cooldown and grants +10% total Gadget damage and repair for 20 seconds. Positive Reinforcement raises both bonuses to 25%. Short Circuit reduces the 10-second talent cooldown to 5 seconds. | The catalog uses the workbook’s timings. Buff stacking and separate PvP values remain unspecified. |
| Gearsets E43:G43 | Rigger’s four-piece Tend and Befriend gives the interacted Gadget +25% damage for 10 seconds on use, deployment, target change, or healing. Best Buds raises it to 50%. The active buff cannot refresh. Complete Uptime resets the canceled Gadget’s own cooldown. | Gadget-specific cancel eligibility, interactions beyond the documented list, and buff stacking remain unspecified. |
| Skill List E28:K28, E38:K38, K61, E79:K79, K117, K125, K136, K143, K151 and Attribute Info E49,G49 | Nine cooldown and refill tracks now convert documented Skill Haste percentages to durations using base seconds divided by one plus haste. Skill Efficiency contributes equally to the six documented stats. For a raw cooldown, its actual haste is added to ordinary Skill Haste before dividing the base by one plus their sum. Only the reported Efficiency-derived haste doubles. | Per-Gadget cooldown floors and interactions with separate cooldown effects remain unspecified. |
| Gear Talents D21:F21 and K21 and Gear Named + Exotics F38:G38 | Skilled and Perfectly Skilled roll on Gadget kills. Chances are 25% and 30% in PvE and 20% and 25% in DZ/PvP, respectively. A success resets active Gadget cooldowns or banks one reset for the next Gadget cooldown if none is active. Caesar’s Guard documents the Perfect talent. | Bank expiration, persistence across encounters, and interactions with individual Gadget charges remain unspecified. |
| Gear Talents D22:F22 | Tag Team marks the last enemy damaged by a Gadget. Weapon damage to the marked enemy consumes the mark when a Gadget cooldown is active, subtracts six seconds from active cooldowns down to zero, and starts a four-second talent cooldown. | Mark expiry, transfer after a target dies, and a separate PvP value remain unspecified. |
| Gear Talents D24:K24 and Gear Named + Exotics F22:K22 | Tamper Proof and Perfectly Tamper Proof shock an enemy entering range of an armed Hive, Turret, or Remote Pulse. The Perfect talent also supports Decoy and is fixed on Proxy, a named Backpack. Arming takes two seconds. The PvE radius is 3 metres and per-Gadget cooldowns are 10 and 8 seconds. The revised PvP radius is 4 metres and cooldowns are 15 and 10 seconds. | Shock duration, whether an enemy already in range at arming time triggers the effect, and cooldown carryover to a new deployment remain unspecified. |
| Gear Talents D27:F27 and Gear Named + Exotics F16:K16 | Tech Support and Perfect Tech Support grant 25% total Gadget damage for 25 and 27 seconds respectively on a Gadget kill. Each qualifying kill starts the window again. Percussive Maintenance generates with the fixed Perfect talent, +1 Gadget tier, two basic minors and one gear mod socket. | The catalog uses the workbook duration where external descriptions differ. A separate PvP profile and stacking with other effects remain unspecified. |
| Gear Talents D46:F46 and Gear Named + Exotics F8:K8 | Overclock and Perfect Overclock affect the wearer and allies within 7 m and 15 m of the wearer’s deployed Gadget, respectively. They grant 25% and 30% reload speed and subtract an extra 0.2 and 0.6 seconds from each active Gadget cooldown per second, down to zero. Hermano generates with fixed Perfect Overclock. | Overlapping deployments and talent sources, partial-second timing, and separate PvP values remain unspecified. |
| Gear Talents D45:F45 and Gear Named + Exotics F19:G19 | Calculated and Perfectly Calculated report a 10% and 15% Gadget cooldown reduction respectively on a kill from cover. Battery Pack is the named source of the Perfect talent. | The current cooldown basis, stacking with other cooldown effects, and separate PvP values remain unspecified. |
| Skill List M15:M277 and Attribute Info B69:C71 | All 43 gadget entries calculate a 1% contribution per expertise grade. Forty-two link to a stat track. Ordinary damage contributions are additive. Achilles exposes a multiplier of 1 plus its Grade contribution for a hit on a marked zone. The catalog also evaluates Grade upgrade eligibility using item-type Proficiency and account Expertise. | Achilles has no standalone numeric damage track. Its underlying damage formula, mark thresholds, and interactions with other amplifiers remain unspecified. Non-damage Gadget stacking remains unspecified. |
| Skill List M151 and D156:K156 | Artificer Hive Tech Efficiency adds 1% of the base Buff Amount per Grade. Its 10% base yields 0.1 percentage point per Grade, added to tier-scaled Buff Amount. | Stacking with external buffs and formulas for other Hive tracks remain unspecified. |
| Skill List M277 and C283:K283 | Striker Shield’s 1% Regeneration per Grade is mapped to Active Regeneration. The catalog resolves the tier-only rate from a base of 39,817 and the 10% through 60% tier increases in D283:K283. Overcharge uses the same 60% increase as tier 6. The Grade contribution is exposed independently. | The sources do not establish how the Expertise contribution combines with Gadget tiers or mods. |
| Attribute Info B69:C69 and B71:C71 | Weapon and armor Expertise each contribute 1% per item Grade of the weapon’s base damage or the gear piece’s base armor. The weapon contribution is additive with ordinary weapon-damage bonuses. | Calculation and presentation of a full loadout total are separate from these per-item contributions. |
| Attribute Info E2:F9 and Weapons P2:R8 | Ordinary launch weapons and linked named and exotic weapons with class rules resolve their class attribute and innate headshot reference separately. Generation accepts supplied secondary rolls with a documented standard cap. TUY8S3.2 resolves the Rifle entries to 34% for High-End and Exotic, 51% for Prototype, and 80% innate Headshot Damage. The catalog preserves the original workbook entries. | The marksman rifle Prototype cap, roll minima and distributions remain unspecified. Existing spawn calls can omit secondary rolls. |
| Weapons Named + Exotics E59, E64, E76, E77, E97 and Weapons G8 and O8 | Backup Boomstick generates as a shotgun with a 17% shotgun damage core and the sidearm slot. Generation retains The Mop's 10% armor on kill, The White Death and Oh Carol's 137% headshot damage, and TDI Kard Custom's active-weapon skill tier. First Sight generation exposes 85% innate headshot damage and a 2.8-second empty reload as numeric built-in stats. | The Named + Exotics E4 reload-speed penalty is preserved as source text. Its calculation and interactions with other reload modifiers remain unspecified. Other intrinsic adjustments remain in the source rows. |
| Weapons M140, M142 and Weapons Named + Exotics E49 | Slingshot generates with a fixed total optimal range of 60 metres. Both Slingshot workbook entries support that total. | The named entry reports +45, while the standard Tactical UMP-45 lists 16 metres. The relationship between the two remains unspecified. |
| Weapons C192:O192 and Weapons Named + Exotics E146:G146 | The Sheriff keeps the workbook’s base stats and exposes Autentico’s built-in +35% Weapon Damage and +100% Accuracy. Its falloff policy explicitly specifies no damage drop-off. | The sources give no independent maximum hit distance or pellet spread formula. |
| Weapons E156 and E159 and Weapons Named + Exotics E52 | Rock n' Roll generates with Perfectly Extra as its fixed talent. Its 30-round catalog capacity already includes the 50% increase from the standard ACS-12's 20 rounds. | Magazine bonus stacking and weapon-swap ammo behavior remain unspecified. |
| Weapon Talents B54:D54 and Weapons Named + Exotics E42, E90 | Swap Chain generates with fixed Perfect Unwavering. Standard and Perfect Unwavering grant +300% and +400% handling respectively for five seconds after a swap to the weapon. Kills refresh the active buff. Swapping away starts a five-second lockout shared by Unwavering weapons. | The workbook entries supply no separate PvP magnitude or individual handling-stat formulas. |
| Weapons Named + Exotics F112:G112 and Attribute Info E10:E22 | Capacitor uses a Damage to Armor secondary core, capped at 12%, and excludes Damage to Armor from its basic minor choices. Exotics with a documented basic minor rule validate optional supplied ID/value pairs independently of cores and factory attachments. The Prototype conversion rule excludes Exotic items such as Capacitor. | Item-specific conversion eligibility within supported qualities, automatic minor selection, and roll distributions remain unspecified. |

Ubisoft's Episode 1 patch notes give the Riot Foam grenade a 3-metre radius.
The grenade definition records this dated source. [Episode 1 Patch Notes](https://www.ubisoft.com/en-gb/game/the-division/the-division-2/news-updates/3pepSvWluJRxzkWZeEWv56/episode-1-patch-notes)

Ubisoft's Technician notes explain that Artificer can repair friendly gadgets,
including held gadgets, and limits targets to the owner's gadgets while carried.
The workbook's Skill Repair and Skill Refresh tracks supply the measured
parameters. [Specialization #5: Technician](https://www.ubisoft.com/en-gb/game/the-division/the-division-2/news-updates/72QDo5hg6DSrOESF2fPJzU/specialization-5-technician)

Ubisoft's Expertise preview distinguishes item Grade from account Expertise
Level. It gave a provisional rate of 1% per Grade for weapon base damage
and gear base armor. Live player observations of weapon upgrades and armor
upgrades corroborate those rates and the distinction between base and total.
The catalog uses the workbook's additive operations.
[Weapon upgrade observation](https://www.reddit.com/r/thedivision_2/comments/1ru3x50/expertise_wtf/)
[Armor upgrade measurements](https://www.reddit.com/r/thedivision/comments/urjz2f/a_quick_guide_to_the_expertise_system_for_those/)
[Intelligence Annex on Expertise](https://www.ubisoft.com/en-us/game/the-division/the-division-2/news-updates/3Eqa62fOd4sDI1hqjSVdI2)

Title Update 15 confirms the Proficiency prerequisite. The Expertise annex
specifies Proficiency Rank 10 and limits an item's Grade to the account's
Expertise Level. The Pact sets the account cap at 30. The catalog evaluates
eligibility from supplied levels. Upgrade costs and progression point awards
remain unspecified.
[Title Update 15](https://www.ubisoft.com/en-gb/game/the-division/the-division-2/news-updates/21eVYKAAC5FS0WzeNSOpAE/title-update-15-patch-notes)
[The Pact](https://www.ubisoft.com/en-gb/game/the-division/the-division-2/news-updates/3DFEM2OnnbfRsDrQWXsbbO)

Ubisoft's Episode 1 notes define Skill Haste as a speed increase. A 100%
haste bonus halves a cooldown. The workbook distinguishes the displayed
Skill Efficiency haste from the value that actually changes cooldowns.
A player build calculation includes Memento's Efficiency-derived haste in the
same sum as ordinary haste. The catalog applies that sum before any separate
cooldown effects. [Player build calculation](https://www.reddit.com/r/thedivision/comments/onaytg/trying_to_increase_skill_haste_as_much_as_i_can/)
[Episode 1 Patch Notes](https://www.ubisoft.com/en-ca/game/the-division/the-division-2/news-updates/3pepSvWluJRxzkWZeEWv56/episode-1-patch-notes)

A published Artificer loadout corroborates the workbook’s +10% Duration
annotation for Liquid Cooling. [The Immortal Tech Tank](https://thedivisiondispatch.com/2026/08/01/%F0%9F%93%84-the-immortal-tech-tank/)

A player’s Carbon Fiber Frame tooltip reports +20 metres of Scan Range, while
the workbook’s numeric annotation gives +20%. The Magnetic Disc workbook prose
describes decreasing Mender Health, while the numeric annotation gives +15%.
Ubisoft’s 2019 notes list both upgrades under Skill Haste, documenting an older
version. [Carbon Fiber Frame tooltip report](https://www.reddit.com/r/thedivision/comments/gewh6w/remove_redundant_skill_mods/)
[Episode 1 Patch Notes](https://www.ubisoft.com/en-us/game/the-division/the-division-2/news-updates/3pepSvWluJRxzkWZeEWv56/episode-1-patch-notes)

Ubisoft confirms Striker Shield recipients are the owner and allies in range
behind the shield. The workbook supplies the 10-metre range. The caller supplies
rear-area eligibility and the number of enemies in front.
[Episode 3 State of the Game recap](https://news.ubisoft.com/en-us/article/5R7ryZdY9vXnJzr63Y75Ca/the-division-2-state-of-the-game-recap-coney-island-cleaners-and-a-new-specialization-in-episode-3)

Ubisoft's TUY8S3.2 gear breakdown (page 1) identifies the Weapons tab's 17%
Critical Hit Damage and 60% Headshot Damage as the previous Rifle values.
It confirms the Attribute Info tab's 34% and 51% Critical Hit Damage values
and the updated 80% base Headshot Damage. GT uses 34% in standard generation
and exposes the 51% Prototype ceiling in the catalog. The lower-quality
ceilings and the migration of existing rolls are outside this change.
[TUY8S3.2 Gear Updates](https://ubi.li/SlCDg)

Rise Up limits Prototype conversion to eligible High-End, Named, and Gear Set
items. An item must be Level 40 and at maximum Grade, and conversion costs one
Prototype Core. The catalog records the Grade 30 requirement corroborated by
Spearfall's test notes. For a supported quality, individual eligibility can
remain unknown. This rule covers conversion, while Prototype drops are a
separate acquisition route.
[Rise Up](https://www.ubisoft.com/en-us/game/the-division/the-division-2/news-updates/15OjYSjEhS2rUfiDINkRxD)
[Spearfall PTS Patch Notes](https://www.ubisoft.com/en-us/game/the-division/the-division-2/news-updates/1wrUJ1HzY6BF8zzO4AMhJ3/spearfall-pts-patch-notes)

The Combat Medic rule uses the workbook's revive and Overcharge durations.
Ubisoft's Crossroads update identifies the 80% speed increase as a manual
revive bonus. [Crossroads, Other Changes](https://www.ubisoft.com/en-us/game/the-division/the-division-2/news-updates/HP67k5N5kneQmSCVlVMmi/the-division-2-crossroads#other-changes)

Ubisoft's Axel entry corroborates Perfect Energize's armor-kit trigger and
tier-six Overcharge without specifying an Overcharge duration.
[Burden of Truth](https://www.ubisoft.com/en-us/game/the-division/the-division-2/news-updates/5V9sBiXBdAwdb9Migm4zZW/year-6-season-3-burden-of-truth)

Ubisoft's Crossroads notes corroborate the four-piece activation and the
Overcharge and interception timings for Measured Assembly.
[Crossroads](https://www.ubisoft.com/en-us/game/the-division/the-division-2/news-updates/HP67k5N5kneQmSCVlVMmi/the-division-2-crossroads)

A published gameplay walkthrough corroborates Acosta's 15-second Overcharge
at 04:12 and the 60-second cooldown.
[Acosta's Go-Bag gameplay walkthrough](https://www.dailymotion.com/video/xbkblva?start=252)

Published gameplay lists Backup Boomstick in the sidearm slot. GT maps that
placement to LeftHandWeapon and uses the workbook's shotgun class and core.
[Player loadout and gameplay](https://www.youtube.com/watch?v=tlMfbh83RTE)

Ubisoft's Mutiny notes confirm the percent unit for The Sheriff's +35 Weapon
Damage entry and identify all three Autentico properties as built into its
base stats. GT uses the workbook's listed damage directly before item rolls.
[Mutiny](https://www.ubisoft.com/en-us/game/the-division/the-division-2/news-updates/5fLsSWyLeFsYWiBxlByY4K/the-division-2-mutiny)

The Achilles rule uses the workbook's 1% per Grade and amplifier designation.
Ubisoft identifies damage as applying to Achilles-created zones, and player
range testing corroborates the separate Expertise multiplier on marked hits.
[TUY8S3.1](https://www.ubisoft.com/en-us/game/the-division/the-division-2/news-updates/3XY3PhLzRfbBPZ8cedURYO)
[Player range test](https://www.reddit.com/r/thedivision/comments/1bvr4yo)

Two player measurements corroborate the Artificer mapping. One reports a
20.5% Buff Amount at tier 1 and Grade 5, and the other measures a 0.2
percentage-point gain over two Grades. Both are consistent with adding
Expertise as a fraction of the workbook's 10% base.
[Tier 1 measurement](https://www.reddit.com/r/thedivision/comments/vl6kgj/expertise_skill_upgrades_updated/)
[Two-Grade comparison](https://www.reddit.com/r/the_division_2/comments/1ba6yhr/artificer_hive_expertise_levels_pointless/)

The workbook names Striker’s Expertise bonus Regeneration in M277 and lists
Active Regeneration in row 283. A player report identifies Active Regeneration
as affected on Striker. The catalog uses that mapping and keeps the modifier
operation unspecified.
[Player report](https://www.reddit.com/r/thedivision/comments/1i09y9e/does_expertise_upgrade_of_skill_cores_make_sense/)

Tag Team applies its flat reduction to the remaining time after a Gadget
cooldown starts. A player test corroborates that the mark is retained if no
cooldown is active and that another qualifying damage event can mark a target
after the talent cooldown. [Player test](https://www.reddit.com/r/thedivision/comments/j8r9qf/man_i_greatly_underestimate_the_chest_talent/)

The Title Update 8 notes describe the one-time Skilled reset when no Gadget
is on cooldown. A later player account corroborates that the reset applies to
the next Gadget to go on cooldown.
[Title Update 8 patch notes as reproduced](https://mp1st.com/news/the-division-2-update-march-2-title-update-8-patch-notes)
[Player account](https://www.reddit.com/r/thedivision/comments/1mqeed7/)

The Tamper Proof workbook row combines both variants in its description, and
H24 and K24 give conflicting PvP arming times. Ubisoft's Vanguard notes confirm
Proxy and the Perfect variant's Decoy eligibility. The PvP rebalance lists
Decoy as Perfect-only in both its previous and revised profiles. It confirms
the previous three-second arm time and gives the revised two-second arm time,
four-metre radius and per-Gadget cooldowns. The catalog retains the workbook's
original fields and records the revised values in the PvP profile.
[Ubisoft Vanguard notes](https://www.ubisoft.com/fr-fr/game/the-division/the-division-2/news-updates/4Q5mYbSvaH9H3YZtMiraHs/year-5-season-3-vanguard)
[Ubisoft TUY8S3.2 PvP rebalance, page 5](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf#page=5)

Ubisoft’s Season 10 notes corroborate Hermano's Perfect Overclock radius,
reload speed, and cooldown reduction. The workbook explicitly includes the
wearer and allies, so the catalog uses that recipient rule.
[Ubisoft Season 10 notes](https://www.ubisoft.com/en-gb/game/the-division/the-division-2/news-updates/5OjGH5Q7IlAQzZ9igKTWLW/season-10-price-of-power)


## Pathfinder GT authoring slice

Revision 1 is a GT baseline for ThatGame's original Pathfinder Carbine. The
existing ThatGame definition supplies its balance, including 25 base damage,
600 RPM, 30 rounds, 32 metres of optimal range and a 2.1-second reload. The
catalog retains its handling, falloff, sockets and ordinary talent pool. No
external Division 2 weapon mapping is established. Weapon Talents B5:D5
matches the TU22 Optimist change from 3%/4% to 3.5%/4.5% per 10% missing.
The November 26, 2026 Spearfall release balance attachment lists no
superseding Optimist change. A separate PvP value remains unspecified.

- Inspect `CIGameItemTypes buildCatalog` in GT and use its **Magritte**
  form. **Definitions** links to the active Pathfinder revision and the
  other definitions. Related catalogs and superseded revisions appear as
  relationships in the same form.
- Pathfinder's Magritte form describes its stats and evidence and links to
  **UE presentation**, **Damage falloff**, **Generation policy**, **Sockets**,
  and **Talent pool**. Follow a relationship to inspect that object's
  description. Exact Pathfinder attachment interfaces remain unspecified.
- Open a draft with `catalog draftForWeapon: 'weapon.ranged.pathfinder'`.
  The socket and talent descriptions select objects. Use `writeDraftTo:`
  and `CIWeaponDefinitionRevision readDraftFrom:` to save and reopen a local
  STON draft file.
- A Pathfinder row fetched from the inventory store describes its pinned
  revision, rolled talent, generated rolls, and mod slots in Magritte.
  Legacy rows without a pinned snapshot retain the prior catalog lookup.
- The catalog and Pathfinder fields compose from `<magritteDescription>`
  methods. Standard relation descriptions declare the related classes and
  reference fields. The catalog inherits from `CFObject`. Inventory Core
  declares its Foundation dependency in Metacello and Rowan.
- Registration of a completed draft activates it in that catalog and keeps
  its older revisions addressable. This slice seeds revision 1 from GT
  source. Durable publication of later catalog revisions and UE asset/cook
  qualification are separate from the local draft and inventory snapshots.
  Revision 1 has no verified UE bindings. The draft release guard checks
  presence of required fields.

[Ubisoft TU22 release context](https://www.ubisoft.com/en-gb/game/the-division/the-division-2/news-updates/6xHUrSJ9z828rDyJSwzG2V/year-6-season-2-shades-of-red)
[TU22 detailed notes as reproduced](https://thedivisionweekly.wordpress.com/2024/10/28/division-2-tu22-shades-of-red-full-patch-notes-oct-29-thedivision2/)
[Ubisoft Spearfall release balance attachment](https://canopy.ubisoft.com/AssetLink/q717ot55m3eb6d360764v05ho2gxm871.pdf)

Pathfinder generation uses the revision's weapon damage rule, typed talent
pool and weapon sockets. The caller supplies a damage roll within the
existing 0%–15% bounds. The policy selects a talent using the existing
sampler. Pathfinder's attachment interfaces and damage-roll distribution
remain unspecified. The generator rejects initial attachment overrides
and leaves the sockets empty. New owned rifles persist their typed damage
roll and selected talent alongside the pinned revision. Older inventory
snapshots still expose their existing comparison roll and pinned talent.


## Capacitor object model

Capacitor's exotic generation policy holds a reference to its fixed
Capacitance talent, its class override, its allowed minor attribute rule,
and four factory attachments. The Damage to Armor secondary core retains
a 12% standard maximum. The minor pool excludes Damage to Armor. The
factory sockets and their effects are first-class objects. Generated items
retain the policy and project locked sockets into the existing inventory
and mod evaluators.

The [Spearfall release balance sheet, page 4](https://canopy.ubisoft.com/AssetLink/q717ot55m3eb6d360764v05ho2gxm871.pdf#page=4)
supersedes the optics and muzzle values from Weapons Named + Exotics
F112. The release lists 15% critical hit chance and 20% critical hit
damage. F112 still supplies the 11-round magazine bonus and 10% weapon
handling underbarrel bonus. Exact factory attachment interfaces and
undocumented roll minima and distributions remain unspecified.


## The White Death object model

Weapons Named + Exotics E76 defines a fixed 137% headshot damage secondary
attribute. The White Death's generation policy owns that attribute and
rejects a supplied headshot roll. The workbook row supplies no fixed
talent. Generation selects a talent using ThatGame's existing marksman
rifle pool (Ranger, Preservation and In Sync). The selected talent and
policy persist with newly generated items. The catalog leaves any
White Death-specific talent weights and unresolved attachment interfaces
unspecified.


## Chill Out object model

Gear Named + Exotics H4:K4 defines Chill Out's armor core, one basic minor
attribute, and two gear mod sockets. The generation layout owns the
attribute slot and both socket objects. The mod catalog uses those same
socket definitions for compatibility, and the generated mask persists the
layout with the resolved minor and its two installable socket entries.
Attribute Info supplies the caps of eligible basic attributes. A
Chill Out-specific minor minimum and roll distribution remain unspecified.


## Punch Drunk object model

Gear Named + Exotics H2:J2 defines the weapon damage core, fixed 20%
headshot damage minor, and a remaining basic minor excluding headshot
damage. Attribute Info A66 supports the mask's ordinary gear mod socket.
The layout owns the two minor slot objects and the single socket object.
The mod catalog shares that socket, and generated masks retain the layout.
Attribute Info supplies the allowed basic attribute caps. Punch Drunk's
remaining minor minimum, selection weights, and roll distribution remain
unspecified.

## Fixed minor gloves

The Gear Named + Exotics rows H53:K53 (Eagle’s Grasp), H54:K54
(Firm Handshake), and H50:K50 (Deathgrips) specify one fixed minor
and one basic minor each. Eagle’s Grasp has +15% Weapon Handling
and Firm Handshake has +16% Status Effects. Their remaining rolls
exclude the fixed attribute. Deathgrips has +10% Armor on Kill as
a named percentage attribute, separate from the flat gear mod, and
can roll any basic minor. All three have zero gear mod sockets.
Undocumented remaining-roll minima, weights, and distributions are
left unspecified.

## Fixed minor masks

Gear Named + Exotics H3:K3, H5:K5, and H6:K6 give Nightwatcher
+100% Scanner Pulse Haste, Visionario +50% Optimal Range, and The Hollow
Man +14% Damage to Health. Each has one remaining basic minor and one
ordinary mask mod socket (Attribute Info A66). The fixed attributes
are named gear attributes and do not enter the basic minor pool.
Undocumented remaining-roll minima, weights, and distributions are
left unspecified.

## Contractor’s Gloves, Motherly Love, and Fox’s Prayer

Gear Named + Exotics H51:K52 and H61:K61 specify +8% Damage to Armor,
+25% Gadget Health (Skill Health in the workbook), and +8% Damage to
Targets Out of Cover, respectively. Each item has one remaining basic
minor and an explicitly empty gear mod socket layout. Motherly Love
has a fixed +1 Gadget Tier core. The other two have Weapon Damage
cores from 1.5% to 15%. Undocumented remaining-roll minima, weights,
and distributions remain unspecified.

## Emperor’s Guard, Grease, and Cloak

Gear Named + Exotics H64:K66 specifies fixed +1 Gadget Tier for
Emperor’s Guard and Grease and fixed +15% Weapon Damage for Cloak.
Their fixed minors are +1% Armor Regeneration (distinct from the
flat basic minor), +16% Status Effects, and +50% Reduced Threat.
Each has one remaining basic minor and zero gear mod sockets.
Grease’s “Any Basic” pool includes Status Effects. Duplicate handling
is unspecified.
Remaining-roll minima, weights, and distributions are unspecified.

## Snow Machine and Turmoil

Gear Named + Exotics F62:K63 defines Snow Machine with +1 Gadget Tier,
three basic minor slots, and Flurry (status effects apply snowfall).
Turmoil has +15% Weapon Damage, +12% Critical Hit Damage, +6% Critical
Hit Chance, and Bewildered (redirect half of weapon damage to one other
enemy within 30 m, deal damage normally without another enemy, and
exclude Armor Plates). Both kneepads have zero gear mod sockets.
The catalog records these talent rules. Snowfall effects, duration,
and Bewildered target selection among several eligible enemies are
unspecified, as are unique roll minima, weights, and distributions.

## Fixed talent backpacks

Gear Named + Exotics F7:K7 and F10:K11 give Liquid Engineer, Backbone,
and Anarchist’s Cookbook 16,594–170,000 Armor, two basic minor slots,
and one gear mod socket each. Perfect Bloodsucker adds and refreshes
+12% bonus armor stacks for 10 seconds, up to 10. Perfectly Unstoppable
Force gives +7% total weapon damage per stack for 15 seconds, up to
five, with two stacks for grenade kills. Perfectly Wicked gives +18%
total weapon damage for 27 seconds after applying a status effect.
Unspecified refresh behavior, roll weights, and distributions remain open.

Gear Named + Exotics F12:K14 adds Strategic Alignment and Lavoisier
with +1 Gadget Tier each, and Matador with 1.5–15% Weapon Damage.
Each has two basic minors and one gear mod socket. Perfect Shock and
Awe grants +20% total Gadget damage and repair for 27 seconds on
applying a status effect to an enemy. Perfect Galvanize grants 50%
of the wearer's Armor as bonus armor for 10 seconds to the wearer
and allies within 30 m of an enemy inflicted with Blind, Ensnare,
Confuse, or Shock. Perfect Adrenaline Rush grants +23% bonus armor
for 5 seconds within 10 m of an enemy, up to three stacks, with a
5-second cooldown. Undocumented refresh and roll rules are unspecified.

Gear Named + Exotics F15:K15 and F17:K18 give The Gift, Vigil, and
Devil’s Due a 1.5–15% Weapon Damage core, two basic minors, and one
gear mod socket each. Perfect Vigilance grants +25% total weapon
damage, disabled for three seconds on taking damage. Perfect Versatile
amplifies total weapon damage for ten seconds after swapping between
different primary and secondary weapons, once per five seconds per
weapon type. The workbook specifies +45% within 15 m for shotguns and
SMGs, +20% between 15 and 25 m for LMGs and assault rifles, and +45%
beyond 25 m for rifles and marksman rifles. Perfect Clutch repairs
2.5% of missing Armor on critical hits below 20% Armor. Kills enable
the repair for four seconds plus one second per red core, capped at
ten seconds. Its documented repair floor is 0% Armor. Undocumented
roll distributions and details of combat timing remain unspecified.

Gear Named + Exotics F19:K20 and F23:K23 give Battery Pack and Axel
+1 Gadget Tier, and The Setup 16,594–170,000 Armor. Each has two basic
minor slots and one gear mod socket. Battery Pack uses the existing
Perfectly Calculated definition, reducing Gadget cooldowns by 15%
on kills from cover. Perfectly Opportunistic amplifies damage taken
from all sources by 15% for five seconds after a shotgun or marksman
rifle hit. Perfect Energize grants +1 Gadget Tier for 15 seconds on
armor kit use, grants Overcharge at tier six, and has a 30-second
cooldown. The named reference retains its existing Energize rule.
Undocumented roll distributions and talent refresh rules are unspecified.

Gear Named + Exotics F24:K24 and F26:K27 give Cap’n and Festive
Delivery a 1.5–15% Weapon Damage core and Momma Badger +1 Utility.
Each has two basic minor slots and one gear mod socket. Perfect
Leadership grants 20% of the wearer’s Armor as bonus armor to the
wearer and allies for ten seconds after a cover-to-cover move. It
triples if the move ends within 10 m of an enemy and has a ten-second
cooldown. Perfect Safeguard (spelled “Peerfect” in the workbook)
increases total Gadget repair by 160% at full Armor. Fireworks Show
replaces Concussion Grenades with Festive Grenades and causes
explosions around two other enemies within 20 m on an enemy hit.
The PvP radius is 10 m, and the workbook records 15% PvP damage.
Damage basis, PvE damage, and target selection remain unspecified.
The Utility label uses the existing core attribute identifier.

## Henri, Hunter-Killer, and Everyday Carrier

Gear Named + Exotics F28:K30 gives Henri +1 Utility and the other two
16,594–170,000 Armor. Each chest has two basic minors and one gear mod
socket. Perfect Companion gives +20% total weapon damage within 10 m
of an ally or Gadget. Perfect Intimidate adds three stacks per second
while the wearer has bonus Armor, up to ten. Each stack grants +4%
total weapon damage against enemies within 10 m. Losing bonus Armor
clears the stacks. Perfectly Efficient gives a 75% chance to retain
an armor kit on use and increases specialization armor kit bonuses
by 100%. The talent requires ten seconds to arm. The workbook leaves
the arming trigger, precise stack tick timing, and roll distributions
unspecified.

## Chainkiller and Pointman

Gear Named + Exotics F31:K32 gives Chainkiller 1.5–15% Weapon Damage and
Pointman 16,594–170,000 Armor. Each has two basic minors and one gear mod
socket. Perfect Headhunter adds 150% of the headshot killing blow’s damage
to the next weapon hit within 30 seconds. The cap is 800% of weapon damage,
rising to 1,250% when headshot damage exceeds 150%. Perfect Vanguard makes
the deployed shield invulnerable for five seconds and grants all other
allies 50% of the wearer’s Armor as bonus armor for 20 seconds. Cooldown is
25 seconds. Undocumented roll distributions and combat timing details
remain unspecified.

## Vedmedytsya Vest, The Sacrifice, and Door-Kicker’s Knock

Gear Named + Exotics F33:K34 and F37:K37 give all three 1.5–15%
Weapon Damage, two basic minors, and one gear mod socket each.
Perfect Braced gives +50% weapon handling in cover. Perfect Glass
Cannon amplifies all damage dealt by 30% and all damage taken by
60%. Perfect Spark grants +18% total weapon damage for 20 seconds
after damaging an enemy with a Gadget. Undocumented roll
distributions and Spark refresh behavior remain unspecified.

## Caesar’s Guard, Closer, and Cherished

Gear Named + Exotics F38:K40 gives Caesar’s Guard +1 Utility and
Closer and Cherished 16,594–170,000 Armor. Each has two basic minors
and one gear mod socket. Caesar’s Guard links to the existing Perfectly
Skilled definition (30% Gadget cooldown reset chance on Gadget kills,
25% in PvP from Gear Talents K21). Perfect Spotter amplifies total
weapon and Gadget damage against pulsed enemies by 20%. Perfect Trauma
applies Blind on a head hit and Bleed on a chest hit, with a documented
20-second cooldown for each effect. Status durations, any interaction
between the cooldowns, and roll distributions remain unspecified.

## Carpenter, Bober, and Pristine Example

Gear Named + Exotics F41:K43 gives Carpenter 16,594–170,000 Armor and
Bober and Pristine Example 1.5–15% Weapon Damage. Each has two basic
minors and one gear mod socket. Perfectly Mad Bomber increases grenade
radius by 75%, refunds grenades that kill an enemy, enables cooking
by holding fire, and gives 15% bonus armor while aiming grenades.
Perfect Entrench repairs 30% Armor on headshots from cover below
30% Armor, with a two-second cooldown. Perfect Focus gives +6% total
weapon damage per second while aiming through a scope of at least
8×, up to +60%. Undocumented roll distributions, grenade fuse timing,
and Focus reset behavior remain unspecified.

## Sleight, Combustor, and Impetus

Gear Named + Exotics F44:K46 gives Sleight 1.5–15% Weapon Damage,
Combustor 16,594–170,000 Armor, and Impetus +1 Utility. All three
have two basic minors and one gear mod socket. Sleight records
40% self bonus Armor while reloading and the 0–30% ally range
scaled by blue cores. The exact curve and conflicting PvP entries
remain unresolved (Gear Talents F16, H16, K16).

Combustor records the eligible Gadgets, initial delay, radius,
and Utility-scaled Concussion Grenade damage range in PvE and
PvP (Gear Talents F2 and K2). The workbook describes both recurring
explosions and one occurrence per Gadget, so recurrence and the
per-tier damage curve remain unspecified. Impetus records per-Gadget
stacks, the 18-stack limit, removal on cooldown, and documented PvE
and PvP damage/repair values (Gear Talents F3 and K3). Stack gain
cadence and undocumented roll distributions remain unspecified.

## Robin and Benefactor

Gear Named + Exotics F47:K48 gives Robin 1.5–15% Weapon Damage
and Benefactor +1 Utility (TU 28). Each has two basic minors and
one gear mod socket. The catalog uses the named-item rows for base
values where Gear Talents F4 and F10 differ: Robin has +28% total
weapon damage and Benefactor has a ten-second duration. Gear
Talents K4 and K10 supply the explicit PvP overrides. Benefactor's
exact Utility scaling curve and undocumented roll distributions
remain unspecified.

## Vile and Catharsis

Gear Named + Exotics F68:K71 supplies the two exotic masks and their
split name and stat rows. Both have one gear mod socket. Vile has +1
Utility, 5–10% Status Effects, and 5–10% Hazard Protection. Toxic
Delivery applies a ten-second damage-over-time effect based on 50%
of Concussion Grenade damage, increased by Status Effects. Catharsis
has 16,594–170,000 Armor, 7.8–20% Incoming Repair, and 1,689–4,925
Armor Regeneration. Vicious Cycle grants 1.5% Weapon Damage per stack,
up to 30. Taking damage at the cap purges stacks and status effects
and drops a ten-second allied healing cloud with a 5% Max Armor
value. Tick cadence, cloud radius, scaling formula, and roll
distributions remain unspecified.

## Coyote’s Mask

Gear Named + Exotics F72:K72 and D73 give Coyote’s Mask a 1.5–15%
Weapon Damage core, 1.2–6% Critical Hit Chance, 6–12% Critical Hit
Damage, and one gear mod socket. Pack Instincts grants the wearer
and allies distance-based bonuses from the last enemy hit.
The workbook records 0–15 m as +25% Critical Hit Damage, 15–25 m
as +10% Critical Hit Chance and Damage, and 25 m+ as +25%
Critical Hit Chance. Boundary tie-breaking at 15 and 25 m,
duration, stacking, and roll distributions remain unspecified.

## Catalyst

Gear Named + Exotics F74:K74 specifies 1.5–15% Weapon Damage,
5–10% Hazard Protection, 5–10% Status Effects, and one gear mod
socket. Chemical Agent records the Catalysis stack rates, cap,
and per-stack benefits, Reactant bonuses at the cap, and the
Stabilizer aiming exception while burning. The decay sentence
is ambiguous about the condition when the wearer is affected,
so the typed data records the delay and rate without choosing a
condition. Reactant refresh and roll distributions remain unspecified.

## Tinkerer

Gear Named + Exotics F76:K76 gives Tinkerer 1.5–15% Weapon Damage,
1.2–6% Critical Hit Chance, 6–12% Critical Hit Damage, and one
gear mod socket. Abridged applies the secondary weapon's talent
to the primary when their weapon types match and both are neither
exotic nor named. Talents involving weapon swaps are excluded.
Duplicate-talent handling, effect conflicts, and roll distributions
remain unspecified.

## Investor

Gear Named + Exotics F78:I78 gives Investor any gear core (Weapon
Damage, Armor, or Utility), three basic minor slots, and zero gear
mod sockets. Headshot Damage, Health, and Gadget Repair are excluded
from all three minor pools. Slotted grants +10% Critical Hit Damage
per red minor, +5% Gadget Efficiency per yellow minor, or +1% Armor
Regeneration per blue minor (+0.5% in PvP). Investor-specific roll
minima, selection weights, distributions, and duplicate handling
remain unspecified.

## Acosta’s Go-Bag

Gear Named + Exotics F79:K79 and D80 give Acosta’s Go-Bag +1 Utility,
1.3–10% Gadget Damage, 6–12% Gadget cooldown reduction (Skill Haste
in the workbook), and one gear mod socket. The generated backpack
pins its layout and fixed talent. The talent references the existing
Acosta rule for grenade refunds, Utility, Overcharge, cooldown,
and passive bonuses. Activation while already Overcharged, stacking
with other sources, and undocumented roll distributions remain unspecified.

## Birdie’s Quick Fix Pack

Gear Named + Exotics F81:K81 supplies +1 Utility, 6–12% Gadget
Cooldown Reduction, 7.8–20% Gadget Repair, and one gear mod socket.
The fixed Combat Medic talent references the existing GT revive
rule and exposes it through Magritte. Undocumented roll
distributions and stacking remain unspecified.

## Memento

Gear Named + Exotics F83:K83 and D84 specifies three core slots:
1.5–15% Weapon Damage, 16,594–170,000 Armor, and fixed +1 Utility.
Memento has no minor attributes and one gear mod socket. Kill Confirmed
records trophy drops on enemy kills, pickup bonuses scaled by equipped
cores for ten seconds, and the 300-second trophy stack bonuses capped
at 30. Stack refresh, pickup ownership and roll distributions remain
unspecified. The generated object's Magritte descriptions expose all
three attributes as cores after snapshot reload.

## NinjaBike Messenger Backpack

Gear Named + Exotics F85:K85 and D86 specifies three cores:
1.5–15% Weapon Damage, 16,594–170,000 Armor, and fixed +1 Utility.
The backpack has no minors and one gear mod socket. Resourceful
contributes one piece toward the requirement of equipped brand or
gear sets and can contribute to multiple sets simultaneously.
Set evaluation order and undocumented roll distributions remain
unspecified.

## Harrier Pride

Gear Named + Exotics F87:K87 and D88 gives Harrier Pride 1.5–15%
Weapon Damage, 16,594–170,000 Armor, and fixed +1 Utility, with
no minors and one gear mod socket. Its fixed talent records Red
stacks from kills and three-hit progress, Blue stacks from taking
three hits, and their 0.5% per-stack damage and resistance bonuses.
At a combined 80 stacks, the talent records the additional
cross-color bonuses until the next threshold. Stack reset mechanics,
hit-counter interactions, and roll distributions remain unspecified.

## Collector

Gear Named + Exotics F89:K89 and D90 specifies 1.5–15% Weapon
Damage, 1.2–6% Critical Hit Chance, 6–12% Critical Hit Damage,
and one gear mod socket. Hoarder records +3 grenade capacity,
+50% grenade radius, +35% grenade damage, and +25% grenade damage
per extra enemy caught in the blast. Regeneration occurs every
30 seconds when inventory holds fewer than two grenades.
Timer reset details, damage modifier composition, and roll
distributions remain unspecified.

## Provocator

Gear Named + Exotics F91:K91 and D92 specifies 16,594–170,000
Armor, 1,689–4,925 Armor Regeneration, 5–10% Hazard Protection,
and one gear mod socket. Challenger records 25% damage resistance
against enemies within 20 m. Distance sampling, stacking with
other resistances, and roll distributions remain unspecified.

## Beacon

Gear Named + Exotics F93:K93 and D94 specifies 1.5–15% Weapon
Damage, 1.2–6% Critical Hit Chance, 6–12% Critical Hit Damage,
and one gear mod socket. Bond has two groups within 10 m:
an ally triggers 30% Critical Hit Damage, 15% Gadget Efficiency,
and 2% Armor Regeneration for the wearer and allies; an owned
Gadget grants the wearer 15%, 7.5%, and 1%, respectively. Only
the higher group applies. Duration, sampling and roll distributions
remain unspecified.

## Tardigrade Armor System

Gear Named + Exotics F95:K95 and D96 specifies 16,594–170,000
Armor, 1,689–4,925 Armor Regeneration, 1–10% Explosive Resistance,
and one gear mod socket. Ablative Nano-Plating gives the wearer
or ally whose armor breaks 80% of the wearer’s Armor as bonus
armor for ten seconds. The cooldown is 45 seconds per ally,
and a specialization weapon kill clears it for all allies.
Cooldown start timing, stacking, and roll distributions remain unspecified.

## Ridgeway’s Pride

Gear Named + Exotics F97:K97 and D98 specifies 1.5–15% Weapon
Damage, 1.2–6% Critical Hit Chance, 6–12% Critical Hit Damage,
and one gear mod socket. Bleeding Edge applies Bleed on hits
within 15 m and records the armor repair rate per second for
one through five bleeding enemies within 15 m, respectively
3%, 6%, 12%, 24%, and 48%. Bleed duration, repair above five
enemies, and roll distributions remain unspecified.

## Bloody Knuckles

Gear Named + Exotics F99:K99 and D100 gives a 1.5–15% Weapon Damage
core, 1.2–6% Critical Hit Chance, 6–12% Critical Hit Damage, and
zero gear mod sockets. Over the Top grants Seeing Red on the
documented grenade or melee trigger, with +25% total weapon
damage and +100% melee damage for 20 seconds. A 60-second
cooldown starts when the buff expires and may be ended early by
the documented grenade or melee triggers. Same-event reactivation
and roll distributions remain unspecified.

## BTSU Datagloves

Gear Named + Exotics F101:K101 and D102 gives fixed +1 Utility,
6–12% Gadget Cooldown Reduction, 7.8–20% Gadget Repair, and zero
gear mod sockets. The fixed Transference Overclock talent links
to the existing Hive detonation rule through Magritte. The rule
retains the documented Hive haste, cooldown reset, Overcharge,
and ally transfer restriction. Roll distributions remain unspecified.

## Exodus Gloves

Gear Named + Exotics F103:K103 and D104 specifies 1.5–15% Weapon
Damage, 1.2–6% Critical Hit Chance, 6–12% Critical Hit Damage, and
zero gear mod sockets. Smoke Screen drops a Smoke Bomb at the wearer’s
feet on armor break, concealing them from enemies for three seconds.
The cooldown is 40 seconds. Concealment interactions and roll
distributions remain unspecified.

## Overdogs

Gear Named + Exotics F105:K105 and D106 specifies a 1.5–15% Weapon
Damage core, 1.2–6% Critical Hit Chance, 6–12% Critical Hit Damage,
and zero gear mod sockets. Weakest Link records 30% Weapon Damage
amplification against the lowest-ranked enemies currently in combat.
The catalog records both enumerated role groups and the tier-3
fallback for other enemies or Gadget proxies, with tier 3 lowest.
Combat membership timing and roll distributions remain unspecified.

## Rugged Gauntlets

Gear Named + Exotics F107:K107 and D108 specifies 1.5–15% Weapon
Damage, 1.2–6% Critical Hit Chance, 6–12% Critical Hit Damage, and
zero gear mod sockets. Iron Grip reduces the recoil penalty by 50%
for hip-fire and 50% for blind-fire from cover. Modifier composition
and roll distributions remain unspecified.

## Sawyer’s Kneepads

Gear Named + Exotics F121:K121 and D122 gives 16,594–170,000 Armor,
1–10% Explosive Resistance, 8,405–18,935 Health, and zero gear mod
sockets. Stand Your Ground prevents explosion stagger, with the
workbook note preserving the Morozova mortar exception. It gains
3% total weapon damage each stationary second up to ten stacks
and clears stacks ten seconds after movement starts. Timer
interactions and roll distributions remain unspecified.

## Acosta Kneepads

Gear Named + Exotics F123:K123 gives 16,594–170,000 Armor, one basic
offensive minor, one basic defensive minor, and zero gear mod sockets.
Escape Plan records the vault, stationary, and status application
speed bonuses and durations, the 20% movement speed bonus cap,
the restriction on stacking with other sources, and 50% status
movement impairment reduction. Internal trigger priority and
refresh rules, and roll distributions, remain unspecified.

## Blacklisters

Gear Named + Exotics F125:K125 specifies 1.5–15% Weapon Damage,
1.2–6% Critical Hit Chance, 6–12% Critical Hit Damage, and zero
gear mod sockets. Ostracize records one active mark, its 15-second
duration, removal on target death, 600% incoming amplification from
the marked enemy and 20% outgoing amplification to unmarked enemies.
One remaining enemy clears and blocks the mark. Mark replacement
rules and roll distributions remain unspecified.

## Nurse’s Kneepads and NinjaBike Messenger Kneepads

Gear Named + Exotics F127:K127 and F129:K129 gives both 1.5–15%
Weapon Damage, 1.2–6% Critical Hit Chance, 6–12% Critical Hit Damage,
and zero gear mod sockets. Impervious grants the wearer and allies
within 10 m +40% Hazard Protection. Parkour! reloads the drawn weapon
on a cover-to-cover move or vault and grants +25% bonus armor for
five seconds. Aura stacking, reload interactions, bonus refresh,
and roll distributions remain unspecified. All 85 non-holster
named and exotic workbook references now resolve to item definitions.

## Pathfinder and Memento damage trace

Load GearSimulationTests and evaluate the following in GT with TypeCatalog
loaded. This one-trophy scenario treats Weapon Damage bonuses as additive
and samples independent full-magazine, noncritical body shots at base range.
It excludes unrelated effects and does not assume trophy refresh behavior.

```smalltalk
| catalog store rifle pack trace |
catalog := CIGameItemTypes buildCatalog.
store := CIInventoryReadStore new.
rifle := store grantItem: 'trace-rifle' type: 'weapon.ranged.pathfinder' values: {'weaponDamage' -> 0.05} asDictionary from: catalog forOwner: 'trace-owner' using: [ 0 ].
pack := store grantItem: 'trace-pack' type: 'gear.backpack.exotic.Memento' values: {'core' -> 0.10. 'armorCore' -> 50000} asDictionary from: catalog forOwner: 'trace-owner'.
trace := CIGearSimulator new pathfinderMementoDamageTraceFor: rifle and: pack talent: (catalog talentAt: pack talentIdentifier) pickedUpAt: 1.
trace
```

Expected damage at 0, 1, 11, and 301 seconds is 28.75, 30.25, 29.00,
and 28.75 respectively.

## Prototype gear retirement

The production GT catalog registers 85 workbook gear definitions.
Launch provisioning supplies Vile, Henri, Memento, Contractor’s Gloves,
and Fox’s Prayer alongside the existing launch weapons. The five
prototype family lineups are available only to regression tests that
exercise the family and classified bonus rules. The workbook family
models and their source evidence are retained. The local
inventory-launch-test snapshot was migrated from 25 prototype gear
pieces to the five-piece selection, preserving its 28 weapon rows.

## Canonical gear identifiers

Named and exotic gear use `gear.<slot>.named.<ItemName>` and
`gear.<slot>.exotic.<ItemName>`. Slot names are `mask`,
`backpack`, `chest`, `gloves`, and `kneepads`. The named
rows do not consistently specify a distinct base item. Future
brand pieces can use `gear.<Brand>.<slot>.<ItemName>`, and
classified pieces can use `gear.classified.<Set>.<slot>.<ItemName>`.
The local test snapshot keeps its existing instance IDs and talents
with five canonical gear definition references.

## Gila Guard and Eclipse Protocol regular gear

Brandsets C6:M6, Gearsets B15:I15 and A16, and Attribute Info A66
anchor the two regular lineups. Each has five non-holster slots and
typed core, minor and socket layouts. Regular item labels are generated
from family and slot. Gila uses two basic minor slots, and Eclipse uses
one for the classified layout. The family rows do not enumerate model
names or per-piece roll distributions. Gila chest and backpack pools
contain the standard slot talents already implemented and checked in GT.
Other possible standard talents and roll weights are unspecified.
Nightwatcher, Chill Out and Pointman reference Gila Guard by object.
The workbook establishes family membership without identifying a specific
generic model as the base of each named variant.

Eclipse Protocol has its own family identity. It reuses the existing
Indirect Transmission execution behavior and points its chest and backpack
pieces to the set upgrades. Verified generation and reload for all ten
pieces and all registered Gila talent options, Gila thresholds and PvP
Hazard Protection, Eclipse thresholds, and both upgrades independently
and together.

## Golan Gear and Ember Engine

The next entries after the Gila Guard and Eclipse Protocol pilot are
Golan Gear Ltd (Brandsets C7:M7) and Ember Engine (Gearsets B17:G17,
A18). Each has five regular non-holster pieces using the pilot's
slot and roll conventions. Anarchist’s Cookbook and Hunter-Killer
link to Golan by family. These gear rows identify brand and slot;
the separate Weapons page shows color-coded variant relationships.

Golan grants 20% Explosive Resistance, 1.5% Armor Regeneration, and
150% Increased Threat at one, two, and three pieces in PvE and PvP.
Ember Engine grants 8% Gadget Efficiency and 30% Status Effects at
two and three pieces. At four pieces, Spontaneous Combustion has a
40% chance to apply Burn on status application, or 60% with
Flashpoint. An initially applied Burn also causes a 25% Burn damage
debuff. White Hot multiplies its duration by 1.5. Secondary Burn
duration, refresh behavior, and any further interaction are unspecified.

## Habsburg Guard and Foundry Bulwark

Brandsets C8:M8 and Gearsets B19:I19, A20 supply the next brand and
classified family. Both have five regular non-holster pieces with an
Armor core. The Courier and Cherished reference Habsburg Guard by
family. Habsburg thresholds grant 13% Headshot Damage, 24% Marksman
Rifle Damage, and 25% Status Effects in PvE and PvP. Foundry's two-
and three-piece thresholds grant 10% Total Armor, 1% Armor Regeneration,
and 50% Shield Health. Makeshift Repairs grants repair to the wearer
and shield when either takes damage at four pieces. Improved Materials
reduces duration to five seconds and Process Refinery increases the
repair fraction to 35%. Both upgrades combine. Tick cadence,
overlapping repair behavior, and roll distributions remain unspecified.

## Lengmo and Future Initiative

Brandsets C9:M9 and Gearsets B21:I21, A22 supply the next families.
Each has five regular non-holster pieces with Armor (Lengmo) or
Utility (Future Initiative) cores. Backbone and Carpenter reference
Lengmo by family. Lengmo grants 15% Reload Speed, 24% LMG Damage
(12% in PvP), and 30% Weapon Handling at one, two, and three pieces.

Future Initiative grants 30% Gadget Repair at two pieces, then
30% Gadget Duration and 15% Gadget Cooldown Reduction at three.
At four pieces, Ground Control gives 15% total weapon and Gadget
damage at full Armor and 60% proximity repair within 5 m on an
ally repair. Tactical Superiority raises the damage to 25% and
Advanced Combat Tactics raises the repair to 120%. Both upgrades
combine. Repair stacking, duplicate delivery to the original
recipient, and roll distributions remain unspecified.

## Palisade Steelworks and Hard Wired

Brandsets C10:M10 and Gearsets B23:I23, A24 supply the next families.
Each has five regular non-holster pieces. Palisade uses Armor and
Hard Wired uses Utility. Proxy and Combustor reference Palisade by
family. Palisade grants 10% Armor on Kill, 24% Protection from Elites
(12% in PvP), and +1 Utility at one, two, and three pieces.

Hard Wired grants 15% Gadget Cooldown Reduction at two pieces,
then 15% Gadget Damage and 30% Gadget Repair at three. At four,
Feedback Loop reuses the workbook rule for Gadget use and cancel.
Positive Reinforcement raises the 20-second damage and repair
bonuses from 10% to 25%. Short Circuit reduces the cooldown
from ten seconds to five. Both upgrades combine. Gadget-specific
cancel eligibility and undocumented roll distributions remain open.

## Uzina Getica and Heartbreaker

Brandsets C11:M11 and Gearsets B25:I25, A26 supply these families.
Each has five regular non-holster pieces with Armor cores. The Setup
and Closer reference Uzina Getica by family. Uzina grants 5% Total
Armor, 10% Armor on Kill, and 30% Hazard Protection at one, two,
and three pieces in PvE and PvP.

Heartbreaker grants 15% assault rifle and LMG damage at two pieces,
then 15% Weapon Handling at three. Heartstopper applies five seconds
of Pulse on headshots and adds and refreshes five-second stacks on
weapon hits against pulsed enemies. The encounter uses explicit
one-second decay events for the two-stack reduction. Max BPM raises
the cap from 50 to 100 and Cold doubles bonus armor per stack from
1% to 2%. Both upgrades combine. Same-hit Pulse ordering, decay
tick scheduling, and undocumented roll distributions remain open.

## Yaahl Gear and Hotshot

Brandsets C12:M12 and Gearsets B27:I27, A28 supply the next families.
Each has five regular non-holster pieces, with Armor (Yaahl) and
Weapon Damage (Hotshot) cores. The Hollow Man links to Yaahl by family.
Yaahl's thresholds grant 10% Hazard Protection, 10% Weapon Damage, and
40% Pulse Resistance in PvE and PvP. Hotshot grants 30% Marksman Rifle
Damage at two pieces and 30% Headshot Damage and Weapon Handling at
three. At four pieces, Headache emits the documented headshot
rewards in sequence. Stand Tall raises the bonus armor cap from
50% to 100%. Lucky tolerates one miss in the modeled cycle.
Checks cover both upgrades independently and together. Interactions
with other weapon classes, bonus consumption and roll distributions
remain outside the scenario.

## Alps Summit Armaments and Hunter’s Fury

Brandsets C13:M13 and Gearsets B29:I29, A30 supply these families.
Each has five regular non-holster pieces, with Utility (Alps) and
Weapon Damage (Hunter’s Fury) cores. Percussive Maintenance and
Motherly Love reference Alps by family. Alps grants 18% Gadget Repair,
30% Gadget Duration, and 30% Gadget Cooldown Reduction in PvE and PvP.

Hunter’s Fury grants 15% Shotgun and SMG Damage at two pieces, then
20% Armor on Kill and 50% Health on Kill at three. Apex Predator
amplifies damage within 15 m and produces a disorient and a damage
stack on a weapon kill of a debuffed target. The damage stack multiplier
is 1.05 raised to the active stack count, capped at five stacks.
Endless Hunger raises the stack duration from 10 to 30 seconds, and
Overwhelming Force raises the disorient radius from 5 to 10 m.
Stack refresh and disorient duration remain unspecified.

## China Light Industries and Measured Assembly

Brandsets C14:M14 and Gearsets B31:I31, A32 supply these families.
Each has five regular non-holster pieces with Utility cores.
Strategic Alignment links to China Light Industries by family.
China Light grants 15% Explosive Damage at one piece, 20% Status
Effects at two (8% PvP), and 30% Gadget Cooldown Reduction at
three (20% PvP).

Measured Assembly grants 15% Gadget Cooldown Reduction at two
pieces and 60% Gadget Repair and 40% Explosive Resistance at three.
At four it uses the existing Huddle rule. Hivemind reduces the
Overcharge cooldown from 40 to 25 seconds. Smart Cooperation
reduces the base interception cooldown from 10 to 1 second.
Both upgrades were checked independently and together on generated
loadouts. The ally-dependent interception cooldown formula and
undocumented roll distributions remain unspecified.

## Electrique and Negotiator’s Dilemma

Brandsets C15:M15 and Gearsets B33:I33, A34 supply these families.
Each has five regular non-holster pieces. Lavoisier, Henri, and Snow
Machine reference Electrique by family. Electrique's PvE bonuses are
10% Status Effects, 20% Hazard Protection and 8% Gadget Efficiency.
In PvP, the last two are 20% Electricity Protection and 6% Gadget
Efficiency.

Negotiator’s Dilemma grants 15% Critical Hit Chance at two pieces
and 20% Critical Hit Damage at three. Crowd Control marks enemies
for 20 seconds, transfers 60% damage to other marked enemies, and
adds 10% Critical Hit Damage per marked death, capped at ten stacks
until combat ends. Target Rich Environment raises the mark cap from
three to five and Critical Measures raises transferred damage to 112%.
Both upgrades were verified independently and together. The encounter
leaves mark eviction and refresh unresolved and exposes marking and
damage transfer as separate events so the caller can specify ordering.

## Empress International and Ongoing Directive

Brandsets C16:M16 and Gearsets B35:I35, A36 supply these families.
Each has five regular non-holster pieces. Battery Pack and Caesar’s
Guard reference Empress International by family. The three Empress
bonuses are 10% Gadget Health, 13% Gadget Damage, and 8% Gadget
Efficiency in PvE and PvP.

Ongoing Directive grants 15% Status Effects and 30% Reload Speed
at two and three pieces. At four, shooting a status-affected enemy
marks it for ten seconds. A marked kill awards Hollow-Point Ammo
equal to one active magazine for the wearer and half a magazine
for each party member. Parabellum Rounds raises only the wearer’s
weapon damage amplification from 40% to 60%. Trauma Specialist
increases the wearer’s Bleed duration by 50% and doubles Bleed
damage. Both upgrades were checked independently and together.
Mark refresh, ammunition rounding and undocumented roll
distributions remain unspecified.

## Hana-U Corporation and Ortiz: Exuro

Brandsets C17:M17 and Gearsets B37:I37, A38 supply these families.
Each has five regular non-holster pieces with Utility cores. Force
Multiplier links to Hana-U by family. Hana-U grants 10% Gadget
Cooldown Reduction, 13% Gadget Damage, and 18% Weapon Damage at
one, two, and three pieces in PvE and PvP.

Ortiz: Exuro grants 20% Burn Duration and 15% Gadget Health at
two pieces and 40% Burn Damage at three. The four-piece turret
effects describe 360-degree rotation, immunity to the wearer's
own turret fire, and an explosion when disabled. Chain Combustion
ignites other enemies within 10 m of a target ignited by the
prototype. Heatstroke increases prototype range by 25% and amplifies
weapon damage against prototype-ignited targets by 40%. Explosion
damage, chain recursion and undocumented roll distributions remain
unspecified.

## Murakami Industries and Ortiz: Reficere

Brandsets C18:M18 and Gearsets B39:J39, A40 supply these families.
Each has five regular non-holster pieces with Utility cores.
Emperor’s Guard references Murakami by family. Murakami grants
15% Gadget Duration, 35% Gadget Repair, and 18% Gadget Damage at
one, two, and three pieces in PvE and PvP.

Ortiz: Reficere grants 8% Gadget Efficiency at two pieces and
60% Gadget Repair at three. The four-piece prototype gives healing
Gadgets +100% healing efficiency and reduces their duration and
range by 75%. Healing an ally with a Gadget grants 30% Hazard
Protection for ten seconds on a ten-second per-ally cooldown.
Overcharged Nanites raises the efficiency bonus to 150%.
Improved Dampeners reduces the duration and range penalty to 25%.
The protection check takes the recipient’s elapsed time as input.
Overlapping protection and undocumented roll distributions remain unspecified.

## Richter & Kaiser GmbH and Refactor

Brandsets C19:M19 and Gearsets B41:I41, A42:B42 supply these
families. Richter & Kaiser has five regular Utility-core pieces.
Forge is the named holster and remains outside scope. The brand
grants 10% Gadget Cooldown Reduction, 40% Explosive Resistance,
and 52% Gadget Repair at one, two, and three pieces in PvE and PvP.

Refactor's Gearsets B41:B42 lists slots with color-coded cores.
Yellow mask and chest use Utility. Blue backpack, gloves, and
kneepads use Armor. At two and three pieces the set grants 15%
Status Effects and 25% Gadget Damage. Return to Sender repairs
the wearer and allies after Gadget damage, with distinct PvE and
PvP rates. Increased Interest raises those rates. Over-engineered
converts the full-Armor wearer's repair to bonus armor, capped at
80% of Total Armor, while preserving ally repair. Both upgrades
were tested separately and together in both modes. Interactions
with bonus armor from other sources and roll distributions remain unspecified.

## Shiny Monkey and Rigger

Brandsets C20:M20 and Gearsets B43:I43, A44 supply these families.
Each has five regular non-holster pieces with Utility cores. Axel
and Grease reference Shiny Monkey by family. Its three bonuses are
15% Gadget Duration, 5% Gadget Efficiency, and 52% Gadget Repair
in PvE and PvP.

Rigger grants 15% Gadget Cooldown Reduction and 15% Gadget Duration
at two and three pieces. At four, Tend and Befriend reuses the
existing interaction rule. Using, deploying, retargeting, or
healing a Gadget grants 25% damage for ten seconds without
refreshing an active buff. Best Buds raises it to 50%. Complete
Uptime resets the canceled Gadget's cooldown, and natural
expiration does not trigger the reset. Both upgrades were
checked separately and together. Undocumented Gadget-specific
cancel eligibility and roll distributions remain unspecified.

## Edelweiss GPz and Striker’s Battlegear

Brandsets C21:M21 and Gearsets B45:I45, A46 supply these families.
Edelweiss has five regular Utility-core pieces. Momma Badger and
Benefactor link to the family. The 1-, 2-, and 3-piece bonuses are
18% Gadget Repair, 20% Gadget Cooldown Reduction, and 8% Gadget
Efficiency in PvE and PvP.

Striker’s Battlegear has five regular Weapon Damage-core pieces
and its own family identity. The set grants 15% Weapon Handling
and 15% Rate of Fire at two and three pieces. Its four-piece set
reuses the stack rule previously exercised through Red Lotus.
Press the Advantage raises the cap to 200 and adds three-stack
decay above 100. Risk Management raises the per-stack amplifier
from 0.65% to 0.9%. Both upgrades combine. The encounter takes
explicit decay ticks. Undocumented roll distributions are unspecified.

## Wyvern Wear and System Corruption

Brandsets C22:M22 and Gearsets B47:I47, A48:B48 supply these families.
Wyvern has five regular Utility-core pieces. Impetus links to the family.
Claws Out is the named holster and remains outside scope. Wyvern grants
8% Gadget Damage, 20% Status Effects, and 45% Gadget Duration in PvE
and PvP.

System Corruption's core colors give Weapon Damage to masks and gloves
and Armor to chests, backpacks and kneepads. At two pieces it grants
15% Armor on Kill. At three it grants 40% Disrupt and Pulse Resistance.
At four, Hackstep Protocol replaces armor kits with a reusable instant
ability. Compiler Optimization reduces cooldown from 20 to 15 seconds.
Multithreaded Execution raises bonus armor from 50% to 100%. Both
upgrades combine. Damage is modeled as an amplifier for the documented
sources in H47, using complete 5% bonus armor steps and a 20% cap.
Partial-step treatment, armor stacking and roll distributions remain
unspecified.

## Airaldi Holdings and Tip of the Spear

Brandsets C23:M23 and Gearsets B49:I49, A50 supply these families.
Each has five regular non-holster pieces with Weapon Damage cores.
Pristine Example links to Airaldi by family. The brand grants 12%
Marksman Rifle Damage, 26% Headshot Damage, and 5% Damage to Armor
in PvE and PvP.

Tip of the Spear grants 20% Signature Weapon Damage and 10% Weapon
Damage at two and three pieces. At four, Aggressive Recon emits a
10-second signature weapon damage amplifier on kill, a next-reload
speed bonus, and a periodic ammo grant rule. Specialized Destruction
raises the amplifier from 15% to 30% and generates ammo on every
third signature weapon kill. Signature Moves doubles the generated
ammo and emits 50% total weapon damage for 15 seconds on full
signature ammo depletion. Both upgrades were checked separately and
together. Base ammo quantity, timer restart details, and undocumented
roll distributions remain unspecified.

## Unit Alloys and True Patriot

Brandsets C24:M24 and Gearsets B53:I53, A54 supply these families.
Each has five regular non-holster pieces. Unit Alloys pieces have
Weapon Damage cores. Equalizer links to the brand. The brand grants
5% Rate of Fire, 24% Assault Rifle Damage and 50% Magazine Size in
PvE and PvP at one, two and three pieces respectively.

True Patriot pieces have Armor cores. Two pieces grant 15% Weapon
Handling and three grant 30% Magazine Size. Four activate Red, White
and Blue. Waving the Flag reduces the phase interval from two seconds
to one. Patriotic Boost raises Damage Taken from 15% to 30%, armor
repair from 2% to 5%, and Damage Dealt reduction from 10% to 20%.
White repair is gated at one second. Full Flag requires all three
flags at death and records a five-metre radius and reduced damage on
Named deaths. Cells E53 and H53 disagree on the explosion damage basis.
That basis, the Named reduction amount, flag lifetime and undocumented
roll distributions remain unspecified.

## 5.11 Tactical and Tipping Scales

Brandsets C2:M2 and Gearsets B51:I51, A52 supply these families.
Each has five regular non-holster pieces. 5.11 Tactical has Armor
cores and links to Deathgrips. Its one-piece Protection from Elites
is 12% in PvE and 10% in PvP. Both modes grant 100% Increased Threat
at two pieces and 30% Hazard Protection at three.

Tipping Scales has Weapon Damage cores. Two pieces grant 30%
Magazine Size and three grant 30% LMG Damage. Four activate Throttle
Control, with a 50-stack cap, 0.5% Weapon Handling and 5% Critical
Hit Damage per stack. Six stacks decay per idle second unless an
enemy is suppressed. Sustainability raises the cap to 75 and
Snowball raises Critical Hit Damage to 8% per stack. The workbook
does not specify how many stacks a shot grants. The rule accepts
the awarded stack count as input.

## Badger Tuff and Umbra Initiative

Brandsets C3:M3 and Gearsets B55:I55, A56 supply these families.
Each has five regular non-holster pieces. Badger Tuff has Armor
cores and links to Zero F’s. Ammo Dump is a holster. Its tiers
grant Shotgun Damage, Armor on Kill and Total Armor at 12%, 10%
and 15% in PvE and 12% each in PvP.

Umbra Initiative has Weapon Damage cores, with 15% Critical Hit
Chance at two pieces and 30% Reload Speed at three. Four pieces
enable separate armor regeneration and weapon bonus stack tracks.
The chest raises the weapon track cap to 100 and gain to 20 per
second. The backpack applies the same increases to the armor
track. Gearsets F55 also refers to a 10-to-20 consumption change
for the weapon track, while E55 lists movement-based loss of two
or one per second. The interaction remains unspecified.

## Belstone Armory and Virtuoso

Brandsets C4:M4 and Gearsets B57:I57, A58 supply these families.
Each has five regular non-holster pieces. Belstone Armory has Armor
cores and links to Liquid Engineer and Everyday Carrier. Its tiers
grant 1% Armor Regen, 100% Increased Threat and 36% Protection from
Elites in PvE or 20% Protection from Elites in PvP.

Virtuoso has Weapon Damage cores. Two pieces grant 15% Weapon
Handling and 15% Magazine Size. Three add 15% Weapon Damage. Four
unlock Symphony's close and far kill profiles, with 25 metres in
the close band. Fortissimo doubles weapon damage in each profile.
Accelerando lowers the combined trigger from four stacks to three.
The combined trigger emits both profiles multiplied by 1.5 for 15
seconds. Kill sequence qualification and talent activity are inputs.
The workbook leaves sequence timing, stack reset, refresh behavior
and the combination of overlapping AR and LMG bonuses unspecified.

## Brazos de Arcabuz and Aces & Eights

Brandsets C5:M5 and Gearsets B2:I2, A3 supply these families.
Each has five regular non-holster pieces. Brazos has Armor cores and
links to Hermano. Its thresholds grant 10% Gadget Cooldown, one
Utility tier and 50% Magazine Size in both PvE and PvP.

Aces & Eights has Weapon Damage cores. Two pieces grant 30% each
to Rifle and Marksman Rifle Damage. Three grant 30% each to
Headshot Damage and Weapon Handling. Four unlock Dead Man's Hand.
Eligible hits flip one card and headshots flip an additional card.
A hand is ready at five cards. Four of a Kind, Full House and Aces
and Eights amplify four, three and two shots respectively at 75%.
No Limit raises amplification to 100%. Ace in the Sleeve adds one
amplified shot. The card source and handling of extra cards across
hands are unspecified. The rule accepts the revealed hand as input.

## Česká Výroba and Aegis

Brandsets C25:M25 and Gearsets B4:I4, A5 supply these families.
Each has five regular non-holster pieces. Česká Výroba has Weapon
Damage cores and links to Devil's Due and Turmoil. Its thresholds
grant 8% Critical Hit Chance, 24% Shotgun Damage in PvE or 12% in
PvP, and 30% Hazard Protection.

Aegis has Armor cores. Two pieces grant 70% Health and three add
15% Total Armor. Four enable Stoic at 4% Damage Resistance per
enemy targeting the wearer, multiplied by the workbook's 1.X
group-size factor. Deceit includes the wearer's Decoy attackers,
counting each distinct enemy once. Polyethylene Plating raises the
rate to 5%. The rule takes the targeting lists and group count as
inputs. The workbook does not specify a cap or how Stoic combines
with other resistance sources.

## Douglas & Harding and Breaking Point

Brandsets C26:M26 and Gearsets B6:I6, A7 supply these families.
Each has five regular non-holster pieces with Weapon Damage cores.
Punch Drunk links to Douglas & Harding. Its thresholds grant 24%
Pistol Damage, 20% Gadget Health and 50% Accuracy in PvE and PvP.

Breaking Point grants 30% Rifle and Marksman Rifle Damage at two
pieces, then 30% Headshot Damage and Weapon Handling at three. Four
unlock On Point. Eligible hits build stacks up to magazine capacity
while the bonus is inactive. An inactive reload with stacks consumes
them, refills the magazine and grants 2% Handling and 4% additive
Weapon Damage per stack for 20 seconds. An active reload ends the
bonus. Natural expiration refills the magazine. Point of No Return
raises duration to 40 seconds and Point of Honor raises Weapon
Damage to 9% per stack. The rule emits a refill request without
specifying how the refill interacts with reserve ammunition.

## Fenris Group AB and Cavalier

Brandsets C27:M27 and Gearsets B8:I8, A9 supply these families.
Each has five regular non-holster pieces. Fenris pieces have
Weapon Damage cores and Ferocious Calm links to Fenris. Its
thresholds grant 12% Assault Rifle Damage, 32% Magazine Size in
PvE or 20% in PvP, and 50% Stability.

Cavalier has Armor cores. Two pieces grant 30% Hazard Protection
and three add 40% Gadget Repair. Four activate Charging, which
builds 5 percentage points of incoming gadget damage reduction
per second out of cover during combat, up to 50%. Overcharging
raises the cap to 70% and Safe Charging raises gain to 10 points
per second. Charged emits movement speed debuff immunity and a
10-second ally share of that immunity, hazard protection and
gadget damage reduction. The workbook leaves the Charged
consumption trigger and charge retention on interruption unspecified.

## Grupo Sombra S.A. and Concentrated Company

Brandsets C28:M28 and Gearsets B10:I10, A11 supply these families.
Each has five regular non-holster pieces with Weapon Damage cores.
Festive Delivery and Door-Kicker’s Knock link to Grupo Sombra. The
brand grants 13% Critical Hit Damage, 20% Explosive Damage and 39%
Headshot Damage at one, two and three pieces in PvE and PvP.

Concentrated Company grants 10% Weapon Damage at two pieces and
30% Weapon Handling at three. Four enable Camaraderie. A new mark
lasts 10 seconds. A marked enemy death awards one stack per
contributing ally or gadget, up to 35. Each stack adds 3% Weapon
Damage and 3% Critical Hit Damage. All for One raises the mark cap
from four to eight. One for All raises Weapon Damage to 6% per
stack. Stack decay has a documented 10-second interval. The
amount lost per tick, timer reset rules and mark refresh policy
remain unspecified.

## Imminence Armaments and Core Strength

Brandsets C29:M29 and Gearsets B12:I12, B13, A14:B14 supply these
families. Each has five regular non-holster pieces. Imminence
pieces have Weapon Damage cores, and Cap'n and Cloak link to the
brand. Its thresholds grant 6% Weapon Damage, 48% Pistol Damage in
PvE or 22% in PvP, and 30% Gadget Health.

Core Strength grants 10% Weapon Handling at two pieces and 5%
each to Weapon Damage, Total Armor and Gadget Efficiency at three.
Four unlock Core Exercise. Its reference values are inputs, with
Utility converted to 15% Gadget Efficiency per tier. Inner Core
raises the transfer from 40% to 75%. Outer Core adds no transfer
modifier. The backpack has separate Weapon Damage, Armor and
Utility slots. Each other piece accepts one of those core choices.
The generation caller supplies the core roll. The workbook does
not specify choice weights.

## Legatus S.p.A.

Brandsets C30:M30 supplies Legatus's Weapon Damage core and all three
brand thresholds. Five regular non-holster pieces use that core.
Visionario and Vigil link to the brand from Gear Named + Exotics rows
5 and 17. The PvE bonuses are 15% Magazine Size, 24% SMG Damage and
105% Optimal Range. The corresponding PvP bonuses are 10%, 12% and 75%.

## Overlord Armaments

Brandsets C31:M31 supplies the Weapon Damage core and three brand
thresholds. Five regular non-holster pieces use that core. Fox’s
Prayer links to the brand from Gear Named + Exotics row 61. PvE and
PvP both grant 12% Rifle Damage at one piece, 30% Accuracy at two
and 30% Weapon Handling at three.

## Petrov Defense Group

Brandsets C32:M32 supplies the Weapon Damage core and three brand
thresholds. Five regular non-holster pieces use that core. Vedmedytsya
Vest and Contractor’s Gloves link to the brand from Gear Named +
Exotics rows 33 and 51. PvE and PvP both grant 12% LMG Damage at one
piece, 15% Weapon Handling at two and 50% Ammo Capacity at three.

## Providence Defense

Brandsets C33:M33 supplies the Weapon Damage core and three brand
thresholds. Five regular non-holster pieces use that core. The Gift
and The Sacrifice link to the brand from Gear Named + Exotics rows
15 and 34. PvE and PvP both grant 13% Headshot Damage at one piece,
8% Critical Hit Chance at two and 13% Critical Hit Damage at three.

## Royal Works

Brandsets C34:M34 supplies the Weapon Damage core and three brand
thresholds. Five regular non-holster pieces use that core. Bulldog
and Robin link to the brand from Gear Named + Exotics rows 25 and
47. PvE grants 5% Weapon Handling, 24% LMG Damage and 50% Accuracy.
The corresponding PvP bonuses are 5%, 12% and 40%.

## Sokolov Concern

Brandsets C35:M35 supplies the Weapon Damage core and three brand
thresholds. Five regular non-holster pieces use that core. Firm
Handshake links to the brand from Gear Named + Exotics row 54.
PvE and PvP both grant 12% SMG Damage at one piece, 13% Critical
Hit Damage at two and 8% Critical Hit Chance at three.

## Urban Lookout

Brandsets C36:M36 supplies the Weapon Damage core and three brand
thresholds. Five regular non-holster pieces use that core. Sleight
links to the brand from Gear Named + Exotics row 44. Spot-On
(row 58) is a holster. PvE bonuses are 5% Weapon Handling, 24%
Marksman Rifle Damage and 45% Gadget Duration. The corresponding
PvP bonuses are 10%, 12% and 30%.

## Walker, Harris & Co.

Brandsets C37:M37 supplies the Weapon Damage core and three brand
thresholds. Five regular non-holster pieces use that core. Matador
and Chainkiller link to the brand from Gear Named + Exotics rows
14 and 31. PvE and PvP both grant 6% Weapon Damage at one piece,
5% Damage to Armor at two and 10% Damage to Health at three.

## Zwiadowka Sp. z o.o.

Brandsets C38:M38 supplies the Weapon Damage core and three brand
thresholds. Five regular non-holster pieces use that core. Bober and
Eagles Grasp link to the brand from Gear Named + Exotics rows 42 and
53. PvE and PvP both grant 15% Magazine Size at one piece, 24% Rifle
Damage at two and 30% Weapon Handling at three.

## Workbook weapon definition coverage

The catalog now resolves 316 Weapons stat rows and 141 Weapons Named
+ Exotics detail rows to 317 weapon definitions. An explicit map joins
140 stat/detail pairs within weapon class. The Archivist has a detail
row and no matching stat row, so its ACR-E variant link supplies provenance
without substituting the ACR-E's stats. Stack Broker and Adrestia have
named stat rows with no matching detail. PTS qualifiers remain in the
reference data.

New definitions expose the stat and detail references through Magritte.
The standard class talent pools apply to new base weapons. Named and
exotic talent or unique-attribute text, acquisition and exotic mod
notes remain on the detail references. Established mechanical rules
and definition IDs stay in place. New definitions do not infer a
fixed runtime talent, factory attachment, or socket compatibility from
source text. Missing or nonnumeric stat values stay unspecified.
The generation sweep creates and snapshot-reloads one item per linked
definition and compares the definition, talent, rolled stats and sockets.

## Imported fixed weapon talents and mounts

The named and exotic source rows explicitly identify 110 fixed talents
for the newly imported weapon definitions. Each is retained as a
source-specific talent, using the documented label and description.
Generation pins it without using the random sampler. This step does not
interpret the talent descriptions as combat rules.

Exotic attachment rows register locked slots for explicitly named
mounts, with typed effects for documented numeric bonuses. A mount with
a name but no numerical effect stays locked with no numeric effect.
The named weapons Quiet Roar, Dare and Cricket use documented
carry-forward fixed mounts from the statistics sheet. Slot counts and
missing-slot markers alone do not identify replaceable interfaces, so
they do not generate compatible attachment lists. Previously registered
weapon policies remain authoritative for their existing definitions.

## Shared combat rules for newly imported weapon talents

Five imported definitions now use four existing weapon encounter rules.
The Archivist and Ekim's Long Stick use Perfect Ranger's 2% amplifier per
complete 3 metres. Carnage uses Perfect Sadist's 35% weapon damage against
bleeding targets and grants one bleed hit after three kills. Surge uses
Perfect Spike's 25% gadget damage for 15 seconds after a headshot.
Harmony uses Perfectly In Sync's 20% weapon and gadget damage buffs,
each lasting five seconds and doubling while both are active.

The GT combat test generates and equips the weapons, restarts the
inventory service, and exercises the distance, kill, hit and gadget-use
paths. It also verifies that a previously saved matching fixed talent
without combat parameters resolves through the catalog.

## Perfect Killer

Weapons Named + Exotics E2 and E51 document the same Perfect Killer rule
for Caretaker and Dark Winter. A critical killing hit from the equipped
weapon grants 90% Critical Hit Damage for ten seconds. The bonus is zero
at the expiry boundary. A critical hit without a kill, a noncritical kill
and a kill from a different weapon do not activate it. After expiry,
another qualifying kill starts a new window. The workbook gives no
stacking or refresh rule, so additional kills during the active window
leave that window unchanged.

The combat test generates both weapons, equips each in its owner's
loadout, restarts the inventory service and exercises the shared rule.

## Perfect Sledgehammer

Weapons Named + Exotics E53 and E69 document the same rule for Lefty
and Stage Left. A grenade damage event attributed to the equipped
weapon emits a mark for the hit enemy. The mark carries a 1.4
multiplier to damage taken by armor and a 0.9 movement speed
multiplier. The event supplies the target and attribution. Duration,
stacking, refresh and removal remain unspecified.

The combat test generates and equips both weapons, restarts the
inventory service, and checks mark targeting and magnitudes. It also
checks that zero damage, a missing target and a different source
weapon do not emit a mark.

## Perfect Flatline

Weapons Named + Exotics E20 and E23 document the same rule for
Kingbreaker and Dare. Hits against pulsed enemies amplify weapon
damage by 20%. Three kills with the weapon arm one Pulse application
on the next enemy hit. The hit evaluator takes the target's current
Pulse state and the status event emits Pulse separately. Pulse
duration and damage ordering on the hit that applies it remain
unspecified.

The combat test generates and equips both weapons, restarts the
inventory service, and verifies damage, kill attribution and one-time
consumption.

## Perfect Frenzy

Weapons Named + Exotics E10 and E30 supply the rule for Huntsman
and Sleipner. Reloading from an empty magazine grants 3% Weapon
Damage and 3% Rate of Fire per complete eight rounds of magazine
capacity for nine seconds. The reload event supplies capacity and
the number of rounds before reload. The workbook leaves stacking
and refresh unspecified. The rule applies the documented window
and does not extend it on another reload while active.

The combat test exercises both generated and reloaded weapons.
It checks partial-magazine and other-weapon reloads, scaling,
expiry at nine seconds, and activation after expiry.

## Perfect Stabilize

Weapons Named + Exotics E11 and E41 supply the shared rule for Born
Great and Grown Great. Each shot adds 1% Weapon Accuracy and 1% Weapon
Stability up to 75%. A stop-shooting event starts a six-second timer,
and both bonuses reset at expiry. The workbook leaves timer
cancellation and extension on resumed fire unspecified. The rule
keeps the original deadline once armed.

The combat test uses generated and reloaded weapons and verifies
shot attribution, the cap, the exact reset boundary, and rebuilding
after reset.

## Perfectly Measured

Weapons Named + Exotics E29 and E44 document the shared rule for Gear
Shift and The Apartment. The first magazine half grants 25% Rate of
Fire and reduces Weapon Damage by 30%. The second half reduces Rate
of Fire by 18% and grants 38% Weapon Damage. The shot event uses
magazine capacity and the number of rounds before firing. The workbook
does not assign the middle round of an odd-capacity magazine to a half,
so that shot returns an unspecified result.

The combat test generates and equips both weapons, restarts inventory,
and exercises the boundary, empty magazine, and other-weapon events.

## Perfectly Strained

Weapons Named + Exotics E27 and E48 supply the shared rule for The
Headline-grabber and Cold Relations. While firing, each complete
half-second grants 10% Critical Hit Damage, up to eight stacks.
The encounter measures uninterrupted firing between explicit start
and stop events. An explicit stop clears the firing interval. The
workbook gives no grace period or separate rules for reloads, swaps,
and other interruptions. The combat test covers both reloaded
weapons, exact stack boundaries, the cap, and rebuilding after a stop.

## Perfect Precision Strike

Weapons Named + Exotics E6 and E35 supply the shared rule for The
Drill and Cricket. Kills beyond 20 metres grant one stack up to two.
An enemy hit at or within 20 metres spends the available stacks to
activate 35% amplified damage against enemies at or within that range
for five seconds. Damage evaluation takes the target distance. The
workbook leaves the ordering of damage on the triggering hit and
overlapping activations unspecified. GT allows one active window and
keeps any newly earned stacks available until it expires.

## Perfect Pressure Point

Weapons Named + Exotics E9 and E36 supply the shared rule for Goalie
and Rusty. A hit from the equipped weapon amplifies weapon damage by
20% while the target is under a status effect. The hit event provides
the target's current status. The rule applies no separate timer or
status classification. The combat test covers both reloaded weapons,
other-weapon hits, and damage before, during, and after a status effect.

## Perfect Thunder Strike

Weapons Named + Exotics E31 and E40 supply the shared rule for Big
Show and Cabaret. Hits from the equipped weapon deal 35% extra damage
to shocked targets. The hit event supplies the target's current Shock
state. The workbook leaves damage stacking and Shock application
behavior unspecified. The combat test covers both reloaded weapons,
other-weapon hits, and hits before, during, and after Shock.

## Perfect Back and Forth

Weapons Named + Exotics E39 and E66 document the rule for Interchange
and Trader. Swapping to a talent weapon grants 13% Rate of Fire and
12% Weapon Damage for ten seconds. Swapping away grants 5% Rate of
Fire and 4.5% Weapon Damage for ten seconds. A newly granted bonus
replaces the previous window.

The weapon encounter factory builds one Back and Forth state for the
equipped loadout. Feed its swap events to that single encounter. A
swap between two talent weapons requires the combat caller to select
the source because the workbook gives no precedence rule. Selection
applies one bonus and never combines the two. The combat test covers
both weapons after restart, replacement, exact expiry and shared use
in a two-weapon loadout.

## Standard variants for implemented weapon combat rules

The Weapon Talents sheet supplies standard parameters for Killer,
Strained, Sadist, Spike, Flatline, Sledgehammer, Thunder Strike,
Pressure Point, Precision Strike, Back and Forth, Measured,
Stabilize and Frenzy. GT registers these thirteen talents and
offers them on imported base weapons according to the workbook's
class sections. Existing curated launch pools and fixed item talent
IDs are preserved. Ranger and In Sync already support both variants.

The standard and Perfect variants use the same encounter event methods.
The standard Measured bottom-half modifier is Total Weapon Damage as
recorded by the general talent sheet. For Perfect Sledgehammer the
named rows supply the armor and movement modifiers. The general talent
sheet supplies the ten-second duration and Perfect Thunder Strike's
three-kill Shock trigger. Older snapshots that already pin a combat
profile retain that profile.

For subsequent weapon talents, register and test both documented
variants together under the same combat rule. Keep values or triggers
that lack documentation unspecified.

## Streamline and Perfect Streamline

Weapon Talents D24 documents the deployment and cooldown gate and
gives standard and Perfect bonuses of 42% and 47% Weapon Damage.
The green PvP values are 32% and 37%, per the color key in G6.
Weapons Named + Exotics E19 and E46 corroborate the Perfect PvE
value for Lud and Purist. The rule takes an aggregate gadget state
event. Either a deployment or a cooldown blocks the bonus, and the
rule leaves availability unknown until the first event. The workbook
does not specify separate exclusions for individual gadget types.

Tests exercise both game modes and both variants after inventory
reload, including each blocking condition and their overlap.

## Immobilize and Perfect Immobilize

Weapon Talents D25 supplies standard Immobilize. Weapons Named +
Exotics E50 and E57 confirm Perfect Immobilize for Froth and
Lockdown. Both use the same combat rule. The damage amplifier
against an ensnared target is 20% standard or 25% Perfect. Four
standard kills or three Perfect kills with the weapon arm one
Ensnare application on its next enemy hit. The hit event supplies
the target's current Ensnare state. The workbook leaves duration and
damage ordering on the hit that applies Ensnare unspecified.

Combat tests exercise both variants after inventory reload, including
kill attribution, one-time consumption and damage on ensnared targets.

## Soft Spot and Perfect Soft Spot

Weapon Talents D26 supplies standard Soft Spot. Weapons Named +
Exotics E74 and E86 confirm Perfect Soft Spot for Achilles and
Instigator. A weakpoint destruction event attributed to the equipped
weapon grants 19% standard or 24% Perfect Weapon Damage for 15
seconds. The workbook leaves stacking and refresh unspecified.
The rule keeps one active window and does not extend it on a second
destruction event while active. Combat tests cover both variants
after inventory reload, including attribution and exact expiry.

## Head Scratcher and Perfect Head Scratcher

Weapon Talents D27 documents 30% standard and 35% Perfect amplified
damage against confused targets. Four kills with the weapon arm one
Confuse application on its next enemy hit for both variants. The hit
supplies the current Confuse state. Duration and triggering-hit
damage ordering remain unspecified. No named weapon in the workbook
links to the Perfect variant. It is registered as a catalog talent,
and the test supplies it through an isolated fixture pool.

## Rifleman and Perfect Rifleman

Weapon Talents D29 supplies standard Rifleman and Weapons Named +
Exotics E73 confirms Perfect Rifleman for Artist's Tool. Headshots
with the equipped weapon add 10% Weapon Damage per stack up to five,
or 11% per stack up to six for Perfect. Headshots refresh the shared
five-second window even at cap. At expiry the next headshot starts
a new stack. Triggering-hit damage ordering remains unspecified.
Combat tests cover attribution, stack gain and cap, refresh, exact
expiry and rebuilding after inventory reload.

## Boomerang and Perfect Boomerang

Weapon Talents D30 supplies standard Boomerang and Weapons Named +
Exotics E65 confirms Perfect Boomerang for The Virginian. Critical
hits have a 50% standard or 75% Perfect chance to return one round.
A successful return arms 40% standard or 50% Perfect damage on the
next shot, with consumption at firing. Combat tests cover both
reloaded weapons, sample boundaries and one-time consumption.
The workbook leaves interactions with magazine limits, reloads and
weapon swaps unspecified.

## Lucky Shot and Perfect Lucky Shot

Weapon Talents D31, D47 and D74 supply standard Lucky Shot for
rifles, marksman rifles and pistols. Weapons Named + Exotics E68
confirms Perfect Lucky Shot for Baker's Dozen. The capacity increase
is 20% standard or 30% Perfect. Every missed shot from cover returns
one round in either variant. GT exposes the exact capacity increase
and the per-shot round return. The workbook leaves fractional
capacity rounding and interaction with attachment bonuses unspecified.
Combat tests check both reloaded variants, cover, misses and attribution.

## Determined and Perfectly Determined

Weapon Talents D32, D48 and D75 supply Determined for rifles,
marksman rifles and pistols. Weapons Named + Exotics E84 and E89
supply Perfectly Determined for Relic and Prophet. A headshot kill
arms a guaranteed headshot on the next landed shot from that
weapon. Perfect also guarantees a critical hit. A miss preserves
the effect. The named rows prevent the Perfect effect from arming
itself through the kill it produces. The kill event explicitly
supplies that attribution. The workbook does not specify an
expiry or interactions with reloads and swaps.

## Behind You and Perfectly Behind You

Weapon Talents D33 and D49 document 20% standard and 25% Perfect
weapon damage amplification against enemies targeting someone
other than the wielder or having no target. Weapons Named + Exotics
E75 specifies 20% on Whisper and E87 specifies 25% on Brutus. GT
uses those item-specific values for the fixed talents. Each hit
supplies the current targeting state. Unknown targeting grants
no amplifier. Target selection behavior remains unspecified.

## Near Sighted and Perfectly Near Sighted

Weapon Talents D37 documents the Standard and Perfect values.
Weapons Named + Exotics E15 confirms Perfectly Near Sighted on
Glory Daze. Both reduce Optimal Range by 35%. Standard adds 80%
Stability and Perfect adds 100%. The GT shot event returns these
passive modifiers for the weapon that fired. The workbook leaves
their interaction with other stat modifiers unspecified.

## On Empty and Perfect On Empty

Weapon Talents D38 and Weapons Named + Exotics E12 document
On Empty and Perfect On Empty on Burn Out. A reload from empty
grants 60% standard or 80% Perfect Weapon Handling for 10 seconds.
GT tests both reloaded variants, reload attribution, exact expiry
and reactivation. The workbook leaves stacking and refresh
unspecified. GT keeps the original expiry while the bonus is active.

## Overflowing and Perfectly Overflowing

Weapon Talents D40 documents Overflowing and Weapons Named +
Exotics E5 confirms Perfectly Overflowing on Manic. Every third
empty reload for standard or every second for Perfect emits a
100% increase to base magazine capacity. Partial reloads and
other weapons' reloads do not contribute to the count. The workbook leaves
capacity increase duration, stacking, and interaction with other
modifiers unspecified. GT emits the multiplier at the trigger
without imposing a lifetime.

## Naked and Perfectly Naked

Weapon Talents D45 supplies Naked for marksman rifles. Weapons
Named + Exotics E82 confirms Perfectly Naked for Commando. A hit
against an unarmored enemy grants 50% Headshot Damage. The bonus
lasts five seconds for standard and eight for Perfect. The combat
event supplies the target's armor state. The workbook leaves
stacking and refresh unspecified. GT keeps the original expiry
while active. Combat tests cover both reloaded variants, trigger
attribution, the exact expiry and reactivation.

## First Blood and Perfect First Blood

Weapon Talents D46 supplies First Blood for marksman rifles.
Weapons Named + Exotics E81 confirms Perfect First Blood for
Pinprick. An out-of-combat start or a full reload from empty arms
one standard shot or two Perfect shots. A qualifying shot fired
while scoped at 8x or greater uses headshot damage for any body
part hit. The budget follows the first shots fired, so an
unscoped or lower-magnification shot still uses its place in the
sequence. GT takes combat state, reload completion and scoped
magnification from events. The workbook gives no expiry or
rule for resolving the underlying headshot damage.

## Outsider and Perfect Outsider

Weapon Talents D53 supplies Outsider for SMGs. Weapons Named +
Exotics E43 confirms Perfect Outsider on Safety Distance. An enemy
kill attributed to the equipped weapon grants 100% Optimal Range
and 100% Accuracy for standard, or 150% Optimal Range and 125%
Accuracy for Perfect. Both last ten seconds. The workbook leaves
stacking and refresh unspecified. GT keeps the original expiry
while active. The combat tests cover both variants after inventory
reload, including attribution, exact expiry and reactivation.

## Unhinged and Perfectly Unhinged

Weapon Talents D59 supplies Unhinged for LMGs. Weapons Named +
Exotics E25 confirms Perfectly Unhinged on Black Friday. Both
variants apply 25% Stability and Accuracy penalties. Standard
grants 18% Weapon Damage and Perfect grants 22%. A shot event
returns the passive modifiers for the weapon that fired. The
workbook leaves their interaction with other modifiers unspecified.

## Overwhelm and Perfect Overwhelm

Weapon Talents D62 supplies Overwhelm for LMGs. Weapons Named +
Exotics E37 confirms Perfect Overwhelm on Quiet Roar. Suppressing an
enemy that was not already suppressed grants 10% Weapon Damage per
stack for standard or 12% for Perfect. Both cap at four stacks.
GT tracks a twelve-second lifetime for each granted stack. The
workbook gives no refresh or replacement rule at cap. GT preserves
the existing expiration times. Tests cover both variants after reload,
including event attribution, the cap and staggered expiry.

## Pummel and Perfect Pummel

Weapon Talents D67 supplies Pummel for shotguns. Weapons Named +
Exotics E58 and E62 confirm Perfect Pummel on Tsunami and Enforcer.
Three consecutive kills with the standard weapon or two with the
Perfect weapon emit a magazine refill and grant 40% Weapon Damage
for ten seconds. An intervening kill from another weapon breaks the
streak. A completed streak starts a new count. The workbook leaves
other streak breaks, reserve ammunition handling and bonus refresh
unspecified. GT emits refill on each completed streak and keeps the
original expiry while the damage bonus is active.

## Pumped Up and Perfect Pumped Up

Weapon Talents D68 supplies Pumped Up for shotguns. Weapons Named +
Exotics E54 confirms Perfect Pumped Up on Boomstick. Each qualifying
reload adds 1.2% Weapon Damage up to 25 stacks for standard or 6% up
to five stacks for Perfect. Both reach 30%. Each granted stack
lasts ten seconds. The workbook leaves refresh or replacement at
cap unspecified. GT retains each stack's original expiry.

## Brazen and Perfect Brazen

Weapon Talents D69:E69 supplies a six-pellet trigger and 3.5% PvE
amplification per pellet for Brazen, a four-pellet trigger for
Perfect, and a maximum of eight counted pellets. Weapons Named +
Exotics E61 and E63 supply the 1% per-pellet PvE value for Like Glue
and Thorn. The green PvP values in D69 are 2% and 3% respectively,
following the sheet's color key. The combat event supplies pellet
hits on one target. A qualifying result arms the next shot from the
same weapon and that shot consumes the modifier. The workbook leaves
multi-target aggregation, reload and weapon-swap behavior unspecified.

## Salvage and Perfect Salvage

Weapon Talents D72 supplies standard Salvage for pistols. Weapons
Named + Exotics E96 confirms Perfect Salvage for Lightning Rod. A
kill attributed to the weapon has a 70% standard or 85% Perfect
chance to emit a magazine refill. The event uses one supplied random
sample for each qualifying kill and none for another weapon. The
workbook leaves interaction with reserve ammunition unspecified.
Combat tests verify the probability boundary for both variants
after inventory reload.

## Finisher and Perfect Finisher

Weapon Talents D73 supplies Finisher for pistols. Weapons Named +
Exotics E88 confirms Perfect Finisher on Orbit. Swapping away less
than ten seconds after an enemy kill with the weapon grants 30%
Critical Hit Chance and 30% Critical Hit Damage for standard or 35%
and 40% for Perfect. Both last 15 seconds. A successful swap
consumes the kill trigger. The workbook leaves overlap and refresh
unspecified. GT keeps the original expiry while the bonus is active.

## Breadbasket and Perfect Breadbasket

Weapon Talents D2 supplies Breadbasket. Weapons Named + Exotics
E92 confirms Perfect Breadbasket on Mozambique Special. Body hits
add 55% Headshot Damage per stack up to three for standard, or 70%
per stack up to two for Perfect. The next headshot from that weapon
consumes all unexpired stacks. Each stack expires ten seconds after
the body hit. The workbook leaves refresh at cap and interactions
with reloads or swaps unspecified. GT preserves each original
expiry and tests both variants after inventory reload.

## Close & Personal and Perfectly Close & Personal

Weapon Talents D7 supplies Close & Personal. Weapons Named +
Exotics E13 confirms Perfectly Close & Personal on Savage Wolverine.
An enemy kill with the talent weapon at or within seven metres grants
30% Weapon Damage for standard or 38% for Perfect. The bonus lasts
ten seconds. GT uses the kill event's distance and keeps the original
expiry while active. The workbook leaves stacking and refresh
unspecified. Combat tests cover both variants after inventory reload,
including attribution, the range boundary, expiry and reactivation.

## Eyeless and Perfect Eyeless

Weapon Talents D10 supplies Eyeless. Weapons Named + Exotics E79
confirms Perfect Eyeless on The Darkness. Both share the weapon
encounter rule. Hits against blinded targets amplify Weapon Damage
by 30% standard or 35% Perfect. Four standard kills or three Perfect
kills with the weapon arm one Blind application on its next enemy hit.
The hit supplies the target's current Blind state. Blind duration
and damage ordering on the hit that applies it remain unspecified.

## Ignited and Perfectly Ignited

Weapon Talents D11 supplies Ignited. Weapons Named + Exotics E14
confirms Perfectly Ignited on Pyromaniac. Hits against burning
targets amplify Weapon Damage by 25% standard or 30% Perfect. Four
standard kills or three Perfect kills with the weapon arm one Burn
application on its next enemy hit. The hit supplies the target's
current Burn state. Burn duration and triggering-hit damage ordering
remain unspecified.

## Vindictive and Perfectly Vindictive

Weapon Talents D12 supplies Vindictive. Weapons Named + Exotics
E38 corroborates the Perfect values for The Grudge. A kill with
the talent weapon against an enemy under a status effect grants
the wearer and allies within 15 metres a 16% Critical Hit Chance
and Critical Hit Damage bonus. Perfect increases the radius to
20 metres and both bonuses to 21%. Both last 20 seconds. GT uses
ally distances at the kill event and keeps the original grant
until expiry. The workbook leaves stacking and refresh unspecified.

## Steady Handed and Perfectly Steady Handed

Weapon Talents D14 supplies Steady Handed. Weapons Named + Exotics
E24 confirms Perfectly Steady Handed on Tabula Rasa. Hits with the
talent weapon grant one stack worth 1% Accuracy and 1% Stability.
At 100 standard stacks or 75 Perfect stacks, the hit consumes the
stacks and emits a magazine refill. The workbook does not specify
reserve ammunition handling, stack expiry, swap or reload resets,
or whether the triggering hit benefits from the final stack.

## Reformation and Perfect Reformation

Weapon Talents D17 supplies Reformation. Weapons Named + Exotics
E80 confirms Perfect Reformation on Designated Hitter. Headshots
with the talent weapon grant 60% standard or 80% Perfect Gadget
Repair for 15 seconds. The workbook leaves stacking and refresh
unspecified. GT retains the original expiry while active.

## Future Perfect and Future Perfection

Weapon Talents D18 supplies Future Perfect. Weapons Named + Exotics
E16 and E85 supply Future Perfection for Mechanical Animal and
Scalpel. Kills grant one Utility stack for 15 seconds (standard)
or 19 seconds (Perfect). Standard and Scalpel cap at three stacks,
while Mechanical Animal caps at four. A kill at effective Utility
tier six grants 15 seconds of Overcharge with a 90-second cooldown.
GT evaluates tier before processing the kill, starts the cooldown
on activation, and tracks each stack's own expiry. The workbook
does not define refresh behavior at the stack cap.

Both named weapons use the existing gadget encounter rule. Future
Perfect can roll on imported base weapons. Tests drive the kill
events through the inventory service's gadget encounter after reload.

## Allegro and Perfect Allegro

Weapons Named + Exotics E7 documents 15% Rate of Fire for Perfect
Allegro on Invisible Hand. The source workbook contains no separate
standard Allegro value or eligibility rule. Standard is registered
with the shared mechanic and an unspecified magnitude, outside the
production roll pools. A shot from the talent weapon returns the
passive Rate of Fire modifier, with an unspecified result for the
standard magnitude. Tests exercise both paths after inventory reload.

## Accurate and Perfectly Accurate

Weapons Named + Exotics E22 documents 80% Accuracy for Perfectly
Accurate on The Railsplitter. Standard Accurate has no documented
magnitude or roll eligibility in the workbook. Both variants use
the same passive shot rule. Standard returns an unspecified
modifier and stays outside production roll pools. Tests verify
both paths after inventory reload.

## Optimized and Perfectly Optimized

Weapons Named + Exotics E34 documents 40% Weapon Handling for
Perfectly Optimized on New Reliable. Standard Optimized has no
documented magnitude or roll eligibility in the workbook. Both
variants use the same passive shot rule. Standard returns an
unspecified modifier and stays outside production roll pools.
Tests verify both paths after inventory reload.

## Distance and Perfect Distance

Weapons Named + Exotics E55 documents 100% Optimal Range for
Perfect Distance on The Send-Off. Standard Distance has no
documented magnitude or roll eligibility in the workbook. Both
use the same passive shot rule. Standard returns an unspecified
modifier and stays outside production roll pools. Tests verify
both paths after inventory reload.

## Jazz Hands and Perfect Jazz Hands

Weapons Named + Exotics E56 documents a 50% Reload Speed bonus for
Perfect Jazz Hands on Cuélebre. Standard Jazz Hands has no documented
magnitude or roll eligibility. Both use the same reload event rule.
Tests verify empty and partial reloads for both variants after inventory
reload. The workbook supplies no formula for converting Reload Speed
bonuses to reload times.

## Swift on The Stinger

Weapons Named + Exotics E28 documents a 20% Weapon Damage bonus for
20 seconds on a cover-to-cover move. The encounter requires the
event to identify The Stinger as the active weapon. Tests use the
equipped weapon after inventory reload and verify trigger, magnitude,
expiry, and reactivation. Stacking and refresh are unspecified. GT
keeps the original expiry while the bonus is active.

## Hidden Rock on The Sleigher

Weapons Named + Exotics E47 documents Confuse on headshot with a
20-second cooldown for Hidden Rock. A headshot attributed to The
Sleigher emits Confuse and starts the cooldown. Body hits and
hits from other weapons do not trigger it. The workbook leaves
Confuse duration and status stacking unspecified. Combat tests
verify attribution and the cooldown boundary after inventory reload.

## Refreshing on Cooler

Weapons Named + Exotics E67 documents one stack per ally hit,
a five-stack cap, decay every two seconds and 50% Hazard Protection
while any stack remains. GT tracks each ally independently and
removes one stack per decay tick. The first stack starts that ally's
decay timer. Additional hits preserve the current timer because the
workbook leaves refresh unspecified. Combat tests cover attribution,
the cap, independent ally decay and loss of protection at zero stacks.

## Sport Mode on Quickstep

Weapons Named + Exotics E93 documents a passive 20% Movement Speed
bonus that does not stack with other Movement Speed bonuses. The
movement event identifies the active weapon and whether another
bonus is active. GT emits 20% for Quickstep alone and leaves the
combined result unspecified if another bonus is active or unknown.
The workbook supplies no precedence, timer, or sprint condition.

## Blossom Harvest on First Bloom

Weapons Named + Exotics E18 documents 3.3% amplified Weapon Damage
per complete 10% of an enemy's combined Armor and Health remaining.
The GT hit calculation receives the current and maximum combined
pools and adds the increments to a single multiplier. It returns
an unspecified result if the pools are unknown. The workbook does
not define sampling order relative to applying damage or interactions
with other amplifiers. Tests cover attribution, full pools and
thresholds after inventory reload.

## Adaptive Instincts on Chameleon

Weapons Named + Exotics E100 documents separate thresholds of 30
head hits, 65 body hits and 20 leg hits. Head hits grant 20% Critical
Hit Chance and 50% Critical Hit Damage, body hits grant 90% Weapon
Damage, and leg hits grant 150% Reload Speed. Each bonus lasts 45
seconds. The out-of-combat event refreshes active windows. The
workbook does not specify how to handle hits in a zone with an
active bonus or whether an expired window can be restored. GT
keeps the active window without counting those hits and refreshes
only bonuses that are still active.

## Caduceus on Caduceus (PTS)

Weapons Named + Exotics E102 documents repair for the wearer and
allies equal to 1.5% of the damage dealt by a critical hit. GT uses
actual dealt damage supplied by the hit event. Noncritical hits,
hits from other weapons and zero-damage hits emit no repair.
The workbook leaves the repair pool, ally range and other
recipient restrictions unspecified.

## Eagle Strike on Eagle Bearer

Weapons Named + Exotics E104 documents an Accuracy increase during
continuous fire, capped at 30%, and a 15-second Tenacity window on
an Eagle Bearer headshot kill. GT exposes the cap and leaves the
accuracy ramp unspecified. Tenacity starts at the documented 40%
delay floor and gains one percentage point from an Eagle Bearer
body hit or five from a headshot, up to 80%. Damage taken during
the window is split into immediate and deferred amounts.

Expiry emits the total deferred damage and the wearer's kill count.
With zero kills all of the deferred damage is due. Three kills
cancel it. The workbook does not give reduction amounts for one
or two kills, so those settlements leave the payable amount
unspecified. GT keeps the original expiry during an active window
and counts wearer kills, including those with another weapon.

## Actum Est on St. Elmo's Engine

Weapons Named + Exotics E106 documents one stack per enemy hit
with St. Elmo's Engine. At 100 stacks, the next magazine load
emits a 100% Shock Ammo fill and consumes the stacks. GT caps the
armed counter at 100 until that load. Ordinary loads below the
threshold preserve the counter. The workbook leaves stack decay,
swap behavior and Shock duration unspecified.

## Big Game Hunter on The Bighorn

Weapons Named + Exotics E108 documents semi-automatic scoped shots
at 4.5 times Weapon Damage. Each headshot grants 6% Headshot Damage,
up to 25 stacks. Full stacks start a decay of ten stacks every four
seconds until zero. A headshot during decay delays the next tick.
The workbook gives no length for that delay. GT leaves the next
tick time unresolved until an observed decay event reestablishes
the documented cadence. The workbook supplies no separate unscoped
modifier.

## Unnerve on Strega

Weapons Named + Exotics E110 documents a mark on each enemy within
20 metres of an enemy killed with Strega. Marks cap at five per
target. A new mark starts a ten-second expiry for all marks on
that target. Strega hits amplify Weapon Damage by 15% per mark.
The workbook leaves refresh at cap and interaction with other
amplifiers unspecified. GT only changes the expiry when it adds
a mark.

### Agitator — Perturb

`Weapons Named + Exotics!E114` specifies 50% less Threat when shooting while Agitator is holstered. Swapping back after at least 10 seconds holstered grants +25% Rate of Fire, +30% Weapon Damage and double Threat when shooting for 20 seconds. Swapping away ends the active bonuses immediately. The encounter tracks the holster interval from an observed swap. Initial holster duration and combination with other Threat modifiers are unspecified.

### Bullet King — Bullet Hell

The [current workbook export](https://docs.google.com/spreadsheets/d/1nrPBmOrtpkEW1j5fbcRT7L-AXgsGOqMqxXoVtopsiGM/edit?gid=1380412817) matches the retained snapshot for the relevant cells. The workspace migration ledger labels this link as an earlier reference. Its other link opens the first Division workbook, which lacks the cited sheets.

`Weapons Named + Exotics!E116` gives reload-free firing and reserve replenishment for the owner and all allies after every 100 bullets that hit enemies. `J116` specifies 100 rounds for Bullet King itself and explicitly says the weapon can run out of ammunition, resolving the apparent infinite-ammo claim in the quoted flavour text. `Weapons!E97` records `100*` and `P97` explains that 100 is the internal magazine size used for such purposes as magazine bonuses. That internal value remains in the source record. It does not impose a reload after 100 shots.

The verified-owner service resolves the encounter for the equipped, reloaded weapon. Its reload bypass applies to that weapon instance. The Bullet Hell shot event counts qualifying enemy hits and emits a reserve-replenishment event on each 100th hit, restarting the encounter counter at zero after emission. Misses and other weapon instances do not contribute. A new encounter starts at zero. The event carries the 100-round amount for Bullet King and includes all allies. Ally amounts, other ammo types or reserve allocation, reserve caps and consumption, detailed target eligibility, counter behavior across swaps or combat breaks, and interactions with magazine bonuses or special ammunition remain unspecified.

`CIThatGameLaunchInventoryTest>>testBulletHellCombatEvents` generates, equips and reloads the item, checks ownership and equip eligibility, fires past the nominal magazine size, and verifies the first and repeated replenishment boundaries, ineligible shots and a fresh encounter. The existing shared catalog combat runner covers named and exotic gear talents. This exotic weapon mechanic is exercised through its service-backed combat test.

The next workbook entry to investigate is Big Alejandro's Cover Shooter, `Weapons Named + Exotics!E118`.

### Big Alejandro — Cover Shooter

The current workbook export agrees with the retained snapshot at `Weapons Named + Exotics!E118`. Each bullet fired by Big Alejandro while in cover adds 1% Weapon Damage up to 100%. The bonus lasts 15 seconds. A kill with Big Alejandro while in cover refreshes an active bonus, and reloading the weapon, swapping away, or exiting combat clears it. `Weapons!E105` retains the 200-round magazine, while `Weapons Named + Exotics!F118:G118` retain the factory-mod and basic-attribute source entries.

GT starts the window on the first qualifying bullet. Later qualifying bullets build the bonus for subsequent shots. An active bonus remains available to Big Alejandro outside cover until expiry or cancellation, since the workbook ties cover to stack gain and kill refresh. GT expires the bonus at the deadline before processing events at that timestamp. The workbook leaves same-bullet ordering and composition with other damage bonuses unspecified.

`CIThatGameLaunchInventoryTest>>testCoverShooterCombatEvents` generates, equips and reloads Big Alejandro via the service and checks shot and kill eligibility, the 99%, 100% and over-cap boundaries, exact expiry, kill refresh, cancellation and a fresh encounter. This exotic weapon rule is exercised through its service-backed combat test. The shared catalog runner covers gear talents.

Bluescreen's Disruptor Rounds at `E120` follows in workbook order. Compare the existing encounter behavior with the workbook before selecting the next gap.

### Bluescreen — Disruptor Rounds

The current workbook export agrees with the retained snapshot at `Weapons Named + Exotics!E120` and the related stat and detail cells. Bluescreen already resolves as `weapon.launch.bluescreen`, with the fixed `disruptorRounds` talent. The existing encounter covers enemy hits, the 50-stack cap, discharge on a non-shield Gadget deployment or a marked-enemy kill, and stack consumption. At 1–10 stacks it applies Pulse, at 11–25 it adds Disrupt, and at 26–50 it adds Disorient. At 50 the effect includes hostiles within 10 metres of marked targets. The statuses last five seconds.

A repeat hit now replaces that target's encounter mark. An expiry observation for a particular mark removes it only if it is still current, so a delayed expiry cannot remove its refresh. An explicit target-level removal still clears the current mark. The workbook gives five seconds for the discharged statuses and leaves the mark lifetime unspecified. GT accepts observed expiry without scheduling one. The existing discharge policy consumes stacks and keeps surviving marks until removal. Detailed hostile selection is supplied by the event caller.

`CIThatGameLaunchInventoryTest>>testBluescreenCombatEventsAfterReload` generates, equips and reloads the existing weapon, then checks source eligibility, mark refresh and observed expiry, stack boundaries and cap, shield and kill eligibility, range and status duration, discharge reset and a fresh encounter. Iron Lung's Ardent at `E122` follows in workbook order.

### Iron Lung — Ardent

The current workbook export matches the retained snapshot for `Weapons Named + Exotics!E122:F122`, the item name at `C123`, and `Weapons!E94:F94`. The existing `weapon.lmg.exotic.IronLung` catalog item already pins Ardent. Its standard magazine is 50 rounds, while the +35 factory magazine yields 85 fitted rounds. Using E122's 50% of standard magazine size, the heat capacity is 25 shot units.

Iron Lung shots build one heat unit even if they miss. GT checks heat at the start of the shot, so the shot that fills the meter enables ignition on later shots. A full-heat hit on an enemy emits Burn with no specified duration. Heat remains capped, and an observed idle cooling event lowers heat toward zero. Reloading or swapping away clears heat. The workbook leaves cooling rate, idle onset, Burn duration, Burn damage and interactions unspecified. GT takes the observed amount from the event caller and does not schedule cooling from elapsed time alone.

`CIThatGameLaunchInventoryTest>>testArdentCombatEventsAfterReload` generates, equips and reloads the existing item, then checks source eligibility, the 24/25-shot boundary, ignition and misses, observed cooling and reheating, reload and swap resets, and fresh encounter state. Pakhan's talent at `E124` follows in workbook order.

### Pakhan

The current workbook export agrees with the retained snapshot at `Weapons Named + Exotics!E124:F124` and `Weapons!E104:F104`. The existing `weapon.lmg.exotic.Pakhan` catalog entry pins its named talent. E124 adds 75% of base magazine size per kill with Pakhan to its next magazine, up to four stacks. The base is 40 rounds, so each stack adds 30. The fixed magazine contributes 20 rounds, giving a normal fitted capacity of 60 and next-load capacities of 90, 120, 150 and 180 for one through four stacks.

GT consumes pending stacks when the owning weapon loads its next magazine. The returned capacity applies to that load, and a subsequent load without new qualifying kills returns to the normal fitted capacity. The workbook leaves ammunition reserves, whether a swap or combat exit clears pending stacks, and interactions with other temporary magazine effects unspecified.

`CIThatGameLaunchInventoryTest>>testPakhanCombatEventsAfterReload` generates, equips and reloads the item through the service, then verifies kill and load eligibility, each capacity, the cap, consumption, and a fresh encounter. Pestilence's Plague of the Outcasts at `E126` follows in workbook order.

### Pestilence — Plague of the Outcasts

The current workbook export agrees with the retained snapshot at `Weapons Named + Exotics!E126:F126`, `J126` and the linked stat row. Pestilence already exists as `weapon.lmg.exotic.Pestilence` with a fixed talent. E126 applies a debuff dealing 100% Weapon Damage over 10 seconds per hit, up to 50 stacks per target. The stacks transfer when that target dies and an eligible enemy is within 25 metres. J126 identifies this as a debuff outside Eclipse Protocol's status spreading, while confirming that a death caused by Eclipse Protocol still triggers the ordinary death transfer.

GT records each accepted hit's supplied Weapon Damage and independent expiry. The encounter exposes total damage per stack and the active damage rate without selecting a damage tick interval. Death removes the source debuff and transfers unexpired stacks to the supplied eligible recipient, preserving their original damage and expiry. When a recipient already has stacks, its existing stacks take priority and transferred stacks fill the remaining room in application order. Hits at cap preserve the existing stacks. E126 gives no recipient ranking, at-cap replacement rule, refresh or transfer-duration rule, or detailed Weapon Damage composition. The caller supplies the enemy and applicable Weapon Damage.

`CIThatGameLaunchInventoryTest>>testPestilenceCombatEventsAfterReload` verifies the existing weapon through generation, equip and service reload. The combat trace covers source eligibility, damage and expiry, independent targets, the 50-stack cap, death transfer at and beyond 25 metres, an occupied recipient, missing recipients and a fresh encounter.

Backfire’s Payment in Kind at `E128` follows in workbook order.

### Backfire — Payment in Kind

The current workbook export agrees with the retained snapshot at `Weapons Named + Exotics!E128:F128`, `J128` and `Weapons!E155:F155`. The existing `weapon.smg.exotic.Backfire` catalog entry already pins Payment in Kind. E128 gives +2% Critical Hit Damage for 10 seconds per stack earned by dealing damage to an enemy, up to 100 stacks. On reload it specifies a 10-second self-bleed with 0.5% armor damage per stack. J128 explicitly exempts reloads caused by NinjaBike Messenger Kneepads. That resolves the general reload wording for Parkour! events.

GT tracks expiry per stack, preserves existing stacks at cap, and reads the current count on reload without spending it. A normal Backfire reload snapshots the damage fraction for the self-bleed. At zero stacks there is no application. The event caller identifies a Parkour! reload, which suppresses the bleed. This migration does not implement the kneepads' Parkour! activation. E128 and J128 leave shared refresh, cap replacement, swap behavior, bleed tick cadence, the detailed armor basis, resistance and overlapping bleeds unspecified.

`CIThatGameLaunchInventoryTest>>testBackfireCombatEventsAfterReload` generates, equips and reloads Backfire through the service, then verifies damage and reload eligibility, independent expiry, the 100-stack cap, self-bleed magnitude and duration, the Parkour! exception, and a fresh encounter. The Chatterbox's Incessant Chatter at `E130` follows in workbook order and already has encounter code to compare with the workbook.

### The Chatterbox — Incessant Chatter

The current workbook export agrees with the retained snapshot at `Weapons Named + Exotics!E130:F130`, `J130` and `Weapons!E151:F151`. Live GT already resolves The Chatterbox as `weapon.launch.chatterbox` with the fixed `incessantChatter` talent. On reload, the encounter counts enemies within 15 metres, including the boundary, grants +25% Rate of Fire per enemy up to five stacks, and clears the bonus when that magazine ends. The factory +10 rounds give a 60-round fitted magazine. A qualifying kill refills up to 30 rounds, limited by available space, while leaving the current magazine's Rate of Fire bonus active. The workbook does not specify rounding for odd fitted capacities or reserve accounting.

`CIThatGameLaunchInventoryTest>>testChatterboxReloadAndRefillUseEffectiveMagazine` now generates and equips the weapon, restarts the service, and drives the existing encounter. It verifies weapon eligibility, the range boundary and five-stack cap, refills at multiple remaining-round values, the magazine-end reset and recalculation on a new reload. No gameplay rule change was needed.

Lady Death's Breathe Free at `E132` follows in workbook order.

### Lady Death — Breathe Free

The current workbook export agrees with the retained snapshot at `Weapons Named + Exotics!E132:F132`, `J132` and `Weapons!E117`. The existing `weapon.smg.exotic.LadyDeath` catalog entry pins Breathe Free. While moving it gains four stacks per second, or eight while sprinting, up to the effective magazine size. The fitted item has a 32-round magazine. Each round fired spends one available stack and applies a 1.75 damage multiplier. A kill with Lady Death gives +20% Movement Speed for 10 seconds.

GT accrues progress between observed movement-state events and exposes whole, spendable stacks. A shot spends its stack on firing regardless of whether it hits. Each qualifying kill refreshes the single speed bonus. The workbook leaves subsecond accrual and refresh details, reload or swap behavior, and composition with other modifiers unspecified.

`CIThatGameLaunchInventoryTest>>testLadyDeathCombatEventsAfterReload` generates, equips and reloads the existing weapon, then verifies stationary, walking and sprinting intervals, stack eligibility and the magazine cap, shot consumption, and kill eligibility, refresh and exact expiry. Ouroboros's Rule Them All at `E134` follows in workbook order.

### Ouroboros — Rule Them All

The current workbook export agrees with the retained snapshot at `Weapons Named + Exotics!E134:F134`, `J134` and `Weapons!E132`. The existing `weapon.smg.exotic.Ouroboros` catalog entry pins Rule Them All. In combat, a Status Effect applied to the owner charges half the next magazine with the same status. The fitted magazine holds 50 rounds, giving 25 charged rounds.

GT captures the first eligible status until the next load and spends the charged rounds first. Each charged shot spends a round, including a miss. It emits the copied status on a target only during combat. A load replaces remaining charges and consumes the pending status. A load outside combat consumes the pending status without charging the magazine. The workbook leaves status priority, charged-round order, status duration and strength, odd-magazine rounding, and effects of combat transitions without a load or shot unspecified. GT leaves the copied duration unspecified and returns no calculated charge count for a fractional half-magazine.

`CIThatGameLaunchInventoryTest>>testOuroborosCombatEventsAfterReload` generates, equips and reloads the existing weapon through the service. It checks status eligibility, the 25-round boundary, weapon and target eligibility, combat gates, load replacement and a fresh encounter.

### Underboss (PTS) — Gangland Hit

The current workbook export agrees with the retained snapshot at `Weapons Named + Exotics!C136:H136` and `Weapons!C147`. Underboss already exists as `weapon.smg.exotic.UnderbossPTS` with a fixed talent. The item remains identified as TU 28 PTS, and the sparse stat row stays intact.

E136 allows one mark per Underboss agent, transferred when that agent shoots a different enemy. Up to four distinct agents can mark the same enemy. Underboss amplifies damage to a marked enemy by 20%, plus five percentage points per mark from another agent. The encounter caller supplies agent identity and a combat-scoped shared mark collection. GT applies the mark before evaluating shot damage. If the new target is full, it retains the agent's old mark. A shot into a full target carrying four other agents' marks receives +40% under the documented per-other-mark formula. E136 does not specify first-shot ordering, blocked-transfer behavior, mark lifetime, removal on death or combat exit, or composition with other amplifiers.

`CIThatGameLaunchInventoryTest>>testUnderbossGanglandHitAfterReload` generates and equips five Underbosses for separate owners, then restarts the inventory service and resolves all five encounters against shared marks. It verifies source and target eligibility, duplicate hits, amplification from other agents, transfer, the four-mark cap, and a fresh shared encounter. Oxpecker's Symbiosis at `E138` follows in workbook order.

### Oxpecker — Symbiosis

The current workbook export agrees with the retained snapshot at `Weapons Named + Exotics!E138:F138`, `J138` and `Weapons!E135:F135`. The existing `weapon.smg.exotic.Oxpecker` catalog entry pins Symbiosis. E138 specifies a loss of 10% Shield Health per deployed second and Shield repair equal to 25% of the damage Oxpecker deals.

The encounter returns a drain fraction for an observed deployed interval and a repair amount for damage dealt by the owning Oxpecker with the Shield deployed. For example, 2.5 deployed seconds request 25% drain, and 200 damage requests 50 repair. The Shield health basis, update cadence, clamping, break and redeploy behavior, and interaction with other repair sources remain unspecified. The weapon encounter leaves Shield health settlement to the caller.

`CIThatGameLaunchInventoryTest>>testOxpeckerSymbiosisAfterReload` generates, equips and reloads the existing item through the inventory service. It verifies fractional elapsed time, proportional repair, zero values, weapon and Shield eligibility, and invalid input. Lullaby and Sweet Dreams share Sandman in the following workbook entries.

### Lullaby and Sweet Dreams — Sandman

The current workbook export matches the retained snapshot. `Weapons Named + Exotics!E140` and `E142` give the same Sandman effect: melee attacks instantly defeat non-elite enemies, on a 15-second cooldown. Their existing catalog entries retain their respective talent IDs and source references and now resolve to one shared encounter rule.

A qualifying melee hit triggers the effect and starts the cooldown. Elite enemies, misses and other weapons leave it available. The next qualifying hit can trigger at the exact 15-second boundary. GT stores the cooldown in the temporary weapon encounter. The workbook leaves cooldown sharing between variants, behavior across swaps or combat exit, and detailed enemy tier mapping unspecified. The event caller supplies the enemy's elite classification and applies the outcome.

`CIThatGameLaunchInventoryTest>>testSandmanCombatEventsAfterReload` generates, equips and reloads both variants through the service, then checks source and target eligibility, cooldown boundaries and fresh encounters. Overlord's Capitulate at `E144` follows in workbook order.

### Overlord — Capitulate

The current workbook export agrees with the retained snapshot at `Weapons Named + Exotics!E144:F144`, `J144` and `Weapons!E168`. The existing `weapon.shotgun.exotic.Overlord` item pins Capitulate. Each pellet that hits an enemy applies a 4% Movement Speed reduction for five seconds, and a subsequent hit reapplies the stacks.

GT tracks the effect independently for each target. A later hit replaces the target's pellet count with the new hit count and restarts the five-second window. A miss or hit from another weapon leaves the current effect intact. The workbook leaves caps, stacking across shooters, and composition with other Movement Speed effects unspecified.

`CIThatGameLaunchInventoryTest>>testCapitulateCombatEventsAfterReload` generates, equips and reloads Overlord through the service, then verifies the reduction per pellet, reapplication, independent targets, eligibility and exact expiry. The Sheriff's Autentico at `E146` follows in workbook order and is described as built into its base stats.

### The Sheriff — Autentico

The current workbook export matches the retained snapshot at `Weapons Named + Exotics!E146` and `Weapons!H192`. E146 lists +35 Weapon Damage, +100% Accuracy and no damage drop-off as built-in properties. The existing `weapon.workbook.theSheriff` definition retains 526,412 base damage, records the built-in annotations with E146 provenance, and explicitly disables damage falloff. E146 prints “+35” without a unit. GT's existing intrinsic annotation is 0.35 as a fraction. The base damage remains the workbook value, and the annotation does not add a second damage bonus.

`CIThatGameLaunchInventoryTest>>testSheriffAutenticoUsesBuiltInBonusesAndNoDamageFalloff` now generates, equips and reloads the item through the inventory service, then verifies its intrinsic and rolled values, base damage, no-falloff policy and absence of a triggered talent. Verification covers the falloff policy in GT's catalog and restored inventory. Simulated shots at range remain untested.

Scorpio's Septic Shock at `E148` follows in workbook order and already has an encounter rule to compare with the editor's note.

### Scorpio — Septic Shock

The current workbook export matches the retained snapshot for `Weapons Named + Exotics!E148:F148`, `J148` and the linked Scorpio stat row. The existing `weapon.launch.scorpio` entry pins `septicShock`. GT already tracks ten-second venom stacks independently by target, triggers Poison at two, Disorient at four and Shock at six, and caps venom at nine. E148's main text puts the 20% damage-taken debuff at nine. The editor's note specifies that it starts at eight and refreshes at nine. The existing encounter follows that correction.

The hit outcome carries pellet-hit fraction, the statuses triggered and the damage-taken debuff start or refresh signal. Exact base durations and conversion from pellet-hit percentage to seconds remain unspecified. The event caller supplies venom gained on a hit. The workload verifies the encounter signals; damage settlement and status timers remain with their caller.

`CIThatGameLaunchInventoryTest>>testScorpioVenomThresholdsAndStackNineRefresh` now generates, equips and reloads Scorpio through the service. It checks source eligibility, each threshold and its neighboring stack, pellet-hit fraction, the cap, independent targets and exact stack expiry. Ruthless and Merciless share Binary Trigger at `E150` and `E152`, next in workbook order.

### Ruthless and Merciless — Binary Trigger

The current workbook export agrees with the retained snapshot at `Weapons Named + Exotics!E150` and `E152`, including both variants' related notes and factory entries. The existing Ruthless and Merciless definitions and fixed talent IDs now resolve to one shared rule. Binary Trigger fires a round on pull and on release. A pair hitting the same enemy earns one stack. Once seven stacks are ready, the next enemy hit spends them and emits the direct hit and the seven-metre explosion.

GT interprets the workbook's direct-hit “500% amplified damage” as +500%, giving a 6× direct-hit multiplier. The separately worded explosion “500% weapon damage” is 5× Weapon Damage. The hit that earns the seventh stack arms the next hit. Misses preserve the armed stacks, and a pair that spends stacks cannot also earn one. GT ignores duplicate pull events and releases with no matching pull. The workbook leaves explosion target selection, composition with other damage modifiers, and stack behavior across swaps or reloads unspecified. The encounter returns the shot and explosion parameters for the caller to resolve.

`CIThatGameLaunchInventoryTest>>testBinaryTriggerCombatEventsAfterReload` generates, equips and reloads both rifles through the service. It verifies trigger edges, misses and mismatched targets, the seven-stack boundary, detonation on either edge, stack consumption and fresh encounter state. Diamondback's Agonizing Bite at `E154` follows in workbook order.

### Diamondback — Agonizing Bite

The current workbook export matches the retained snapshot at `Weapons Named + Exotics!E154:F154`, `J154` and `C155`. The existing `weapon.rifle.exotic.Diamondback` entry pins Agonizing Bite. It selects a random enemy within 20 metres, with the nearest enemy as a fallback when none are in range. Hitting the marked target consumes the mark, guarantees a critical hit, and amplifies that shot by 20%. The next five seconds of shots have guaranteed critical hits. Mark selection runs again after the window and whenever the weapon reloads.

The encounter caller supplies current eligible enemy distances and a chooser for random selection. The GT test uses deterministic choices. Empty candidates yield no mark. Reloads can select a mark during the critical window and preserve its remaining time. The workbook leaves distance ties, exclusion of a previously marked target, death or swap handling, and composition with other damage modifiers unspecified. GT selects again through an explicit observation with the current candidates.

`CIThatGameLaunchInventoryTest>>testDiamondbackCombatEventsAfterReload` verifies the generated, equipped and reloaded weapon, including the 20-metre boundary, nearest fallback, eligibility, mark consumption, the exact critical window, selection on reload, and fresh encounter state. Doctor Home's talent at `E156` follows in workbook order and already has an encounter rule to reconcile.

### Doctor Home — Doctor Home

The current workbook export matches the retained snapshot for `Weapons Named + Exotics!E156:F156`, `J156` and `C157`. The existing `weapon.launch.doctorHome` entry pins the Doctor Home talent. Its encounter marks enemies shot with the weapon for five seconds. A marked target's death during that interval consumes its mark and returns a party armor-repair pickup for 10%, with no bonus armor. E156 leaves repeated-hit refresh, pickup lifetime and the detailed armor basis unspecified. The encounter returns the pickup for the caller to apply to the party.

`CIThatGameLaunchInventoryTest>>testDoctorHomeMarksExpireAndNemesisKeepsItsDocumentedBounds` now generates, equips and reloads Doctor Home through the service. It verifies source and target eligibility, one pickup per mark, the 10% fraction, the no-bonus-armor flag, exact mark expiry, and a fresh encounter. Bittersweet's Transfusion at `E158` follows in workbook order.

### Bittersweet — Transfusion

The current workbook export matches the retained snapshot at `Weapons Named + Exotics!E158:F158`. The existing Bittersweet pins Transfusion. Headshots grant up to eight stacks. An ally or Gadget hit requests repair equal to 50% of the shot's damage per stack. An ally also receives Bonus Armor equal to twice the supplied Gadget Repair bonus per stack for ten seconds. At eight stacks, qualifying repair opens an eight-second guaranteed-headshot window.

GT retains stacks on repair, refreshes the headshot window on qualifying repair at cap, and treats a positive repair request as the trigger. The workbook leaves stack consumption or expiry, armor basis and caps, overheal handling, and swap behavior unspecified. The caller supplies shot damage and the Gadget Repair bonus and settles the requested repair and armor.

`CIThatGameLaunchInventoryTest>>testTransfusionCombatEventsAfterReload` verifies the generated, equipped and reloaded weapon, including ally and Gadget eligibility, the stack cap, repair scaling, ally-only Bonus Armor and exact headshot-window expiry. The Ravenous's Geri and Freki at `E159` follows in workbook order.

### The Ravenous — Geri and Freki

The current workbook export matches the retained snapshot at `Weapons Named + Exotics!E159:F159`, `J159` and `C160`. The trigger fires both barrels. Right-shoulder hits add offensive primers and left-shoulder hits add defensive primers. A hit detonates all opposite-shoulder primers on that target. Each offensive primer deals 100% Weapon Damage. Each defensive primer grants 4% Bonus Armor and 10% amplified damage to armor plates for five seconds. J159 identifies plates such as those on warhounds and tanks.

GT takes two barrel outcomes per trigger and tracks primers independently by target. A hit detonates existing opposite primers and then adds its own. GT treats ten stacks as the threshold for doubled effectiveness, including counts above ten. E159 leaves the cap, primer expiry, swap and reload behavior, and composition with other armor and damage effects unspecified. The encounter emits the damage or timed defensive bonuses for the caller to settle, including armor-plate eligibility.

`CIThatGameLaunchInventoryTest>>testRavenousCombatEventsAfterReload` verifies the generated, equipped and reloaded weapon, including two-barrel hits and misses, independent targets, both detonation directions, doubling at and above ten, and fresh encounter state. Vindicator's Ortiz Assault Interface at `E161` follows in workbook order.

### Vindicator — Ortiz Assault Interface

The current workbook export matches the retained snapshot at `Weapons Named + Exotics!E161:F161` and the associated notes. The existing Vindicator pins Ortiz Assault Interface. While scoped, the weapon highlights a random body section for each enemy. Hitting that highlighted section amplifies damage by 60%.

GT accepts eligible enemy sections and an injected chooser from the encounter caller. It keeps one choice per enemy while scoped and clears the choices on an observed scope exit. The workbook leaves the refresh cadence, eligible body-section taxonomy and composition with other amplifiers unspecified. The encounter returns the multiplier for the caller to apply.

`CIThatGameLaunchInventoryTest>>testVindicatorCombatEventsAfterReload` generates, equips and reloads Vindicator, then verifies scoped eligibility, deterministic choices on two enemies, matching and nonmatching hits, scope exit and a new encounter. Sacrum Imperium's The Trap at `E163` follows in workbook order.

### Sacrum Imperium — The Trap

The current workbook export matches the retained snapshot at `Weapons Named + Exotics!E163:F163`, `J163` and `C164`. The existing Sacrum Imperium pins The Trap. The encounter tags an eligible enemy after one second in the scoped crosshair, up to ten targets. An owner headshot kill on a tagged enemy applies Burn and the mode-specific Movement Speed effect to other tagged enemies for ten seconds. GT reads the workbook's wording as 50% remaining speed in PvE and 20% in PvP. The cooldown is 30 seconds, and subsequent owner headshot kills shorten it by ten seconds.

The caller supplies uninterrupted crosshair time and reports owner kills. GT removes defeated targets, keeps living tags during cooldown, and treats a headshot kill that finishes the cooldown as the shortening event. The next eligible kill can trigger at that timestamp. E163 leaves tag lifetime, whether a proc clears surviving tags, Burn damage and composition with other movement effects unspecified.

`CIThatGameLaunchInventoryTest>>testSacrumImperiumCombatEventsAfterReload` generates, equips and reloads the weapon, then verifies the scoped dwell and cap, kill eligibility, surviving recipients, both mode values, Burn duration, cooldown reduction and fresh encounter state. Dread Edict's Full Stop at `E165` follows in workbook order.

### Dread Edict — Full Stop

The current workbook export matches the retained snapshot at `Weapons Named + Exotics!E165:F165`, `J165` and `C166`. Dread Edict gains one stack per enemy hit or two per headshot, up to 20. Each stack adds 2% Weapon Damage and 5% Headshot Damage. A reload clears the stacks and grants temporary armor equal to 5% of maximum armor per stack removed. GT applies one ten-second duration to the resulting total. A qualifying headshot kill fills the fitted magazine without spending stacks or producing reload armor.

The encounter returns the number of rounds needed to refill and the fraction and duration of temporary armor from a reload. E165 leaves reserve accounting, armor stacking and limits, and swap behavior unspecified. The caller reports the hits and settles the returned effects.

`CIThatGameLaunchInventoryTest>>testFullStopCombatEventsAfterReload` verifies the generated, equipped and reloaded weapon, including hit and kill eligibility, both damage bonuses, the cap, refill without stack consumption, reload conversion and a fresh encounter. Nemesis's Electromagnetic Accelerator at `E167` follows in workbook order.

### Nemesis — Electromagnetic Accelerator

The current workbook export matches the retained snapshot at `Weapons Named + Exotics!E167:F167`, `J167` and `C168`. E167 gives a 0–100% Weapon Damage range based on the time the trigger is held before release. The existing `weapon.launch.nemesis` entry pins Electromagnetic Accelerator. The encounter accepts a resolved damage fraction within those bounds. Hold time to reach full charge and the time-to-damage curve remain unspecified.

`CIThatGameLaunchInventoryTest>>testDoctorHomeMarksExpireAndNemesisKeepsItsDocumentedBounds` now generates, equips and reloads Nemesis through the inventory service. It verifies both inclusive endpoints, an intermediate value, rejection outside the bounds, and eligibility. Shroud's High Priority Target at `E169` follows in workbook order.

### Shroud — High Priority Target

The current workbook export matches the retained snapshot at `Weapons Named + Exotics!E169:F169` and `J169`. The existing Shroud pins High Priority Target. E169 lists Tier 1 and Tier 2 roles explicitly and puts other hostile enemies and Gadget proxies in Tier 3. J169 confirms that Tier 1 ranks highest. GT applies +125% Weapon Damage amplification to every target tied at the highest tier among the hostiles currently in combat.

The E169 editor's note explicitly includes the Headhunter bonus in the 2.25× amplification. The linked [Headhunter guide](https://docs.google.com/document/d/1EvwDhb9A70ZsCyK1gLYWFg3OFX_-VAT76Eu23Doav9Y/edit) discusses analogous tier-based amplification under Overdogs. E169 supplies the weapon-specific rule. The encounter applies 2.25× once to the supplied shot damage plus Headhunter bonus. Hostile membership, role classification and upstream Headhunter calculation come from the caller. Composition with other amplifiers remains unspecified.

`CIThatGameLaunchInventoryTest>>testShroudCombatEventsAfterReload` generates, equips and reloads Shroud through the inventory service. It checks all three tier levels, ties, promotion as higher tiers leave combat, absent targets, weapon eligibility and the combined Headhunter example. Mantis's In Plain Sight at `E171` follows in workbook order.

### Mantis — In Plain Sight

The current workbook export agrees with the retained snapshot at `Weapons Named + Exotics!E171:F171`, `J171` and `C172`. The existing Mantis pins In Plain Sight. J171 identifies orange for an enemy who is targeting someone else or otherwise has no focus on the owner, and red for one targeting the owner. E171 grants 50% amplified headshot or weakpoint shot damage against enemies who are not targeting the owner. The E171 editor's note and [linked Headhunter guide](https://docs.google.com/document/d/1EvwDhb9A70ZsCyK1gLYWFg3OFX_-VAT76Eu23Doav9Y/edit) support leaving the supplied Headhunter component outside the 1.5× multiplier.

A Mantis headshot kill returns a reset for a running Decoy cooldown. If the Decoy is active, the encounter holds one pending reset and consumes it when the next positive Decoy cooldown starts. Repeated kills during that deployment keep one pending reset. A kill with the Decoy already ready leaves it ready. The caller supplies targeting and Decoy state and applies the returned Decoy cooldown. Reset persistence across swaps or combat exit and composition with other cooldown effects remain unspecified.

`CIThatGameLaunchInventoryTest>>testMantisCombatEventsAfterReload` generates, equips and reloads Mantis, then verifies both scope indicators, precision hit eligibility, the Headhunter calculation, immediate and deferred resets, and one-time consumption. Liberty's Liberty or Death at `E173` follows in workbook order.

### Liberty — Liberty or Death

The current workbook export agrees with the retained snapshot at `Weapons Named + Exotics!E173:F173`, `J173` and `C174`. The existing `weapon.launch.liberty` entry pins Liberty or Death. The encounter grants 2% Weapon Damage per reported hit, up to 30 stacks, and a Liberty headshot consumes all stacks for 3% Shield repair per stack. At cap those values are +60% Weapon Damage and 90% requested Shield repair.

The encounter exposes separate hit and headshot-consumption events. The caller settles Shield repair. The workbook leaves the health basis, clamping, and whether the consuming headshot first earns a stack unspecified.

`CIThatGameLaunchInventoryTest>>testCapacitorAndLibertyHitStacksUseWorkbookParameters` now generates, equips and reloads Liberty, then checks source eligibility, the per-stack effects, the 29/30/31-hit boundary, full consumption, and fresh encounter state. Whiplash's Faster than Reloading at `E175` follows in workbook order.

### Whiplash — Faster than Reloading

The current workbook export matches the retained snapshot at `Weapons Named + Exotics!E175:F175` and `C175`. The existing Whiplash entry pins Faster than Reloading. Five seconds holstered reloads and primes it. Drawing a primed Whiplash requests primary and secondary reloads and gives Whiplash +20% Rate of Fire and +50% Weapon Damage. An empty magazine, reload or swap away ends both bonuses.

GT measures the interval from an observed swap away. A time observation can report the holstered reload once. Drawing at or after the threshold also returns any still-unreported sidearm reload. The encounter reports the affected weapon roles and bonuses. The caller applies the reloads to the loadout. E175 leaves initial holster duration, reserve accounting, and interactions with other reload effects unspecified.

`CIThatGameLaunchInventoryTest>>testWhiplashCombatEventsAfterReload` generates, equips and reloads the weapon, then checks the exact five-second boundary, one-time self-reload reporting, reload roles on draw, the bonuses and all three cancellation paths. Busy Little Bee at `E177` follows in workbook order.

### Busy Little Bee

The current workbook export matches the retained snapshot at `Weapons Named + Exotics!E177:F177`, `J177` and `C177`. The existing Busy Little Bee pins its namesake talent. E177's editor's note resolves the displayed Weapon Damage wording to shot amplification of 1 + 0.2 per stack, up to ten stacks. J177 specifies that another weapon change cancels the ten-second activation. The [Headhunter guide](https://docs.google.com/document/d/1EvwDhb9A70ZsCyK1gLYWFg3OFX_-VAT76Eu23Doav9Y/edit) places this talent among shot-only amplifiers, so GT adds the supplied Headhunter bonus separately.

An eligible hit adds one stack per distinct target in the pending batch. Swapping from Busy Little Bee to another weapon activates the amplifier for that weapon and starts a new batch. GT discards the active amplifier on a later weapon change or at exact expiry. The workbook leaves pending-stack expiry, target taxonomy and composition with other shot amplifiers unspecified.

`CIThatGameLaunchInventoryTest>>testBusyLittleBeeCombatEventsAfterReload` generates, equips and reloads Busy Little Bee, then verifies duplicate targets, the ten-stack cap, activation and weapon eligibility, Headhunter composition, swap cancellation and exact expiry. Regulus's Regicide at `E179` follows in workbook order.

### Regulus — Regicide

The current workbook export matches the retained snapshot at `Weapons Named + Exotics!E179:F179`, `J179` and `C180`. The existing Regulus pins Regicide. Its headshot kills emit a five-metre explosion centered on the defeated enemy, requesting 400% Weapon Damage and Bleed for eligible enemies in range. GT includes the exact five-metre boundary and excludes the defeated enemy from the surviving recipients.

The caller supplies nearby enemy distances and settles the explosion and Bleed. The workbook leaves Bleed duration and damage, detailed blast eligibility, and composition with other damage effects unspecified.

`CIThatGameLaunchInventoryTest>>testRegulusRegicideAfterReload` generates, equips and reloads Regulus, then verifies source and kill eligibility, explosion damage, the range boundary, Bleed recipients and the explosion with no nearby enemy. Restrained at `E181` follows in workbook order.

### Tempest — Restrained

The current workbook export agrees with the retained snapshot at `Weapons Named + Exotics!C181`, `E181:F181` and `J181`. The existing Tempest pins Restrained. E181 specifies fully automatic fire and +25% amplified damage for twenty seconds after the owner's Shield breaks.

GT exposes fully automatic mode on the Tempest shot profile and applies a 1.25× multiplier during the window after the caller reports the owner's Shield break. A subsequent break refreshes the window. The workbook leaves repeat-event stacking, weapon swap behavior, and composition with other damage amplifiers unspecified. Trigger scheduling and Shield-break detection remain with the caller.

`CIThatGameLaunchInventoryTest>>testTempestRestrainedAfterReload` generates, equips and reloads Tempest, then verifies its fire mode, eligible shot source, the immediate and exact expiry boundaries, refresh, and a fresh encounter. Mosquito Song at `E183` follows in workbook order.

### Mosquito — Mosquito Song

The current workbook export agrees with the retained snapshot at `Weapons Named + Exotics!C183`, `E183:F183` and `J183`. The existing Mosquito pins Mosquito Song. Hits add shared stacks per enemy. On the fifth stack, that enemy targets the last player to add a stack for five seconds. The editor's note specifies that the +25% damage amplifier applies to armor and armor plating.

GT expires each pending stack five seconds after its hit. Activation consumes the triggering stacks and clears pending stacks on other enemies. The resulting armor and plating multiplier uses the same five-second window as forced targeting. E183 leaves the precise decay schedule, the separate amplifier duration, repeat activation during an active window and interactions with other effects unspecified. The caller supplies agent identity and one shared combat state for the participating weapon encounters.

`CIThatGameLaunchInventoryTest>>testMosquitoSongAfterReload` generates, equips and reloads Mosquitos for two owners. It checks shared hits, exact stack expiry, the fifth-hit player, cross-target reset, armor, plating and health multipliers, and effect expiry.

### Weapons Named + Exotics full-sheet reconciliation

After Mosquito Song, a fresh workbook export matched the retained name, talent and notes cells. The live catalog resolved all 141 detail rows. The sweep inspected each linked definition's talent pool and tried the weapon and exotic encounter constructors per talent, then checked exceptions against the owning paths and existing audit. Constructor acceptance establishes a coverage screen. Individual rule branches require separate combat tests.

Before this change, 42 rows resolved to an exotic encounter and 84 more resolved to a weapon encounter. Two of the four remaining rows with fixed talents, Mechanical Animal and Scalpel, use the separate Future Perfection Gadget encounter. Rock n' Roll's Perfectly Extra is already included in its 30-round capacity. The fourth, Everlasting Gaze, had Perfect Perpetuation text and a fixed talent without a combat rule.

The eleven empty pools correspond to unique attributes or presentation. First Sight, Slingshot, Backup Boomstick, The Mop, Oh Carol, TDI Kard Custom and The Sheriff have the modeled values or policies recorded above. Lexington, Handbasket and The Harvest use their linked weapon-stat rows. Bellringer's Christmas music at E32 and Oh Carol's Twinkling Lights at E77 remain presentation text. E77 supplies no additional quantified combat effect beyond the modeled 137% Headshot Damage. Audio and visual behavior remain outside this GT combat batch.

### Perpetuation and Perfect Perpetuation

`Weapon Talents!D16` gives 75% additional Status Effect Damage and Duration, with a 20-second standard cooldown and 16 seconds for Perfect. `Weapons Named + Exotics!E71` confirms the Perfect value on Everlasting Gaze. Both now use one weapon encounter rule. An eligible headshot starts the cooldown and reserves one bonus for the owner's next applied status. The status event consumes the bonus and returns the common fraction for both Damage and Duration. GT keeps a pending bonus until use and accepts a new headshot after the cooldown and consumption. The workbook leaves pending expiry, rearming while a bonus is pending, swap handling and interaction with other status modifiers unspecified.

`CIThatGameLaunchInventoryTest>>testPerpetuationCombatEventsAfterReload` generates, equips and reloads a standard roll and Everlasting Gaze. It verifies source eligibility, one-time status consumption, both cooldown boundaries and retention until use. The reference-link test also checks both cooldown values.

### Weapon Talents sheet reconciliation

The fresh Weapon Talents export matched all 282 text cells in the retained workbook. Live GT contains 67 scoped references across 50 distinct standard talent names. Every reference matched catalog definitions for both its standard and Perfect names after normalizing spelling variants such as Perfect and Perfectly. The sweep checked the named Perfect profiles as well as the base-weapon profiles and the separate Future Perfect Gadget path. Name and rule lookup provide a coverage screen. The existing combat tests and audit establish behavior at their documented boundaries.

The Sledgehammer mark already emitted a duration and armor multiplier, but the encounter lacked a timed lookup for incoming damage. D20's TU 22.2 note extends the effect to all damage sources, and E20 limits it to armor and armor plating. The shared rule now retains each target's mark, applies its multiplier to both layers regardless of attacker, and returns a neutral multiplier for health and at or after ten seconds. A new eligible grenade hit replaces that target's mark. Cross-weapon stacking and damage composition remain unspecified.

D20 lists 15% standard and 20% Perfect armor amplification with 20% and 30% Movement Speed reductions. The item-specific E53 and E69 rows give Lefty and Stage Left 40% amplification and a 10% Movement Speed reduction. GT preserves these named values and uses D20 for the shared timed lifetime and source scope. The audit retains both printed profiles.

`CIThatGameLaunchInventoryTest>>testPerfectSledgehammerCombatEventsForBothImportedWeapons` now generates, equips and reloads a standard roll along with Lefty and Stage Left. It verifies both profiles, grenade eligibility, armor and plating coverage, the neutral health multiplier, and exact ten-second expiry.

### Gear Talents sheet inventory and chest-rule batch

The current Gear Talents export matched all 241 text cells in the retained snapshot. Live GT resolves 46 source rows. A name, talent ID and generic encounter check exposed several gaps. Constructor acceptance screens rule registration. Separate paths must also be checked, including Armor Kit encounters for Energize and timed catalog-runner checks for Perfect Spark and Perfectly Wicked.

This batch implements Glass Cannon (D12), Spotter (D13) and Braced (D20), with one rule per standard and Perfect pair. Ordinary workbook brand chests can roll the standard talents. The Sacrifice, Closer and Vedmedytsya Vest retain their fixed Perfect talent IDs. F12, F13 and F20 supply the PvE values. Their K-column cells give distinct PvP profiles.

| Talent | PvE standard / Perfect | PvP standard / Perfect |
| --- | --- | --- |
| Glass Cannon | Damage dealt +25% / +30%, damage taken +50% / +60% | Damage dealt +20% / +25%, damage taken +40% / +50% |
| Spotter | Weapon and Gadget damage to pulsed enemies +15% / +20% | +10% / +15% |
| Braced | Weapon Handling in cover +45% / +50% | +42% / +58% |

`CIThatGameLaunchInventoryTest>>testPositionAndDamageGearTalentsAfterReload` generates six chests with deterministic rolls, equips the rows and reloads through the inventory service. It verifies both modes, both damage directions for Glass Cannon, pulse eligibility for Spotter and entering and leaving cover for Braced. The shared catalog runner now checks all three named chests.

The remaining constructor-screen candidates are D2–D6, D8–D10, D15–D19, D23, D25, D28–D32 and D34–D44. These need reconciliation with other live paths and the workbook's mode values before implementation. D6, D35 and D44 already have the alternate paths noted above and need variant-level comparison. This checkpoint does not certify combat coverage for the remaining rows.

### Explosive Delivery and Perfectly Explosive Delivery

The fresh export matches the retained snapshot at `Gear Talents!D2:F2`, `K2` and `Gear Named + Exotics!F45:G45`. The standard chest talent and Combustor's fixed Perfect talent share one encounter rule. F2 and the Combustor row give a 1.5-second delay after landing, five-metre radius, five-second repeats and 25–100% of concussion grenade damage in PvE. K2 gives 2.5 seconds, three metres, eight-second repeats and 20–80% in PvP. Both variants use the printed values within each mode.

The workbook says the explosions repeat and also says the effect occurs once per Gadget. GT interprets this as one repeating schedule per thrown deployment. The schedule stops when the deployment ends. Eligible variants are Remote Pulse, all Turrets, all Hives, Explosive, Cluster and Mender Seekers, Decoy and all Traps. The caller reports landing and deployment end and settles each returned pulse. The workbook states that damage scales with Utility and gives the bounds. The exact tier-to-damage mapping and detailed blast resolution remain unspecified.

`CIThatGameLaunchInventoryTest>>testExplosiveDeliveryAfterReload` verifies a generated standard chest and Combustor after equip and reload in both modes, including delay and repeat boundaries, radius and damage bounds, excluded Airburst and placed Gadgets, duplicate landing and deployment end. The shared runner includes Combustor. Kinetic Momentum at D3 is the next candidate.

### Kinetic Momentum and Perfect Kinetic Momentum

The fresh workbook export matches the retained snapshot at `Gear Talents!D3:F3` and `K3` and at the Impetus row in `Gear Named + Exotics!D46:G46` for the checked fields. F3 and the Impetus row agree on the PvE effect. An active or off-cooldown Gadget can earn stacks in combat. Each stack adds 1.5% total Gadget Damage and 2% total Gadget Repair. K3 gives 0.8% Damage and 2.5% Repair per stack in PvP. The cap is 15 stacks per Gadget for the standard talent and 18 for Perfect in both modes. Impetus retains its fixed Perfect talent. Ordinary workbook brand chests can roll the standard talent.

Both variants use one encounter rule. The caller supplies each stack opportunity and reports when a Gadget goes on cooldown. The cooldown clears that Gadget's stacks only. Leaving combat stops stack gain. GT retains existing stacks until their Gadget goes on cooldown. The workbook leaves stack cadence, combat-exit persistence and composition with other bonuses unspecified.

`CIThatGameLaunchInventoryTest>>testKineticMomentumAfterReload` generates and equips a standard chest and Impetus, reloads both through the inventory service and verifies combat eligibility, independent caps, both mode profiles, cooldown resets and renewed stacking. The shared catalog runner checks Impetus. Gunslinger at D4 is the next candidate.

### Gunslinger and Perfect Gunslinger

The linked balance workbook export matches the retained migration snapshot at `Gear Talents!D4:G4` and `K4` and `Gear Named + Exotics!D47:G47`. The other workbook linked in the migration guide opens a different sheet set and has no applicable Robin or Gunslinger row. F4 gives 23% standard and 30% Perfect total Weapon Damage for five seconds in PvE. G47 gives Robin 28% for five seconds. Both figures remain in the source references. With no dated evidence that supersedes the item-specific value, GT retains Robin's existing 28% PvE profile. K4 gives 15% standard and 20% Perfect in PvP for four seconds.

The standard talent can roll on ordinary workbook brand chests. Robin keeps its fixed Perfect talent and existing generation layout. One encounter rule starts the buff on an observed swap between distinct weapons. Swapping again during the buff clears it and suppresses reactivation for five seconds in PvE or four seconds in PvP. An event during suppression does not extend the timer. Both timers expire at their exact boundaries. The workbook leaves special weapon eligibility and composition with other damage bonuses unspecified.

`CIThatGameLaunchInventoryTest>>testGunslingerAfterReload` generates and equips a standard chest and Robin, reloads both through the service and drives swaps in both modes. It checks invalid swaps, activation, expiry, early loss, suppression and reactivation at the boundary. The shared catalog runner checks Robin.

### Focus and Perfect Focus

The Gear Talents row at D5 and the Pristine Example row at `Gear Named + Exotics!D43:G43` agree on Perfect Focus in PvE. F5 gives standard and Perfect damage bonuses of 5% and 6% per full second. K5 gives 7% and 10% in PvP. The standard cap is 50% and the Perfect cap is 60% in both modes. Ordinary workbook brand chests can roll Focus. Pristine Example retains its fixed Perfect talent and typed generation layout.

One encounter rule tracks continuous aim through a scope with at least 8× magnification. GT starts a fresh ramp on eligible aim, keeps its start time through repeated eligible observations, and clears it when aim or qualifying scope is lost. The workbook does not specify reset or retention after interruption. GT uses immediate reset and leaves interactions with other damage bonuses unspecified.

`CIThatGameLaunchInventoryTest>>testFocusAfterReload` generates, equips and reloads a standard chest and Pristine Example. It verifies both mode profiles, minimum magnification, the first full-second boundary, continued aim, caps, reset and reacquisition. The shared catalog runner checks Pristine Example.

### Energize and Perfect Energize

The linked balance workbook matches the retained migration snapshot. Energize appears at `Gear Talents!D44:F44`. D6 is Spark. `Gear Named + Exotics!F23:G23` confirms Axel's fixed Perfect Energize. A successful Armor Kit use grants +1 Utility for 15 seconds below Utility 6 and Overcharge at Utility 6. The standard cooldown is 60 seconds and Perfect is 30 seconds. K44 is blank. A PvP profile, Overcharge duration and behavior when the owner is already Overcharged remain unspecified.

GT already evaluated both variants through the shared `CIEnergizeRule`. Standard Energize now rolls on ordinary workbook brand backpacks, and the equipped gear encounter uses that same rule for both variants. The encounter tracks successful activation time and the documented Utility window. A blocked or unresolved trigger leaves the cooldown unchanged. The encounter reports Overcharge without assigning a duration.

`CIThatGameLaunchInventoryTest>>testEnergizeAfterReload` generates, equips and reloads a standard backpack and Axel. It drives Armor Kit events at Utility 5 and 6 and checks the Utility expiry, cooldown boundaries, Overcharge eligibility and unresolved repeat Overcharge. The existing shared runner check for Axel now also runs this reload test.

### Spark and Perfect Spark

The retained migration snapshot and linked balance workbook agree at `Gear Talents!D6:F6`, `K6` and the Door-Kicker’s Knock row at `Gear Named + Exotics!D37:G37`. F6 gives 15% total Weapon Damage for 15 seconds for standard and 18% for 20 seconds for Perfect. G37 confirms the Perfect PvE values. K6 gives 14% for eight seconds for standard and 18% for 12 seconds for Perfect in PvP.

Ordinary workbook brand chests can roll Spark. Door-Kicker’s Knock retains its fixed Perfect talent and typed generation layout. Both variants use one equipped encounter rule triggered by an owner Gadget damage event with an enemy identifier. The workbook leaves repeat hits during the buff and composition with other bonuses unspecified. GT keeps the current window on a repeat hit and accepts a new activation at expiry.

`CIThatGameLaunchInventoryTest>>testSparkAfterReload` generates, equips and reloads a standard chest and Door-Kicker’s Knock. It verifies both mode profiles, trigger eligibility, expiry, repeat-hit handling and clean encounter state. The shared runner now uses this encounter check for Spark in place of its single-activation simulation.

### Obliterate and Perfect Obliterate

The linked balance workbook and retained migration snapshot agree at `Gear Talents!D7:F7`, `K7` and `Gear Named + Exotics!D49:G49`. F7 gives +1% total Weapon Damage per critical hit for 10 seconds, with standard and Perfect PvE caps of 20 and 24 stacks. G49 confirms the 24-stack PvE cap for Equalizer. K7 retains the per-hit value and duration and sets PvP caps of 16 and 20.

Live GT already matches those values through one shared encounter rule. Standard Obliterate can roll on ordinary workbook brand chests, and Equalizer has fixed Perfect Obliterate. The existing rule expires stacks individually and discards hits at cap without refreshing existing stacks. The workbook leaves at-cap refresh and composition with other bonuses unspecified. This reconciliation adds verification without changing the rule.

`CIThatGameLaunchInventoryTest>>testObliterateAfterReload` generates, equips and reloads a standard chest and Equalizer. It verifies noncritical hits, the per-hit bonus, both mode caps, staggered expiry, hits at cap and restacking at the exact expiry boundary. Equalizer now uses this check in the shared catalog runner.

### Intimidate and Perfect Intimidate

The linked balance workbook matches the retained snapshot at `Gear Talents!D8:G8`, `K8` and Hunter-Killer's row at `Gear Named + Exotics!D29:G29`. F8, K8 and G29 call the effect total Weapon Damage. G8 explicitly corrects the classification and gives exponential examples. GT uses that correction in both modes and preserves the original source text. The multiplier is 1.04 per stack in PvE and 1.02 per stack in PvP. Standard and Perfect cap at nine and ten stacks in PvE, and nine and twelve in PvP. G29 agrees with the Perfect PvE values.

Ordinary workbook brand chests can roll Intimidate. Hunter-Killer retains its fixed Perfect talent and typed layout. Both use one encounter rule that gains three stacks per full second of continuous Bonus Armor and applies the multiplier to enemies at distances up to and including ten metres. Losing Bonus Armor clears all stacks. The caller reports Bonus Armor presence and enemy distance. The workbook leaves composition with other damage modifiers unspecified.

`CIThatGameLaunchInventoryTest>>testIntimidateAfterReload` generates, equips and reloads both variants. It verifies both modes, full-second accrual, the inclusive distance boundary, exponential scaling, caps, loss of Bonus Armor and fresh accrual after it returns. The shared catalog runner now checks Hunter-Killer.

### Headhunter and Perfect Headhunter

The linked balance workbook and retained snapshot agree at `Gear Talents!D9:G9`, `K9` and Chainkiller's row at `Gear Named + Exotics!D31:G31`. F9 gives the next weapon hit a bonus of 125% or 150% of the qualifying headshot killing blow for standard or Perfect within 30 seconds. K9 gives 30% or 50% within eight seconds in PvP. Both variants cap the added damage at 800% of weapon damage in PvE and 300% in PvP, raised to 1250% and 450% respectively when Headshot Damage is strictly above 150%. Chainkiller's named row confirms the Perfect PvE values. The guide linked from G9 also treats the capped bonus as separate from shot damage. [Understanding Headhunter](https://docs.google.com/document/d/1EvwDhb9A70ZsCyK1gLYWFg3OFX_-VAT76Eu23Doav9Y/edit)

Ordinary workbook brand chests can roll Headhunter. Chainkiller retains its fixed Perfect talent and typed layout. The shared encounter records the damage of a confirmed headshot kill and returns the capped bonus once, on the next weapon hit before expiry. The caller supplies the resolved killing blow and the weapon damage and Headshot Damage inputs for the consuming hit. When a hit is also a qualifying kill, the caller consumes the pending bonus before recording that kill. Cross-weapon input resolution, damage-layer composition and talent-specific interactions remain outside this rule. The encounter does not derive a separate modifier formula from the guide.

`CIThatGameLaunchInventoryTest>>testHeadhunterAfterReload` generates, equips and reloads both variants and verifies both modes, kill eligibility, single consumption, exact expiry, both caps, the strict threshold and rearming. The shared catalog runner now checks Chainkiller.

### Empathic Resolve and Perfect Empathic Resolve

The linked balance workbook and retained snapshot agree at `Gear Talents!D10:G10`, `K10` and `Gear Named + Exotics!D48:G48` plus L48. F10 gives a 20-second PvE duration. Benefactor's TU 28 entry gives its fixed Perfect talent 10 seconds. GT retains F10 for standard and the item-specific TU 28 value for Benefactor. Both sources agree on the Perfect PvE ranges. K10 gives seven seconds for both variants in PvP.

| Mode and variant | Ally bonus | Self bonus | Duration |
| --- | --- | --- | --- |
| PvE standard | 3–15% | 1–7% | 20 seconds |
| PvE Perfect on Benefactor | 3–20% | 1–15% | 10 seconds |
| PvP standard | 3–12% | 1–7% | 7 seconds |
| PvP Perfect on Benefactor | 3–15% | 1–10% | 7 seconds |

Ordinary workbook brand chests can roll Empathic Resolve. Benefactor retains its fixed Perfect talent and typed layout. Both use one encounter rule with independent timers for repaired recipients. The bonus bounds apply to total Weapon Damage and total Gadget Damage. GT interprets the low and high bounds as Utility 0 and 6, and returns the documented interval at Utility 1–5 because the workbook gives no per-tier mapping. Another eligible repair replaces the recipient's active window. Overcharge, stacking among different repairers and composition with other damage bonuses remain unspecified.

`CIThatGameLaunchInventoryTest>>testEmpathicResolveAfterReload` generates, equips and reloads both variants and verifies both modes, recipient eligibility, self and ally bounds, unresolved intermediate Utility, independent timers, expiry and a new activation. The shared catalog runner now checks Benefactor.

### Overwatch and Perfect Overwatch

The linked balance workbook and retained snapshot agree at `Gear Talents!D11:G11`, `K11` and `Gear Named + Exotics!D36:G36`. F11 gives standard and Perfect PvE thresholds of ten and eight seconds in cover and bonuses of 12% and 14%. Ferocious Calm's named row confirms the Perfect PvE profile. K11 gives PvP thresholds of eight and six seconds and bonuses of 14% and 18%. The bonus applies to the wearer and all allies' total Weapon Damage and Gadget Damage.

Live GT already matches these values. Ordinary workbook brand chests can roll standard Overwatch. Ferocious Calm retains its fixed Perfect talent. The shared rule requires continuous time in cover to activate, carries an active bonus through a cover-to-cover move and resets it on exposure. The workbook leaves stacking among multiple Overwatch wearers and interaction with other damage bonuses unspecified.

`CIThatGameLaunchInventoryTest>>testOverwatchAfterReload` generates, equips and reloads a standard chest and Ferocious Calm. It checks both mode profiles, moving before activation, the exact thresholds, persistence through movement and arrival in cover, and reset and reactivation after exposure. The shared catalog runner now uses this check for Ferocious Calm.

### Glass Cannon and Perfect Glass Cannon

The linked balance workbook and retained snapshot agree at `Gear Talents!D12:G12`, `K12` and `Gear Named + Exotics!D34:G34`. F12 gives standard and Perfect PvE amplification of 25% and 30% for all damage dealt, and 50% and 60% for all damage taken. G34 confirms the Perfect PvE profile for The Sacrifice. K12 gives 20% and 25% for damage dealt, and 40% and 50% for damage taken in PvP.

Live GT already matches both profiles through the same passive encounter rule. Standard Glass Cannon can roll on ordinary workbook brand chests. The Sacrifice carries its fixed Perfect talent. The rule returns independent dealt and taken multipliers. Modifier ordering and damage-source exceptions remain unspecified by these rows.

The existing `CIThatGameLaunchInventoryTest>>testPositionAndDamageGearTalentsAfterReload` generates and equips both variants, restarts the service, and checks both multipliers in both modes through the reloaded encounters. The shared catalog runner already uses this check for The Sacrifice. This pass required no Smalltalk changes.

### Spotter and Perfect Spotter

The linked balance workbook and retained snapshot agree at `Gear Talents!D13:G13`, `K13` and Closer's named gear row at `Gear Named + Exotics!D39:G39`. F13 gives standard and Perfect PvE amplification of 15% and 20% for total Weapon Damage and Gadget Damage against pulsed enemies. Closer's named entry confirms the Perfect PvE value. K13 gives 10% and 15% in PvP.

Live GT already matches these profiles through the shared Spotter encounter rule. Standard Spotter rolls on eligible workbook brand chests and Closer carries fixed Perfect Spotter. The existing `CIThatGameLaunchInventoryTest>>testPositionAndDamageGearTalentsAfterReload` generates, equips and reloads both variants and checks neutral and amplified results against unpulsed and pulsed targets in both modes. The shared catalog runner already uses this test for Closer. Pulse lifetime and composition with other amplifiers remain outside this rule.

### Unbreakable and Perfect Unbreakable

F14 gives standard and Perfect PvE armor repair of 95% and 100% on depletion with 60- and 55-second cooldowns. `Gear Named + Exotics!F35:G35` confirms the Perfect PvE profile on Zero F’s. Live GT already matches both PvE profiles and uses one depletion rule.

H14 gives PvP repair of 50% and 55% with 60- and 55-second cooldowns. K14 gives 30% and 50% with a shared 50-second cooldown. GT previously retained both cells and left PvP unresolved. Page 4 of Ubisoft's later TUY8S3.1 balance table gives 20% standard and 35% Perfect with a shared 30-second cooldown under New PvP Changes. GT now uses those values to resolve the conflict and retains both original workbook cells in the mode profiles. [Official PvP balance table](https://ubi.li/xhDwf)

`CIThatGameLaunchInventoryTest>>testUnbreakableAfterReload` generates, equips and reloads a standard chest and Zero F’s. It verifies each mode's repair fraction, immediate retrigger rejection, the boundary before and at cooldown expiry, and cooldown restart. The shared catalog runner now uses the reload check for Zero F’s. The rule takes an armor depletion event from the caller. Damage overflow and composition with other repair modifiers remain unspecified.

### Vanguard and Perfect Vanguard

The linked balance workbook and retained snapshot agree at `Gear Talents!D15:K15` and `Gear Named + Exotics!D32:G32`. F15 gives five seconds of Shield invulnerability and 20 seconds of Bonus Armor equal to 45% standard or 50% Perfect of the wearer's Armor, with a 25-second cooldown. Pointman's named row confirms the Perfect PvE values. H15 gives partial PvP armor values of 20% and 25%. GT retains that text and uses the full PvP profile in K15, which gives three seconds of Shield invulnerability and five seconds of Bonus Armor equal to 30% or 40% of the wearer's Armor, with a 30-second cooldown.

Ordinary workbook brand chests can roll Vanguard. Pointman retains its fixed Perfect talent and typed layout. Both use one equipped encounter rule. An accepted Shield deployment returns its invulnerability duration and the amount and duration of Bonus Armor for all allies other than the wearer. Other Gadgets and Shield deployments during cooldown cause no activation. The caller applies the effects to the deployed Shield and eligible allies. The workbook leaves recipient distances, composition with other Bonus Armor, and Shield replacement interactions unspecified.

`CIThatGameLaunchInventoryTest>>testVanguardAfterReload` generates, equips and reloads both variants and checks both modes, non-Shield rejection, effect magnitudes and durations, recipient scope and exact cooldown boundaries. The shared catalog runner now checks Pointman.

### Protected Reload and Perfect Protected Reload

The linked balance workbook and retained snapshot agree at `Gear Talents!D16:K16` and `Gear Named + Exotics!D44:G44`. F16 gives 20% and 40% self Bonus Armor while reloading for standard and Perfect. It gives a 0–18% ally range and three percentage points per Armor core for standard. F16 and Sleight's named row give a 0–30% Perfect ally range. F16's 18% scaling sentence applies to standard because applying it to Perfect would contradict both 30% entries. The Perfect PvE per-core progression remains unspecified.

H16 gives a partial PvP profile of 15% self and 0–12% ally, while K16 repeats the PvE values. GT preserves both cells and follows the New PvP Changes column in Ubisoft's later TUY8S3.1 balance table, page 4. The wearer receives 10% standard or 15% Perfect, and both variants give allies 0–12% based on the wearer's Armor cores. The update gives no per-core amounts. [Official PvP balance table](https://ubi.li/xhDwf)

Ordinary workbook brand chests can roll standard Protected Reload. Sleight retains its fixed Perfect talent and typed layout. The shared encounter uses each recipient's current reload state, so the wearer's reload is independent of an ally's. It calculates amounts from wearer Armor, interprets the documented endpoints at zero and six Armor cores, and returns the documented bounds for intermediate counts where the exact progression is unspecified. The caller applies the result while the recipient is reloading. Stacking with other effects, reload cancellation semantics beyond the reported reload state, and relative ally distance remain unspecified.

`CIThatGameLaunchInventoryTest>>testProtectedReloadAfterReload` generates, equips and reloads both variants, then checks both modes, self and ally eligibility, a non-ally, the end of a reload, the standard PvE step, and the exact or bounded ally values. The shared catalog runner now checks Sleight.

### Entrench and Perfect Entrench

The linked balance workbook and retained snapshot agree at `Gear Talents!D17:G17`, `K17` and `Gear Named + Exotics!D42:G42`. F17 gives PvE repairs of 20% standard and 30% Perfect below 30% Armor, with cooldowns of two and one seconds. Bober's item-specific row and Ubisoft's release notes both give Bober a two-second cooldown. GT preserves both sources and uses two seconds for Bober. K17 gives a strict threshold below 40% Armor, repairs of 20% and 40%, and cooldowns of three and five seconds in PvP. [Ubisoft First Rogue release notes](https://www.ubisoft.com/en-ca/game/the-division/the-division-2/news-updates/9XK0DbaxzntoNxXqC5ftY/year-6-season-1-first-rogue)

Ordinary workbook brand chests can roll Entrench, and Bober retains its fixed Perfect talent and typed layout. Both use one equipped encounter rule. An eligible headshot from cover returns the repair fraction and starts the cooldown. Exposed and cover-to-cover states, body hits, and Armor at or above the threshold do not trigger the rule. The caller reports current Armor and applies the repair. Composition with other repair effects remains unspecified.

`CIThatGameLaunchInventoryTest>>testEntrenchAfterReload` generates, equips and reloads both variants. It covers mode profiles, cover and headshot eligibility, the strict Armor threshold, exact cooldown expiry and cooldown restart. The shared catalog runner now checks Bober.

### Efficient and Perfectly Efficient

The linked balance workbook and retained snapshot agree at `Gear Talents!D18:K18` and `Gear Named + Exotics!D30:G30`. F18 gives standard and Perfect Armor Kit retention chances of 50% and 75%, a 100% increase to specialization Armor Kit bonuses, and ten seconds to arm. Everyday Carrier's row confirms the Perfect PvE values. H18 lists a partial 50% PvP increase. K18 gives the full PvP profiles: 35% and 50% retention, 30% and 40% increases to specialization Armor Kit bonuses, and 14 seconds to arm. GT preserves H18 and uses K18 for the mode profile.

Ordinary workbook brand chests can roll Efficient. Everyday Carrier retains its fixed Perfect talent and typed layout. The shared equipped encounter starts the arming timer on an equip event and clears it on unequip. An armed Armor Kit use compares a deterministic roll against the retention chance and returns the specialization bonus multiplier independently of kit retention. The caller applies the result to kit consumption and applicable specialization bonuses. The workbook does not specify another arming delay after use, scaling of nonnumeric effects, or stacking with other kit modifiers. GT keeps the talent armed until unequip.

`CIThatGameLaunchInventoryTest>>testEfficientAfterReload` generates, equips and reloads both variants and checks both modes, the exact arming and roll boundaries, specialization bonus multipliers, continued use while armed, and reset and rearming after unequip. The shared catalog runner now checks Everyday Carrier.

### Mad Bomber and Perfectly Mad Bomber

The linked balance workbook and retained snapshot agree at `Gear Talents!D19:G19`, `K19` and `Gear Named + Exotics!D41:G41`. F19 gives 50% and 75% grenade radius increases for standard and Perfect. Both grant 15% Bonus Armor while aiming a grenade, enable the in-game cooking state on hold-fire and refund a grenade that kills an enemy. Carpenter's row confirms the Perfect profile. K19 explicitly keeps both profiles unchanged in PvP.

Ordinary workbook brand chests can roll Mad Bomber. Carpenter retains its fixed Perfect talent and typed layout. Both use one equipped encounter rule. Aim effects apply only while aiming a grenade. The caller reports one resolution per owned grenade with its enemy kills considered together. GT returns one refund for a lethal grenade and zero otherwise. The caller applies the radius multiplier, aim effects and refund. Exact in-game fuse changes, inventory limits and composition with other grenade or Bonus Armor modifiers remain unspecified.

`CIThatGameLaunchInventoryTest>>testMadBomberAfterReload` generates, equips and reloads both variants. It checks both modes, radius, aiming eligibility, hold-fire and tap-fire behavior, aim exit, and lethal and nonlethal grenade resolutions. The shared catalog runner now checks Carpenter.

### Braced and Perfect Braced

The linked balance workbook and retained snapshot agree at `Gear Talents!D20:G20`, `K20` and `Gear Named + Exotics!D33:G33`. F20 gives 45% standard and 50% Perfect Weapon Handling in cover. Vedmedytsya Vest's named row confirms its 50% Perfect PvE value. K20 gives 42% standard and 58% Perfect in PvP.

Live GT already matches both mode profiles through one encounter rule. Standard Braced rolls on eligible workbook brand chests, and Vedmedytsya Vest carries fixed Perfect Braced. The rule returns the bonus during the in-cover state and a neutral result outside it. The workbook leaves interactions with other Weapon Handling modifiers unspecified.

The existing `CIThatGameLaunchInventoryTest>>testPositionAndDamageGearTalentsAfterReload` generates, equips and reloads a standard chest and Vedmedytsya Vest, then checks both modes before entering cover, in cover, and after leaving. The shared catalog runner already uses this test for the vest. This reconciliation required no Smalltalk changes.

### Skilled and Perfectly Skilled

The linked balance workbook and retained snapshot agree at `Gear Talents!D21:G21`, `K21` and `Gear Named + Exotics!D38:G38`. F21 gives a 25% standard and 30% Perfect chance for a Gadget kill to reset Gadget cooldowns. Caesar's Guard's named row confirms the Perfect PvE value. K21 gives 20% standard and 25% Perfect in PvP.

Live GT already matches both profiles through one rule. Standard Skilled rolls on eligible workbook brand chests and Caesar's Guard carries fixed Perfectly Skilled. A successful Gadget kill roll clears currently active cooldowns. If none are active, the existing GT rule keeps one reset for the next positive cooldown. Repeated successful rolls cannot bank multiple resets. The workbook rows leave banking and interactions with other cooldown changes unspecified.

`CIThatGameLaunchInventoryTest>>testSkilledAfterReload` generates, equips and reloads both variants, then checks both modes, the roll boundary, active resets, unchanged ready Gadgets and one-time consumption of a banked reset. The shared catalog runner now includes this check for Caesar's Guard. The gameplay rule needed no changes.

### Tag Team

The linked balance workbook and retained snapshot agree at `Gear Talents!D22:G22` and `K22`. F22 marks the last enemy damaged by a Gadget. Weapon damage to that enemy consumes the mark and subtracts six seconds from active Gadget cooldowns. The talent has a four-second cooldown. E22 explicitly shows no Perfect variant, and no named gear row assigns one. K22 explicitly leaves the standard talent unchanged in PvP.

Live GT already had the standard roll and shared mark and cooldown behavior in PvE. The missing documented PvP profile now reuses the PvE parameters. GT floors reductions at zero, retains the mark when no cooldown is active, and accepts a new mark when its four-second cooldown ends. The workbook leaves mark lifetime and interaction with other cooldown changes unspecified.

The extended `CIThatGameLaunchInventoryTest>>testTagTeamConsumesLatestMarkOnlyToReduceActiveCooldowns` generates, equips and reloads a standard chest and tests both modes. It verifies mark replacement, off-target hits, no-active-cooldown hits, mark consumption and clamped reductions, and the exact cooldown boundary. Tag Team has no named item for the named-gear combat coverage runner.

### Trauma and Perfect Trauma

The linked balance workbook and retained snapshot agree at `Gear Talents!D23:G23`, `K23` and `Gear Named + Exotics!D40:G40`. F23 assigns Blind to head hits and Bleed to chest hits, with 30-second standard and 20-second Perfect cooldowns for each. Cherished's named row confirms the Perfect PvE profile. K23 sets 35-second standard and 25-second Perfect cooldowns for each effect in PvP.

Ordinary workbook brand chests can roll Trauma. Cherished retains its fixed Perfect talent and typed layout. Both use one equipped encounter rule that returns a status application to the hit enemy. GT interprets the separate cooldown statements as independent timers for Blind and Bleed, shared across targets within the encounter. Other hit regions leave both timers alone. Status duration, Bleed damage and composition with other status effects remain unspecified.

`CIThatGameLaunchInventoryTest>>testTraumaAfterReload` generates, equips and reloads both variants and verifies both modes, region and target eligibility, independent cooldowns, exact expiry and restart, and status applications without inferred durations. The shared catalog runner now checks Cherished.

### Tamper Proof and Perfectly Tamper Proof

The linked balance workbook and retained snapshot agree at `Gear Talents!D24:K24` and `Gear Named + Exotics!D22:G22`. Standard rolls on eligible chests. I24 and Proxy's named row place the fixed Perfect talent on the backpack. F24 groups Decoy with the other eligible Gadgets. The item-specific row and Ubisoft's variant profiles identify Decoy as Perfect-only, and GT retains that distinction. Both variants support Hive, Turret and Remote Pulse.

Live GT already has a two-second arm time in both modes, a three-metre radius and 10- and 8-second per-deployment cooldowns in PvE, and a four-metre radius and 15- and 10-second cooldowns in PvP. H24 and K24 list conflicting PvP arm times of five and three seconds. The existing profile retains both and follows the revised Ubisoft values. Shock duration remains unspecified. [Ubisoft TUY8S3.2 PvP rebalance, page 5](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf#page=5)

The extended `CIThatGameLaunchInventoryTest>>testTamperProofArmsAndCoolsDownPerDeployment` generates, equips and reloads a standard chest and Proxy before exercising both modes. It checks eligible and ineligible deployments, arming, range and per-deployment cooldown boundaries. The shared catalog runner uses this check for Proxy. The gameplay rule needed no changes.

### Reassigned

The linked balance workbook and retained snapshot agree at `Gear Talents!D25:G25` and `K25`. F25 gives one random special-ammo round to the sidearm on an enemy kill with a 15-second cooldown. K25 gives two rounds and an eight-second cooldown in PvP. E25 lists no Perfect variant, and the named gear sheet has no associated item.

Live GT had the workbook reference but lacked a rollable talent and encounter rule. Standard Reassigned now rolls on eligible workbook brand chests. The encounter accepts an enemy-kill event with a sidearm identifier and asks the caller's chooser for one special-ammo type when eligible. It returns the grant for that sidearm and starts the cooldown only once an ammo type has been selected. The caller resolves eligible ammo types and applies the grant. The workbook leaves the ammo pool, random distribution, magazine and reserve placement, and capacity interactions unspecified.

`CIThatGameLaunchInventoryTest>>testReassignedAfterReload` generates, equips and reloads a standard chest. It tests both modes, sidearm eligibility, selected ammo identity and round counts, one chooser call per grant, and the exact cooldown boundary. There is no named item for the shared named-gear runner.

### Combined Arms and Perfect Combined Arms

The linked balance workbook and retained snapshot agree at `Gear Talents!D26:G26` and `Gear Named + Exotics!D21:G21`. F26 gives 25% standard and 30% Perfect total Gadget Damage for three seconds after shooting an enemy. The named row confirms Force Multiplier's 30%. H26 and K26 are blank. GT retains the unspecified PvP profiles.

Live GT already has the documented standard roll, Force Multiplier's fixed Perfect talent, and one shared encounter rule. Any eligible weapon hit starts the window, and a subsequent hit refreshes its expiry without stacking. The workbook leaves overlapping hits and interactions with other damage modifiers unspecified.

`CIThatGameLaunchInventoryTest>>testCombinedArmsAfterReload` generates, equips and reloads both variants and verifies their PvE bonuses, critical and noncritical hits, exact expiry and refresh while active. The shared catalog runner now includes this check for Force Multiplier. The gameplay rule needed no changes.

### Tech Support and Perfect Tech Support

The balance workbook and retained snapshot give 25% total Gadget Damage after a Gadget kill for 25 seconds standard or 27 seconds Perfect at `Gear Talents!D27:G27`. `Gear Named + Exotics!D16:G16` confirms the Perfect profile for Percussive Maintenance. H27 and K27 are blank. Ubisoft's TUY8S3.1 PvP balance table lists the new values as 12% for eight seconds standard and 16% for 12 seconds Perfect. GT now uses those documented PvP values. The later TUY8S3.2 table lists no Tech Support change. [TUY8S3.1 PvP balance table](https://ubi.li/xhDwf) · [TUY8S3.2 PvP balance table](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf)

The existing standard roll, fixed Perfect talent and shared encounter rule already match the PvE evidence. A qualifying Gadget kill starts or refreshes the window. Repeated kills do not stack the bonus. Composition with other damage bonuses remains unspecified.

`CIThatGameLaunchInventoryTest>>testTechSupportAfterReload` generates, equips and reloads both variants, then checks both mode profiles, weapon-hit rejection, exact expiry and refresh without stacking. The shared catalog runner now includes this check for Percussive Maintenance.

### Shock and Awe and Perfect Shock and Awe

The linked balance workbook and retained snapshot agree at `Gear Talents!D28:G28` and `Gear Named + Exotics!D12:G12`. Applying a status effect to an enemy grants 20% total Gadget Damage and Repair for 20 seconds standard or 27 seconds Perfect. Strategic Alignment's row confirms the Perfect profile. H28 and K28 are blank. Ubisoft's TUY8S3.1 table gives the new PvP values as 8% for 15 seconds standard and 12% for 20 seconds Perfect. The TUY8S3.2 table lists no change to this talent. [TUY8S3.1 PvP balance table](https://ubi.li/xhDwf) · [TUY8S3.2 PvP balance table](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf)

GT already had Strategic Alignment's fixed Perfect PvE values. Standard Shock and Awe now rolls on eligible workbook brand backpacks. Both use one equipped encounter rule that starts the damage and repair window on a confirmed status application to an enemy. GT refreshes the window on another qualifying event. The workbook leaves refresh, stacking and composition with other bonuses unspecified.

`CIThatGameLaunchInventoryTest>>testShockAndAweAfterReload` generates, equips and reloads both variants, then verifies both modes, eligibility, damage and repair values, exact expiry and refresh without stacking. The shared catalog runner now checks Strategic Alignment.

### Vigilance and Perfect Vigilance

The linked balance workbook and retained snapshot agree at `Gear Talents!D29:G29` and `Gear Named + Exotics!D15:G15`. F29 gives 25% total Weapon Damage for both variants and suppresses the bonus on damage taken for four seconds standard or three seconds Perfect. The Gift's named row confirms its Perfect profile. H29 and K29 are blank, so PvP remains unspecified.

The Gift keeps its existing fixed Perfect talent and typed layout. Standard Vigilance now rolls on eligible workbook brand backpacks. Both use one equipped encounter rule. The caller reports actual damage taken. Positive damage starts or restarts suppression, and the bonus returns at expiry. The workbook leaves further hits during suppression, damage-source exceptions and composition with other modifiers unspecified. GT uses the most recent positive damage event to time the window.

`CIThatGameLaunchInventoryTest>>testVigilanceAfterReload` generates, equips and reloads both variants, then verifies the passive bonus, zero damage, suppression, exact recovery and GT's restart behavior. The shared catalog runner now checks The Gift.

### Versatile and Perfect Versatile

The linked balance workbook and retained snapshot agree at `Gear Talents!D30:G30` and `Gear Named + Exotics!D17:G17`. F30 gives 35% standard and 45% Perfect amplification for Shotguns and SMGs within 15 metres and for Rifles and Marksman Rifles beyond 25 metres. LMGs and Assault Rifles gain 10% and 20% between 15 and 25 metres. Vigil's row confirms the Perfect values. The proc lasts ten seconds, with a five-second cooldown per weapon type. H30 and K30 are blank, so PvP remains unspecified.

Standard Versatile now rolls on eligible workbook brand backpacks. Vigil retains its fixed Perfect talent and typed layout. Both use one equipped encounter rule. GT accepts a swap between different weapon instances in primary and secondary slots, keys the cooldown by the destination weapon class, and associates the active window with the destination weapon. GT treats 15 and 25 metres as inclusive for the middle band. The workbook does not detail same-class swaps, how a blocked swap affects a previous window, or composition with other amplifiers. GT allows distinct weapon instances of the same class subject to that class's cooldown and clears the active window on a swap to a different weapon before checking reactivation.

`CIThatGameLaunchInventoryTest>>testVersatileAfterReload` generates, equips and reloads both variants, then checks slot and weapon eligibility, all range bands, the per-class cooldown boundary and ten-second expiry. The shared catalog runner now checks Vigil.

### Unstoppable Force and Perfectly Unstoppable Force

The linked balance workbook and retained snapshot agree at `Gear Talents!D31:G31` and `Gear Named + Exotics!D10:G10`. F31 gives 5% standard and 7% Perfect total Weapon Damage per stack for 15 seconds, up to five stacks. Grenade kills grant two stacks. Backbone's row confirms the Perfect PvE profile.

H31 and K31 are blank. Ubisoft's TUY8S3.2 PvP table gives 14% standard for six seconds and 18% Perfect for ten seconds, capped at two stacks for both. It marks the two-stack grenade bonus as Perfect-only. The standard PvP grenade kill therefore earns the usual one stack. [TUY8S3.2 PvP balance table, page 5](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf#page=5)

GT already held Backbone's fixed Perfect PvE profile. Standard Unstoppable Force now rolls on eligible workbook brand backpacks. Both use one equipped encounter rule. GT interprets the printed duration as one window refreshed by each qualifying kill, including a kill at cap. Expiry clears the bonus, and the next kill starts from zero stacks. Per-stack expiry and interactions with other damage bonuses remain unspecified by the sources.

`CIThatGameLaunchInventoryTest>>testUnstoppableForceAfterReload` generates, equips and reloads both variants. It verifies both modes, ordinary and grenade kills, non-kill rejection, additive stacks, caps, expiry and a new window. The shared catalog runner now checks Backbone.

### Companion and Perfect Companion

The linked balance workbook and retained snapshot agree at `Gear Talents!D32:G32` and `Gear Named + Exotics!D28:G28`. F32 gives 15% total Weapon Damage within five metres of an ally or Gadget for standard, and 20% within ten metres for Perfect. F32 and Henri's named row assign Perfect to the chest. H32 and K32 are blank, so PvP remains unspecified.

GT already had Henri's fixed Perfect profile. Standard Companion now rolls on eligible workbook brand backpacks. Both use one equipped encounter rule that checks the distances to an eligible ally and Gadget supplied by the caller. Either can qualify, the boundary is inclusive, and meeting both conditions grants a single bonus. GT uses current proximity with no grace period. The workbook leaves Gadget ownership, any grace period and composition with other damage bonuses unspecified.

`CIThatGameLaunchInventoryTest>>testCompanionAfterReload` generates, equips and reloads a standard backpack and Henri, then checks both triggering sources, exact range, simultaneous eligibility and leaving range. The shared catalog runner now checks Henri.

### Composure and Perfect Composure

The linked balance workbook and retained snapshot agree at `Gear Talents!D33:G33` and `Gear Named + Exotics!D25:G25`. F33 gives 15% total Weapon Damage while in cover for standard. Bulldog's named row gives 20% for Perfect. H33 and K33 are blank, so PvP remains unspecified.

Live GT already matches this evidence. Eligible ordinary backpacks can roll Composure, and Bulldog carries fixed Perfect Composure. Both use one rule that grants the bonus in cover and clears it on leaving cover, including during a cover-to-cover move. The workbook leaves modifier composition unspecified.

`CIThatGameLaunchInventoryTest>>testComposureAfterReload` generates, equips and reloads both variants and verifies the bonus, cover-to-cover movement, re-entry and exposure. The shared catalog runner now includes this check for Bulldog. The gameplay rule needed no changes.

### Concussion and Perfect Concussion

The linked balance workbook and retained snapshot agree at `Gear Talents!D34:G34`. F34 gives 10% standard and 20% Perfect total Weapon Damage on a headshot for 1.5 seconds, or five seconds with a Marksman Rifle. A headshot kill also grants 15% for ten seconds. The two windows can overlap for 25% or 35%. H34 and K34 are blank. No named gear row assigns Perfect Concussion.

Live GT lacked both definitions and the shared encounter rule. Standard Concussion now rolls on eligible workbook brand backpacks. Perfect uses the same rule and overrides only the headshot bonus. The caller reports an enemy weapon hit, whether it was a headshot and a kill, and the weapon class. GT refreshes each window independently when its trigger recurs. The workbook leaves PvP, same-window refresh behavior and interaction with other modifiers unspecified.

`CIThatGameLaunchInventoryTest>>testConcussionAfterReload` generates, equips and reloads both variants, then checks body-shot rejection, the ordinary and Marksman Rifle timers, overlap and separate expiry. The test permits Perfect in its local generation catalog to verify an owned instance. Production acquisition for Perfect remains unspecified, so the standard pools contain only the standard variant and the named-item runner has no associated item.

### Wicked and Perfectly Wicked

The linked balance workbook and retained snapshot agree at `Gear Talents!D35:G35` and `Gear Named + Exotics!D11:G11`. F35 gives 18% total Weapon Damage after applying a status effect for 20 seconds standard or 27 seconds Perfect. Anarchist's Cookbook confirms the Perfect profile. H35 and K35 are blank, so PvP remains unspecified.

Live GT already held the fixed Perfect profile and verified it with a single-activation catalog simulation. Standard Wicked now rolls on eligible workbook brand backpacks. Both use one equipped encounter rule triggered on a confirmed status application. GT refreshes the window when another status is applied and grants one bonus while active. The workbook leaves overlapping activations, eligible status exceptions and composition with other modifiers unspecified.

`CIThatGameLaunchInventoryTest>>testWickedAfterReload` generates, equips and reloads both variants, then verifies a nontriggering weapon hit, activation, exact expiry and refresh. The shared catalog runner prefers this explicit encounter check and retains its timed simulation for callers that supply no mechanic result.

### Opportunistic and Perfectly Opportunistic

`Gear Talents!D36:G36` gives 10% standard and 15% Perfect amplification to damage taken from all sources for five seconds after an enemy is hit with a Shotgun or Marksman Rifle. `Gear Named + Exotics!D20:G20` confirms the Perfect profile on The Setup. H36 and K36 are blank, so PvP remains unspecified.

GT already held The Setup's fixed Perfect profile. Standard Opportunistic now rolls on eligible workbook brand backpacks. Both use one equipped encounter rule, with a separate expiry per affected enemy and a damage-taken multiplier independent of incoming damage source. GT refreshes the target's timer on another eligible hit. The workbook leaves repeat-hit behavior, stacking among wearers and modifier ordering unspecified.

`CIThatGameLaunchInventoryTest>>testOpportunisticAfterReload` generates, equips and reloads both variants, then checks both eligible weapon classes, rejection of other classes, independent targets, refresh and exact expiry. The shared catalog runner now checks The Setup.

### Clutch and Perfect Clutch

The linked balance workbook and retained snapshot agree at `Gear Talents!D37:G37` and `Gear Named + Exotics!D18:G18`. F37 gives critical-hit repair of 2.5% of missing Armor below 15% standard or 20% Perfect. An enemy kill opens a four-second window for critical-hit repairs above the normal threshold, plus one second per red core up to ten seconds. Devil's Due confirms the Perfect PvE values.

H37 and K37 are blank. Ubisoft's TUY8S3.1 table gives the revised PvP thresholds of 15% standard and 25% Perfect, 4% missing Armor repair, and post-kill windows of eight and six seconds. The PvP table gives no separate red-core progression, so GT uses the printed fixed windows. TUY8S3.2 lists no Clutch change. [TUY8S3.1 PvP balance table, page 4](https://ubi.li/xhDwf) · [TUY8S3.2 PvP balance table](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf)

GT already held Devil's Due's fixed PvE profile. Standard Clutch now rolls on eligible workbook brand backpacks. Both variants use one encounter rule. A new kill replaces the post-kill window. The rule returns a fraction of maximum Armor calculated from the missing Armor, and returns zero at full Armor. The caller supplies the current Armor, critical-hit status and red-core count. Modifier ordering and interaction with other repairs remain unspecified.

`CIThatGameLaunchInventoryTest>>testClutchAfterReload` generates, equips and reloads both variants, then checks both modes, the strict low-Armor threshold, critical-hit eligibility, missing-Armor scaling, zero and six red cores, full Armor and exact expiry. The shared catalog runner now checks Devil's Due.

### Safeguard and Perfect Safeguard

The linked balance workbook and retained snapshot agree at `Gear Talents!D38:G38` and `Gear Named + Exotics!D26:G26`. F38 gives 130% standard and 160% Perfect total Gadget Repair increase while the wearer is at full Armor. G26 confirms the Perfect value on Momma Badger. H38 and K38 are blank, so PvP remains unspecified.

GT already held Momma Badger's fixed Perfect profile. Standard Safeguard now rolls on eligible workbook brand backpacks. Both use one equipped encounter rule and return the repair increase only at full Armor. The caller supplies the wearer's current Armor fraction and applies the repair modifier. The sources leave Bonus Armor treatment and composition with other repair modifiers unspecified.

`CIThatGameLaunchInventoryTest>>testSafeguardAfterReload` generates, equips and reloads both variants, then tests empty, nearly full and full Armor, loss of the bonus on damage, and restoration at full Armor. The shared catalog runner now checks Momma Badger.

### Bloodsucker and Perfect Bloodsucker

`Gear Talents!D39:G39` gives 10% standard and 12% Perfect Bonus Armor per enemy kill, up to ten stacks, with a ten-second duration refreshed by kills. `Gear Named + Exotics!D7:G7` confirms Liquid Engineer's Perfect PvE profile. H39 and K39 are blank. Ubisoft's TUY8S3.1 PvP table gives 15% standard and 25% Perfect per stack with a ten-second duration and a two-stack cap. TUY8S3.2 lists no Bloodsucker change. [TUY8S3.1 PvP balance table, page 4](https://ubi.li/xhDwf) · [TUY8S3.2 PvP balance table](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf)

GT already held Liquid Engineer's fixed Perfect PvE values. Standard Bloodsucker now rolls on eligible workbook brand backpacks. Both use one equipped rule. A kill adds a stack up to cap and refreshes the shared window, including at cap. The encounter returns the current Bonus Armor fraction from active stacks. The caller applies it to Armor. Treatment of already-spent Bonus Armor and composition with other Bonus Armor effects remain unspecified.

`CIThatGameLaunchInventoryTest>>testBloodsuckerAfterReload` generates, equips and reloads both variants, then checks both modes, non-kill rejection, stack gain, the mode cap, refresh at cap, exact expiry and restart. The shared catalog runner now checks Liquid Engineer.

### Leadership and Perfect Leadership

The linked balance workbook and retained snapshot agree at `Gear Talents!D40:H40` and `Gear Named + Exotics!D24:G24`. F40 gives the wearer and all allies Bonus Armor equal to 15% standard or 20% Perfect of the wearer's Armor for ten seconds after a cover-to-cover move. The amount doubles standard or triples Perfect if the move ends within ten metres of an enemy. Both have a ten-second cooldown. Cap'n's named row confirms the Perfect PvE values. H40 contains only an 8% Armor PvP note, and K40 is blank. GT retains that partial evidence and leaves the full PvP profiles unresolved.

GT already held Cap'n's fixed Perfect PvE profile. Standard Leadership now rolls on eligible workbook brand backpacks. Both use one equipped rule. Only a completed move can activate it. The caller supplies wearer Armor and nearest enemy distance at the destination, then applies the returned grant and duration. GT includes the ten-metre boundary. Ally distance and composition with other Bonus Armor effects remain unspecified.

`CIThatGameLaunchInventoryTest>>testLeadershipAfterReload` generates, equips and reloads both variants, then checks incomplete moves, normal and near-enemy grants, wearer and ally scope, duration and exact cooldown expiry. The shared catalog runner now checks Cap'n.

### Protector

The linked balance workbook and retained snapshot agree at `Gear Talents!D41:G41`. F41 grants Bonus Armor equal to 5% of the wearer's Armor to the wearer and 15% to each other ally when the wearer's Shield takes damage. The effect lasts three seconds and has a three-second cooldown. E41 lists no Perfect variant. H41 and K41 are blank, so PvP remains unspecified.

GT lacked the rollable talent and encounter rule. Protector now rolls on eligible workbook brand backpacks. The encounter takes a confirmed Shield-damage event and returns distinct wearer and other-ally grants. Zero damage does not trigger the rule. The caller applies the grants and duration. Ally distance and composition with other Bonus Armor effects remain unspecified.

`CIThatGameLaunchInventoryTest>>testProtectorAfterReload` generates, equips and reloads the standard backpack, then verifies eligibility, wearer Armor scaling, recipient amounts, duration, and the exact cooldown boundary. There is no named item for the named-gear runner.

### Adrenaline Rush and Perfect Adrenaline Rush

`Gear Talents!D42:H42` gives 20% standard and 23% Perfect Bonus Armor per stack within ten metres in PvE, up to three stacks, with five-second duration and cooldown. `Gear Named + Exotics!D14:G14` corroborates Matador's Perfect PvE profile. H42 gives partial PvP values of 10% and 12%, and K42 is blank. Ubisoft's TUY8S3.1 PvP table gives 6% standard within eight metres and 10% Perfect within ten, a four-second duration and cooldown, and a two-stack cap. GT uses that later profile and preserves H42. [Ubisoft PvP balance table, page 4](https://ubi.li/xhDwf)

Standard Adrenaline Rush now rolls on eligible workbook brand backpacks, and Matador retains its fixed Perfect talent. Both use one equipped encounter rule. GT interprets the stack and cooldown wording as one independent stack and cooldown per eligible enemy, subject to the shared cap. Proximity includes the stated distance boundary. A rejected observation at cap does not start a cooldown. The sources leave polling cadence, departing proximity, already-spent armor and composition with other Bonus Armor effects unspecified. GT lets active stacks expire on their original timers.

`CIThatGameLaunchInventoryTest>>testAdrenalineRushAfterReload` generates, equips and reloads both variants, then verifies both modes, proximity boundaries, repeat observations of the same enemy, stacking across enemies, the cap, staggered expiry and exact reactivation. The shared catalog runner now checks Matador.

### Galvanize and Perfect Galvanize

`Gear Talents!D43:H43` gives 40% standard and 50% Perfect of the wearer's Armor as Bonus Armor for ten seconds after applying Blind, Ensnare, Confuse or Shock to an enemy. The wearer receives the grant along with allies within 20 metres standard or 30 metres Perfect of that enemy. `Gear Named + Exotics!D13:G13` confirms Lavoisier's Perfect PvE profile. H43 gives a partial 20% PvP note. Ubisoft's TUY8S3.2 table gives 25% at eight metres standard and 30% at 14 metres Perfect, both for three seconds with a three-second cooldown. GT preserves the partial workbook evidence and uses the revised table for PvP. [TUY8S3.2 PvP table, page 5](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf#page=5)

Standard Galvanize now rolls on eligible workbook brand backpacks. Lavoisier retains its fixed Perfect talent. Both use one encounter rule. The caller supplies a confirmed status application, the wearer's Armor, and eligible ally distances measured from the affected enemy. GT includes the exact boundary and returns the wearer grant independently of ally distance. In PvP, the cooldown applies across targets. PvE has no documented cooldown. Stacking and replacement of existing Bonus Armor grants remain unspecified.

`CIThatGameLaunchInventoryTest>>testGalvanizeAfterReload` generates, equips and reloads both variants. It checks both modes, all four status triggers, ineligible events, recipient scope, range, duration and the exact PvP cooldown boundary. The shared catalog runner now checks Lavoisier.

### Calculated and Perfectly Calculated

The linked balance workbook and retained snapshot agree at `Gear Talents!D45:G45` and `Gear Named + Exotics!D19:G19`. Kills from cover reduce Gadget cooldowns by 10% standard or 15% Perfect. Battery Pack's named row confirms the Perfect value. H45 and K45 are blank, and the cooldown calculation basis is unspecified.

Live GT already has the standard roll, Battery Pack's fixed Perfect talent and one rule reporting the documented fraction on a kill from cover. It reports zero while exposed or in cover-to-cover movement. The caller applies the reduction to Gadget cooldowns. This batch leaves the gameplay rule intact.

The extended `CIThatGameLaunchInventoryTest>>testCalculatedVariantsReportCooldownReductionOnlyOnKillsFromCover` generates, equips and reloads both variants, then checks the fractions, repeated kills in cover, movement, re-entry, exposure and unresolved PvP profiles. The shared catalog runner uses the extended check for Battery Pack. D44 Energize was also rechecked against the workbook and its existing reload test.

### Overclock and Perfect Overclock

`Gear Talents!D46:G46` gives Overclock a seven-metre range, 25% Reload Speed, and a 0.2-second reduction per second of active Gadget cooldown. Perfect increases these to 15 metres, 30%, and 0.6 seconds. `Gear Named + Exotics!D8:G8` confirms Hermano's Perfect profile. The wearer and allies qualify by distance from the owner's deployed Gadget. H46 and K46 are blank, so PvP remains unspecified.

Live GT already has both profiles and one encounter rule. An eligible tick reduces positive remaining cooldowns and floors them at zero. The caller supplies distance and each tick. Simultaneous sources from multiple deployed Gadgets or wearers remain unspecified.

The extended `CIThatGameLaunchInventoryTest>>testOverclockUsesWorkbookRangeAndReducesOnlyActiveCooldowns` generates, equips and reloads both variants, then checks reload speed, the inclusive range, eligible recipients, cooldown reduction and the zero boundary. It also verifies Hermano's fixed talent without drawing a roll. The shared catalog runner uses the extended check. The gameplay rule needed no changes.

### Creeping Death and Perfect Creeping Death

`Gear Talents!D47:G47` gives an eight-metre radius and fifteen-second cooldown for standard, and ten metres and ten seconds for Perfect. `Gear Named + Exotics!D9:G9` confirms the Perfect profile on The Courier. H47 and K47 are blank, so PvP remains unspecified.

Live GT already had both profiles, the standard roll, The Courier's fixed Perfect talent, and one spread rule. That rule copied a duration through a constructor that rejected unspecified durations. GT now spreads statuses with either a supplied duration or an unspecified duration, preserving the incoming application in both cases. The caller supplies eligible enemies and distances from the original target. GT excludes that target and includes the exact radius. The workbook leaves status-specific exceptions and interactions with other effects unspecified.

The extended `CIThatGameLaunchInventoryTest>>testEquippedCreepingDeathSpreadsWithCooldown` generates, equips and reloads both variants and checks unequipped rejection, radius, the original target, known and unspecified status duration, and exact cooldown expiry. The shared catalog runner uses the extended check for The Courier.

### Combined Arms PvP follow-up

D47 is the final populated Gear Talents row. This follow-up closes the Combined Arms PvP gap identified during D31. `Gear Talents!H26` and `K26` are still blank. Page 5 of Ubisoft's TUY8S3.2 balance table gives the revised profiles as 12% standard and 16% Perfect total Gadget Damage for four seconds after shooting an enemy. The previous column gives 10% and 15% for three seconds. GT uses the revised profiles and retains the earlier audit record of the workbook blanks. [TUY8S3.2 PvP balance table, page 5](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf#page=5)

Both PvP profiles reuse the existing Combined Arms encounter rule. The extended `CIThatGameLaunchInventoryTest>>testCombinedArmsAfterReload` verifies generated and reloaded standard and Force Multiplier items in both modes, including critical and noncritical hits, the exact expiry and refresh without stacking. F26 and Force Multiplier's named row still provide the PvE values.

### Named and exotic gear batch 1

Live GT had catalog values for all six fixed talents below. The behaviors now run through the equipped Inventory encounter. Supported gear slots include masks, gloves and kneepads alongside chests and backpacks, with ownership and talent-slot checks. The existing generation layouts and fixed talents supply each item.

| Item | Workbook evidence | Verified behavior |
| --- | --- | --- |
| Coyote’s Mask | Gear Named + Exotics F72:K72 and D73 | The last enemy hit sets one Critical Hit bonus profile: +25% damage below 15 m, +10% chance and damage from 15 to below 25 m, +25% chance from 25 m. GT uses the higher-distance band at overlapping endpoints and retains the last-hit profile until replaced. |
| Beacon | Gear Named + Exotics F93:K93 and D94 | An ally within 10 m enables the stronger Bond group for the wearer and allies. A nearby owned Gadget enables the weaker wearer-only group. The stronger group takes priority. |
| Investor | Gear Named + Exotics F78:I78 | Slotted reads the persisted minor rolls. Each red minor adds 10% Critical Hit Damage, yellow adds 5% Gadget Efficiency, and blue adds 1% Armor Regeneration in PvE or 0.5% in PvP. |
| Provocator | Gear Named + Exotics F91:K91 and D92 | Challenger grants 25% resistance to enemy damage within 20 m. |
| Rugged Gauntlets | Gear Named + Exotics F107:K108 | Iron Grip reduces the recoil penalty by 50% for hip-fire or blind-fire from cover in PvE. The revised PvP profile grants +20% Weapon Handling. |
| Nurse’s Kneepads | Gear Named + Exotics F127:K127 | Impervious grants +40% Hazard Protection to the wearer and allies within 10 m in PvE or 30 m in PvP. |

`CIThatGameLaunchInventoryTest>>testNamedGearPassivesAfterReload` generates and equips all six items, restarts Inventory, and verifies triggering and neutral effects, boundaries, recipients and the documented PvP profiles for Investor, Rugged Gauntlets and Nurse's Kneepads. The shared runner checks all six. Other PvP profiles, Coyote's Mask duration and interaction with modifiers from other sources remain unspecified. [TUY8S3.1 PvP balance table, p. 6](https://ubi.li/xhDwf) · [TUY8S3.2 PvP balance table, p. 3](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf#page=3)

### Named and exotic gear batch 2

Live GT had the four fixed catalog profiles but lacked equipped encounter behavior. The shared Inventory path now resolves these rules after generation, equip and reload.

| Item | Workbook evidence | Verified behavior |
| --- | --- | --- |
| Tardigrade Armor System | Gear Named + Exotics F95:K95 and D96 | Ablative Nano-Plating grants the wearer or ally whose Armor broke 80% of wearer Armor for 10 seconds in PvE, with a separate 45-second cooldown per recipient. PvP uses 30% for five seconds with a 30-second cooldown. A specialization weapon kill clears all recipient cooldowns. |
| Exodus Gloves | Gear Named + Exotics F103:K103 and D104 | Smoke Screen emits a smoke grant at the wearer's feet on Armor break. PvE conceals from enemies for three seconds with a 40-second cooldown. PvP grants 100% Pulse Resistance and nameplate hiding for five seconds with a 35-second cooldown. |
| Catharsis | Gear Named + Exotics F70:K70 and D71 | Vicious Cycle adds 1.5% Weapon Damage per damage event up to 30 stacks. The next positive damage event clears the stacks and emits the status purge and allied healing cloud, with the workbook's 5% Max Armor value and ten-second duration. |
| Ridgeway’s Pride | Gear Named + Exotics F97:K97 and D98 | Bleeding Edge applies Bleed within 15 m and uses the printed 3%, 6%, 12%, 24%, 48% repair steps for one through five nearby bleeding enemies. PvP uses 12 m and 2%, 4%, 8%, 16%, 32%. |

The PvP profiles come from Ubisoft's revised tables. GT uses inclusive ranges and starts Armor-break cooldowns on the accepted event. Catharsis PvP, cloud radius and healing cadence, Bleed duration, repair for more than five bleeding enemies, and interactions with other effects remain unspecified. GT reports the cloud specification to the caller and leaves an unlisted repair count unresolved. [TUY8S3.1 PvP balance table, pp. 6 and 8](https://ubi.li/xhDwf) · [TUY8S3.2 PvP balance table, p. 7](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf#page=7)

`CIThatGameLaunchInventoryTest>>testNamedGearArmorAndRepairAfterReload` checks all four restored items, including independent cooldowns, reset eligibility, purge beyond the stack cap, Smoke Screen mode effects, the exact Bleed boundary and every documented repair step. The shared catalog runner checks all four.

### Named and exotic gear batch 3

Live GT had the four fixed catalog profiles but lacked equipped encounter behavior. The rules return documented gameplay results for the caller to apply.

| Item | Workbook evidence | Verified behavior |
| --- | --- | --- |
| Collector | Gear Named + Exotics F89:K89 and D90 | Hoarder gives +3 grenade capacity, +50% radius, and +35% damage plus 25 percentage points per extra enemy in the blast. GT starts a 30-second interval on observing fewer than two grenades, grants one at each eligible observed tick, and resets the interval at two or more. |
| Festive Delivery | Gear Named + Exotics D27:G27 | Fireworks Show replaces Concussion Grenades and emits explosions for up to two other distinct eligible enemies within 20 m in PvE or 10 m in PvP. PvP reports the printed 15% damage fraction. GT takes eligible targets in caller-supplied order. |
| Bloody Knuckles | Gear Named + Exotics F99:K99 and D100 | Over the Top grants Seeing Red with +25% total Weapon Damage and +100% melee damage for 20 seconds in PvE, followed by a 60-second cooldown. Revised PvP gives +20% and +60% for ten seconds, followed by 40 seconds. A documented reset event ends the cooldown. GT allows the next qualifying event to rearm. |
| Vile | Gear Named + Exotics F68:K68 and D69 | Toxic Delivery emits a ten-second debuff on a confirmed status application. The base damage is 50% of Concussion Grenade damage and the result indicates Status Effects scaling. |

The workbook leaves Hoarder timer reset, Fireworks Show target priority and PvE damage, Over the Top same-event rearming, and Toxic Delivery scaling formula and tick cadence unspecified. GT uses the stated timer and target-order conventions without deriving the missing damage values. Hoarder and Toxic Delivery PvP remain unspecified. [TUY8S3.1 PvP balance table, p. 7](https://ubi.li/xhDwf)

`CIThatGameLaunchInventoryTest>>testNamedGearGrenadesAndStatusesAfterReload` checks all four generated and reloaded items, including grant eligibility, timer boundaries, target uniqueness, distinct Fireworks Show and Seeing Red mode values, and the Toxic Delivery damage basis. The shared catalog runner checks all four.

### Named and exotic gear batch 4

Live GT had the four fixed catalog profiles below but lacked equipped encounter behavior.

| Item | Workbook evidence | Verified behavior |
| --- | --- | --- |
| Sawyer’s Kneepads | Gear Named + Exotics F121:K121 and D122 | Stand Your Ground prevents explosion stagger except for the noted Morozova mortar. Each full stationary second adds 3% total Weapon Damage up to ten stacks. Beginning movement pauses accrual, and ten seconds of movement clears the stacks. GT resumes accrual from retained stacks if the wearer stops sooner. |
| Acosta Kneepads | Gear Named + Exotics D123:G123 | Escape Plan grants movement speed from vaulting, standing still or receiving a status and halves the PvE status movement penalty. GT takes the strongest active internal bonus and caps it at 20%. The revised PvP profile gives flat +6% Movement Speed and 30% status penalty reduction. |
| NinjaBike Messenger Kneepads | Gear Named + Exotics F129:K129 and Weapons Named + Exotics J128 | Parkour! flags the drawn weapon for a Parkour reload and grants 25% Bonus Armor for five seconds on a completed vault or cover-to-cover move. The reload flag identifies the already-modeled exception to Backfire's self-Bleed. |
| Snow Machine | Gear Named + Exotics D62:G62 | Flurry emits a snowfall application to the target of a confirmed status application. The workbook gives no duration or downstream combat effect. |

The caller supplies movement and status events and applies the returned effects. PvP remains unspecified for Sawyer's Kneepads, NinjaBike Messenger Kneepads and Snow Machine. The workbook leaves Sawyer's interrupted-movement timing, Escape Plan internal priority, Parkour refresh and other modifier interactions unspecified. [TUY8S3.2 PvP balance table, p. 3](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf#page=3)

`CIThatGameLaunchInventoryTest>>testNamedGearMovementAfterReload` checks all four generated and reloaded items. It verifies stationary accrual, cap and expiry, Escape Plan's timed and flat profiles, the Parkour reload marker and the documented Snow Machine trigger. The shared catalog runner checks all four.

### Named and exotic gear batch 5

Live GT had fixed catalog profiles for these talents. The equipped encounter rejected all three as unsupported.

| Item | Workbook evidence | Verified behavior |
| --- | --- | --- |
| Overdogs | Gear Named + Exotics F105:K105 | Weakest Link amplifies Weapon Damage by 30% against members of the lowest-ranked tier in the current combat snapshot. The workbook lists tiers one and two and gives other enemies or Gadget proxies the tier-three fallback. |
| Blacklisters | Gear Named + Exotics D125:G125 | Ostracize marks one shot enemy for 15 seconds. While marked, that enemy deals 600% additional damage to the wearer, and the wearer deals 20% additional damage to other active enemies. Expiry, marked enemy death, or a single remaining hostile clears the mark. |
| Turmoil | Gear Named + Exotics D63:G63 | Bewildered redirects half of weapon damage to one distinct enemy within 30 metres. Armor Plates and the absence of an eligible recipient leave the full damage on the original target. |

The caller supplies active hostiles, roles, or an ordered recipient list. GT retains an active Ostracize mark when the wearer shoots another enemy. For Bewildered it uses the first eligible recipient in caller order. The workbook leaves recipient priority, separate PvP values, and cross-talent modifier ordering unspecified.

`CIThatGameLaunchInventoryTest>>testNamedGearTargetingAfterReload` generates, equips, and reloads all three items, then exercises their eligibility and boundary conditions through the Inventory service's gear encounters. The catalog runner checks the three mechanics.

### Named and exotic gear batch 6

Live GT had fixed catalog profiles for Chemical Agent, Harrier Pride, and Abridged. The equipped encounter rejected all three as unsupported.

| Item | Workbook evidence | Verified behavior |
| --- | --- | --- |
| Catalyst | Gear Named + Exotics D74:G74 and N74 | Chemical Agent accrues Catalysis from eligible statuses on nearby enemies or the wearer, capped at 12 stacks. Foam is excluded. A qualifying kill at the cap grants Reactant's temporary Bonus Armor and Reload Speed. Stabilizer preserves aim while burning. |
| Harrier Pride | Gear Named + Exotics F87:G87 and D88 | Kills and groups of three dealt hits give red stacks. Groups of three received hits give blue stacks. The first combined threshold at 80 grants the separate cross-color bonuses. |
| Tinkerer | Gear Named + Exotics F76:G76 | Abridged grants the secondary weapon talent to the primary when weapon types match and each weapon is neither exotic nor named, and the talent does not involve swapping. The encounter consumes the caller's current weapon metadata and returns the granted talent for application to the primary. |

The workbook PvE values for Catalyst remain 2% Weapon Damage and 2% Status Effects per stack, plus 25% Bonus Armor and 20% Reload Speed for five seconds from Reactant. The latest applicable PvP table gives 1.2% Weapon Damage and 0.8% Status Effects per stack, plus 20% Bonus Armor and 20% Reload Speed for four seconds. The workbook and PvP table both describe a stack gain while status-affected and also list that state in the decay clause. GT applies the clear decay case with no nearby enemies and no eligible wearer status, after five seconds without either. Decay concurrent with wearer-based gain remains unspecified. [TUY8S3.1 PvP balance table, pp. 7–8](https://ubi.li/xhDwf)

The workbook leaves Harrier Pride's reset after the first cap and the next threshold cycle unspecified. GT exposes the first threshold bonuses and preserves that snapshot. Tinkerer duplicate talents, modifier ordering and separate PvP values for Tinkerer and Harrier Pride remain unspecified.

`CIThatGameLaunchInventoryTest>>testNamedGearFinalTalentsAfterReload` generates, equips, and reloads all three items and checks the documented events and eligibility through the Inventory service. The catalog runner checks all three mechanics.

### Abridged weapon encounter

Gear Named + Exotics F76:G76 applies the secondary weapon's talent to the primary when both are ordinary weapons of the same type and the talent does not involve swapping. Batch 6 verified the eligibility rule. Live GT used a shared RangedWeapon slot for the two rifles and had no way to infer their roles.

The Inventory service now takes explicit primary and secondary item IDs and the equipped Tinkerer ID. It reads the three items from one owner snapshot, checks the equipment and workbook weapon definitions, and builds the granted weapon talent encounter for the primary. The primary's own encounter is still available through the existing service entry point. The caller supplies swap classification, and the service also excludes Back and Forth using its registered mechanic. Duplicate effects, modifier ordering, and a separate PvP profile remain unspecified.

`CIThatGameLaunchInventoryTest>>testTinkererAppliesSecondaryTalentToPrimaryAfterReload` generates, equips, and reloads Tinkerer and its weapons. It checks Ranger's distance boundary and damage on the primary, the direction of the grant, and guards for same-item, mismatched, named, swapped, and unequipped inputs.

### Harrier Pride's next cap

Both workbook snapshots give Gear Named + Exotics G87 the same wording. Red and blue stacks give their usual bonuses while building. Reaching 80 combined stacks grants the separate cross-color bonuses, which last until the next cap. Ubisoft's anniversary announcement matches G87. Neither source gives the stack-clear trigger or specifies what happens to partial groups of hits. [Ubisoft anniversary announcement](https://www.ubisoft.com/en-us/game/the-division/the-division-2/news-updates/1myuMJ5wGJFqIy2ic0mYnp)

Live GT previously stopped accepting stack-building events at the first cap. The encounter now snapshots the two cross-color bonuses at 80. A caller-reported stack clear at the cap zeros the active red and blue stacks and lets combat events build the next cycle. The clear event only clears completed stacks. GT retains the previous cap's bonuses through the rebuild and replaces them at the next cap. Automatic clear timing and partial-hit reset behavior remain unspecified.

The shared `testNamedGearFinalTalentsAfterReload` check generates, equips, and reloads Harrier Pride. It verifies rejection of an early or duplicate clear, persistence of the first cap bonuses through a second cycle with a different color mix, and replacement at the second cap.

### Chemical Agent decay follow-up

Gear Named + Exotics G74 and the TUY8S3.1 PvP table give one stack of decay per second after five seconds. Both also list the wearer being status-affected in the decay clause while awarding two stacks per second for that same condition. The earlier Ubisoft launch description uses the same ambiguous decay clause and an older 15-metre radius. GT keeps the workbook's 25-metre radius. Decay while the wearer is status-affected and the ordering of simultaneous gain and decay remain unspecified. [Ubisoft launch description](https://www.ubisoft.com/en-us/game/the-division/the-division-2/news-updates/4lCW3JXzLU7sMRuqHUjNQH/the-division-2-battle-for-brooklyn-dlc) [TUY8S3.1 balance table, pp. 7–8](https://ubi.li/xhDwf)

Live GT already implements the unambiguous case, so this pass extends verification. After generating, equipping, and reloading Catalyst, `testNamedGearFinalTalentsAfterReload` checks the five-second grace period, decay on successive ticks, duplicate tick suppression, and the zero floor. It also checks GT's existing behavior when an enemy enters at exactly 25 metres and the grace period restarts on exit. A status-affected enemy beyond 25 metres does not affect the countdown.

### Flurry snowfall follow-up

Gear Named + Exotics G62 describes snowfall on the target of a status application. The N62 note is flavor text. Ubisoft's TUY8S2.2 notes list Snow Machine in event caches but give no snowfall duration or combat effect. Duration, refresh rules, and downstream combat effects remain unspecified. [TUY8S2.2 patch notes](https://www.ubisoft.com/en-gb/game/the-division/the-division-2/news-updates/Wd7cKG6DS4JlRFzbrsYfv)

Live GT already returns a snowfall event and the target identifier for a confirmed application. The encounter rule stays as implemented. The shared `testNamedGearMovementAfterReload` now verifies that a generated, equipped, and reloaded Snow Machine emits a target-specific event on consecutive applications, including repeat applications to the same target. A missing target or an encounter for other gear yields no snowfall event.

### Toxic Delivery scaling follow-up

Gear Named + Exotics G68 gives Toxic Delivery a ten-second debuff, a base total of 50% of Concussion Grenade damage, and an increase from Status Effects attributes. I68 records the range of Vile's rolled Status Effects attribute, which does not specify the damage formula. The reviewed Ubisoft balance tables through Y8S4 yielded no exact scaling formula. Tick cadence, modifier order, and a separate PvP profile remain unspecified.

Live GT already returns the target, ten-second duration, 50% base total, and the Status Effects scaling marker. The shared `testNamedGearGrenadesAndStatusesAfterReload` now verifies that full event on generated, equipped, and reloaded Vile at zero, whole, and fractional base totals. It also checks missing-target suppression and rejection of a negative grenade damage basis. The returned base total remains separate from scaled damage.

### Post-migration coverage reconciliation

The retained and linked balance workbook snapshots matched in the compared behavior and attribute columns of Weapons Named + Exotics, Weapon Talents, Gearsets, Gear Named + Exotics, and Gear Talents.

The live non-holster named gear report returned 71 passing mechanic checks and 14 entries without a talent across 85 items. The prior full-sheet audits account for the weapon definitions and talent references. The later Gear Talents batches complete the row-by-row follow-up through D47. The remaining source questions in the follow-up entries do not establish additional runtime rules. These coverage checks establish the behaviors they exercise.

Gear Named + Exotics G129 gives Parkour! a drawn-weapon reload and 25% Bonus Armor for five seconds on a vault or completed cover-to-cover move. Weapons Named + Exotics J128 explicitly exempts that reload from Backfire's self-Bleed. Both live rules existed, but the Backfire reload test supplied the exception flag directly. It now generates, equips, and reloads both items, passes the Parkour! reload event into Backfire for both moves, and verifies that the reload suppresses self-Bleed while preserving active stacks. The normal reload still applies self-Bleed. Reserve ammunition remains unspecified.

The shared named-gear coverage report now includes the joined Parkour and Backfire check and the Abridged primary and secondary weapon-role check. The coverage document groups all 71 passing entries under the passing heading.

### Gearsets four-piece and slot-upgrade reconciliation

The Gearsets sheet has 28 set rows, from Aces & Eights (E2:G2) through Virtuoso (E57:G57). Live GT resolved all 28 workbook links to a four-piece talent and separate chest and backpack upgrades. The existing set-specific checks cover their encounter rules and profiles. The shared reload check now generates the five supported pieces of every set, restores the loadouts from a snapshot, and verifies the three-piece gate plus chest-only, backpack-only, and combined upgrade activation at four pieces.

E2 grants one amplified shot after five cards, then lists three named hands that grant more shots. Live GT previously returned an empty result for an ordinary revealed hand. It now grants one shot at the base 75% amplification, or 100% with No Limit (F2). Ace in the Sleeve (G2) adds one shot to an ordinary or higher-ranked hand. The caller still supplies the revealed hand. An ordinary completed hand uses the existing #other classification. The workbook leaves card selection and extra card carryover across hands unspecified.

`testWorkbookGearsetsActivateAfterReload` also drives a Marksman Rifle headshot across the five-card boundary on restored Aces & Eights loadouts and checks the ordinary hand with each supported upgrade combination. The established Aces & Eights test still checks the three higher-ranked hands and rejects a missing hand.

### Brandsets threshold reconciliation

The retained Brandsets sheet has 37 rows and 222 one-, two-, and three-piece bonus cells. All imported live GT magnitudes initially matched E:G and K:M. The later Ubisoft PvP tables explicitly give effective one-, two-, and three-piece profiles for 15 of those brands. GT adopts the latest applicable column for each affected brand and retains the original workbook cells in its reference records. The TUY8S3.3 and Y8S4 tables reviewed supplied no further revisions to these brand thresholds. PvE and the other 22 brands keep the workbook profiles. [TUY8S3.1 table, p. 2](https://ubi.li/xhDwf) [TUY8S3.2 table, pp. 1–2](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf) [TUY8S3.3 table](https://ubi.li/Vn340) [Y8S4 release balance](https://canopy.ubisoft.com/AssetLink/q717ot55m3eb6d360764v05ho2gxm871.pdf)

| Brand | Revised workbook PvP cells | Effective source |
| --- | --- | --- |
| 5.11 Tactical | M2 30% → 40% | TUY8S3.1 p. 2 |
| Badger Tuff | K3 12% → 10%, M3 12% → 14% | TUY8S3.2 p. 1 |
| Gila Guard | K6 5% → 7%, L6 15% → 30%, M6 2% → 1% | TUY8S3.2 p. 1 |
| Golan Gear Ltd | K7 20% → 30%, L7 1.5% → 0.5% | TUY8S3.1 p. 2 |
| Habsburg Guard | K8 13% → 6%, L8 24% → 10%, M8 25% → 12% | TUY8S3.2 p. 2 |
| Uzina Getica | K11 5% → 7%, L11 10% → 12%, M11 30% → 40% | TUY8S3.2 p. 2 |
| Yaahl Gear | K12 10% → 20%, L12 10% → 8%, M12 40% → 50% | TUY8S3.1 p. 2 |
| Electrique | K15 10% → 6%, L15 20% Electricity Protection → 30% Hazard Protection | TUY8S3.1 p. 2 |
| Airaldi Holdings | K23 12% → 6%, L23 26% → 10%, M23 5% → 6% | TUY8S3.2 p. 2 |
| Česká Výroba s.r.o. | K25 8% → 6%, M25 30% → 40% | TUY8S3.1 p. 2 |
| Grupo Sombra S.A. | K28 13% → 10%, L28 20% → 15%, M28 39% → 14% | TUY8S3.2 p. 2 |
| Overlord Armaments | K31 12% → 8% | TUY8S3.2 p. 2 |
| Providence Defense | K33 13% → 6%, M33 13% → 20% | TUY8S3.2 p. 2 |
| Urban Lookout | L36 12% → 10% | TUY8S3.2 p. 2 |
| Zwiadowka Sp. z o.o. | K38 15% → 10%, L38 24% → 14% | TUY8S3.2 p. 2 |

The shared `testWorkbookBrandThresholdsInBothModesAfterReload` generates and equips three non-holster pieces per brand, reloads them from an Inventory snapshot, and checks zero through three pieces in both modes. It verifies the active modifier counts, values and units, including flat Utility tiers and Electrique's revised PvP Hazard Protection label.

### Skill List Utility and Overcharge reconciliation

The retained and linked Skill List snapshots agree across the populated A:M cells. The main table covers 43 variants across 12 Gadget families. Its Decoy values at C61:K64 also match the repeated block at C413:K416. Live GT preserved all 270 stat track labels, bases and tier cells, including blank cells, in the C15:K284 comparison. The gap was in evaluation. Numeric values present in the source text were unresolved at runtime for 94 tracks.

GT now resolves 519 explicit percentage increases relative to their dimensional base and 133 flat additions to counts or seconds. The operations preserve the workbook text and keep Overcharge separate from Utility 6. An independent live GT comparison checked all 652 calculated cells against the workbook. The rows below record the scope.

- Relative increases at rows 15, 20–21, 27, 31–32, 35, 37, 39–40, 45–46, 50, 56, 62–64, 87–88, 91–93, 95, 102–103, 109–110, 112, 119, 121–122, 127, 129–130, 138, 140, 145, 147, 149, 153, 155, 163–165, 171, 174–175, 180–182, 186–188, 193–194, 199–200, 204–205, 209–210, 217–219, 225, 231–232, 263–264, 268–269, 273–275, 282.
- Flat additions at rows 44, 51, 57, 104, 111, 118, 126, 137, 144, 152, 159, 161, 169, 178, 184, 191, 197, 202, 226.

D56 supplies Shrapnel Trap's comma-formatted damage base. D231, D263 and D264 supply Mender healing and Bulwark regeneration in HP/s. GT now retains the rate unit in the inspector. The existing nine named Overcharge rules and the Skill Haste conversion remain in place.

Missing bases, unclear units, and unresolved conversions stay open. Examples include Incinerator cone angle at E99:K99, Sniper Turret rate of fire at K106, Banshee charge speed in K80's cooldown row, Bombardier's unitless radius increment at K250, and the Striker Shield Buff Strength conversion in E277:K277. Percentage-point interpretation for the remaining ambiguous fractional tracks and stacking with Expertise or external modifiers also remain open.

`testWorkbookGadgetUtilityAndOverchargeAfterReload` generates and reloads all 43 Gadgets. It derives Utility 5 from the restored equipment, reaches Utility 6 and Overcharge through Future Perfect, and checks return to Utility 5 at expiry. It verifies representative calculations from each changed family and activation of the nine named Overcharge rules only during Overcharge.

### Specializations perk and reward reconciliation

The Specializations sheet matched the descriptions and names of all 100 live perks across Universal and the six trees. All six signature weapons already resolve to claimable ownership entries. The sheet gives their names and the shared C5:D5 damage perk. It supplies no weapon base stats, equip behavior, or World Tier damage table. The 12 Gadget upgrades retain their documented prerequisites and target variants. Carbon Fiber Frame and Magnetic Disc retain their conflicting evidence and unresolved applied values.

Live GT exposed Crunch Time's 10% Skill Haste as a conditional perk value. The equipped Gadget encounter now also applies it to resolved cooldown and refill timing when the caller reports cover. A documented Utility-tier haste bonus adds to the 10% before the cooldown conversion. The rule requires a selected perk and a known timing track. It does not reschedule previously started cooldowns.

The Inventory service now resolves the C5:D5 Signature Weapon Damage multiplier for an owned signature weapon whose reward belongs to the active selection. The selected perk returns 1.40. Ordinary weapons, inactive rewards and selections without the perk return 1. The caller applies the multiplier to the supplied weapon damage. Ammo, equip behavior and World Tier scaling remain independent and unspecified by this change.

`testSurvivalistPerksAndSignatureDamageAfterReload` generates and reloads the equipped Gadgets and weapon, the selected perks, and the claimed Crossbow. It checks Crunch Time at Utility 0 and 1 in and out of cover, the Mender healing upgrade, and signature multiplier eligibility after a perk removal and a Specialization change.

### Specializations all-tree reload verification

The prior reconciliation verified the new Signature Weapon Damage path after reloading Survivalist. This follow-up checks the same path for all six Specializations, together with the twelve perks at G13:H14, K13:L14, G33:H34, K32:L33, G52:H53, and K52:L53. The workbook and live GT comparison found a shared reload coverage gap. The runtime rules already resolve the supported upgrades and signature reward eligibility.

`testAllSpecializationRewardsAndUpgradesAfterReload` claims each tree's signature weapon and Gadget, reloads all six selected loadouts, and checks stable claim identity, workbook reward evidence, and the selected 1.40 signature multiplier. It verifies both reported Gadget upgrades per tree, including the ten resolved stat changes and the unchanged Scan Range and Health values for the two unresolved upgrades. Removing the upgrades and the damage perk restores each Gadget's baseline and each signature multiplier to 1. The scope remains claim and modifier behavior. Weapon-specific damage bases, World Tier scaling, and equip behavior remain unspecified.

### Weapon Mods stat and socket reconciliation

The live catalog's 94 Weapon Mods rows match the workbook's numeric bonuses and penalties. Typed mount groups carry through to rows with a blank B cell. Digital Scope uses the explicit long-rail requirement in Specializations H15. Small Laser Pointer uses the short and long rails named in H54. Generic Optics labels and slot counts leave exact replaceable interfaces unresolved. F72 limits QDC to Stoner and Dare, while Weapons P63 explicitly locks Stoner's muzzle with a distinct 30% Stability effect. GT preserves both records and does not infer a replaceable muzzle on either weapon.

Live GT preserved the fixed-mount notes at Weapons P63 and P70 but omitted them from generated base Stoner LAMG and HK GR9 rows. The base import now registers those mounts through the same factory attachment path used by the named variants. Stoner gains its locked muzzle with 30% Stability. HK GR9 gains its locked optic with 5% Critical Hit Chance, corroborated by Weapon Mods D8. A typed fixed socket also rejects replaceable mods at the shared compatibility predicate. Locked factory contributions continue to resolve through their own installed IDs.

`testWorkbookBaseWeaponFixedMountsSurviveReload` generates and reloads both base weapons, verifies the locked slots and their evaluated stats, and rejects installation over either factory mount. It also verifies Low Reflex Sight on a matching open rail, a wrong rail, and a matching rail that is locked.

### Attribute Info definition and cap reconciliation

Both workbook snapshots matched in the 225 populated Attribute Info cells checked. The live GT import matches the raw values of the 118 cap, Watch, and immunity entries. The existing Skill Efficiency and Expertise rules reflect E49/G49 and B69:C71. The Watch and immunity entries retain their reference scope, including H15's warning that some enemies require more resistance. F8, F30 and F32 retain their ambiguous Prototype annotations, and F19 has no reported Prototype cap. E12 remains the printed roll cap, with the separate G12 calculation note retained.

The confirmed runtime gap was attachment of the class rule during item definition registration. Live GT applied it to launch templates and linked named or exotic weapons but omitted all 153 imported base weapons. The existing rules now also apply to those base weapons using their explicit Weapons class and Attribute Info E3:F9. The two named weapons with statistics but no named detail remain outside this base import. This preserves the documented distinction between a class roll cap and innate Headshot Damage, the existing Rifle reconciliation, and the absence of a Pistol secondary core. The generation contract still permits omission of optional class rolls. Prototype limits remain catalog values for the documented classes.

`testImportedBaseWeaponAttributeCapsAfterReload` generates and snapshot-reloads all 153 affected definitions. It checks the standard and Prototype reference caps, innate Headshot Damage, acceptance of the documented standard cap, rejection above it, and survival of valid comparison stats on reload. The existing Skill Efficiency and Expertise tests verify their scaling and eligibility rules.

### Skill Info mechanics and charge timing reconciliation

The Skill Info sheet lists the 43 Gadget variants' Expertise annotations and a damage-attribute matrix. Its 23 check marks are embedded images. The retained and linked snapshots agree on their positions and image content in M37:U53. GT now retains the marked Explosive Damage, Damage to Armor, and Damage to Targets Out of Cover attributes on the 17 listed variants, with row evidence and Magritte descriptions. A blank or unlisted entry carries no positive claim. The matrix provides applicability evidence. Damage composition and per-effect exceptions remain unspecified.

Skill Info R10 describes Restorer Expertise as +1 second of duration per grade, while the Skill List M117 describes +1%. Live GT uses the latter percentage and retains the separate, unresolved discrepancy in this audit. The Skill Info summary supplies no cooldown durations or charge-consumption schedule, so GT uses Skill List D161:K162, D169:K170, D178:K179, and D184:K185 for Chem Launcher ammo capacity and cooldown. Those cooldowns were exposed numerically but omitted from the in-cover Skill Haste calculation. Crunch Time now applies the documented 10% to those timing tracks through the same haste conversion used by Gadget cooldowns and refills. Capacity and charge spending stay separate.

`testSkillInfoDamageMatrixAfterReload` generates and reloads all 17 listed variants, then checks the workbook evidence and all 23 marked attributes. `testChemLauncherAmmoCooldownWithCrunchTimeAfterReload` generates, equips, and reloads all four launchers and verifies their timing and capacity in and out of cover, at Utility 0 and 1, and after perk removal.

### Weapons sheet core stats, magazines and mounts

Live GT matched the workbook's RPM, base magazine size, empty reload time, Level 40 damage and optimal range for the 180 base definitions checked. The reloaded inventory sweep now verifies those values for the restored base weapons and checks the original mount notation. The F-column modded capacities remain comparison figures. Effective magazine capacity uses the base and the actual installed attachments. The N-column missing-slot markers and locked mounts retain their existing semantics. Slot counts and the long-rail marker do not establish exact replaceable mount interfaces. The asterisk and slash remain unresolved where the workbook gives no slot interpretation.

The Weapons sheet also contains Bullet King's annotated magazine value. E97 gives 100* and P97 explicitly confirms the internal 100-round basis. The live numeric importer previously rejected the annotation, leaving no base magazine value. GT now resolves that specific documented cell to 100 while preserving its raw text. The existing Bullet Hell test verifies the effective capacity from the mod evaluation after generation, equip and reload. Bullet Hell's existing no-reload and 100-hit trigger are independent of the internal capacity. Reserve quantities remain unspecified.

### Final migrated-sheet reconciliation

The retained and linked balance workbook snapshots matched across the twelve migrated sheets, from Weapons through Weapon Mods. The final live check resolved 457 weapon references to 317 definitions, 67 Weapon Talents references, 46 Gear Talents references, 28 Gearsets, 37 Brandsets, 43 Gadget variants with 270 tracks and 23 Skill Info damage markers, and 100 Specialization perks. The existing suites cover the Attribute Info cap and scaling rules, named gear mechanics, attachment stats and typed sockets, and generated item reload. These checks are bounded by the documented profiles and combat cases.

Weapon Mods D87 and Specializations H35 both say the Linked Laser Pointer applies Pulse to the aimed target. H35 identifies a long underbarrel rail. Live GT already checked rail fit and the Technician unlock but carried the pulse as descriptive text only. Installed mod evaluation now emits a typed Pulse application for an explicit aim event on the weapon carrying that attachment. It retains the source text and supplies no duration. The workbook leaves acquisition of the aim target, refresh, range, and Pulse lifetime unspecified. The caller supplies the aim event and decides when the target is pulsed.

`testLinkedLaserPointerPulsesAimedTargetAfterReload` generates and reloads weapons with test-supplied typed rails. It checks the Technician unlock, rejection on a short rail, no effect from an unmodified weapon or a missing target, and the Pulse effect on the aimed target. The test then drives the existing Flatline rule with that application. The fixture does not establish the actual replaceable rail of a workbook weapon.

### Linked Laser Pointer timing, range and weapon fit

The retained and linked workbook snapshots agree on the cited cells. Weapon Mods D87 and Specializations H35 confirm Pulse on aim and the long underbarrel requirement. Neither entry gives a Pulse lifetime, distance limit, or refresh rule. Weapons P21 identifies the long-rail marker without naming the mount it describes. For example, the M870 Express entry at N171 reports a long rail without identifying it as a replaceable underbarrel. Its Linked Laser Pointer fit remains unspecified. The PP-19 entry at N118 carries the missing-underbarrel marker defined at P17, which does establish incompatibility.

Live GT already applies Pulse to an explicit aim target through the installed attachment and requires a compatible typed socket. Runtime behavior remains unchanged. The reload regression now also attempts installation on a generated PP-19 with its catalog mount layout and verifies rejection after snapshot reload. The positive and short-rail controls continue to use explicit test sockets. Pulse duration, range, refresh, and positive weapon-specific fit where the workbook gives only the generic rail marker remain open.

### Linked Laser Pointer fits observed in game

The [Weapons section of Richard Devine's Heartbreaker build](https://www.windowscentral.com/gaming/division-2-heartbreaker-build#section-weapons-kingbreaker-dark-winter-and-busy-little-bee), published 25 January 2024, documents firsthand use of the Linked Laser Pointer underbarrel attachment on Kingbreaker and Dark Winter. Both named weapons have the generic long-rail marker in the workbook (Weapons N59 and N131). The in-game use identifies the mount as a replaceable long underbarrel rail when read with the attachment requirement in Specializations H35.

GT previously had no typed mount registered on either definition. It now registers the confirmed underbarrel socket for those exact named weapons. The registration makes no compatibility claim for their base variants or for other weapons with the generic marker. `testLinkedLaserPointerFitsConfirmedWeaponsAfterReload` generates each named weapon, unlocks and installs the attachment through the inventory service using the production catalog, reloads the snapshot, and checks Pulse on an explicit aim target. The fixed-attachment reload regression verifies factory mounts independently of replaceable sockets. Pulse duration, range, and refresh remain open.

### Long underbarrel rails reconciled with the compatibility sheet

The [Division 2 Collections Sheet, Weapon Mods Compatibility](https://docs.google.com/spreadsheets/d/e/2PACX-1vT9cuFYaxTl1zwVpNkcPLIFq1aI8vzdm_GEVi7kff_23oO7qEEbihitnb_JiWcxq3x5Cpjhp9xe9LCr/pubhtml#gid=471845585) has 97 Long entries in the Underbarrel group (column L). The older sheet supplies the rail type. The balance workbook supplies the exact weapon and long-rail marker in column N, plus the Linked Laser Pointer's mount requirement in Specializations H35. The sheet predates Technician, so this is a cross-source rail match and a GT fit test.

Seventy distinct definitions match both sources, including ACR, Police M4, and M870 Express. The retained and linked balance workbook snapshots agree on all 70 weapon names and mount annotations. Live GT had no underbarrel socket on any of the 70. The matched reference pairs are retained in `CIWorkbookModData class>>confirmedLongUnderbarrelRailReferences`. The seven spelling matches are the two FA SA-58 Para entries (FAL SA-58 Para), Tactical Mk16 (Tactical Mk 16), the two Vector SBR .45 APC entries (.45 ACP), and the two SRS-A1 entries (SRS A1). Replicas are matched independently. The other 27 historical Long entries lack a matching explicit long-rail marker in the balance workbook or an unambiguous variant match. Their current Linked Laser Pointer fit remains open. Kingbreaker and Dark Winter retain their independent in-game evidence.

The catalog installs typed replaceable underbarrel sockets for the 70 matches. The reload test generates each weapon, unlocks and installs the Linked Laser Pointer, reloads the owned snapshot, and checks Pulse on the aimed target. The existing ACR/Flatline test uses its production socket and still tests rejection for a short-rail fixture and the workbook-confirmed PP-19. Pulse timing, distance and refresh remain unspecified.
