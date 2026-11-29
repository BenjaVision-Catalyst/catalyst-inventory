"
One application of Pestilence damage over time, with its original damage and encounter expiry.
"
Class {
	#name : 'CIPlagueDamageStack',
	#superclass : 'CFObject',
	#instVars : [
		'damage',
		'expiresAt'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIPlagueDamageStack class >> damage: amount expiresAt: seconds [
	^ self new initializeDamage: amount expiresAt: seconds
]

{ #category : 'accessing' }
CIPlagueDamageStack >> damage [
	^ damage
]

{ #category : 'descriptions' }
CIPlagueDamageStack >> damageDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #damage;
		label: 'Total damage';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIPlagueDamageStack >> expiresAt [
	^ expiresAt
]

{ #category : 'descriptions' }
CIPlagueDamageStack >> expiresAtDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #expiresAt;
		label: 'Expiry (seconds)';
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIPlagueDamageStack >> initializeDamage: amount expiresAt: seconds [
	damage := amount.
	expiresAt := seconds.
	^ self
]
