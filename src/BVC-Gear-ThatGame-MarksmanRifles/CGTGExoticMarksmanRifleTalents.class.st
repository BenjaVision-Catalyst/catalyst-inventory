Class {
	#name : 'CGTGExoticMarksmanRifleTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-MarksmanRifles',
	#package : 'BVC-Gear-ThatGame-MarksmanRifles'
}

{ #category : 'definitions' }
CGTGExoticMarksmanRifleTalents >> electromagneticAccelerator [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Electromagnetic Accelerator';
		comment: 'Hold the trigger to charge the shot. On release, the shot deals from 0% to 100% Weapon Damage, depending on the charge.';
		scope: 'Equipped weapon';
		addGameplayRule: #electromagneticAcceleratorRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleTalents >> electromagneticAcceleratorRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGElectromagneticAcceleratorRule new
				weaponDamage: damage;
				yourself ]
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleTalents >> fullStop [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Full Stop';
		comment: 'Confirmed enemy hits grant 1 stack, or 2 for a headshot, up to 20. Each stack grants 2% Weapon Damage and 5% Headshot Damage. Reloading converts each stack into temporary armor equal to 5% of maximum armor for 10 seconds. Headshot defeats with this weapon fill the magazine without counting as a reload.';
		scope: 'Equipped weapon';
		addGameplayRule: #fullStopRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleTalents >> fullStopRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup headshotDamage magazineCapacityStat)
		build: [ :damage :group :head :capacity | 
			CGTGFullStopRule new
				weaponDamage: damage
				group: group
				headshotDamage: head
				magazineCapacity: capacity ]
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleTalents >> highPriorityTarget [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'High Priority Target';
		comment: 'Amplifies Weapon Damage by 125% against enemies tied for the highest priority currently in combat. Priority uses three tiers, with Tier 1 highest. The 2.25× multiplier includes the Headhunter bonus.';
		scope: 'Equipped weapon';
		addGameplayRule: #highPriorityTargetRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleTalents >> highPriorityTargetRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGHighPriorityTargetRule new
				weaponDamage: damage;
				yourself ]
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleTalents >> inPlainSight [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'In Plain Sight';
		comment: 'While scoped, enemies targeting you show red and other enemies show orange. Headshot and weakpoint hits on enemies who are not targeting you gain 50% amplified Weapon Damage. The amplifier excludes the Headhunter bonus. Headshot defeats reset the Decoy cooldown immediately, or when the current Decoy deployment next enters cooldown.';
		scope: 'Equipped weapon';
		addGameplayRule: #inPlainSightRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleTalents >> inPlainSightRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGInPlainSightRule new
				weaponDamage: damage;
				yourself ]
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleTalents >> theTrap [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'The Trap';
		comment: 'Keep an enemy in the scoped crosshair for 1 second to tag it, up to 10 enemies. Defeating a tagged enemy with a headshot Burns the other tagged enemies and reduces their Movement Speed to 50% in PvE or 20% in PvP for 10 seconds. The effect has a 30-second cooldown. Headshot defeats shorten the running cooldown by 10 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #theTrapRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticMarksmanRifleTalents >> theTrapRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(movementSpeed)
		build: [ :speed | 
			CGTGTheTrapRule new
				movementSpeed: speed;
				yourself ]
]
