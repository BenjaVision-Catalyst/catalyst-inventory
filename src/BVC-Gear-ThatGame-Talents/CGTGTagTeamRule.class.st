"
Marks the last enemy damaged by a gadget and rewards a weapon hit on that enemy.
"
Class {
	#name : 'CGTGTagTeamRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'testing' }
CGTGTagTeamRule >> coolingGadgetsOn: anEvent state: previousState in: aBuild [
	| marked damage |
	marked := previousState ifNotNil: [ :presentValue | presentValue key ].
	(marked notNil
		and: [ anEvent target == marked
				and: [ anEvent hitEnemy and: [ aBuild includesEquippedWeapon: anEvent source ] ] ])
		ifFalse: [ ^ #() ].
	damage := anEvent factAt: #damage.
	(damage notNil and: [ damage <= 0 ]) ifTrue: [ ^ #() ].
	^ aBuild coolingGadgetsAt: anEvent time
]

{ #category : 'gameplay' }
CGTGTagTeamRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| state previousTarget marked cooling effects |
	state := aBuild ruleStateFor: self origin: aVest.
	previousTarget := state ifNotNil: [ :presentValue | presentValue key ].
	marked := self
			markOn: anEvent
			state: state
			in: aBuild.
	(marked notNil and: [ marked ~~ previousTarget ])
		ifTrue: [ effects := OrderedCollection new.
			previousTarget
				ifNotNil: [ effects
						add: (CGGameplayEffect
								kind: #clearTagTeamMark
								target: previousTarget
								value: nil) ].
			effects
				add: (CGGameplayEffect
						kind: #markTagTeamTarget
						target: marked
						value: nil).
			^ effects ].
	cooling := self
			coolingGadgetsOn: anEvent
			state: state
			in: aBuild.
	cooling ifEmpty: [ ^ #() ].
	effects := cooling asOrderedCollection
			collect: [ :gadget | 
				CGGadgetCooldownReduction
					of: gadget
					seconds: 6
					token: (aBuild currentGadgetCooldownFor: gadget) resetToken ].
	effects
		add: (CGGameplayEffect
				kind: #clearTagTeamMark
				target: previousTarget
				value: nil).
	^ effects
]

{ #category : 'testing' }
CGTGTagTeamRule >> markOn: anEvent state: previousState in: aBuild [
	| readyAt |
	(anEvent kind == #gadgetDamagedEnemy
		and: [ anEvent target notNil and: [ aBuild includesEquippedGadget: anEvent source ] ])
		ifFalse: [ ^ nil ].
	readyAt := previousState ifNotNil: [ :presentValue | presentValue value ].
	(readyAt notNil and: [ anEvent time < readyAt ]) ifTrue: [ ^ nil ].
	^ anEvent target
]

{ #category : 'encounter state' }
CGTGTagTeamRule >> nextStateAfter: anEvent state: previousState in: aBuild origin: aVest [
	| marked |
	marked := self
			markOn: anEvent
			state: previousState
			in: aBuild.
	marked ifNotNil: [ ^ marked -> nil ].
	(self
		coolingGadgetsOn: anEvent
		state: previousState
		in: aBuild) ifNotEmpty: [ ^ nil -> (anEvent time + 4) ].
	^ previousState
]
