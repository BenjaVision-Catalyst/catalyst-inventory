"
Verifies backpack support rules, team delivery, and fixed named gear.
"
Class {
	#name : 'CGTGBackpackSupportTalentsTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGTGBackpackSupportTalentsTest >> hitFrom: aWeapon to: anEnemy at: time [
	^ CGWeaponHitEvent
		confirmedFrom: aWeapon
		target: anEnemy
		at: time
		facts: #()
]

{ #category : 'fixtures' }
CGTGBackpackSupportTalentsTest >> instanceNamed: aLabel in: aCatalog [
	^ (aCatalog named: aLabel among: aCatalog items)
		newInstanceUsing: (Random seed: 11)
		requests: #()
]

{ #category : 'fixtures' }
CGTGBackpackSupportTalentsTest >> simpleGadgetWithCooldown: seconds [
	^ CGGadget new
		type: CGGadgetType new;
		cooldownDuration: seconds;
		newInstance
]

{ #category : 'fixtures' }
CGTGBackpackSupportTalentsTest >> statNamed: aName recipient: recipient in: aBuild catalog: aCatalog effects: effects at: aTime [
	| attribute rule context |
	attribute := aCatalog named: aName among: aCatalog attributes.
	rule := aCatalog statRuleFor: attribute.
	context := CGStatContext sourceItem: nil recipient: recipient.
	^ (aBuild
		calculateStat: rule
		base: 100
		context: context
		applyingShotEffects: #()
		applyingTimedEffects: effects
		at: aTime) value
]

{ #category : 'tests' }
CGTGBackpackSupportTalentsTest >> testCalculatedConsumesOnlyConfirmedCooldownsFromCover [
	| catalog standard perfect |
	catalog := ThatGameCatalog buildCatalog.
	standard := self wearing: 'Calculated' in: catalog.
	perfect := self instanceNamed: 'Battery Pack' in: catalog.
	{{standard.
			0.10}.
		{perfect.
			0.15}}
		do: [ :row | 
			| build defeat cover long short effects |
			long := self simpleGadgetWithCooldown: 60.
			short := self simpleGadgetWithCooldown: 2.
			build := CGGearSet
					equippedItems: {row first.
							long.
							short}
					confirmedAt: 0.
			defeat := [ :time | 
				CGEnemyDefeatEvent
					confirmed: #enemy
					at: time
					nearby: nil
					facts: {#wearerDefeat -> true}
					cause: nil ].
			cover := [ :state :time | 
				CGCoverChangedEvent
					confirmedFor: #wearer
					state: state
					allies: #()
					combatMode: #pve
					at: time ].
			build receiveConfirmedEvent: (cover value: #coverToCover value: 1).
			self assert: (build receiveConfirmedEvent: (defeat value: 2)) isEmpty.
			build receiveConfirmedEvent: (cover value: #inCover value: 3).
			effects := build receiveConfirmedEvent: (defeat value: 4).
			self assert: effects size equals: 1.
			self assert: effects first target identicalTo: long.
			self assert: effects first cooldownReductionSeconds closeTo: 56 * row second.
			self assert: (build gadgetCooldownRemainingFor: long) equals: 56.
			build receiveConfirmedEvent: (effects first confirmedAt: 4).
			self
				assert: (build gadgetCooldownRemainingFor: long)
				closeTo: 56 * (1 - row second).
			build receiveConfirmedEvent: (cover value: #exposed value: 5).
			self assert: (build receiveConfirmedEvent: (defeat value: 6)) isEmpty ]
]

{ #category : 'tests' }
CGTGBackpackSupportTalentsTest >> testCreepingDeathCopiesDurationAndDoesNotChainFromItsOwnEffects [
	| catalog standard perfect |
	catalog := ThatGameCatalog buildCatalog.
	standard := self wearing: 'Creeping Death' in: catalog.
	perfect := self instanceNamed: 'The Courier' in: catalog.
	{{standard.
			8.
			15}.
		{perfect.
			10.
			10}}
		do: [ :row | 
			| build status causes effects radius cooldown |
			radius := row second.
			cooldown := row third.
			build := CGGearSet equippedItems: {row first} confirmedAt: 0.
			status := [ :time :seconds :nearby | 
				CGStatusAppliedEvent
					confirmed: #shock
					from: #wearer
					target: #enemy
					duration: seconds
					nearbyEnemies: nearby
					combatMode: #pve
					at: time
					cause: nil ].
			self
				assert: (build
						receiveConfirmedEvent: (status
								value: 1
								value: 4
								value: {#outside -> (radius + 0.1)})) isEmpty.
			causes := build
					receiveConfirmedEvent: (status
							value: 2
							value: 4
							value: {#enemy -> 0.
									#boundary -> radius.
									#outside -> (radius + 0.1).
									#inside -> 1}).
			self assert: (causes collect: #target) asArray equals: #(boundary inside).
			self
				assert: (causes
						allSatisfy: [ :effect | effect durationSeconds = 4 and: [ effect value = #shock ] ]).
			self
				assert: (build
						receiveConfirmedEvent: (status
								value: 2 + cooldown - 0.1
								value: nil
								value: {#inside -> 1})) isEmpty.
			self
				assert: (build
						receiveConfirmedEvent: (CGStatusAppliedEvent
								confirmed: #shock
								from: #wearer
								target: #boundary
								duration: 4
								nearbyEnemies: {#different -> 1}
								combatMode: #pve
								at: 2 + cooldown
								cause: causes first)) isEmpty.
			effects := build
					receiveConfirmedEvent: (status
							value: 2 + cooldown
							value: nil
							value: {#inside -> radius}).
			self assert: effects first durationSeconds isNil.
			self assert: effects first target equals: #inside ]
]

{ #category : 'tests' }
CGTGBackpackSupportTalentsTest >> testEnergizeChecksConfirmedTierDurationAndCooldown [
	| catalog standard perfect |
	catalog := ThatGameCatalog buildCatalog.
	standard := self wearing: 'Energize' in: catalog.
	perfect := self instanceNamed: 'Axel' in: catalog.
	{{standard.
			60}.
		{perfect.
			30}}
		do: [ :row | 
			| build use effect readTier attribute context baseline |
			build := CGGearSet equippedItems: {row first} confirmedAt: 0.
			attribute := catalog named: 'Gadget Tier' among: catalog attributes.
			context := CGStatContext sourceItem: nil recipient: #wearer.
			readTier := [ (build
					calculateStat: (catalog statRuleFor: attribute)
					base: 4
					context: context) value ].
			baseline := readTier value.
			use := [ :tier :time | 
				CGArmorKitUseEvent
					confirmedFor: #wearer
					kit: #armorKit
					chanceSample: 0
					gadgetTier: tier
					combatMode: #pve
					at: time ].
			effect := (build receiveConfirmedEvent: (use value: 5 value: 1)) first.
			self assert: effect kind identicalTo: #gadgetTierBonusActivated.
			self assert: readTier value equals: baseline + 1.
			build advanceConfirmedTimeTo: 16.
			self assert: readTier value equals: baseline.
			self
				assert: (build receiveConfirmedEvent: (use value: 6 value: row second)) isEmpty.
			self
				assert: (build receiveConfirmedEvent: (use value: #overcharge value: 1 + row second))
						isEmpty.
			effect := (build receiveConfirmedEvent: (use value: 6 value: 1 + row second))
					first.
			self assert: effect kind identicalTo: #overchargeGadgets.
			self assert: effect durationSeconds equals: 15.
			self assert: readTier value equals: baseline ]
]

{ #category : 'tests' }
CGTGBackpackSupportTalentsTest >> testFireworksReplacesConcussionAndLimitsSecondaryExplosions [
	| catalog build effects |
	catalog := ThatGameCatalog buildCatalog.
	build := CGGearSet
			equippedItems: {self instanceNamed: 'Festive Delivery' in: catalog}
			confirmedAt: 0.
	effects := build
			receiveConfirmedEvent: (CGGrenadeSelectedEvent
					confirmedFor: #wearer
					kind: #concussionGrenade
					at: 1).
	self assert: effects first kind identicalTo: #replaceGrenade.
	self assert: effects first value identicalTo: #festiveGrenade.
	self
		assert: (build
				receiveConfirmedEvent: (CGGrenadeSelectedEvent
						confirmedFor: #wearer
						kind: #flashGrenade
						at: 1)) isEmpty.
	effects := build
			receiveConfirmedEvent: (CGFestiveGrenadeHitEvent
					confirmedFrom: #wearer
					hit: #primary
					nearby: {#primary -> 0.
							#outside -> 20.01.
							#boundary -> 20.
							#second -> 5.
							#third -> 1}
					explosionReferenceDamage: 800
					combatMode: #pve
					at: 2).
	self assert: (effects collect: #target) asArray equals: #(boundary second).
	self assert: (effects collect: #value) asArray equals: #(800 800).
	effects := build
			receiveConfirmedEvent: (CGFestiveGrenadeHitEvent
					confirmedFrom: #wearer
					hit: #primary
					nearby: {#outside -> 10.01.
							#boundary -> 10}
					explosionReferenceDamage: 800
					combatMode: #pvp
					at: 3).
	self assert: effects first value closeTo: 120.
	self assert: effects first target identicalTo: #boundary.
	self
		assert: (build receiveConfirmedEvent: (effects first confirmedAt: 4)) isEmpty
]

{ #category : 'tests' }
CGTGBackpackSupportTalentsTest >> testNamedBackpacksCompleteStandardPoolAndKeepFixedTalents [
	| catalog pool |
	catalog := ThatGameCatalog buildCatalog.
	pool := catalog named: 'Backpack Talents' among: catalog pools.
	self assert: pool members size equals: 22.
	#(#('The Setup' 'Perfectly Opportunistic') #('Axel' 'Perfect Energize') #('Battery Pack' 'Perfectly Calculated') #('Hermano' 'Perfect Overclock') #('The Courier' 'Perfect Creeping Death') #('Festive Delivery' 'Fireworks Show'))
		do: [ :row | 
			| item talent |
			talent := catalog named: row second among: catalog talents.
			item := self instanceNamed: row first in: catalog.
			self assert: item talents first identicalTo: talent.
			self deny: (pool members identityIncludes: talent) ]
]

{ #category : 'tests' }
CGTGBackpackSupportTalentsTest >> testOpportunisticMarksDistinctRecipientsAndRefreshes [
	| catalog standard perfect shotgun marksman rifle |
	catalog := ThatGameCatalog buildCatalog.
	standard := self wearing: 'Opportunistic' in: catalog.
	perfect := self instanceNamed: 'The Setup' in: catalog.
	shotgun := self weaponNamed: 'Six12' in: catalog.
	marksman := self weaponNamed: 'M700 Tactical' in: catalog.
	rifle := self weaponNamed: 'ACR' in: catalog.
	{{standard.
			110}.
		{perfect.
			115}}
		do: [ :row | 
			| owner receiver effects first second value |
			owner := CGGearSet
					equippedItems: {row first.
							shotgun.
							marksman.
							rifle}
					confirmedAt: 0.
			receiver := CGGearSet equippedItems: #() confirmedAt: 0.
			self
				assert: (owner
						receiveConfirmedEvent: (self
								hitFrom: rifle
								to: #enemy
								at: 0)) isEmpty.
			first := (owner
					receiveConfirmedEvent: (self
							hitFrom: shotgun
							to: #enemy
							at: 1)) first.
			second := (owner
					receiveConfirmedEvent: (self
							hitFrom: marksman
							to: #otherEnemy
							at: 2)) first.
			effects := {first.
					second}.
			value := [ :actor :time | 
				self
					statNamed: 'Damage Taken'
					recipient: actor
					in: receiver
					catalog: catalog
					effects: effects
					at: time ].
			self assert: (value value: #enemy value: 2) closeTo: row second.
			self assert: (value value: #otherEnemy value: 2) closeTo: row second.
			effects := effects
					, (owner
							receiveConfirmedEvent: (self
									hitFrom: shotgun
									to: #enemy
									at: 5)).
			self assert: (value value: #enemy value: 6) closeTo: row second.
			self assert: (value value: #otherEnemy value: 7) equals: 100.
			self assert: (value value: #enemy value: 10) equals: 100 ]
]

{ #category : 'tests' }
CGTGBackpackSupportTalentsTest >> testOverclockSharesOneGrantAndCreditsOnlyTheCoolingInterval [
	| catalog standard perfect |
	catalog := ThatGameCatalog buildCatalog.
	standard := self wearing: 'Overclock' in: catalog.
	perfect := self instanceNamed: 'Hermano' in: catalog.
	{{standard.
			7.
			0.25.
			0.20}.
		{perfect.
			15.
			0.30.
			0.60}}
		do: [ :row | 
			| owner ally fast another long allyGadget observe timeFirst timeSecond radius reloadEffects ownerEffects local offer forwarded revoked |
			radius := row second.
			timeFirst := 3.
			timeSecond := 7.
			fast := self simpleGadgetWithCooldown: 2.
			another := self simpleGadgetWithCooldown: 2.
			long := self simpleGadgetWithCooldown: 20.
			allyGadget := self simpleGadgetWithCooldown: 6.
			owner := CGGearSet
					equippedItems: {row first.
							fast.
							another.
							long}
					confirmedAt: 0.
			ally := CGGearSet equippedItems: {allyGadget} confirmedAt: 0.
			owner
				receiveConfirmedEvent: (CGGadgetDeployedEvent
						confirmedFor: fast
						at: 2
						nearby: nil).
			owner
				receiveConfirmedEvent: (CGGadgetDeployedEvent
						confirmedFor: another
						at: 2
						nearby: nil).
			observe := [ :time | 
				CGGadgetSupportObservedEvent
					confirmedFor: #wearer
					around: {fast
								-> {#wearer -> radius.
										#friend -> radius.
										#outside -> (radius + 0.001)}.
							another
								-> {#wearer -> radius.
										#friend -> radius}.
							long -> {#unavailable -> 0}}
					at: time ].
			reloadEffects := owner receiveConfirmedEvent: (observe value: timeFirst).
			self
				assert: (reloadEffects collect: #target) asArray
				equals: #(wearer friend).
			self
				assert: (self
						statNamed: 'Reload Speed'
						recipient: #friend
						in: ally
						catalog: catalog
						effects: reloadEffects
						at: 3)
				closeTo: 100 + row third.
			ally
				receiveConfirmedEvent: (CGGameplayEvent
						confirmed: #gadgetCooldownStarted
						source: allyGadget
						target: nil
						at: 6).
			ownerEffects := owner receiveConfirmedEvent: (observe value: timeSecond).
			self assert: ownerEffects size equals: 2.
			local := ownerEffects
					detect: [ :effect | effect kind == #reduceGadgetCooldown ].
			self assert: local cooldownReductionSeconds closeTo: 4 * row fourth.
			owner receiveConfirmedEvent: (local confirmedAt: 7).
			offer := ownerEffects
					detect: [ :effect | effect kind == #grantGadgetCooldownSupport ].
			forwarded := CGGadgetCooldownSupportEvent
					confirmed: offer
					for: #friend
					at: 7.
			local := (ally receiveConfirmedEvent: forwarded) first.
			self assert: (local event factAt: #cooldownSupport) identicalTo: offer.
			self assert: local cooldownReductionSeconds closeTo: row fourth.
			ally receiveConfirmedEvent: (local confirmedAt: 7).
			self
				assert: (ally gadgetCooldownRemainingFor: allyGadget)
				closeTo: 5 - row fourth.
			self
				assert: (ally
						receiveConfirmedEvent: (CGGadgetCooldownSupportEvent
								confirmed: offer
								for: #friend
								at: 7)) isEmpty.
			self
				assert: (owner
						receiveConfirmedEvent: (CGGameplayEvent
								confirmed: #gadgetDeploymentEnded
								source: fast
								target: nil
								at: 8)) isEmpty.
			revoked := owner
					receiveConfirmedEvent: (CGGameplayEvent
							confirmed: #gadgetDeploymentEnded
							source: another
							target: nil
							at: 9).
			self assert: (revoked collect: #target) asArray equals: #(wearer friend).
			self
				assert: (self
						statNamed: 'Reload Speed'
						recipient: #friend
						in: ally
						catalog: catalog
						effects: reloadEffects , revoked
						at: 9)
				equals: 100 ]
]

{ #category : 'fixtures' }
CGTGBackpackSupportTalentsTest >> weaponNamed: aLabel in: aCatalog [
	| weapon talent |
	weapon := aCatalog named: aLabel among: aCatalog items.
	talent := aCatalog named: 'Steady Handed' among: aCatalog talents.
	^ weapon
		newInstanceUsing: (Random seed: 11)
		requests: {CGTalentSelectionRequest slot: weapon talentSlots first talent: talent}
]

{ #category : 'fixtures' }
CGTGBackpackSupportTalentsTest >> wearing: talentName in: aCatalog [
	| backpack talent |
	backpack := aCatalog named: 'Gila Guard Backpack' among: aCatalog items.
	talent := aCatalog named: talentName among: aCatalog talents.
	^ backpack
		newInstanceUsing: (Random seed: 11)
		requests: {CGTalentSelectionRequest slot: backpack talentSlots first talent: talent}
]
