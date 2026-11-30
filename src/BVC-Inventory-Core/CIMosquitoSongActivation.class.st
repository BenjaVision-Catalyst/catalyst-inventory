"
Timed forced targeting and armor damage amplification from Mosquito Song.
"
Class {
	#name : 'CIMosquitoSongActivation',
	#superclass : 'CFObject',
	#instVars : [
		'targetIdentifier',
		'forcedAgentIdentifier',
		'expiresAt',
		'armorDamageMultiplier'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIMosquitoSongActivation class >> target: targetId forcedAgent: agentId expiresAt: seconds armorDamageMultiplier: multiplier [
	^ self new
		initializeTarget: targetId
		forcedAgent: agentId
		expiresAt: seconds
		armorDamageMultiplier: multiplier
]

{ #category : 'accessing' }
CIMosquitoSongActivation >> armorDamageMultiplier [
	^ armorDamageMultiplier
]

{ #category : 'descriptions' }
CIMosquitoSongActivation >> armorDamageMultiplierDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #armorDamageMultiplier;
		label: 'Armor and plating damage multiplier';
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIMosquitoSongActivation >> damageMultiplierForLayer: layer at: seconds [
	^ (seconds < expiresAt and: [ #(armor armorPlating) includes: layer ])
		ifTrue: [ armorDamageMultiplier ]
		ifFalse: [ 1 ]
]

{ #category : 'accessing' }
CIMosquitoSongActivation >> expiresAt [
	^ expiresAt
]

{ #category : 'descriptions' }
CIMosquitoSongActivation >> expiresAtDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #expiresAt;
		label: 'Effect expires at (seconds)';
		beReadOnly;
		yourself
]

{ #category : 'combat' }
CIMosquitoSongActivation >> forcedAgentAt: seconds [
	^ seconds < expiresAt ifTrue: [ self forcedAgentIdentifier ]
]

{ #category : 'accessing' }
CIMosquitoSongActivation >> forcedAgentIdentifier [
	^ forcedAgentIdentifier copy
]

{ #category : 'descriptions' }
CIMosquitoSongActivation >> forcedAgentIdentifierDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #forcedAgentIdentifier;
		label: 'Forced target agent identifier';
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIMosquitoSongActivation >> initializeTarget: targetId forcedAgent: agentId expiresAt: seconds armorDamageMultiplier: multiplier [
	targetIdentifier := targetId copy.
	forcedAgentIdentifier := agentId copy.
	expiresAt := seconds.
	armorDamageMultiplier := multiplier.
	^ self
]

{ #category : 'accessing' }
CIMosquitoSongActivation >> targetIdentifier [
	^ targetIdentifier copy
]

{ #category : 'descriptions' }
CIMosquitoSongActivation >> targetIdentifierDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #targetIdentifier;
		label: 'Target identifier';
		beReadOnly;
		yourself
]
