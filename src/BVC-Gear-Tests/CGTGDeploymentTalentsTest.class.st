"
Exercises catalog eligibility, per-deployment timing and follow-on game effects.
"
Class {
	#name : 'CGTGDeploymentTalentsTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGTGDeploymentTalentsTest >> approach: gadget enemy: enemy distance: distance mode: mode in: build at: time [
	^ build
		receiveConfirmedEvent: (CGGadgetApproachEvent
				confirmedAt: time
				gadget: gadget
				enemy: enemy
				distanceMetres: distance
				combatMode: mode)
]

{ #category : 'fixtures' }
CGTGDeploymentTalentsTest >> deploy: gadget in: build at: time [
	^ build
		receiveConfirmedEvent: (CGGadgetDeployedEvent
				confirmedFor: gadget
				at: time
				nearby: nil)
]

{ #category : 'fixtures' }
CGTGDeploymentTalentsTest >> end: gadget in: build at: time [
	^ build
		receiveConfirmedEvent: (CGGameplayEvent
				confirmed: #gadgetDeploymentEnded
				source: gadget
				target: nil
				at: time)
]

{ #category : 'fixtures' }
CGTGDeploymentTalentsTest >> itemNamed: aLabel in: aCatalog [
	^ aCatalog named: aLabel among: aCatalog items
]

{ #category : 'fixtures' }
CGTGDeploymentTalentsTest >> land: gadget thrown: thrown mode: mode in: build at: time [
	| landing |
	landing := CGGadgetLandedEvent
			confirmedFor: gadget
			thrown: thrown
			tier: 3
			referenceDamage: 100
			combatMode: mode
			at: time.
	build receiveConfirmedEvent: landing.
	^ landing
]

{ #category : 'tests' }
CGTGDeploymentTalentsTest >> testBothExplosiveDeliveryTalentsScheduleOnePulseSeriesPerThrownGadget [
	| catalog standard perfect |
	catalog := ThatGameCatalog buildCatalog.
	standard := self vestWith: 'Explosive Delivery' in: catalog.
	perfect := (self itemNamed: 'Combustor' in: catalog) newInstance.
	{{standard.
			#pve.
			1.5.
			5.
			5.
			62.5}.
		{standard.
			#pvp.
			2.5.
			8.
			3.
			50}.
		{perfect.
			#pve.
			1.5.
			5.
			5.
			62.5}.
		{perfect.
			#pvp.
			2.5.
			8.
			3.
			50}}
		do: [ :row | 
			| build remote airburst mode landing due repeat effects later |
			remote := (self itemNamed: 'Remote Pulse' in: catalog) newInstance.
			airburst := (self itemNamed: 'Airburst Seeker' in: catalog) newInstance.
			mode := row second.
			repeat := row fourth.
			build := CGGearSet
					equippedItems: {row first.
							remote.
							airburst}
					confirmedAt: 0.
			self
				deploy: remote
				in: build
				at: 100.
			self
				deploy: airburst
				in: build
				at: 100.
			self
				land: airburst
				thrown: true
				mode: mode
				in: build
				at: 101.
			self
				land: remote
				thrown: false
				mode: mode
				in: build
				at: 101.
			self assert: (build receiveConfirmedTimeTickAt: 110) isEmpty.
			landing := self
					land: remote
					thrown: true
					mode: mode
					in: build
					at: 111.
			self
				land: remote
				thrown: true
				mode: mode
				in: build
				at: 111.1.
			due := 111 + row third.
			self assert: (build receiveConfirmedTimeTickAt: due - 0.01) isEmpty.
			effects := build receiveConfirmedTimeTickAt: due.
			self assert: effects size equals: 1.
			self assert: effects first landing identicalTo: landing.
			self assert: effects first target identicalTo: remote.
			self assert: effects first scheduledAt equals: due.
			self assert: effects first radiusMetres equals: row fifth.
			self assert: effects first value closeTo: row sixth.
			build receiveConfirmedEvent: (effects first confirmedAt: due).
			later := build receiveConfirmedTimeTickAt: due + (repeat * 2).
			self
				assert: (later collect: #scheduledAt) asArray
				equals: {due + repeat.
						due + (repeat * 2)}.
			self
				end: remote
				in: build
				at: due + (repeat * 2).
			self assert: (build receiveConfirmedTimeTickAt: due + (repeat * 3)) isEmpty ]
]

{ #category : 'tests' }
CGTGDeploymentTalentsTest >> testDeploymentRulesUseTheCatalogPoolsByIdentity [
	| catalog pool standard perfect vest |
	catalog := ThatGameCatalog buildCatalog.
	pool := catalog named: 'Explosive Delivery Gadgets' among: catalog pools.
	self assert: pool members size equals: 17.
	vest := self vestWith: 'Explosive Delivery' in: catalog.
	self
		assert: vest talents first gameplayRules first catalogDependencies first
		identicalTo: pool.
	standard := catalog named: 'Tamper Proof Gadgets' among: catalog pools.
	perfect := catalog named: 'Perfectly Tamper Proof Gadgets' among: catalog pools.
	self assert: standard members size equals: 10.
	self assert: perfect members size equals: 11.
	self
		assert: ((perfect members reject: [ :gadget | standard includes: gadget ])
				collect: #label) asArray
		equals: #('Holographic Distraction Decoy')
]

{ #category : 'tests' }
CGTGDeploymentTalentsTest >> testSimultaneousGadgetPulsesUseConfirmedTimeAndEquipmentOrder [
	| catalog vest remote turret build effects |
	catalog := ThatGameCatalog buildCatalog.
	vest := self vestWith: 'Explosive Delivery' in: catalog.
	remote := (self itemNamed: 'Remote Pulse' in: catalog) newInstance.
	turret := (self itemNamed: 'Assault Turret' in: catalog) newInstance.
	build := CGGearSet
			equippedItems: {vest.
					remote.
					turret}
			confirmedAt: 0.
	self
		deploy: remote
		in: build
		at: 100.
	self
		deploy: turret
		in: build
		at: 100.
	self
		land: turret
		thrown: true
		mode: #pve
		in: build
		at: 100.
	self
		land: remote
		thrown: true
		mode: #pve
		in: build
		at: 100.
	effects := build receiveConfirmedTimeTickAt: 106.5.
	self
		assert: (effects collect: #scheduledAt) asArray
		equals: #(101.5 101.5 106.5 106.5).
	self
		assert: (effects collect: #target) asArray
		equals: {remote.
				turret.
				remote.
				turret}
]

{ #category : 'tests' }
CGTGDeploymentTalentsTest >> testTamperProofArmsAndResetsIndependentlyForEachEligibleDeployment [
	| catalog standard perfect |
	catalog := ThatGameCatalog buildCatalog.
	standard := self vestWith: 'Tamper Proof' in: catalog.
	perfect := (self itemNamed: 'Proxy' in: catalog) newInstance.
	{{standard.
			#pve.
			3.
			10.
			false}.
		{standard.
			#pvp.
			4.
			15.
			false}.
		{perfect.
			#pve.
			3.
			8.
			true}.
		{perfect.
			#pvp.
			4.
			10.
			true}}
		do: [ :row | 
			| build remote hive decoy mode radius ready effects |
			remote := (self itemNamed: 'Remote Pulse' in: catalog) newInstance.
			hive := (self itemNamed: 'Stinger Hive' in: catalog) newInstance.
			decoy := (self itemNamed: 'Holographic Distraction Decoy' in: catalog)
					newInstance.
			mode := row second.
			radius := row third.
			build := CGGearSet
					equippedItems: {row first.
							remote.
							hive.
							decoy}
					confirmedAt: 0.
			{remote.
				hive.
				decoy}
				do: [ :gadget | 
					self
						deploy: gadget
						in: build
						at: 100 ].
			self
				assert: (self
						approach: remote
						enemy: #enemy
						distance: 0
						mode: mode
						in: build
						at: 101.99) isEmpty.
			self
				assert: (self
						approach: remote
						enemy: #enemy
						distance: radius + 0.01
						mode: mode
						in: build
						at: 102) isEmpty.
			effects := self
					approach: remote
					enemy: #first
					distance: radius
					mode: mode
					in: build
					at: 102.
			self assert: effects first target identicalTo: #first.
			self assert: effects first value equals: #shock.
			self assert: effects first durationSeconds isNil.
			self
				assert: (self
						approach: hive
						enemy: #second
						distance: radius
						mode: mode
						in: build
						at: 102) size
				equals: 1.
			self
				assert: (self
						approach: decoy
						enemy: #third
						distance: radius
						mode: mode
						in: build
						at: 102) notEmpty
				equals: row fifth.
			ready := 102 + row fourth.
			self
				assert: (self
						approach: remote
						enemy: #first
						distance: radius
						mode: mode
						in: build
						at: ready - 0.01) isEmpty.
			self
				assert: (self
						approach: remote
						enemy: #first
						distance: radius
						mode: mode
						in: build
						at: ready) size
				equals: 1.
			self
				end: remote
				in: build
				at: ready.
			self
				assert: (self
						approach: remote
						enemy: #first
						distance: radius
						mode: mode
						in: build
						at: ready + 1) isEmpty.
			self
				deploy: remote
				in: build
				at: ready + 1.
			self
				assert: (self
						approach: remote
						enemy: #first
						distance: radius
						mode: mode
						in: build
						at: ready + 2) isEmpty.
			self
				assert: (self
						approach: remote
						enemy: #first
						distance: radius
						mode: mode
						in: build
						at: ready + 3) size
				equals: 1 ]
]

{ #category : 'fixtures' }
CGTGDeploymentTalentsTest >> vestWith: aTalentName in: aCatalog [
	| vest talent |
	vest := self itemNamed: 'Gila Guard Vest' in: aCatalog.
	talent := aCatalog named: aTalentName among: aCatalog talents.
	^ vest
		newInstanceUsing: (Random seed: 17)
		requests: {CGTalentSelectionRequest slot: vest talentSlots first talent: talent}
]
