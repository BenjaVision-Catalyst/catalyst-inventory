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
CGTGExoticPistolsTest >> damageTakenBy: anEnemy layer: aLayer in: aBuild effects: effects [
	| context |
	context := CGStatContext sourceItem: nil recipient: anEnemy.
	context damageLayer: aLayer.
	^ (aBuild
		calculateStat: (self stat: 'Damage Taken')
		base: 100
		context: context
		applyingTimedEffects: effects) value
]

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
CGTGExoticPistolsTest >> shield [
	^ CGGadget new
		type: (catalog named: 'Shield' among: catalog itemTypes);
		cooldownDuration: 1;
		newInstance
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
CGTGExoticPistolsTest >> testMosquitoReactivationReplacesItsActiveArmorAmplifier [
	| weapon build combat outcome effects |
	weapon := self generate: 'Mosquito'.
	build := CGGearSet equippedItems: {weapon}.
	combat := CGTGMosquitoEncounter new.
	5
		timesRepeat: [ outcome := combat
					confirmHitFrom: weapon
					agent: #actor
					target: #enemy
					facts: #()
					at: 1
					in: build ].
	effects := OrderedCollection with: outcome effects second.
	5
		timesRepeat: [ outcome := combat
					confirmHitFrom: weapon
					agent: #actor
					target: #enemy
					facts: #()
					at: 2
					in: build ].
	effects add: outcome effects second.
	self
		assert: (self
				damageTakenBy: #enemy
				layer: #armor
				in: build
				effects: effects)
		closeTo: 125.
	build advanceConfirmedTimeTo: 6.
	self
		assert: (self
				damageTakenBy: #enemy
				layer: #armor
				in: build
				effects: effects)
		closeTo: 125.
	build advanceConfirmedTimeTo: 7.
	self
		assert: (self
				damageTakenBy: #enemy
				layer: #armor
				in: build
				effects: effects)
		closeTo: 100
]

{ #category : 'tests' }
CGTGExoticPistolsTest >> testMosquitoSharesStacksAndActivatesForThePlayerWhoLandsTheFifthHit [
	| aWeapon bWeapon first second combat outcome force timed |
	aWeapon := self generate: 'Mosquito'.
	bWeapon := self generate: 'Mosquito'.
	first := CGGearSet equippedItems: {aWeapon}.
	second := CGGearSet equippedItems: {bWeapon}.
	combat := CGTGMosquitoEncounter new.
	combat
		confirmHitFrom: aWeapon
		agent: #first
		target: #enemy
		facts: #()
		at: 0
		in: first.
	combat
		confirmHitFrom: bWeapon
		agent: #second
		target: #enemy
		facts: #()
		at: 1
		in: second.
	combat
		confirmHitFrom: bWeapon
		agent: #second
		target: #other
		facts: #()
		at: 2
		in: second.
	combat
		confirmHitFrom: aWeapon
		agent: #first
		target: #enemy
		facts: #()
		at: 3
		in: first.
	combat
		confirmHitFrom: bWeapon
		agent: #second
		target: #enemy
		facts: #()
		at: 4
		in: second.
	self assert: (combat stackCountOn: #enemy at: 5) equals: 3.
	outcome := combat
			confirmHitFrom: aWeapon
			agent: #first
			target: #enemy
			facts: #()
			at: 5
			in: first.
	self
		assert: (outcome effects collect: #kind) asArray
		equals: #(addMosquitoStack).
	outcome := combat
			confirmHitFrom: bWeapon
			agent: #second
			target: #enemy
			facts: #()
			at: 5
			in: second.
	self
		assert: (outcome effects collect: #kind) asArray
		equals: #(forceEnemyTarget grantTimedStatBonus).
	force := outcome effects first.
	self assert: force target identicalTo: #enemy.
	self assert: force value identicalTo: #second.
	self assert: force durationSeconds equals: 5.
	self assert: (second receiveConfirmedEvent: (force confirmedAt: 5)) isEmpty.
	self assert: (combat stackCountOn: #enemy at: 5) equals: 0.
	self assert: (combat stackCountOn: #other at: 5) equals: 0.
	first advanceConfirmedTimeTo: 5.
	timed := {outcome effects second}.
	self
		assert: (self
				damageTakenBy: #enemy
				layer: #armor
				in: first
				effects: timed)
		closeTo: 125.
	self
		assert: (self
				damageTakenBy: #enemy
				layer: #armorPlate
				in: first
				effects: timed)
		closeTo: 125.
	self
		assert: (self
				damageTakenBy: #enemy
				layer: #health
				in: first
				effects: timed)
		closeTo: 100.
	self
		assert: (self
				damageTakenBy: #other
				layer: #armor
				in: first
				effects: timed)
		closeTo: 100.
	first advanceConfirmedTimeTo: 10.
	self
		assert: (self
				damageTakenBy: #enemy
				layer: #armor
				in: first
				effects: timed)
		closeTo: 100
]

{ #category : 'tests' }
CGTGExoticPistolsTest >> testRegulusEmitsABlastWithNoEligibleSurvivors [
	| weapon build explosion |
	weapon := self generate: 'Regulus'.
	build := CGGearSet equippedItems: {weapon}.
	explosion := (build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					target: #alone
					facts: {#defeatedTarget -> true.
							#headshot -> true.
							#nearbyEnemies -> #()}
					at: 1)) first.
	self assert: explosion kind equals: #weaponExplosion.
	self assert: explosion eligibleEnemies isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (CGWeaponExplosionAppliedEvent
						confirmedFor: explosion
						hitting: #()
						at: 1)) isEmpty
]

{ #category : 'tests' }
CGTGExoticPistolsTest >> testRegulusLimitsBlastRecipientsAndBleedsOnlyConfirmedHits [
	| weapon build explosion confirmation effects |
	weapon := self generate: 'Regulus'.
	build := CGGearSet equippedItems: {weapon}.
	self
		assert: (build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						target: #enemy
						facts: {#defeatedTarget -> true.
								#hitZone -> #body}
						at: 1)) isEmpty.
	explosion := (build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					target: #enemy
					facts: {#defeatedTarget -> true.
							#hitZone -> #head.
							#nearbyEnemies
								-> {#enemy -> 0.
										#near -> 2.
										#boundary -> 5.
										#far -> 5.01}}
					at: 2)) first.
	self assert: explosion kind equals: #weaponExplosion.
	self assert: explosion target identicalTo: #enemy.
	self assert: explosion eligibleEnemies equals: #(near boundary).
	self assert: explosion value radiusMetres equals: 5.
	self assert: (explosion value damageForWeaponDamage: 100) equals: 400.
	self
		should: [ build
				receiveConfirmedEvent: (CGWeaponExplosionAppliedEvent
						confirmedFor: explosion
						hitting: #(#far)
						at: 2) ]
		raise: Error.
	confirmation := CGWeaponExplosionAppliedEvent
			confirmedFor: explosion
			hitting: #(#boundary)
			at: 2.
	effects := build receiveConfirmedEvent: confirmation.
	self assert: effects size equals: 1.
	self assert: effects first kind equals: #applyStatus.
	self assert: effects first target identicalTo: #boundary.
	self assert: effects first value equals: #bleed.
	self assert: effects first durationSeconds isNil.
	self assert: effects first event cause identicalTo: explosion.
	self
		assert: (build
				receiveConfirmedEvent: (CGStatusAppliedEvent
						confirmed: #bleed
						from: #wearer
						target: #boundary
						at: 3
						cause: effects first)) isEmpty
]

{ #category : 'tests' }
CGTGExoticPistolsTest >> testTempestUsesItsFireModeAndRefreshesAfterTheWearersShieldBreaks [
	| weapon shield foreign build other shot |
	weapon := self generate: 'Tempest'.
	other := self generate: 'Whiplash'.
	shield := self shield.
	foreign := self shield.
	build := CGGearSet
			equippedItems: {weapon.
					other.
					shield}
			confirmedAt: 0.
	self assert: weapon item fireMode equals: #fullyAutomatic.
	self
		assert: (build receiveConfirmedEvent: (CGGadgetBrokenEvent confirmedFor: foreign at: 1))
				isEmpty.
	shot := self
			shotFrom: weapon
			facts: #()
			at: 1.
	build receiveConfirmedEvent: shot.
	self assert: (self shotDamage: shot in: build) closeTo: 100.
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: shield
				at: 1
				nearby: nil).
	self
		assert: (build receiveConfirmedEvent: (CGGadgetBrokenEvent confirmedFor: shield at: 2))
				first value
		equals: 22.
	self deny: (build isGadgetDeployed: shield).
	shot := self
			shotFrom: weapon
			facts: #()
			at: 2.
	build receiveConfirmedEvent: shot.
	self assert: (self shotDamage: shot in: build) closeTo: 125.
	shot := self
			shotFrom: other
			facts: #()
			at: 3.
	build receiveConfirmedEvent: shot.
	self assert: (self shotDamage: shot in: build) closeTo: 100.
	build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: shield
				at: 10
				nearby: nil).
	self
		assert: (build receiveConfirmedEvent: (CGGadgetBrokenEvent confirmedFor: shield at: 11))
				first value
		equals: 31.
	shot := self
			shotFrom: weapon
			facts: #()
			at: 30.999.
	build receiveConfirmedEvent: shot.
	self assert: (self shotDamage: shot in: build) closeTo: 125.
	shot := self
			shotFrom: weapon
			facts: #()
			at: 31.
	build receiveConfirmedEvent: shot.
	self assert: (self shotDamage: shot in: build) closeTo: 100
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
