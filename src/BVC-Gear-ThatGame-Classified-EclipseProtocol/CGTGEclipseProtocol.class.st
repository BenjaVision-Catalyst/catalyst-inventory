Class {
	#name : 'CGTGEclipseProtocol',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-EclipseProtocol',
	#package : 'BVC-Gear-ThatGame-Classified-EclipseProtocol'
}

{ #category : 'catalog building' }
CGTGEclipseProtocol >> eclipseProtocol [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Eclipse Protocol'
		configureCore: [ :piece | self addUtilityCoreTo: piece ])
		bonusAt: 2 with: {CGSetStatSpec flat: 0.15 to: #statusEffects};
		bonusAt: 3
			with: {CGSetStatSpec flat: 0.15 to: #gadgetHaste.
					CGSetStatSpec flat: 0.30 to: #hazardProtection};
		bonusAt: 4 talents: #(indirectTransmission);
		upgrade: #proliferation
			forType: #chest
			atPieces: 4;
		upgrade: #symptomAggravator
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGEclipseProtocol >> indirectTransmission [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Indirect Transmission';
		comment: 'Defeating an enemy spreads your active status effects on them to nearby enemies. In PvE the radius is ten metres and the spread uses 50% of the remaining duration. In PvP the radius is four metres and the spread uses 30% of the remaining duration.';
		scope: 'Four Eclipse Protocol pieces';
		addGameplayRule: #indirectTransmissionRule;
		yourself
]

{ #category : 'catalog building' }
CGTGEclipseProtocol >> indirectTransmissionRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #()
		build: [ CGTGIndirectTransmissionRule new ])
		linking: #(proliferation)
			configure: [ :rule :talent | rule proliferation: talent ];
		yourself
]

{ #category : 'catalog building' }
CGTGEclipseProtocol >> proliferation [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Proliferation';
		comment: 'With four Eclipse Protocol pieces and the set''s chest equipped, Indirect Transmission reaches 15 metres and uses 75% of the remaining status duration in PvE. In PvP it reaches six metres and uses 40% of the remaining duration.';
		scope: 'Eclipse Protocol chest';
		yourself
]

{ #category : 'catalog building' }
CGTGEclipseProtocol >> symptomAggravator [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Symptom Aggravator';
		comment: 'With four Eclipse Protocol pieces and the set''s backpack equipped, amplifies all damage you deal to status-affected targets by 30% in PvE or 20% in PvP.';
		scope: 'Eclipse Protocol backpack';
		addGameplayRule: #symptomAggravatorRule;
		yourself
]

{ #category : 'catalog building' }
CGTGEclipseProtocol >> symptomAggravatorRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(damageDealt)
		build: [ :damage | 
			CGTGSymptomAggravatorRule new
				damageDealt: damage;
				yourself ]
]
