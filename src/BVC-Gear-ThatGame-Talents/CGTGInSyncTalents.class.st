"
Authors the In Sync weapon talents.
"
Class {
	#name : 'CGTGInSyncTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'talents' }
CGTGInSyncTalents >> inSync [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'In Sync';
		comment: 'Hitting an enemy grants 15% Gadget Damage for 5 seconds. While this weapon is active, deploying a gadget or damaging an enemy with one grants 15% Weapon Damage for 5 seconds. Each trigger refreshes its own bonus, and both bonuses double while active together.';
		scope: 'Equipped weapon and gadgets';
		addGameplayRule: #inSyncRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGInSyncTalents >> inSyncRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup gadgetDamage gadgetBonusGroup)
		build: [ :weaponDamage :weaponGroup :gadgetDamage :gadgetGroup | 
			CGTGInSyncRule new
				weaponDamage: weaponDamage group: weaponGroup;
				gadgetDamage: gadgetDamage group: gadgetGroup;
				magnitude: 0.15 durationSeconds: 5;
				yourself ]
]

{ #category : 'talents' }
CGTGInSyncTalents >> perfectlyInSync [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly In Sync';
		comment: 'Hitting an enemy grants 20% Gadget Damage for 5 seconds. While this weapon is active, deploying a gadget or damaging an enemy with one grants 20% Weapon Damage for 5 seconds. Each trigger refreshes its own bonus, and both bonuses double while active together.';
		scope: 'Equipped weapon and gadgets';
		addGameplayRule: #perfectlyInSyncRule;
		relatedTo: #inSync;
		yourself
]

{ #category : 'gameplay rules' }
CGTGInSyncTalents >> perfectlyInSyncRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup gadgetDamage gadgetBonusGroup)
		build: [ :weaponDamage :weaponGroup :gadgetDamage :gadgetGroup | 
			CGTGInSyncRule new
				weaponDamage: weaponDamage group: weaponGroup;
				gadgetDamage: gadgetDamage group: gadgetGroup;
				magnitude: 0.20 durationSeconds: 5;
				yourself ]
]
