"
The source item and recipient for one Gear stat query.
"
Class {
	#name : 'CGStatContext',
	#superclass : 'CFObject',
	#instVars : [
		'sourceItem',
		'recipient',
		'combatMode',
		'damageLayer',
		'inCover',
		'targetStatusSet',
		'wearerArmor',
		'wearerBonusArmorFraction',
		'damageTarget',
		'targetKind'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGStatContext class >> sourceItem: anItem recipient: aRecipient [
	^ self new initializeSourceItem: anItem recipient: aRecipient
]

{ #category : 'accessing' }
CGStatContext >> attackingActor [
	^ nil
]

{ #category : 'accessing' }
CGStatContext >> combatMode [
	^ combatMode
]

{ #category : 'accessing' }
CGStatContext >> combatMode: aMode [
	(#(pve pvp) includes: aMode)
		ifFalse: [ self error: 'Expected PvE or PvP for a gear stat query' ].
	combatMode := aMode
]

{ #category : 'damage facts' }
CGStatContext >> damageLayer [
	^ damageLayer
]

{ #category : 'damage facts' }
CGStatContext >> damageLayer: aLayer [
	(#(armor armorPlate health) includes: aLayer)
		ifFalse: [ self error: 'Expected armor, armor plate, or health damage' ].
	damageLayer := aLayer
]

{ #category : 'accessing' }
CGStatContext >> damageTarget [
	^ damageTarget
]

{ #category : 'accessing' }
CGStatContext >> damageTarget: anActor [
	damageTarget := anActor
]

{ #category : 'accessing' }
CGStatContext >> distanceFromAttackingEnemy [
	^ nil
]

{ #category : 'accessing' }
CGStatContext >> effectiveCombatMode [
	^ self combatMode ifNil: [ #pve ]
]

{ #category : 'accessing' }
CGStatContext >> gadgetTier [
	^ nil
]

{ #category : 'accessing' }
CGStatContext >> grenadeTargetCount [
	^ 0
]

{ #category : 'movement facts' }
CGStatContext >> inCover [
	^ inCover == true
]

{ #category : 'movement facts' }
CGStatContext >> inCover: aBoolean [
	(#(true false) includes: aBoolean)
		ifFalse: [ self error: 'Expected a confirmed cover fact' ].
	inCover := aBoolean
]

{ #category : 'initialization' }
CGStatContext >> initializeSourceItem: anItem recipient: aRecipient [
	(anItem isNil
		or: [ (anItem isKindOf: CGItemInstance) and: [ anItem item notNil ] ])
		ifFalse: [ self error: 'Expected a realized source item for the stat query' ].
	sourceItem := anItem.
	recipient := aRecipient.
	^ self
]

{ #category : 'testing' }
CGStatContext >> isIncomingGadgetDamage [
	^ false
]

{ #category : 'movement facts' }
CGStatContext >> otherMovementBonusActive [
	^ nil
]

{ #category : 'accessing' }
CGStatContext >> recipient [
	^ recipient
]

{ #category : 'descriptions' }
CGStatContext >> recipientDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #recipient;
		label: 'Recipient';
		classes: {Object};
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGStatContext >> sourceItem [
	^ sourceItem
]

{ #category : 'descriptions' }
CGStatContext >> sourceItemDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #sourceItem;
		label: 'Source item';
		classes: {CGItemInstance};
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CGStatContext >> sourceType [
	^ sourceItem ifNotNil: [ :presentValue | presentValue type ]
]

{ #category : 'target facts' }
CGStatContext >> targetHasStatus: aStatus [
	^ self targetStatusSet
		ifNil: [ false ]
		ifNotNil: [ :statuses | statuses includes: aStatus ]
]

{ #category : 'accessing' }
CGStatContext >> targetKind [
	^ targetKind
]

{ #category : 'accessing' }
CGStatContext >> targetKind: aKind [
	targetKind := aKind
]

{ #category : 'private - target facts' }
CGStatContext >> targetStatusSet [
	^ targetStatusSet
]

{ #category : 'target facts' }
CGStatContext >> targetStatuses: someStatuses [
	| statuses |
	statuses := Set new.
	someStatuses
		do: [ :status | 
			status isSymbol ifFalse: [ self error: 'Expected a target status symbol' ].
			statuses add: status ].
	targetStatusSet := statuses
]

{ #category : 'weapon context' }
CGStatContext >> weaponContext [
	^ nil
]

{ #category : 'armor facts' }
CGStatContext >> wearerArmor [
	^ wearerArmor
]

{ #category : 'armor facts' }
CGStatContext >> wearerArmor: anArmorSnapshot [
	(anArmorSnapshot isNil or: [ anArmorSnapshot class == CGArmorSnapshot ])
		ifFalse: [ self error: 'Expected the wearer’s confirmed regular armor' ].
	wearerArmor := anArmorSnapshot
]

{ #category : 'accessing' }
CGStatContext >> wearerBonusArmorFraction [
	^ wearerBonusArmorFraction ifNil: [ 0 ]
]

{ #category : 'accessing' }
CGStatContext >> wearerBonusArmorFraction: aFraction [
	CGAttributeValue validateMagnitude: aFraction.
	aFraction < 0
		ifTrue: [ self error: 'Expected a nonnegative wearer bonus armor fraction' ].
	wearerBonusArmorFraction := aFraction
]
