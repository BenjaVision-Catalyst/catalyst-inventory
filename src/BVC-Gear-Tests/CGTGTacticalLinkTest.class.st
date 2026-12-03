Class {
	#name : 'CGTGTacticalLinkTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests-ThatGame',
	#package : 'BVC-Gear-Tests',
	#tag : 'ThatGame'
}

{ #category : 'fixtures' }
CGTGTacticalLinkTest >> buildFor: specializationLabel perk: perkLabel in: catalog [
	| specialization build |
	specialization := catalog
			named: specializationLabel
			among: catalog specializations.
	build := CGGearSet equippedItems: #().
	build
		selectSpecialization: specialization
		perks: {specialization perkNamed: perkLabel}
		confirmedAt: 0.
	^ build
]

{ #category : 'fixtures' }
CGTGTacticalLinkTest >> observedAt: aTime attackerDistance: attackerDistance wearerDistance: wearerDistance status: affected outOfCover: uncovered [
	^ (CGTacticalLinkEvent
		confirmedFrom: #ally
		to: #enemy
		wearer: #owner
		at: aTime)
		withTargetDistanceFromAttacker: attackerDistance fromWearer: wearerDistance;
		withTargetStatusAffected: affected outOfCover: uncovered;
		yourself
]

{ #category : 'fixtures' }
CGTGTacticalLinkTest >> resultFor: rule base: aBase context: context in: build effects: effects at: aTime [
	^ (build
		calculateStat: rule
		base: aBase
		context: context
		applyingShotEffects: #()
		applyingTimedEffects: effects
		at: aTime) value
]

{ #category : 'tests' }
CGTGTacticalLinkTest >> testAllFourLinksApplyOnlyToTheConfirmedPartyMemberTargetAndAction [
	| catalog weapon recipient context |
	catalog := ThatGameCatalog buildCatalog.
	weapon := (catalog named: 'Police M4' among: catalog items)
			newInstanceAtLevel: 100
			tier: CGItemTier highEnd
			using: (Random seed: 199)
			requests: #().
	recipient := CGGearSet equippedItems: {weapon} confirmedAt: 0.
	context := CGWeaponStatContext sourceItem: weapon recipient: #ally.
	#(#('Sharpshooter' 'Sharpshooter Tactical Link' 'Headshot Damage' flat 0.10) #('Survivalist' 'Survivalist Tactical Link' 'Weapon Damage' amplifier 1.10) #('Demolitionist' 'Demolitionist Tactical Link' 'Weapon Damage' amplifier 1.05) #('Firewall' 'Firewall Tactical Link' 'Weapon Damage' amplifier 1.10))
		do: [ :row | 
			| supplier stat event effects value baseline expected |
			supplier := self
					buildFor: row first
					perk: row second
					in: catalog.
			stat := catalog
					statRuleFor: (catalog named: row third among: catalog attributes).
			event := self
					observedAt: 1
					attackerDistance: 4
					wearerDistance: 8
					status: true
					outOfCover: true.
			effects := supplier receiveConfirmedEvent: event.
			self assert: effects size equals: 1.
			self assert: effects first target identicalTo: #ally.
			self assert: effects first event identicalTo: event.
			context damageTarget: #enemy.
			baseline := self
					resultFor: stat
					base: 100
					context: context
					in: recipient
					effects: #()
					at: 1.
			value := self
					resultFor: stat
					base: 100
					context: context
					in: recipient
					effects: {effects first.
							effects first}
					at: 1.
			expected := row fourth == #flat
					ifTrue: [ baseline + row fifth ]
					ifFalse: [ baseline * row fifth ].
			self assert: value closeTo: expected.
			self
				assert: (self
						resultFor: stat
						base: 100
						context: context
						in: recipient
						effects: effects
						at: 2)
				closeTo: baseline.
			context damageTarget: #anotherEnemy.
			self
				assert: (self
						resultFor: stat
						base: 100
						context: context
						in: recipient
						effects: effects
						at: 1)
				closeTo: baseline ]
]

{ #category : 'tests' }
CGTGTacticalLinkTest >> testTacticalLinksRequireTheirOwnConfirmedConditionAndExcludeTheWearer [
	| catalog |
	catalog := ThatGameCatalog buildCatalog.
	#(#('Sharpshooter' 'Sharpshooter Tactical Link') #('Survivalist' 'Survivalist Tactical Link') #('Demolitionist' 'Demolitionist Tactical Link') #('Firewall' 'Firewall Tactical Link'))
		do: [ :row | 
			| build |
			build := self
					buildFor: row first
					perk: row second
					in: catalog.
			self
				assertEmpty: (build
						receiveConfirmedEvent: (self
								observedAt: 1
								attackerDistance: 12
								wearerDistance: 11
								status: false
								outOfCover: false)) ].
	self
		should: [ CGTacticalLinkEvent
				confirmedFrom: #owner
				to: #enemy
				wearer: #owner
				at: 1 ]
		raise: Error
]

{ #category : 'tests' }
CGTGTacticalLinkTest >> testTheServerRecordsTheCausalTacticalLinkApplication [
	| catalog build event issued confirmation |
	catalog := ThatGameCatalog buildCatalog.
	build := self
			buildFor: 'Firewall'
			perk: 'Firewall Tactical Link'
			in: catalog.
	event := self
			observedAt: 1
			attackerDistance: 12
			wearerDistance: 10
			status: false
			outOfCover: false.
	issued := (build receiveConfirmedEvent: event) first.
	confirmation := CGGameplayEvent
			confirmed: #tacticalLinkApplied
			source: #ally
			target: #ally
			at: 1
			cause: issued.
	self assertEmpty: (build receiveConfirmedEvent: confirmation).
	self assert: build gameplayOutcomes last event cause identicalTo: issued
]
