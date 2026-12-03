"
Amplifies weapon damage for each complete distance interval.
"
Class {
	#name : 'CGThatGameRangerRule',
	#superclass : 'CGThatGameWeaponDamageTalentRule',
	#instVars : [
		'distanceStepMetres'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'stats' }
CGThatGameRangerRule >> damageBonusFor: facts [
	^ facts distanceMetres
		ifNil: [ 0 ]
		ifNotNil: [ :distance | (distance / distanceStepMetres) floor * magnitude ]
]

{ #category : 'configuring' }
CGThatGameRangerRule >> distanceStepMetres: metres [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: metres.
	metres <= 0 ifTrue: [ self error: 'The distance step must be positive' ].
	distanceStepMetres := metres
]
