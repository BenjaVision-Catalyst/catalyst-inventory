Class {
	#name : 'CGTGSupplyLineRule',
	#superclass : 'CGTGReserveAmmoRule',
	#category : 'BVC-Gear-ThatGame-Specialization-Gunner',
	#package : 'BVC-Gear-ThatGame-Specialization-Gunner'
}

{ #category : 'gameplay' }
CGTGSupplyLineRule >> grantsFor: ticks observation: anObservation in: aBuild [
	| actor members grants |
	actor := anObservation source.
	members := anObservation factAt: #coverRecipients.
	members
		ifNil: [ members := ((anObservation factAt: #alliedDistances) ifNil: [ #() ])
					collect: #key ].
	grants := OrderedCollection
			with: actor -> (CGReserveAmmoGrant capacityFraction: ticks * 0.10).
	members
		do: [ :member | 
			(grants anySatisfy: [ :existing | existing key == member ])
				ifFalse: [ grants add: member -> (CGReserveAmmoGrant capacityFraction: ticks * 0.05) ] ].
	^ grants
]

{ #category : 'timing' }
CGTGSupplyLineRule >> initialAccrualAt: anObservation selectionConfirmedAt: aTime [
	^ (aTime ifNil: [ anObservation time ]) + self intervalSeconds
]

{ #category : 'timing' }
CGTGSupplyLineRule >> intervalSeconds [
	^ 60
]

{ #category : 'timing' }
CGTGSupplyLineRule >> isEligibleIn: anObservation [
	^ true
]

{ #category : 'gameplay' }
CGTGSupplyLineRule >> observationFor: anEvent in: aBuild [
	| cover proximity |
	(#(coverChanged proximityChanged) includes: anEvent kind) ifTrue: [ ^ anEvent ].
	cover := aBuild coverObservation.
	proximity := aBuild proximityObservation.
	cover ifNil: [ ^ proximity ].
	proximity ifNil: [ ^ cover ].
	^ cover time >= proximity time ifTrue: [ cover ] ifFalse: [ proximity ]
]
