"
A confirmed gameplay fact, with the exact issued effect that caused it when applicable.
"
Class {
	#name : 'CGGameplayEvent',
	#superclass : 'CFObject',
	#instVars : [
		'kind',
		'source',
		'target',
		'time',
		'cause'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGameplayEvent class >> confirmed: aKind source: aSource target: aTarget at: aTime [
	^ self
		confirmed: aKind
		source: aSource
		target: aTarget
		at: aTime
		cause: nil
]

{ #category : 'instance creation' }
CGGameplayEvent class >> confirmed: aKind source: aSource target: aTarget at: aTime cause: anEffect [
	^ self new
		initializeKind: aKind
		source: aSource
		target: aTarget
		time: aTime
		cause: anEffect
]

{ #category : 'validation' }
CGGameplayEvent class >> validateCombatMode: mode [
	(#(pve pvp) includes: mode) ifFalse: [ self error: 'Expected PvE or PvP' ]
]

{ #category : 'validation' }
CGGameplayEvent class >> validateGadgetTier: tier [
	(tier isInteger and: [ tier between: 0 and: 6 ])
		ifFalse: [ self error: 'Expected an effective gadget tier from zero to six' ]
]

{ #category : 'validation' }
CGGameplayEvent class >> validateTime: aTime [
	(aTime isNumber
		and: [ aTime isFloat not or: [ aTime isNaN not and: [ aTime isInfinite not ] ] ])
		ifFalse: [ self error: 'A confirmed gameplay event needs a finite time' ]
]

{ #category : 'accessing' }
CGGameplayEvent >> cause [
	^ cause
]

{ #category : 'descriptions' }
CGGameplayEvent >> causeDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #cause;
		label: 'Causing effect';
		classes: {CGGameplayEffect};
		priority: 50;
		beReadOnly;
		yourself
]

{ #category : 'facts' }
CGGameplayEvent >> combatMode [
	^ (self factAt: #combatMode) ifNil: [ #pve ]
]

{ #category : 'confirmation' }
CGGameplayEvent >> confirmationTarget [
	^ self source
]

{ #category : 'gameplay' }
CGGameplayEvent >> defeatCountIn: aBuild [
	^ (self defeatedEnemiesIn: aBuild) size
]

{ #category : 'gameplay' }
CGGameplayEvent >> defeatCreditActor [
	^ (self factAt: #attacker)
		ifNil: [ (self factAt: #wearerArmor) ifNotNil: [ :presentValue | presentValue wearer ] ]
]

{ #category : 'gameplay' }
CGGameplayEvent >> defeatedEnemiesIn: aBuild [
	^ (self isWearerDefeatIn: aBuild)
		ifTrue: [ {self defeatedEnemy} ]
		ifFalse: [ #() ]
]

{ #category : 'gameplay observations' }
CGGameplayEvent >> defeatedEnemy [
	^ nil
]

{ #category : 'gameplay' }
CGGameplayEvent >> encounterEffectsIn: aBuild [
	^ #()
]

{ #category : 'facts' }
CGGameplayEvent >> factAt: aName [
	^ nil
]

{ #category : 'gameplay observations' }
CGGameplayEvent >> hasEligibleCompanionWithin: metres [
	^ false
]

{ #category : 'gameplay observations' }
CGGameplayEvent >> hitEnemy [
	^ self kind == #weaponHit
		and: [ self target notNil and: [ (self factAt: #targetIsEnemy) ~~ false ] ]
]

{ #category : 'initialization' }
CGGameplayEvent >> initializeKind: aKind source: aSource target: aTarget time: aTime cause: anEffect [
	aKind isSymbol
		ifFalse: [ self error: 'A gameplay event needs a symbolic kind' ].
	self class validateTime: aTime.
	(anEffect isNil or: [ anEffect isKindOf: CGGameplayEffect ])
		ifFalse: [ self error: 'A follow-on cause must be a gameplay effect' ].
	kind := aKind.
	source := aSource.
	target := aTarget.
	time := aTime.
	cause := anEffect.
	^ self
]

{ #category : 'weapon events' }
CGGameplayEvent >> isMagazineLoad [
	^ false
]

{ #category : 'testing' }
CGGameplayEvent >> isSignatureAmmoPoints [
	^ false
]

{ #category : 'facts' }
CGGameplayEvent >> isWeaponDefeatFrom: aWeapon [
	^ self kind == #weaponHit
		and: [ self source == aWeapon
				and: [ self target notNil and: [ (self factAt: #defeatedTarget) == true ] ] ]
]

{ #category : 'gameplay observations' }
CGGameplayEvent >> isWearerDefeatIn: aBuild [
	^ (self factAt: #wearerDefeat) == true and: [ self defeatedEnemy notNil ]
]

{ #category : 'gameplay observations' }
CGGameplayEvent >> isWearerHeadshotDefeatIn: aBuild [
	^ false
]

{ #category : 'accessing' }
CGGameplayEvent >> itemUseAmount [
	^ nil
]

{ #category : 'accessing' }
CGGameplayEvent >> kind [
	^ kind
]

{ #category : 'descriptions' }
CGGameplayEvent >> kindDescription [
	<magritteDescription>
	^ MASymbolDescription new
		accessor: #kind;
		label: 'Event kind';
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'weapon events' }
CGGameplayEvent >> missedFromCover [
	^ false
]

{ #category : 'testing' }
CGGameplayEvent >> missedShot [
	^ false
]

{ #category : 'gameplay observations' }
CGGameplayEvent >> nearbyEnemiesOf: anActor [
	^ nil
]

{ #category : 'gameplay' }
CGGameplayEvent >> settleSignatureAmmoIn: aBuild [
	^ #()
]

{ #category : 'weapon events' }
CGGameplayEvent >> shotHitEnemy [
	^ false
]

{ #category : 'validation' }
CGGameplayEvent >> snapshotDistances: someDistances [
	| known |
	known := IdentitySet new.
	^ someDistances asArray
		collect: [ :entry | 
			| actor distance |
			actor := entry key.
			distance := entry value.
			CGAttributeValue validateMagnitude: distance.
			(actor isNil or: [ (known includes: actor) or: [ distance < 0 ] ])
				ifTrue: [ self error: 'Expected distinct nearby recipients and nonnegative distances' ].
			known add: actor.
			actor -> distance ]
]

{ #category : 'accessing' }
CGGameplayEvent >> source [
	^ source
]

{ #category : 'descriptions' }
CGGameplayEvent >> sourceDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #source;
		label: 'Event source';
		classes: {Object};
		priority: 30;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGGameplayEvent >> target [
	^ target
]

{ #category : 'descriptions' }
CGGameplayEvent >> targetDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #target;
		label: 'Event target';
		classes: {Object};
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGGameplayEvent >> time [
	^ time
]

{ #category : 'descriptions' }
CGGameplayEvent >> timeDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #time;
		label: 'Time';
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'gameplay observations' }
CGGameplayEvent >> wasHeadshot [
	^ (self factAt: #headshot) == true or: [ (self factAt: #hitZone) == #head ]
]

{ #category : 'weapon events' }
CGGameplayEvent >> weaponSwap [
	^ nil
]
