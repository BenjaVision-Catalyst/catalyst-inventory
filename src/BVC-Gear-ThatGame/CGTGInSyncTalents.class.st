"
Authors the In Sync weapon talents.
"
Class {
	#name : 'CGTGInSyncTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGInSyncTalents >> inSync [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'In Sync';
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
