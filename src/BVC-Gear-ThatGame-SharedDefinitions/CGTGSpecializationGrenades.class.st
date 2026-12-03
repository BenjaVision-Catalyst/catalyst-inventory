Class {
	#name : 'CGTGSpecializationGrenades',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'catalog building' }
CGTGSpecializationGrenades >> grenadeNamed: aLabel comment: aComment requires: aSpecialization [
	^ CGItemSpec new
		itemClass: CGGrenade;
		label: aLabel;
		comment: aComment;
		type: #specializationGrenade;
		addGameplayRule: #specializationGrenadeEffects;
		requiredSpecialization: aSpecialization;
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGrenades >> specializationGrenade [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGGrenadeType;
		label: 'Specialization Grenade';
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGrenades >> specializationGrenadeEffects [
	<gameplayRuleDefinition>
	^ CGTGSpecializationGrenadeRule new
]
