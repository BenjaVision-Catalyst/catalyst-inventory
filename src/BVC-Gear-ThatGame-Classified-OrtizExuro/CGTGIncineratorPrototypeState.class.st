Class {
	#name : 'CGTGIncineratorPrototypeState',
	#superclass : 'CFObject',
	#instVars : [
		'turrets',
		'burns',
		'burnMode'
	],
	#category : 'BVC-Gear-ThatGame-Classified-OrtizExuro',
	#package : 'BVC-Gear-ThatGame-Classified-OrtizExuro'
}

{ #category : 'burning' }
CGTGIncineratorPrototypeState >> burn: anEnemy until: expiry [
	burns at: anEnemy put: expiry
]

{ #category : 'burning' }
CGTGIncineratorPrototypeState >> expireAt: aTime mode: aMode [
	burnMode == aMode
		ifTrue: [ burns := burns select: [ :expiry | aTime < expiry ] ]
		ifFalse: [ burns removeAll.
			burnMode := aMode ]
]

{ #category : 'initialization' }
CGTGIncineratorPrototypeState >> initialize [
	super initialize.
	turrets := #().
	burns := IdentityDictionary new
]

{ #category : 'testing' }
CGTGIncineratorPrototypeState >> isBurning: anEnemy at: aTime mode: aMode [
	^ (aMode == burnMode and: [ anEnemy notNil ])
		and: [ aTime < (burns at: anEnemy ifAbsent: [ ^ false ]) ]
]

{ #category : 'testing' }
CGTGIncineratorPrototypeState >> isEmpty [
	^ turrets isEmpty and: [ burns isEmpty ]
]

{ #category : 'copying' }
CGTGIncineratorPrototypeState >> postCopy [
	super postCopy.
	burns := burns copy
]

{ #category : 'burning' }
CGTGIncineratorPrototypeState >> removeBurnOn: anEnemy [
	burns removeKey: anEnemy ifAbsent: [  ]
]

{ #category : 'accessing' }
CGTGIncineratorPrototypeState >> turrets [
	^ turrets
]

{ #category : 'accessing' }
CGTGIncineratorPrototypeState >> turrets: activeTurrets [
	turrets := activeTurrets asArray
]
