Class {
	#name : 'CGTGExoticRifleTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Weapons'
}

{ #category : 'definitions' }
CGTGExoticRifleTalents >> agonizingBite [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Agonizing Bite';
		comment: 'Randomly marks an enemy within 20 metres, or the closest enemy when none are in range. Hitting a marked enemy consumes the mark, guarantees a critical hit, and amplifies that hit by 20%. Shots are then guaranteed critical hits for 5 seconds. Selects a new mark after the window and on reload.';
		scope: 'Equipped weapon';
		addGameplayRule: #agonizingBiteRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleTalents >> agonizingBiteRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGAgonizingBiteRule new
				weaponDamage: damage;
				yourself ]
]

{ #category : 'definitions' }
CGTGExoticRifleTalents >> binaryTrigger [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Binary Trigger';
		comment: 'Fires on both trigger pull and release. If both rounds hit the same enemy, gain one stack. At 7 stacks the next enemy hit consumes them, amplifies the hit by 500%, and creates an explosion within 7 metres dealing 500% Weapon Damage.';
		scope: 'Equipped weapon';
		addGameplayRule: #binaryTriggerRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleTalents >> binaryTriggerRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGBinaryTriggerRule new
				weaponDamage: damage;
				yourself ]
]

{ #category : 'definitions' }
CGTGExoticRifleTalents >> doctorHomeRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec references: #() build: [ CGTGDoctorHomeRule new ]
]

{ #category : 'definitions' }
CGTGExoticRifleTalents >> doctorHomeTalent [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Doctor Home';
		comment: 'Hits mark an enemy for 5 seconds. Defeating a marked enemy drops an armor repair pickup that repairs 10% of maximum armor for each party member. It grants no bonus armor.';
		scope: 'Equipped weapon';
		addGameplayRule: #doctorHomeRule;
		yourself
]
