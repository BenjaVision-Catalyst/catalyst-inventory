"
The specialization unlocks that fit the named specialist gadget variants.
"
Class {
	#name : 'CGTGSpecializationGadgetMods',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Gadgets',
	#package : 'BVC-Gear-ThatGame-Gadgets'
}

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> gadgetActiveRegenerationBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Active Regeneration Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> gadgetAmmoBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Ammo Bonus';
		unit: #count;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> gadgetModInterface [
	<socketInterfaceDefinition>
	^ CGSocketInterface new
		label: 'Gadget Mod';
		yourself
]

{ #category : 'catalog building' }
CGTGSpecializationGadgetMods >> gadgetModNamed: aLabel comment: aComment requires: aSpecializationName [
	^ CGItemSpec new
		itemClass: CGMod;
		label: aLabel;
		comment: aComment;
		type: #gadgetModification;
		requiredSpecialization: aSpecializationName;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> gadgetModification [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGModificationType;
		label: 'Gadget Modification';
		addSocketInterface: #gadgetModInterface;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGadgetMods >> gadgetRangeBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Range Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'catalog building' }
CGTGSpecializationGadgetMods >> modifies: aTrackLabel in: aGadgetName attribute: anAttributeName operation: anOperation [
	^ (CGGameplayRuleSpec
		references: {anAttributeName}
		build: [ :attribute | 
			CGGadgetTrackModifier new
				attribute: attribute operation: anOperation;
				yourself ])
		linking: {aGadgetName}
			configure: [ :modifier :gadget | modifier track: (gadget statTrackNamed: aTrackLabel) ];
		yourself
]
