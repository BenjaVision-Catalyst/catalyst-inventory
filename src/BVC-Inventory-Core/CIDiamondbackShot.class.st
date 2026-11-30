"
Critical-hit guarantee and damage multiplier for a Diamondback shot.
"
Class {
	#name : 'CIDiamondbackShot',
	#superclass : 'CFObject',
	#instVars : [
		'guaranteedCritical',
		'damageMultiplier'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIDiamondbackShot class >> guaranteedCritical: guaranteed damageMultiplier: multiplier [
	^ self new
		initializeGuaranteedCritical: guaranteed
		damageMultiplier: multiplier
]

{ #category : 'accessing' }
CIDiamondbackShot >> damageMultiplier [
	^ damageMultiplier
]

{ #category : 'descriptions' }
CIDiamondbackShot >> damageMultiplierDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #damageMultiplier;
		label: 'Damage multiplier';
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIDiamondbackShot >> guaranteedCritical [
	^ guaranteedCritical
]

{ #category : 'descriptions' }
CIDiamondbackShot >> guaranteedCriticalDescription [
	<magritteDescription>
	^ MABooleanDescription new
		accessor: #guaranteedCritical;
		label: 'Guaranteed critical hit';
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIDiamondbackShot >> initializeGuaranteedCritical: guaranteed damageMultiplier: multiplier [
	guaranteedCritical := guaranteed.
	damageMultiplier := multiplier.
	^ self
]
