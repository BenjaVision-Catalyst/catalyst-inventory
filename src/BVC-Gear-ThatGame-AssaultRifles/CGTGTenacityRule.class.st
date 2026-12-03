"
Defers part of the wearer’s damage during Eagle Bearer’s Tenacity window.
"
Class {
	#name : 'CGTGTenacityRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-AssaultRifles',
	#package : 'BVC-Gear-ThatGame-AssaultRifles'
}

{ #category : 'testing' }
CGTGTenacityRule >> anyWindowActiveIn: aBuild at: aTime [
	aBuild
		gameplayRulesFor: aBuild setActivations
		do: [ :rule :origin | 
			rule class == self class
				ifTrue: [ (aBuild ruleStateFor: rule origin: origin)
						ifNotNil: [ :window | (window isActiveAt: aTime) ifTrue: [ ^ true ] ] ] ].
	^ false
]

{ #category : 'evaluation' }
CGTGTenacityRule >> damageToDeferFrom: anEvent window: aWindow [
	(anEvent kind == #incomingDamage
		and: [ aWindow recipient isNil or: [ aWindow recipient == anEvent target ] ])
		ifFalse: [ ^ 0 ].
	^ aWindow damageToDefer: (anEvent factAt: #damage)
]

{ #category : 'evaluation' }
CGTGTenacityRule >> delayIncreaseFrom: anEvent origin: aWeapon [
	| zone headshot |
	(anEvent source == aWeapon and: [ anEvent target notNil ]) ifFalse: [ ^ 0 ].
	zone := anEvent factAt: #hitZone.
	headshot := anEvent factAt: #headshot.
	(zone == #head or: [ zone isNil and: [ headshot == true ] ]) ifTrue: [ ^ 0.05 ].
	(zone == #body or: [ zone isNil and: [ headshot == false ] ])
		ifTrue: [ ^ 0.01 ].
	^ 0
]

{ #category : 'evaluation' }
CGTGTenacityRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| window amount |
	window := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	(window isActiveAt: anEvent time)
		ifFalse: [ window deferredDamage = 0 ifTrue: [ ^ #() ].
			^ {CGGameplayEffect
					kind: #settleDeferredDamage
					target: window recipient
					value: window damageDue
					confirms: #deferredDamageSettled} ].
	amount := self damageToDeferFrom: anEvent window: window.
	amount = 0 ifTrue: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #deferDamage
			target: anEvent target
			value: amount}
]

{ #category : 'encounter state' }
CGTGTenacityRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aWeapon [
	| time |
	time := anEvent time.
	(previous notNil and: [ previous isActiveAt: time ])
		ifTrue: [ ^ self
				update: previous
				with: anEvent
				in: aBuild
				origin: aWeapon ].
	((anEvent isWeaponDefeatFrom: aWeapon)
		and: [ (anEvent factAt: #headshot) == true
				and: [ (aBuild includesEquippedWeapon: aWeapon)
						and: [ (self anyWindowActiveIn: aBuild at: time) not ] ] ])
		ifTrue: [ ^ CGTGTenacityWindow endingAt: time + 15 ].
	^ nil
]

{ #category : 'encounter state' }
CGTGTenacityRule >> receivesEventsWhileUnequipped [
	^ true
]

{ #category : 'encounter state' }
CGTGTenacityRule >> update: window with: anEvent in: aBuild origin: aWeapon [
	| deferred defeat increase |
	deferred := self damageToDeferFrom: anEvent window: window.
	deferred > 0 ifTrue: [ ^ window deferring: deferred for: anEvent target ].
	anEvent kind == #weaponHit ifFalse: [ ^ window ].
	defeat := (aBuild includesEquippedWeapon: anEvent source)
			and: [ anEvent isWeaponDefeatFrom: anEvent source ].
	increase := self delayIncreaseFrom: anEvent origin: aWeapon.
	(increase = 0 and: [ defeat not ]) ifTrue: [ ^ window ].
	^ window addingDelay: increase withDefeat: defeat
]
