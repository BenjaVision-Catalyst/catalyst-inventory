"
Amplifies weapon damage for each complete distance interval.
"
Class {
	#name : 'CGTGRangerRule',
	#superclass : 'CGTGWeaponDamageTalentRule',
	#instVars : [
		'distanceStepMetres'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'stats' }
CGTGRangerRule >> damageBonusFor: facts [
	^ facts distanceMetres
		ifNil: [ 0 ]
		ifNotNil: [ :distance | (distance / distanceStepMetres) floor * magnitude ]
]

{ #category : 'configuring' }
CGTGRangerRule >> distanceStepMetres: metres [
	self requireCatalogDraft.
	CGAttributeValue validateMagnitude: metres.
	metres <= 0 ifTrue: [ self error: 'The distance step must be positive' ].
	distanceStepMetres := metres
]
