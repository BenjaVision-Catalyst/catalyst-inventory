Class {
	#name : 'CGTGGadgetDamageProfileTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests-ThatGame',
	#package : 'BVC-Gear-Tests',
	#tag : 'ThatGame'
}

{ #category : 'tests' }
CGTGGadgetDamageProfileTest >> testDamageProfilesPreserveAllSeventeenRowsAndTwentyThreeDirectReferences [
	| catalog profiles artillery oxidizer assault unknown damageToArmour |
	catalog := ThatGameCatalog buildCatalog.
	profiles := (catalog items select: #isGadget)
			select: #hasDamageAttributeProfile.
	self assert: profiles size equals: 17.
	self
		assert: (profiles sum: [ :gadget | gadget damageAttributes size ])
		equals: 23.
	artillery := catalog named: 'Artillery Turret' among: catalog items.
	oxidizer := catalog named: 'Oxidizer Chem Launcher' among: catalog items.
	assault := catalog named: 'Assault Turret' among: catalog items.
	unknown := catalog named: 'Restorer Hive' among: catalog items.
	damageToArmour := catalog named: 'Damage to Armour' among: catalog attributes.
	self assert: (artillery supportsDamageAttribute: damageToArmour).
	self
		assert: (artillery damageAttributes collect: [ :attr | attr label asString ]) asSet
		equals: #('Explosive Damage' 'Damage to Armour') asSet.
	self
		assert: (oxidizer damageAttributes collect: [ :attr | attr label asString ]) asSet
		equals: #('Damage to Armour' 'Damage to Targets Out of Cover') asSet.
	self assert: assault hasDamageAttributeProfile.
	self assertEmpty: assault damageAttributes.
	self deny: unknown hasDamageAttributeProfile
]

{ #category : 'tests' }
CGTGGadgetDamageProfileTest >> testEveryClassifiedEfficiencyBonusContributesToAllSixApplicableStats [
	| catalog labels context |
	catalog := ThatGameCatalog buildCatalog.
	labels := #('Gadget Efficiency' 'Gadget Damage' 'Gadget Repair' 'Gadget Duration' 'Gadget Health' 'Gadget Haste' 'Status Effects').
	context := CGStatContext sourceItem: nil recipient: #owner.
	#(#('Core Strength' 3 0.05) #('Ember Engine' 2 0.08) #('Ortiz: Reficere' 2 0.08))
		do: [ :row | 
			| set pieces build |
			set := catalog named: row first among: catalog classifiedSets.
			pieces := (catalog items select: [ :item | item classifiedSet == set ])
					first: row second.
			build := CGGearSet
					equippedItems: (pieces
							collect: [ :definition | 
								definition
									newInstanceAtLevel: 100
									tier: CGItemTier gearSet
									using: (Random seed: 223)
									requests: #() ]).
			labels
				do: [ :label | 
					| attribute contributions |
					attribute := catalog named: label among: catalog attributes.
					contributions := (build statContributionsFor: attribute context: context)
							select: [ :entry | set pieceBonuses identityIncludes: entry source ].
					self assert: contributions size equals: 1.
					self assert: contributions first magnitude closeTo: row third ] ]
]
