"
Exercises confirmed status applications and grenade marks using catalog talents.
"
Class {
	#name : 'CGTGStatusApplicationTalentsTest',
	#superclass : 'TestCase',
	#instVars : [
		'catalog',
		'release'
	],
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGStatusApplicationTalentsTest >> hitFrom: aWeapon headshot: isHeadshot defeat: isDefeat at: aTime [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: #enemy
		at: aTime
		facts: {#headshot -> isHeadshot.
				#defeatedTarget -> isDefeat}
]

{ #category : 'running' }
CGTGStatusApplicationTalentsTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	#('Perfect Perpetuation' 'Perfect Sledgehammer')
		do: [ :label | 
			| talent |
			talent := catalog named: label among: catalog talents.
			catalog
				define: CGWeapon
				named: 'Test ' , label
				configure: [ :item | 
					item
						type: (catalog named: 'Rifle' among: catalog itemTypes);
						talentSlots: {CGTalentSlot fixed: talent} ] ].
	release := CGCatalogServer new publish: catalog
]

{ #category : 'support' }
CGTGStatusApplicationTalentsTest >> statusAt: aTime [
	^ CGStatusAppliedEvent
		confirmed: #burn
		from: #ownerGadget
		target: #enemy
		at: aTime
]

{ #category : 'tests' }
CGTGStatusApplicationTalentsTest >> testNewerGrenadeMarksReplaceOlderMarksAcrossBuilds [
	| standard perfect standardBuild perfectBuild older newer mark |
	standard := self weaponNamed: 'ACR SS' withTalent: 'Sledgehammer'.
	perfect := self
			weaponNamed: 'Test Perfect Sledgehammer'
			withTalent: 'Perfect Sledgehammer'.
	standardBuild := CGGearSet equippedItems: {standard}.
	perfectBuild := CGGearSet equippedItems: {perfect}.
	older := (standardBuild
			receiveConfirmedEvent: (CGGrenadeDamageEvent
					confirmed: 5
					to: #enemy
					from: standard
					at: 2)) first.
	newer := (perfectBuild
			receiveConfirmedEvent: (CGGrenadeDamageEvent
					confirmed: 5
					to: #enemy
					from: perfect
					at: 4)) first.
	mark := CGTGSledgehammerMark
			activeOn: #enemy
			at: 5
			fromEffects: {newer.
					older}.
	self assert: mark identicalTo: newer value.
	self
		assert: (mark
				damageMultiplierOn: #enemy
				layer: #armor
				at: 5)
		closeTo: 1.40.
	self assert: (mark movementSpeedMultiplierOn: #enemy at: 5) closeTo: 0.90.
	self
		assert: (CGTGSledgehammerMark
				activeOn: #enemy
				at: 14
				fromEffects: {older.
						newer}) isNil
]

{ #category : 'tests' }
CGTGStatusApplicationTalentsTest >> testPerpetuationOnlyBoostsTheNextStatusAndRespectsBothCooldowns [
	{{'ACR SS'.
			'Perpetuation'.
			20}.
		{'Test Perfect Perpetuation'.
			'Perfect Perpetuation'.
			16}}
		do: [ :profile | 
			| weapon build status effect readyAt |
			weapon := self weaponNamed: profile first withTalent: profile second.
			build := CGGearSet equippedItems: {weapon}.
			build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						headshot: false
						defeat: false
						at: 1).
			self assert: (build receiveConfirmedEvent: (self statusAt: 2)) isEmpty.
			build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						headshot: true
						defeat: false
						at: 3).
			build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						headshot: true
						defeat: false
						at: 4).
			status := self statusAt: 5.
			effect := (build receiveConfirmedEvent: status) first.
			self assert: effect kind equals: #modifyStatusApplication.
			self assert: effect value equals: 1.75.
			self assert: effect target identicalTo: #enemy.
			self assert: effect event identicalTo: status.
			self assert: effect origin identicalTo: weapon.
			self assert: (build receiveConfirmedEvent: status) isEmpty.
			self assert: (build receiveConfirmedEvent: (self statusAt: 6)) isEmpty.
			readyAt := 3 + profile third.
			build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						headshot: true
						defeat: false
						at: readyAt - 1).
			self
				assert: (build receiveConfirmedEvent: (self statusAt: readyAt - 1)) isEmpty.
			build
				receiveConfirmedEvent: (self
						hitFrom: weapon
						headshot: true
						defeat: false
						at: readyAt).
			self
				assert: (build receiveConfirmedEvent: (self statusAt: readyAt + 1)) first value
				equals: 1.75 ]
]

{ #category : 'tests' }
CGTGStatusApplicationTalentsTest >> testPerpetuationPreservesAnIssuedStatusCause [
	| perpetuation eyeless build issued status effect |
	perpetuation := self weaponNamed: 'ACR SS' withTalent: 'Perpetuation'.
	eyeless := self weaponNamed: 'ACR SS' withTalent: 'Eyeless'.
	build := CGGearSet
			equippedItems: {perpetuation.
					eyeless}.
	1
		to: 4
		do: [ :time | 
			build
				receiveConfirmedEvent: (self
						hitFrom: eyeless
						headshot: false
						defeat: true
						at: time) ].
	build
		receiveConfirmedEvent: (self
				hitFrom: perpetuation
				headshot: true
				defeat: false
				at: 5).
	issued := (build
			receiveConfirmedEvent: (self
					hitFrom: eyeless
					headshot: false
					defeat: false
					at: 6)) first.
	self
		should: [ build
				receiveConfirmedEvent: (CGStatusAppliedEvent
						confirmed: #blind
						from: eyeless
						target: #wrongEnemy
						at: 7
						cause: issued) ]
		raise: Error.
	status := CGStatusAppliedEvent
			confirmed: #blind
			from: eyeless
			target: #enemy
			at: 7
			cause: issued.
	effect := (build receiveConfirmedEvent: status) first.
	self assert: effect event cause identicalTo: issued.
	self assert: effect value equals: 1.75.
	self
		should: [ build receiveConfirmedEvent: (issued confirmedAt: 8) ]
		raise: Error
]

{ #category : 'tests' }
CGTGStatusApplicationTalentsTest >> testSledgehammerMarksArmourAndMovementForTenSeconds [
	| weapon other build grenade effect mark |
	weapon := self weaponNamed: 'ACR SS' withTalent: 'Sledgehammer'.
	other := self weaponNamed: 'ACR SS' withTalent: 'Optimist'.
	build := CGGearSet
			equippedItems: {weapon.
					other}.
	self
		should: [ CGGrenadeDamageEvent
				confirmed: 0
				to: #enemy
				from: weapon
				at: 1 ]
		raise: Error.
	self
		assert: (build
				receiveConfirmedEvent: (CGGrenadeDamageEvent
						confirmed: 5
						to: #enemy
						from: other
						at: 1)) isEmpty.
	grenade := CGGrenadeDamageEvent
			confirmed: 5
			to: #enemy
			from: weapon
			at: 2.
	effect := (build receiveConfirmedEvent: grenade) first.
	self assert: effect kind equals: #markWithSledgehammer.
	self assert: effect event identicalTo: grenade.
	mark := effect value.
	self assert: mark expiresAt equals: 12.
	self
		assert: (mark
				damageMultiplierOn: #enemy
				layer: #armor
				at: 2)
		closeTo: 1.15.
	self
		assert: (mark
				damageMultiplierOn: #enemy
				layer: #armorPlating
				at: 11)
		closeTo: 1.15.
	self
		assert: (mark
				damageMultiplierOn: #enemy
				layer: #health
				at: 3)
		equals: 1.
	self
		assert: (mark
				damageMultiplierOn: #otherEnemy
				layer: #armor
				at: 3)
		equals: 1.
	self assert: (mark movementSpeedMultiplierOn: #enemy at: 11) closeTo: 0.80.
	self
		assert: (mark
				damageMultiplierOn: #enemy
				layer: #armor
				at: 12)
		equals: 1.
	self assert: (mark movementSpeedMultiplierOn: #enemy at: 12) equals: 1
]

{ #category : 'support' }
CGTGStatusApplicationTalentsTest >> weaponNamed: aLabel withTalent: talentLabel [
	| definition talent |
	definition := catalog named: aLabel among: catalog items.
	talent := catalog named: talentLabel among: catalog talents.
	^ release
		generateItem: definition
		atLevel: 40
		tier: CGItemTier highEnd
		using: (Random seed: 19)
		requests: {CGTalentSelectionRequest
					slot: definition talentSlots first
					talent: talent}
]
