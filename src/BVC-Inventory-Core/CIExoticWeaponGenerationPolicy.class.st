Class {
	#name : 'CIExoticWeaponGenerationPolicy',
	#superclass : 'CFObject',
	#instVars : [
		'fixedTalent',
		'classRule',
		'minorRule',
		'factoryAttachments'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIExoticWeaponGenerationPolicy class >> talent: talent classRule: classOverride minorRule: minor factoryAttachments: attachments [
	^ self new
		initializeTalent: talent
		classRule: classOverride
		minorRule: minor
		factoryAttachments: attachments
]

{ #category : 'accessing' }
CIExoticWeaponGenerationPolicy >> classRule [
	^ classRule
]

{ #category : 'descriptions' }
CIExoticWeaponGenerationPolicy >> classRuleDescription [
	<magritteDescription>
	^ (MAToOneRelationDescription new
		accessor: #classRule;
		label: 'Class override';
		classes: {CIWeaponClassGenerationRule};
		reference: (MAStringDescription new
				accessor: #statLabel;
				yourself) asContainer;
		yourself)
		priority: 20;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIExoticWeaponGenerationPolicy >> factoryAttachments [
	^ factoryAttachments copy
]

{ #category : 'descriptions' }
CIExoticWeaponGenerationPolicy >> factoryAttachmentsDescription [
	<magritteDescription>
	^ (MAToManyRelationDescription new
		accessor: #factoryAttachments;
		label: 'Factory attachments';
		classes: {CIWeaponFactoryAttachment};
		beOrdered;
		reference: (MAStringDescription new
				accessor: #displayName;
				yourself) asContainer;
		yourself)
		priority: 40;
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIExoticWeaponGenerationPolicy >> fixedTalent [
	^ fixedTalent copy
]

{ #category : 'descriptions' }
CIExoticWeaponGenerationPolicy >> fixedTalentDescription [
	<magritteDescription>
	^ (MAToOneRelationDescription new
		accessor: #fixedTalent;
		label: 'Fixed talent';
		classes: {CIItemTalent};
		reference: (MAStringDescription new
				accessor: #displayName;
				yourself) asContainer;
		yourself)
		priority: 10;
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIExoticWeaponGenerationPolicy >> initializeTalent: talent classRule: classOverride minorRule: minor factoryAttachments: attachments [
	fixedTalent := talent copy.
	classRule := classOverride.
	minorRule := minor.
	factoryAttachments := attachments asArray copy.
	^ self
]

{ #category : 'accessing' }
CIExoticWeaponGenerationPolicy >> minorRule [
	^ minorRule
]

{ #category : 'descriptions' }
CIExoticWeaponGenerationPolicy >> minorRuleDescription [
	<magritteDescription>
	^ (MAToOneRelationDescription new
		accessor: #minorRule;
		label: 'Minor attribute choices';
		classes: {CIExoticWeaponMinorRule};
		yourself)
		priority: 30;
		beReadOnly;
		yourself
]
