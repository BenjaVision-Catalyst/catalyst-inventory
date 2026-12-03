"
An immutable snapshot of one active Tenacity window.
"
Class {
	#name : 'CGTGTenacityWindow',
	#superclass : 'CFObject',
	#instVars : [
		'expiresAt',
		'delayFraction',
		'deferredDamage',
		'kills',
		'recipient'
	],
	#category : 'BVC-Gear-ThatGame-AssaultRifles',
	#package : 'BVC-Gear-ThatGame-AssaultRifles'
}

{ #category : 'instance creation' }
CGTGTenacityWindow class >> endingAt: aTime [
	^ self new
		initializeExpiresAt: aTime
		delayFraction: 0.40
		deferredDamage: 0
		kills: 0
		recipient: nil
]

{ #category : 'encounter state' }
CGTGTenacityWindow >> addingDelay: increase withDefeat: aBoolean [
	^ self class new
		initializeExpiresAt: expiresAt
		delayFraction: (delayFraction + increase min: 0.80)
		deferredDamage: deferredDamage
		kills: (aBoolean ifTrue: [ kills + 1 min: 3 ] ifFalse: [ kills ])
		recipient: recipient
]

{ #category : 'evaluation' }
CGTGTenacityWindow >> damageDue [
	^ deferredDamage * (3 - kills max: 0) / 3
]

{ #category : 'evaluation' }
CGTGTenacityWindow >> damageToDefer: amount [
	^ amount * delayFraction
]

{ #category : 'accessing' }
CGTGTenacityWindow >> deferredDamage [
	^ deferredDamage
]

{ #category : 'encounter state' }
CGTGTenacityWindow >> deferring: damage for: aRecipient [
	^ self class new
		initializeExpiresAt: expiresAt
		delayFraction: delayFraction
		deferredDamage: deferredDamage + damage
		kills: kills
		recipient: aRecipient
]

{ #category : 'initialization' }
CGTGTenacityWindow >> initializeExpiresAt: aTime delayFraction: aFraction deferredDamage: amount kills: count recipient: aRecipient [
	expiresAt := aTime.
	delayFraction := aFraction.
	deferredDamage := amount.
	kills := count.
	recipient := aRecipient.
	^ self
]

{ #category : 'testing' }
CGTGTenacityWindow >> isActiveAt: aTime [
	^ aTime < expiresAt
]

{ #category : 'accessing' }
CGTGTenacityWindow >> recipient [
	^ recipient
]
