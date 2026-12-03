Class {
	#name : 'CGTGExoticShotgunsTest',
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
CGTGExoticShotgunsTest >> generate: aLabel [
	| item |
	item := catalog named: aLabel among: catalog items.
	^ release
		generateItem: item
		atLevel: 40
		tier: CGItemTier exotic
		using: (Random seed: 44)
		requests: {CGAttributeRollRequest
					slot: item attributeLayout majorSlots first
					minimum: 0
					maximum: 0}
]

{ #category : 'running' }
CGTGExoticShotgunsTest >> setUp [
	super setUp.
	catalog := ThatGameCatalog buildCatalog.
	release := CGCatalogServer new publish: catalog
]

{ #category : 'private' }
CGTGExoticShotgunsTest >> shotFrom: aWeapon target: anEnemy pellets: aCount at: aTime [
	^ self
		shotFrom: aWeapon
		target: anEnemy
		pellets: aCount
		stacks: 1
		at: aTime
]

{ #category : 'private' }
CGTGExoticShotgunsTest >> shotFrom: aWeapon target: anEnemy pellets: aCount stacks: stacks at: aTime [
	^ CGWeaponShotEvent
		confirmedFrom: aWeapon
		target: anEnemy
		hit: aCount > 0
		inCover: false
		at: aTime
		facts: {#targetIsEnemy -> true.
				#pelletsOnTarget -> aCount.
				#pelletsFired -> 8.
				#venomStacks -> stacks}
]

{ #category : 'private' }
CGTGExoticShotgunsTest >> stat: aLabel [
	^ catalog statRuleFor: (catalog named: aLabel among: catalog attributes)
]

{ #category : 'private' }
CGTGExoticShotgunsTest >> targetStat: aLabel of: anEnemy in: aBuild effects: someEffects [
	^ (aBuild
		calculateStat: (self stat: aLabel)
		base: 100
		context: (CGStatContext sourceItem: nil recipient: anEnemy)
		applyingTimedEffects: someEffects) value
]

{ #category : 'tests' }
CGTGExoticShotgunsTest >> testCapitulateReplacesThePelletPenaltyPerTargetAndExpiresExactly [
	| weapon other build effects |
	weapon := self generate: 'Overlord'.
	other := self generate: 'Lullaby'.
	build := CGGearSet
			equippedItems: {weapon.
					other}.
	effects := OrderedCollection new.
	effects
		addAll: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						target: #first
						pellets: 5
						at: 1)).
	self
		assert: (self
				targetStat: 'Movement Speed'
				of: #first
				in: build
				effects: effects)
		closeTo: 80.
	effects
		addAll: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						target: #second
						pellets: 4
						at: 2)).
	self
		assert: (self
				targetStat: 'Movement Speed'
				of: #second
				in: build
				effects: effects)
		closeTo: 84.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						target: #first
						pellets: 0
						at: 3)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: other
						target: #first
						pellets: 8
						at: 3)) isEmpty.
	effects
		addAll: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						target: #first
						pellets: 2
						at: 3)).
	self
		assert: (self
				targetStat: 'Movement Speed'
				of: #first
				in: build
				effects: effects)
		closeTo: 92.
	self
		assert: (self
				targetStat: 'Movement Speed'
				of: #second
				in: build
				effects: effects)
		closeTo: 84.
	build advanceConfirmedTimeTo: 7.
	self
		assert: (self
				targetStat: 'Movement Speed'
				of: #second
				in: build
				effects: effects)
		closeTo: 100.
	self
		assert: (self
				targetStat: 'Movement Speed'
				of: #first
				in: build
				effects: effects)
		closeTo: 92.
	build advanceConfirmedTimeTo: 8.
	self
		assert: (self
				targetStat: 'Movement Speed'
				of: #first
				in: build
				effects: effects)
		closeTo: 100
]

{ #category : 'tests' }
CGTGExoticShotgunsTest >> testSandmanSharesTheTalentAndKeepsCooldownPerCarriedWeapon [
	| lullaby dreams other build hit defeat applied |
	lullaby := self generate: 'Lullaby'.
	dreams := self generate: 'Sweet Dreams'.
	other := self generate: 'Overlord'.
	self assert: lullaby talents first identicalTo: dreams talents first.
	build := CGGearSet
			equippedItems: {lullaby.
					dreams.
					other}.
	self
		assert: (build
				receiveConfirmedEvent: (CGWeaponMeleeHitEvent
						confirmedFrom: lullaby
						target: #elite
						elite: true
						at: 1)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (CGWeaponMeleeHitEvent
						confirmedFrom: other
						target: #enemy
						elite: false
						at: 1)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: lullaby
						target: #enemy
						pellets: 1
						at: 1)) isEmpty.
	hit := CGWeaponMeleeHitEvent
			confirmedFrom: lullaby
			target: #enemy
			elite: false
			at: 2.
	defeat := (build receiveConfirmedEvent: hit) first.
	self assert: defeat kind equals: #defeatEnemy.
	self assert: defeat target identicalTo: #enemy.
	self assert: defeat event identicalTo: hit.
	applied := CGEnemyDefeatEvent
			confirmed: #enemy
			at: 2
			nearby: nil
			cause: defeat.
	self assert: (build receiveConfirmedEvent: applied) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (CGWeaponMeleeHitEvent
						confirmedFrom: dreams
						target: #otherEnemy
						elite: false
						at: 5)) size
		equals: 1.
	self
		assert: (build
				receiveConfirmedEvent: (CGWeaponMeleeHitEvent
						confirmedFrom: lullaby
						target: #newEnemy
						elite: false
						at: 16.999)) isEmpty.
	self
		assert: (build
				receiveConfirmedEvent: (CGWeaponMeleeHitEvent
						confirmedFrom: lullaby
						target: #newEnemy
						elite: false
						at: 17)) size
		equals: 1
]

{ #category : 'tests' }
CGTGExoticShotgunsTest >> testScorpioCrossesTheEditorThresholdsAndRefreshesDamageTakenAtNine [
	| weapon build first effects timed |
	weapon := self generate: 'Scorpio'.
	build := CGGearSet equippedItems: {weapon}.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						target: #enemy
						pellets: 4
						at: 1)) isEmpty.
	first := (build
			receiveConfirmedEvent: (self
					shotFrom: weapon
					target: #enemy
					pellets: 4
					at: 2)) first.
	self assert: first kind equals: #applyStatus.
	self assert: first value equals: #poison.
	self assert: first pelletHitFraction equals: 1 / 2.
	self assert: (first durationForBase: 12) equals: 6.
	self
		assert: (build
				receiveConfirmedEvent: (CGStatusAppliedEvent
						confirmed: #poison
						from: #wearer
						target: #enemy
						at: 2
						cause: first)) isEmpty.
	#(3 5 7)
		do: [ :index | 
			self
				assert: (build
						receiveConfirmedEvent: (self
								shotFrom: weapon
								target: #enemy
								pellets: 5
								at: index)) isEmpty.
			effects := build
					receiveConfirmedEvent: (self
							shotFrom: weapon
							target: #enemy
							pellets: 5
							at: index + 1).
			index < 7
				ifTrue: [ self assert: effects size equals: 1.
					self
						assert: effects first value
						equals: (index = 3 ifTrue: [ #disorient ] ifFalse: [ #shock ]) ] ].
	timed := OrderedCollection newFrom: build recordedGameplayOutcomes last effects.
	self assert: timed size equals: 1.
	self assert: timed first expiresAt equals: 18.
	self
		assert: (self
				targetStat: 'Damage Taken'
				of: #enemy
				in: build
				effects: timed)
		closeTo: 120.
	self
		assert: (self
				targetStat: 'Damage Taken'
				of: #unmarked
				in: build
				effects: timed)
		closeTo: 100.
	timed
		addAll: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						target: #enemy
						pellets: 8
						at: 9)).
	self assert: timed size equals: 2.
	self assert: timed last expiresAt equals: 19.
	self
		assert: (self
				targetStat: 'Damage Taken'
				of: #enemy
				in: build
				effects: timed)
		closeTo: 120.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						target: #enemy
						pellets: 8
						at: 10)) isEmpty.
	build advanceConfirmedTimeTo: 18.
	self
		assert: (self
				targetStat: 'Damage Taken'
				of: #enemy
				in: build
				effects: timed)
		closeTo: 120.
	build advanceConfirmedTimeTo: 19.
	self
		assert: (self
				targetStat: 'Damage Taken'
				of: #enemy
				in: build
				effects: timed)
		closeTo: 100
]

{ #category : 'tests' }
CGTGExoticShotgunsTest >> testScorpioKeepsVenomExpiriesIndependentForEachTarget [
	| weapon build effects |
	weapon := self generate: 'Scorpio'.
	build := CGGearSet equippedItems: {weapon}.
	effects := build
			receiveConfirmedEvent: (self
					shotFrom: weapon
					target: #one
					pellets: 8
					stacks: 6
					at: 1).
	self
		assert: (effects collect: #value) asArray
		equals: #(poison disorient shock).
	effects := build
			receiveConfirmedEvent: (self
					shotFrom: weapon
					target: #one
					pellets: 8
					stacks: 3
					at: 2).
	self assert: effects first kind equals: #grantTimedStatBonus.
	effects := build
			receiveConfirmedEvent: (self
					shotFrom: weapon
					target: #two
					pellets: 2
					stacks: 2
					at: 3).
	self assert: (effects collect: #value) asArray equals: #(poison).
	self assert: effects first pelletHitFraction equals: 1 / 4.
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						target: #one
						pellets: 8
						at: 10)) isEmpty.
	effects := build
			receiveConfirmedEvent: (self
					shotFrom: weapon
					target: #one
					pellets: 8
					at: 11).
	self assert: (effects collect: #value) asArray equals: #(disorient).
	self
		assert: (build
				receiveConfirmedEvent: (self
						shotFrom: weapon
						target: #two
						pellets: 2
						at: 12)) isEmpty
]

{ #category : 'tests' }
CGTGExoticShotgunsTest >> testTheSheriffKeepsItsBaseDamageAndBypassesFalloff [
	| sheriff ordinary build context shot damage fixed |
	sheriff := self generate: 'The Sheriff'.
	ordinary := self generate: 'Lullaby'.
	self assert: sheriff talents isEmpty.
	self assert: sheriff item sockets isEmpty.
	self deny: sheriff item hasDamageFalloff.
	self assert: ordinary item hasDamageFalloff.
	fixed := sheriff fixedAttributes
			collect: [ :entry | entry attribute label -> entry magnitude ]
			as: Dictionary.
	self assert: (fixed at: 'Intrinsic Weapon Damage Bonus') closeTo: 0.35.
	self assert: (fixed at: 'Intrinsic Accuracy Bonus') equals: 1.
	self assert: (fixed at: 'Weapon Damage') equals: 526412.
	build := CGGearSet equippedItems: {sheriff}.
	shot := self
			shotFrom: sheriff
			target: #enemy
			pellets: 2
			at: 2.
	self assert: (build receiveConfirmedEvent: shot) isEmpty.
	context := CGWeaponStatContext sourceItem: sheriff recipient: #wearer.
	context distanceMetres: 150.
	damage := (build
			calculateStat: (self stat: 'Weapon Damage')
			base: (fixed at: 'Weapon Damage')
			context: context
			forShot: shot) value.
	self assert: damage equals: 526412.
	self assert: (sheriff item damage: damage afterFalloff: 0.25) equals: 526412.
	self assert: (ordinary item damage: damage afterFalloff: 0.25) equals: 131603
]
