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
		'damageLayer'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGStatContext class >> sourceItem: anItem recipient: aRecipient [
	^ self new initializeSourceItem: anItem recipient: aRecipient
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

{ #category : 'initialization' }
CGStatContext >> initializeSourceItem: anItem recipient: aRecipient [
	(anItem isNil
		or: [ (anItem isKindOf: CGItemInstance) and: [ anItem item notNil ] ])
		ifFalse: [ self error: 'Expected a realized source item for the stat query' ].
	sourceItem := anItem.
	recipient := aRecipient.
	^ self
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
	^ sourceItem ifNotNil: #type
]

{ #category : 'weapon context' }
CGStatContext >> weaponContext [
	^ nil
]
