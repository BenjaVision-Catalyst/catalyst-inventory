"
Burn and movement-speed multiplier applied together to a surviving target of The Trap.
"
Class {
	#name : 'CITrapApplication',
	#superclass : 'CFObject',
	#instVars : [
		'burn',
		'movementSpeedMultiplier'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CITrapApplication class >> burn: application movementSpeedMultiplier: multiplier [
	^ self new initializeBurn: application movementSpeedMultiplier: multiplier
]

{ #category : 'accessing' }
CITrapApplication >> burn [
	^ burn
]

{ #category : 'descriptions' }
CITrapApplication >> burnDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #burn;
		label: 'Burn application';
		classes: {CICombatStatusApplication};
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CITrapApplication >> initializeBurn: application movementSpeedMultiplier: multiplier [
	burn := application.
	movementSpeedMultiplier := multiplier.
	^ self
]

{ #category : 'accessing' }
CITrapApplication >> movementSpeedMultiplier [
	^ movementSpeedMultiplier
]

{ #category : 'descriptions' }
CITrapApplication >> movementSpeedMultiplierDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #movementSpeedMultiplier;
		label: 'Movement Speed multiplier';
		beReadOnly;
		yourself
]
