"
Adds bonus armor stacks after defeats and refreshes their shared expiry.
"
Class {
	#name : 'CGTGBloodsuckerRule',
	#superclass : 'CGTGArmorGrantRule',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'encounter state' }
CGTGBloodsuckerRule >> defeatsOn: anEvent in: aBuild [
	anEvent kind == #grenadeResolved
		ifTrue: [ ^ (anEvent factAt: #grenadeDefeats) ifNil: [ 0 ] ].
	^ (anEvent isWearerDefeatIn: aBuild) ifTrue: [ 1 ] ifFalse: [ 0 ]
]

{ #category : 'gameplay' }
CGTGBloodsuckerRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| armor defeats period mode profile previous count stackPoints |
	armor := (anEvent factAt: #wearerArmor) ifNil: [ ^ #() ].
	defeats := self defeatsOn: anEvent in: aBuild.
	defeats = 0 ifTrue: [ ^ #() ].
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ #() ].
	mode := anEvent combatMode.
	profile := self profileFor: mode.
	previous := self
			stacksIn: (self
					windowsFrom: (aBuild ruleStateFor: self origin: anItem)
					during: period)
			mode: mode
			at: anEvent time.
	count := previous + defeats min: profile third.
	stackPoints := armor maximum * profile first.
	^ {CGStackedBonusArmorEffect
			on: armor wearer
			capacity: count * stackPoints
			adding: (count - previous) * stackPoints
			stacks: count
			forSeconds: profile second}
]

{ #category : 'encounter state' }
CGTGBloodsuckerRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anItem [
	| defeats period windows mode profile prior |
	(anEvent factAt: #wearerArmor) ifNil: [ ^ previous ].
	defeats := self defeatsOn: anEvent in: aBuild.
	defeats = 0 ifTrue: [ ^ previous ].
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ nil ].
	windows := (self windowsFrom: previous during: period) copy.
	mode := anEvent combatMode.
	profile := self profileFor: mode.
	prior := self
			stacksIn: windows
			mode: mode
			at: anEvent time.
	windows
		at: mode
		put: anEvent time + profile second -> (prior + defeats min: profile third).
	^ period -> windows
]

{ #category : 'encounter state' }
CGTGBloodsuckerRule >> stacksIn: windows mode: aMode at: time [
	| window |
	window := windows at: aMode ifAbsent: [ ^ 0 ].
	^ time < window key ifTrue: [ window value ] ifFalse: [ 0 ]
]

{ #category : 'encounter state' }
CGTGBloodsuckerRule >> windowsFrom: previous during: aPeriod [
	^ (self stateFrom: previous during: aPeriod) ifNil: [ Dictionary new ]
]
