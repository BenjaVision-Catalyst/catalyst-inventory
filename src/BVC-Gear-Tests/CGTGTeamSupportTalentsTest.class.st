"
Verifies team recipients, expiry, revocation and Standard and Perfect combat profiles.
"
Class {
	#name : 'CGTGTeamSupportTalentsTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGTGTeamSupportTalentsTest >> coverIn: aBuild state: aPosition allies: allies mode: aMode at: aTime [
	^ aBuild
		receiveConfirmedEvent: (CGCoverChangedEvent
				confirmedFor: #wearer
				state: aPosition
				allies: allies
				combatMode: aMode
				at: aTime)
]

{ #category : 'fixtures' }
CGTGTeamSupportTalentsTest >> itemNamed: aLabel in: aCatalog [
	^ aCatalog named: aLabel among: aCatalog items
]

{ #category : 'fixtures' }
CGTGTeamSupportTalentsTest >> reloadIn: aBuild by: anActor allied: ally reloading: reloading mode: mode at: time [
	| armor |
	armor := CGArmorSnapshot
			of: #wearer
			current: 700
			maximum: 1000.
	^ aBuild
		receiveConfirmedEvent: (CGActorReloadStateEvent
				confirmedFor: anActor
				reloading: reloading
				wearerArmor: armor
				allied: ally
				combatMode: mode
				at: time)
]

{ #category : 'fixtures' }
CGTGTeamSupportTalentsTest >> repairIn: aBuild to: anActor allied: isAlly tier: tier mode: aMode at: aTime [
	^ aBuild
		receiveConfirmedEvent: (CGActorRepairedEvent
				confirmedFrom: #wearer
				to: anActor
				amount: 100
				allied: isAlly
				tier: tier
				combatMode: aMode
				at: aTime)
]

{ #category : 'fixtures' }
CGTGTeamSupportTalentsTest >> statNamed: aLabel in: aCatalog [
	^ aCatalog statRuleFor: (aCatalog named: aLabel among: aCatalog attributes)
]

{ #category : 'tests' }
CGTGTeamSupportTalentsTest >> testEmpathicResolveScalesAndRefreshesEachRepairedRecipient [
	| catalog standard named weaponStat gadgetStat |
	catalog := ThatGameCatalog buildCatalog.
	standard := self vestWith: 'Empathic Resolve' in: catalog.
	named := (self itemNamed: 'Benefactor' in: catalog) newInstance.
	weaponStat := self statNamed: 'Weapon Damage' in: catalog.
	gadgetStat := self statNamed: 'Gadget Damage' in: catalog.
	{{standard.
			#pve.
			20.
			15.
			7}.
		{standard.
			#pvp.
			7.
			12.
			7}.
		{named.
			#pve.
			10.
			20.
			15}.
		{named.
			#pvp.
			7.
			15.
			10}}
		do: [ :row | 
			| build mode expiry effects temporary |
			mode := row second.
			expiry := row third.
			build := CGGearSet equippedItems: {row first}.
			effects := OrderedCollection new.
			self
				assert: (self
						repairIn: build
						to: #stranger
						allied: false
						tier: 6
						mode: mode
						at: 0) isEmpty.
			effects
				addAll: (self
						repairIn: build
						to: #alice
						allied: true
						tier: 0
						mode: mode
						at: 0).
			self
				assert: ((self
						valueOf: weaponStat
						base: 100
						for: #alice
						mode: mode
						receiving: effects
						at: 0) - 103) abs < 0.000001.
			effects
				addAll: (self
						repairIn: build
						to: #alice
						allied: true
						tier: 3
						mode: mode
						at: 1).
			temporary := 100 + ((3 + row fourth) / 2).
			self
				assert: ((self
						valueOf: gadgetStat
						base: 100
						for: #alice
						mode: mode
						receiving: effects
						at: 1) - temporary) abs < 0.000001.
			effects
				addAll: (self
						repairIn: build
						to: #wearer
						allied: false
						tier: 6
						mode: mode
						at: 1).
			effects
				addAll: (self
						repairIn: build
						to: #bob
						allied: true
						tier: 6
						mode: mode
						at: 2).
			self
				assert: ((self
						valueOf: weaponStat
						base: 100
						for: #wearer
						mode: mode
						receiving: effects
						at: 2) - 100 - row fifth) abs < 0.000001.
			self
				assert: ((self
						valueOf: gadgetStat
						base: 100
						for: #bob
						mode: mode
						receiving: effects
						at: 2) - 100 - row fourth) abs < 0.000001.
			self
				assert: (self
						valueOf: weaponStat
						base: 100
						for: #alice
						mode: mode
						receiving: effects
						at: 1 + expiry)
				equals: 100.
			self
				assert: ((self
						valueOf: weaponStat
						base: 100
						for: #bob
						mode: mode
						receiving: effects
						at: 1 + expiry) - 100 - row fourth) abs < 0.000001 ]
]

{ #category : 'tests' }
CGTGTeamSupportTalentsTest >> testOverwatchArmsAfterContinuousCoverAndPublishesRecipientChanges [
	| catalog standard named weaponStat gadgetStat |
	catalog := ThatGameCatalog buildCatalog.
	standard := self vestWith: 'Overwatch' in: catalog.
	named := (self itemNamed: 'Ferocious Calm' in: catalog) newInstance.
	weaponStat := self statNamed: 'Weapon Damage' in: catalog.
	gadgetStat := self statNamed: 'Gadget Damage' in: catalog.
	{{standard.
			#pve.
			10.
			12}.
		{standard.
			#pvp.
			8.
			14}.
		{named.
			#pve.
			8.
			14}.
		{named.
			#pvp.
			6.
			18}}
		do: [ :row | 
			| build mode threshold armed effects delta |
			mode := row second.
			threshold := row third.
			build := CGGearSet equippedItems: {row first}.
			effects := OrderedCollection new.
			self
				assert: (self
						coverIn: build
						state: #inCover
						allies: #(#alice)
						mode: mode
						at: 0) isEmpty.
			self
				assert: (self
						coverIn: build
						state: #coverToCover
						allies: #(#alice)
						mode: mode
						at: 1) isEmpty.
			self assert: (build receiveConfirmedTimeTickAt: threshold + 1) isEmpty.
			armed := threshold * 2 + 2.
			self
				assert: (self
						coverIn: build
						state: #inCover
						allies: #(#alice)
						mode: mode
						at: threshold + 2) isEmpty.
			self assert: (build receiveConfirmedTimeTickAt: armed - 0.01) isEmpty.
			effects addAll: (build receiveConfirmedTimeTickAt: armed).
			self assert: (effects collect: #target) asSet equals: #(#alice #wearer) asSet.
			self
				assert: ((self
						valueOf: weaponStat
						base: 100
						for: #alice
						mode: mode
						receiving: effects
						at: armed) - 100 - row fourth) abs < 0.000001.
			self
				assert: ((self
						valueOf: gadgetStat
						base: 100
						for: #wearer
						mode: mode
						receiving: effects
						at: armed) - 100 - row fourth) abs < 0.000001.
			self
				assert: (self
						coverIn: build
						state: #coverToCover
						allies: #(#alice)
						mode: mode
						at: armed + 1) isEmpty.
			delta := self
					coverIn: build
					state: #inCover
					allies: #(#bob)
					mode: mode
					at: armed + 2.
			self
				assert: (delta collect: #kind) asArray
				equals: #(revokeSustainedStatBonus grantSustainedStatBonus).
			effects addAll: delta.
			self
				assert: (self
						valueOf: weaponStat
						base: 100
						for: #alice
						mode: mode
						receiving: effects
						at: armed + 2)
				equals: 100.
			self
				assert: ((self
						valueOf: weaponStat
						base: 100
						for: #bob
						mode: mode
						receiving: effects
						at: armed + 2) - 100 - row fourth) abs < 0.000001.
			effects
				addAll: (self
						coverIn: build
						state: #exposed
						allies: #()
						mode: mode
						at: armed + 3).
			self
				assert: (self
						valueOf: gadgetStat
						base: 100
						for: #bob
						mode: mode
						receiving: effects
						at: armed + 3)
				equals: 100 ]
]

{ #category : 'tests' }
CGTGTeamSupportTalentsTest >> testOverwatchClearsPublishedGrantsWhenItsSourceLeavesTheBuild [
	| catalog gear build effects stat |
	catalog := ThatGameCatalog buildCatalog.
	gear := self vestWith: 'Overwatch' in: catalog.
	stat := self statNamed: 'Weapon Damage' in: catalog.
	build := CGGearSet equippedItems: {gear}.
	self
		coverIn: build
		state: #inCover
		allies: #(#ally)
		mode: #pve
		at: 0.
	effects := (build receiveConfirmedTimeTickAt: 10) asOrderedCollection.
	build equippedItems: #() confirmedAt: 11.
	effects addAll: (build receiveConfirmedTimeTickAt: 11).
	self
		assert: (self
				valueOf: stat
				base: 100
				for: #ally
				mode: #pve
				receiving: effects
				at: 11)
		equals: 100.
	self assert: (build receiveConfirmedTimeTickAt: 12) isEmpty
]

{ #category : 'tests' }
CGTGTeamSupportTalentsTest >> testProtectedReloadUsesTheCoresAndEachRecipientsReloadState [
	| catalog standard named cores stat |
	catalog := ThatGameCatalog buildCatalog.
	standard := self vestWith: 'Protected Reload' in: catalog.
	named := (self itemNamed: 'Sleight' in: catalog) newInstance.
	cores := #('Badger Tuff Mask' 'Gila Guard Gloves' 'Golan Gear Ltd Kneepads')
			collect: [ :label | (self itemNamed: label in: catalog) newInstance ].
	stat := self statNamed: 'Bonus Armour' in: catalog.
	{{standard.
			#pve.
			200.
			90}.
		{standard.
			#pvp.
			100.
			60}.
		{named.
			#pve.
			400.
			150}.
		{named.
			#pvp.
			150.
			60}}
		do: [ :row | 
			| mode build effects |
			mode := row second.
			build := CGGearSet equippedItems: {row first} , cores.
			effects := OrderedCollection new.
			self
				assert: (self
						reloadIn: build
						by: #stranger
						allied: false
						reloading: true
						mode: mode
						at: 0) isEmpty.
			effects
				addAll: (self
						reloadIn: build
						by: #alice
						allied: true
						reloading: true
						mode: mode
						at: 1).
			self
				assert: (self
						valueOf: stat
						base: 0
						for: #wearer
						mode: mode
						receiving: effects
						at: 1)
				equals: 0.
			self
				assert: ((self
						valueOf: stat
						base: 0
						for: #alice
						mode: mode
						receiving: effects
						at: 1) - row fourth) abs < 0.000001.
			effects
				addAll: (self
						reloadIn: build
						by: #wearer
						allied: false
						reloading: true
						mode: mode
						at: 2).
			self
				assert: ((self
						valueOf: stat
						base: 0
						for: #wearer
						mode: mode
						receiving: effects
						at: 2) - row third) abs < 0.000001.
			effects
				addAll: (self
						reloadIn: build
						by: #alice
						allied: true
						reloading: false
						mode: mode
						at: 3).
			self
				assert: (self
						valueOf: stat
						base: 0
						for: #alice
						mode: mode
						receiving: effects
						at: 3)
				equals: 0.
			self
				assert: ((self
						valueOf: stat
						base: 0
						for: #wearer
						mode: mode
						receiving: effects
						at: 3) - row third) abs < 0.000001.
			build equippedItems: cores confirmedAt: 4.
			effects addAll: (build receiveConfirmedTimeTickAt: 4).
			self
				assert: (self
						valueOf: stat
						base: 0
						for: #wearer
						mode: mode
						receiving: effects
						at: 4)
				equals: 0 ]
]

{ #category : 'tests' }
CGTGTeamSupportTalentsTest >> testReplacingTimedGrantCannotResumeAnEarlierGrantAfterExpiry [
	| catalog stat rule origin effect contributions first second key |
	catalog := ThatGameCatalog buildCatalog.
	stat := self statNamed: 'Weapon Damage' in: catalog.
	rule := CGGameplayRule new.
	origin := Object new.
	key := Object new.
	effect := [ :start :end :amount | 
		contributions := {CGStatContribution
					flat: amount
					to: stat attribute
					scope: CGStatScope unrestricted}.
		(CGReplacingTimedStatEffect
			grant: contributions
			to: #ally
			expiresAt: end
			replacing: key)
			issuedFrom: (CGGameplayEvent
					confirmed: #teamBuff
					source: #wearer
					target: #ally
					at: start)
			origin: origin
			rule: rule ].
	first := effect
			value: 0
			value: 10
			value: 4.
	second := effect
			value: 2
			value: 5
			value: 7.
	self
		assert: (self
				valueOf: stat
				base: 100
				for: #ally
				mode: #pve
				receiving: {first.
						second}
				at: 1)
		equals: 104.
	self
		assert: (self
				valueOf: stat
				base: 100
				for: #ally
				mode: #pve
				receiving: {first.
						second}
				at: 3)
		equals: 107.
	self
		assert: (self
				valueOf: stat
				base: 100
				for: #ally
				mode: #pve
				receiving: {first.
						second}
				at: 5)
		equals: 100
]

{ #category : 'fixtures' }
CGTGTeamSupportTalentsTest >> valueOf: aRule base: aBase for: anActor mode: aMode receiving: effects at: aTime [
	| recipientBuild context |
	recipientBuild := CGGearSet equippedItems: #() confirmedAt: aTime.
	context := (CGStatContext sourceItem: nil recipient: anActor)
			combatMode: aMode;
			yourself.
	^ (recipientBuild
		calculateStat: aRule
		base: aBase
		context: context
		applyingTimedEffects: effects) value
]

{ #category : 'fixtures' }
CGTGTeamSupportTalentsTest >> vestWith: aTalentName in: aCatalog [
	| vest talent |
	vest := self itemNamed: 'Providence Defense Vest' in: aCatalog.
	talent := aCatalog named: aTalentName among: aCatalog talents.
	^ vest
		newInstanceUsing: (Random seed: 17)
		requests: {CGTalentSelectionRequest slot: vest talentSlots first talent: talent}
]
