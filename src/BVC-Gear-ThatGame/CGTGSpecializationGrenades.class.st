Class {
	#name : 'CGTGSpecializationGrenades',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Catalog',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Catalog'
}

{ #category : 'catalog definitions' }
CGTGSpecializationGrenades >> clusterGrenade [
	<itemDefinition>
	^ (self
		grenadeNamed: 'Cluster Grenade'
		comment: 'Produces a cluster of secondary detonations.'
		requires: #firewall)
		configure: [ :grenade | 
			grenade
				statuses: #()
				delivery: #secondaryDetonations
				targetKind: #anyTarget
				duration: nil
				damages: nil ];
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGrenades >> empGrenade [
	<itemDefinition>
	^ (self
		grenadeNamed: 'EMP Grenade'
		comment: 'Disrupts affected electrical abilities in its area.'
		requires: #technician)
		configure: [ :grenade | 
			grenade
				statuses: #(disrupt)
				delivery: #area
				targetKind: #electricalAbility
				duration: nil
				damages: nil ];
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGrenades >> flashbangGrenade [
	<itemDefinition>
	^ (self
		grenadeNamed: 'Flashbang Grenade'
		comment: 'Blinds affected targets over a large area.'
		requires: #sharpshooter)
		configure: [ :grenade | 
			grenade
				statuses: #(blind)
				delivery: #largeArea
				targetKind: #anyTarget
				duration: nil
				damages: nil ];
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGrenades >> fragmentationGrenade [
	<itemDefinition>
	^ (self
		grenadeNamed: 'Fragmentation Grenade'
		comment: 'Damages and bleeds affected targets in its area.'
		requires: #demolitionist)
		configure: [ :grenade | 
			grenade
				statuses: #(bleed)
				delivery: #area
				targetKind: #anyTarget
				duration: nil
				damages: true ];
		yourself
]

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
CGTGSpecializationGrenades >> incendiaryGrenade [
	<itemDefinition>
	^ (self
		grenadeNamed: 'Incendiary Grenade'
		comment: 'Burns affected targets in its area.'
		requires: #survivalist)
		configure: [ :grenade | 
			grenade
				statuses: #(burn)
				delivery: #area
				targetKind: #anyTarget
				duration: nil
				damages: nil ];
		yourself
]

{ #category : 'catalog definitions' }
CGTGSpecializationGrenades >> riotFoamGrenade [
	<itemDefinition>
	^ (self
		grenadeNamed: 'Riot Foam Grenade'
		comment: 'Ensnares affected enemies for three seconds.'
		requires: #gunner)
		configure: [ :grenade | 
			grenade
				statuses: #(ensnare)
				delivery: #area
				targetKind: #enemy
				duration: 3
				damages: nil ];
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
