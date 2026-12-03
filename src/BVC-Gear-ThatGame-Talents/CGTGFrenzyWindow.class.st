"
The bonus and expiry fixed by the confirmed reload that activated Frenzy.
"
Class {
	#name : 'CGTGFrenzyWindow',
	#superclass : 'Object',
	#instVars : [
		'bonus',
		'expiresAt'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'instance creation' }
CGTGFrenzyWindow class >> bonus: aBonus expiresAt: expiration [
	^ self new initializeBonus: aBonus expiresAt: expiration
]

{ #category : 'accessing' }
CGTGFrenzyWindow >> bonus [
	^ bonus
]

{ #category : 'initialization' }
CGTGFrenzyWindow >> initializeBonus: aBonus expiresAt: expiration [
	bonus := aBonus.
	expiresAt := expiration.
	^ self
]

{ #category : 'testing' }
CGTGFrenzyWindow >> isActiveAt: aTime [
	^ aTime < expiresAt
]
