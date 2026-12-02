# ThatGame catalog migration ledger

Record the source, the authored definition or builder method, decisions about
missing or conflicting evidence, and the corresponding GT check for each
migration batch. Keep this evidence here when retiring the workbook code.

## Shared definitions

| ThatGame definitions | Source and decisions | Verification |
| --- | --- | --- |
| Weapon classes and the Weapon Base Stats pool | Weapons sheet and `CIWorkbookWeaponData class>>registerWeaponStatistics:detail:kind:identifier:in:`. The pool groups damage, rate of fire, magazine capacity, reload time, and optimal range for authoring. It supplies no roll rules or values. Pistols use the agreed Auxiliary restriction. | GT builds independent catalogs and generates an authored rifle with a reference to the catalog's Weapon Damage attribute. |
| Other shared attribute definitions | Attribute Info, Brandsets, Skill List and the legacy attribute definitions. Percentage values are authored as fractions. Utility is a count, separate from the item's tier. The starter definitions carry units and leave item values, roll ranges, and caps to the relevant content batches. | GT validates the registered attributes and their units. |
| Weapon Damage and Magazine Capacity calculation rules | Use the agreed separate Weapon Damage and Total Weapon Damage groups. Within each group, bonuses add. Magazine Capacity starts from base capacity and receives flat increases, such as the extensions in Weapon Mods. | GT checks that the rules refer to the catalog attributes and that the two damage groups combine as expected. |
| Gear slots and gadget families | The regular gear registrations in `CIWorkbookFamilyData` cover mask, backpack, chest, gloves, and kneepads. Skill List and `CIWorkbookGadgetData class>>registerIn:` supply the 12 gadget families. Holsters were outside the legacy migration. | GT validates the built catalog. Each authored gadget must specify its initial cooldown before publication. |
| Selected weapon mount interfaces | Weapon Mods and `CIWorkbookModData class>>weaponAttachments`. The current starter set covers known optics, underbarrel and magazine interfaces. Compatibility and factory lock decisions belong to individual mounts and mods in later batches. | GT generates an authored weapon whose socket and compatible mod share the registered interface object. |
| Selectable specializations | Specializations and `CIWorkbookSpecializationData class>>registerIn:`. The six selectable trees are present as shared definitions. Universal is the shared perk track. Perks and rewards are pending. | GT validates the shared definitions. |

The existing [workbook behavior audit](workbook-behavior-audit.md) contains the
original cell references and prior behavior decisions. Use it as migration
evidence and record new decisions here as entries move into Catalyst Gear.

## Base weapons

This batch migrates 174 base weapons from the retained Weapons sheet data in
`CIWorkbookWeaponData`. The roster excludes rows joined to Weapons Named +
Exotics and the unmatched named rows Stack Broker and Adrestia. The older
180-row core-stat check also included six exotic launch definitions
(Bluescreen, The Chatterbox, Scorpio, Doctor Home, Nemesis, and Liberty).
The legacy Pathfinder and Relay are separate launch fixtures outside this
workbook roster.

| Data | Evidence and decision |
| --- | --- |
| Base weapon stats | Weapons columns D, E, G, H, and M supply RPM, base magazine rounds, empty reload seconds, Level 40 damage per hit, and optimal range in metres. All five are fixed attributes. Level 40 damage is the starting reference value. Level and tier scaling are pending. The name `1886.0` is formatted as `1886`, matching the legacy launch definition. |
| Innate Headshot Damage | Weapons column O and class summary P2:R8 give the class values. The prior audit reconciled the Rifle value to 80% with TUY8S3.2, superseding the earlier 60% reference. Marksman rifles retain an explicit innate zero and roll Headshot Damage as their class attribute. |
| Major rolls | Attribute Info E2 gives the 15% Weapon Damage Bonus ceiling. E3:E9 gives each class's second major cap. Use 34% Critical Hit Damage for Rifle as reconciled in the prior audit. Pistols have the damage roll and no class roll. Damage Bonus applies in the Weapon Damage calculation group for the weapon that rolled it. |
| Minor rolls | Attribute Info E10:E22 supplies the shared pool and per-attribute ceilings. Use the printed 9.5% Health Damage roll cap from E12. G12 gives a separate calculation note. Range, magazine size, and rate-of-fire rolls are fractions, represented separately from the fixed metre, round, and RPM values. |
| Generation assumptions | Author one minor slot per base weapon and exclude the class's major attribute from its minor choices. Use the documented standard/high-end caps as hard ceilings for tiers 1–4 and the factory's existing default zero minimum. Actual lower-tier maxima, roll minima and tier distributions are unspecified. Prototype ceilings in F2:F22 remain reference evidence for a future tier-specific policy. F8 is ambiguous and F19 is blank. |
| Auxiliary | Pistols use the agreed Auxiliary restriction. Sawed-Off Double Barrel follows the source's Shotgun category and the legacy normal weapon assignment. A special Auxiliary assignment would require an explicit ThatGame decision. |
| Locked factory mounts | Weapons P63 fixes the Stoner LAMG muzzle at +30% Stability. Weapons P70 and Weapon Mods D8 fix the HK GR9 optic at +5% Critical Hit Chance. Both are locked fittings and their bonuses apply to the attached weapon. |
| Other source columns | F and I:L supply modded or derived comparison figures. Column N describes mounts and does not establish exact compatibility on its own. Replaceable sockets and their compatibility, named/exotic items, talents, and loot tables belong to later batches. |

The migration comparison generated every base weapon at High-End and verified
all six fixed attributes against the retained source and the reconciled Rifle
rule. GT tests cover the roster, item and attribute identity, roll limits,
source-local Weapon Damage, and both factory fittings.

### Weapon row references

| Family | Catalog weapon | Reference |
| --- | --- | --- |
| Assault Rifle | ACR | `Weapons!C2` |
| Assault Rifle | ACR-E | `Weapons!C3` |
| Assault Rifle | AK-M | `Weapons!C4` |
| Assault Rifle | Military AK-M | `Weapons!C5` |
| Assault Rifle | Black Market AK-M | `Weapons!C6` |
| Assault Rifle | Black Market AK-M Replica | `Weapons!C7` |
| Assault Rifle | AUG A3-CQC | `Weapons!C10` |
| Assault Rifle | Carbine 7 | `Weapons!C13` |
| Assault Rifle | F2000 | `Weapons!C15` |
| Assault Rifle | F2000 Replica | `Weapons!C16` |
| Assault Rifle | FAL | `Weapons!C19` |
| Assault Rifle | FAL SA-58 | `Weapons!C20` |
| Assault Rifle | FAL SA-58 Para | `Weapons!C21` |
| Assault Rifle | FAL SA-58 Para Replica | `Weapons!C22` |
| Assault Rifle | FAMAS 2010 | `Weapons!C25` |
| Assault Rifle | FAMAS 2010 Replica | `Weapons!C26` |
| Assault Rifle | Military G36 | `Weapons!C29` |
| Assault Rifle | G36 C | `Weapons!C30` |
| Assault Rifle | G36 Enhanced | `Weapons!C31` |
| Assault Rifle | G36 Enhanced Replica | `Weapons!C32` |
| Assault Rifle | Honey Badger | `Weapons!C35` |
| Assault Rifle | Police M4 | `Weapons!C37` |
| Assault Rifle | Police M4 Replica | `Weapons!C38` |
| Assault Rifle | Mk16 | `Weapons!C42` |
| Assault Rifle | SOCOM Mk16 | `Weapons!C43` |
| Assault Rifle | Tactical Mk 16 | `Weapons!C44` |
| Assault Rifle | Tactical Mk 16 Replica | `Weapons!C45` |
| Assault Rifle | Military P416 | `Weapons!C48` |
| Assault Rifle | Custom P416 G3 | `Weapons!C49` |
| Assault Rifle | PDR | `Weapons!C52` |
| Assault Rifle | Sig Sauer 556 | `Weapons!C56` |
| Assault Rifle | TKB-408 | `Weapons!C58` |
| Assault Rifle | CTAR-21 | `Weapons!C60` |
| Light Machine Gun | Stoner LAMG | `Weapons!C63` |
| Light Machine Gun | Military L86 LSW | `Weapons!C66` |
| Light Machine Gun | Custom L86 A2 | `Weapons!C67` |
| Light Machine Gun | Custom L86 A2 Replica | `Weapons!C68` |
| Light Machine Gun | HK GR9 | `Weapons!C70` |
| Light Machine Gun | M249 B | `Weapons!C73` |
| Light Machine Gun | Tactical M249 Para | `Weapons!C74` |
| Light Machine Gun | Military MK46 | `Weapons!C75` |
| Light Machine Gun | Military MK46 Replica | `Weapons!C76` |
| Light Machine Gun | Classic M60 | `Weapons!C81` |
| Light Machine Gun | Military M60 E4 | `Weapons!C82` |
| Light Machine Gun | Black Market M60 E6 | `Weapons!C83` |
| Light Machine Gun | Classic M60 Replica | `Weapons!C84` |
| Light Machine Gun | Black Market M60 E6 Replica | `Weapons!C85` |
| Light Machine Gun | MG5 | `Weapons!C88` |
| Light Machine Gun | Infantry MG5 | `Weapons!C89` |
| Light Machine Gun | Infantry MG5 Replica | `Weapons!C90` |
| Light Machine Gun | IWI NEGEV | `Weapons!C95` |
| Light Machine Gun | Classic RPK-74 | `Weapons!C98` |
| Light Machine Gun | Military RPK-74 | `Weapons!C99` |
| Light Machine Gun | Black Market RPK-74 | `Weapons!C100` |
| Light Machine Gun | Black Market RPK-74 Replica | `Weapons!C101` |
| Submachine Gun | Converted SMG-9 A2 | `Weapons!C106` |
| Submachine Gun | Converted SMG-9 | `Weapons!C107` |
| Submachine Gun | Converted SMG-9 Replica | `Weapons!C108` |
| Submachine Gun | MP5 ST | `Weapons!C110` |
| Submachine Gun | MP5 ST Replica | `Weapons!C111` |
| Submachine Gun | MP5A2 | `Weapons!C112` |
| Submachine Gun | MP5-N | `Weapons!C113` |
| Submachine Gun | CMMG Banshee | `Weapons!C115` |
| Submachine Gun | PP-19 | `Weapons!C118` |
| Submachine Gun | Enhanced PP-19 | `Weapons!C119` |
| Submachine Gun | AUG A3 Para XS | `Weapons!C121` |
| Submachine Gun | Enhanced AUG A3P | `Weapons!C122` |
| Submachine Gun | Tactical AUG A3P | `Weapons!C123` |
| Submachine Gun | Tactical AUG A3P Replica | `Weapons!C124` |
| Submachine Gun | Vector SBR .45 ACP | `Weapons!C126` |
| Submachine Gun | Vector SBR .45 ACP Replica | `Weapons!C127` |
| Submachine Gun | Vector SBR 9mm | `Weapons!C128` |
| Submachine Gun | Tactical Vector SBR 9mm | `Weapons!C129` |
| Submachine Gun | MP7 | `Weapons!C133` |
| Submachine Gun | Police T821 | `Weapons!C136` |
| Submachine Gun | Black Market T821 | `Weapons!C137` |
| Submachine Gun | Black Market T821 Replica | `Weapons!C138` |
| Submachine Gun | Police UMP-45 | `Weapons!C139` |
| Submachine Gun | Tactical UMP-45 | `Weapons!C140` |
| Submachine Gun | Tactical UMP-45 Replica | `Weapons!C141` |
| Submachine Gun | M1928 | `Weapons!C143` |
| Submachine Gun | Tommy Gun | `Weapons!C144` |
| Submachine Gun | P90 | `Weapons!C148` |
| Submachine Gun | P90 Replica | `Weapons!C149` |
| Submachine Gun | MPX | `Weapons!C152` |
| Shotgun | ACS-12 | `Weapons!C156` |
| Shotgun | Double Barrel Shotgun | `Weapons!C160` |
| Shotgun | Double Barrel Shotgun Replica | `Weapons!C161` |
| Shotgun | Sawed-Off Double Barrel | `Weapons!C163` |
| Shotgun | KSG Shotgun | `Weapons!C166` |
| Shotgun | Custom M870 MCS | `Weapons!C169` |
| Shotgun | Custom M870 MCS Replica | `Weapons!C170` |
| Shotgun | M870 Express | `Weapons!C171` |
| Shotgun | M870 Express Replica | `Weapons!C172` |
| Shotgun | Military M870 | `Weapons!C173` |
| Shotgun | Black Market SASG-12 S | `Weapons!C176` |
| Shotgun | Black Market SASG-12 S Replica | `Weapons!C177` |
| Shotgun | SASG-12 | `Weapons!C178` |
| Shotgun | Tactical SASG-12 K | `Weapons!C179` |
| Shotgun | SPAS-12 | `Weapons!C181` |
| Shotgun | SPAS-12 Replica | `Weapons!C182` |
| Shotgun | Marine Super 90 | `Weapons!C186` |
| Shotgun | Super 90 | `Weapons!C187` |
| Shotgun | Super 90 Replica | `Weapons!C188` |
| Shotgun | Tactical Super 90 SBS | `Weapons!C189` |
| Shotgun | Tactical Super 90 SBS Replica | `Weapons!C190` |
| Shotgun | Six12 | `Weapons!C194` |
| Rifle | ACR SS | `Weapons!C197` |
| Rifle | UIC15 MOD2 | `Weapons!C201` |
| Rifle | M16A2 | `Weapons!C202` |
| Rifle | M16A2 Replica | `Weapons!C203` |
| Rifle | Classic M1A | `Weapons!C205` |
| Rifle | Socom M1A | `Weapons!C206` |
| Rifle | M1A CQB | `Weapons!C207` |
| Rifle | M1A CQB Replica | `Weapons!C208` |
| Rifle | Lightweight M4 | `Weapons!C214` |
| Rifle | LVOA-C | `Weapons!C215` |
| Rifle | LVOA-C Replica | `Weapons!C216` |
| Rifle | Urban MDR | `Weapons!C218` |
| Rifle | Urban MDR Replica | `Weapons!C219` |
| Rifle | Military MK17 | `Weapons!C221` |
| Rifle | Police MK17 | `Weapons!C222` |
| Rifle | Police MK17 Replica | `Weapons!C223` |
| Rifle | SIG 716 | `Weapons!C225` |
| Rifle | SIG 716 Replica | `Weapons!C226` |
| Rifle | SIG 716 CQB | `Weapons!C227` |
| Rifle | USC .45 ACP | `Weapons!C230` |
| Rifle | USC .45 ACP Replica | `Weapons!C231` |
| Rifle | Resolute Mk47 | `Weapons!C233` |
| Rifle | 1886 | `Weapons!C235` |
| Marksman Rifle | SOCOM Mk20 SSR | `Weapons!C238` |
| Marksman Rifle | SOCOM MK20 SSR Replica | `Weapons!C239` |
| Marksman Rifle | G28 | `Weapons!C241` |
| Marksman Rifle | M700 Carbon | `Weapons!C244` |
| Marksman Rifle | M700 Carbon Replica | `Weapons!C245` |
| Marksman Rifle | M700 Tactical | `Weapons!C246` |
| Marksman Rifle | Model 700 | `Weapons!C247` |
| Marksman Rifle | Model 700 Replica | `Weapons!C248` |
| Marksman Rifle | Paratrooper SVD | `Weapons!C252` |
| Marksman Rifle | Surplus SVD | `Weapons!C253` |
| Marksman Rifle | Covert SRS | `Weapons!C257` |
| Marksman Rifle | SRS A1 | `Weapons!C258` |
| Marksman Rifle | SRS A1 Replica | `Weapons!C259` |
| Marksman Rifle | Classic M44 Carbine | `Weapons!C262` |
| Marksman Rifle | Classic M44 Carbine Replica | `Weapons!C263` |
| Marksman Rifle | Hunting M44 | `Weapons!C264` |
| Marksman Rifle | Custom M44 | `Weapons!C265` |
| Marksman Rifle | SR-1 | `Weapons!C270` |
| Marksman Rifle | SR-1 Replica | `Weapons!C271` |
| Marksman Rifle | Tactical .308 | `Weapons!C274` |
| Pistol | 93R | `Weapons!C277` |
| Pistol | D50 | `Weapons!C280` |
| Pistol | M1911 | `Weapons!C283` |
| Pistol | M45A1 | `Weapons!C284` |
| Pistol | Tactical M1911 | `Weapons!C285` |
| Pistol | Tactical M1911 Replica | `Weapons!C286` |
| Pistol | Military M9 | `Weapons!C290` |
| Pistol | Military M9 Replica | `Weapons!C291` |
| Pistol | Officer's M9 A1 | `Weapons!C292` |
| Pistol | Custom PF45 | `Weapons!C295` |
| Pistol | First Wave PF45 | `Weapons!C296` |
| Pistol | Px4 Storm Type F | `Weapons!C299` |
| Pistol | Px4 Storm Type T | `Weapons!C300` |
| Pistol | Px4 Storm Type T Replica | `Weapons!C301` |
| Pistol | Diceros | `Weapons!C302` |
| Pistol | Diceros Replica | `Weapons!C303` |
| Pistol | Snubnosed Diceros | `Weapons!C304` |
| Pistol | 586 Magnum | `Weapons!C307` |
| Pistol | Police 686 Magnum | `Weapons!C308` |
| Pistol | Police 686 Magnum Replica | `Weapons!C309` |
| Pistol | X-45 | `Weapons!C314` |
| Pistol | X-45 Tactical | `Weapons!C315` |
| Pistol | X-45 Tactical Replica | `Weapons!C316` |
| Pistol | Kard-45 | `Weapons!C317` |
