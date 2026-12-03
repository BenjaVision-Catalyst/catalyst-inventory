"
Authors the Streamline weapon talents and their combat mode profiles.
"
Class {
	#name : 'CGTGStreamlineTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'talents' }
CGTGStreamlineTalents >> perfectStreamline [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Streamline';
		comment: 'Increases Weapon Damage by 47% in PvE and 37% in PvP while none of your equipped gadgets are deployed or on cooldown.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectStreamlineRule;
		relatedTo: #streamline;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStreamlineTalents >> perfectStreamlineRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			CGTGStreamlineRule new
				weaponDamage: damage group: group;
				pveBonus: 0.47 pvpBonus: 0.37;
				yourself ]
]

{ #category : 'talents' }
CGTGStreamlineTalents >> streamline [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Streamline';
		comment: 'Increases Weapon Damage by 42% in PvE and 32% in PvP while none of your equipped gadgets are deployed or on cooldown.';
		scope: 'Equipped weapon';
		addGameplayRule: #streamlineRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGStreamlineTalents >> streamlineRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			CGTGStreamlineRule new
				weaponDamage: damage group: group;
				pveBonus: 0.42 pvpBonus: 0.32;
				yourself ]
]
