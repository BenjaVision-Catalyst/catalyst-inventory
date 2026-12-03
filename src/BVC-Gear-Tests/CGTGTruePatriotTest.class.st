Class {
	#name : 'CGTGTruePatriotTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'support' }
CGTGTruePatriotTest >> damageFor: label from: actor to: enemy effects: effects at: time mode: mode in: build catalog: catalog [
	| attribute context |
	attribute := catalog named: label among: catalog attributes.
	context := CGStatContext sourceItem: nil recipient: actor.
	context
		damageTarget: enemy;
		combatMode: mode.
	^ (build
		calculateStat: (catalog statRuleFor: attribute)
		base: 100
		context: context
		applyingShotEffects: #()
		applyingTimedEffects: effects
		at: time) value
]

{ #category : 'support' }
CGTGTruePatriotTest >> hitFrom: aWeapon on: enemy attacker: actor at: time mode: mode [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: enemy
		at: time
		facts: {#combatMode -> mode.
				#attacker -> actor}
]

{ #category : 'support' }
CGTGTruePatriotTest >> pieces: suffixes in: catalog [
	^ suffixes
		collect: [ :suffix | 
			(catalog named: 'True Patriot ' , suffix among: catalog items)
				newInstanceAtLevel: 100
				tier: CGItemTier gearSet
				using: (Random seed: 97)
				requests: #() ]
]

{ #category : 'tests' }
CGTGTruePatriotTest >> testFlagModifiersAreScopedAndFullFlagRevokesThemAfterTheConfirmedDeath [
	| catalog kit weapon build red white blue effects baseline death explosion after |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Vest' 'Backpack' 'Gloves') in: catalog.
	weapon := self weaponIn: catalog.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	red := (build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					on: #enemy
					attacker: #wearer
					at: 1
					mode: #pve)) first.
	white := (build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					on: #enemy
					attacker: #wearer
					at: 2
					mode: #pve)) first.
	blue := (build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					on: #enemy
					attacker: #wearer
					at: 3
					mode: #pve)) first.
	effects := {red.
			white.
			blue}.
	#('Weapon Damage' 'Gadget Damage' 'Melee Damage' 'Grenade Damage')
		do: [ :label | 
			baseline := self
					damageFor: label
					from: #ally
					to: #enemy
					effects: #()
					at: 3
					mode: #pve
					in: build
					catalog: catalog.
			self
				assert: ((self
						damageFor: label
						from: #ally
						to: #enemy
						effects: effects
						at: 3
						mode: #pve
						in: build
						catalog: catalog) closeTo: baseline * 1.3).
			self
				assert: ((self
						damageFor: label
						from: #enemy
						to: #ally
						effects: effects
						at: 3
						mode: #pve
						in: build
						catalog: catalog) closeTo: baseline * 0.8).
			self
				assert: ((self
						damageFor: label
						from: #ally
						to: #other
						effects: effects
						at: 3
						mode: #pve
						in: build
						catalog: catalog) closeTo: baseline) ].
	death := CGEnemyDefeatEvent
			confirmed: #enemy
			at: 4
			nearby: nil
			facts: {#wearerTotalHealthAndArmor -> 1500.
					#targetIsNamed -> true}
			cause: nil.
	after := build receiveConfirmedEvent: death.
	self
		assert: ((after first: 3)
				allSatisfy: [ :effect | effect kind == #truePatriotFlagRemoved ]).
	explosion := after fourth.
	self assert: explosion kind equals: #fullFlagExplosion.
	self assert: explosion event identicalTo: death.
	self assert: explosion radiusMetres equals: 5.
	self assert: (explosion value closeTo: 750).
	self assert: (build receiveConfirmedEvent: (explosion confirmedAt: 4)) isEmpty.
	baseline := self
			damageFor: 'Weapon Damage'
			from: #ally
			to: #enemy
			effects: #()
			at: 4
			mode: #pve
			in: build
			catalog: catalog.
	self
		assert: ((self
				damageFor: 'Weapon Damage'
				from: #ally
				to: #enemy
				effects: effects , after
				at: 4
				mode: #pve
				in: build
				catalog: catalog) closeTo: baseline)
]

{ #category : 'tests' }
CGTGTruePatriotTest >> testPveCyclesFlagsAndWhiteHealsTheObservedPartyOncePerSecond [
	| catalog kit weapon allyWeapon build red white allyHit effects |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Vest' 'Backpack' 'Gloves') in: catalog.
	weapon := self weaponIn: catalog.
	allyWeapon := self weaponIn: catalog.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	build
		receiveConfirmedEvent: (CGProximityChangedEvent
				confirmedFor: #wearer
				allies: {#ally -> 10}
				nearestEligibleGadgetMetres: nil
				at: 1).
	red := (build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					on: #enemy
					attacker: #wearer
					at: 1
					mode: #pve)) first.
	self assert: red kind equals: #truePatriotFlagApplied.
	self assert: red value equals: #red.
	effects := build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					on: #enemy
					attacker: #wearer
					at: 2
					mode: #pve).
	white := effects first.
	self assert: white value equals: #white.
	self
		assert: (effects allButFirst collect: #target) asArray
		equals: #(#wearer #ally).
	self
		assert: (effects allButFirst
				allSatisfy: [ :effect | effect kind == #restoreArmor and: [ effect value = 0.05 ] ]).
	allyHit := self
			hitFrom: allyWeapon
			on: #enemy
			attacker: #ally
			at: 2.5
			mode: #pve.
	self assert: (build receiveConfirmedEvent: allyHit) isEmpty.
	allyHit := self
			hitFrom: allyWeapon
			on: #enemy
			attacker: #ally
			at: 3
			mode: #pve.
	effects := build receiveConfirmedEvent: allyHit.
	self assert: effects size equals: 2.
	self assert: effects first event identicalTo: allyHit.
	effects := build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					on: #enemy
					attacker: #wearer
					at: 3
					mode: #pve).
	self assert: effects size equals: 1.
	self assert: effects first value equals: #blue
]

{ #category : 'tests' }
CGTGTruePatriotTest >> testPvpFlagStrengthAndExplosionRadiusUseThePvpProfile [
	| catalog kit weapon build red white blue effects baseline death explosion |
	catalog := ThatGameCatalog buildCatalog.
	kit := self pieces: #('Mask' 'Vest' 'Backpack' 'Gloves') in: catalog.
	weapon := self weaponIn: catalog.
	build := CGGearSet equippedItems: kit , {weapon} confirmedAt: 0.
	build receiveConfirmedEvent: (CGCombatModeChangedEvent confirmed: #pvp at: 1).
	red := (build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					on: #enemy
					attacker: #wearer
					at: 1
					mode: #pvp)) first.
	white := build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					on: #enemy
					attacker: #wearer
					at: 2.5
					mode: #pvp).
	self assert: white first value equals: #white.
	self assert: white second value equals: 0.02.
	blue := (build
			receiveConfirmedEvent: (self
					hitFrom: weapon
					on: #enemy
					attacker: #wearer
					at: 3.85
					mode: #pvp)) first.
	effects := {red.
			white first.
			blue}.
	baseline := self
			damageFor: 'Weapon Damage'
			from: #ally
			to: #enemy
			effects: #()
			at: 4
			mode: #pvp
			in: build
			catalog: catalog.
	self
		assert: ((self
				damageFor: 'Weapon Damage'
				from: #ally
				to: #enemy
				effects: effects
				at: 4
				mode: #pvp
				in: build
				catalog: catalog) closeTo: baseline * 1.1).
	self
		assert: ((self
				damageFor: 'Weapon Damage'
				from: #enemy
				to: #ally
				effects: effects
				at: 4
				mode: #pvp
				in: build
				catalog: catalog) closeTo: baseline * 0.9).
	death := CGEnemyDefeatEvent
			confirmed: #enemy
			at: 4
			nearby: nil
			facts: {#wearerTotalHealthAndArmor -> 1500}
			cause: nil.
	explosion := (build receiveConfirmedEvent: death) last.
	self assert: explosion radiusMetres equals: 6.
	self assert: explosion value equals: 1500
]

{ #category : 'support' }
CGTGTruePatriotTest >> weaponIn: catalog [
	^ (catalog named: 'Police M4' among: catalog items)
		newInstanceAtLevel: 100
		tier: CGItemTier highEnd
		using: (Random seed: 97)
		requests: #()
]
