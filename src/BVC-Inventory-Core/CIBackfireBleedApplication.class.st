"
A self-bleed from reloading Backfire, with the armor damage fraction fixed at reload.
"
Class {
	#name : 'CIBackfireBleedApplication',
	#superclass : 'CICombatStatusApplication',
	#instVars : [
		'armorDamageFraction'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIBackfireBleedApplication class >> owner: ownerId durationSeconds: seconds armorDamageFraction: fraction [
	^ self new
		initializeOwner: ownerId
		durationSeconds: seconds
		armorDamageFraction: fraction
]

{ #category : 'accessing' }
CIBackfireBleedApplication >> armorDamageFraction [
	^ armorDamageFraction
]

{ #category : 'descriptions' }
CIBackfireBleedApplication >> armorDamageFractionDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #armorDamageFraction;
		label: 'Armor damage fraction';
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'descriptions' }
CIBackfireBleedApplication >> durationSecondsDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #durationSeconds;
		label: 'Duration (seconds)';
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIBackfireBleedApplication >> initializeOwner: ownerId durationSeconds: seconds armorDamageFraction: fraction [
	self
		initializeStatus: #bleed
		target: ownerId
		durationSeconds: seconds.
	armorDamageFraction := fraction.
	^ self
]

{ #category : 'descriptions' }
CIBackfireBleedApplication >> targetIdentifierDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #targetIdentifier;
		label: 'Owner identifier';
		priority: 10;
		beReadOnly;
		yourself
]
