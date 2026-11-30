"
Temporary armor requested when Full Stop consumes its stacks on reload.
"
Class {
	#name : 'CIFullStopArmor',
	#superclass : 'CFObject',
	#instVars : [
		'maximumArmorFraction',
		'durationSeconds'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIFullStopArmor class >> maximumArmorFraction: fraction durationSeconds: seconds [
	^ self new initializeMaximumArmorFraction: fraction durationSeconds: seconds
]

{ #category : 'accessing' }
CIFullStopArmor >> durationSeconds [
	^ durationSeconds
]

{ #category : 'descriptions' }
CIFullStopArmor >> durationSecondsDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #durationSeconds;
		label: 'Temporary armor duration (seconds)';
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIFullStopArmor >> initializeMaximumArmorFraction: fraction durationSeconds: seconds [
	maximumArmorFraction := fraction.
	durationSeconds := seconds.
	^ self
]

{ #category : 'accessing' }
CIFullStopArmor >> maximumArmorFraction [
	^ maximumArmorFraction
]

{ #category : 'descriptions' }
CIFullStopArmor >> maximumArmorFractionDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #maximumArmorFraction;
		label: 'Maximum armor fraction';
		beReadOnly;
		yourself
]
