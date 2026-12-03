Class {
	#name : 'CGIncomingDamageStatContext',
	#superclass : 'CGStatContext',
	#instVars : [
		'distanceFromAttackingEnemy',
		'attackingActor',
		'incomingGadgetDamage'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGIncomingDamageStatContext class >> recipient: aRecipient enemyDistanceMetres: distance [
	^ (self sourceItem: nil recipient: aRecipient)
		distanceFromAttackingEnemy: distance;
		yourself
]

{ #category : 'accessing' }
CGIncomingDamageStatContext >> attackingActor [
	^ attackingActor
]

{ #category : 'accessing' }
CGIncomingDamageStatContext >> attackingActor: anActor [
	attackingActor := anActor
]

{ #category : 'accessing' }
CGIncomingDamageStatContext >> distanceFromAttackingEnemy [
	^ distanceFromAttackingEnemy
]

{ #category : 'accessing' }
CGIncomingDamageStatContext >> distanceFromAttackingEnemy: distance [
	CGAttributeValue validateMagnitude: distance.
	distance < 0
		ifTrue: [ self error: 'Expected a nonnegative distance to the attacking enemy' ].
	distanceFromAttackingEnemy := distance
]

{ #category : 'accessing' }
CGIncomingDamageStatContext >> incomingGadgetDamage: aBoolean [
	(aBoolean == true or: [ aBoolean == false ])
		ifFalse: [ self error: 'Expected a confirmed gadget damage flag' ].
	incomingGadgetDamage := aBoolean
]

{ #category : 'testing' }
CGIncomingDamageStatContext >> isIncomingGadgetDamage [
	^ incomingGadgetDamage == true
]
