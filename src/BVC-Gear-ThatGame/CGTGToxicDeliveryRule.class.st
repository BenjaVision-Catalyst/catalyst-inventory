Class {
	#name : 'CGTGToxicDeliveryRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'statusEffectsRule'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'validation' }
CGTGToxicDeliveryRule >> catalogDependencies [
	^ {statusEffectsRule}
]

{ #category : 'gameplay' }
CGTGToxicDeliveryRule >> effectsFor: anEvent in: aBuild origin: aMask [
	| wearer grenadeDamage context statusBonus |
	anEvent kind == #statusApplied ifFalse: [ ^ #() ].
	wearer := (anEvent factAt: #wearer) ifNil: [ ^ #() ].
	((anEvent factAt: #targetIsEnemy) == true
		and: [ anEvent target notNil
				and: [ anEvent source == wearer
						or: [ aBuild equippedItems identityIncludes: anEvent source ] ] ])
		ifFalse: [ ^ #() ].
	grenadeDamage := (anEvent factAt: #concussionGrenadeDamage) ifNil: [ ^ #() ].
	context := (CGStatContext sourceItem: nil recipient: wearer)
			combatMode: anEvent combatMode;
			yourself.
	statusBonus := (aBuild
			calculateStat: statusEffectsRule
			base: 0
			context: context) value.
	^ {CGDamageOverTimeEffect
			on: anEvent target
			totalDamage: grenadeDamage * 0.5 * (1 + statusBonus)
			overSeconds: 10}
]

{ #category : 'initialization' }
CGTGToxicDeliveryRule >> statusEffectsRule: aRule [
	statusEffectsRule := aRule
]
