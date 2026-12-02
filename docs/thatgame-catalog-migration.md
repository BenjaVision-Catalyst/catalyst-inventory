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
