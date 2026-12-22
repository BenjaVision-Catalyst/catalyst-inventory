# Catalyst Inventory

`BVC-Inventory-Core` owns portable Inventory rows, item summaries, and
owner-scoped storage for what players currently carry. Catalyst Gear owns
equipment definitions, generation, and gameplay. Inventory passes carried
objects into a Gear encounter through `CGInventoryEncounter` in
`BVC-Gear-Inventory`.

Open **Catalyst task guide** in the BenjaVision Catalyst DevKit book in GT.
Start with [carried state and Gear](#catalyst-gear-and-carried-inventory),
[authenticated paging](#paged-gear-backed-inventory) or
[catalog authoring](#authoring-the-thatgame-catalog).

## Install and verify

The GT DevKit loads the `Development` group of the `CatalystInventory`
Metacello baseline from `src`. It includes Inventory Runtime, Catalyst
Gear Runtime and its Inventory integration, the ThatGame catalog, the Gear
simulator, and the development tests.

For a core-only installation, load the `Core` group in GT or
`rowan/specs/CatalystInventoryCore.ston` in Rowan. Verify the installation by
resolving `CIInventoryComponent`.

The GT groups `CatalystGearSimulation` and `CatalystGearTests` load the
current simulator and Gear tests. [ThatGame catalog coverage](docs/thatgame-catalog-coverage.md)

The [Unreal companion plugin](https://github.com/BenjaVision-Catalyst/catalyst-inventory-ue-plugin)
owns Unreal presentation and ACF integration. Edit plugin source in that
repository. ThatGame58 stages Gear as a sibling plugin. Compare its installed
receipt with the host lock before testing FirstPlanet.

Use `ThatGame.Inventory.ActiveGateway` with the paged fixture to check that the
mounted view follows profile revisions, preserves selection across pages and
displays only the verified subject's data. Run native GT qualification under
`CCNativeMcpLease` with one independent Runtime owner through cleanup. Wait
outside GT for the completion marker before inspecting results.

## Saved sets and persistence

The authenticated Inventory qualification gateway supports Create for Gear
Sets and Outfits. Operation 104 accepts one byte, 0 for Gear Sets or 1 for
Outfits, and derives the owner from the verified session. The Inventory service
assigns the next available name, captures the owner's equipped slots, and
returns the updated Magritte profile. Without a snapshot path, saved sets live for the lifetime of the service.

For GT inventory persistence, set `CIInventoryConfiguration>>inventorySnapshotPath:`
to a file on storage available to the authoritative Inventory service after a
restart. The service commits inventory rows and storage allowances on each
change. Use one authoritative service per snapshot path. Generic versions 1, 2 and 3 remain readable. Version 4 adds world storage. Files containing retired workbook objects
require an explicit migration before use with the current runtime.

### Host-owned storage checkpoints

The Inventory service stores player and chest rows together. FirstPlanet
checkpoints hold placement, kit identity, capacity and access rules. The verified Gateway subject owns the namespace. Only a configured
snapshot store accepts these operations. The same Inventory lock protects
checkout and save. A write replaces the whole snapshot by rename and restores
the previous in-memory maps on failure. Keep one service per file.

Use a JSON array as the request body. All successful replies have status zero.

| Operation | Fields | Reply |
| --- | --- | --- |
| 118 | Device key | JSON array of revision, checkpoint string and exclusive writer token. A new checkout invalidates earlier writers for this owner and key. Revision zero means absent. |
| 119 | Device key, writer token, expected revision, 32-character request ID, checkpoint string | New revision in decimal. An identical retry of the latest write returns that revision. A changed retry, stale writer or stale revision returns 409. |
| 120 | Intended host's verified account ID | A one-use ticket for the calling guest, valid for 60 seconds. |
| 121 | Ticket | The guest's verified ID as UTF-8, only for the intended host. An invalid ticket returns 403. |

Writer tokens and guest tickets expire when the worker restarts. They are
separate from inventory and saved-set identifiers. FirstPlanet uses operation 123 for item transfers. The host reads the
catalog with `list`. The player requests a short-lived `intent` or `drop`
ticket. The host supplies the current writer token to redeem it after
checking range and access. A collector receives the dropped stack once
through `collect`. Full Access viewers receive summaries and Drop Box
viewers receive no contents. The Gateway checks the saved permissions and
applies pickup stacking in the same snapshot write as the source debit.
Format 6 replaced embedded ACF stacks with Inventory rows. Format 7 keys
placements by kit GUID, retaining existing stock identifiers. Player records
track issued and unspent kits. A verified placer can own several devices
with different limits and access rules. For operation 123, identify the
device by its kit GUID for list, move, drop and collect. The upgrade
retains the old checkpoint for recovery. This supports a trusted listen host. A public economy needs a
trusted server and independent admission controls.

Run `CIStorageGatewayTest` in GT for ownership, ticket expiry on use,
stale writes, restart and coexistence with building stock. The FirstPlanet
host provides the end-to-end two-player restart test.

### Equipping a saved set

Equip uses operation 105 with the saved-set UUID as a UTF-8 payload. The
service resolves the set within the authenticated player's Gear Sets and
Outfits, skips slots already correct, and preserves slots whose saved item is
missing or can no longer equip there. It also preserves an item currently in
one of those slots when the set requests it elsewhere. An in-memory Inventory
producer can provide `availableEquipmentSlotIdentifiers:` on an item row
when its eligible slots change. Older rows use the server-captured slot as
evidence that the item fits. The response refreshes the equipped items in
the profile.

Overwrite uses operation 106 with the same saved-set UUID payload as Equip.
The service captures the authenticated player's currently equipped slots for
the set's kind and replaces its snapshot in place. It keeps the set's ID,
name, and order and returns the updated profile.

Delete uses operation 107 with the saved-set UUID. It removes the selected
entry from the authenticated player's Gear Sets or Outfits and returns the
updated profile. Equipped items stay in place.

Rename uses operation 108 with the 36-byte saved-set UUID followed by the
UTF-8 name. The service trims the name, accepts 1 to 48 UTF-16 code units on
one line, and rejects case-insensitive duplicates within the selected Gear
Sets or Outfits list. The profile reply keeps the set's ID, position, and
saved slots.

The migration ledger retains the workbook evidence and launch decisions.
The workbook implementation and its qualification modes are available in
the archived source revision. [Migration ledger](docs/thatgame-catalog-migration.md) · [Archived source](https://github.com/BenjaVision-Catalyst/catalyst-inventory/tree/fcb094c484b1da9b69de2171af49dfb9c84ee29e)

## Catalyst Gear gadget cooldowns

Set `CGGadget>>cooldownDuration:` to a positive duration in seconds before
equipping the gadget. Pass confirmed server seconds to
`CGGearSet>>equip:in:confirmedAt:` for a slotted build or to
`equippedItems:confirmedAt:` when replacing an equipment list. Each newly
equipped instance starts a full cooldown. An instance that stays equipped keeps
its timer, and removing it discards the timer. When equipment arrives without a
timestamp, the gadget is unavailable and its full countdown begins at the next
confirmed server time.

Read availability with `isGadgetReady:` and seconds remaining with
`gadgetCooldownRemainingFor:`. Confirmed gameplay events advance the clock.
Use `advanceConfirmedTimeTo:` when the server supplies time without an event.
The gear set checks readiness on `#gadgetDeployed`. The host sends a
`#gadgetCooldownStarted` event with the equipped instance as its source when
that gadget's lifecycle calls for the next cooldown.
Send `#gadgetDeploymentEnded` with the same instance when the deployment
ends. Read the confirmed deployment state with `isGadgetDeployed:`.

## Catalyst Gear specializations

Register the authored `CGSpecialization` in `CGCatalog` and use that same
object as the `requiredSpecialization` of any gated equipment. Apply the
server's selection with `CGGearSet>>selectSpecialization:confirmedAt:`. Pass
`nil` to clear the selection.

`configuredItemAt:` reports the slot assignment. `equippedItemAt:` reports
the item available for gameplay. An inactive specialization leaves gated gear
assigned but shows it as missing from the equipped slot. Use
`activeFittingAt:in:` to see the mod available for gameplay. Inactive mods
stay fitted and contribute no stats or gameplay effects.

Gated gadgets are unequipped when their specialization becomes inactive.
Selecting that specialization again allows the player to re-equip the gadget
and start a fresh cooldown.

## Catalyst Gear progression

Keep one `CGPlayerGearProgression` per player and attach it to each of the
player's gear sets with `playerProgression:`. The profile records the server's
player level, confirmed use by item type, and earned expertise by catalog item.

Author a `proficiencyTarget:` on each participating item type. The host sends
`CGItemUseEvent confirmedFor:amount:at:` for an equipped instance, using the
same units as the target. Confirmed use counts toward proficiency at any
player level.

`awardExpertiseLevel:forDefinition:` requires player level 100, proficiency
with the item's type, and an authored `maximumExpertiseLevel:`. All instances
of that definition share the player's expertise. Use `shareExpertiseWith:`
when authoring a balance revision of the same item.

Gameplay rules can read the build's `expertiseLevelFor:` and the instance's
`itemLevel` and `tier`.

## Catalyst Gear item levels and tiers

ThatGame equipment drops keep a normalized level from 0 through 1. The standard
wearable pool rolls that level once using the loot source's progression profile.
Levels 0.25, 0.50, and 0.80 mark the start of Specialized, Superior, and High-End.
Named wearables use the same bands. Classified wearables retain Tier 5 and
use their level to calculate armor. All Exotic equipment is Tier 6 and has
normalized level 1.0. Exotic armor and new attribute rolls use that level.

| Tier | Name |
| --- | --- |
| 1 | Standard |
| 2 | Specialized |
| 3 | Superior |
| 4 | High-End |
| 5 | Gear Set |
| 6 | Exotic |
| 7 | Prototype |
| 8 | Artisan |

Brand Set definitions allow tiers 1–4 by default. Classified Set definitions
use tier 5. For definitions without set membership, tiers 1–4 are available by
default and Exotic, Prototype, and Artisan can be authored through
`allowedTiers:`. The same method can narrow a set member's allowed tiers.

Generate equipment through the released catalog with
`generateItem:atNormalizedLevel:using:requests:` or use ThatGame's
`drawProgressionWearableFrom:endgame:using:requests:` for ordinary loot.
Use `drawEquipmentFromPool:atNormalizedLevel:fixedTier:using:requests:blueprints:`
to draw from a released equipment pool. It checks blueprint, tier, and
roll-request eligibility before choosing by weight.

For each variable attribute, the normalized level moves a window covering 40%
of the authored range. At level 0 the window runs from the authored minimum
to 40% of the range. At level 1 it runs from 60% to the authored maximum.
The window moves continuously, so adjacent tiers overlap at every cutoff.
Fixed values keep their authored magnitude. New rolls save both their value
and their generation bounds, and existing rolls retain their original values
and authored maxima.

The explicit integer-level and tier APIs remain available to existing
callers and simulations and use the authored ranges. Exotic equipment receives
level 100 on that scale.

Each wearable type authors a balanced armor maximum in the catalog.
Brands and Classified sets can author a multiplier, and a wearable
definition can override the inherited value. ThatGame validates the
effective multiplier against its 0.95–1.05 range. Armor starts at 10
percent of the adjusted maximum and rises with increasing gains to
reach that maximum. `armorAtExpertiseLevel:` gives the item breakdown. Expertise scales the
base. The blue core enters the loadout through its existing flat stat
contribution. The Inventory identity line uses the base and Expertise
sum. Full, opening, and paged Gear views carry the same values.

## Authoring the ThatGame catalog

Load the `CatalystGearThatGame` group to work on the catalog in GT.
`ThatGameCatalog buildCatalog` builds and validates a fresh catalog from
source. Add each definition as a method in its authoring class. For example,
the `healthDamage` method in `CGTGAttributes` defines a shared attribute.

```smalltalk
healthDamage
	<attributeDefinition>
	^ CGAttribute new label: 'Health Damage'; unit: #fraction; yourself
```

A base weapon family declares the attributes its items inherit. For
example, `CGTGAssaultRifles` defines its type and each of its weapons
in separate methods.

```smalltalk
assaultRifle
	<itemTypeDefinition>
	^ self baseWeaponType
		label: 'Assault Rifle';
		addFixed: #headshotDamage magnitude: 0.55;
		addMajor: #healthDamage maximum: 0.21;
		yourself

acr
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGWeapon;
		label: 'ACR';
		type: #assaultRifle;
		addFixed: #weaponDamage magnitude: 58896.5;
		addFixed: #rateOfFire magnitude: 650;
		addFixed: #magazineCapacity magnitude: 30;
		addFixed: #reloadTime magnitude: 1.91;
		addFixed: #optimalRange magnitude: 31;
		addSocket: 'Underbarrel' interface: #longUnderbarrelRail;
		yourself
```

The builder discovers tagged methods in the classes listed in
`ThatGameCatalog class>>definitionSources`. It binds each method selector
to the object it builds, so `#healthDamage` resolves to that build's shared
attribute and `#assaultRifle` resolves to its weapon type. Names must be
unique in a build. Unknown and duplicate names report the source method.
The lookup exists during the build. The catalog receives completed objects
with direct references and validates the resulting definitions.

Use `CGPoolSpec` with `<poolDefinition>` for shared attributes or talents,
and `<itemPoolDefinition>` for pools that reference items. Item pool members
can be given as a name or a name-to-weight association. For a loot source,
use `lootFrom:requiringBlueprint:weight:`. A member defaults to weight 1,
and a zero weight excludes it from random draws. The chance for each eligible
member is its weight divided by the sum of eligible weights. The same item
can have different weights in different pools.

Factory attachments are authored with `<modDefinition>`, then referenced from the
item's socket by name. Use `addSocket:interface:` for a replaceable socket.
A mod can declare `requiredSpecialization:` with the specialization method
name. For an ordinary option such as an Auxiliary flag,
`configure:` receives the new type or item and uses its existing setters.

Use `comment:` for descriptive text on a labelled Gear definition. Item,
item type, pool and talent specs carry that text into the built catalog.
Give each ThatGame talent its own comment with the values of that
definition. Publishing a ThatGame catalog requires a comment on every
talent.

Use `addTalentPool:` on a type to declare a shared talent slot for its
items. An individual item's explicit talent slots supply its own selection
policy. The factory accepts a `CGTalentSelectionRequest` for that slot.
For weapon calculations, `CGWeaponStatContext` carries the relevant
magazine, distance and target facts. Runtime effects from confirmed shots
use `CGWeaponShotEvent`. Timed talents read confirmed hit facts from
`CGWeaponHitEvent` and the pre-reload round count from
`CGWeaponReloadEvent`. `CGGearSet` tracks each window for the carried
weapon and evaluates its expiry against confirmed server time.
Stacking talents also use the headshot fact on `CGWeaponHitEvent` and the
previous suppression fact on `CGWeaponSuppressionEvent`.
Status talents use `CGWeaponStatContext>>targetStatuses:` for damage
calculations and the defeat fact on `CGWeaponHitEvent` to arm a status.
The next confirmed hit issues an `applyStatus` effect for the host.
Spike and Reformation use the headshot fact on `CGWeaponHitEvent` to
start a window. Query Gadget Damage or Gadget Repair with the carried
gadget as the `CGStatContext` source item.
In Sync also reads confirmed `#gadgetDeployed` and
`#gadgetDamagedEnemy` events. Use the carried gadget as the event source
and include the enemy target for damage. With an equipment layout,
gadget actions activate the talent on the active handheld weapons.
Streamline uses the build's confirmed gadget deployments and cooldowns.
Set `CGStatContext>>combatMode:` to `#pve` or `#pvp` to select its profile.
For Measured, set `CGWeaponStatContext>>magazineCapacity:remaining:` with
the effective magazine capacity and rounds remaining before the shot.
For Strained, send confirmed `#weaponFiringStarted` and
`#weaponFiringStopped` events with the carried weapon as the source.
Send the stop whenever the firing interval ends.
Stabilize counts each confirmed `CGWeaponShotEvent`. The same confirmed
firing stop starts its reset timer.
Steady Handed counts confirmed `CGWeaponHitEvent`s. At the threshold it
issues `#refillMagazine` for the carried weapon. The host applies the
refill and confirms `#magazineRefilled` through the issued effect.
Pummel uses the same refill effect when a confirmed weapon hit completes
its defeat streak.
Overflowing counts confirmed `CGWeaponReloadEvent`s from empty. At the threshold it
issues `#grantBaseMagazineCapacityMultiplier` for the carried weapon.
The host applies that multiplier to the base magazine capacity and
confirms `#baseMagazineCapacityMultiplierApplied` through the effect.
Frenzy uses `CGWeaponReloadEvent class>>confirmedFrom:magazineCapacity:roundsBeforeReload:at:`.
Supply the weapon's effective magazine capacity at the reload.
Fast Hands counts confirmed critical hits. For Soft Spot, send a
confirmed `#weaponWeakpointDestroyed` event with the carried weapon
as its source and the destroyed weakpoint as its target.
For Breadbasket, supply `headshot:` in the weapon stat context before
confirming the hit. Report the hit region on the confirmed hit to award
or spend stacks. Precision Strike uses the confirmed hit distance for
its triggers and the stat context distance for its damage bonus.
Preservation issues `#repairArmor` for the wearer represented by the
equipped build. The value is a `CGArmorRepair` with a fraction and a
duration in seconds. The host starts the repair and confirms
`#armorRepairStarted` through the effect. For Salvage, include the
server's `#refillSample` in the confirmed defeat facts. A successful
check issues the shared `#refillMagazine` effect.
Send a `CGWeaponSwapEvent` for a confirmed swap between equipped weapons.
When both weapons have Back and Forth, use
`confirmedFrom:to:applyingTalentFrom:at:` to select the source.
For Determined and First Blood, send the confirmed shot before resolving
the hit's damage. Include `#targetIsEnemy` and, for a scoped shot,
`#scopeMagnification` in the shot facts. Apply the issued headshot
adjustment and pass it as the cause of the resulting `CGWeaponHitEvent`.
First Blood also uses `#weaponStartedOutOfCombat` and confirmed reloads
with both the magazine capacity and the final round count.
For Boomerang, confirm the round return through the issued effect.
For Brazen, supply `#pelletsOnTarget` for one enemy and `#combatMode`
in each confirmed shot's facts. When resolving damage, call
`CGGearSet>>calculateStat:base:context:forShot:` with the confirmed shot
to include its recorded one-shot modifiers.
Submit status applications to the applying player's build with
`CGStatusAppliedEvent`. When it returns `#modifyStatusApplication`,
multiply the unadjusted status damage and duration by the effect's value.
Include the issued cause when confirming an application requested by Gear.
Submit confirmed grenade damage with `CGGrenadeDamageEvent` and the
weapon credited by the host. Sledgehammer's returned mark can be used by
any source attacking that target. Resolve the latest mark through
`CGTGSledgehammerMark class>>activeOn:at:fromEffects:` and query its damage
or movement multiplier at the confirmed server time.
For Future Perfect, use the build's Gadget Tier stat at the confirmed
server time and pass its value as `#gadgetTierBeforeDefeat` on the hit.
A returned `#overchargeGadgets` effect gives the duration in seconds from
the triggering defeat. For Vindictive, report `#targetStatusAffected`,
`#attacker` and an ordered list of `ally -> distanceInMetres` pairs in
`#allyDistances`. Pass the resulting grants to the recipient build's
`calculateStat:base:context:applyingTimedEffects:` at its confirmed server
time for both critical-hit stats.
For Blossom Harvest, supply the target's combined current and maximum
armour and health immediately before resolving damage through
`CGWeaponStatContext>>targetArmourAndHealthRemaining:maximum:`.
Confirm completed cover-to-cover moves with `#coverToCoverCompleted`
and use the active weapon as the event source for Swift. Bellringer
returns a `#playWeaponCue` effect with `#bellringerHolidayMusic` when
it fires. The host maps the cue to its audio asset.
For Primer Rounds, include the confirmed positive `#damage` in Firestarter's
hit facts. Pass its timed effect to the target's Burn Resistance stat
calculation. Gear uses the latest active application for that target.
The Mop emits `#restoreArmor` with the fraction of maximum armour to
restore immediately. The host can confirm it with `#armorRestored`.
For Cooler, confirm `#weaponAllyHit` with Cooler as the source and the
ally as the target. Pass the resulting grant to the ally's Hazard
Protection calculation. The grant answers `stacksAt:` on the confirmed
timeline.
For a confirmed scoped shot, supply the actual `#scopeMagnification`.
Pinprick's compatible optics expose their magnification on the fitting.
Oh Carol emits `#playWeaponCue` with `#ohCarolTwinklingLights` when a
confirmed shot includes `#atNight -> true`.
Calculate Quickstep's Movement Speed with `CGMovementStatContext`.
Report whether another movement bonus is active. Gear applies Sport
Mode while Quickstep is drawn and the supplied fact is false. The
Kard's Gadget Tier contribution follows the same active handheld slots.
Report `#hitZone` as `#head`, `#body`, or `#leg` for Chameleon and
confirm combat exit with `#weaponLeftCombat`. St. Elmo's Engine returns
`#loadShockAmmo` for a charged magazine load. Supply the actual hit
damage and eligible ally recipients for Caduceus. Capacitor's weapon
stat query takes the effective Gadget Tier on `CGWeaponStatContext`.
Submit incoming damage for Tenacity through `CGIncomingDamageEvent`.
Subtract the returned `#deferDamage` amount before settling the hit.
Feed the encounter's confirmed server ticks through
`receiveConfirmedTimeTickAt:` and settle any `#settleDeferredDamage`
effects. For The Bighorn, confirm `#weaponScoped` and `#weaponUnscoped`
when the scope changes and use `calculateStat:base:context:forShot:`
to resolve the recorded shot's damage. Pass Strega the nearby enemies
and their distances from the defeated target in `#nearbyEnemies`.

Ask `CGGearSet>>usesMagazineFor:` before debiting ammunition. Bullet
King fires from reserves. Apply `#replenishAmmoReserves` to the listed
recipients, passing the wearer as `#attacker` and eligible allies as
`#allyDistances` on the confirmed hit. For Big Alejandro, supply
`#inCover` on a confirmed defeat and resolve the shot through
`calculateStat:base:context:forShot:` to use its recorded Cover Shooter
bonus. Report Iron Lung cooling with `CGWeaponCoolingEvent` and set
`#targetIsEnemy` on confirmed shots that hit enemies. Pakhan may issue
`#setLoadedMagazineCapacity` after a confirmed magazine load. Apply
the requested capacity and confirm it with the issued effect as cause.

Bluescreen issues a `#markDisruptedEnemy` effect for each mark or
refresh. Confirm that effect when its mark expires. Supply the
nearby hostiles for each marked enemy at full charge with
`CGNearbyEnemies`. Send gadget activations with
`CGGadgetDeployedEvent` and observed defeats with
`CGEnemyDefeatEvent`. A defeated weapon hit may carry the same
`#nearbyByTarget` observation. Apply the resulting `#applyStatus`
effects for their `durationSeconds`.

Supply Pestilence's snapshot of effective `#weaponDamage` on each
confirmed enemy hit. Its `#setPlagueDamage` effects replace the
damage profile for the carried weapon and target pair. Apply the
old profile up to the replacement time, then sample the new
profile with `damageFrom:to:` over confirmed intervals. An empty
profile clears the damage. Confirm the change using the effect as
its cause. On a defeat, provide eligible enemies in the desired
transfer order. The rule selects the first within range and
preserves the transferred stacks' remaining damage.

Backfire reads confirmed `#damage` on enemy hits. Its reload
can identify the `#wearer` and a `#viaParkour` exception using
`CGWeaponReloadEvent class>>confirmedFrom:at:facts:`. Apply an
issued Bleed using its `armorDamageFraction` over its
`durationSeconds` and confirm the status with the effect as cause.
Use the shot stat query for Backfire's recorded Critical Hit Damage.

For The Chatterbox, pass the enemies and their distances from the
wearer as `#nearbyEnemies` on a confirmed load. Supply
`#roundsRemaining` on a confirmed enemy defeat and include
`#magazineCapacity` if the loaded capacity differs from the
ordinary fitted amount. Apply `#restoreMagazineRounds` before
confirming `#weaponMagazineEnded` if the magazine stays empty.
For Lady Death, confirm movement intervals with
`CGWeaponMovementEvent` before the affected shots. Use the shot
stat query for its recorded damage and the regular Movement Speed
query for its current defeat bonus.

For Ouroboros, identify the wearer and combat state on
`CGStatusAppliedEvent`. Supply `#inCombat` on confirmed magazine
loads and shots. `#chargeMagazineStatus` describes the status and
number of charged rounds. Confirm any copied status with its issued
effect as cause.

Use one `CGTGGanglandMarks` object per server encounter. Route
Underboss enemy hits through
`confirmHitFrom:agent:target:inCover:at:in:` with the player's gear
encounter. The returned outcome contains the recorded shot for
`calculateStat:base:context:forShot:`. Report enemy defeats to that
same mark collection.

For Oxpecker, submit a `CGShieldDeploymentIntervalEvent` for the
weapon and deployed Shield. End each confirmed interval before
ending the deployment. Apply `#drainShieldHealth` as a fraction of
maximum health and `#repairShieldHealth` as points. When more than
one Shield is deployed, identify the affected one in
`#deployedShield` on the confirmed enemy hit.

Send a confirmed weapon melee hit with `CGWeaponMeleeHitEvent`
for Sandman. Apply `#defeatEnemy` and confirm it with
`CGEnemyDefeatEvent` carrying the issued effect as its cause.
For Overlord and Scorpio, supply `#pelletsOnTarget` on enemy shots.
Scorpio also needs `#pelletsFired` and accepts an optional
`#venomStacks` observation. Use `durationForBase:` with the host's
base status duration for Poison, Disorient, and Shock. Use the
timed stat query for the recipient's Movement Speed and Damage
Taken, supplying the active effects.

The ThatGame catalog authors independent normalized Accuracy and Stability
ratings in `CGTGWeaponHandlingTuning`. Existing models and their variants have
authored ratings, and weapons can override either value through
`baseAccuracy:` or `baseStability:`. A new weapon starts with its archetype
defaults. The ratings describe the same handling across archetypes.
Shotguns generally sit lower on the Accuracy scale, with room for individual
weapons to overlap. Factory fittings and talents apply their bonuses or
penalties through the stat rules.

For combat, `CGGearSet>>effectiveWeaponHandlingIn:` applies the build's
Accuracy, Stability and shared Weapon Handling contributions, then bounds
each effective rating from zero to one. Every archetype uses the same
aim profile. Zero Accuracy gives the widest spread and one gives the
tightest spread. Zero Stability gives the most recoil and one gives
the least. `weaponAimStateFor:` creates the state for a carried weapon.
Use its current reticle center and spread
radius for display, and sample a shot offset from the same cone before
recording the shot's bloom and recoil. Advance the state with elapsed game
time so its cone and recoil recover between shots. The Inventory Gear
inspector uses the same calculation for an item and its fitted mods, and
publishes the effective value and its maximum for each meter. The meters
show a fill over the fixed scale.

The published catalog stores and evaluates damage-retention curves. A weapon
or damaging tool can author `damageFalloffOverride:` in metres or in multiples
of its effective Optimal Range. Without an override, a confirmed ammunition
profile selects its curve on the tool type, falling back to the type default.
The Sheriff authors a flat full-damage curve. Projectile reach and pellet
hit counts are separate from damage retention.

For a confirmed shot, supply the server-observed distance in
`CGWeaponStatContext` and query
`CGGearSet>>calculateWeaponHitDamage:base:context:forShot:ammunitionProfile:`.
The Gear Inventory inspector resolves and publishes the same range profile
for the item's standard ammunition. UE plots those points on a 0–100%
retained-damage scale. Signature tools without an authored range profile
can supply an absolute curve when their design requires it.

Check `canFireOnTriggerEdge:of:` for Ruthless and Merciless. Pass
`#triggerEdge` on confirmed shots and resolve the direct shot
through the shot stat query. `#weaponExplosion` requests a
separate radial effect. Its value supplies `radiusMetres` and
`damageForWeaponDamage:`, taking Weapon Damage before the direct
shot amplifier.

Send `CGWeaponTargetScanEvent` for Diamondback's initial
enemies and when it requests a target scan. Include
`#nearbyEnemies` and `#targetSample` on confirmed reloads. Apply
`#guaranteeCriticalHit` to the recorded shot and use the shot
stat query for the marked hit's separate damage amplifier.

For Doctor Home, report marked enemy defeats from any source.
The rule issues `#spawnPartyArmorRepairPickup`. Confirm
collection with `CGPartyArmorPickupCollectedEvent` and the
affected party members' maximum armor. Apply the resulting
`#repairArmor` effects, each linked to the confirmed collection.

Bittersweet uses confirmed enemy headshots to build stacks.
On a friendly hit, report `#repairTargetKind` as `#ally` or
`#gadget`, supply the shot's `#damage`, and include the
`#gadgetRepairBonus` for an ally. Apply the resulting repair
and any timed Bonus Armor. Confirm a resolved
`#forceHeadshot` as a weapon hit carrying the effect as cause.

Use the weapon's `roundsPerTrigger` for The Ravenous. Submit
both outcomes in `CGTwinBarrelShotEvent` with `#shoulder`,
`#wearer`, and `#weaponDamage` before direct-hit multipliers.
An empty barrel target represents a miss. Resolve
`#dealPrimerDamage` separately from the triggering shot.
Set `armorPlateHit:` on the weapon stat context and use
`calculateStat:base:context:forShot:applyingTimedEffects:`
to include the eligible timed plate bonus at the shot's time.

For Vindicator, confirm `#weaponScoped` and `#weaponUnscoped`.
Send `CGWeaponTargetSectionsEvent` with the eligible sections
and a sample for a newly observed enemy. Pass the observed
`#bodySection` in a confirmed shot and use the shot stat query
to resolve any matching highlight.

For Sacrum Imperium, report uninterrupted scoped targeting
through `CGWeaponCrosshairEvent`. Confirm headshot defeats from
the wearer's weapon with `#combatMode`, or use
`CGEnemyDefeatEvent` with `#wearerDefeat`, `#headshot`, and
`#combatMode` for another confirmed source. Settle the Burn
effects and apply the timed Movement Speed contribution to
each tagged recipient.

For Dread Edict, pass `#roundsRemaining` on a confirmed
headshot defeat. The refill and reload use distinct effects.
Read both recorded damage bonuses through the shot stat query.
For Nemesis, report `#weaponChargeStarted` on trigger hold and
`#weaponChargeCancelled` when a charge is interrupted.
Check `canFireOnTriggerEdge:of:` before releasing and supply
`#triggerEdge` and `#chargedDamageFraction` on the confirmed
shot.

For Shroud, supply a `CGHostileRoster` of enemy objects and
their roles as `#hostilesInCombat` on a confirmed enemy shot.
For Mantis, report scope entry and exit, send
`CGWeaponFocusEvent` for observed targets, and include
`#targetingWearer`, `#headshot`, or `#weakpoint` on shots as
observed. For either weapon, pass the separate resolved
`#headhunterBonus` on the shot and give the shot stat query
the ordinary Weapon Damage base. The rule applies the
workbook's treatment of each component.

Mantis issues `#resetGadgetCooldown` for the selected Decoy.
When more than one is equipped, include `#decoy` on the
confirmed headshot defeat. As with other gadget actions,
report the deployment end and the cooldown start. Confirm
the issued reset with its original effect as cause.

For Liberty, apply `#repairShieldHealthFraction` against the
affected Shield's maximum health. Include the carried
`#shield` on the confirmed headshot when more than one
Shield is equipped.

For Whiplash, report confirmed weapon swaps and time ticks.
Apply `#reloadHolsteredWeapon` and `#reloadWeapon` to the
item references named by each effect. Confirm the reload
with the issued effect as its cause and report
`#weaponMagazineEnded` when the magazine empties.

For Busy Little Bee, report confirmed hostile hits and the
weapon swap. Use the shot stat query on the drawn weapon.
Supply the separate resolved `#headhunterBonus` when
applicable so its composition is recorded with the shot.

For Regulus, supply `#nearbyEnemies` with confirmed distances
from the defeated enemy. Apply the emitted blast to its
`eligibleEnemies`. Record the actual enemies reached through
`CGWeaponExplosionAppliedEvent` with the issued blast as
cause, then apply the returned Bleed effects.

Read Tempest's `fireMode` from its weapon definition. Report
Shield breaks through `CGGadgetBrokenEvent` and resolve shots
through the shot stat query.

Use one `CGTGMosquitoEncounter` per server encounter. Send
participating players' hits through
`confirmHitFrom:agent:target:facts:at:in:` and report confirmed
target defeats to the same object. Apply the issued forced
targeting effect with its duration. Set `damageLayer:` on the
Damage Taken stat context and supply the issued timed effect
to apply Mosquito's armor or armor-plate amplifier.

`validationErrors` lists catalog issues, and `validate` raises with the
complete list. ThatGame revalidates at publication before sealing the
definitions and switching the server's active release. Record migration
evidence and assumptions in the
[ThatGame migration ledger](docs/thatgame-catalog-migration.md).

## Catalyst Gear catalog releases

The server publishes a finished `CGCatalog` with `CGCatalogServer>>publish:`.
Publication seals the catalog and the authored definitions it references.
For a balance update, author a new definition or edit a copy. A new catalog
can reuse sealed definitions directly.

Start gameplay with `beginEncounterWithSlots:` or `beginEncounterWithItems:`.
The returned `CGGearSet` holds the active release at the time it was created.
Use its `catalogRelease` to generate new items or draw from a released pool.
Publishing a later catalog affects subsequent encounters.

A carried instance keeps its original item definition, rolls, talents, and
fittings when it enters any encounter. Its rules come from that definition.
When authoring a new revision of the same item, `shareExpertiseWith:` preserves
the item's shared Expertise across revisions.

## Catalyst Gear and carried Inventory

Inventory's item summary can hold the actual carried object with
`withCarriedObject:`. The read store's `carriedObjectsForOwner:` returns
those direct references from the player's current rows.

The server starts a pinned Gear encounter through
`CIInventoryService>>beginGearEncounterForVerifiedUser:catalogServer:slots:loadout:confirmedAt:`.
Provide a loadout as a map from slot objects to carried item instances.
`CGInventoryEncounter` keeps the requested reference for inspection and
reports missing assignments through `isMissingAt:`.

The encounter checks current Inventory before forwarding confirmed gameplay
events. Use `refreshCarriedItemsAt:` to apply a carrying change to the build
outside a gameplay event. Reapply the loadout to equip a returned item.
An item that stays equipped keeps its running gadget cooldown.

## Catalyst Gear simulator

Load the `CatalystGearSimulation` baseline group in GT. A `CGGearScenario`
selects the catalog release, server timestamps, and generation seed. Each run
starts with its own Inventory, encounter, and progression.

```smalltalk
| definition catalog release slot scenario |
definition := CGGadget new
	type: CGGadgetType new;
	cooldownDuration: 10;
	yourself.
catalog := CGCatalog new registerItem: definition; yourself.
release := CGCatalogServer new publish: catalog.
slot := CGEquipmentSlot accepting: CGGadgetType.
scenario := CGGearScenario release: release slots: {slot} startAt: 0 seed: 42.
scenario at: 0 do: [ :run |
	| item loadout |
	item := run carry: (run generateItem: definition atLevel: 40
		tier: CGItemTier superior requests: #()).
	loadout := IdentityDictionary new.
	loadout at: slot put: item.
	run applyLoadout: loadout ].
scenario at: 5 do: [ :run |
	run advanceClock.
	run gearSet gadgetCooldownRemainingFor: (run equippedItemAt: slot) ].
scenario run
```

The example's last `stepResults` value is 5 seconds of cooldown remaining.
Use `sampleStat:base:context:` to capture the value and its applied contributions.
`gameplayOutcomes` exposes confirmed events and issued effects. Script the
host's eventual completion with `confirmEffect:` to preserve its cause.

## Authenticated Gear loadout

Run `CGInventoryService` as the Gear-backed Inventory Runtime service, with
`inventorySnapshotPath` set for persistent equipment. The authenticated Gateway
application delegates operations 109 and 110 to `CGInventoryGateway` with the
verified Users subject. Operation 109 opens the wearable loadout with an empty
request. Operation 110 takes `[subject, itemId]` as UTF-8 JSON. The subject
must match the identity verified by Users, and the owned instance ID is limited
to 256 UTF-8 bytes. Gear derives the destination from the owned item's wearable
slot. Successful replies contain `[1, [[itemId, displayName, slot, equipped], …]]`
as UTF-8 JSON. The configured Inventory store accepts the loadout before a
successful equip reply is published.

The editor qualification uses `CGEditorEquipGatewayFixture` from the
`ConnectTests` group. The fixture seeds a Pointman instance from the actual Gear
catalog and uses separate Users identities for isolation checks.

### Paged Gear-backed Inventory

The Gateway gives Inventory and Gear the subject verified by Users. The
Inventory read gateway uses operation 112 for the opening view, 113 for a
collection page and 114 for one owned item's inspector. Gear uses operation
115 to equip with a compact loadout reply. Operation 103 remains the full
profile read for existing clients. The opening view carries equipped items,
their tile and inspector presentation, and saved sets. The read gateway
retrieves compact resource rows from Inventory. Gear applies compatibility
rules and supplies Gear rows and inspectors. Equipment tiles display the
number of compatible owned items for each slot, independently of the pages
already loaded. Opening and equip replies include the complete equipped item
projection, including inspectors. Collection pages use the requested collection
and cursor. Connect segments and reassembles the replies.

Architect's development playtest uses the same verified subject. Operation
116 takes an empty body and grants the two starter stacks once, then returns
their stack IDs, definitions, names and current counts. The positive stacks
appear under Building in the paged Inventory. Operation 117 takes the stack
ID, expected count and placement request ID, then returns the remaining count
after spending one block. Repeating the last successful placement ID returns
the same count. The depleted stack stays in the snapshot so reopening
Inventory cannot refill it.

### Player stack edits

Operation 122 uses the verified player and the same locked Inventory rows as
the resource pages and Architect. The JSON request is
`[sourceId, expectedCount, quantity, destinations]`. An empty destination
array splits a positive amount less than the source count into a new stack.
For Join, send ordered `[stackId, expectedCount]` pairs for the compatible
receivers visible in the player's loaded pages. Inventory enforces the
definition, stack type and capacity of each receiver. When space runs out
the remainder stays on the source.

Success returns one `[destinationId, previousCount, moved]` row per transfer.
A split has a previous count of zero. Malformed requests return 400.
Stale balances, missing rows and incompatible combinations return 409
without a partial write. On an unconfirmed edit, refresh instead of
replaying the request. A fully merged building starter stays at zero so
operation 116 cannot grant it again. This operation edits the player's
resource stacks only. Chest transfers use their own authority and grant.

The Gear inspector displays signs on attribute bonuses and penalties and
uses one decimal place for percentages. Health and Gadget Health use whole
points below 1,000 and one decimal place in thousands from 1,000 upward.
Armor Regeneration uses the same scale with a per-second suffix. Utility
cores show their fixed +1 value and Utility icon in the core attribute
section. The inspector labels the Weapon Damage Bonus attribute Weapon Damage.

Page requests carry a collection name and the previous continuation. The
empty continuation starts the collection. Each reply includes the next
continuation when more rows are available. Pages use keyset order by stable
item ID within their group and a bounded encoding budget. A page can shorten
to fit that budget. Every request scopes the query and the item lookup to
the verified user.

### Standard weapon attribute rolls

Weapons and sidearms choose their minor attribute at random from a shared
pool of offensive, defensive and utility attributes. Each eligible attribute
has an equal chance to be selected. The item's normalized level determines the
roll window within that attribute's authored bounds.
