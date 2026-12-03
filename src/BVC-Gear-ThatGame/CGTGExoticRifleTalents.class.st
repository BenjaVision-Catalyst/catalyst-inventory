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

{ #category : 'definitions' }
CGTGExoticRifleTalents >> geriAndFreki [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Geri and Freki';
		comment: 'Fires both barrels on each trigger pull. Right-shoulder hits add offensive primers and left-shoulder hits add defensive primers. A hit detonates the target’s opposite primers. Each offensive primer deals 100% Weapon Damage. Each defensive primer grants 4% Bonus Armor and 10% amplified damage to armor plates for 5 seconds. At 10 or more primers, their effect doubles.';
		scope: 'Equipped weapon';
		addGameplayRule: #geriAndFrekiRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleTalents >> geriAndFrekiRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGGeriAndFrekiRule new
				weaponDamage: damage;
				yourself ]
]

{ #category : 'definitions' }
CGTGExoticRifleTalents >> ortizAssaultInterface [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Ortiz Assault Interface';
		comment: 'While scoped, highlights a random body section on each observed enemy. Hits to highlighted sections deal 60% amplified Weapon Damage.';
		scope: 'Equipped weapon';
		addGameplayRule: #ortizAssaultInterfaceRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleTalents >> ortizAssaultInterfaceRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGOrtizAssaultInterfaceRule new
				weaponDamage: damage;
				yourself ]
]

{ #category : 'definitions' }
CGTGExoticRifleTalents >> transfusion [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Transfusion';
		comment: 'Headshots grant up to 8 stacks. Hits on allies or gadgets repair them for 50% of the shot damage per stack. An ally also receives Bonus Armor equal to 200% of the Gadget Repair bonus per stack for 10 seconds. Repair at 8 stacks guarantees headshots on enemy hits for 8 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #transfusionRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticRifleTalents >> transfusionRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec references: #() build: [ CGTGTransfusionRule new ]
]
