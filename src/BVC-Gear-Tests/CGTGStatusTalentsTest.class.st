"
Exercises status talent thresholds, damage, and confirmed effects through an equipped build.
"
Class {
	#name : 'CGTGStatusTalentsTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGStatusTalentsTest >> damageFor: aWeapon in: aBuild against: someStatuses [
	| damage context |
	damage := catalog named: 'Weapon Damage' among: catalog attributes.
	context := (CGWeaponStatContext sourceItem: aWeapon recipient: #player)
			targetStatuses: someStatuses;
			yourself.
	^ (aBuild
		calculateStat: (catalog statRuleFor: damage)
		base: 100
		context: context) value
]

{ #category : 'support' }
CGTGStatusTalentsTest >> generateACRWith: aLabel weaponDamage: aMagnitude [
	| definition talent |
	definition := catalog named: 'ACR' among: catalog items.
	talent := catalog named: aLabel among: catalog talents.
	^ release
		generateItem: definition
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 19)
		requests: {CGAttributeRollRequest
					slot: definition attributeLayout majorSlots first
					minimum: aMagnitude
					maximum: aMagnitude.
				CGTalentSelectionRequest slot: definition talentSlots first talent: talent}
]

{ #category : 'support' }
CGTGStatusTalentsTest >> hitFrom: aWeapon at: aTime defeatsTarget: defeated [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: aTime
		facts: {#defeatedTarget -> defeated}
]

{ #category : 'running' }
CGTGStatusTalentsTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog
]

{ #category : 'tests' }
CGTGStatusTalentsTest >> testArmedStatusBelongsToOneCopyAndItsEncounter [
	| weapon otherCopy build otherBuild event effects effect confirmation |
	release := CGCatalogServer new publish: catalog.
	weapon := self generateACRWith: 'Eyeless' weaponDamage: 0.
	otherCopy := self generateACRWith: 'Eyeless' weaponDamage: 0.
	build := CGGearSet
			equippedItems: {weapon.
					otherCopy}.
	otherBuild := CGGearSet equippedItems: {weapon}.
	1
		to: 4
		do: [ :time | 
			build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						at: time
						defeatsTarget: true) ].
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: otherCopy
						at: 5
						defeatsTarget: true)) isEmpty.
	self
		assert: (otherBuild
				receiveConfirmedEvent: (self
						hitFrom: weapon
						at: 5
						defeatsTarget: false)) isEmpty.
	event := self
			hitFrom: weapon
			at: 6
			defeatsTarget: true.
	effects := build receiveConfirmedEvent: event.
	self assert: effects size equals: 1.
	effect := effects first.
	self assert: effect kind equals: #applyStatus.
	self assert: effect event identicalTo: event.
	self assert: effect origin identicalTo: weapon.
	self assert: effect target equals: #enemy.
	self assert: effect value equals: #blind.
	self assert: (build receiveConfirmedEvent: event) isEmpty.
	confirmation := effect confirmedAt: 7.
	self assert: confirmation kind equals: #statusApplied.
	self assert: confirmation cause identicalTo: effect.
	self assert: (build receiveConfirmedEvent: confirmation) isEmpty.
	8
		to: 10
		do: [ :time | 
			self
				assert: (build
						receiveConfirmedEvent: (self
								hitFrom: weapon
								at: time
								defeatsTarget: true)) isEmpty ].
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						at: 11
						defeatsTarget: false)) size
		equals: 1
]

{ #category : 'tests' }
CGTGStatusTalentsTest >> testEachStatusTalentUsesItsOwnThresholdAndDamage [
	| examples definitions |
	examples := #(#('Sadist' bleed 4 130) #('Perfect Sadist' bleed 3 135) #('Eyeless' blind 4 130) #('Perfect Eyeless' blind 3 135) #('Ignited' burn 4 125) #('Perfectly Ignited' burn 3 130) #('Flatline' pulse 4 115) #('Perfect Flatline' pulse 3 120) #('Thunder Strike' shock 4 130) #('Perfect Thunder Strike' shock 3 135) #('Immobilize' ensnare 4 120) #('Perfect Immobilize' ensnare 3 125) #('Head Scratcher' confuse 4 130) #('Perfect Head Scratcher' confuse 4 135)).
	catalog := ThatGameCatalog buildCatalog.
	definitions := examples
			collect: [ :example | 
				| talent |
				talent := catalog named: example first among: catalog talents.
				catalog
					define: CGWeapon
					named: 'Test ' , talent label
					configure: [ :item | 
						item
							type: (catalog named: 'Assault Rifle' among: catalog itemTypes);
							talentSlots: {CGTalentSlot fixed: talent} ] ].
	release := CGCatalogServer new publish: catalog.
	examples
		with: definitions
		do: [ :example :definition | 
			| weapon build effects |
			weapon := release
					generateItem: definition
					atLevel: 40
					tier: CGItemTier highEnd
					using: (Random seed: 19)
					requests: {CGAttributeRollRequest
								slot: definition attributeLayout majorSlots first
								minimum: 0
								maximum: 0}.
			build := CGGearSet equippedItems: {weapon}.
			self
				assert: (self
						damageFor: weapon
						in: build
						against: #(unrelatedStatus))
				equals: 100.
			self
				assert: ((self
						damageFor: weapon
						in: build
						against: {example second}) - example fourth) abs < 0.000001.
			1
				to: example third
				do: [ :time | 
					self
						assert: (build
								receiveConfirmedEvent: (self
										hitFrom: weapon
										at: time
										defeatsTarget: true)) isEmpty ].
			effects := build
					receiveConfirmedEvent: (self
							hitFrom: weapon
							at: example third + 1
							defeatsTarget: false).
			self assert: effects size equals: 1.
			self assert: effects first value equals: example second.
			self
				assert: (build
						receiveConfirmedEvent: (self
								hitFrom: weapon
								at: example third + 2
								defeatsTarget: false)) isEmpty ]
]

{ #category : 'tests' }
CGTGStatusTalentsTest >> testSadistAddsToWeaponDamageAndFlatlineAmplifiesIt [
	| sadist flatline |
	release := CGCatalogServer new publish: catalog.
	sadist := self generateACRWith: 'Sadist' weaponDamage: 0.10.
	flatline := self generateACRWith: 'Flatline' weaponDamage: 0.10.
	self
		assert: ((self
				damageFor: sadist
				in: (CGGearSet equippedItems: {sadist})
				against: #(bleed)) - 140) abs < 0.000001.
	self
		assert: ((self
				damageFor: flatline
				in: (CGGearSet equippedItems: {flatline})
				against: #(pulse)) - 126.5) abs < 0.000001
]
