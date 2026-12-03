Class {
	#name : 'CGTGSignatureAmmoRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'condition',
		'points',
		'recipientGroup',
		'excludesSignatureWeapon',
		'minimumDefeats'
	],
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'initialization' }
CGTGSignatureAmmoRule >> condition: aCondition points: aCount for: aGroup excludesSignatureWeapon: excludes minimumDefeats: aMinimum [
	condition := aCondition.
	points := aCount.
	recipientGroup := aGroup.
	excludesSignatureWeapon := excludes.
	minimumDefeats := aMinimum
]

{ #category : 'gameplay' }
CGTGSignatureAmmoRule >> earnsPointsFor: anEvent in: aBuild origin: aPerk [
	| previous updated |
	(self matchesDefeat: anEvent in: aBuild) ifFalse: [ ^ false ].
	minimumDefeats = 1 ifTrue: [ ^ true ].
	previous := aBuild ruleStateFor: self origin: aPerk.
	updated := self newTargetsFor: anEvent following: previous.
	^ updated ~~ previous and: [ updated second size = minimumDefeats ]
]

{ #category : 'gameplay' }
CGTGSignatureAmmoRule >> effectsFor: anEvent in: aBuild origin: aPerk [
	| recipients |
	(self
		earnsPointsFor: anEvent
		in: aBuild
		origin: aPerk) ifFalse: [ ^ #() ].
	recipients := OrderedCollection new.
	(self recipientsFor: anEvent)
		do: [ :actor | (recipients identityIncludes: actor) ifFalse: [ recipients add: actor ] ].
	^ recipients
		collect: [ :actor | 
			(CGGameplayEffect
				kind: #grantSignatureAmmoPoints
				target: actor
				value: points
				confirms: #signatureAmmoPointsGranted)
				combatMode: #pve;
				yourself ]
]

{ #category : 'gameplay' }
CGTGSignatureAmmoRule >> matchesDefeat: anEvent in: aBuild [
	(anEvent kind == #enemyDefeated
		and: [ (aBuild combatModeForEvent: anEvent) == #pve
				and: [ anEvent isWearerDefeatIn: aBuild ] ]) ifFalse: [ ^ false ].
	excludesSignatureWeapon
		ifTrue: [ (anEvent factAt: #defeatingItem)
				ifNil: [ ^ false ]
				ifNotNil: [ :item | item type isSignatureWeaponType ifTrue: [ ^ false ] ] ].
	^ self meetsConditionFor: anEvent
]

{ #category : 'gameplay' }
CGTGSignatureAmmoRule >> meetsConditionFor: anEvent [
	^ condition
		caseOf: {[ #headshot ] -> [ anEvent wasHeadshot ].
				[ #statusAffected ] -> [ (anEvent factAt: #targetStatusAffected) == true ].
				[ #hostileDevice ]
					-> [ #(drone skillProxy robotics) includes: (anEvent factAt: #targetKind) ].
				[ #heldTrigger ] -> [ (anEvent factAt: #defeatingItem) item isWeapon ].
				[ #explosive ] -> [ (anEvent factAt: #explosive) == true ].
				[ #nearby ]
					-> [ (anEvent factAt: #distanceMetres)
							ifNil: [ false ]
							ifNotNil: [ :distance | distance <= 10 ] ]}
]

{ #category : 'gameplay' }
CGTGSignatureAmmoRule >> newTargetsFor: anEvent following: previous [
	| sequence enemies target |
	sequence := anEvent factAt: #attackSequence.
	sequence ifNil: [ ^ previous ].
	enemies := (previous notNil and: [ previous first == sequence ])
			ifTrue: [ previous second ]
			ifFalse: [ IdentitySet new ].
	target := anEvent defeatedEnemy.
	(enemies includes: target) ifTrue: [ ^ previous ].
	^ {sequence.
		enemies copy
			add: target;
			yourself}
]

{ #category : 'gameplay' }
CGTGSignatureAmmoRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aPerk [
	(minimumDefeats > 1 and: [ self matchesDefeat: anEvent in: aBuild ])
		ifTrue: [ ^ self newTargetsFor: anEvent following: previous ].
	^ previous
]

{ #category : 'gameplay' }
CGTGSignatureAmmoRule >> recipientsFor: anEvent [
	| wearer |
	wearer := anEvent defeatCreditActor.
	recipientGroup == #personal
		ifTrue: [ ^ wearer ifNil: [ #() ] ifNotNil: [ {wearer} ] ].
	^ ((anEvent factAt: #partyMembers) ifNil: [ #() ])
		reject: [ :member | member == wearer ]
]
