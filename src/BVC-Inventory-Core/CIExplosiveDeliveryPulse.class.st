"
A scheduled explosion from a thrown Gadget, with the documented bounds relative to concussion grenade damage.
"
Class {
	#name : 'CIExplosiveDeliveryPulse',
	#superclass : 'CFObject',
	#instVars : [
		'deploymentIdentifier',
		'scheduledAt',
		'radiusMetres',
		'minimumDamageFraction',
		'maximumDamageFraction'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIExplosiveDeliveryPulse class >> deployment: id scheduledAt: seconds radiusMetres: radius damageFractionRange: bounds [
	^ self new
		initializeDeployment: id
		scheduledAt: seconds
		radiusMetres: radius
		damageFractionRange: bounds
]

{ #category : 'accessing' }
CIExplosiveDeliveryPulse >> deploymentIdentifier [
	^ deploymentIdentifier copy
]

{ #category : 'descriptions' }
CIExplosiveDeliveryPulse >> deploymentIdentifierDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #deploymentIdentifier;
		label: 'Gadget deployment';
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIExplosiveDeliveryPulse >> initializeDeployment: id scheduledAt: seconds radiusMetres: radius damageFractionRange: bounds [
	deploymentIdentifier := id copy.
	scheduledAt := seconds.
	radiusMetres := radius.
	minimumDamageFraction := bounds first.
	maximumDamageFraction := bounds second.
	^ self
]

{ #category : 'accessing' }
CIExplosiveDeliveryPulse >> maximumDamageFraction [
	^ maximumDamageFraction
]

{ #category : 'descriptions' }
CIExplosiveDeliveryPulse >> maximumDamageFractionDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #maximumDamageFraction;
		label: 'Maximum concussion grenade damage fraction';
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIExplosiveDeliveryPulse >> minimumDamageFraction [
	^ minimumDamageFraction
]

{ #category : 'descriptions' }
CIExplosiveDeliveryPulse >> minimumDamageFractionDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #minimumDamageFraction;
		label: 'Minimum concussion grenade damage fraction';
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIExplosiveDeliveryPulse >> radiusMetres [
	^ radiusMetres
]

{ #category : 'descriptions' }
CIExplosiveDeliveryPulse >> radiusMetresDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #radiusMetres;
		label: 'Explosion radius (metres)';
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIExplosiveDeliveryPulse >> scheduledAt [
	^ scheduledAt
]

{ #category : 'descriptions' }
CIExplosiveDeliveryPulse >> scheduledAtDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #scheduledAt;
		label: 'Explosion time (seconds)';
		beReadOnly;
		yourself
]
