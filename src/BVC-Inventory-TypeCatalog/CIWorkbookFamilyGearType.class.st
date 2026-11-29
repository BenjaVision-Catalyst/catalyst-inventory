Class {
	#name : 'CIWorkbookFamilyGearType',
	#superclass : 'CIWorkbookNamedGearType',
	#instVars : [
		'eligibleTalents'
	],
	#category : 'BVC-Inventory-TypeCatalog',
	#package : 'BVC-Inventory-TypeCatalog'
}

{ #category : 'accessing' }
CIWorkbookFamilyGearType >> eligibleTalents [
	^ eligibleTalents copy
]

{ #category : 'initialization' }
CIWorkbookFamilyGearType >> eligibleTalents: talents [
	eligibleTalents := talents asArray
]

{ #category : 'descriptions' }
CIWorkbookFamilyGearType >> eligibleTalentsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #eligibleTalents;
		label: 'Eligible rolled talents';
		classes: {CIItemTalent};
		reference: (MAStringDescription new
				accessor: #displayName;
				yourself) asContainer;
		priority: 107;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIWorkbookFamilyGearType >> gearSlotIdentifier [
	^ slotIdentifier
]

{ #category : 'accessing' }
CIWorkbookFamilyGearType >> setUpgrade [
	^ self gearFamily upgradeAtSlot: slotIdentifier
]

{ #category : 'descriptions' }
CIWorkbookFamilyGearType >> setUpgradeDescription [
	<magritteDescription>
	^ MAToOneRelationDescription new
		accessor: #setUpgrade;
		label: 'Set upgrade';
		classes: {CIItemTalent};
		reference: (MAStringDescription new
				accessor: #displayName;
				yourself) asContainer;
		priority: 108;
		beReadOnly;
		yourself
]
