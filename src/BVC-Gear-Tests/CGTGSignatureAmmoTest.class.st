Class {
	#name : 'CGTGSignatureAmmoTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests-ThatGame',
	#package : 'BVC-Gear-Tests',
	#tag : 'ThatGame'
}

{ #category : 'fixtures' }
CGTGSignatureAmmoTest >> buildFor: aName selecting: perkNames in: catalog [
	| build specialization |
	specialization := catalog named: aName among: catalog specializations.
	build := CGGearSet equippedItems: #().
	build
		selectSpecialization: specialization
		perks: (perkNames collect: [ :name | specialization perkNamed: name ])
		confirmedAt: 0.
	^ build
]

{ #category : 'fixtures' }
CGTGSignatureAmmoTest >> defeat: target from: weapon at: time facts: extra [
	^ CGEnemyDefeatEvent
		confirmed: target
		at: time
		nearby: nil
		facts: {#attacker -> #owner.
				#wearerDefeat -> true.
				#defeatingItem -> weapon.
				#partyMembers -> #(owner ally ally)} , extra
		cause: nil
]

{ #category : 'fixtures' }
CGTGSignatureAmmoTest >> grantsFrom: anEvent in: aBuild [
	^ (aBuild receiveConfirmedEvent: anEvent)
		select: [ :effect | effect kind == #grantSignatureAmmoPoints ]
]

{ #category : 'fixtures' }
CGTGSignatureAmmoTest >> instance: aDefinition [
	^ aDefinition
		newInstanceAtLevel: 100
		tier: CGItemTier highEnd
		using: (Random seed: 173)
		requests: #()
]

{ #category : 'tests' }
CGTGSignatureAmmoTest >> testDemolitionistUsesEachExplosiveDefeatForOwnerAndOneMultikillForParty [
	| catalog grenade build attack facts first second |
	catalog := ThatGameCatalog buildCatalog.
	grenade := self
			instance: (catalog named: 'Fragmentation Grenade' among: catalog items).
	build := self
			buildFor: 'Demolitionist'
			selecting: #('40mm Ammo Acquisition' 'Group Signature Ammo Supply')
			in: catalog.
	attack := Object new.
	facts := {#explosive -> true.
			#attackSequence -> attack}.
	first := self
			grantsFrom: (self
					defeat: #enemyA
					from: grenade
					at: 1
					facts: facts)
			in: build.
	second := self
			grantsFrom: (self
					defeat: #enemyB
					from: grenade
					at: 1
					facts: facts)
			in: build.
	self
		assert: (first collect: [ :each | each target -> each value ]) asArray
		equals: {#owner -> 3}.
	self
		assert: (second collect: [ :each | each target -> each value ]) asSet
		equals: {#owner -> 3.
				#ally -> 2} asSet
]

{ #category : 'tests' }
CGTGSignatureAmmoTest >> testGunnerEmitsACombinedAwardOnTheSecondDistinctDefeatInOneTriggerSequence [
	| catalog weapon build burst facts grants |
	catalog := ThatGameCatalog buildCatalog.
	weapon := self instance: (catalog named: 'Police M4' among: catalog items).
	build := self
			buildFor: 'Gunner'
			selecting: #('7.62 Minigun Ammo Acquisition' 'Group Signature Ammo Acquisition')
			in: catalog.
	burst := Object new.
	facts := {#attackSequence -> burst}.
	self
		assertEmpty: (self
				grantsFrom: (self
						defeat: #enemyA
						from: weapon
						at: 1
						facts: facts)
				in: build).
	self
		assertEmpty: (self
				grantsFrom: (self
						defeat: #enemyA
						from: weapon
						at: 2
						facts: facts)
				in: build).
	grants := self
			grantsFrom: (self
					defeat: #enemyB
					from: weapon
					at: 3
					facts: facts)
			in: build.
	self
		assert: (grants collect: [ :each | each target -> each value ]) asSet
		equals: {#owner -> 3.
				#ally -> 1} asSet.
	self
		assertEmpty: (self
				grantsFrom: (self
						defeat: #enemyC
						from: weapon
						at: 4
						facts: facts)
				in: build).
	self
		assertEmpty: (self
				grantsFrom: (self
						defeat: #enemyD
						from: weapon
						at: 5
						facts: {#attackSequence -> Object new})
				in: build)
]

{ #category : 'tests' }
CGTGSignatureAmmoTest >> testHeadshotStatusDeviceAndRangeAccrualsForOwnerAndParty [
	| catalog weapon |
	catalog := ThatGameCatalog buildCatalog.
	weapon := self instance: (catalog named: 'Police M4' among: catalog items).
	#(#('Sharpshooter' '.50 Caliber Ammo Acquisition' 'Group Signature Ammo Supply' headshot true 2 1) #('Survivalist' 'Explosive Bolt Acquisition' 'Group Signature Ammo Supply' targetStatusAffected true 3 3) #('Technician' 'Micro-Missile Ammo Acquisition' 'Group Signature Ammo Acquisition' targetKind robotics 3 1) #('Firewall' 'Firewall Ammo Acquisition' 'Group Signature Ammo Acquisition' distanceMetres 10 3 1))
		do: [ :row | 
			| build event grants |
			build := self
					buildFor: row first
					selecting: {row second.
							row third}
					in: catalog.
			event := self
					defeat: #enemy
					from: weapon
					at: 1
					facts: {(row at: 4) -> (row at: 5)}.
			grants := self grantsFrom: event in: build.
			self
				assert: (grants collect: [ :each | each target -> each value ]) asSet
				equals: {#owner -> (row at: 6).
						#ally -> (row at: 7)} asSet.
			self assert: (grants allSatisfy: [ :each | each event == event ]) ]
]

{ #category : 'tests' }
CGTGSignatureAmmoTest >> testSignatureSourcesAndPvpAreExcludedAndConfirmationPreservesTheGrant [
	| catalog signature weapon build grants confirmation |
	catalog := ThatGameCatalog buildCatalog.
	signature := self
			instance: (catalog named: 'TAC-50 C Rifle' among: catalog items).
	weapon := self instance: (catalog named: 'Police M4' among: catalog items).
	build := self
			buildFor: 'Sharpshooter'
			selecting: #('.50 Caliber Ammo Acquisition')
			in: catalog.
	self
		assertEmpty: (self
				grantsFrom: (self
						defeat: #enemy1
						from: signature
						at: 1
						facts: {#headshot -> true})
				in: build).
	self
		assertEmpty: (self
				grantsFrom: (self
						defeat: #enemy2
						from: weapon
						at: 2
						facts: {#headshot -> true.
								#combatMode -> #pvp})
				in: build).
	grants := self
			grantsFrom: (self
					defeat: #enemy3
					from: weapon
					at: 3
					facts: {#headshot -> true.
							#combatMode -> #pve})
			in: build.
	self assert: grants size equals: 1.
	confirmation := CGSignatureAmmoPointsEvent
			confirmed: 2
			for: #owner
			at: 3
			cause: grants first.
	self assertEmpty: (build receiveConfirmedEvent: confirmation).
	self assert: confirmation cause identicalTo: grants first.
	self assert: confirmation points equals: 2
]
