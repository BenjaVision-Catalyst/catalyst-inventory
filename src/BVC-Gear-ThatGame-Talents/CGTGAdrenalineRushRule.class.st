"
Grants independently timed bonus armor for enemies in range.
"
Class {
	#name : 'CGTGAdrenalineRushRule',
	#superclass : 'CGTGArmorGrantRule',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'encounter state' }
CGTGAdrenalineRushRule >> activeEnemiesIn: windows mode: aMode at: time [
	| previous active |
	previous := windows at: aMode ifAbsent: [ ^ IdentityDictionary new ].
	active := IdentityDictionary new.
	previous
		keysAndValuesDo: [ :enemy :expiry | time < expiry ifTrue: [ active at: enemy put: expiry ] ].
	^ active
]

{ #category : 'gameplay' }
CGTGAdrenalineRushRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| period armor profile windows eligible |
	anEvent kind == #enemyProximityObserved ifFalse: [ ^ #() ].
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ #() ].
	armor := (anEvent factAt: #wearerArmor) ifNil: [ ^ #() ].
	profile := self profileFor: anEvent combatMode.
	windows := self
			windowsFrom: (aBuild ruleStateFor: self origin: anItem)
			during: period.
	eligible := self
			newEnemiesOn: anEvent
			active: (self
					activeEnemiesIn: windows
					mode: anEvent combatMode
					at: anEvent time)
			profile: profile.
	^ eligible
		collect: [ :entry | 
			self
				grantTo: armor wearer
				points: armor maximum * profile first
				forSeconds: profile second ]
]

{ #category : 'gameplay' }
CGTGAdrenalineRushRule >> newEnemiesOn: anEvent active: active profile: aProfile [
	| available candidates |
	available := aProfile third - active size.
	available <= 0 ifTrue: [ ^ #() ].
	candidates := (anEvent factAt: #enemyDistances)
			select: [ :entry | entry value <= aProfile fourth and: [ (active includesKey: entry key) not ] ].
	^ candidates first: (available min: candidates size)
]

{ #category : 'encounter state' }
CGTGAdrenalineRushRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anItem [
	| period profile windows mode active eligible expiry |
	anEvent kind == #enemyProximityObserved ifFalse: [ ^ previous ].
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ nil ].
	(anEvent factAt: #wearerArmor) ifNil: [ ^ previous ].
	mode := anEvent combatMode.
	profile := self profileFor: mode.
	windows := (self windowsFrom: previous during: period) copy.
	active := self
			activeEnemiesIn: windows
			mode: mode
			at: anEvent time.
	eligible := self
			newEnemiesOn: anEvent
			active: active
			profile: profile.
	expiry := anEvent time + profile second.
	eligible do: [ :entry | active at: entry key put: expiry ].
	windows at: mode put: active.
	^ period -> windows
]

{ #category : 'encounter state' }
CGTGAdrenalineRushRule >> windowsFrom: previous during: aPeriod [
	^ (self stateFrom: previous during: aPeriod) ifNil: [ Dictionary new ]
]
