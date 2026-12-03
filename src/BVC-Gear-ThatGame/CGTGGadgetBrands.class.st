"
Declares brand sets with a gadget core attribute.
"
Class {
	#name : 'CGTGGadgetBrands',
	#superclass : 'CGTGBrandGear',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'brand sets' }
CGTGGadgetBrands >> alpsSummit [
	<itemSetDefinition>
	^ (self brandNamed: 'Alps Summit Armaments')
		bonusAt: 1
			with: {CGSetStatSpec
						groupBonus: 0.18
						to: #gadgetRepair
						group: #gadgetBonusGroup};
		bonusAt: 2
			with: {CGSetStatSpec
						groupBonus: 0.3
						to: #gadgetDuration
						group: #gadgetDurabilityGroup};
		bonusAt: 3 with: {CGSetStatSpec flat: 0.3 to: #gadgetHaste};
		yourself
]

{ #category : 'brand pieces' }
CGTGGadgetBrands >> brandNamed: aLabel [
	^ self
		brandNamed: aLabel
		configureCore: [ :piece | piece addFixed: #utility magnitude: 1 ]
]

{ #category : 'brand sets' }
CGTGGadgetBrands >> chinaLight [
	<itemSetDefinition>
	^ (self brandNamed: 'China Light Industries')
		bonusAt: 1
			with: {CGSetStatSpec
						groupBonus: 0.15
						to: #explosiveDamage
						group: #explosiveDamageGroup};
		bonusAt: 2
			pve: {CGSetStatSpec flat: 0.2 to: #statusEffects}
			pvp: {CGSetStatSpec flat: 0.08 to: #statusEffects};
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.3 to: #gadgetHaste}
			pvp: {CGSetStatSpec flat: 0.2 to: #gadgetHaste};
		yourself
]

{ #category : 'brand sets' }
CGTGGadgetBrands >> edelweiss [
	<itemSetDefinition>
	^ (self brandNamed: 'Edelweiss GPz')
		bonusAt: 1
			with: {CGSetStatSpec
						groupBonus: 0.18
						to: #gadgetRepair
						group: #gadgetBonusGroup};
		bonusAt: 2 with: {CGSetStatSpec flat: 0.2 to: #gadgetHaste};
		bonusAt: 3 with: (self gadgetEfficiency: 0.08);
		yourself
]

{ #category : 'brand sets' }
CGTGGadgetBrands >> electrique [
	<itemSetDefinition>
	^ (self brandNamed: 'Electrique')
		bonusAt: 1
			pve: {CGSetStatSpec flat: 0.1 to: #statusEffects}
			pvp: {CGSetStatSpec flat: 0.06 to: #statusEffects};
		bonusAt: 2
			pve: {CGSetStatSpec flat: 0.2 to: #hazardProtection}
			pvp: {CGSetStatSpec flat: 0.3 to: #hazardProtection};
		bonusAt: 3
			pve: (self gadgetEfficiency: 0.08)
			pvp: (self gadgetEfficiency: 0.06);
		yourself
]

{ #category : 'brand sets' }
CGTGGadgetBrands >> empressInternational [
	<itemSetDefinition>
	^ (self brandNamed: 'Empress International')
		bonusAt: 1
			with: {CGSetStatSpec
						groupBonus: 0.1
						to: #gadgetHealth
						group: #gadgetDurabilityGroup};
		bonusAt: 2
			with: {CGSetStatSpec
						groupBonus: 0.13
						to: #gadgetDamage
						group: #gadgetBonusGroup};
		bonusAt: 3 with: (self gadgetEfficiency: 0.08);
		yourself
]

{ #category : 'brand sets' }
CGTGGadgetBrands >> hanaU [
	<itemSetDefinition>
	^ (self brandNamed: 'Hana-U Corporation')
		bonusAt: 1 with: {CGSetStatSpec flat: 0.1 to: #gadgetHaste};
		bonusAt: 2
			with: {CGSetStatSpec
						groupBonus: 0.13
						to: #gadgetDamage
						group: #gadgetBonusGroup};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.18
						to: #weaponDamage
						group: #weaponDamageGroup};
		yourself
]

{ #category : 'brand sets' }
CGTGGadgetBrands >> murakamiIndustries [
	<itemSetDefinition>
	^ (self brandNamed: 'Murakami Industries')
		bonusAt: 1
			with: {CGSetStatSpec
						groupBonus: 0.15
						to: #gadgetDuration
						group: #gadgetDurabilityGroup};
		bonusAt: 2
			with: {CGSetStatSpec
						groupBonus: 0.35
						to: #gadgetRepair
						group: #gadgetBonusGroup};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.18
						to: #gadgetDamage
						group: #gadgetBonusGroup};
		yourself
]

{ #category : 'brand sets' }
CGTGGadgetBrands >> richterKaiser [
	<itemSetDefinition>
	^ (self brandNamed: 'Richter & Kaiser GmbH')
		bonusAt: 1 with: {CGSetStatSpec flat: 0.1 to: #gadgetHaste};
		bonusAt: 2 with: {CGSetStatSpec flat: 0.4 to: #explosiveResistance};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.52
						to: #gadgetRepair
						group: #gadgetBonusGroup};
		yourself
]

{ #category : 'brand sets' }
CGTGGadgetBrands >> shinyMonkey [
	<itemSetDefinition>
	^ (self brandNamed: 'Shiny Monkey')
		bonusAt: 1
			with: {CGSetStatSpec
						groupBonus: 0.15
						to: #gadgetDuration
						group: #gadgetDurabilityGroup};
		bonusAt: 2 with: (self gadgetEfficiency: 0.05);
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.52
						to: #gadgetRepair
						group: #gadgetBonusGroup};
		yourself
]

{ #category : 'brand sets' }
CGTGGadgetBrands >> wyvernWear [
	<itemSetDefinition>
	^ (self brandNamed: 'Wyvern Wear')
		bonusAt: 1
			with: {CGSetStatSpec
						groupBonus: 0.08
						to: #gadgetDamage
						group: #gadgetBonusGroup};
		bonusAt: 2 with: {CGSetStatSpec flat: 0.2 to: #statusEffects};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.45
						to: #gadgetDuration
						group: #gadgetDurabilityGroup};
		yourself
]
