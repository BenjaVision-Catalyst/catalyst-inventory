Class {
	#name : 'CGTGExoticPistolsTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests-Weapons',
	#package : 'BVC-Gear-Tests',
	#tag : 'Weapons'
}

{ #category : 'private' }
CGTGExoticPistolsTest >> generate: aLabel [
	| item |
	item := catalog named: aLabel among: catalog items.
	^ release
		generateItem: item
		atLevel: 40
		tier: CGItemTier exotic
		using: (Random seed: 47)
		requests: {CGAttributeRollRequest
					slot: item attributeLayout majorSlots first
					minimum: 0
					maximum: 0}
]

{ #category : 'private' }
CGTGExoticPistolsTest >> hitFrom: aWeapon target: anEnemy facts: someFacts at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: anEnemy
		at: aTime
		facts: someFacts
]

{ #category : 'running' }
CGTGExoticPistolsTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog
]

{ #category : 'private' }
CGTGExoticPistolsTest >> shotDamage: aShot in: aBuild [
	^ (aBuild
		calculateStat: (self stat: 'Weapon Damage')
		base: 100
		context: (CGStatContext sourceItem: aShot source recipient: #wearer)
		forShot: aShot) value
]

{ #category : 'private' }
CGTGExoticPistolsTest >> shotFrom: aWeapon facts: someFacts at: aTime [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: #enemy
		hit: true
		inCover: false
		at: aTime
		facts: {#targetIsEnemy -> true} , someFacts
]

{ #category : 'private' }
CGTGExoticPistolsTest >> stat: aLabel [
	^ catalog statRuleFor: (catalog named: aLabel among: catalog attributes)
]

{ #category : 'private' }
CGTGExoticPistolsTest >> swap: aWeapon to: anotherWeapon in: aBuild at: aTime [
	^ aBuild
		receiveConfirmedEvent: (CGWeaponSwapEvent
				confirmedFrom: aWeapon
				to: anotherWeapon
				at: aTime)
]

{ #category : 'tests' }
CGTGExoticPistolsTest >> testBeeAndShroudComposeBothAmplifiersWithOneHeadhunterComponent [
	| bee shroud other build roster shot effects |
	bee := self generate: 'Busy Little Bee'.
	shroud := self generate: 'Shroud'.
	other := self generate: 'Liberty'.
	build := CGGearSet
			equippedItems: {bee.
					shroud.
					other}.
	build
		receiveConfirmedEvent: (self
				hitFrom: bee
				target: #one
				facts: #()
				at: 1).
	build
		receiveConfirmedEvent: (self
				hitFrom: bee
				target: #one
				facts: #()
				at: 1).
	build
		receiveConfirmedEvent: (self
				hitFrom: bee
				target: #two
				facts: #()
				at: 1).
	effects := self
			swap: bee
			to: shroud
			in: build
			at: 2.
	self assert: effects first value equals: 2.
	roster := CGHostileRoster enemiesAndRoles: {#enemy -> #hunter}.
	shot := self
			shotFrom: shroud
			facts: {#hostilesInCombat -> roster.
					#headhunterBonus -> 40}
			at: 3.
	build receiveConfirmedEvent: shot.
	self assert: (self shotDamage: shot in: build) closeTo: 405.
	self
		assert: (self
				swap: shroud
				to: other
				in: build
				at: 4) first kind
		equals: #clearBusyLittleBee.
	shot := self
			shotFrom: shroud
			facts: {#hostilesInCombat -> roster.
					#headhunterBonus -> 40}
			at: 5.
	build receiveConfirmedEvent: shot.
	self assert: (self shotDamage: shot in: build) closeTo: 315
]

{ #category : 'tests' }
CGTGExoticPistolsTest >> testBeeCapsDistinctEnemiesAndExpiresAtTheConfirmedBoundary [
	| bee other build effects shot |
	bee := self generate: 'Busy Little Bee'.
	other := self generate: 'Doctor Home'.
	build := CGGearSet
			equippedItems: {bee.
					other}.
	(1 to: 12)
		do: [ :enemy | 
			build
				receiveConfirmedEvent: (self
						hitFrom: bee
						target: enemy
						facts: #()
						at: 1).
			build
				receiveConfirmedEvent: (self
						hitFrom: bee
						target: enemy
						facts: #()
						at: 1) ].
	effects := self
			swap: bee
			to: other
			in: build
			at: 2.
	self assert: effects first kind equals: #activateBusyLittleBee.
	self assert: effects first value equals: 10.
	shot := self
			shotFrom: other
			facts: {#headhunterBonus -> 40}
			at: 11.999.
	build receiveConfirmedEvent: shot.
	self assert: (self shotDamage: shot in: build) closeTo: 340.
	shot := self
			shotFrom: other
			facts: {#headhunterBonus -> 40}
			at: 12.
	build receiveConfirmedEvent: shot.
	self assert: (self shotDamage: shot in: build) closeTo: 140.
	self
		assert: (build receiveConfirmedTimeTickAt: 12) first kind
		equals: #clearBusyLittleBee.
	self assert: (build receiveConfirmedTimeTickAt: 13) isEmpty
]

{ #category : 'tests' }
CGTGExoticPistolsTest >> testDrawingWhiplashAtTheBoundaryOrdersTheOwedReloadAndReloadingCancelsItsBonus [
	| weapon first primary aux build effects |
	weapon := self generate: 'Whiplash'.
	first := self generate: 'Doctor Home'.
	primary := CGEquipmentSlot primary.
	aux := CGEquipmentSlot auxiliary.
	build := CGGearSet
			equipmentSlots: {primary.
					aux}.
	build
		equip: first in: primary;
		equip: weapon in: aux.
	self
		swap: first
		to: weapon
		in: build
		at: 0.
	self
		swap: weapon
		to: first
		in: build
		at: 1.
	self
		assert: (self
				swap: first
				to: weapon
				in: build
				at: 5.999) isEmpty.
	self
		swap: weapon
		to: first
		in: build
		at: 6.
	effects := self
			swap: first
			to: weapon
			in: build
			at: 11.
	self
		assert: (effects collect: #target) asArray
		equals: {weapon.
				first}.
	self
		assert: (effects collect: #kind) asArray
		equals: #(reloadHolsteredWeapon reloadWeapon).
	self
		assert: (self
				weapon: weapon
				stat: 'Rate of Fire'
				in: build)
		closeTo: 120.
	build
		receiveConfirmedEvent: (CGWeaponReloadEvent
				confirmedFrom: weapon
				roundsBeforeReload: 0
				at: 12).
	self
		assert: (self
				weapon: weapon
				stat: 'Rate of Fire'
				in: build)
		closeTo: 100.
	self
		swap: weapon
		to: first
		in: build
		at: 13.
	self
		swap: first
		to: weapon
		in: build
		at: 18.
	self
		assert: (self
				weapon: weapon
				stat: 'Weapon Damage'
				in: build)
		closeTo: 150.
	self
		swap: weapon
		to: first
		in: build
		at: 19.
	self
		assert: (self
				weapon: weapon
				stat: 'Weapon Damage'
				in: build)
		closeTo: 100
]

{ #category : 'tests' }
CGTGExoticPistolsTest >> testLibertyCapsDamageAndSpendsPreviousStacksOnAShieldRepair [
	| weapon shield build first empowered repair |
	weapon := self generate: 'Liberty'.
	shield := CGGadget new
			type: (catalog named: 'Shield' among: catalog itemTypes);
			cooldownDuration: 4;
			newInstance.
	build := CGGearSet
			equippedItems: {weapon.
					shield}
			confirmedAt: 0.
	first := self
			shotFrom: weapon
			facts: #()
			at: 1.
	build receiveConfirmedEvent: first.
	31
		timesRepeat: [ build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						target: #enemy
						facts: #()
						at: 1) ].
	self
		assert: (self
				weapon: weapon
				stat: 'Weapon Damage'
				in: build)
		closeTo: 160.
	self assert: (self shotDamage: first in: build) closeTo: 100.
	empowered := self
			shotFrom: weapon
			facts: #()
			at: 2.
	build receiveConfirmedEvent: empowered.
	repair := (build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					target: #enemy
					facts: {#hitZone -> #head.
							#shield -> shield}
					at: 2)) first.
	self assert: repair kind equals: #repairShieldHealthFraction.
	self assert: repair target identicalTo: shield.
	self assert: repair value closeTo: 0.9.
	self assert: (build receiveConfirmedEvent: (repair confirmedAt: 2)) isEmpty.
	self
		assert: (self
				weapon: weapon
				stat: 'Weapon Damage'
				in: build)
		closeTo: 100.
	self assert: (self shotDamage: empowered in: build) closeTo: 160.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						target: #enemy
						facts: {#headshot -> true}
						at: 3)) isEmpty.
	self
		assert: (self
				weapon: weapon
				stat: 'Weapon Damage'
				in: build)
		closeTo: 100
]

{ #category : 'tests' }
CGTGExoticPistolsTest >> testLibertyHeadshotConsumesStacksEvenWithoutAnEquippedShield [
	| weapon build |
	weapon := self generate: 'Liberty'.
	build := CGGearSet equippedItems: {weapon}.
	build
		receiveConfirmedEvent: (self
				hitFrom: weapon
				target: #enemy
				facts: #()
				at: 1).
	self
		assert: (self
				weapon: weapon
				stat: 'Weapon Damage'
				in: build)
		closeTo: 102.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						target: #enemy
						facts: {#headshot -> true}
						at: 2)) isEmpty.
	self
		assert: (self
				weapon: weapon
				stat: 'Weapon Damage'
				in: build)
		closeTo: 100
]

{ #category : 'tests' }
CGTGExoticPistolsTest >> testWhiplashRequestsTheHolsteredReloadOnceAndReloadsBothWeaponsOnDraw [
	| weapon first second primary secondary aux build effects holsteredReload shot |
	weapon := self generate: 'Whiplash'.
	first := self generate: 'Doctor Home'.
	second := self generate: 'Lullaby'.
	primary := CGEquipmentSlot primary.
	secondary := CGEquipmentSlot secondary.
	aux := CGEquipmentSlot auxiliary.
	build := CGGearSet
			equipmentSlots: {primary.
					secondary.
					aux}.
	build
		equip: first in: primary;
		equip: second in: secondary;
		equip: weapon in: aux.
	self
		swap: weapon
		to: first
		in: build
		at: 1.
	self assert: (build receiveConfirmedTimeTickAt: 5.999) isEmpty.
	holsteredReload := (build receiveConfirmedTimeTickAt: 6) first.
	self assert: holsteredReload kind equals: #reloadHolsteredWeapon.
	self assert: holsteredReload target identicalTo: weapon.
	self assert: (build receiveConfirmedTimeTickAt: 6.5) isEmpty.
	effects := self
			swap: first
			to: weapon
			in: build
			at: 7.
	self
		assert: (effects collect: #target) asArray
		equals: {first.
				second}.
	self assert: (effects allSatisfy: [ :effect | effect kind == #reloadWeapon ]).
	build
		receiveConfirmedEvent: (CGWeaponReloadEvent
				confirmedFrom: weapon
				at: 7
				facts: {#roundsBeforeReload -> 0.
						#magazineCapacity -> 6.
						#roundsAfterReload -> 6}
				cause: holsteredReload).
	self
		assert: (self
				weapon: weapon
				stat: 'Weapon Damage'
				in: build)
		closeTo: 150.
	self
		assert: (self
				weapon: weapon
				stat: 'Rate of Fire'
				in: build)
		closeTo: 120.
	shot := self
			shotFrom: weapon
			facts: #()
			at: 8.
	build receiveConfirmedEvent: shot.
	build
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: #weaponMagazineEnded
				source: weapon
				target: nil
				at: 8).
	self
		assert: (self
				weapon: weapon
				stat: 'Weapon Damage'
				in: build)
		closeTo: 100.
	self assert: (self shotDamage: shot in: build) closeTo: 150
]

{ #category : 'private' }
CGTGExoticPistolsTest >> weapon: aWeapon stat: aLabel in: aBuild [
	^ (aBuild
		calculateStat: (self stat: aLabel)
		base: 100
		context: (CGStatContext sourceItem: aWeapon recipient: #wearer)) value
]
