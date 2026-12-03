# ThatGame catalog migration ledger

References to workbook implementation classes in this ledger refer to the
[archived Inventory revision](https://github.com/BenjaVision-Catalyst/catalyst-inventory/tree/fcb094c484b1da9b69de2171af49dfb9c84ee29e). The current catalog is authored
in the Gear packages and builds with `ThatGameCatalog buildCatalog`.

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

## Weapon modifications

Weapon Mods rows 2–95 supply 93 replaceable modifications and the HK GR9
factory optic. The optic is represented by the existing locked fitting on
the base weapon. Each replaceable modification has its own source method
and refers to a reusable modification type with the documented interfaces.

| Topic | Evidence and decision |
| --- | --- |
| Numeric effects | Carry over all 101 numeric changes on replaceable mods. Magazine Capacity adds the reported number of rounds. Range and rate-of-fire percentages apply to the supplied base in the Weapon Attachment Bonus group. The existing Weapon Damage group receives the weapon-damage percentage. Percentage values for fraction stats such as Stability and Reload Speed add to that fraction. Reload Time remains a separate seconds value. Contributions apply to the fitted weapon. |
| Known and unresolved interfaces | The earlier audit resolved the typed mount groups, including rows with blank B cells. Seven replaceable mods have an unspecified interface and therefore have no eligible socket in this catalog. Generic Optics text, slot counts, and generic long-rail marks provide reference evidence. QDC's F72 restriction names Stoner and Dare. Stoner's muzzle is a locked factory fitting and Dare is a named weapon outside the base roster. |
| Confirmed base sockets | The 70 base-weapon matches from the [earlier compatibility reconciliation](workbook-behavior-audit.md#long-underbarrel-rails-reconciled-with-the-compatibility-sheet) each receive a replaceable Long Underbarrel Rail. Each accepts the same eight documented mods. Weapons N118 and P17 establish the PP-19 rejection. The other 27 historical long-rail claims remain unresolved. The base Stoner muzzle and HK GR9 optic retain their locked fittings. |
| Specialization and Pulse | Six explicit specialization perk rows point to the corresponding specialization definitions. As agreed for ThatGame, the fitted mod's contribution is active while that specialization is selected. Weapon Mods D87 and Specializations H35 support Pulse on confirmed aim at a target from the weapon with the fitted Linked Laser Pointer. The effect requests `#applyStatus` with `#pulse` and retains the originating event and fitting. Range, duration, and refresh remain unspecified in the source. |
| Source-only details | The zoom notes in C3:F7 and the flashlight illumination note in C95:F95 remain presentation evidence. Acquisition details beyond the explicit specialization gates remain available in the source for a later acquisition batch. |

The migration check compared each replaceable mod's numeric values, typed
interfaces, and specialization reference. It also checked the 560 allowed
weapon and mod combinations against the legacy catalog. GT tests exercise a
live fitting, weapon-local math, specialization changes, and Pulse follow-on
causality.

### Modification row references

| Modification | Reference | Interfaces | Specialization |
| --- | --- | --- | --- |
| Acog Scope (4x) | `Weapon Mods!C2:F2` | Unspecified | — |
| 552 Holo Sight | `Weapon Mods!C3:F3` | Unspecified | — |
| C79 Scope (3.4x) | `Weapon Mods!C4:F4` | Unspecified | — |
| CQBSS Scope (8x) | `Weapon Mods!B5:F5` | Unspecified | — |
| VX1 Scope  (12x) | `Weapon Mods!C6:F6` | Unspecified | — |
| Digital Scope | `Weapon Mods!C7:F7` | Long Optics Rail | Sharpshooter |
| Small RDS Scope | `Weapon Mods!C9:F9` | Unspecified | — |
| T2 Micro Red Dot Sight | `Weapon Mods!B10:F10` | Long Optics Rail, Short Optics Rail | — |
| Russian Red dot Sight | `Weapon Mods!C11:F11` | Long Optics Rail, Short Optics Rail | — |
| EXPS3 Holo Sight | `Weapon Mods!C12:F12` | Long Optics Rail, Short Optics Rail | — |
| PRO Red Dot Sight | `Weapon Mods!C13:F13` | Long Optics Rail, Short Optics Rail | — |
| Reflex Sight | `Weapon Mods!C14:F14` | Long Optics Rail, Short Optics Rail | — |
| Rugged Mini Reflex Sight | `Weapon Mods!B15:F15` | Long Optics Rail, Short Optics Rail, Micro Optics Rail | — |
| Low Reflex Sight | `Weapon Mods!B16:F16` | Short Optics Rail, Micro Optics Rail | — |
| Open Iron Sights | `Weapon Mods!B17:F17` | Iron Sights | — |
| Streamlined Iron Sights | `Weapon Mods!C18:F18` | Iron Sights | — |
| Weighted Iron Sights | `Weapon Mods!C19:F19` | Iron Sights | — |
| Counter-Clockwise Tubular Spring | `Weapon Mods!B20:F20` | Tubular Magazine | — |
| Hard Tubular Spring | `Weapon Mods!C21:F21` | Tubular Magazine | — |
| Flexible tubular Spring | `Weapon Mods!C22:F22` | Tubular Magazine | — |
| Non-Disruptive Link | `Weapon Mods!B23:F23` | Ammunition Belt | — |
| Nimble Link Belt | `Weapon Mods!C24:F24` | Ammunition Belt | — |
| Tactical Small Pouch | `Weapon Mods!C25:F25` | Ammunition Belt | — |
| Large Pouch | `Weapon Mods!C26:F26` | Ammunition Belt | — |
| Large Pouch (Gunner mag) | `Weapon Mods!C27:F27` | Ammunition Belt | Gunner |
| Calibrated Link | `Weapon Mods!C28:F28` | Ammunition Belt | — |
| Underbalanced Integrated Spring | `Weapon Mods!B29:F29` | Integrated Magazine | — |
| Compensated Integrated Spring | `Weapon Mods!C30:F30` | Integrated Magazine | — |
| Overbalanced Integrated Spring | `Weapon Mods!C31:F31` | Integrated Magazine | — |
| Stiff Integrated Spring | `Weapon Mods!C32:F32` | Integrated Magazine | — |
| Mended Marksman Mag | `Weapon Mods!B33:F33` | Marksman 7.62 Magazine | — |
| Lightweight Marksman Mag | `Weapon Mods!C34:F34` | Marksman 7.62 Magazine | — |
| Tightly Packed Marksman Mag | `Weapon Mods!C35:F35` | Marksman 7.62 Magazine | — |
| Sturdy Marksman Mag | `Weapon Mods!C36:F36` | Marksman 7.62 Magazine | — |
| Precision 7.62 Mag | `Weapon Mods!B37:F37` | 7.62 Magazine | — |
| Thin 7.62 Mag | `Weapon Mods!C38:F38` | 7.62 Magazine | — |
| Light Extended 7.62 Mag | `Weapon Mods!C39:F39` | 7.62 Magazine | — |
| Sturdy Extended 7.62 Mag | `Weapon Mods!C40:F40` | 7.62 Magazine | — |
| Weighted 7.62 Mag | `Weapon Mods!C41:F41` | 7.62 Magazine | — |
| Tactical 5.56 Mag | `Weapon Mods!B42:F42` | 5.56 Magazine | — |
| Infantry 5.56 Mag | `Weapon Mods!C43:F43` | 5.56 Magazine | Survivalist |
| Light Extended 5.56 Mag | `Weapon Mods!C44:F44` | 5.56 Magazine | — |
| Sturdy Extended 5.56 Mag | `Weapon Mods!C45:F45` | 5.56 Magazine | — |
| Balanced Spring 5.56 Mag | `Weapon Mods!C46:F46` | 5.56 Magazine | — |
| Force Feed .45 ACP Mag | `Weapon Mods!B47:F47` | .45 ACP Magazine | — |
| Short Spring .45 ACP Mag | `Weapon Mods!C48:F48` | .45 ACP Magazine | — |
| Extended .45 ACP Mag | `Weapon Mods!C49:F49` | .45 ACP Magazine | — |
| Oversized .45 ACP Mag | `Weapon Mods!C50:F50` | .45 ACP Magazine | — |
| Precision Feeding .45 Mag | `Weapon Mods!C51:F51` | .45 ACP Magazine | — |
| Heavy Spring 9mm Mag | `Weapon Mods!B52:F52` | 9mm Magazine | — |
| Oversized 9mm Mag | `Weapon Mods!C53:F53` | 9mm Magazine | — |
| Extended 9mm Mag | `Weapon Mods!C54:F54` | 9mm Magazine | — |
| Segmented 9mm Mag | `Weapon Mods!C55:F55` | 9mm Magazine | — |
| Field Pistol Mag | `Weapon Mods!B56:F56` | Pistol Magazine | — |
| Police Pistol Mag | `Weapon Mods!C57:F57` | Pistol Magazine | — |
| Extended Pistol Mag | `Weapon Mods!C58:F58` | Pistol Magazine | — |
| Speed Loading Revolver Drum | `Weapon Mods!B59:F59` | Revolver Drum | — |
| Large Suppressor 7.62 | `Weapon Mods!B60:F60` | 7.62 Muzzle | — |
| Muzzle Brake 7.62 | `Weapon Mods!C61:F61` | 7.62 Muzzle | — |
| Flash Hider 7.62 | `Weapon Mods!C62:F62` | 7.62 Muzzle | — |
| Loud Vent Brake 7.62 | `Weapon Mods!C63:F63` | 7.62 Muzzle | — |
| Compensator 7.62 | `Weapon Mods!C64:F64` | 7.62 Muzzle | — |
| Omega 7.62 Rifle Suppresor | `Weapon Mods!C65:F65` | 7.62 Muzzle | — |
| Large Suppressor 5.56 | `Weapon Mods!B66:F66` | 5.56 Muzzle | — |
| Muzzle Brake 5.56 | `Weapon Mods!C67:F67` | 5.56 Muzzle | — |
| Flash Hider 5.56 | `Weapon Mods!C68:F68` | 5.56 Muzzle | — |
| Loud Vent Brake 5.56 | `Weapon Mods!C69:F69` | 5.56 Muzzle | — |
| Compensator 5.56 | `Weapon Mods!C70:F70` | 5.56 Muzzle | — |
| Omega 5.56 Rifle Suppressor | `Weapon Mods!C71:F71` | 5.56 Muzzle | — |
| QDC Sound Suppressor | `Weapon Mods!C72:F72` | Unspecified | — |
| Small Suppressor .45 | `Weapon Mods!B73:F73` | .45 Muzzle | — |
| Osprey 45 Suppressor | `Weapon Mods!C74:F74` | .45 Muzzle | — |
| Flash Hider .45 | `Weapon Mods!C75:F75` | .45 Muzzle | — |
| Muzzle Brake .45 | `Weapon Mods!C76:F76` | .45 Muzzle | — |
| Loud Vent Brake .45 | `Weapon Mods!C77:F77` | .45 Muzzle | — |
| Compensator .45 | `Weapon Mods!C78:F78` | .45 Muzzle | — |
| Small Suppressor 9mm | `Weapon Mods!B79:F79` | 9mm Muzzle | — |
| Osprey 9 Suppressor | `Weapon Mods!C80:F80` | 9mm Muzzle | — |
| Flash Hider 9mm | `Weapon Mods!C81:F81` | 9mm Muzzle | — |
| Muzzle Brake 9mm | `Weapon Mods!C82:F82` | 9mm Muzzle | — |
| Loud Vent Brake 9mm | `Weapon Mods!C83:F83` | 9mm Muzzle | — |
| Compensator 9mm | `Weapon Mods!C84:F84` | 9mm Muzzle | — |
| Short Grip | `Weapon Mods!B85:F85` | Long Underbarrel Rail | — |
| Tactical Short Grip | `Weapon Mods!C86:F86` | Long Underbarrel Rail | Firewall |
| Linked Laser Pointer | `Weapon Mods!C87:F87` | Long Underbarrel Rail | Technician |
| Handstop | `Weapon Mods!C88:F88` | Long Underbarrel Rail | — |
| Vertical Grip | `Weapon Mods!B89:F89` | Long Underbarrel Rail, Short Underbarrel Rail | — |
| Angled Grip | `Weapon Mods!C90:F90` | Long Underbarrel Rail, Short Underbarrel Rail | — |
| Laser Pointer | `Weapon Mods!B91:F91` | Long Underbarrel Rail, Short Underbarrel Rail, Side Mount | — |
| Small Laser Pointer | `Weapon Mods!C92:F92` | Long Underbarrel Rail, Short Underbarrel Rail | Demolitionist |
| Compact Coupled Small  / Laser Pointer | `Weapon Mods!B93:F93` | Weapon Gadget | — |
| Compact Coupled Laser Pointer | `Weapon Mods!C94:F94` | Weapon Gadget | — |
| Pistol Flashlight | `Weapon Mods!C95:F95` | Weapon Gadget | — |
| GR9 Built-in scope (8x), locked | `Weapon Mods!C8:F8` and `Weapons!P70` | Fixed Optic on HK GR9 | — |

### Confirmed replaceable underbarrels

The compatibility cells are from the Underbarrel column of the older
Weapon Mods Compatibility sheet cited in the reconciliation.

| Weapon | Weapons reference | Compatibility cell |
| --- | --- | --- |
| ACR | `Weapons!C2` | `L2` |
| ACR-E | `Weapons!C3` | `L3` |
| Military AK-M | `Weapons!C5` | `L7` |
| Black Market AK-M | `Weapons!C6` | `L5` |
| Black Market AK-M Replica | `Weapons!C7` | `L6` |
| Carbine 7 | `Weapons!C13` | `L27` |
| FAL | `Weapons!C19` | `L15` |
| FAL SA-58 | `Weapons!C20` | `L16` |
| FAL SA-58 Para | `Weapons!C21` | `L17` |
| FAL SA-58 Para Replica | `Weapons!C22` | `L18` |
| Military G36 | `Weapons!C29` | `L24` |
| G36 Enhanced | `Weapons!C31` | `L22` |
| G36 Enhanced Replica | `Weapons!C32` | `L23` |
| Police M4 | `Weapons!C37` | `L25` |
| Police M4 Replica | `Weapons!C38` | `L26` |
| Mk16 | `Weapons!C42` | `L29` |
| SOCOM Mk16 | `Weapons!C43` | `L30` |
| Tactical Mk 16 | `Weapons!C44` | `L31` |
| Tactical Mk 16 Replica | `Weapons!C45` | `L32` |
| Military P416 | `Weapons!C48` | `L34` |
| Custom P416 G3 | `Weapons!C49` | `L33` |
| Custom L86 A2 | `Weapons!C67` | `L72` |
| Custom L86 A2 Replica | `Weapons!C68` | `L73` |
| M249 B | `Weapons!C73` | `L77` |
| Tactical M249 Para | `Weapons!C74` | `L79` |
| Military MK46 | `Weapons!C75` | `L81` |
| Military MK46 Replica | `Weapons!C76` | `L82` |
| Classic M60 | `Weapons!C81` | `L83` |
| Military M60 E4 | `Weapons!C82` | `L87` |
| Black Market M60 E6 | `Weapons!C83` | `L85` |
| Classic M60 Replica | `Weapons!C84` | `L84` |
| Black Market M60 E6 Replica | `Weapons!C85` | `L86` |
| MP5 ST | `Weapons!C110` | `L43` |
| MP5 ST Replica | `Weapons!C111` | `L44` |
| MP5-N | `Weapons!C113` | `L42` |
| AUG A3 Para XS | `Weapons!C121` | `L37` |
| Enhanced AUG A3P | `Weapons!C122` | `L38` |
| Vector SBR .45 ACP | `Weapons!C126` | `L67` |
| Vector SBR .45 ACP Replica | `Weapons!C127` | `L68` |
| Police UMP-45 | `Weapons!C139` | `L63` |
| Tactical UMP-45 | `Weapons!C140` | `L64` |
| Tactical UMP-45 Replica | `Weapons!C141` | `L65` |
| Custom M870 MCS | `Weapons!C169` | `L158` |
| Custom M870 MCS Replica | `Weapons!C170` | `L159` |
| M870 Express | `Weapons!C171` | `L156` |
| M870 Express Replica | `Weapons!C172` | `L157` |
| Military M870 | `Weapons!C173` | `L160` |
| ACR SS | `Weapons!C197` | `L101` |
| Classic M1A | `Weapons!C205` | `L102` |
| Socom M1A | `Weapons!C206` | `L103` |
| M1A CQB | `Weapons!C207` | `L104` |
| M1A CQB Replica | `Weapons!C208` | `L105` |
| Lightweight M4 | `Weapons!C214` | `L106` |
| LVOA-C | `Weapons!C215` | `L107` |
| LVOA-C Replica | `Weapons!C216` | `L108` |
| Urban MDR | `Weapons!C218` | `L120` |
| Urban MDR Replica | `Weapons!C219` | `L121` |
| Military MK17 | `Weapons!C221` | `L111` |
| Police MK17 | `Weapons!C222` | `L112` |
| Police MK17 Replica | `Weapons!C223` | `L113` |
| SIG 716 | `Weapons!C225` | `L116` |
| SIG 716 Replica | `Weapons!C226` | `L117` |
| USC .45 ACP | `Weapons!C230` | `L122` |
| USC .45 ACP Replica | `Weapons!C231` | `L123` |
| SOCOM Mk20 SSR | `Weapons!C238` | `L137` |
| SOCOM MK20 SSR Replica | `Weapons!C239` | `L138` |
| M700 Carbon | `Weapons!C244` | `L134` |
| M700 Carbon Replica | `Weapons!C245` | `L135` |
| SRS A1 | `Weapons!C258` | `L145` |
| SRS A1 Replica | `Weapons!C259` | `L146` |

## Weapon talents

The first batch moved seven Standard talents and eleven Perfect variants.
Its ordinary pools used the executable Standard talents where the legacy
definitions allowed them. Perfect variants are separate talent objects
for explicit use in named definitions.

| Talent | Evidence and implemented behavior |
| --- | --- |
| Optimist and Perfect Optimist | Weapon Talents B5:D5 and the prior Optimist balance audit. Add 3.5% or 4.5% ordinary Weapon Damage for each complete 10% of the magazine missing. The calculation uses the reported capacity and remaining rounds. The item-specific Diceros Special value belongs to the named weapon batch. |
| Ranger and Perfect Ranger | Weapon Talents B13:D13 and Weapons Named + Exotics E3 and E78. Amplify by 2% for each complete 4 metres or 3 metres respectively. |
| Behind You and Perfectly Behind You | Weapon Talents D33 and D49. Apply a 20% or 25% amplifier when the target is explicitly reported as targeting somebody else or having no target. Unknown targeting grants no bonus. Weapons Named + Exotics E75 and E87 retain Whisper's 20% exception and Brutus's 25% value for the named weapon batch. |
| Pressure Point | Weapon Talents D23. Amplify Weapon Damage by 15% against a target explicitly reported as affected by a status. |
| Near Sighted and Perfectly Near Sighted | Weapon Talents D37 and Weapons Named + Exotics E15. Add 80% or 100% Stability and apply a 35% Optimal Range penalty to the equipped weapon. |
| Unhinged and Perfectly Unhinged | Weapon Talents D59 and Weapons Named + Exotics E25. Add 18% or 22% ordinary Weapon Damage and subtract 25% Stability and Accuracy. |
| Lucky Shot and Perfect Lucky Shot | Weapon Talents D31, D47 and D74 and Weapons Named + Exotics E68. Increase Magazine Capacity by 20% or 30%. A confirmed miss from cover by the weapon carrying the talent requests one magazine round back. The following confirmation preserves the cause. |
| Perfect Allegro, Perfectly Accurate, Perfectly Optimized, Perfect Distance, and Perfect Jazz Hands | Weapons Named + Exotics E7, E22, E34, E55 and E56 give +15% Rate of Fire, +80% Accuracy, +40% Weapon Handling, +100% Optimal Range and +50% Reload Speed respectively. The Standard magnitudes and eligibility remain unspecified. |

The host supplies distance, magazine counts, and target facts during
calculation. Unknown facts produce no conditional contribution. It also
supplies hit and cover facts on the confirmed weapon shot. For physical
stats such as range, rate and magazine capacity, the existing calculation
order adds flat changes before applying percentage groups. This batch
places talent percentages in their own group where no shared group is
documented. The workbook leaves interaction with attachments, magazine
rounding, and reload-time conversion unspecified. Optimist and Unhinged
contribute to the ordinary Weapon Damage group. Ranger, Behind You, and
Pressure Point use independent amplifiers.

### Base weapon pools

The default members below are the migrated subset of the retained legacy
pools from `CIGameItemTypes class>>talentPoolProfiles` and
`CIWorkbookWeaponData class>>registerWeaponStatistics:detail:kind:identifier:in:`.
The three curated launch weapons in each family keep their original
narrower eligibility for this subset. Other retained talents await their
gameplay migration.

| Family | Default Standard talents | Curated exceptions |
| --- | --- | --- |
| Assault Rifle | Optimist, Pressure Point, Near Sighted | AK-M, FAMAS 2010, Tactical Mk 16 use Optimist Only. |
| Light Machine Gun | Optimist, Pressure Point, Unhinged | Classic RPK-74, M249 B, MG5 use Optimist Only. |
| Submachine Gun | Optimist, Pressure Point | MP5 ST, PP-19, Vector SBR 9mm use Optimist Only. |
| Shotgun | Optimist, Pressure Point | ACS-12, M870 Express, Super 90 use Optimist Only. |
| Rifle | Optimist, Ranger, Pressure Point, Lucky Shot, Behind You | 1886, Classic M1A, Urban MDR use Optimist and Ranger. |
| Marksman Rifle | Ranger, Pressure Point, Lucky Shot, Behind You | Model 700, Paratrooper SVD, SR-1 use Ranger Only. |
| Pistol | Optimist, Pressure Point, Lucky Shot | 93R, D50, M45A1 use Optimist Only. |

The migration comparison checks the eligible talent objects for all 174
base weapons against the migrated subset of the retained pools. GT tests
cover selection, scope, whole-interval boundaries, separate Perfect values,
passive stat changes, and the confirmed Lucky Shot effect.

## Timed weapon talents

| Talent | Evidence and implemented behavior |
| --- | --- |
| Killer and Perfect Killer | Weapon Talents D3 and Weapons Named + Exotics E2 and E51. A critical defeat by the weapon grants 70% or 90% Critical Hit Damage for ten seconds. |
| Close & Personal and Perfectly Close & Personal | Weapon Talents D7 and Weapons Named + Exotics E13. A defeat at or within seven metres grants 30% or 38% ordinary Weapon Damage for ten seconds. |
| On Empty and Perfect On Empty | Weapon Talents D38 and Weapons Named + Exotics E12. A confirmed reload from an empty magazine grants 60% or 80% Weapon Handling for ten seconds. |
| Naked and Perfectly Naked | Weapon Talents D45 and Weapons Named + Exotics E82. A confirmed hit on an unarmored target grants 50% Headshot Damage for five seconds or eight seconds. |
| Outsider and Perfect Outsider | Weapon Talents D53 and Weapons Named + Exotics E43. A defeat grants 100% or 150% Optimal Range and 100% or 125% Accuracy for ten seconds. |

These windows follow the prior legacy behavior. A trigger while active
retains the original expiry. The contribution ends at the exact expiry,
where a new qualifying event can start another window. The encounter
stores the expiry per rule and carried weapon. A new encounter starts with
fresh timers. The source leaves unequip resets unspecified, so an existing
window continues to use its absolute expiry if the same weapon is re-equipped
in the same encounter. Missing distance, critical, armor or reload facts
cannot satisfy a condition that requires them.

Close & Personal applies to the ordinary Weapon Damage group. Outsider
uses the Weapon Talent Bonus group for range and adds its Accuracy
contribution to the supplied accuracy fraction. Stacking with attachments
follows the existing stat calculation groups.

For the workbook-derived base pools, Killer and Close & Personal are
eligible across all seven families. On Empty belongs to Assault Rifle,
Naked to Marksman Rifle, and Outsider to Submachine Gun. Outsider gives
SMGs a distinct pool from shotguns. The 21 curated launch weapons retain
their narrower pools. The migration check matched the expanded eligible
subset for all 174 base weapons. GT tests cover trigger attribution, timer
isolation between weapons and encounters, exact expiry, and reactivation.

## Stacking weapon talents

| Talent | Evidence and implemented behavior |
| --- | --- |
| Rifleman and Perfect Rifleman | Weapon Talents D29 and Weapons Named + Exotics E73. A confirmed headshot grants 10% Weapon Damage per stack up to five, or 11% per stack up to six for Perfect. Every qualifying headshot refreshes the shared five-second expiry, including at cap. |
| Overwhelm and Perfect Overwhelm | Weapon Talents D62 and Weapons Named + Exotics E37. Confirmed suppression of an enemy that was previously unsuppressed grants 10% or 12% Weapon Damage for twelve seconds, up to four independently expiring stacks. |
| Pumped Up and Perfect Pumped Up | Weapon Talents D68 and Weapons Named + Exotics E54. A confirmed reload grants 1.2% Weapon Damage per stack up to 25, or 6% per stack up to five for Perfect. Each stack lasts ten seconds. Both empty and partial confirmed reloads qualify in the legacy rule. |

The rules contribute to ordinary Weapon Damage. At cap, Overwhelm and
Pumped Up retain their existing expiry times, following the legacy
interpretation of unspecified refresh and replacement behavior. Each
expiry is exclusive, and the state belongs to the rule and carried
weapon in the current encounter. Rifleman's triggering-hit damage
ordering remains unspecified in the source. The window starts when
the server confirms the headshot.

The Standard talents extend the workbook-derived Rifle, Light Machine
Gun, and Shotgun pools respectively. The 21 curated weapons keep their
narrower pools. The Perfect variants are distinct definitions for
explicit selection. The migration check compares the expanded eligible
subset across all 174 base weapons. GT tests compare expiry at cap,
staggered expiry, reactivation, and the three Perfect stack totals.

## Status weapon talents

| Talent | Target status | Standard and Perfect damage bonuses | Defeats to arm | Workbook evidence |
| --- | --- | --- | --- | --- |
| Sadist | Bleed | 30% and 35% ordinary Weapon Damage | 4 and 3 | Weapon Talents D9 and Weapons Named + Exotics E33 (Carnage) |
| Eyeless | Blind | 30% and 35% amplified | 4 and 3 | Weapon Talents D10 and Weapons Named + Exotics E79 |
| Ignited and Perfectly Ignited | Burn | 25% and 30% amplified | 4 and 3 | Weapon Talents D11 and Weapons Named + Exotics E14 |
| Flatline | Pulse | 15% and 20% amplified | 4 and 3 | Weapon Talents D19 and Weapons Named + Exotics E20 and E23 |
| Thunder Strike | Shock | 30% and 35% amplified | 4 and 3 | Weapon Talents D21 and Weapons Named + Exotics E31 and E40 |
| Immobilize | Ensnare | 20% and 25% amplified | 4 and 3 | Weapon Talents D25 and Weapons Named + Exotics E50 and E57 |
| Head Scratcher | Confuse | 30% and 35% amplified | 4 and 4 | Weapon Talents D27 supplies both variants |

The damage rules follow the legacy encounter calculations. Thunder
Strike uses the legacy multiplier for the workbook's “extra damage.”
Perfect Sadist uses Carnage's values. The Survivalist D50 has a separate
legacy profile with a 25% bonus and remains pending with specialization
weapons.

The source leaves the ordering of damage and status application on the
same hit unspecified. Damage uses the target status supplied by the
host for the calculation. A confirmed hit evaluates the armed state
before counting its defeat. A hit that spends the status and defeats
its target starts the next count at one. The host receives an
`applyStatus` effect linked to the hit and can confirm it with
`statusApplied`. The source gives no duration for the armed state or
these status applications. The rule keeps the armed state until it is
spent in the encounter and leaves the target's status lifetime to the
host.

The seven standard talents extend the shared family pools. The 21
curated base weapons keep their narrower pools. The seven Perfect
talents are separate definitions available for explicit assignment.
Pool membership was compared against the migrated subset for all 174
base weapons. GT tests check the thresholds and damage for all variants,
application on the next hit, separate state per carried copy and
encounter, and the cause of the host's confirmation.

## Headshot talents that affect gadgets

| Talent | Evidence and implemented behavior |
| --- | --- |
| Spike and Perfect Spike | Weapon Talents D15 gives 20% Gadget Damage for 15 seconds. Weapons Named + Exotics E70 (Surge) gives 25% for the same duration. Another confirmed headshot refreshes the timer, following the legacy encounter rule. |
| Reformation and Perfect Reformation | Weapon Talents D17 and Weapons Named + Exotics E80 (Designated Hitter) give 60% and 80% Gadget Repair for 15 seconds. An additional headshot while active retains the original expiry, following the legacy encounter rule. |

Only confirmed headshots from the carried weapon with the talent start
its timer. The timer is per carried weapon and encounter. At the exact
expiry, the bonus ends and a qualifying hit can start another window.
The scope covers the wearer's equipped gadgets. Gadget Damage and Gadget
Repair each use an additive Gadget Bonus group on the supplied base
value. The workbook gives the percentages but leaves their composition
with other effects unspecified.

Spike and Reformation join the seven shared base-weapon family pools.
The 21 curated base weapons keep their narrower pools. The Perfect
variants are separate definitions for explicit assignment. GT tests
check the two timer policies, source attribution, equipped gadget
scope, both Perfect magnitudes and the eligible pools for all 174 base
weapons.

## In Sync

Weapon Talents B22:D22 supplies In Sync. Weapons Named + Exotics E72
confirms Perfectly In Sync on Harmony. A confirmed enemy hit from the
talent weapon starts a five-second Gadget Damage bonus. A confirmed
gadget deployment or enemy damage event starts a separate five-second
Weapon Damage bonus. In Sync grants 15% per active bonus and Perfectly
In Sync grants 20%. Each qualifying action refreshes its own window.
While both windows overlap, both bonuses double. Each expires at its
own boundary. These values and refresh rules follow the legacy encounter.

The legacy gadget event was sent directly to a selected weapon encounter.
The Gear rule uses the active handheld roles to choose which equipped
talent weapons receive that trigger. Each eligible weapon in a valid
active pair can start its own Weapon Damage window. For an unslotted build, the
equipped weapons are the candidates. The source gives no reset rule
for switching active roles, so a previously started window uses its
absolute expiry. The gadget must be equipped when its action is
confirmed. Gadget Damage applies to the wearer's equipped gadgets,
and Weapon Damage applies to the specific talent weapon.

The bonuses add within the existing Gadget Bonus and Weapon Damage
groups. The workbook leaves composition with other effects unspecified.
The standard talent joins five family pools and remains eligible on
15 curated weapons within their narrower pools. Perfectly In Sync is
a separate definition for explicit assignment. The migration check
compares the eligible subset on all 174 base weapons. GT tests verify
both triggers, independent refresh and expiry, both magnitudes, and
eligibility for a single active weapon and a valid active pair.

## Streamline

Weapon Talents D24 gives Streamline's 42% PvE and 32% PvP Weapon Damage
bonuses and Perfect Streamline's 47% PvE and 37% PvP bonuses. The color key
in G6 identifies the PvP values. Weapons Named + Exotics E19 and E46 give
the Perfect PvE value for Lud and Purist.

Both rules apply only to the carried weapon with the talent. Any equipped
gadget that is deployed or cooling down blocks the bonus, including a
newly equipped gadget on its initial cooldown. The server's confirmed
deploy and deployment-end events establish deployment state independently
of cooldown timing. Deployment state follows each equipped instance
and is discarded on removal. An empty gadget loadout has no blocker.

The legacy encounter waited for an aggregate gadget state from its caller.
Gear derives the gate from the equipped instances and confirmed lifecycle.
The stat query supplies the combat mode. Until a mode is supplied the rule
contributes no bonus. The workbook gives a Weapon Damage percentage
without a stacking formula, so this migration adds it in the ordinary
Weapon Damage calculation group.

Standard Streamline joins all seven shared family pools. The 21 curated
weapons keep their narrower pools. Perfect Streamline is available for
explicit assignment. Tests cover both mode profiles, exact cooldown
expiry, overlapping deployment and cooldown, and removal and re-equipping.

## Measured

Weapon Talents D39 and E39 give both profiles and their calculation
groups. In the first half, both gain 25% Rate of Fire. Measured has a
25% Weapon Damage penalty and Perfectly Measured has a 30% penalty.
In the second half, both have an 18% Rate of Fire penalty and gain
30% or 38% Total Weapon Damage, respectively.

Weapons Named + Exotics E29 and E44 corroborate the Perfect magnitudes
for Gear Shift and The Apartment and label the lower-half bonus
Weapon Damage. The general talent row explicitly assigns both
variants' lower-half bonuses to Total Weapon Damage. Gear follows
that row for both variants. Rate of Fire uses the Weapon Talent Bonus
group, which multiplies separately from the attachment group.

Use the equipped weapon's effective magazine capacity and the rounds
remaining before firing, including the round about to be fired. The
first and second halves each contain the same number of rounds, with
the legacy neutral middle round for an odd capacity. An empty magazine
or missing magazine facts also contribute no Measured modifier.

Standard Measured joins the Assault Rifle, Submachine Gun and Light
Machine Gun family pools, giving 76 eligible base weapons. The curated
pools retain their eligibility. Perfectly Measured is available for
explicit assignment. Tests check both damage groups, attachment
composition, even and odd boundaries, and carried weapon attribution.

## Talent comments

All 58 talent definitions present at this checkpoint have a comment
authored with the definition. The text describes its own trigger,
magnitudes, timing and limits where applicable. Standard and Perfect
comments each use that definition's values. Streamline's separate PvE
and PvP values both appear in each variant's comment.

The audit compared the comments with the authored rules and the
migration decisions above. The catalog stores the comment as text on
the labelled Gear definition. The builder also accepts comments on
item, item type and pool specs.

## Strained

Weapon Talents D6 and Weapons Named + Exotics E27 and E48 give
10% Critical Hit Damage per complete half-second of continuous firing.
Strained caps at five stacks and Perfectly Strained caps at eight.
Both comments describe their own caps.

The rule uses the server-confirmed firing start for the carried weapon
and clears its stacks on a confirmed firing stop. Repeated starts within
the same firing interval preserve the original start. The workbook
leaves interruption behavior unspecified. Gear follows the legacy
explicit start and stop contract, including for interruptions such as
a reload or swap that ends firing. Each half-second boundary is
measured from the confirmed start, and the bonus adds to Critical
Hit Damage in the same way as Killer.

Strained joins the shared pools for all seven weapon families,
covering 153 base weapons. The 21 curated weapons retain their
narrower pools. Perfectly Strained is available for explicit
assignment. GT tests check exact boundaries, each cap, repeat starts,
stopping and restarting, and isolation by carried weapon and encounter.

## Stabilize

Weapon Talents D41 gives Stabilize 1% Accuracy and 1% Stability per
shot, up to 60% each, with a four-second reset after firing stops.
Weapons Named + Exotics E11 and E41 give Perfect Stabilize the same
per-shot bonuses, a 75% cap and a six-second reset. Born Great and
Grown Great use the Perfect profile in the workbook.

Every confirmed shot from the carried weapon counts. A confirmed stop
with stacks starts a reset deadline. The workbook leaves resumption
behavior unspecified. Following the legacy rule, resumed fire can add
stacks before that deadline, and the first stop still determines the
reset time. At the exact deadline the old stacks expire. A shot at
that time starts again at one stack. Both bonuses add to their
respective stat values.

Standard Stabilize joins the Assault Rifle, Light Machine Gun and
Submachine Gun family pools, covering 76 base weapons. Perfect Stabilize
is available for explicit assignment. Each comment describes the
appropriate cap and timing. GT tests cover both variants, exact reset
boundaries, resumed fire, shot replay and carried weapon attribution.

## Steady Handed

Weapon Talents D14 gives Steady Handed 1% Accuracy and 1% Stability
per hit. Weapons Named + Exotics E24 corroborates that per-hit bonus
and gives Perfectly Steady Handed's 75-hit threshold on Tabula Rasa.
Standard refills the magazine on the 100th hit. Each variant has a
comment with its own threshold.

The confirmed threshold hit consumes the accumulated stacks and emits
a refill request for that carried weapon. The host owns the magazine
and reserve ammunition and confirms the refill with the issued effect
as its cause. The workbook leaves reserve use and triggering-hit
ordering unspecified. The prior stacks are available until the host
confirms the threshold hit. That confirmation clears them and issues
the refill effect. Reloads and elapsed time preserve the stacks,
following the legacy rule.

Standard Steady Handed joins the shared pools for all seven families.
The 21 curated weapons retain their narrower pools. Perfectly Steady
Handed is available for explicit assignment. Tests cover both thresholds,
effect causality, replay and isolation by carried weapon and encounter.

## Pummel

Weapon Talents D67 gives Pummel a three-defeat threshold.
Weapons Named + Exotics E58 and E62 confirm a two-defeat threshold for Perfect Pummel
on Tsunami and Enforcer. Both refill the magazine and add 40% ordinary
Weapon Damage for ten seconds. Each comment describes its own threshold.

The streak uses confirmed weapon hits with the defeat fact set. A
defeat from another equipped weapon breaks the streak. This scopes the
legacy other-weapon reset to this build. Nonlethal hits and defeats
attributed to sources outside the build leave the streak intact. A
completed streak starts a fresh count and issues the same refill effect
used by Steady Handed. The host applies the refill to the carried weapon
and confirms it through the issued effect.

The workbook leaves bonus refresh and reserve use unspecified. As in
the legacy rule, every completed streak issues a refill while an active
damage window retains its original deadline. Completing a streak at or
after expiry starts a new window. The host owns reserve accounting.
Standard Pummel joins the shared Shotgun pool, covering 19 base weapons.
Perfect Pummel is available for explicit assignment.

## Overflowing

Weapon Talents D40 gives Overflowing a three-reload threshold. Weapons
Named + Exotics E5 confirms a two-reload threshold for Perfectly
Overflowing on Manic. Both grant a 2× base magazine capacity multiplier
on reaching their threshold. Each comment describes its own threshold.

The counter advances only on confirmed reloads from empty with the
carried weapon. A partial reload leaves the count intact. Each grant
starts the count over and is linked to the triggering reload for the
host to apply and confirm. The workbook leaves duration and stacking
unspecified. Following the legacy rule, Gear issues the multiplier
at the trigger and leaves the resulting magazine state to the host.

Standard Overflowing joins the shared Assault Rifle pool, covering
30 base weapons. Perfectly Overflowing is available for explicit
assignment. Tests cover both thresholds, attribution, replay,
confirmation and the host-supplied base value.

## Frenzy

Weapon Talents D60 gives Frenzy 3% Weapon Damage and 3% Rate of Fire
per complete ten rounds of magazine capacity for nine seconds after
reloading from empty. Weapons Named + Exotics E10 and E30 confirm
Perfect Frenzy uses complete eight-round steps on Huntsman and Sleipner.
Each comment describes its own step size.

The host supplies the effective magazine capacity at the confirmed
reload. The window snapshots the resulting bonus and keeps its
original expiry through further reloads, following the legacy rule.
A capacity smaller than one step produces a zero bonus for that
window. Starting any window requires a confirmed empty reload with
known capacity. The bonus adds within the ordinary Weapon Damage and
Weapon Talent Bonus groups.

Standard Frenzy joins the shared Light Machine Gun pool, covering 19
base weapons. Perfect Frenzy is available for explicit assignment.
Tests cover both step sizes, partial reloads, capacity validation,
carried weapon and encounter scope, and reactivation at expiry.

## Fast Hands and Soft Spot

| Talent | Evidence and implemented behavior |
| --- | --- |
| Fast Hands and Perfect Fast Hands | Weapon Talents D8 gives 3% or 5% Reload Speed per critical hit, up to 40 stacks. The existing Gear stat adds the bonus to the supplied Reload Speed fraction. |
| Soft Spot and Perfect Soft Spot | Weapon Talents D26 and Weapons Named + Exotics E74 and E86 give 19% or 24% Weapon Damage for 15 seconds after destroying a weakpoint. Achilles and Instigator use the Perfect variant in the workbook. |

Fast Hands retains the legacy encounter's stack count through reloads
and has no timed expiry. The workbook gives no reset or expenditure
rule. Soft Spot retains its original expiry when another weakpoint
is destroyed during the active window, matching the legacy rule.
Its contribution uses ordinary Weapon Damage. Both talents are scoped
to the carried weapon and encounter.

Standard Fast Hands joins the shared Assault Rifle, Light Machine Gun
and Submachine Gun pools and the narrower pools for nine curated weapons,
covering 85 base weapons. The curated Assault Rifles also retain
In Sync. Standard Soft Spot joins all seven shared family pools,
covering 153 base weapons. Each Perfect talent is a separate definition
for explicit assignment with its own comment.

At this checkpoint, 35 of the 49 distinct talents in the retained
base-weapon pool profiles have migrated. The remaining pool members are
Back and Forth, Boomerang, Brazen, Breadbasket, Determined, Finisher,
First Blood, Future Perfect, Perpetuation, Precision Strike,
Preservation, Salvage, Sledgehammer and Vindictive. This comparison
covers base-weapon pool eligibility. Named and exotic weapons,
specialization equipment, gear sets and gadgets have their own migration
coverage.

## Breadbasket and Precision Strike

| Talent | Evidence and implemented behavior |
| --- | --- |
| Breadbasket and Perfect Breadbasket | Weapon Talents D2 and Weapons Named + Exotics E92 give 55% Headshot Damage per stack up to three, or 70% per stack up to two. Each body hit adds a stack with its own ten-second expiry. The next confirmed headshot spends the stacks. |
| Precision Strike and Perfect Precision Strike | Weapon Talents D34 and Weapons Named + Exotics E6 and E35 give one stack per defeat beyond 20 metres, up to three or two, respectively. A hit at or within 20 metres spends the stacks to start five seconds of 20% or 35% amplified Weapon Damage against targets in range. |

For Breadbasket, the host supplies the hit region explicitly. A headshot
damage query reads the unexpired stacks before the host confirms the hit.
The rule preserves each original stack expiry at cap. Precision Strike
starts its window after the host confirms the in-range hit. The workbook
leaves triggering-hit damage ordering unspecified. As in the legacy
encounter, a new distant defeat can earn stacks during the window.
Those stacks remain available when the current window ends.

Breadbasket joins all seven shared family pools, covering 153 base
weapons. Precision Strike joins the Assault Rifle, Rifle, Marksman Rifle
and Light Machine Gun pools, covering 86. Perfect variants have their own
comments and remain available for explicit assignment. The retained
base-weapon pools now have 37 of their 49 distinct talents migrated.

## Preservation and Salvage

| Talent | Evidence and implemented behavior |
| --- | --- |
| Preservation and Perfect Preservation | Weapon Talents D4 gives 10% or 15% Armor repair over five seconds on a defeat and the same amount again on a headshot defeat. The P320 XCompact's item-specific 12% profile remains with the named weapon migration. |
| Salvage and Perfect Salvage | Weapon Talents D72 and Weapons Named + Exotics E96 give a 70% or 85% chance to refill the magazine on a defeat. Lightning Rod uses the Perfect profile. |

Preservation interprets the fraction against the wearer's maximum Armor.
The effect targets the wearer through the equipped build. The host
applies the repair over time and owns caps and overlap, which the
workbook leaves unspecified. An absent headshot fact supplies the
ordinary repair amount.

Salvage uses the server-provided sample in the confirmed defeat so
replaying the outcome preserves the decision. Samples are at least
zero and below one. A sample below the talent's chance requests one
refill. The workbook leaves reserve accounting unspecified, and the
host applies its ammunition policy.

Preservation is eligible on all 174 base weapons, including those with
curated pools. Salvage joins the shared Pistol pool, covering 21 base
weapons. Each Perfect variant has its own comment and is available
for explicit assignment. The retained base-weapon pools now have 39
of their 49 distinct talents migrated.

## Finisher and Back and Forth

| Talent | Evidence and implemented behavior |
| --- | --- |
| Finisher and Perfect Finisher | Weapon Talents D73 and Weapons Named + Exotics E88 give 30% Critical Hit Chance and 30% Critical Hit Damage, or 35% and 40% for Perfect. The swap must be less than ten seconds after an enemy defeat by the talent weapon. The bonus lasts 15 seconds. |
| Back and Forth and Perfect Back and Forth | Weapon Talents D35 and Weapons Named + Exotics E39 and E66 give 10% Rate of Fire and 9% Weapon Damage on swap in, or 13% and 12% for Perfect. Swapping away gives 5% and 4.5% for either version. Each bonus lasts ten seconds. |

Gear evaluates confirmed swaps between distinct equipped weapons. The
bonuses apply when calculating stats for the wearer's equipped weapons.
Finisher spends the qualifying defeat on the swap. A later qualifying
swap during the window preserves the original expiry, matching the
legacy encounter.

Back and Forth has one window per build. A swap involving one eligible
weapon uses that source. When both are eligible, the host must supply
the selected source before the swap is recorded. The workbook leaves
precedence unspecified, so Gear preserves the legacy explicit selection.
The chosen bonus replaces the previous one. Rate of Fire uses the
Weapon Talent Bonus group and Weapon Damage uses its ordinary group.

Finisher joins the shared Pistol pool, covering 21 base weapons. Back
and Forth joins the six other shared weapon families, covering 132.
The Perfect variants have their own comments and remain available for
explicit assignment. The retained base-weapon pools now have 41 of
their 49 distinct talents migrated.

## Determined and First Blood

| Talent | Evidence and implemented behavior |
| --- | --- |
| Determined and Perfectly Determined | Weapon Talents D32, D48 and D75 give a guaranteed headshot on the next shot that hits an enemy after a headshot defeat. Weapons Named + Exotics E84 and E89 give Perfect a guaranteed critical headshot and block a defeat it produced from rearming the rule. |
| First Blood and Perfect First Blood | Weapon Talents D46 and Weapons Named + Exotics E81 apply headshot damage to an enemy hit on the first shot or first two shots, respectively, from out of combat or after fully reloading from empty. The shot must be scoped at 8x or higher. |

The host first confirms the shot and its contact, then applies the
issued adjustment when resolving damage. It records the resulting hit
with the adjustment as its cause. Determined uses `#forceHeadshot` or
`#forceCriticalHeadshot`. A miss or a non-enemy hit preserves its
charge. Standard follows the legacy rule and can rearm from a defeat
it produces. The Perfect rule uses the issued cause to prevent that.

First Blood uses `#useHeadshotDamage` for damage evaluation and preserves
the actual hit region in the final event. Every fired shot spends a place
in the sequence, including a miss or an unscoped shot. A complete
reload requires the supplied final round count to equal capacity.
If a weapon carries both talents, the host can use a Determined effect
as the cause of the resulting headshot because it also receives
headshot damage.

Determined joins the Rifle, Marksman Rifle and Pistol pools for 58
base weapons. First Blood joins the Marksman Rifle pool for 17.
Both Perfect variants have their own comments and remain available
for explicit assignment. Base-weapon pool coverage now stands at 43
of the 49 distinct retained talents.

## Boomerang and Brazen

| Talent | Evidence and implemented behavior |
| --- | --- |
| Boomerang and Perfect Boomerang | Weapon Talents D30 and Weapons Named + Exotics E65 give a 50% or 75% chance to return one round on a critical hit. A successful return gives 40% or 50% increased damage on the next shot. The Virginian uses the Perfect profile. |
| Brazen and Perfect Brazen | Weapon Talents D69:E69 and Weapons Named + Exotics E61 and E63 give thresholds of six or four pellets on one enemy, with a maximum of eight counted. The next shot gains 3.5% per pellet in PvE and 2% in PvP, or 1% and 3% for Perfect. |

Boomerang uses the server's confirmed hit sample and the same round
return effect as Lucky Shot. The workbook makes the damage bonus
conditional on the round returning, so Gear arms it when the host
confirms the issued return. The original encounter treated the returned
round request as success. The new modifier adds within ordinary Weapon
Damage. The host owns magazine capacity and reserve accounting.

Brazen uses the number of pellets the host reports on one enemy, with
no aggregation across targets. The next confirmed shot spends the
previous pellet count and can qualify to arm another bonus. The shot's
combat mode supplies the per-pellet rate. Both talents spend their
pending bonus at firing on the same weapon, including on a miss, and
record the shot modifier on the confirmed outcome. The shot-specific
stat API composes that modifier with the supplied context and the
build's current stat contributions.

Boomerang joins the Rifle pool for 20 base weapons and Brazen joins the
Shotgun pool for 19. Perfect variants have their own comments and remain
available for explicit assignment. Base-weapon pool coverage now stands
at 45 of the 49 distinct retained talents.

## Perpetuation and Sledgehammer

| Talent | Evidence and implemented behavior |
| --- | --- |
| Perpetuation and Perfect Perpetuation | Weapon Talents D16 and Weapons Named + Exotics E71 give 75% more damage and duration to the next status applied, with respective cooldowns of 20 and 16 seconds. As in the retained encounter, the cooldown begins on the arming headshot, a pending bonus persists until consumed, and headshots during that time leave it unchanged. |
| Sledgehammer | Weapon Talents D20:E20 gives 15% amplified damage to armour and armour plating and a 20% movement reduction for 10 seconds. The same entry and the retained encounter apply the damage multiplier to all sources. |
| Perfect Sledgehammer | Weapon Talents D20 lists 20% more armour damage and 30% slower movement. Weapons Named + Exotics E53 and E69 and the retained encounter for Lefty and Stage Left give 40% more armour damage and 10% slower movement. The catalog uses the named profile and retains the common ten-second duration. |

The host routes confirmed status applications to the applier's build.
Perpetuation can be spent by a status from a different carried item or
gadget. The issued multiplier adjusts damage and duration on that
application and retains its causal chain.

The host attributes positive grenade damage to the weapon, and Gear
records the mark and its expiry on the confirmed outcome. A subsequent
mark on the same target replaces it. Across builds, the most recent
active mark wins, with encounter effect order breaking a timestamp tie.
The marked target's health damage is unaffected.

Both standard talents join the ordinary pools across all seven weapon
families, covering 152 base weapons each. Curated pools keep their own
membership. Base-weapon pool coverage is now 47 of the 49 distinct
retained talents.

## Future Perfect and Vindictive

| Talent | Evidence and implemented behavior |
| --- | --- |
| Future Perfect and Future Perfection | Weapon Talents D18 and Weapons Named + Exotics E16 give one Gadget Tier per qualifying defeat for 15 or 19 seconds, up to three or four stacks. A defeat already at Tier 6 grants 15 seconds of Overcharge with a 90-second cooldown. Gadget Tier is the Gear term for the workbook's Skill Tier. |
| Scalpel's Future Perfection | Weapons Named + Exotics E85 and the retained Scalpel importer specify three stacks for 19 seconds. The catalog has a separate talent definition and comment for this profile. |
| Vindictive and Perfectly Vindictive | Weapon Talents D12 and Weapons Named + Exotics E38 give the wearer and allies within 15 or 20 metres 16% or 21% Critical Hit Chance and Critical Hit Damage for 20 seconds after defeating a status-affected target. The Perfect display name follows The Grudge's retained definition. |

Future Perfect follows the retained gadget encounter's independent stack
expiries and cooldown. Existing stacks keep their expiries while the
stack count is capped. The server reports the effective Gadget Tier
immediately before the defeat. The encounter records the Overcharge
effect and its duration for the host to apply to the player's gadgets.

Vindictive snapshots recipients from the confirmed defeat. Its original
20-second window stays in effect even if the same weapon qualifies again
before expiry. Each recipient has a grant with the triggering defeat and
rule as provenance. The recipient's build applies its grants through the
normal critical stat calculations. Distinct issued grants add within the
existing flat calculation stage. Repeating the same grant reference in a
query applies it once.

The standard talents each join 152 base weapons across all seven
families. The named variants are available for explicit assignment.
Base-weapon talent pool coverage is 49 of 49 distinct retained talents.

## Named Assault Rifles

`CGTGNamedAssaultRifles` authors all 21 named Assault Rifle detail rows.
Each is a High-End definition with the shared Assault Rifle attribute
slots and canonical fixed talent where specified. First Sight and
Lexington explicitly declare no talent, following the retained empty
pools. Their named upgrades are fixed stats. Acquisition references below
identify source rows for the loot migration.

| Definition | Weapons Named + Exotics | Weapons | Fixed talent or stat |
| --- | --- | --- | --- |
| Caretaker | C2 | C33 | Perfect Killer |
| The Archivist | C3 | C3, ACR-E chassis | Perfect Ranger |
| First Sight | C4 | C8 | 85% innate headshot damage, 2.8-second reload |
| Manic | C5 | C9 | Perfectly Overflowing |
| The Drill | C6 | C14 | Perfect Precision Strike |
| Invisible Hand | C7 | C11, with C10 base RPM | Perfect Allegro |
| Shield Splinterer | C8 | C17 | Perfect Optimist |
| Goalie | C9 | C23 | Perfect Pressure Point |
| Huntsman | C10 | C27 | Perfect Frenzy |
| Born Great | C11 | C34 | Perfect Stabilize |
| Burn Out | C12 | C28 | Perfect On Empty |
| Savage Wolverine | C13 | C36 | Perfectly Close & Personal |
| Pyromaniac | C14 | C39 | Perfectly Ignited |
| Glory Daze | C15 | C50, with C49 base optimal range | Perfectly Near Sighted |
| Mechanical Animal | C16 | C57 | Future Perfection, four stacks |
| Test Subject | C17 | C53 | Perfectly In Sync |
| First Bloom | C18 | C54 | Blossom Harvest |
| Lud | C19 | C46 | Perfect Streamline |
| Kingbreaker | C20 | C59 | Perfect Flatline |
| Lexington | C21 | C40 | 48,699.5 base Weapon Damage, already including the 1,782 increase |
| The Railsplitter | C22 | C61 | Perfectly Accurate |

The Archivist lacks a separate statistics row. Its detail row explicitly
names the ACR-E, so the catalog uses that chassis's fixed stats and
underbarrel interface. Nine other named items combine the named row's
long-rail notation with confirmed compatibility for the matching base
chassis. Kingbreaker uses the separately corroborated long-rail evidence
in the workbook behavior audit. All 11 use the shared interface.

Invisible Hand's reported 782 RPM includes Perfect Allegro's 15%
increase. The catalog starts from 680 RPM. Glory Daze's reported 17 m
rounds the 16.9 m produced by Perfectly Near Sighted on the underlying
26 m. First Sight uses the retained 2.8-second value even though the
named description also mentions a 50% Reload Speed penalty. There is no
separate penalty on top of the recorded reload time.

Perfect Pressure Point uses the standard talent's status trigger and
the documented 20% amplifier. Blossom Harvest applies 3.3% per full
10% of combined armour and health remaining as one amplifier. The host
provides the pre-hit pools. Missing pools give the unmodified damage.
The comparison and focused tests cover the named roster, its fixed
stats and talent assignments, shared attribute slots, confirmed and
inferred mounts, and the two derived-stat corrections.

## Named Light Machine Guns

`CGTGNamedLightMachineGuns` authors all 15 named Light Machine Guns as
High-End definitions with the shared Light Machine Gun roll slots.

| Definition | Weapons Named + Exotics | Weapons | Fixed talent or presentation |
| --- | --- | --- | --- |
| Dare | C23 | C71 | Perfect Flatline |
| Tabula Rasa | C24 | C69 | Perfectly Steady Handed |
| Black Friday | C25 | C77 | Perfectly Unhinged |
| Good Times | C26 | C87 | Perfect Fast Hands |
| The Headline-grabber | C27 | C86 | Perfectly Strained |
| The Stinger | C28 | C78 | Swift |
| Gear Shift | C29 | C79 | Perfectly Measured |
| Sleipner | C30 | C93 | Perfect Frenzy |
| Big Show | C31 | C92 | Perfect Thunder Strike |
| Bellringer | C32 | C91 | Festive firing cue |
| Carnage | C33 | C96 | Perfect Sadist |
| New Reliable | C34 | C103 | Perfectly Optimized |
| Cricket | C35 | C72 | Perfect Precision Strike |
| Rusty | C36 | C102 | Perfect Pressure Point |
| Quiet Roar | C37 | C64 | Perfect Overwhelm |

Dare and Cricket use the HK GR9's locked optic for 5% Critical Hit
Chance. Quiet Roar uses the Stoner's locked muzzle for 30% Stability.
Weapons P63:P64 and P70:P72 establish these carry-forward fittings. Five
named variants combine a long-rail marker with a matching base chassis
that already has corroborated compatibility. Carnage's marker remains
unresolved because the IWI NEGEV has no corroborated replaceable
interface. The QDC limitation remains in the source evidence.

Swift uses the retained cover-to-cover trigger and grants 20% Weapon
Damage for 20 seconds. A second move within the window preserves the
original expiry. Big Show's short E31 description names the 35% shock
amplifier. The retained importer also applies shock on the next hit
after three defeats, using Weapon Talents D21. It shares the full
Perfect Thunder Strike rule.

Bellringer keeps the 66% innate Headshot Damage recorded in Weapons
O91 and the source's empty talent pool. Its item rule records a
presentation cue on each confirmed Bellringer shot. Playback depends on
the host's audio mapping.

## Named Submachine Guns

`CGTGNamedSubmachineGuns` authors all 14 named Submachine Guns as
High-End definitions with the shared Submachine Gun attribute slots.
Slingshot keeps the workbook's empty talent pool and its fixed 60-metre
Optimal Range. The named text reports +45 metres, while the Tactical
UMP-45 has 16 metres. The recorded total takes precedence.

| Definition | Weapons Named + Exotics | Weapons | Fixed talent or stat |
| --- | --- | --- | --- |
| The Grudge | C38 | C116 | Perfectly Vindictive |
| Interchange | C39 | C125 | Perfect Back and Forth |
| Cabaret | C40 | C114 | Perfect Thunder Strike |
| Grown Great | C41 | C146 | Perfect Stabilize |
| Swap Chain | C42 | C134 | Perfect Unwavering |
| Safety Distance | C43 | C153 | Perfect Outsider |
| The Apartment | C44 | C154 | Perfectly Measured |
| Emeline's Guard | C45 | C150 | Perfect Preservation |
| Purist | C46 | C109 | Perfect Streamline |
| The Sleigher | C47 | C145 | Hidden Rock |
| Cold Relations | C48 | C120 | Perfectly Strained |
| Slingshot | C49 | C142 | 60-metre Optimal Range |
| Froth | C50 | C130 | Perfect Immobilize |
| Dark Winter | C51 | C131 | Perfect Killer |

Cabaret and Slingshot combine the named row's long-rail notation with
corroborated base-chassis compatibility. Dark Winter has independent
evidence for the same Long Underbarrel Rail. Cabaret uses the shared
Perfect Thunder Strike rule from Weapon Talents D21 and the retained
importer. It retains the shock-on-hit trigger after three defeats.

Weapon Talents B54:D54 and Weapons Named + Exotics E42 give Unwavering's
300% and 400% Weapon Handling values. A confirmed swap to the weapon
starts the five-second bonus. A defeat with that weapon refreshes the
bonus while it is active. A confirmed swap away clears it and starts a
five-second lockout for the build, including swaps between the two
profiles. Standard Unwavering can be authored explicitly. The retained
ordinary SMG pools stay as recorded.

Hidden Rock issues Confuse on a confirmed headshot from The Sleigher
and starts the 20-second cooldown. The host's application confirmation
can refer back to the issued effect. The source leaves Confuse duration
and status stacking to the gameplay status system.

## Named Shotguns

`CGTGNamedShotguns` authors all 13 named Shotgun detail rows and Stack
Broker, which has a statistics row only. Each uses the High-End tier and
the shared Shotgun layout. Backup Boomstick and Firestarter use the
Auxiliary Shotgun type. The other Sawed-Off Double Barrel retains its
ordinary handheld role.

| Definition | Weapons Named + Exotics | Weapons | Fixed talent or stat |
| --- | --- | --- | --- |
| Rock n' Roll | C52 | C159 | Perfectly Extra |
| Lefty | C53 | C158 | Perfect Sledgehammer |
| Boomstick | C54 | C162 | Perfect Pumped Up |
| The Send-Off | C55 | C167 | Perfect Distance |
| Cuélebre | C56 | C175 | Perfect Jazz Hands |
| Lockdown | C57 | C174 | Perfect Immobilize |
| Tsunami | C58 | C180 | Perfect Pummel |
| Backup Boomstick | C59 | C165 | Preset 17% Weapon Damage Bonus in the major core |
| Firestarter | C60 | C164 | Primer Rounds and Firewall eligibility |
| Like Glue | C61 | C191 | Perfect Brazen |
| Enforcer | C62 | C193 | Perfect Pummel |
| Thorn | C63 | C183 | Perfect Brazen |
| The Mop | C64 | C195 | Preset 10% Armour on Kill in the minor slot |
| Stack Broker |  | C157 | Statistics-only definition with an empty talent layout |

Use the chassis before the talent for three rows. Rock n' Roll starts
with 20 rounds and Perfectly Extra produces 30. The Send-Off starts at
16 metres and Perfect Distance produces 32. Cuélebre starts with a
3.35-second reload and Perfect Jazz Hands grants 50% Reload Speed.
Dividing the base by one plus the speed fraction reproduces the
recorded 2.23 seconds after rounding. Cuélebre and Lockdown have
long-rail notation and matching corroborated chassis interfaces.

Firestarter keeps the retained Auxiliary assignment and requires
Firewall as identified in its acquisition row. The assignment stays
configured while Firewall is inactive. Primer Rounds halves the
target's Burn Resistance for five seconds after a damaging hit. The
latest application refreshes the window across sources. The workbook
leaves stacking and the precise calculation stage unspecified.

Backup Boomstick's preset replaces its inherited damage core and
keeps the other major and minor slots. The Mop's preset replaces its
minor roll and restores 10% of maximum armour immediately after it
defeats an enemy. The workbook supplies no repair duration. Stack
Broker has no retained talent or independently identified mount.

## Named Rifles

`CGTGNamedRifles` authors all 11 named Rifles as High-End definitions
with the shared Rifle attribute slots.

| Definition | Weapons Named + Exotics | Weapons | Fixed talent |
| --- | --- | --- | --- |
| The Virginian | C65 | C236 | Perfect Boomerang |
| Trader | C66 | C198 | Perfect Back and Forth |
| Cooler | C67 | C211 | Refreshing |
| Baker's Dozen | C68 | C209 | Perfect Lucky Shot |
| Stage Left | C69 | C210 | Perfect Sledgehammer |
| Surge | C70 | C217 | Perfect Spike |
| Everlasting Gaze | C71 | C224 | Perfect Perpetuation |
| Harmony | C72 | C234 | Perfectly In Sync |
| Artist's Tool | C73 | C228 | Perfect Rifleman |
| Achilles | C74 | C232 | Perfect Soft Spot |
| Whisper | C75 | C204 | Perfectly Behind You (Whisper) |

The reconciled Rifle rule supplies 80% innate Headshot Damage for
the named rifles, including Achilles, whose older row gives 61%.
Cooler has zero weapon damage and no printed headshot value. It is
authored with zero innate Headshot Damage. Baker's Dozen starts at the
Classic M1A's 10 rounds. Its 30% Perfect Lucky Shot bonus produces the
recorded 13 rounds.

Trader, Baker's Dozen, Stage Left, Surge, Everlasting Gaze and Achilles
combine the named row's long-rail notation with a corroborated chassis.
Surge uses its linked LVOA-C statistics row. The markers on Harmony and
Artist's Tool remain unresolved. Their matching chassis lack corroborated
Long Underbarrel Rail compatibility.

Whisper retains the named row's 20% amplifier through the standard
Behind You rule. It has its own talent definition and value-specific
comment. The 25% Perfect profile remains available for Brutus.

Refreshing follows the retained decay schedule. The first hit starts
an ally's two-second decay timer. Later hits add stacks up to five
without resetting that timer. One stack decays per tick. Gear tracks
stacks per carried Cooler and recipient, and the recipient receives
one 50% Hazard Protection bonus while any qualifying window is active.
The workbook describes the water stream as presentation.

## Named Marksman Rifles

`CGTGNamedMarksmanRifles` authors all 12 named Marksman Rifle detail rows
and Adrestia, which has a statistics row only. The definitions use
High-End and share the Marksman Rifle attribute layout.

| Definition | Weapons Named + Exotics | Weapons | Fixed talent or stat |
| --- | --- | --- | --- |
| The White Death | C76 | C269 | Preset 137% Headshot Damage and curated marksman talent pool |
| Oh Carol | C77 | C268 | Preset 137% Headshot Damage and nighttime firing cue |
| Ekim's Long Stick | C78 | C250 | Perfect Ranger |
| The Darkness | C79 | C240 | Perfect Eyeless |
| Designated Hitter | C80 | C273 | Perfect Reformation |
| Pinprick | C81 | C260 | Perfect First Blood |
| Commando | C82 | C254 | Perfectly Naked |
| Handbasket | C83 | C255 | 386,988.5 base damage and 60 RPM |
| Relic | C84 | C242 | Perfectly Determined |
| Scalpel | C85 | C275 | Future Perfection (Scalpel), three stacks |
| Instigator | C86 | C267 | Perfect Soft Spot |
| Brutus | C87 | C249 | Perfectly Behind You, 25% |
| Adrestia |  | C272 | Statistics-only definition with an empty talent layout |

The White Death and Oh Carol replace the ordinary Headshot Damage
major slot with a preset. The White Death draws from its retained
Ranger, Preservation and In Sync pool. Oh Carol keeps the retained
empty talent layout. Its E77 nighttime note becomes a presentation cue
on a shot confirmed at night. The host supplies the nighttime fact
and the visual asset.

The Darkness and Brutus combine the named row's underbarrel notation
with corroborated chassis compatibility. Relic and Scalpel retain
unresolved underbarrel markers. Pinprick's talent specifies a scope
of at least 8× in E81, but Weapons N260 does not identify its optic rail.
The catalog infers a high-magnification optic mount and admits the
two explicitly rated scopes, CQBSS 8× and VX1 12× from Weapon Mods
B5:F6. Their existing stat modifiers remain intact. The new
magnification value travels with the fitting, and the server confirms
actual scoped magnification when the weapon fires.

Handbasket uses its listed statistics, which already account for
the damage increase and rate-of-fire reduction from its SVD profile.
Adrestia has no retained talent or independently identified mount.

## Named Pistols

`CGTGNamedPistols` authors all 12 named Pistol detail rows as High-End
definitions for the Auxiliary slot. The specialization rewards keep
their assignments configured and are available to use while their
associated specialization is selected.

| Definition | Weapons Named + Exotics | Weapons | Fixed talent or stat | Required specialization |
| --- | --- | --- | --- | --- |
| Orbit | C88 | C310 | Perfect Finisher | |
| Prophet | C89 | C311 | Perfectly Determined | |
| Sharpshooter's 93R | C90 | C278 | Perfect Unwavering | Sharpshooter |
| Survivalist D50 | C91 | C281 | Perfect Sadist (Survivalist D50) | Survivalist |
| Mozambique Special | C92 | C288 | Perfect Breadbasket | |
| Quickstep | C93 | C287 | Sport Mode | |
| Maxim 9 | C94 | C289 | Perfect Spike | Technician |
| P320 XCompact | C95 | C294 | Perfect Preservation (P320 XCompact) | Gunner |
| Lightning Rod | C96 | C297 | Perfect Salvage | |
| TDI "Kard" Custom | C97 | C318 | Preset +1 Gadget Tier while drawn | |
| The Harvest | C98 | C312 | 256,610 base damage and 149 RPM | |
| Diceros Special | C99 | C305 | Perfect Optimist (Diceros Special) | Demolitionist |

The Survivalist D50 uses the 25% bleed-target damage bonus and
three-defeat bleed trigger from E91. The P320 profile repairs 12% of
maximum armour after an ordinary defeat and 24% after a headshot
defeat, over five seconds. Diceros Special gains 4% Weapon Damage per
complete 10% of the magazine missing. These three talents keep their
own comments and share the execution rules with the corresponding
ordinary profiles.

The Kard replaces its minor slot with the Gadget Tier preset and
contributes it while drawn. Sport Mode adds 20% Movement Speed while
Quickstep is drawn and the server explicitly confirms the absence of
another movement bonus. An unknown fact grants no bonus, following the
retained encounter. The Harvest uses the listed statistics, which
already include its named adjustments. The Kard and The Harvest keep
their retained empty talent layouts.

All 98 named-weapon detail rows are now in the catalog, along with
Stack Broker and Adrestia from the statistics-only rows.

## Exotic Assault Rifles

The first four definitions use the Exotic tier, canonical fixed
talents, and locked factory fittings. The named and base releases
retain their existing type references and generation policies.

| Definition | Weapons Named + Exotics | Weapons | Talent | Locked effects |
| --- | --- | --- | --- | --- |
| Chameleon | C101, E100:F100 | C62 | Adaptive Instincts | 15% Critical Hit Chance, 20 magazine rounds, 20% Accuracy, 10% Stability |
| Caduceus (workbook: Caduceus (PTS)) | C102, E102 and its exotic-mod note | C47 | Caduceus | 10% and 5% Critical Hit Chance from separate mounts, 20 magazine rounds, 5% Critical Hit Damage |
| St. Elmo's Engine | C107, E106 and its exotic-mod note | C41 | Actum Est | 15% Critical Hit Damage, 30 magazine rounds, 15% Critical Hit Chance, 10% Weapon Handling |
| Capacitor | C113, E112:F112 | C55 | Capacitance | 15% Critical Hit Chance, 11 magazine rounds, 20% Critical Hit Damage, 10% Weapon Handling |

Capacitor's optic and muzzle use the reconciled Spearfall values from
the workbook behavior audit. Its assault rifle definition uses its own
attribute slots. The second major is Damage to Armour capped at 12%.
The ordinary minor pool excludes that major and retains Health Damage.

Chameleon's head, body and leg counters activate independent 45-second
bonuses at 30, 65 and 20 hits. Hits during an active window leave it in
place. A confirmed combat exit refreshes only the windows that are
still active. The source retains the weapon's 50% innate Headshot Damage.

Actum Est holds its charge at 100 hits. The next confirmed magazine
load requests a full Shock Ammo fill and consumes the charge. A reload
below 100 hits preserves the charge. A confirmed reload with unchanged
round count leaves it armed.

Capacitance gives 7.5% Weapon Damage per supplied Gadget Tier and 1.5%
Gadget Damage per active stack, up to 40. Decay starts after five
seconds without a hit, with the first stack removed one second later
as in the retained encounter. In a slotted build, the Gadget Damage
bonus applies while Capacitor is drawn. The stack timer continues
while holstered.

Caduceus requests an immediate repair equal to 1.5% of dealt
critical damage for the wearer and each supplied ally. The catalog
interprets the repair as armour points. The host supplies eligible
recipients and owns their armour limits. The workbook gives no repair
pool or range for this talent.

## Remaining Exotic Assault Rifles

| Definition | Weapons Named + Exotics | Weapons | Talent | Locked effects |
| --- | --- | --- | --- | --- |
| Eagle Bearer | C105, E104 and its exotic-mod note | C51 | Eagle Strike | 15% Critical Hit Chance, 30 magazine rounds, 20% Critical Hit Damage, 10% Weapon Handling |
| The Bighorn | C109, E108 and its exotic-mod note | C12 | Big Game Hunter | 40% Headshot Damage, 20% Reload Speed, 20% Accuracy, 20% Stability |
| Strega | C111, E110 and its exotic-mod note | C24 | Unnerve | 5% Critical Hit Chance, 20 magazine rounds, 5% Critical Hit Damage, 10% Weapon Handling |
| Agitator | C114 and its exotic-mod note | C18 | Perturb | 10% Critical Hit Chance, 20 magazine rounds, 50% Swap Speed |

Eagle Strike gains one percentage point of Accuracy per confirmed shot
during uninterrupted fire, capped at 30%. The workbook gives the cap
but leaves the ramp unspecified. A confirmed firing stop or swap away
resets the bonus. A headshot defeat starts Tenacity for 15 seconds.
The delay starts at 40%, grows by one point per body hit or five per
headshot with Eagle Bearer, and caps at 80%.

Tenacity has one active window per build. Incoming damage reports issue
an immediate deferral, and expiry issues the amount payable from the
accumulated damage. The window continues to settle if the weapon is
unequipped. For the workbook's unspecified one- and two-defeat
settlements, the catalog removes one third of deferred damage per
confirmed defeat by the wearer, reaching full cancellation after
three. Confirmed server ticks allow expiry to settle during idle time.

The Bighorn requests semi-automatic fire on confirmed scoping and
clears that override on unscoping. Its scoped shot damage factor is
4.5. Headshot stacks grant 6% each and cap at 25. Decay removes 10
stacks every four seconds after reaching cap. A headshot during decay
starts a fresh four-second interval because the source leaves the
length of that postponement unspecified.

Strega tracks marks by target within its carried weapon's encounter
state. Confirmed defeats add a mark to each supplied enemy within
20 metres of the defeated target. Each added mark resets that target's
ten-second expiry and increases the source weapon's amplifier by 15%.
At five marks, additional defeats preserve the existing expiry.

Agitator's one-half Threat multiplier applies to shots from another
equipped weapon while Agitator is holstered. The priming timer starts
on an observed swap away. A draw at or after ten seconds grants the
documented bonuses until the earlier of the next swap away or twenty
seconds. The workbook leaves initial holster time unspecified.

All eight Exotic Assault Rifle detail rows now have definitions,
fixed talents and the documented locked attachments.

## Exotic Light Machine Guns

| Definition | Weapons Named + Exotics | Weapons | Talent | Locked effects |
| --- | --- | --- | --- | --- |
| Bullet King | C117, E116 and J116 | C97 | Bullet Hell | Mag of Holding, 15% Critical Hit Chance, 20% Stability |
| Big Alejandro | C118 and E118 | C105 | Cover Shooter | Source specifies no factory attachments |
| Bluescreen | C121, E120 and F120 | C65 | Disruptor Rounds | 20% Reload Speed, 15% Weapon Handling, 20% Rate of Fire, 10% Stability |
| Iron Lung | C123 and E122 | C94 | Ardent | 10% Critical Hit Damage on each of two fittings, 35 magazine rounds |
| Pakhan | C124 and E124 | C104 | Pakhan | 15% Weapon Damage Bonus, 20 magazine rounds, 15% Critical Hit Chance, 10% Reload Speed |
| Pestilence | C127, E126, F126 and J126 | C80 | Plague of the Outcasts | 10% Rate of Fire, 10% Accuracy, 10% Stability |

Bullet King fires from reserves. The workbook's 100-round figure is
retained as a base stat. Mag of Holding has no numeric bonus. Every
100 confirmed enemy hits with Bullet King request 100 reserve rounds
for the wearer. The source leaves the allies' amount open, so each
host-supplied eligible ally receives the same amount. The host
applies reserve limits.

Cover Shooter gains one point of Weapon Damage per shot fired in
cover, capped at 100%. The boost applies to subsequent shots for
15 seconds, with the shot's prior bonus recorded when it fires.
A confirmed defeat in cover refreshes the active window. Reloading,
holstering or leaving combat clears it.

Ardent uses half Iron Lung's 50-round unfitted magazine as its heat
capacity. Each confirmed shot contributes one unit of heat. An enemy
hit applies Burn if the weapon was already at full heat before the
shot. The host reports confirmed cooling and applies Burn using its
own status rules. The workbook gives neither a cooling rate nor a
Burn duration.

Pakhan earns up to four stacks from confirmed defeats with the
weapon. Each stack requests 30 additional rounds of capacity on the
next confirmed magazine load, based on 75% of the unfitted 40-round
capacity. With the locked magazine and no other modifiers, the
ordinary capacity is 60 and a stacked load has a capacity of 90 to
180. The host applies that capacity and handles reserve accounting.

Bluescreen gains charge on confirmed enemy hits, up to 50. A
non-shield gadget deployment or the defeat of an already marked
enemy discharges its charge. A fatal hit still adds one stack. It
triggers the defeat discharge only when the target already had a
mark. A discharge consumes charge and leaves surviving marks
intact. The source gives the discharged statuses a five-second
duration and leaves mark duration unspecified. The host reports
expiry of a specific mark, so an earlier expiry leaves its refresh
active. At 50 stacks, the host provides the hostile neighbours
within each marked target's area. The rule selects those within
10 metres, deduplicates them, and excludes the defeated actor.
Existing marks and charge remain live through unequipping.

Pestilence snapshots the Weapon Damage reported for each eligible
hit. Each target can hold 50 stacks, with ten seconds of damage
per stack. A defeat from any source can trigger the transfer. A
confirmed hit that also defeats the target can transfer its own
new stack. The catalog uses the first eligible enemy within
25 metres from the host's ordered candidates. The recipient keeps
its own active stacks first and receives as many source stacks as
fit, in application order. Transferred stacks preserve their
original damage and expiry, including after unequipping. The
profile integrates damage over confirmed time with the host
choosing when to apply it. Plague damage uses its own effect and
stays outside Eclipse Protocol's status spreading.

All six Exotic Light Machine Gun detail rows have a definition,
its fixed talent, and the documented factory fittings.

## Exotic Submachine Guns

| Definition | Weapons Named + Exotics | Weapons | Talent | Locked effects |
| --- | --- | --- | --- | --- |
| Backfire | C129, E128, F128 and J128 | C155 | Payment in Kind | 15% Critical Hit Chance, 20 magazine rounds, 15% Critical Hit Damage, 10% Stability |
| The Chatterbox | C131, E130 and F130 | C151 | Incessant Chatter | 15% Critical Hit Chance, 10 magazine rounds, 15% Critical Hit Damage, 10% Weapon Handling |
| Lady Death | C133, E132 and F132 | C117 | Breathe Free | 15% Critical Hit Chance, 10% Reload Speed, 10% Critical Hit Damage, 500% Melee Damage |
| Ouroboros | C135, E134 and F134 | C132 | Rule Them All | 10% Critical Hit Damage, 25% Reload Speed, 10% Rate of Fire, 10% Critical Hit Chance |
| Underboss (workbook: Underboss (PTS)) | C136, E136:H136 | C147 | Gangland Hit | Source specifies no factory attachments |
| Oxpecker | C138, E138 and F138 | C135 | Symbiosis | 50% Optimal Range, 10 magazine rounds on its muzzle, 15% Critical Hit Chance |

Backfire grants 2% Critical Hit Damage for each confirmed positive
enemy damage event. Stacks expire individually ten seconds after
they were earned, and a hit at the 100-stack cap preserves existing
expiries. The shot records its bonus before any later hit. A normal
reload snapshots the current stacks and requests ten seconds of
Bleed without spending them. The source specifies a cumulative
fraction of 0.5% armor damage per stack. The host uses maximum armor
at application as the reference and applies its usual scheduling,
mitigation and overlapping Bleed policy. The source exempts
Parkour! reloads.

The Chatterbox counts confirmed enemies at distances up to and
including 15 metres on a magazine load. It grants 25% Rate of Fire
per enemy, up to five stacks, until the magazine ends. A confirmed
defeat requests the smaller of the free space or half the loaded
capacity. Half rounds round down because the source gives no
rounding rule. Without an observed capacity, the catalog uses
fitted capacity. The factory magazine fits 60 rounds. The host
applies the requested refill and settles reserve accounting.

Breathe Free accumulates four charges per second of confirmed
movement or eight per second of sprinting and preserves fractional
progress. The host submits non-overlapping movement intervals before
the shots they affect. Charge caps at the fitted 32-round magazine
on the workbook profile. A confirmed shot spends one whole charge
even on a miss and records an independent 1.75 damage amplifier.
Each confirmed enemy defeat refreshes the single 20% Movement Speed
bonus for ten seconds. The retained encounter leaves reload and swap
behavior open. The catalog preserves charge across a reload or
holster and keeps recording it for eligible confirmed movement.

Ouroboros remembers the first qualifying status applied to its
wearer in combat before the next magazine load. The next load
replaces any old charge and consumes the pending status, even
outside combat. During combat it charges half of the confirmed
rounds loaded, 25 for a full factory magazine. Odd loads round
down. When the loaded count is unavailable, the rule uses the
reported capacity or the fitted capacity. Charged rounds are
spent first, including on a miss or outside combat. Copying the
status requires an enemy hit in combat. The host supplies its
duration and strength, which the workbook leaves open.

The workbook lists Underboss as a TU 28 Public Test Server item and leaves
its weapon-specific base statistics blank. The approved launch profile
is 39,000 base damage, 850 rounds per minute, a 32-round magazine,
a 1.90-second reload, and 21 metres of optimal range. Its base
output accounts for Gangland Hit's 20% minimum amplification. It
inherits the SMG type's 50% Headshot Damage and attribute slots.
The source specifies no factory fittings. Gangland Hit enters its mark
before resolving the recorded shot's damage. Each agent can mark
one enemy and each enemy can hold four marks. A full target blocks
transfer and keeps the agent's old mark. A fifth agent still gains
40% damage against the target from the four other agents' marks.
The server serializes updates through one mark collection per
encounter and clears marks on a confirmed enemy defeat.

Oxpecker requests a drain of 10% of maximum Shield Health per
confirmed deployed second while using the weapon. It requests
repair of 25% of confirmed enemy damage dealt while a Shield is
deployed. A 2.5-second interval requests 25% drain and 200 damage
requests 50 repair. The host reports deployed intervals and
applies health limits and break behaviour. The workbook leaves
the health basis, clamping and cadence open.

All six Exotic Submachine Guns have their fixed talents and documented
factory fittings.

## Exotic Shotguns

| Definition | Weapons Named + Exotics | Weapons | Talent or intrinsic property | Locked effects |
| --- | --- | --- | --- | --- |
| Lullaby | C141, E140 and F140 | C184 | Sandman | 15% Accuracy, 15% Reload Speed on its magazine, 25% Optimal Range |
| Sweet Dreams | C143, E142 and F142 | C185 | Sandman | 15% Accuracy, 15% Reload Speed on its muzzle, 25% Optimal Range |
| Overlord | C145, E144 and F144 | C168 | Capitulate | 15% Critical Hit Damage, 15% Reload Speed, 20% Stability |
| The Sheriff | C146 and E146:F146 | C192 and H192 | Autentico intrinsic values | Source specifies no factory attachments |
| Scorpio | C149, E148, F148 and the editor's note in E148 | C196 | Septic Shock | 10% Critical Hit Chance, 10% Reload Speed, 10% Stability, 10% Weapon Handling |

Lullaby and Sweet Dreams share the Sandman talent and the
identical optic and underbarrel fittings. They retain separate
reload-speed fittings and the source's 25% innate Headshot Damage.
A confirmed weapon melee hit against a non-elite enemy requests an
immediate defeat. Each carried copy tracks its own 15-second
cooldown. The source leaves cooldown sharing open.

Capitulate requests a five-second Movement Speed penalty of 4%
per confirmed pellet on the target. Each hit replaces that
target's penalty and expiry, including from another Overlord
in the same catalog release. The penalty is in the Movement
Speed calculation group and caps at 100% if a custom shot
reports 25 or more landed pellets. The source supplies neither
a cross-shooter stacking rule nor a penalty cap.

Autentico stays intrinsic to The Sheriff. E146 gives “+35”
without a unit, and the retained profile interprets it as a 35%
built-in Weapon Damage bonus. The catalog stores it and the
100% built-in Accuracy bonus as descriptive values. The shot
uses the workbook's 526,412 base damage and bypasses the normal
distance falloff factor. The item also retains the stat row's
55% innate Headshot Damage.

Septic Shock defaults to one venom stack per qualifying
confirmed shot and accepts the host's explicit stack gain. Each
stack expires individually after ten seconds. Crossing two,
four and six stacks requests Poison, Disorient and Shock.
The host supplies the base duration of each status. The catalog
scales that duration linearly by the fraction of fired pellets
that hit the target. The source leaves the base durations and
scaling formula open.

The editor's correction starts the 20% all-source Damage Taken
amplifier at eight stacks and refreshes it at nine. A further
hit at nine leaves the expiry intact. The catalog uses a
ten-second amplifier window, matching the venom stack duration,
because the source gives no separate duration. A new amplifier
replaces the previous Scorpio amplifier on that recipient.

All five Exotic Shotgun detail rows have definitions and the
documented factory fittings. Autentico remains intrinsic to
The Sheriff's definition.

## Exotic Rifles

| Definition | Weapons Named + Exotics | Weapons | Talent | Locked effects |
| --- | --- | --- | --- | --- |
| Ruthless | C151, E150 and F150 | C199 | Binary Trigger | 15% Accuracy, 10% Reload Speed, 15% Stability, 15% Weapon Handling |
| Merciless | C153, E152 and F152 | C200 | Binary Trigger | 15% Accuracy, 10% Reload Speed, 15% Stability, 15% Weapon Handling |
| Diamondback | C155, E154 and F154 | C237 | Agonizing Bite | 10% Accuracy, 10% Reload Speed, 15% Critical Hit Damage, 10% Stability |
| Doctor Home | C157, E156 and F156 | C213 | Doctor Home | 10% Accuracy, 10% Reload Speed, 10% Stability, 10% Weapon Handling |
| Bittersweet | C158, E158 and F158 | C212 | Transfusion | 5% Headshot Damage on each of two fittings, 10 magazine rounds |
| The Ravenous | C160, E159, F159 and J159 | C229 | Geri and Freki | 5% Critical Hit Chance, 10% Reload Speed, 10% Stability, 5% Critical Hit Damage |
| Vindicator | C161, E161 and F161 | C220 | Ortiz Assault Interface | 15% Accuracy, 5 magazine rounds, 10% Optimal Range, 15% Stability |

Bittersweet carries 70% innate Headshot Damage and the other
six rifles each carry 60%, as listed in their weapon stat rows.

Ruthless and Merciless share their Binary Trigger talent and
four factory fittings. Matching enemy hits on the pull and
release earn one stack. The seventh pair arms the next enemy
hit, which requests a 6× direct hit and a separate 7-metre
explosion at 5× Weapon Damage. The direct factor follows
the retained interpretation of “500% amplified damage” as a
500% increase. The explosion uses weapon damage before the
direct hit's amplifier. Misses leave an armed charge intact.
A spent pair earns no stack. Reloading or swapping away
cancels an unfinished pair and keeps the earned stacks. The
source leaves that interruption policy and explosion recipient
selection open. The host resolves the explosion recipients.

Diamondback selects uniformly among eligible enemies within
20 metres using a confirmed sample and the host's ordered
candidate list. With no enemy in range it selects the closest
one, using supplied order for distance ties. The marked hit
is guaranteed critical and gets a 1.2× damage amplifier.
It consumes the mark and starts the five-second window. The
window grants critical hits without the marked-hit amplifier.
Reloading can select another mark while the window runs and
preserves its expiry. After expiry, the rule requests a
target scan if it has no mark. Defeat of the marked target
clears the mark and requests a scan when the window is idle.
The source leaves distance ties and death handling open.

Doctor Home marks an enemy for five seconds and refreshes the
mark on another hit. Defeat from any source during that window
consumes the mark and drops one pickup, including after the
weapon is unequipped. A confirmed collection emits repair equal
to 10% of each supplied party member's maximum armor and
grants no bonus armor. The source specifies 10% but leaves
the armor basis, mark refresh and pickup lifetime open.
The host controls pickup lifetime and clamps each repair to
the recipient's missing armor.

Bittersweet adds one stack per confirmed enemy headshot, up to
eight. A hit on an ally or gadget requests half the supplied
shot damage per stack as repair. An ally also receives Bonus
Armor for ten seconds at twice the supplied Gadget Repair
bonus per stack, using maximum armor as the basis. At cap,
a positive repair request opens or refreshes the eight-second
guaranteed-headshot window. Stacks survive repair, reload and
swaps. The source leaves stack consumption, persistence, the
armor basis, and overheal handling open. The host applies
health and armor limits.

The Ravenous fires two barrels per trigger and records which
enemy each barrel hit. Both barrels can add primers to the
same target. A hit consumes all of that target's opposite
primers before adding its own. Offensive primers deal 100%
of the supplied Weapon Damage each, with no direct-shot
amplifier carried into the detonation. Defensive primers
grant 4% Bonus Armor and a separate 10% Weapon Damage
amplifier per primer against armor plates for five seconds.
Ten or more detonated primers double those values.

The source leaves primer expiry, overlapping defensive
bonuses and other weapon eligibility open. Primers persist
through reload and swaps until detonated or the target dies.
A new Ravenous plate bonus replaces its previous bonus on the
same wearer. The current bonus applies to any of the wearer's
subsequent recorded armor-plate shots. Bonus Armor uses a
fraction of maximum armor and follows the host's normal armor
limits and replacement policy.

Vindicator chooses one body section per observed enemy while
scoped. It uses the confirmed sample and the host's ordered
eligible sections. A different observation leaves the current
highlight in place until the enemy dies or the scope session
ends. A hit to the highlighted section uses an independent
1.6× shot damage amplifier. Scope exit or swapping away
clears the highlights. The workbook leaves eligibility and
refresh cadence open.

All seven Exotic Rifle detail rows now have definitions,
their fixed talents, and the documented factory fittings.

## Exotic Marksman Rifles

| Definition | Weapons Named + Exotics | Weapons | Talent | Locked effects |
| --- | --- | --- | --- | --- |
| Sacrum Imperium | C164, E163 and F163 | C243 | The Trap | 20% Headshot Damage on the optic, 10% Headshot Damage on the magazine, 20% Optimal Range, 20% Stability |
| Dread Edict | C166, E165 and F165 | C256 | Full Stop | 40% Headshot Damage, 15% Weapon Handling, 10% Critical Hit Chance, 10% Stability |
| Nemesis | C168, E167 and F167 | C276 | Electromagnetic Accelerator | 45% Headshot Damage, 10% Reload Speed, 5% Critical Hit Damage, 5% Weapon Handling |
| Shroud | C169, E169, F169 and J169 | C251 | High Priority Target | 25% Headshot Damage on the optic, 25% Reload Speed, 20% Headshot Damage on the muzzle, 5% Critical Hit Chance |
| Mantis | C172, E171, F171 and J171 | C261 | In Plain Sight | 40% Headshot Damage, 10% Reload Speed, 5% Critical Hit Chance, 10% Stability |

The weapon rows give these marksman rifles zero fixed Headshot
Damage. They inherit the marksman Headshot Damage roll and add
the documented locked fitting values.

The Trap accepts one uninterrupted confirmed scoped crosshair
second per enemy and keeps up to ten live tags. Defeat clears a
target's tag. A tagged headshot defeat by the wearer, including
with another weapon, starts a 30-second cooldown and applies
Burn and a Movement Speed amplifier to the other tagged
enemies for ten seconds. The workbook's 50% in PvE and 20%
in PvP are interpreted as remaining Movement Speed. Burn uses
the host's normal damage rules. A wearer headshot defeat
during cooldown cuts ten seconds, with a floor at the confirmed
event time. A later defeat at that same timestamp can trigger.
Surviving tags stay through cooldown. The catalog permits
triggering while Sacrum Imperium remains equipped and keeps
existing marks available for defeat cleanup after unequipping.
The source leaves tag lifetime and movement composition open.

Dread Edict grants one stack per enemy hit or two per headshot,
up to 20. Weapon Damage adds within its calculation group and
Headshot Damage adds directly. Both bonuses are recorded before
the shot earns any subsequent stacks. A confirmed headshot
defeat refills the vacant rounds using the observed magazine
capacity or the fitted capacity. It preserves the stacks and
issues no reload armor. A confirmed reload spends all stacks for
5% of maximum armor each, lasting ten seconds. Stacks survive a
swap. The host settles ammo reserves and armor limits.

Nemesis records a charge start and spends it on a confirmed
trigger release. Reloading, swapping away or cancelling clears
the pending charge. The supplied resolved fraction applies
from 0% through 100% of Weapon Damage, with both endpoints
inclusive. The workbook leaves the duration and charge curve
open, so the confirmed shot carries the resolved fraction.

Shroud uses the three workbook priority tiers, with Tier 1
highest. The confirmed hostile roster supplies eligible enemy
references and roles. A hit amplifies damage by 2.25× when
the target ties for the highest tier currently in combat.
Targets outside that roster retain ordinary damage. The
editor's note includes the resolved Headhunter bonus in the
amplifier. The ordinary Weapon Damage calculation runs in its
normal order, then the received Headhunter component is added
with Shroud's factor. The source leaves the interaction with
other damage amplifiers open.

Mantis displays red for enemies targeting the wearer and
orange for those focused elsewhere when observed through its
scope. Scope exit or swapping away clears the display.
An enemy hit observed as a headshot or weakpoint hit while
the target is focused elsewhere receives a 1.5× shot damage
amplifier. The resolved Headhunter component is added at its
original value, following the editor's note.

A Mantis headshot defeat requests a reset for a cooling
Decoy. An active Decoy retains one pending reset until its
next positive cooldown starts. The pending reset can settle
after Mantis is unequipped, provided that Decoy remains
equipped. When several Decoys are equipped, the host reports
the affected carried Decoy. A confirmed reset applies only
to the cooldown it originally referenced. The source leaves
equipment-change handling and multiple Decoys open.

All five Exotic Marksman Rifle detail rows have definitions,
their fixed talents, and the documented factory fittings.

## Exotic Pistols

| Definition | Weapons Named + Exotics | Weapons | Talent | Locked effects |
| --- | --- | --- | --- | --- |
| Liberty | C174, E173, F173 and J173 | C282 | Liberty or Death | 5% Headshot Damage, 15% Weapon Handling, 5% Critical Hit Chance, 15% Rate of Fire |
| Whiplash | C175, E175 and F175 | C306 | Faster than Reloading | 10% Critical Hit Damage, 10% Critical Hit Chance, 50% Swap Speed |
| Busy Little Bee | C177, E177, F177 and J177 | C298 | Busy Little Bee | 25% Optimal Range, 10% Reload Speed, 10% Stability, 5% Critical Hit Chance |
| Regulus | C180, E179, F179 and J179 | C313 | Regicide | 10% Reload Speed, 20% Accuracy |
| Tempest | C181, E181, F181 and J181 | C279 | Restrained | 50% Stability, 15% Critical Hit Chance |
| Mosquito | C183, E183, F183 and J183 | C293 | Mosquito Song | 15% Reload Speed, 15% Accuracy |

All six are Auxiliary pistols with 100% innate Headshot Damage.

Liberty gains 2% Weapon Damage per enemy hit, up to 30 stacks.
The consuming headshot keeps the damage its shot recorded and
spends the stacks it already had. It requests repair to the
equipped Shield at 3% of maximum Shield Health per stack. An
equipped Shield is eligible while stowed. With no Shield
equipped the headshot still consumes the stacks. The workbook
leaves the health basis and consuming-headshot order open.
When there are multiple Shields, the host supplies the
affected carried Shield and applies the repair limits.

Whiplash primes five seconds after a confirmed swap away.
An elapsed-time observation issues the holstered reload once.
Drawing at or after the boundary issues any still-owed reload
and requests reloads for the weapons in the Primary and
Secondary slots. A plain list of equipped items has no slot
assignments. The rule uses the actual slot assignments to
identify those two weapons. A primed draw gives the listed
20% Rate of Fire and 50% Weapon Damage bonuses until the
magazine empties, an ordinary reload completes, or another
swap occurs. Confirmation of the holstered reload keeps
the primed bonus active. The host settles ammo reserves.

Busy Little Bee counts confirmed hits on distinct hostile
targets, including any hostile proxies supplied by the host.
It caps at ten and transfers the pending stacks to the
weapon drawn on the next swap away. The weapon gets a
`1 + 0.2 × stacks` shot amplifier for ten seconds. Another
weapon swap or exact expiry clears the amplifier. Pending
stacks otherwise persist.

Busy Little Bee excludes Headhunter from its own amplifier.
When multiple rules describe the same resolved Headhunter
component, the gear runtime applies it once using the
highest explicitly applicable value. The workbook leaves
this cross-talent composition open. A qualifying Shroud shot
can amplify that component as specified by High Priority
Target while Busy Little Bee amplifies the ordinary shot.

Regulus requests a 5-metre blast on its own confirmed headshot
defeat. The blast uses four times the supplied Weapon Damage.
The catalog includes the exact range boundary and excludes the
defeated enemy. It issues the blast even when no enemies qualify.
Bleed applies only to the enemies the host confirms were hit
within the issued recipient list. The host handles final
damage settlement and the duration and strength of Bleed,
which the source leaves open.

Tempest declares its fully automatic fire mode on the weapon
definition. A confirmed break of the wearer's equipped Shield
starts or refreshes a 20-second window. Shots recorded during
that window receive a 1.25× Weapon Damage amplifier, including
shots recorded at the break time. A swap leaves the timer
running. The workbook leaves timing across swaps, trigger
scheduling and composition with other multipliers open.

One Mosquito encounter coordinates the participating players.
Each confirmed hostile hit adds a stack to its target, and
each stack expires five seconds after that hit. The fifth hit
clears pending stacks on every target and requests forced
targeting of the player who landed it. The forced targeting
and 1.25× Damage Taken amplifier last five seconds. The
amplifier applies to armor and armor plating following the
editor's note. A new activation replaces the existing
amplifier on the same enemy. The source leaves timing across
individual stacks and repeat activation open. The host
applies the requested AI targeting and reports the damage layer.

All six Exotic Pistol detail rows now have definitions, their
fixed talents and the documented factory fittings. This completes
the 43 Exotic weapon definitions.

## Brand sets and regular gear

| Catalog coverage | Workbook evidence and interpretation |
| --- | --- |
| 37 brands, 111 thresholds and 222 mode values | `Brandsets!C2:M38`. Uses the effective PvE and PvP values in the retained `CIWorkbookFamilyData class>>brandRows`, including the corrections reconciled in the [workbook behavior audit](workbook-behavior-audit.md). |
| 185 regular pieces | The five slots generated per brand by `CIThatGameLaunchCatalog class>>gearSlots` and `CIWorkbookFamilyData class>>registerRegularPiecesFor:classified:coreSlots:evidence:in:`. The workbook catalog calls the Chest piece “Vest.” Mask, Vest and Backpack each have a replaceable Gear Mod socket. |
| Core and minor attributes | `Brandsets!D2:D38`, `Attribute Info` and the retained `CIWorkbookAttributeData`. Armour rolls from 16,594 to 170,000 and Weapon Damage Bonus rolls from 1.5% to 15%. Utility contributes one Gadget Tier. Both minor slots share the twelve standard gear choices and their workbook maxima. |

Set effects use the item type of the weapon supplying the stat query for
class-specific Weapon Damage. Those contributions share the additive Weapon
Damage group with the gear core. Total Armour multiplies the sum of base
armour and flat gear armour in its own group. Magazine Size has its own
group. Rate of Fire and Optimal Range share their existing additive groups
with other proportional weapon bonuses. Increased Threat scales base Threat.
These group assignments are migration choices where the workbook describes
the percentage without specifying its interaction with other bonuses.

A stat query without a combat mode uses PvE for mode-dependent brand
bonuses. Explicit PvP queries use the recorded PvP values. Gadget
Efficiency contributes to damage, haste, duration, health, repair and status
effects in addition to reporting its own value. Percentage Armour
Regeneration and flat Armour Regeneration are separate inputs. The caller
supplies base values for proportional stats and consumes regeneration,
resistance and threat totals when settling gameplay.

The authored core range applies across progression tiers until level and
tier curves are defined. Each minor slot currently selects independently
from the shared pool, following the retained slot declarations. The workbook
catalog has no regular Holster definitions in this batch. Chest and
Backpack talent pools, named and Exotic pieces, and Classified sets remain
open.

The clean catalog check compares all 222 mode values and the layouts of all
185 pieces against the retained definitions. `CGTGBrandSetsTest` exercises
mixed builds, weapon scope, progression core bounds and Gadget Efficiency.

## Wearable gear modifications

`Attribute Info!E38:E48` supplies 11 wearable gear mod definitions and their
standard maxima. Each mod rolls one attribute and fits by exact carried
instance. The 111 regular Mask, Vest and Backpack sockets share the Gear Mod
interface and validate those same limits. A fitted mod contributes its rolled
value while its host gear is equipped. Each carried copy can be fitted in only
one socket at a time.

The source gives standard maxima without minima. Generation and socket
authoring use zero as the minimum until gear progression defines a stronger
lower bound. Column F leaves Prototype maxima unspecified.
The Status Effect Resistance entry rolls one of the eight statuses listed in
the sheet, each with the same 10% maximum. Fire maps to the existing Burn
Resistance attribute and the source spelling “Ensare” maps to Ensnare.

Armour on Kill from the mod is a flat point amount, separate from the
fractional bonus from brand sets. Gadget Duration joins its proportional
calculation group. Incoming Repairs reports an additive repair bonus and
the host settles the actual repair. The other mods feed the calculation rules
for their named stats.

The clean catalog check compares the 11 definitions with the retained rows,
including 18 accepted attribute bounds on every regular gear socket.
`CGTGGearModsTest` verifies fitting, generation, rejection of incompatible
mods, and the effect of installing or removing the exact carried mod.

## Chest talents and named vests

| Talents | Workbook evidence | Named vest |
| --- | --- | --- |
| Braced and Perfect Braced | `Gear Talents!D20:K20`, `Gear Named + Exotics!D33:G33` | Vedmedytsya Vest, Petrov Defense Group |
| Glass Cannon and Perfect Glass Cannon | `Gear Talents!D12:K12`, `Gear Named + Exotics!D34:G34` | The Sacrifice, Providence Defense |
| Spotter and Perfect Spotter | `Gear Talents!D13:K13`, `Gear Named + Exotics!D39:G39` | Closer, Uzina Getica |
| Gunslinger and Perfect Gunslinger | `Gear Talents!D4:K4`, `Gear Named + Exotics!D47:G47` | Robin, Royal Works |
| Obliterate and Perfect Obliterate | `Gear Talents!D7:K7`, `Gear Named + Exotics!D49:G49` | Equalizer, Unit Alloys |

The 37 regular brand vests draw from the shared Chest Talents pool. It contains
the five migrated Standard talents. Each named vest comes with its fixed
Perfect talent and joins the documented brand. The named vests use the
High-End tier, retain the documented core and two basic minor rolls, and accept
the wearable mods in their gear socket. Standard and Perfect comments give
each talent's own values for both combat modes.

Robin's row gives a 28% PvE Total Weapon Damage bonus, while the general Perfect
Gunslinger row gives 30%. The retained catalog uses 28% for Robin after the previous
workbook reconciliation. That value and the documented 20% PvP bonus are carried
forward. Gunslinger accepts confirmed swaps between distinct equipped weapons
and applies its activation and suppression windows in the confirmed event's
mode. Swaps during suppression leave its expiry intact. For Obliterate, earlier
stacks keep their individual expiries, including when another hit arrives at
cap. Both rules place their bonuses in the Total Weapon Damage group.

Glass Cannon contributes independent amplifiers to the Damage Dealt and Damage
Taken settlement stats. The game host supplies the already calculated damage
for that stage. Spotter uses the confirmed target pulse status on either a
weapon or gadget stat query. Braced uses the wearer's confirmed cover fact
and adds to Weapon Handling. Mode-dependent queries and swaps default to PvE
when their existing callers omit the mode.

The clean catalog check compares the five named rows and verifies that all 37
regular vests share the Standard pool. `CGTGChestTalentsTest` exercises both
variants and modes, including confirmed swaps, cap and expiry boundaries, and
the two damage directions for Glass Cannon. The remaining chest and backpack
talents and their named pieces still need migration.

## Chest talents triggered by confirmed actions

| Talents | Workbook evidence | Named vest |
| --- | --- | --- |
| Focus and Perfect Focus | `Gear Talents!D5:K5`, `Gear Named + Exotics!D43:G43` | Pristine Example, Airaldi Holdings |
| Spark and Perfect Spark | `Gear Talents!D6:K6`, `Gear Named + Exotics!D37:G37` | Door-Kicker’s Knock, Grupo Sombra S.A. |
| Unbreakable and Perfect Unbreakable | `Gear Talents!D14:K14`, `Gear Named + Exotics!D35:G35` and the retained PvP reconciliation | Zero F’s, Badger Tuff |
| Skilled and Perfectly Skilled | `Gear Talents!D21:K21`, `Gear Named + Exotics!D38:G38` | Caesar's Guard, Empress International |
| Tag Team | `Gear Talents!D22:K22`, including the unchanged PvP profile and absence of a Perfect variant | Standard only |
| Trauma and Perfect Trauma | `Gear Talents!D23:K23`, `Gear Named + Exotics!D40:G40` | Cherished, Habsburg Guard |

The six Standard talents join the shared pool used by all 37 regular brand
vests. The named vests retain their fixed Perfect talents, High-End tier and
usual minor and gear-mod slots. Caesar's Guard has a fixed Utility core.

Focus uses full elapsed seconds in uninterrupted scoped aim at 8× or higher.
The confirmed aim change or weapon swap clears the relevant ramp. Spark
applies only to enemy damage from an equipped gadget and preserves its
original expiry on repeated hits. Both contributions use the Total Weapon
Damage group.

Unbreakable uses the retained resolved PvP profile of 20% or 35% maximum armor,
on a shared 30-second cooldown. The host supplies the wearer's maximum armor
on confirmed depletion and settles the issued repair. Trauma requires a head
or specifically confirmed chest hit, so the older generic body-hit fact
doesn't imply Bleed. Blind and Bleed recharge independently. Status duration
and Bleed damage remain the host's responsibility.

Skilled takes the server's recorded chance sample on confirmed gadget defeat.
A sample equal to the chance does not trigger a reset. A successful roll with
no active cooldown banks one reset for the next positive cooldown. Tag Team
replaces the mark with the most recently damaged enemy, and a qualifying
weapon hit consumes it only when a gadget is cooling. The four-second
cooldown begins when the mark is consumed. The host confirms each issued
cooldown effect. Pending reductions can compose on the same cooldown and
a stale effect leaves a later cooldown intact.

The clean catalog check compares the five named vest rows to the workbook.
`CGTGTriggeredChestTalentsTest` tests both modes on the same server timeline
and exercises mark replacement, reduction composition, stale confirmations,
and the one-reset bank.

## Chest talents that use armor and weapon actions

| Talents | Workbook evidence | Named vest |
| --- | --- | --- |
| Intimidate and Perfect Intimidate | `Gear Talents!D8:K8`, `Gear Named + Exotics!D29:G29` | Hunter-Killer, Golan Gear Ltd |
| Headhunter and Perfect Headhunter | `Gear Talents!D9:K9`, `Gear Named + Exotics!D31:G31` | Chainkiller, Walker, Harris & Co. |
| Vanguard and Perfect Vanguard | `Gear Talents!D15:K15`, `Gear Named + Exotics!D32:G32` | Pointman, Gila Guard |
| Entrench and Perfect Entrench | `Gear Talents!D17:K17`, `Gear Named + Exotics!D42:G42` | Bober, Zwiadowka Sp. z o.o. |
| Reassigned | `Gear Talents!D25:K25` | Standard only |

All five Standard talents join the regular vest pool. The four named vests
keep their brand, High-End tier, fixed Perfect talent, core bounds, two
minor rolls and gear-mod socket.

Intimidate follows the exponential correction in G8. The server records
whether the wearer has bonus armor. The first bonus armor starts the
ramp, further positive amounts preserve it, and loss of all bonus armor
clears it. The stat query supplies the target distance, including the exact
10-metre boundary.

For Headhunter, the host records the resolved damage on a confirmed headshot
defeat. The next confirmed enemy shot supplies its Weapon Damage and
Headshot Damage inputs before the host settles the hit. Misses and shots
without those inputs leave the charge available until its boundary. The
engine resolves the capped bonus as damage after ordinary amplifiers.
Shroud, Mantis and Busy Little Bee use the same resolved amount. A current
Headhunter talent takes precedence over the older host-provided bonus fact.
The host can then record the resulting hit and rearm on a qualifying defeat.

Vanguard uses the full PvP profile from K15 and supplies separate Shield
invulnerability and ally armor effects. The Shield deployment can carry
the wearer's armor snapshot and allied recipients. Bonus armor points use
the wearer's maximum armor and exclude the wearer. Duplicate observations
of an ongoing deployment leave its cooldown intact.

Entrench uses the item's two-second PvE cooldown for Perfect Entrench on
Bober. The general PvE talent row lists one second. The host supplies the
wearer's armor snapshot on the hit. Both armor thresholds are strict and
the host settles the issued repair using the wearer's maximum armor.

Reassigned asks the host to select a permitted ammo type for the equipped
auxiliary weapon. While the choice is pending, additional defeats for that
weapon issue no new request. A declined choice leaves the talent ready.
The cooldown starts once the choice is confirmed. A choice for a replaced
weapon is discarded. Ammo eligibility, selection and capacity are host
responsibilities.

The clean catalog check compares each named vest to its retained workbook
row. `CGTGWeaponAndArmorTalentsTest` verifies both modes, strict thresholds,
cooldown and expiry boundaries, shot amplifier composition and follow-on
confirmation.

## Team support chest talents

| Talents | Workbook evidence | Named vest |
| --- | --- | --- |
| Empathic Resolve and Perfect Empathic Resolve | `Gear Talents!D10:K10`, `Gear Named + Exotics!D48:G48` and L48 | Benefactor, Edelweiss GPz |
| Overwatch and Perfect Overwatch | `Gear Talents!D11:K11`, `Gear Named + Exotics!D36:G36` | Ferocious Calm, Fenris Group AB |
| Protected Reload and Perfect Protected Reload | `Gear Talents!D16:K16`, `Gear Named + Exotics!D44:G44` and the retained PvP reconciliation | Sleight, Urban Lookout |

The Standard talents join the shared pool used by all 37 regular brand vests.
The three named vests retain their fixed Perfect talent, brand, High-End tier,
documented core, two basic minor rolls and gear-mod socket. Benefactor has a
fixed Utility core.

Empathic Resolve uses linear progression between the documented low and high
bonuses at Gadget Tier zero and six. The workbook leaves the intermediate
values open. Benefactor uses the item-specific 10-second PvE duration, and
Standard uses 20 seconds. Both last seven seconds in PvP. The host routes
confirmed repairs to the repairer's build and publishes the issued effect to
the repaired recipient. Each recipient has an independent duration. A later
repair from the same source replaces the previous grant.

Overwatch warms up only during continuous cover and preserves an active
grant while moving directly between cover positions. Confirmed cover
observations identify the wearer, mode and current allies. Confirmed game
events, including encounter ticks, advance the warm-up and publish grants
or withdrawals. Recipients entering or leaving the roster receive the
corresponding grant or withdrawal.

Protected Reload uses the wearer's maximum armor and counts the equipped
pieces whose major roll is an Armor core. Ally progression is linear
between the documented endpoints. This gives three percentage points per
core in Standard PvE, five in Perfect PvE, and two in both PvP profiles. A
confirmed reload observation identifies the actor and their relationship to
the wearer. Starting or ending one person's reload updates their grant.
Gear removal withdraws sustained grants on the next confirmed event routed
to the source build.

Empathic Resolve and Overwatch use separate Total Weapon Damage and Total
Gadget Damage calculation groups. The recipient build consumes the supplied
stat effects in the same order in which the server issued them. A withdrawal
or expiry of a replacement leaves that source inactive even if an older
effect still appears in the recorded history.

The clean catalog check compares all three named vests with the retained
workbook rows. `CGTGTeamSupportTalentsTest` verifies both mode profiles,
replacement expiry, separate recipients, cover moves and grant withdrawal
after a reload or worn talent ends.

## Armor kits, grenades and gadget stack talents

| Talents | Workbook evidence | Named vest |
| --- | --- | --- |
| Efficient and Perfectly Efficient | `Gear Talents!D18:K18`, `Gear Named + Exotics!D30:G30` | Everyday Carrier, Belstone Armory |
| Mad Bomber and Perfectly Mad Bomber | `Gear Talents!D19:K19`, `Gear Named + Exotics!D41:G41` | Carpenter, Lengmo |
| Kinetic Momentum and Perfect Kinetic Momentum | `Gear Talents!D3:K3`, `Gear Named + Exotics!D46:G46` | Impetus, Wyvern Wear |

The shared regular vest pool includes all three Standard talents. The named
vests use their fixed Perfect talents, recorded brands and cores, High-End
tier, two basic minor rolls, and gear-mod socket. Impetus has a fixed Utility
core.

Efficient arms against the continuous equipped interval, starting at the
confirmed equip time or the first confirmed clock observation when equip
time is unavailable. Replacing assignments with the same equipped object
preserves that interval. Unequipping and equipping starts a fresh interval.
Kit use supplies the authoritative chance sample. Equality with the retention
chance spends the kit. Once armed, the specialization bonus multiplier applies
independently of the retention decision. The host settles the kit action
using the issued modifier.

Mad Bomber exposes the radius increase as a stat. The confirmed aiming input
grants 15% of maximum armor and reports whether the character may cook the
grenade in-game. Releasing aim withdraws the armor and clears that permission.
The host reports each grenade's resolved defeats together. A lethal result
issues a single refund for that confirmed grenade instance. The host owns
the game grenade simulation and grenade inventory.

Kinetic Momentum takes each confirmed stack opportunity from the game host.
An equipped gadget must be deployed or ready, and the wearer must be in
combat. Entering cooldown clears that gadget's stacks. Leaving combat stops
stack gain and preserves existing stacks on eligible equipped gadgets.
Unequipping the gadget or the granting vest ends the corresponding stack
interval. Damage and repair use their respective total calculation groups.
The workbook leaves the cadence of stack opportunities open.

The clean catalog check compares all three named vest rows.
`CGTGConsumableChestTalentsTest` verifies both modes, time and chance boundaries,
unchanged equipment intervals, aim withdrawal, one refund per resolved grenade,
and independent stack caps and resets across gadgets.


## Gadget profiles and deployment talents

The catalog has all 43 variants from the workbook gadget sheets across 12
families. The 270 stat tracks carry a base magnitude where the workbook
provides one, and adjustments for gadget tiers 1–6 and Overcharge. An
unchanged tier carries through the base value. Seven unlabeled rows are named
Cone Angle, Rate of Fire or Drone Speed after their repeated tier text.
Incinerator's second PvP Damage row (8,494) is interpreted as PvP Burn Damage
alongside its first PvP Damage row (10,617). Mender's first Duration row
(25 seconds) is used as cooldown and its second (180 seconds) as duration.

For launch, six tracks with blank adjustments retain their known base value
at tiers 1–6 and Overcharge. Demolisher Firefly cooldown is 50 seconds,
Sniper Turret cooldown is 20 seconds, and Incinerator Turret burn duration
is 4 seconds. Reinforcer Chem Launcher uses 39,817 for Repair Over Time,
99,543 for PvP Ally Repair, and 19,908 for PvP Repair Over Time. Applicable
haste and other modifiers still apply. Missing base values remain unknown.

The written Utility-tier and Overcharge adjustments from `Skill List` use
the following launch interpretations. Defender Drone Damage Reduction,
Fortified Smart Cover Bonus Armor, Explosive Resistance, and Pulse Resistance,
Precision Smart Cover Weapon Handling and Damage to targets out of cover, and
Reviver Hive Revive Armor all add percentage points. Banshee Pulse Cone Angle
scales the base angle, including the repeated +20% at tiers 2 and 3. Bombardier
Drone adds 5 metres to Blast Radius at Overcharge. Booster Hive Stim Efficiency
scales the base buff and Striker Shield applies the listed strength as a
multiplier on its base bonus per enemy. Banshee Pulse Charge Speed multiplies
the host charge-up speed by 2 at Overcharge. Its cooldown stays at 30 seconds
before haste at every tier.

The five Hive Drone Speed tracks use a 1.0 multiplier on the host movement
speed, following the Firefly speed convention. EMP Sticky Bomb Disrupt
Duration uses a 3-second base, matching the Jammer Pulse baseline. The
existing adjustments carry that duration through Overcharge. Incinerator
Turret uses a 30-degree full cone as a launch tuning value. Its existing
scaling gives 39 degrees at tier 6 and 90 degrees at Overcharge.
Assault Turret fires at 600 rounds per minute at all tiers. Sniper Turret
fires once every 2.75 seconds through tier 6 and doubles its rate at
Overcharge. At base PvE damage per hit of 26,545 and 729,985 respectively,
the two produce 265,450 and approximately 265,449 damage per second while
firing and landing every shot. The parity target uses base PvE damage.

Hives use Refill Speed for the time to the first available charge. Chem
Launchers use Ammo Cooldown. A confirmed cooldown event supplies the current
gadget tier and external haste. Haste from a tier adds to external haste
before the duration is calculated. On equip the gadget starts with its
positive base cooldown. The Specializations sheet links Artillery to
Demolitionist, Mender to Survivalist, Artificer to Technician, Banshee to
Gunner, Tactician to Sharpshooter, and Striker Shield to Firewall. The six
gadgets reference those catalog specializations directly. Charge accounting,
gadget expertise upgrades, individual Overcharge behaviors and gadget mods
remain open.

| Talents | Workbook evidence | Named gear |
| --- | --- | --- |
| Explosive Delivery and Perfectly Explosive Delivery | `Gear Talents!D2:F2,K2`, `Gear Named + Exotics!F45:G45` | Combustor, Palisade Steelworks chest |
| Tamper Proof and Perfectly Tamper Proof | `Gear Talents!D24:K24`, `Gear Named + Exotics!D22:G22` | Proxy, Palisade Steelworks backpack |

The shared regular vest pool now covers all 24 Standard talents. Combustor
and Proxy have fixed Perfect talents, an Armor core, two basic minor rolls
and a gear-mod socket.

Explosive Delivery uses a shared pool of 17 gadget variants. It includes
Remote Pulse, Turrets, Hives, Traps, Decoy and the Explosive, Cluster and
Mender Seeker Mines. A confirmed landing for a thrown active deployment
starts its pulse schedule. The PvE profile uses a 1.5-second delay, a
5-second repeat interval, a 5-meter radius and 25–100% damage. PvP uses
2.5 seconds, 8 seconds, 3 meters and 20–80% damage. Damage interpolates
linearly across tiers 0–6 using the host's confirmed reference damage.
Pulses preserve their scheduled time and landing cause, and the host
resolves their hits. Ending a deployment or re-equipping its gadget ends
the previous schedule.

Tamper Proof keeps a separate cooldown for each eligible deployment.
Both versions arm after two seconds and use a 3-meter PvE radius or
a 4-meter PvP radius. Standard has a 10-second PvE or 15-second PvP
cooldown. Perfect has an 8-second PvE or 10-second PvP cooldown and
adds Decoy to the Standard pool of ten variants. The workbook leaves Shock duration open.
Gameplay references resolve to the catalog's shared item pools during
build. The talent definitions carry the rule parameters and item references.

The clean catalog comparison covers all 2,160 gadget tier positions and
both named items. `CGTGGadgetVariantsTest` and `CGTGDeploymentTalentsTest`
exercise confirmed cooldowns, specialization eligibility, pulse timing,
causation, distance boundaries and separate deployment cooldowns.

## Damage and repair backpack talents

| Talents | Workbook evidence | Named backpack |
| --- | --- | --- |
| Combined Arms and Perfect Combined Arms | `Gear Talents!D26:G26`, `Gear Named + Exotics!D21:K21` | Force Multiplier |
| Tech Support and Perfect Tech Support | `Gear Talents!D27:G27`, `Gear Named + Exotics!D16:K16` | Percussive Maintenance |
| Shock and Awe and Perfect Shock and Awe | `Gear Talents!D28:G28`, `Gear Named + Exotics!D12:K12` | Strategic Alignment |
| Vigilance and Perfect Vigilance | `Gear Talents!D29:G29`, `Gear Named + Exotics!D15:K15` | The Gift |
| Wicked and Perfectly Wicked | `Gear Talents!D35:G35`, `Gear Named + Exotics!D11:K11` | Anarchist's Cookbook |

All 37 regular brand backpacks share the five Standard talents in the
Backpack Talents pool. The five named backpacks carry their fixed Perfect
talents. Each keeps its recorded core, two basic minor slots and a gear-mod
socket. Three workbook brand spellings resolve to their existing catalog
definitions for China Light Industries, Alps Summit Armaments and Golan
Gear Ltd.

Combined Arms uses a confirmed enemy hit by an equipped weapon. Tech Support
uses a confirmed defeat by an equipped gadget. Shock and Awe and Wicked use
a confirmed hostile status application routed to the applier's build. The
new status observation can explicitly identify an ally or enemy and the
combat mode. Existing status observations retain their default PvE mode and
their hostile-target convention. A later qualifying event refreshes the
window without stacking it. The window belongs to the continuous equipment
period and uses confirmed server time. Activation emits the duration for
the game UI.

Combined Arms follows the earlier TUY8S3.2 reconciliation for its PvP
duration and bonuses. Tech Support and Shock and Awe use the TUY8S3.1 PvP
profiles retained in the workbook behavior audit. The workbook leaves PvP
for Wicked and Vigilance empty. Both reuse their documented values in both
modes. Vigilance receives actual damage from the game host, ignores a zero
amount and measures its suppression from the most recent positive hit.
A confirmed unequip ends the prior wear interval.

The clean model check compares all five named rows. The GT tests cover
regular and fixed selection, both combat modes, refresh, exact expiry,
hostile eligibility, and the difference between keeping and restarting
an equipment period.

## Combat backpack talents

| Talents | Workbook evidence | Named gear |
| --- | --- | --- |
| Versatile and Perfect Versatile | `Gear Talents!D30:G30`, `Gear Named + Exotics!D17:K17` | Vigil, Legatus S.p.A. |
| Unstoppable Force and Perfectly Unstoppable Force | `Gear Talents!D31:G31`, `Gear Named + Exotics!D10:K10` | Backbone, Lengmo |
| Companion and Perfect Companion | `Gear Talents!D32:G32`, `Gear Named + Exotics!D28:K28` | Henri chest, Electrique |
| Composure and Perfect Composure | `Gear Talents!D33:G33`, `Gear Named + Exotics!D25:K25` | Bulldog, Royal Works |
| Concussion and Perfect Concussion | `Gear Talents!D34:G34` | Workbook gives no named assignment |

The regular Backpack Talents pool now contains ten Standard talents. The
four named pieces carry their fixed Perfect talents, two basic minor rolls
and one gear-mod socket. Henri has a Utility core, Backbone rolls Armor,
and Vigil and Bulldog roll Weapon Damage. Henri's Perfect Companion is
a chest talent. Perfect Concussion is a separate executable definition
with no production acquisition in this batch. The workbook's Legatus
S.p.A. maps to the existing Legatus S.p.A brand definition.

Versatile requires a confirmed swap between equipped Primary and Secondary
weapons. It applies an independent amplifier to the incoming weapon.
Ranges below 15 metres belong to the close band and ranges beyond 25
metres belong to the far band. Both boundaries belong to the middle band.
A blocked equipped swap clears the active window. A different instance
of the same weapon type shares that type's five-second cooldown, and a
qualifying ten-second window belongs to the particular incoming copy and
its current equipment period.

Unstoppable Force uses the PvP values reconciled from TUY8S3.2. Each
confirmed grenade defeat contributes the authored number of stacks. When
the game confirms several defeats from one grenade, the per-defeat grant
is multiplied by the confirmed count and limited by the cap. All active
stacks share a window and a new defeat refreshes it even at the cap.

Companion reads the server's latest eligible ally and gadget distances.
Either source qualifies at the inclusive radius, and both sources together
grant one bonus. The host identifies eligible devices from the game state.
Composure uses confirmed cover observations and pauses during cover-to-cover
movement. Active observations continue when equipment changes. Concussion
tracks the headshot and headshot-defeat windows separately. A qualifying
headshot starts a fresh hit window using the current weapon's duration.

Versatile, Companion, Composure and Concussion use the documented PvE
profiles where the workbook leaves PvP blank. The clean catalog check
compares all four named rows. Live GT tests exercise the full distance
bands, cooldown, expiry, grenade stack caps, cover and proximity changes
and both headshot windows.

## Armor backpack talents

| Talents | Workbook evidence | Named backpack |
| --- | --- | --- |
| Clutch and Perfect Clutch | `Gear Talents!D37:G37`, `Gear Named + Exotics!D18:K18` | Devil's Due |
| Safeguard and Perfect Safeguard | `Gear Talents!D38:G38`, `Gear Named + Exotics!D26:K26` | Momma Badger |
| Bloodsucker and Perfect Bloodsucker | `Gear Talents!D39:G39`, `Gear Named + Exotics!D7:K7` | Liquid Engineer |
| Leadership and Perfect Leadership | `Gear Talents!D40:H40`, `Gear Named + Exotics!D24:K24` | Cap'n |
| Protector | `Gear Talents!D41:G41` | Standard only |
| Adrenaline Rush and Perfect Adrenaline Rush | `Gear Talents!D42:H42`, `Gear Named + Exotics!D14:K14` | Matador |
| Galvanize and Perfect Galvanize | `Gear Talents!D43:H43`, `Gear Named + Exotics!D13:K13` | Lavoisier |

The shared pool now covers 17 of the workbook's 22 Standard backpack
talents. All six named backpacks have the fixed Perfect talent, documented
core, two basic minor slots and gear-mod socket. The workbook's Ceska
Vyroba s.r.o spelling resolves to the catalog's Česká Výroba s.r.o. brand.

Clutch compares current armor points with the exact threshold as a
percentage of maximum armor. A critical hit repairs the documented
fraction of missing regular armor. The defeat window opens after the
defeat is confirmed, so the killing hit uses the previous window or the
ordinary low-armor rule. PvE uses the equipped Weapon Damage cores, capped
at ten seconds, and the PvP windows use the fixed values from TUY8S3.1.
Safeguard checks a confirmed snapshot of regular armor supplied on the
stat query. It applies in both modes and does not count bonus armor.

Bloodsucker uses the armor snapshot supplied with a confirmed defeat.
A grenade that defeats several enemies awards one stack per enemy, up
to the mode cap. The effect carries the total capacity and how many
armor points were newly earned. A kill refreshes the shared expiry even
at cap and a refresh grants no replacement for previously spent armor.
The game applies the grant and confirms it. The source for the PvP values
is the earlier TUY8S3.1 reconciliation.

Leadership uses a completed cover-to-cover observation with a wearer
armor snapshot and the nearest enemy at the destination. All eligible
recipients get the same number of points from the wearer's maximum
armor. The workbook gives a partial 8% PvP note. Both variants use that
base and carry over their respective PvE distance multipliers, ten-second
duration and ten-second cooldown. Ubisoft's Crossroads announcement
confirms the Perfect PvE profile.
[Ubisoft Crossroads](https://www.ubisoft.com/en-us/game/the-division/news-updates/HP67k5N5kneQmSCVlVMmi/the-division-2-crossroads)

Protector requires damage above zero on an equipped, deployed Shield and
uses the PvE profile in both modes because PvP is blank. Adrenaline Rush
caps independent enemy stacks in the confirmed observation order. Each
grant expires on its original timer, and observations rejected at cap do
not start cooldowns. Galvanize uses confirmed eligible statuses applied
to enemies. It grants the wearer armor and filters allied recipients by
distance from the affected enemy. It applies the TUY8S3.2 PvP cooldown
across targets. For these grants, the game host owns consumption and how
concurrent effects combine.

The clean model check verifies all six named rows. GT tests exercise
scaling, exact armor and distance thresholds, recipient scope, simultaneous
and staggered stacks, PvP profiles, cooldowns, and the confirmation of an
issued bonus armor effect.

## Support backpack talents

| Talents | Workbook evidence | Named backpack |
| --- | --- | --- |
| Opportunistic and Perfectly Opportunistic | `Gear Talents!D36:G36`, `Gear Named + Exotics!D20:K20` | The Setup |
| Energize and Perfect Energize | `Gear Talents!D44:G44`, `Gear Named + Exotics!D23:K23` | Axel |
| Calculated and Perfectly Calculated | `Gear Talents!D45:G45`, `Gear Named + Exotics!D19:K19` | Battery Pack |
| Overclock and Perfect Overclock | `Gear Talents!D46:G46`, `Gear Named + Exotics!D8:K8` | Hermano |
| Creeping Death and Perfect Creeping Death | `Gear Talents!D47:G47`, `Gear Named + Exotics!D9:K9` | The Courier |
| Fireworks Show | `Gear Named + Exotics!D27:K27` | Festive Delivery |

The regular pool contains all 22 Standard backpack talents. The exported
catalog compares all 21 named backpack rows with their wearable type,
brand, core, two minor slots, socket, and fixed talent. All 37 regular
brand backpacks share the Standard pool.

Opportunistic marks each confirmed enemy hit by an equipped Shotgun or
Marksman Rifle. The enemy's damage calculation receives the effect
regardless of damage source. A new mark from the same backpack refreshes
that recipient's timer. Marks from different wearers contribute independent
amplifiers using the existing stat calculation rules.

Energize takes the Gadget Tier confirmed at kit use. It grants one tier
for 15 seconds below tier 6, or a 15-second Overcharge at tier 6. The
workbook specifies the tier grant's duration and leaves the Overcharge
duration open. Overcharge uses the same 15-second window, consistent
with the catalog's existing Overcharge effect. Kit use with an unknown
tier or while already Overcharged leaves the cooldown unchanged. The
carried backpack keeps its cooldown across re-equipping. Its temporary
tier bonus lasts only through the continuous equipment period.

Calculated uses confirmed cover, with a hit's explicit cover fact
taking precedence over the latest cover observation. The workbook leaves
the reduction basis open. The percentage applies to each active cooldown's
remaining time. Multiple confirmed defeats from one grenade compound the
percentage per defeat. The reduction targets the observed timer token and
the timer changes only when the game host confirms the reduction.

Overclock observes ordered distances around deployed gadgets and applies
one reload-speed grant per recipient and worn source. Cooldown credit
uses the confirmed interval during which the same deployment covered
the recipient at both observations, restricted to the portion during
which that timer was running. Two simultaneous gadgets from the same
wearer do not duplicate the credit. An ally's build receives an issued
support effect and calculates reductions against its own cooldown
tokens. Forwarding the same offer again grants no additional reduction.
Separate wearers' grants use the existing effect-composition rules. The
game reports movement and deployment changes to withdraw obsolete grants.

Creeping Death copies the applied status and its known or unspecified
duration. It excludes the original target and includes enemies exactly
at the radius. A successful spread starts the cooldown. An effect
produced by a spread cannot trigger another spread. Fireworks Show
selects up to two eligible secondary targets in confirmed observation
order. Its PvE explosions use the host's reference explosion damage in
full, and PvP uses the documented 15% of that same reference. The
other five talents use their documented profiles in both modes where
the workbook leaves PvP blank.

## Named masks, gloves and kneepads

| Gear | Workbook evidence | Authored layout |
| --- | --- | --- |
| Punch Drunk | `Gear Named + Exotics!C2:K2` | 20% Headshot Damage and one basic minor that excludes Headshot Damage |
| Nightwatcher | `Gear Named + Exotics!C3:K3` | 100% Scanner Pulse Haste and one basic minor |
| Chill Out | `Gear Named + Exotics!C4:K4` | One basic minor and two gear-mod sockets |
| Visionario | `Gear Named + Exotics!C5:K5` | 50% Optimal Range and one basic minor |
| The Hollow Man | `Gear Named + Exotics!C6:K6` | 14% Health Damage and one basic minor |
| Deathgrips | `Gear Named + Exotics!C50:K50` | 10% Armour on Kill and one basic minor |
| Contractor’s Gloves | `Gear Named + Exotics!C51:K51` | 8% Damage to Armour and one basic minor |
| Motherly Love | `Gear Named + Exotics!C52:K52` | 25% Gadget Health and one basic minor |
| Eagles Grasp | `Gear Named + Exotics!C53:K53` | 15% Weapon Handling and one basic minor that excludes Weapon Handling |
| Firm Handshake | `Gear Named + Exotics!C54:K54` | 16% Status Effects and one basic minor that excludes Status Effects |
| Fox’s Prayer | `Gear Named + Exotics!C61:K61` | 8% Damage to Targets Out of Cover and one basic minor |
| Snow Machine | `Gear Named + Exotics!C62:K62` | Three basic minors and Flurry |
| Turmoil | `Gear Named + Exotics!C63:K63` | 15% Weapon Damage core, 12% Critical Hit Damage, 6% Critical Hit Chance and Bewildered |
| Emperor’s Guard | `Gear Named + Exotics!C64:K64` | 1% Armour Regeneration Rate and one basic minor |
| Grease | `Gear Named + Exotics!C65:K65` | 16% Status Effects and one basic minor |
| Cloak | `Gear Named + Exotics!C66:K66` | 15% Weapon Damage core, 50% Reduced Threat and one basic minor |

All sixteen pieces use the High-End tier and their documented brands and
cores. Masks get the standard gear-mod socket from `Attribute Info!A66`.
Chill Out adds a second independently fitted socket. These gloves and
kneepads have zero sockets. The named layouts use authored presets for
fixed major and minor slots. A generated preset keeps its catalog value.
Remaining slots reuse the basic minor pool and its attribute-specific
ceilings. Grease permits Status Effects in its second slot because the
workbook says Any Basic. The factory can therefore generate both the
16% preset and a separate roll up to the existing 10% cap.

Nightwatcher contributes haste only when the stat query identifies the
catalog's Scanner Pulse definition. Visionario uses a wearable range
group separate from weapon attachments and talents. Deathgrips' Armour
on Kill is a percentage of maximum armor in the existing fractional
stat, alongside the separate flat point stat used by gear mods. The host
settles the actual restore. Damage to Armour follows the catalog's
existing armor and plate scope. Health Damage applies to the health
layer. The out-of-cover stat requires a confirmed target-cover fact.

Flurry issues Snowfall after another hostile status is applied and the
game confirms the new application. The workbook leaves Snowfall's
duration and underlying effect unspecified. The grant leaves the
duration unset for the game host. Bewildered operates on confirmed
weapon damage before it is applied. It assigns half to the first
eligible secondary target in the host's ordered observations. Distances
are measured from the original target and include the 30-metre boundary.
The split preserves the original total. Without a
secondary target or against an Armor Plate, the original damage applies
in full. The host confirms the redirect with the issued effect as its
cause.

The clean catalog comparison verifies all sixteen rows, their fixed
values, full rollable attribute limits, socket counts, and fixed talents.
GT tests cover the named stat scopes, the two independent Chill Out
fittings, confirmation of both talent effects, Snowfall loop prevention,
and redirect confirmation replay rejection.

## Holsters excluded from ThatGame

ThatGame has no holster equipment slot. The new catalog excludes all
twelve workbook Holster rows. They comprise six named items from
`Gear Named + Exotics!C55:K60` and six Exotics at rows 109, 111, 113,
115, 117 and 119. No other equipment type or slot receives those
items or their talents. The rows are an explicit scope exclusion in
the workbook coverage count.

## Exotic masks

| Gear | Workbook evidence | Talent |
| --- | --- | --- |
| Vile | `Gear Named + Exotics!D69,F68:K68` | Toxic Delivery |
| Catharsis | `Gear Named + Exotics!D71,F70:K70` | Vicious Cycle |
| Coyote’s Mask | `Gear Named + Exotics!D73,F72:K72` | Pack Instincts |
| Catalyst | `Gear Named + Exotics!D74,F74:K74` | Chemical Agent |
| Tinkerer | `Gear Named + Exotics!D76,F76:K76` | Abridged |
| Investor | `Gear Named + Exotics!D78,F78:I78` | Slotted |

All six use the Exotic tier and a fixed canonical talent. The first
five have their documented core, two minor attributes and one gear-mod
socket. Investor has one of three cores with their own roll bounds.
Weapon Damage rolls from 1.5% to 15%, Armour from 16,594 to 170,000,
and Utility grants one tier. Its three minor rolls reuse the existing
ordinary maxima and exclude Headshot Damage, Health and Gadget Repair.
The workbook gives no additional minima or uniqueness rule for those
three minors, so normal independent roll selection applies. Slotted
counts the actual minor attributes only. Red adds 10% Critical Hit
Damage, yellow adds 5% Gadget Efficiency across the existing gadget stat
rules, and blue adds 1% Armour Regeneration Rate in PvE or 0.5% in PvP.
[Ubisoft Rise Up](https://www.ubisoft.com/en-us/game/the-division/the-division-2/news-updates/15OjYSjEhS2rUfiDINkRxD/the-division-2-rise-up)

Toxic Delivery uses a confirmed status applied to an enemy by the
wearer. The host supplies the Concussion Grenade damage basis. The
catalog scales 50% of that basis in PvE or 20% in PvP by one plus the
calculated Status Effects fraction, then issues one ten-second
damage-over-time effect. The workbook gives no exact formula or tick
cadence. The multiplier is a migration assumption and the host
delivers the specified total.
[Ubisoft PvP balance tables, p. 19](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=19)

Vicious Cycle counts confirmed positive damage up to 30 stacks. Each
stack grants 1.5% Weapon Damage in PvE or 1% in PvP. The next positive
damage event purges the stacks and status effects and deploys the
allied healing cloud. The cloud uses 5% of maximum armor for ten
seconds in PvE or 4% for fourteen seconds in PvP. The host determines
cloud area and repair cadence because the workbook gives neither.
[Ubisoft PvP balance tables, p. 18](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=18)

Pack Instincts uses confirmed hit distance and ally observations.
Exactly 15 metres belongs to the middle band and exactly 25 metres
to the far band. PvE grants 25% Critical Hit Damage in the near band,
10% Critical Hit Chance and Damage in the middle band, and 25% Critical
Hit Chance in the far band. PvP grants 18%, 8% of each, and 18%
respectively. The latest hit for each mask replaces its previous
grant within that mode. Several masks can grant different bands to
one recipient. Each band contributes once. The workbook lacks a
finite duration, so effects stay current until replaced or the host
removes the granting equipment or party relationship.
[Ubisoft PvP balance tables, p. 18](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=18)

Chemical Agent uses confirmed wearer and enemy status snapshots.
The workbook’s newer 25-metre radius is inclusive. Foam is excluded.
Affected enemies grant one stack per second each and the affected
wearer grants two. When all eligible sources clear, a five-second
grace period precedes decay at one stack per second. This follows the
workbook’s clear decay case. Each stack gives 2% Weapon Damage and
2% Status Effects in PvE or 1.2% Weapon Damage and 0.8% Status Effects
in PvP. A qualifying defeat at 12 stacks grants 25% Bonus Armor and
20% Reload Speed for five seconds in PvE. PvP grants 20% Bonus Armor
and 20% Reload Speed for four seconds. Entering and leaving Burn
issues the Stabilizer aiming change.
[Ubisoft Battle for Brooklyn](https://www.ubisoft.com/en-us/game/the-division/the-division-2/news-updates/4lCW3JXzLU7sMRuqHUjNQH/the-division-2-battle-for-brooklyn-dlc) · [Ubisoft TUY8S3.1 PvP balance tables, pp. 7–8](https://canopy.ubisoft.com/AssetLink/1t5e63ru15mk53x7w64c351lcm7661kh.pdf#page=7)

Abridged grants the Secondary weapon’s selected rules to the Primary
in PvE when the two ordinary weapon definitions share a canonical
type. Named and Exotic weapons, swap-triggered talents and talents
already on the Primary are ineligible. Grant state belongs to the
Primary. Replacing either weapon, unequipping the mask or entering
PvP ends the grant and clears its state. A granted follow-on effect
keeps the combat mode in which it was issued.
[Ubisoft Crossroads](https://www.ubisoft.com/en-us/game/the-division/the-division-2/news-updates/HP67k5N5kneQmSCVlVMmi/the-division-2-crossroads) · [Ubisoft PvP balance tables, p. 19](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=19)

The GearSet carries forward the most recent confirmed combat mode
for events and stat queries that omit it. A historical shot query
defaults to the mode confirmed at the time of that shot.


## Exotic backpacks

| Gear | Workbook evidence | Talent |
| --- | --- | --- |
| Acosta's Go-Bag | `Gear Named + Exotics!D80,F79:K79` | One in the Hand… Two in the Bag |
| Birdie's Quick Fix Pack | `Gear Named + Exotics!D81,F81:K81` | Combat Medic |
| Memento | `Gear Named + Exotics!D84,F83:K83` | Kill Confirmed |
| NinjaBike Messenger Backpack | `Gear Named + Exotics!D86,F85:K85` | Resourceful |
| Harrier Pride | `Gear Named + Exotics!D88,F87:K87` | Harrier Pride |

Each Backpack has one gear-mod socket and its own fixed talent. Acosta
and Birdie have fixed Utility and two typed rolled minors. The other
three have Weapon Damage and Armour cores at the standard bounds,
fixed Utility, and zero minors. The workbook places two of those cores
in minor columns. The corresponding definitions and the Memento
calculation treat them as cores.

Acosta evaluates the confirmed throw and uses a 60-second cooldown.
PvE refunds the same grenade and grants a tier or Overcharge for 15
seconds. The workbook gives the tier increase duration without a
separate Overcharge duration, so the same duration applies. The PvP
profile refunds the grenade and grants a tier for 10 seconds below
tier six. PvP Overcharge has no gameplay effect. The five passives
follow their documented capacity, repair and status values for each
mode. The cooldown belongs to the carried backpack and continues
through a temporary unequip during the encounter.
[Ubisoft PvP balance tables, p. 20](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=20)

Birdie tracks each confirmed revive attempt, including its two
participants or a Hive self-revive. Protection applies during the
attempt, expires on interrupt, and lasts after success for the
documented Hive or manual window. Each wearer-issued protection
profile contributes once per recipient. Hive Efficiency is scoped to
the catalog's Hive type. The workbook's 80% manual speed and
five-second PvE tier bonus take precedence over the different PvE
figures in Ubisoft's publication. PvP uses the published resistance,
duration and tier values, with Overcharge inactive. The equipment
host removes sustained grants when their source leaves the build.
[Ubisoft PvP balance tables, p. 20](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=20)

Memento creates one collectible per confirmed defeated enemy. A
grenade resolution can supply the defeated actors alongside the count
used by existing rules. Only the build that issued a trophy can
confirm it, and the backpack must still be in the same equipment
period to earn the buffs. The short bonus snapshots the realized
wearable cores at pickup. Long stacks share one expiry, refreshed
by each pickup up to the cap. The workbook leaves stack refresh
unspecified. PvE uses the documented 10-second and 300-second
windows with a 30-stack cap. PvP uses 8 seconds, 120 seconds and a
15-stack cap, with the documented per-core adjustments.
[Ubisoft PvP balance tables, p. 20](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=20)

NinjaBike advances each represented brand or classified set by one.
A set's activation exposes its physical members and the substituting
equipment, so effective thresholds and any physical-piece checks
can use the information they need. The same backpack can advance
several sets in one build.
[Ubisoft Reign of Fire](https://www.ubisoft.com/en-ca/game/the-division/news-updates/5CVCQT1nolOgAToGGYyBsw/season-11-reign-of-fire)

Harrier counts confirmed defeats and groups of hits dealt or taken.
A killing hit can advance both the hit group and the defeat count.
The Ubisoft balance table specifies that active stacks clear at the
80-stack PvE threshold or 60-stack PvP threshold. The conversion
snapshots the red and blue counts, and the next conversion replaces
that bonus. Confirmed defeats bundled in one event keep the overflow
in the new cycle. Partial hit groups reset on conversion because the
source does not say how to carry them over. The talent uses the
workbook's Harrier Pride label. Ubisoft calls it Rebalance.
[Ubisoft PvP balance tables, p. 20](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=20)


## Exotic chest pieces

| Gear | Workbook evidence | Talent |
| --- | --- | --- |
| Collector | `Gear Named + Exotics!D90,F89:K89` | Hoarder |
| Provocator | `Gear Named + Exotics!D92,F91:K91` | Challenger |
| Beacon | `Gear Named + Exotics!D94,F93:K93` | Bond |
| Tardigrade Armor System | `Gear Named + Exotics!D96,F95:K95` | Ablative Nano-Plating |
| Ridgeway's Pride | `Gear Named + Exotics!D98,F97:K97` | Bleeding Edge |

Each piece has its documented core, two independently rolled minors,
one gear-mod socket, and a fixed talent. Collector, Beacon, and
Ridgeway use the Weapon Damage core and Critical Hit Chance and
Damage minors. Provocator and Tardigrade use the Armour core,
Armour Regeneration, and their respective Hazard Protection and
Explosive Resistance minors.

Hoarder contributes three grenade slots and reads the blast target
count when calculating Grenade Damage. All extra enemies add 25
percentage points each to the mode's grenade damage bonus. In PvE
radius increases 50% and damage 35%. PvP uses 30% and 22%. The
30-second recovery interval starts on a confirmed count below two.
Each eligible tick can request one grenade. Outstanding requests
reserve their places until inventory acknowledges them with a
confirmed stock event. A confirmed count of two or more resets the
timer. The workbook gives the interval and threshold. The catalog
uses one grant per eligible tick if observations skip an interval.
[Ubisoft PvP balance tables, p. 19](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=19)

Challenger uses the distance to the enemy making the attack. PvE
reduces that attack's damage by 25% within 20 metres. PvP reduces
it by 20% within 14 metres. Both limits include the boundary.
[Ubisoft PvP balance tables, p. 19](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=19)

Bond gives the ally profile priority over the owned-gadget profile.
One nearby ally enables the ally profile for the wearer and allies
reported in the same observation. The gadget profile applies to
the wearer. This follows the workbook wording that a nearby ally
enables the group. A proximity report containing distances alone
identifies the wearer for the grant. PvE uses ten metres for both
profiles. PvP uses six metres for both and the published values for
Critical Hit Damage, Gadget Efficiency, and Armour Regeneration Rate.
An updated observation, a combat mode change, or a confirmed action
following unequip can replace or revoke the grants.
[Ubisoft PvP balance tables, p. 19](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=19)

Ablative Nano-Plating grants absolute bonus armor points based on the
wearer's maximum armor in the confirmed armor-break event. PvE uses
80% for ten seconds and a 45-second cooldown per recipient. PvP uses
30% for five seconds and a 30-second cooldown. A defeat with the
active specialization's canonical signature weapon clears the
recipient cooldowns. The model resolves this through the
specialization's signature-weapon reference. The signature item
rows will populate those references during specialization migration.
[Ubisoft TUY8S3.1 PvP balance tables, p. 6](https://canopy.ubisoft.com/AssetLink/1t5e63ru15mk53x7w64c351lcm7661kh.pdf#page=6)

Bleeding Edge requests the standard Bleed status on a confirmed
weapon hit within 15 metres in PvE or 12 metres in PvP. The host
supplies the standard Bleed duration. A confirmed enemy status
snapshot determines the wearer's armor repair rate. For one through
five bleeding enemies in range, PvE adds 3%, 6%, 12%, 24%, or 48%
of maximum armor per second. PvP adds 2%, 4%, 8%, 16%, or 32%.
Five or more count at the top published step. The armor calculation
uses the rate through Armour Regeneration Rate, and the gear rule
reports rate changes for the host.
[Ubisoft TUY8S3.2 PvP balance tables, p. 7](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf#page=7)

## Exotic gloves

| Item | Fixed talent | Workbook cells |
| --- | --- | --- |
| Bloody Knuckles | Over the Top | `Gear Named + Exotics!F99:K99` |
| BTSU Datagloves | Transference Overclock | `Gear Named + Exotics!F101:K101` |
| Exodus Gloves | Smoke Screen | `Gear Named + Exotics!F103:K103` |
| Overdogs | Weakest Link | `Gear Named + Exotics!F105:K105` |
| Rugged Gauntlets | Iron Grip | `Gear Named + Exotics!F107:K107` |

Bloody Knuckles, Exodus Gloves, Overdogs and Rugged Gauntlets have a
1.5–15% Weapon Damage Bonus core, 1.2–6% Critical Hit Chance and 6–12%
Critical Hit Damage. BTSU Datagloves fix the Utility core at one and
roll 6–12% Gadget Haste and 7.8–20% Gadget Repair Bonus. All five are
Exotic gloves with one fixed talent. None has a gear mod socket or set
membership.

Over the Top uses the workbook's Total Weapon Damage calculation group.
It starts on a damaging grenade event or melee hit with an equipped
weapon. A grenade effect that hits an enemy can clear the cooldown
without dealing damage. The hit that clears it ends the cooldown. The
next qualifying hit starts Seeing Red. PvE uses 25% Total Weapon Damage
and 100% melee damage for 20 seconds, then a 60-second cooldown. PvP
uses 20% and 60% for ten seconds, then a 40-second cooldown.
[Ubisoft TUY8S3.1 PvP balance tables, p. 7](https://canopy.ubisoft.com/AssetLink/1t5e63ru15mk53x7w64c351lcm7661kh.pdf#page=7)

Transference Overclock applies the workbook's 15% Hive haste per
effective Gadget Tier in both modes. The game host supplies the
effective tier for the specific carried Hive. Detonation ends its
confirmed deployment and issues reset requests for the wearer's
cooling gadgets using their current cooldown tokens. If detonation
also starts the Hive's own cooldown, the host records that cooldown
before submitting the detonation. At tier six the host forwards each
allied offer to its recipient's GearSet as a confirmed event. That
GearSet applies the 120-second lockout across senders and issues reset
requests using the recipient's cooldown tokens. A PvP ally who has
no active cooldown to refresh receives no benefit and starts no
lockout. PvP sharing requires a premade party. Overcharge lasts 15
seconds in PvE and is inactive in PvP.
[Ubisoft PvP balance tables, p. 21](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=21)

Smoke Screen uses the wearer's own confirmed armor break. The
host deploys the smoke at that actor. PvE gives three seconds of
concealment and a 40-second cooldown. PvP hides the nameplate and
adds 100% Pulse Resistance for five seconds with a 35-second cooldown.
The cooldown runs from the armor break.
[Ubisoft TUY8S3.1 PvP balance tables, p. 8](https://canopy.ubisoft.com/AssetLink/1t5e63ru15mk53x7w64c351lcm7661kh.pdf#page=8)

Weakest Link compares the target to the other hostile actors in the
last confirmed combat roster. The workbook puts tier three at the
bottom of the hierarchy. Ties at the lowest represented eligible tier
all qualify. PvE amplifies weapon damage by 30%. PvP uses 18% and
excludes player agents from the roster comparison. NPC rogues still
count as tier one enemies. The game host sends a new roster after
the enemy group changes or the gloves are re-equipped.
[Ubisoft PvP balance tables, p. 21](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=21)

Iron Grip multiplies the weapon's recoil penalty by one half while
hip-firing or blind-firing from cover in PvE. In PvP it grants 20%
Weapon Handling.
[Ubisoft TUY8S3.2 PvP balance tables, p. 3](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf#page=3)

## Exotic kneepads

| Item | Fixed talent | Workbook cells |
| --- | --- | --- |
| Sawyer's Kneepads | Stand Your Ground | `Gear Named + Exotics!F121:K121` |
| Acosta Kneepads | Escape Plan | `Gear Named + Exotics!F123:K123` |
| Blacklisters | Ostracize | `Gear Named + Exotics!F125:K125` |
| Nurse's Kneepads | Impervious | `Gear Named + Exotics!F127:K127` |
| NinjaBike Messenger Kneepads | Parkour! | `Gear Named + Exotics!F129:K129` |

Sawyer's and Acosta Kneepads have an Armour core with bounds of
16,594–170,000. Sawyer's roll 1–10% Explosive Resistance and
8,405–18,935 Health. Acosta draws one minor from the shared offensive
pool and one from the shared defensive pool. Those pools use the
offensive and defensive entries from the basic gear attributes and
their existing maxima. The three remaining pieces have 1.5–15%
Weapon Damage Bonus, 1.2–6% Critical Hit Chance, and 6–12% Critical
Hit Damage. Each has one fixed talent and zero sockets. All five are
Exotic and have no set membership.

Stand Your Ground calculates stacks from full confirmed stationary
seconds and uses the Total Weapon Damage group. The workbook clears
stacks after ten seconds of motion. The published table also describes
gradual decay, implemented here as one stack lost per full second of
motion. Stopping early resumes from the surviving stacks. The host
consults Explosive Stagger Resistance for ordinary explosions. The
workbook identifies the Morozova mortar as a scripted exception to
that protection.
[Ubisoft balance tables, p. 23](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=23)

Escape Plan uses confirmed traversal, motion and incoming status
application. The five-second stationary threshold triggers once per
stationary interval. The speed bonus lasts five seconds after it
triggers even if the wearer resumes moving. The strongest active
internal speed bonus applies and caps at 20%. Another active movement
speed bonus suppresses the PvE speed effect. The published PvP change
replaces the timed speed bonuses with 6% flat Movement Speed. The
30% PvP status movement penalty reduction is carried forward from the
previous profile and the legacy audit. The updated PvP speed cell
does not restate that penalty reduction.
[Ubisoft balance tables, p. 22](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=22),
[Ubisoft TUY8S3.2 PvP balance tables, p. 3](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf#page=3)

Ostracize uses the confirmed hostile roster and the actual attacking
actor for incoming damage. The first qualifying hit creates the mark.
A hit on a different target leaves the active mark in place. A defeat,
expiry, or roster change leaving one hostile can clear it. The legacy
audit interprets 600% as additional damage, so incoming damage from
the marked actor uses a 7× multiplier in PvE and 3.2× in PvP. Outgoing
damage to other active hostiles uses 1.20× in PvE and 1.22× in PvP.
[Ubisoft balance tables, p. 22](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=22)

Impervious issues 40% Hazard Protection for the wearer and each
eligible ally in the confirmed proximity snapshot. The range includes
ten metres in PvE and 30 metres in PvP. Each grant is replaced or
revoked when the recipient list changes. Allies enter the snapshot
with authoritative actor references and confirmed distances.
[Ubisoft TUY8S3.1 PvP balance tables, p. 6](https://canopy.ubisoft.com/AssetLink/1t5e63ru15mk53x7w64c351lcm7661kh.pdf#page=6)

Parkour! uses confirmed vault or cover-to-cover completion. The host
confirms the reload with observed magazine facts. The reload retains
the traversal as its cause and carries the Parkour fact that exempts
Backfire from self-Bleed. The typed traversal carries the drawn weapon,
so only that instance reloads. A cover completion reported through the
existing cover event can infer a drawn weapon when exactly one weapon
is active. A confirmed armor snapshot provides the wearer's maximum
armor for the bonus. PvE uses 25% for five seconds and PvP uses 30%
for three seconds.
[Ubisoft balance tables, p. 22](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=22)

All 85 named and Exotic wearable rows in scope now resolve to
ThatGame definitions. The 12 holster rows are excluded.

## Classified sets

The Gearsets sheet contains 28 set rows. A classified set can award
stat bonuses and a set talent at a piece threshold. It can also
award a separate upgrade for an equipped piece of a particular
type. The upgrade uses the actual chest or backpack from that set.
A substitute such as NinjaBike Messenger Backpack can count towards
the threshold without granting the backpack upgrade. Progress on
an active set rule survives a change of equipped pieces while its
threshold is still met. Falling below the threshold clears that
rule's progress.

### Aces & Eights

`Gearsets!B2:I2` defines the Weapon Damage Bonus core, the two- and
three-piece bonuses, Dead Man's Hand, No Limit, and Ace in the Sleeve.
The five supported wearables have one 1.5–15% Weapon Damage Bonus
core and one basic rollable minor. The mask, vest, and backpack
have gear mod sockets. The classified chest and backpack have no
rolled talents. Their effects come from the set and the equipped
piece.

| Threshold | PvE | PvP |
| --- | --- | --- |
| Two pieces | 30% Marksman Rifle Damage and 30% Rifle Damage | 10% Marksman Rifle Damage and 14% Rifle Damage |
| Three pieces | 30% Headshot Damage and 30% Weapon Handling | 14% Headshot Damage and 15% Weapon Handling |
| Four pieces | Dead Man's Hand amplifies damage by 75% or 100% with No Limit | Dead Man's Hand amplifies damage by 30% or 50% with No Limit |

On a confirmed hit, a rifle or marksman rifle flips one card, or two
for a headshot. At five cards the rule requests a confirmed hand from
the game host. Four of a Kind grants four amplified shots, Full
House three, Aces and Eights two, and other hands one. The backpack
upgrade adds one shot when the hand is confirmed. The next equipped
firearm shots spend those charges, including misses. The chest upgrade
sets the amplifier based on equipment at the time of each shot.
The workbook leaves overflow and an overlapping reveal unspecified.
Overflow cards are discarded and a newly confirmed hand replaces
unspent shots from the preceding hand.
[Ubisoft PvP balance tables, p. 7](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=7),
[Ubisoft TUY8S3.2 PvP balance tables, p. 1](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf#page=1)

### Aegis

`Gearsets!B4:I4` defines the Armour core, the two- and three-piece
bonuses, Stoic, Deceit, and Polyethylene Plating. The five supported
pieces roll one 16,594–170,000 Armour core and one basic minor. The
mask, vest, and backpack have gear mod sockets. The chest and
backpack upgrade talents activate through actual set pieces at four.

| Threshold | PvE | PvP |
| --- | --- | --- |
| Two pieces | 70% Health | 100% Health |
| Three pieces | 15% Total Armour | 21% Total Armour |
| Four pieces | 4% resistance per enemy targeting the wearer, or 5% with Polyethylene Plating | 5% resistance per enemy firing at the wearer, or 7% with Polyethylene Plating |

Stoic multiplies the accumulated resistance by the workbook's
`1.X` group multiplier. The game host supplies the group count and
confirmed hostile actors. At four pieces, Deceit counts hostile
actors targeting the wearer's deployed Decoy. Actor references are
deduplicated across both lists. The workbook gives no cap or
composition rule. Stoic multiplies incoming damage independently
and caps its own reduction at 100% so a large group of attackers
cannot turn damage into healing.
[Ubisoft PvP balance tables, p. 7](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=7),
[Ubisoft TUY8S3.2 PvP balance tables, p. 1](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf#page=1)

### Breaking Point

`Gearsets!B6:I6` defines the Weapon Damage Bonus core, On Point,
Point of No Return, and Point of Honor. The five supported pieces
have one 1.5–15% Weapon Damage Bonus core and one basic minor.
The mask, vest, and backpack have gear mod sockets. The two- and
three-piece bonuses use the same magnitudes as Aces & Eights in
each mode. The upgrade talents activate from actual set chest
and backpack pieces at four.

| On Point | PvE | PvP |
| --- | --- | --- |
| Weapon Handling per stack | 2% | 2.5% |
| Weapon Damage per stack | 4%, or 9% with Point of Honor | 3.5%, or 6% with Point of Honor |
| Duration | 20 seconds, or 40 with Point of No Return | Ten seconds, or 18 with Point of No Return |

Confirmed rifle and marksman rifle hits use the reported magazine
capacity as the stack limit. A hit with no capacity report cannot
establish a stack limit, so it does not add a stack. The stack is
attached to the carried weapon that earned it. Reloading that weapon
spends the stacks. PvE emits a refill as part of activation, following
the workbook. Reloading a second time ends the buff. Natural expiry
requests a refill for that weapon in both modes. The host confirms
refills separately from normal reloads. These requests do not assume
whether reserve rounds are spent.

The workbook gives no PvE weapon-swap rule. PvE keeps the bonus on
the original weapon until it expires or that weapon reloads. In PvP a
swap clears the outgoing eligible weapon's progress, ends its active
buff and requests a refill for its magazine. The chest upgrade sets
duration at activation. The backpack bonus applies to stat queries
while the backpack remains equipped. On Point damage adds within the
ordinary Weapon Damage group.
[Ubisoft PvP balance tables, p. 7](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=7),
[Ubisoft TUY8S3.2 PvP balance tables, p. 1](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf#page=1)

### Cavalier

`Gearsets!B8:I8` defines the Armour core, 30% Hazard Protection at
two pieces, 40% Gadget Repair Bonus at three, and Charging / Charged
at four. Five supported pieces have a 16,594–170,000 Armour core and
one basic rollable minor. The mask, vest, and backpack have gear mod
sockets. Overcharging and Safe Charging require actual set chest
and backpack pieces respectively.

| Charging / Charged | PvE | PvP |
| --- | --- | --- |
| Gadget damage reduction per exposed combat second | 5%, or 10% with Safe Charging | 8%, or 12% with Safe Charging |
| Maximum reduction | 50%, or 70% with Overcharging | 48%, or 72% with Overcharging |
| Charged duration | Ten seconds | 18 seconds |

The host supplies confirmed cover, combat, and ally observations.
Full seconds spent exposed in combat accrue charge. Partial charge
pauses in cover and clears when combat ends. Charged starts
automatically when a confirmed server action reaches the maximum.
It grants personal movement debuff immunity and keeps the maximum
incoming gadget damage reduction for its duration. The effect shares
those bonuses and the wearer's calculated Hazard Protection with
the confirmed allies. PvP shares with a premade party. The workbook
does not specify whether allies receive the movement immunity
separately from the other benefits. The shared grant includes it.
Incoming damage must be identified as gadget damage to receive the
reduction. Normal weapon damage is unaffected. Charging resumes
after the window when the wearer is still exposed in combat.
[Ubisoft PvP balance tables, p. 8](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=8)

### Concentrated Company

`Gearsets!B10:I10` defines five supported pieces with a 1.5–15%
Weapon Damage Bonus core and one basic minor. The mask, vest and
backpack have gear mod sockets. Two pieces grant 10% Weapon Damage,
three grant 30% Weapon Handling, and four activate Camaraderie.
All for One and One for All require the set chest and backpack.

| Camaraderie | PvE | PvP |
| --- | --- | --- |
| Mark duration and limit | Ten seconds and four marks, or eight with All for One | Eight seconds and two marks, or four with All for One |
| Stack limit and decay | 35 stacks, one lost every ten seconds | Six stacks, one lost every eight seconds |
| Bonus per stack | 3% Weapon Damage, or 6% with One for All, and 3% Critical Hit Damage | 4% Weapon Damage, or 6% with One for All, and 5% Critical Hit Damage |

Each confirmed defeat of a currently marked enemy grants a stack
per distinct contributor reported by the game host. The list can
include the wearer, other allied actors and their gadgets. The
workbook does not specify refresh rules. Hits on an already marked
enemy preserve the first deadline. A qualifying defeat refreshes
the decay clock. A defeat without confirmed contribution data
clears the existing mark without granting stacks. Outgoing Weapon
Damage adds within the ordinary Weapon Damage group.
[Ubisoft PvP balance tables, p. 8](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=8)

### Core Strength

`Gearsets!B12:I12, B13:B14` defines its three eligible core types,
the two- and three-piece thresholds, Core Exercise, Inner Core and
Outer Core. Two pieces grant 10% Weapon Handling. Three grant 5%
Weapon Damage, 5% Total Armour and 5% Gadget Efficiency. Four
activate Core Exercise. No separate PvP two- or three-piece values
were found in the reviewed balance tables.

The mask, vest, gloves and kneepads each have one rollable core
slot that draws from the shared Gear Core Attributes pool. Its
Weapon Damage Bonus bounds are 1.5–15%, Armour bounds are
16,594–170,000, and Utility is exactly one tier. The workbook gives
no separate choice weights, so the factory uses the existing pool
selection. The backpack always has those three physical cores.
Its Outer Core talent describes this layout and does not change the
transfer rate. The mask, vest and backpack have gear mod sockets.

Core Exercise applies to each physical core in the equipped gear,
including cores on other sets and each individual backpack core.
It grants a fraction of the other two core bonuses. The workbook
and legacy method leave the reference values to the caller. This
migration uses the catalogue's shared nominal upper values of 15%
Weapon Damage Bonus, 170,000 Armour, and one Utility tier. The roll
on an individual carried item does not alter those reference values.
The transferred Weapon Damage joins the normal Weapon Damage group
and transferred Armour adds core points. The Utility conversion contributes Gadget Efficiency.

PvE transfers 40%, or 75% with Inner Core. One reference Utility
tier equals 15% Gadget Efficiency for that calculation. PvP
transfers 15%, or 25% with Inner Core, and uses 10% Gadget
Efficiency per reference Utility tier. The backpack still counts as
one piece towards the threshold.
[Ubisoft PvP balance tables, p. 8](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=8)

### Eclipse Protocol

`Gearsets!B15:I15` defines one fixed Utility tier and one basic
rollable minor on each of the five supported pieces. The mask, vest,
and backpack have gear mod sockets. Two pieces grant 15% Status
Effects. Three grant 15% Gadget Haste and 30% Hazard Protection.
At four, Indirect Transmission activates. Proliferation and Symptom
Aggravator require the actual set chest and backpack respectively.

| Effect | PvE | PvP |
| --- | --- | --- |
| Indirect Transmission | Ten metres and 50% of the status duration | Four metres and 30% of the status duration |
| Proliferation | 15 metres and 75% of the status duration | Six metres and 40% of the status duration |
| Symptom Aggravator | 30% amplified Damage Dealt against affected targets | 20% amplified Damage Dealt against affected targets |

The host confirms defeat credit, the remaining durations of statuses
attributed to the wearer, and the hostile distances from the
defeated enemy. Indirect Transmission uses positive remaining
durations, includes the radius boundary, and issues a separately
confirmed status application for each eligible enemy and status. The workbook
does not specify whether refresh percentages use the original or
remaining duration. The legacy encounter multiplies the confirmed
duration in its death snapshot. Symptom Aggravator uses the common
Damage Dealt stat so it applies to weapon and gadget damage alike.
[Ubisoft PvP balance tables, p. 9](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=8)

### Ember Engine

`Gearsets!B17:G17` defines one fixed Utility tier and one basic
rollable minor on each of the five supported pieces. The mask,
vest and backpack have gear mod sockets. Two pieces grant 8%
Gadget Efficiency, three grant 30% Status Effects and four
activate Spontaneous Combustion. Flashpoint and White Hot require
the actual set chest and backpack.

| Effect | PvE | PvP |
| --- | --- | --- |
| Chance of applying Burn | 40%, or 60% with Flashpoint | 6%, or 10% with Flashpoint |
| Additional Burn Damage on a target initially affected by Burn | 25% | 10% |
| White Hot extension to the Burn Damage debuff | 50% | 10% |

The server supplies a confirmed proc sample, the credited actor
and an optional secondary Burn duration. The proc compares that
sample to the talent chance. If the caller omits the secondary
duration, the host uses its normal duration for Burn. An initial
Burn also applies a timed target debuff using its confirmed
duration, even if the secondary proc does not activate. The
source leaves overlapping debuffs unspecified. The newest Ember
Engine debuff replaces the previous one on that target. A Burn
created by Spontaneous Combustion keeps the original cause,
which prevents it from triggering the same rule again. Pulse
itself cannot trigger Spontaneous Combustion in PvP. An EMP or
Confuse applied alongside it remains eligible.
[Ubisoft TUY8S3.1 PvP balance tables, p. 6](https://canopy.ubisoft.com/AssetLink/1t5e63ru15mk53x7w64c351lcm7661kh.pdf#page=6)

### Foundry Bulwark

`Gearsets!B19:I19` defines the Armour core, threshold bonuses and
Makeshift Repairs. The five supported pieces have one
16,594–170,000 Armour core and one basic minor. The mask, vest
and backpack have gear mod sockets.

| Effect | PvE | PvP |
| --- | --- | --- |
| Two pieces | 10% Total Armour | 14% Total Armour |
| Three pieces | 1% Armour Regeneration Rate and 50% Shield Health | 0.5% Armour Regeneration Rate and 40% Shield Health |
| Makeshift Repairs | 25% of confirmed damage over ten seconds | 30% of confirmed damage over 12 seconds |
| Process Refinery chest | Five-second repair window | Eight-second repair window |
| Improved Materials backpack | 35% of confirmed damage | 40% of confirmed damage |

The workbook reverses the upgrade labels between the chest and
backpack. The catalogue uses the slots and labels in the published
table and preserves the workbook's PvE effect for each slot. Shield
Health applies through Gadget Health scoped to the Shield type.
[Ubisoft PvP balance tables, p. 8](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=8),
[Ubisoft TUY8S3.2 PvP balance tables, p. 1](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf#page=1)

Confirmed wearer damage schedules an armour repair and also a
repair for the confirmed active shield. When the caller omits a
shield, the rule selects it if exactly one shield is deployed.
Confirmed damage to an equipped shield schedules one repair for
that shield and one for its wearer. Each damage event issues its
own repair schedule. The game host applies those amounts over the
specified duration and confirms each schedule against the effect
that caused it.

### Future Initiative

`Gearsets!B21:I21` defines one fixed Utility tier, one basic minor
slot and the supported mask, vest, backpack, gloves and kneepads.
The mask, vest and backpack have gear mod sockets. Two pieces grant
30% Gadget Repair Bonus. Three grant 30% Gadget Duration and 15%
Gadget Haste. Four activate Ground Control.

| Effect | PvE | PvP |
| --- | --- | --- |
| Ground Control at full armour | 15% total Weapon Damage and Gadget Damage | 10% total Weapon Damage and Gadget Damage |
| Tactical Superiority chest | 25% total Weapon Damage and Gadget Damage | 14% total Weapon Damage and Gadget Damage |
| Proximity repair | 60% of the triggering repair | 40% of the triggering repair |
| Advanced Combat Tactics backpack | 120% of the triggering repair | 60% of the triggering repair |

Each recipient qualifies using their own confirmed regular armour.
The wearer uses the active gear set directly. Allies receive the
damage contribution through the sustained effect associated with
the provider and validated against each ally's armour when damage
is calculated. The latest ally observation supplies the eligible
group. Removing a group member or dropping below four pieces
issues the corresponding revocation on the next confirmed event.
The sources give no stacking rule for multiple providers, so
the normal total-damage groups combine contributions from distinct
providers.

A confirmed repair of an ally by the wearer or an equipped gadget
triggers a repair for the wearer and each confirmed ally at most
five metres from the wearer. A recipient at the radius boundary
qualifies, including the original ally if they are in range. Each
repair is based on the confirmed amount restored. Ground Control's
own follow-on repair confirmations carry their cause and cannot
trigger another round of proximity repairs.
[Ubisoft PvP balance tables, p. 9](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=9)

### Hard Wired

`Gearsets!B23:I23` specifies one Utility tier and one basic rollable
minor on the five supported pieces. The mask, vest and backpack have
gear mod sockets. Two pieces grant 15% Gadget Haste. Three pieces
grant 15% Gadget Damage and 30% Gadget Repair. Four activate Feedback
Loop.

| Effect | PvE | PvP |
| --- | --- | --- |
| Alternate gadget cooldown reduction | 30 seconds | 15 seconds |
| Feedback Loop total gadget damage and repair | 10% for 20 seconds | 8% for 12 seconds |
| Positive Reinforcement chest | 25% | 16% |
| Trigger cooldown | Ten seconds | 16 seconds |
| Short Circuit backpack trigger cooldown | Five seconds | Eight seconds |

A confirmed deployment, use or cancellation of an equipped gadget
can trigger Feedback Loop. The event can name the alternate gadget.
A build with exactly one other equipped gadget can infer it. A build
with several candidates needs the explicit identity to issue a
reduction. The total damage and repair buffs still activate when
there is no eligible cooling alternate. A reduction carries the
active cooldown token so a delayed confirmation cannot shorten a
different cooldown.
[Ubisoft PvP balance tables, p. 9](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=9)


### Heartbreaker

`Gearsets!B25:I25` and `Gearsets!A26` define the five supported
Heartbreaker pieces, the Armor core, the weapon-type bonuses and
the damage multiplier. Each piece uses the shared classified Armor
layout, including the basic minor slot and sockets on mask, vest
and backpack. Two pieces add 15% Weapon Damage for either Assault
Rifles or LMGs. Three add 15% Weapon Handling. Four activate
Heartstopper. The workbook gives the PvE profile. The published PvP
table supplies the 0.6% damage and armor rates and the 1.4% Cold
armor rate. Max BPM raises the stack cap from 50 to 100 in both modes.
[Ubisoft PvP balance tables, p. 9](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=9)

A confirmed weapon headshot causes a five-second Pulse. A hit must
observe Pulse on its target before the hit to award a stack. The
five-second stack window refreshes on qualifying hits. The decay clock
begins with the first stack and removes two stacks per confirmed
second even when a hit refreshes the window. Damage uses one
independent multiplier, with the per-stack contributions added
together. The host applies only the new stack's bonus armor against
the confirmed maximum armor, and receives a revised capacity after
decay or an upgrade change. It removes Heartstopper's remaining
bonus armor when the stacks expire or the set drops below four pieces.
The source row's LZ and DZ availability remains a loot migration input.


### Hotshot

`Gearsets!B27:I27` and `Gearsets!A28` define the five supported
pieces, each with the shared Weapon Damage core and one basic minor.
The mask, vest and backpack have gear mod sockets. Two pieces add
30% Marksman Rifle Damage in PvE or 10% in PvP. Three add 30% Weapon
Handling in either mode and 30% Headshot Damage in PvE or 14% in PvP.
The workbook supplies the PvE profile and the That Game names
Stand Tall and Lucky.
[Ubisoft TUY8S3.2 PvP balance tables, p. 1](https://canopy.ubisoft.com/AssetLink/7nldd32j3808dc3253uf1lt2l685om77.pdf#page=1)

Headache prepares one Marksman Rifle headshot amplifier on the first
confirmed headshot. The second restores armor and the third refills
the firing rifle. After the first three, a confirmed headshot kill
does all three. The workbook's 80% PvE amplifier is kept. PvP uses
20%. When armor is below maximum the repair is limited to the missing
points. At full armor the reward is capped bonus armor with no fixed
duration stated by the source. Base reward rates are 10% in PvE and
6% in PvP, with 50% and 30% caps. Stand Tall raises those caps to 100%
and 60%. Lucky permits one missed headshot per cycle, including misses
separated by successful headshots, matching the workbook runtime.
Confirmed misses and non-headshot hits from Marksman Rifles advance
that allowance. Other weapon types do not affect it. The headshot
amplifier is applied during stat calculation and consumed by the next
confirmed Marksman Rifle headshot, so repeated stat reads do not spend
it. The workbook's LZ and DZ availability remains a loot migration input.
[Ubisoft PvP balance tables, p. 9](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=9)


### Hunter's Fury

`Gearsets!B29:I29` and `Gearsets!A30` supply the five supported
pieces, their Weapon Damage core, and their bonuses. Each has the
shared basic minor. The mask, vest and backpack have gear mod
sockets. Two pieces add 15% Weapon Damage to Shotguns and SMGs.
Three pieces contribute 20% Armour on Kill and 50% Health on Kill
through the server's normal stat calculation. The workbook does
not give mode-specific versions of the two- or three-piece bonuses.

Apex Predator applies the proximity amplifier to weapon stat
evaluations at or inside 15 metres of the target. A confirmed
weapon defeat must report that same range to grant a stack. Stacks
cap at five and multiply independently of the proximity amplifier:
`1.05 ^ stacks` in PvE and `1.04 ^ stacks` in PvP. Each qualifying
defeat refreshes the shared ten-second window, or thirty seconds
with Endless Hunger. Proximity amplification is 20% in PvE and 15%
in PvP. The disorient effect applies to other confirmed enemies
within five metres of the defeated target, or ten metres with
Overwhelming Force. It uses the existing Confuse status and its
host-defined duration because the source gives no disorient duration.
The workbook's LZ and DZ availability remains a loot migration input.
[Ubisoft PvP balance tables, p. 9](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=9)


### Measured Assembly

`Gearsets!B31:I31` and `Gearsets!A32` define the five supported
pieces, each with a Utility core and one basic minor. The mask,
vest and backpack have gear mod sockets. Two pieces grant 15%
Gadget Haste in PvE and 10% in PvP. Three grant 60% Gadget Repair
and 40% Explosive Resistance in PvE, or 50% Explosive Resistance
in PvP. The repair bonus feeds the existing Gadget Repair calculation.
[Ubisoft TUY8S3.1 PvP balance tables, p. 2](https://canopy.ubisoft.com/AssetLink/1t5e63ru15mk53x7w64c351lcm7661kh.pdf#page=2)

Huddle counts distinct allies across the wearer's confirmed deployed
Hives and Smart Cover. It contributes one Gadget Tier per ally
through the existing tier rule, which caps the result at six.
Coverage observations supply the confirmed tier before Huddle and
are refreshed by the host when occupancy or that tier changes. A
PvE build needs at least one ally and an effective tier of six for
four continuous seconds. Overcharge lasts 15 seconds and can begin
again after 40 seconds, or 25 with Hivemind. The PvP notes identify
Overcharge as having no gameplay functionality in that mode, so
Huddle emits no PvP Overcharge effect.

Interception uses one cooldown across eligible fields. A confirmed
mortar or hostile gadget entering a field can trigger an effect
for the host to apply, with the entry preserved as the cause.
The base cooldown is ten seconds, or one in PvE and five in PvP
with Smart Cooperation. The workbook specifies a 20% recovery
speed increase per distinct covered ally. The rule divides the base
cooldown by `1 + (0.20 × allies)`, using the ally count when the
interception is issued. Coverage stops contributing when the field
ends or the set drops below four pieces. The workbook's LZ and DZ
availability remains a loot migration input.
[Ubisoft PvP balance tables, p. 10](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=10)


### Negotiator's Dilemma

`Gearsets!B33:I33` and `Gearsets!A34` define the five supported
pieces with the Weapon Damage core and one basic minor. The mask,
vest and backpack have gear mod sockets. Two pieces add 15%
Critical Hit Chance and three add 20% Critical Hit Damage.

Crowd Control uses the workbook's 20-second marks, 60% damage
sharing and 10% Critical Hit Damage per marked death up to ten
stacks for PvE. Target Rich Environment raises the PvE mark cap
from three to five and Critical Measures raises sharing to 112%.
The PvP profile uses ten-second marks, a cap of three or four with
the chest, 35% damage sharing or 70% with the backpack, and 2%
Critical Hit Damage per marked death up to fifteen stacks.
[Ubisoft PvP balance tables, p. 10](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=10)

A confirmed critical hit on a living enemy can place a mark. A
hit on an existing mark shares a fraction of actual confirmed
damage with the other active marks. The legacy mark timer stays
fixed from placement. PvP measures the 12-metre range from the
enemy struck. Shared damage is a separate causal effect. Its
confirmed defeat can award one stack for an active mark. It does
not trigger further transfers. Combat end clears marks and stacks.
The workbook's LZ and DZ availability remains a loot migration input.


### Ongoing Directive

`Gearsets!B35:I35` and `Gearsets!A36` define the five supported
pieces with the Weapon Damage core and one basic minor. The mask,
vest and backpack have gear mod sockets. Two pieces add 15% Status
Effects and three add 30% Reload Speed.

Rules of Engagement marks a status-affected enemy for ten seconds
from the first confirmed hit. A weapon defeat of a marked enemy
consumes the mark. A lethal hit on a status-affected enemy may
place and consume the same mark. A later enemy-defeat event cannot
grant ammunition again for the consumed mark. The wearer receives
one fitted magazine of Hollow-Point Ammo for the firing weapon.
Each ally receives half the confirmed capacity of their active
weapon, rounded down to whole rounds. The wearer uses a confirmed
capacity when supplied and the fitted stat calculation otherwise.

Each confirmed Hollow-Point shot applies its granted damage
profile and each confirmed hit issues Bleed. PvE amplification
is 40%, or 60% for the wearer with Parabellum Rounds. PvP
amplification is 20%, or 38% with the chest. Party grants use the
base profile in either mode. Trauma Specialist modifies the
wearer's Bleed Damage and Duration calculations. It adds 100%
damage and 50% duration in PvE, and 50% damage and 20% duration in PvP.
The workbook's LZ and DZ availability remains a loot migration input.
[Ubisoft PvP balance tables, p. 10](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=10)


### Ortiz: Exuro

`Gearsets!B37:I37` and `Gearsets!A38` define the five supported
pieces with a Utility core and one basic minor. The mask, vest
and backpack have gear mod sockets. Two pieces add 20% Burn
Duration and 15% Gadget Health, and three add 40% Burn Damage.
The burn bonuses feed shared stat definitions used by the other
burn mechanics.

The four-piece prototype applies only to the Incinerator Turret
definition. A confirmed deployment configures a 360-degree sweep
and protects the wearer from its fire. A confirmed disable of
an active prototype requests an explosion and preserves the disable
as its cause. The workbook supplies neither explosion damage nor
radius, so the effect identifies the turret for the host to resolve
and confirm. Removing the set restores the stock configuration.

Chain Combustion spreads the confirmed prototype Burn once, within
ten metres in PvE or two metres in PvP. A confirmed secondary Burn
from that effect qualifies for Heatstroke. Heatstroke adds 25%
prototype range and amplifies Weapon Damage against a target still
burning from the prototype by 40% in PvE or 25% in PvP. The rule
prefers the confirmed Burn duration and uses the turret's existing
base Burn duration when no duration was reported. The workbook's
LZ and DZ availability remains a loot migration input.
[Ubisoft PvP balance tables, p. 10](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=10)

### Ortiz: Reficere

`Gearsets!B39:J39` and `Gearsets!A40` define the five supported
pieces with a Utility core and one basic minor. The mask, vest
and backpack have gear mod sockets. Two pieces add 8% Gadget
Efficiency and three add 60% to the existing Gadget Repair
calculation.

The four-piece prototype modifies range, duration, and repair for
the equipped Restorer Hive, Reinforcer Chem Launcher, Mender Seeker,
Fixer Drone and Healing Trap. These are the catalog variants that
provide normal healing to actors. The Mender Seeker keeps its
Survivalist requirement. PvE range and duration retain 25% of their
usual value or 75% with Improved Dampeners. PvP retains 40% or
60% with the backpack. Separate healing multipliers are 2 or 2.5
with Overcharged Nanites in PvE, and 1.8 or 2.2 with the chest in PvP.

A confirmed positive ally heal by one of those gadgets grants 30%
Hazard Protection for ten seconds in PvE or 20% for 18 seconds
in PvP. Each healed ally has a separate cooldown equal to the
effect duration. The workbook's LZ and DZ availability remains
a loot migration input.
[Ubisoft PvP balance tables, p. 11](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=11)


### Refactor

`Gearsets!B41:I41` and `Gearsets!A42:B42` define the five
supported pieces. The mask and vest have Utility cores. The
backpack, gloves and kneepads use the shared Armor core. Each
piece rolls one basic minor. Two pieces add 15% Status Effects
and three add 25% to the Gadget Damage calculation.

Return to Sender uses actual confirmed damage dealt by an equipped
gadget. The worksheet gives wearer and ally repair rates of 10%
and 20% in PvE, and 5% and 10% in PvP. Increased Interest makes
those 25% and 35% in PvE and 15% and 20% in PvP. The workbook's
rates and 80% bonus-armor cap are retained for That Game. Its
ally radius is unspecified. The published game mechanics supply
45 metres from the wearer in PvE and 30 in PvP. The confirmed
damage event carries the allied distances and the wearer's armor
snapshot. Regular wearer repairs stop at their missing armor.
At full armor, Over-engineered grants capped bonus armor using the
confirmed bonus armor already present. Effects retain the damage
event as their cause. The workbook's LZ and DZ availability remains
a loot migration input.
[Ubisoft PvP balance tables, p. 11](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=11)

### Rigger

`Gearsets!B43:I43` and `Gearsets!A44` define the five supported
pieces with Utility cores and one basic minor each. The mask,
vest and backpack have gear mod sockets. Two pieces grant 15%
Gadget Haste and three grant 15% Gadget Duration.

A confirmed deployment, use, retargeting or repair activates Tend
and Befriend for that gadget. Interactions during its window leave
the original expiry intact. PvE grants 25% Gadget Damage for
ten seconds, or 50% with Best Buds. PvP grants 14% for five
seconds, or 18% with the chest. The buff uses the ordinary
Gadget Damage calculation group and ends when its deployment ends.

Complete Uptime applies to confirmed cancellation of an equipped,
deployed gadget. It resets an existing cooldown using its current
token, or waits for the first confirmed cooldown start for that
gadget after cancellation. A new deployment clears a pending reset.
Breakage and other deployment endings follow the normal cooldown.
The workbook's LZ and DZ availability remains a loot migration input.
[Ubisoft PvP balance tables, p. 11](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=11)


### Striker's Battlegear

`Gearsets!B45:I45` and `Gearsets!A46` define the five supported
pieces. Each uses a Weapon Damage core and one basic minor. Two
pieces add 15% Weapon Handling. Three add 15% to the additive
Rate of Fire calculation group.

Each confirmed enemy hit by an equipped weapon grants one stack.
The workbook specifies one independent multiplier whose per-stack
increments add together. In PvE each stack contributes 0.65%,
or 0.9% with Risk Management. The PvP table supplies 0.35% or
0.5%. The cap is 100, or 200 with Press the Advantage. Confirmed
server time removes one stack per second at 50 or fewer stacks,
two through 100, and three in PvE or five in PvP above 100.
The decay clock continues while hits are arriving. At the same
confirmed time, decay is processed before the hit. Removing the
chest caps the existing contribution at 100. The workbook's
LZ and DZ availability remains a loot migration input.
[Ubisoft TUY8S3.1 PvP balance tables, p. 5](https://canopy.ubisoft.com/AssetLink/1t5e63ru15mk53x7w64c351lcm7661kh.pdf#page=5)

### System Corruption

`Gearsets!B47:I47` and `Gearsets!A48:B48` define the five
supported pieces. The mask and gloves use Weapon Damage cores.
The vest, backpack and kneepads use Armor cores. Each item has
one basic minor. Two pieces grant 15% Armour on Kill in PvE,
or 12% in PvP. Three grant 40% Disrupt and 40% Pulse Resistance
in PvE, or 50% Disrupt and 40% Pulse Resistance in PvP.
[Ubisoft TUY8S3.1 PvP balance tables, p. 2](https://canopy.ubisoft.com/AssetLink/1t5e63ru15mk53x7w64c351lcm7661kh.pdf#page=2)

The equipped build exposes Hackstep as the armor-kit replacement
and accepts a confirmed ability event with the wearer's armor
snapshot. It rejects ordinary kit use while Hackstep is equipped.
The ability uses no kit charges. Confirmed use repairs 20% armor
in PvE or 30% in PvP, limited by the missing regular armor. It hides
the nameplate for five seconds and grants five seconds of bonus
armor. The PvE amount is 50% or 100% with Multithreaded Execution.
The PvP amount is 30% or 50%. Cooldown is 20 or 15 seconds in PvE
and 18 or 14 in PvP, with Compiler Optimization supplying the
shorter time. The recorded deadline survives a gear swap.

Hackstep amplifies Weapon, Gadget, Melee, and Grenade Damage from
the wearer's confirmed current bonus armor as a fraction of
maximum regular armor. Each complete five-point bonus armor step
grants 2% in PvE, up to 20%. Each complete four-point step grants
2% in PvP, up to 26%. Damage uses the actual remaining bonus
armor, which can come from other sources. Dark Zone and Seasonal
Cache availability remain loot migration inputs.
[Ubisoft TUY8S3.1 PvP balance tables, p. 6](https://canopy.ubisoft.com/AssetLink/1t5e63ru15mk53x7w64c351lcm7661kh.pdf#page=6)


### Tipping Scales

`Gearsets!B51:I51` and `Gearsets!A52` define the five supported
pieces. Each has a Weapon Damage core and one basic minor. Two
pieces add 30% Magazine Capacity and three add 30% Weapon
Damage for LMGs.

Each confirmed shot from any equipped weapon gives one Throttle
Control stack. This includes misses. The PvE workbook cap is 50
or 75 with Sustainability. Each stack adds 0.5% Weapon Handling
and 5% Critical Hit Damage, or 8% with Snowball. PvP uses caps of
40 and 60, 0.6% Handling per stack, and 2% or 3% Critical Hit Damage.
The PvE workbook values take precedence for the PvE profile.

A full second after the last confirmed shot, stacks begin falling
by six per second in PvE or four in PvP. Confirmed suppression
pauses decay until no relevant enemy remains suppressed. PvP
pauses only for a confirmed non-player enemy. Suppression can end
through observation, defeat, or combat end. The workbook's LZ
and DZ availability remains a loot migration input.
[Ubisoft PvP balance tables, p. 12](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=12)


### True Patriot

`Gearsets!B53:I53` and `Gearsets!A54` define the five supported
Armor-core pieces with one basic minor. Two pieces add 15% Weapon
Handling and three add 30% Magazine Capacity.

The first confirmed observation anchors the Red, White and Blue
rotation at Red. The base interval is two seconds. Waving the
Flag reduces it to one second in PvE and 1.4 in PvP. An equipped
weapon's confirmed hit applies the current flag. Each wearer owns
the flags they applied and clears them on target defeat, combat end,
mode change, or losing the four-piece bonus. Red amplifies damage
taken by the flagged target and Blue reduces its outgoing damage.
Their effects use the actual target or attacking actor in the stat
context, so allied calculations can use the same confirmed flags.

White restores the wearer's armor and that of the confirmed allies
when the wearer or an observed ally hits a White target. One
such hit can trigger the repair per wearer each second. PvE
Red, White and Blue values are 15%, 2% and 10%, or 30%, 5% and
20% with Patriotic Boost. PvP uses 6%, 1% and 6%, or 10%, 2% and
10% with the backpack.

A target defeated with all three flags produces a Full Flag
explosion. The confirmed wearer health and armor total sets the
damage, following the workbook's calculation note. The radius
is five metres in PvE and six in PvP. The workbook specifies a
reduction on named defeats without giving a fraction. The model
uses half strength for those deaths. The workbook's LZ and DZ
availability remains a loot migration input.
[Ubisoft PvP balance tables, p. 12](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=12)

### Umbra Initiative

`Gearsets!B55:I55` and `Gearsets!A56` define the five supported
Weapon Damage core pieces with one basic minor. Two pieces add
15% Critical Hit Chance and three add 30% Reload Speed.

The armor pool gains ten stacks per second outside cover in
combat. It holds 50 stacks, or 100 with Into the Light, which
also doubles acquisition. Cover consumes ten armor stacks per
second, each restoring 0.8% armor in PvE or 0.4% in PvP.
The weapon pool gains ten per second in cover, or twenty with
From the Shadows, which also raises the cap from 50 to 100.
The chest follows the legacy runtime's gain and cap change.
Armor-stack consumption retains its ten-per-second rate.

The weapon pool applies only when firing outside cover. Each
PvE stack adds 1.2% Critical Hit Damage and 0.4% Rate of Fire.
Each PvP stack adds 0.5% and 0.2%. Outside cover the PvE pool
loses two stacks per second, or one while sprinting. PvP loses
ten or five. The server applies whole elapsed seconds in the
last confirmed position, including cover-to-cover movement as
outside cover. A cover, combat, or sprint transition starts a
new interval. The workbook's LZ and DZ availability remains a
loot migration input.
[Ubisoft PvP balance tables, pp. 12–13](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=13)


### Virtuoso

`Gearsets!B57:I57` and `Gearsets!A58` define the five supported
pieces with Weapon Damage cores and one basic minor. Two pieces
add 15% Weapon Handling and 15% Magazine Capacity, and three add
15% Weapon Damage.

A confirmed wearer defeat at 25 metres or closer activates
the close profile. Farther defeats activate the far profile.
A first qualifying defeat establishes the range and earns a
stack. Further stacks require an alternate range after the
current bonus has expired. A defeat while an individual profile
is active can replace that profile without earning a stack.
At four stacks, or three with Accelerando, both profiles activate
at 1.5 times their strength. The shared Assault Rifle and LMG
bonus applies once. Further defeats during the combined window
leave it intact. Combat end clears the sequence.

PvE uses the workbook's 15-second profiles and PvP uses the
published eight-second profiles. Fortissimo doubles only the
Weapon Damage component. Far bonus armor is issued as a separate
timed effect. The workbook's LZ and DZ availability remains a loot
migration input.
[Ubisoft PvP balance tables, p. 13](https://canopy.ubisoft.com/AssetLink/6y3a4x17720a766i5au6t0ersea7lq66.pdf#page=13)

## Tip of the Spear and signature weapons

Migrated all five Tip of the Spear pieces and their three bonuses from `Gearsets!B49:I49` and `Gearsets!A50`. The two-piece Signature Weapon Damage bonus joins the normal Weapon Damage group for the signature source in PvE. The three-piece Weapon Damage bonus uses that group for all applicable weapons. Aggressive Recon's on-kill signature damage uses the separate amplifier identified in the workbook. Signature Moves uses the Total Weapon Damage group as indicated by the workbook's calculation notes.

The runtime starts its 60-second ammunition interval when the four-piece bonus first evaluates with its applicable signature weapon or in PvP mode. The host supplies confirmed kills, magazine loads, full signature ammunition depletion and grenade damage. One elapsed interval or each third signature kill with the chest grants one standard signature ammunition allocation. The backpack doubles either source. The workbook supplies the cadence and multiplier. The effect carries allocation units. The receiving weapon profile specifies how much ammunition to deliver per allocation. Signature Moves uses the confirmed depletion time. PvP uses the TU Y8S2 four-piece own-grenade damage window and periodic grenade grant. Signature weapon effects are disabled in PvP, consistent with that update's specialization note. The PvP grant targets the confirmed wearer.

| Specialization | Signature weapon | Workbook |
| --- | --- | --- |
| Demolitionist | M32A1 Multi-shot Grenade Launcher | `Specializations!G57` |
| Firewall | K8-JetStream Flamethrower | `Specializations!K57` |
| Gunner | Minigun | `Specializations!K37` |
| Sharpshooter | TAC-50 C Rifle | `Specializations!G18` |
| Survivalist | Crossbow | `Specializations!K18` |
| Technician | P-017 Launcher | `Specializations!G38` |

The workbook defines the six names and their specialization associations. It omits base damage, reload speed, ammunition capacity, attribute distributions, talents and sockets for these weapons. Each signature weapon has a sealed base PvE profile. Fixed attributes for damage, firing rate, reload time and magazine capacity are derived from it. The profile also carries reserve capacity, ammo unit, ammo per full grant and salvo size. The Signature equipment slot is restricted to signature weapons. The active specialization and carried instance are resolved by direct references.

The launch balance target is 3,000,000 single-target base PvE damage per
full ammo grant. The M32A1 grant supplies three grenades. The K8 grant
supplies 50 fuel units at one unit per tick. The Minigun receives 40 rounds
and the TAC-50 receives two. The Crossbow receives two bolts with 500,000
impact and 1,000,000 detonation damage each. The P-017 receives six missiles,
one full salvo. The single-target budget counts all components of each
projectile that hit that target. Splash damage to additional targets is
separate.

The clean GT model check compares all 28 classified rows to the catalog and checks 359 talent comments. The fresh Development baseline passes 515 tests. The 174 base weapon fixture remains unchanged. The catalog has 1,020 item definitions and no validation errors.

## Specialization gadget mods

Migrated the 12 gadget mods in the Skill & Skill Mods sections of
`Specializations`. The `Skill List`, `Skill Info` and `Skill Info Old` tabs
contain gadget profiles and expertise data. The separate `Weapon Mods` tab
contains weapon attachments. No additional general gadget mod definitions
were found in the workbook.

| Gadget | Fixed mods | Workbook |
| --- | --- | --- |
| Tactician Drone | Graphene Battery +15% duration, Carbon Fiber Frame +20% scan range | `Specializations!G13:H14` |
| Mender Seeker | Magnetic Disc +15% health, Larrea tridentata Infusion +15% healing | `Specializations!K13:L14` |
| Artificer Hive | Upgraded Sensor Package +10% range, Liquid Cooling +10% duration | `Specializations!G33:H34` |
| Banshee Pulse | Microwave Amplifier +15% disorient duration, Directional Transmitter +15% radius | `Specializations!K32:L33` |
| Artillery Turret | Cyclone Magazine +1 mortar round, SHD CPU V.2 +10% damage | `Specializations!G52:H53` |
| Striker Shield | Shock Hardened Frame +8% health, Macromolecular Coverings +8% active regeneration | `Specializations!K52:L53` |

The numerical rows for Carbon Fiber Frame, Magnetic Disc and Liquid Cooling
specify Scan Range, positive Health and Duration. Those values take precedence
over the conflicting descriptions of cooldown, reduced health and recovery.
Catalog labels drop the workbook's generic “(Upgrade)” suffix. The workbook
identifies the device and unlock sequence without specifying physical socket
names. Each eligible variant gets two function-labeled sockets. Each socket
references its allowed mod directly and enforces its documented magnitude as
the socket maximum. The mods are carried fittings with fixed values.
Specialization requirements apply independently of acquisition. A specialization
change unequips the ineligible gadget and its fittings cease to contribute.

`CGGearSet>>gadgetStat:atTier:for:` reports the authoritative value with
active fittings. Relative mod bonuses add on the selected tier's value.
The Cyclone Magazine adds one round directly. An unknown tier value stays unknown.
The unlock prerequisites are tracked in the workbook ledger pending the
specialization progression migration.

The 12 mods are included in the 1,032 catalog item definitions. Clean GT
verification preserves the 43 gadget profiles and 270 tracks, finds no
catalog validation errors and passes 518 Development tests.

## Gadget Expertise

Migrated all 43 per-level contributions in `Skill List!M15:M277`. Each
gadget variant holds its Expertise behavior. Requirements use the existing
level-100 progression and confirmed proficiency credit. All 12 gadget types
use 10 host-confirmed proficiency units and all gadgets have a 30-level cap,
from the legacy progression evidence. An award belongs to its catalog
definition and benefits every carried copy of that variant.

A rank adds 1% of the stat track's base magnitude to the selected tier's value.
Active socket effects retain their separate calculation on the tier's value.
This follows the additive damage rule in `Attribute Info!B70:C70` and the
legacy Artificer calculation. The same base-relative treatment is applied
to the other track-based bonuses where the workbook specifies a percentage
without a calculation group. Unknown tier values stay unknown. Artificer
Tech Efficiency uses Buff Amount, Booster Stim Efficiency uses Buff Amount,
and Striker Shield Regeneration uses its Active Regeneration track, following
the legacy mappings. The canonical track names are recorded by the author
definitions. Restorer Hive uses the +1% at Skill List M117. The Skill Info
R10 summary gives +1 second per level, which conflicts with the detailed row.

Achilles Pulse uses its documented independent +1% per level damage multiplier
only for hits the host confirms struck the marked zone. The server queries
`CGGearSet>>markedHitMultiplierFor:hitMarkedZone:`; the normal stat query
`gadgetStat:atTier:for:` applies all track-based bonuses.

Clean GT verification covers 43 Expertise definitions and passes 522
Development tests. The 43 unmodified gadget profiles, 270 tracks,
12 specialization gadget mods and 174 base weapon definitions pass parity checks.

## Named gadget Overcharge effects

Migrated all nine named effects in `Skill List!L49:L277`. The gear server uses
the effective tier confirmed by the host, with Overcharge distinct from tier 6.

| Effect | Applicable variants | Workbook |
| --- | --- | --- |
| Immunizing Serum | Healing Trap | `Skill List!L49` |
| Weakness Exploit | Scanner Pulse, Remote Pulse, Banshee Pulse and Tactician Drone | `Skill List!L65,L69,L80,L257` |
| Shield Wall | Bulwark, Crusader, Deflector and Striker Shields | `Skill List!L261,L266,L271,L277` |

A confirmed ally contact with a deployed Healing Trap at Overcharge issues a
ten-second status immunity effect. The host confirmation retains that effect
as its cause. Weakness Exploit returns a separate 1.15 damage multiplier when
the host confirms the target was pulsed and the attacker is the owner or an ally.
Shield Wall makes incoming damage zero for a confirmed deployed shield at
Overcharge. Deployment ending or tier returning to 6 removes that condition.
The workbook gives no rule for multiple overlapping pulses. The damage query
applies to the source pulse supplied by the host.

Confirmed gameplay actions can pass through an active gadget mod without
producing a gameplay event from its stat-only modifier. The regression test
confirms that the equipped fitting remains active through a server time tick.

Clean GT verification preserves all 43 gadget profiles and their 270 tracks,
verifies the nine effects and passes 526 Development tests.

## Specialization perk selection and rewards

The catalog contains 100 perk definitions in six trees plus the nine shared
perks. Each perk holds its comment and references its prerequisites,
conflicts, and reward by object identity. An encounter resolves the
selection against its pinned catalog release before changing equipment or
perks. Selections are evaluated in catalog order. An invalid selection
keeps the previously active build.

| Tree | Tree perks | Workbook rows |
| --- | ---: | --- |
| Sharpshooter | 15 | `Specializations!G4:H18` |
| Survivalist | 15 | `Specializations!K4:L18` |
| Technician | 16 | `Specializations!G23:H38` |
| Gunner | 15 | `Specializations!K23:L37` |
| Demolitionist | 15 | `Specializations!G43:H57` |
| Firewall | 15 | `Specializations!K43:L57` |
| Universal | 9 | `Specializations!C4:D12` |

Each tree links to seven direct equipment rewards. Those cover the gadget,
two gadget mods, weapon mod, sidearm, signature weapon and grenade.
Six grenade definitions preserve the documented delivery, target kind and
status profile. The workbook omits damage and blast geometry values, which
remain host inputs. The Riot Foam duration uses the legacy audit's
three-second Ubisoft patch note. This batch records the grenade profiles.
Their impact behavior is covered by the next specialization batch.

The 22 implemented stat perks include the seven weapon-class bonuses,
Vital Protection and Signature Weapon Damage. The 40% signature bonus is
an independent PvE multiplier, following the legacy evaluation of the
workbook's C5:D5 row. Crunch Time uses the stat context's cover state.
The seven weapon-class nodes retain the workbook's restrictions through
their respective weapon type references. Selection enforces the listed
prerequisites and Technician's mutually exclusive nodes. The workbook and
legacy selection rules supply no broader point budget.

Corrected the source misspellings in Emergency Cleanse, Explosive Bolt
Acquisition and Group Signature Ammo Supply. Reward titles omit generic
parenthetical annotations where the object type already conveys them.
The remaining triggered perk and armor kit mechanics are separate from this
roster and selection verification.

Clean GT verification finds 1,038 item definitions, 100 perks, 42 rewards
and no catalog validation errors. The Development baseline passes 531 tests.

## Specialization signature ammunition

Migrated the owner and party ammunition perks across all six specialization
trees. The server reads confirmed enemy defeats. The facts include the
credited actor, defeating item, party recipients and any qualifying
condition. An identity shared by defeats from the same uninterrupted
trigger press or explosion carries the multikill count. Distinct defeated
targets count once within that attack.

| Specialization | Qualifying defeats | Owner points | Party points | Workbook |
| --- | --- | ---: | ---: | --- |
| Sharpshooter | Headshot defeat | 2 | 1 | `Specializations!G10:H11` |
| Survivalist | Defeat of a target with a status effect | 3 | 3 | `Specializations!K10:L11` |
| Technician | Defeat of a hostile drone, skill proxy or robotics | 3 | 1 | `Specializations!G30:H31` |
| Gunner | Multiple defeats in one uninterrupted trigger press | 3 | 1 | `Specializations!K29:L30` |
| Demolitionist | Explosive defeat for owner, two defeats from the same explosion for party | 3 | 2 | `Specializations!G49:H50` |
| Firewall | Defeat within ten metres | 3 | 1 | `Specializations!K49:L50` |

The server awards one multikill allocation per attack on its second
confirmed distinct defeat. Per-attack reset and thresholds are documented
where the workbook says “multiple” without further detail. Signature
weapons are excluded where indicated. Technician's hostile-device
condition has no weapon exclusion. Signature ammunition is disabled in
PvP. The recipient list excludes the owner from party awards and
deduplicates confirmed allies.

Effects carry bar points and record the applied count from the host with
the originating effect as its cause. The workbook provides points per
trigger. The signature profile supplies per-weapon capacities and ammunition per
full grant. Every 12 confirmed points issues one full grant for the
recipient’s equipped signature weapon. Any excess stays with the recipient
for the encounter. If the recipient has no equipped signature weapon,
the points remain available for settlement on a later confirmed award.
The Inventory encounter uses the verified recipient identity for party
awards. Confirm each issued effect through the issuing encounter to retain
its cause. Tip of the Spear issues direct grants independently of the
point balance. The host applies weapon capacity when settling each grant.

Clean GT verification covers all 12 signature ammunition perks and passes
535 Development tests.

## Specialization reserve ammunition

Round After Round, Scraping By and Supply Line are active only while their
perk is selected. All timer calculations use confirmed server timestamps and
emit reserve grants with the wearer or party member as recipient.

| Perk | Grant | Workbook |
| --- | --- | --- |
| Round After Round | Five Rifle rounds and five Marksman Rifle rounds for each completed ten-second interval after twenty seconds of continuous cover | `Specializations!G6:H6` |
| Scraping By | Five rounds for the active carried weapon per second of confirmed cover-to-cover movement in combat | `Specializations!K6:L6` |
| Supply Line | 10% of capacity for the owner and 5% for each party member for every completed 60-second interval | `Specializations!K24:L24` |

Round After Round begins at the first full interval after qualification,
following the legacy accrual helper. Scraping By applies when exactly one
weapon is active, since the workbook names the current weapon. Supply
Line starts at the confirmed selection time and targets the latest confirmed
owner and party observation. The rule counts missed intervals once, using
the current membership supplied by the host. The host applies actual reserve
capacity and confirms the effect with its cause. A new selection starts a
new accrual window.

Clean GT verification passes 538 Development tests and finds the three
ordinary and 12 signature ammunition perks.

## Specialization armor kits and grenades

The six selected armor kit perks now generate their documented repair,
status and timed effects when the host confirms kit use. The build exposes
the selected armor kit perk so the host can choose the specialized effect
path and apply the returned effects.

| Armor kit perk | Effect | Workbook |
| --- | --- | --- |
| Emergency Cleanse | Full instant armor repair, status cleanse and 20 seconds of bleed, poison and burn resistance | `Specializations!G4:H4` |
| Distributed Repair | Full armor repair spread over five seconds for the wearer and party members within 20 metres | `Specializations!K4:L4` |
| Emergency Patch | The base kit applies to the wearer and friendly skill proxies within 10 metres | `Specializations!G23:H23` |
| Hardened Armor Kits | Full instant repair and 30% bonus armor for ten seconds | `Specializations!K23:L23` |
| Stimulant Patch | Full instant repair and +30% Weapon Handling for 15 seconds | `Specializations!G43:H43` |
| Extracellular Matrix Mesh | Armor and health recovery, each 200% over ten seconds | `Specializations!K43:L43` |

Distributed Repair retains a full ordinary kit repair over the stated
duration. The workbook describes a different delivery window and no reduced
amount. Emergency Cleanse supplies the three resistance categories and
duration. Its resistance magnitude is unspecified and uses the host's
status resistance effect value. Repair caps are applied to the recipient's
actual health and armor by the host.

Confirmed equipped grenade impacts issue the portable status effects for
Flashbang, Incendiary, EMP, Riot Foam and Fragmentation. EMP checks the
confirmed electrical target kind and Riot Foam carries the three-second
duration documented in the legacy audit. Other status durations use the
host's standard durations. The Cluster Grenade issues secondary detonation
resolution from the confirmed blast location. The host supplies geometry
and damage, and confirms the secondary action with the issued effect as
its cause. Source coordinates are `Specializations!G16:H16,K16:L16,
G36:H36,K35:L35,G55:H55,K55:L55`.

Clean GT verification covers six armor kit perks and six grenade profiles
and passes 543 Development tests.

## Specialization weapon handling and armor break perks

| Perk | Confirmed input and result | Workbook |
| --- | --- | --- |
| Emplacement | One second stationary grants +10% Weapon Handling. Movement clears the contribution. | `Specializations!K25:L25` |
| Barrage | A wearer defeat grants +5% Rate of Fire for five seconds. Further qualifying defeats refresh the window. | `Specializations!K26:L26` |
| Coupler | Each third confirmed reload receives +50% Reload Speed. | `Specializations!K28:L28` |
| Braced for Impact | Ignores the next confirmed incoming explosion once every 60 seconds. | `Specializations!G45:H45` |
| Crisis Response | Armor depletion issues magazine refills for the carried Primary and Secondary weapons. | `Specializations!G46:H46` |
| Fiery Response | Armor depletion in PvE applies Burn to confirmed enemies within five metres. | `Specializations!K45:L45` |

Barrage contributes to the existing weapon talent calculation group.
Coupler counts confirmed reloads across equipped weapons, applies its bonus
to the next reload after two, and resets on the third confirmed reload.
Braced for Impact takes a confirmed incoming damage observation before the
host applies damage. It starts its cooldown when it issues the prevention
effect. Confirming the prevention retains the original effect as the cause.
Crisis Response uses the two main equipment roles. Fiery Response uses the
host's standard Burn duration because the workbook supplies no duration.

Clean GT verification finds 49 perks with executable rules and passes 547
Development tests.

## Specialization situational armor, gadget protection and damage

| Perk | Confirmed condition and calculation | Workbook |
| --- | --- | --- |
| My Home is My Castle | In cover grants 5% situational bonus armor | `Specializations!G7:H7` |
| Bull Rush | Cover-to-cover movement grants 30% situational bonus armor | `Specializations!K46:L46` |
| Technomancy | Aiming an equipped gadget grants 15% situational bonus armor | `Specializations!G25:H25` |
| Dismantling | Weapon, gadget, grenade and melee damage against a drone, skill proxy or robotic target is amplified by 12% | `Specializations!G29:H29` |
| Faraday Field | Confirmed party members within five metres of an active, undisrupted gadget receive shock and disrupt immunity | `Specializations!G24:H24` |
| Crunch Time | In cover, adds 10% Gadget Haste when calculating a new cooldown | `Specializations!K7:L7` |

The workbook gives no amount for My Home is My Castle. The catalog uses
5% as an authored tuning assumption. The other two situational armor perks
use their stated magnitudes. Dismantling is treated as an independent
target-kind amplifier because its source supplies no additive calculation
group.

Gadget aim is tied to the current equipment period. Faraday Field uses the
latest confirmed party distance and disruption observation for each
deployed gadget. Ended deployments and deselected perks cease to
contribute. Crunch Time adds to the host's external haste before converting
the confirmed tier's duration. It applies at cooldown start, with the
existing equipped cooldown and any earlier confirmed cooldown keeping
their original durations.

The incoming Outgoing Healing stat rule exposes Triage Specialist's
previously authored 15% contribution to the standard calculator. Clean GT
verification finds 54 perks with executable rules and passes 552
Development tests.

## Specialization tactical links

| Perk | Confirmed eligible party attack | Workbook |
| --- | --- | --- |
| Sharpshooter Tactical Link | The party member is closer to the target than the specialist and gains +10% Headshot Damage | `Specializations!G5:H5` |
| Survivalist Tactical Link | The party member deals 10% more damage to a target with a status effect | `Specializations!K5:L5` |
| Demolitionist Tactical Link | The party member deals 5% more damage to an out-of-cover target | `Specializations!G44:H44` |
| Firewall Tactical Link | The party member deals 10% more damage to a target within ten metres of the specialist | `Specializations!K44:L44` |

The specialist's build evaluates the confirmed party attack and issues
a contribution anchored to that recipient, target and server timestamp.
The recipient's build uses it in the standard stat calculator. Confirming
the applied link records the specialist's issued effect as its cause.
The source does not identify calculation groups for the three general
damage bonuses. They use separate multipliers across supported weapon,
gadget, grenade and melee damage. Sharpshooter uses an additive headshot
bonus. The same canonical perk contributes once to a calculation, while
different eligible perks can combine.

Clean GT verification accounts for all 100 specialization rows, comprising
42 equipment rewards and 58 executable gameplay perks. Granular armor
kit and grenade effects have their own regression checks. The Development
baseline passes 555 tests.

## Weapon and wearable Expertise

Migrated the weapon and armor formulas in `Attribute Info!B69:C71`.
All 323 weapon definitions and 410 wearable definitions carry the
30-level Expertise limit. Their types use the same ten confirmed
proficiency units as the gadget types. Confirmed use establishes
proficiency, and awards still require player level 100. The learned level
is held against the definition, which applies to all carried copies and
keeps different named items independent.

Weapons contribute 1% per earned level within the ordinary Weapon
Damage group. All weapon types, including the six signature definitions,
use that authored rate. A signature weapon's base values remain host
inputs. Wearable gear contributes 1% of the supplied individual base
armor per earned level. The server exposes that amount for each equipped
piece, so gear core rolls and later global armor multipliers can be
applied separately. The workbook gives no mode-specific Expertise
rate. The same rate is available when the host uses these stat paths.

Clean GT verification checks every weapon and wearable definition and
all 43 gadgets. The Development baseline passes 558 tests, and the
174 base weapon generation fixture remains byte-identical.

## Gadget damage applicability and Efficiency

Migrated the 17 gadget rows and 23 marked applicability entries from
`Skill Info!M37:U53`. Gadget definitions directly reference the applicable
Explosive Damage, Damage to Armour and Damage to Targets Out of Cover
attributes. Assault Turret, Sniper Turret and Striker Drone retain
documented empty rows. The remaining variants have no row in that
matrix. The game host can query the documented applicability while
deriving damage from the actual confirmed hit.

Core Strength, Ember Engine and Ortiz: Reficere now apply the same
Efficiency composition as the brand bonuses. Each 1% contributes 1%
to Gadget Damage, Gadget Haste, Gadget Duration, Gadget Health, Gadget
Repair and Status Effects. This follows `Attribute Info!E49,G49`. The
workbook's double Haste figure describes its display. The calculator
uses the single underlying contribution. Reficere's separate healing
and duration rules still apply in their existing calculation groups.

Clean GT verification preserves all 270 gadget stat tracks, checks the
17 damage profiles and passes 560 Development tests.

## Loot sources and item factories

The catalog contains 125 loot sources and 518 item memberships. The same
item can be available from several sources. Source kinds cover zones,
targeted loot, bosses, caches, missions, historical season and event
rewards, unlocks, vendors, crafting and blueprint sources. Requested
and random generation reuse the item factory's level, tier, and roll
constraints. Eligible members have equal selection weights when the
host requests a reward from a pool. Published drop chances are kept as
source-entry probabilities for the host to apply before requesting a
reward.

| Workbook section | Acquisition coverage |
| --- | --- |
| `Weapons Named + Exotics!I` | 136 annotated entries of 141 weapon rows |
| `Gear Named + Exotics!M` | 80 annotated entries of 85 in-scope wearable rows |
| `Gearsets!I` | 27 annotated sets of 28, applied to their five pieces |
| `Weapon Mods!F` | 92 acquisition sources of 94 rows. The GR9 and QDC entries document fitting restrictions. |

Light Zone and Dark Zone contain classified set pieces, including all five
Ember Engine pieces. Targeted Loot, Cache Rewards and Exotic Caches are
absent from the launch catalog. Standard loot carries no named gear. A specific boss,
landmark or cache route is scoped to that source. Seasonal and
promotional routes represent the documented reward context. The explicit
Normal raid, Master first-completion and floor-completion conditions are
part of the source names. The host supplies encounter eligibility for
those contexts. Kenly College's reward is tied to the expedition opening.
Weapon mod sources describe blueprint or perk access where applicable.

Mission Exotic Rewards contains 39 Exotics for provisional mission boss
drops or mission completion. It replaces generic Exotic availability for items
without a specific boss, mission or special drop route and for repeat
drops gated by a blueprint. The host picks which mission bosses or
completions use it. Capacitor, The Chatterbox,
Nemesis, Liberty and Ridgeway's Pride require their direct blueprint
unlock in this pool. Their
original quest or challenge paths have independent membership. General
pool lookup still exposes gated entries for catalog inspection. The
factory filters them before random selection and validates them before
requested generation.

| Item | Source | Reported chance | Workbook |
| --- | --- | ---: | --- |
| Eagle Bearer | Operation Dark Hours Normal End Cache | 10% | `Weapons Named + Exotics!I104` |
| The Bighorn | Legendary Bosses | 5% | `Weapons Named + Exotics!I108` |
| Pestilence | Dark Zone Roaming Bosses | 1% | `Weapons Named + Exotics!I126` |
| Lady Death | New York Open World Bosses | 3% | `Weapons Named + Exotics!I132` |
| Ouroboros | Incursion Chest | 10% | `Weapons Named + Exotics!I134` |
| Ouroboros | Incursion Boss | 1% | `Weapons Named + Exotics!I134` |
| The Ravenous | Operation Iron Horse Normal End Cache | 10% | `Weapons Named + Exotics!I159` |
| Tempest | Year 7 Season 2 Master Climax First Completion | 100% | `Weapons Named + Exotics!I181` |
| Tinkerer | Year 7 Season 1 Master Climax First Completion | 100% | `Gear Named + Exotics!M76` |
| Acosta's Go-Bag | Faction Lockboxes | 3% | `Gear Named + Exotics!M79` |
| Birdie's Quick Fix Pack | Year 6 Season 3 Master Climax First Completion | 100% | `Gear Named + Exotics!M81` |
| Provocator | Year 6 Season 2 Master Climax First Completion | 100% | `Gear Named + Exotics!M91` |
| Blacklisters | Year 7 Season 2 Master Climax First Completion | 100% | `Gear Named + Exotics!M125` |
| NinjaBike Messenger Kneepads | Dark Zone Airdrops | 3% | `Gear Named + Exotics!M129` |

Acquisition cells are blank for the workbook's Caduceus (PTS), Big
Alejandro, Underboss (PTS), The Sheriff, Whiplash, Impetus, Investor,
Harrier Pride, Beacon, Nurse's Kneepads and Ember Engine. The catalog
uses Caduceus and Underboss as the weapon labels. Caduceus, Underboss,
Big Alejandro, The Sheriff, Whiplash, Investor, Harrier Pride, Beacon
and Nurse's Kneepads join Mission Exotic Rewards. Galveston at Camp
White Oak High-End Rewards contains Impetus as a separate boss reward.
The existing Galveston at Camp White Oak source retains the BTSU
Datagloves Exotic roll. Named High-End items whose only workbook route
was general loot still await dedicated sources. Unquantified chances, encounter repetition
limits and unspecified blueprint or drop probabilities remain source gaps.

## Workbook progression reference retained for the retirement checkpoint

The account-level Watch table is retained here for source coverage. The
gear server consumes the host's player stat inputs. These rows supply
no carried equipment definitions or item roll limits.

| Watch group | Documented bonuses | Workbook |
| --- | --- | --- |
| Offensive | Weapon Damage and Critical Hit Chance +10%, Headshot Damage and Critical Hit Damage +20% | `Attribute Info!D50:D53` |
| Defensive | Armour, Health, Hazard Protection and Explosive Resistance +10% each | `Attribute Info!D54:D57` |
| Gadget | Gadget Damage, Gadget Repair, Gadget Haste +10%, with Gadget Duration +20% | `Attribute Info!D58:D61` |
| Utility | Reload Speed, Accuracy and Stability +10%, Ammo +20% | `Attribute Info!D62:D65` |

Prototype and Artisan are defined tiers. The prior progression decision
deferred level-dependent roll scaling. The Prototype column below
preserves the reported values for later tier authoring. The legacy
conversion reference applies to eligible High-End, Named and Gear Set
items at the source game's level 40 and item grade 30, using one
Prototype Core. That reference uses a different player level scheme from
That Game's level 100 progression. A That Game conversion recipe has yet
to be authored.

| Prototype attribute | Reported maximum | Workbook |
| --- | --- | --- |
| All weapons: Weapon damage | 22.5% | Attribute Info!F2 |
| Assault Rifle: Health Damage | 31.5% | Attribute Info!F3 |
| LMG: DMG to target out of cover | 17% | Attribute Info!F4 |
| SMG: Critical Hit Chance | 31.5% | Attribute Info!F5 |
| Shotgun: Damage to Armor | 17% | Attribute Info!F6 |
| Rifle: Critical Hit Damage | 51% | Attribute Info!F7, with TUY8S3.2 Gear Updates, p. 1 |
| MMR: Headshot Damage | Reported 166.0, unit unclear | Attribute Info!F8 |
| Pistol: NA | Inapplicable | Attribute Info!F9 |
| Damage to Armor | 9% | Attribute Info!F10 |
| Critical Hit Chance | 14.5% | Attribute Info!F11 |
| Health Damage | 14.5% | Attribute Info!F12 |
| DMG to target out of cover | 15% | Attribute Info!F13 |
| Headshot Damage | 15% | Attribute Info!F14 |
| Critical Hit Damage | 15% | Attribute Info!F15 |
| Reload Speed | 18% | Attribute Info!F16 |
| Stability | 18% | Attribute Info!F17 |
| Accuracy | 18% | Attribute Info!F18 |
| Optimal Range | Unspecified | Attribute Info!F19 |
| Magazine Size | 19% | Attribute Info!F20 |
| Rate of Fire | 7.5% | Attribute Info!F21 |
| Swap Speed | 22.5% | Attribute Info!F22 |
| Armor | 255,001 points | Attribute Info!F23 |
| Weapon Damage | 22.5% | Attribute Info!F24 |
| Utility | 1.5 Utility tiers | Attribute Info!F25 |
| Weapon Handling | 12% | Attribute Info!F26 |
| Critical Hit Chance | 9% | Attribute Info!F27 |
| Critical Hit Damage | 18% | Attribute Info!F28 |
| Headshot Damage | 15% | Attribute Info!F29 |
| Armor Regeneration | Reported 73.88, unit unclear | Attribute Info!F30 |
| Hazard Protection | 15% | Attribute Info!F31 |
| Health | Reported 284.03, unit unclear | Attribute Info!F32 |
| Explosive Resistance | 15% | Attribute Info!F33 |
| Skill Haste | 17% | Attribute Info!F34 |
| Skill Damage | 15% | Attribute Info!F35 |
| Repair Skills | 30% | Attribute Info!F36 |
| Status Effects | 15% | Attribute Info!F37 |
| Critlcal Hit Chance | Unspecified | Attribute Info!F38 |
| Critical Hit Damage | Unspecified | Attribute Info!F39 |
| Headshot Damage | Unspecified | Attribute Info!F40 |
| Protection from Elites | Unspecified | Attribute Info!F41 |
| Armour on Kill | Unspecified | Attribute Info!F42 |
| Status Effect Resistance | Unspecified | Attribute Info!F43 |
| Pulse Resistance | Unspecified | Attribute Info!F44 |
| Incoming Repairs | Unspecified | Attribute Info!F45 |
| Skill Haste | Unspecified | Attribute Info!F46 |
| Skill Duration | Unspecified | Attribute Info!F47 |
| Repair Skiills | Unspecified | Attribute Info!F48 |

## Retirement coverage checkpoint

The clean Gear suite passed 563 tests. The catalog census and remaining workbook source gaps are recorded in the [coverage report](thatgame-catalog-coverage.md).
