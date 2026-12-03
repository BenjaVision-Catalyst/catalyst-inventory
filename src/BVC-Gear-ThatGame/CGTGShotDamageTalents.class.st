"
Authors Boomerang and Brazen.
"
Class {
	#name : 'CGTGShotDamageTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGShotDamageTalents >> boomerang [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Boomerang';
		comment: 'Critical hits have a 50% chance to return one round to the magazine. A returned round gives the next shot 40% increased Weapon Damage.';
		scope: 'Equipped weapon';
		addGameplayRule: #boomerangRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGShotDamageTalents >> boomerangRule [
	<gameplayRuleSpec>
	^ self boomerangRuleWithChance: 0.50 damageBonus: 0.40
]

{ #category : 'gameplay rules' }
CGTGShotDamageTalents >> boomerangRuleWithChance: chance damageBonus: aBonus [
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | 
			CGTGBoomerangRule new
				returnChance: chance
					shotBonus: (CGStatContribution
							groupBonus: aBonus
							to: damage
							group: group
							scope: CGStatScope equippedItem);
				yourself ]
]

{ #category : 'talents' }
CGTGShotDamageTalents >> brazen [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Brazen';
		comment: 'Hit one enemy with at least 6 pellets to amplify the next shot by 3.5% per pellet in PvE or 2% per pellet in PvP, counting up to 8 pellets.';
		scope: 'Equipped weapon';
		addGameplayRule: #brazenRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGShotDamageTalents >> brazenRule [
	<gameplayRuleSpec>
	^ self
		brazenRuleWithMinimumPellets: 6
		pveRate: 0.035
		pvpRate: 0.02
]

{ #category : 'gameplay rules' }
CGTGShotDamageTalents >> brazenRuleWithMinimumPellets: aMinimum pveRate: aPvERate pvpRate: aPvPRate [
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGBrazenRule new
				weaponDamage: damage;
				minimumPellets: aMinimum maximumPellets: 8;
				pveRate: aPvERate pvpRate: aPvPRate;
				yourself ]
]

{ #category : 'talents' }
CGTGShotDamageTalents >> perfectBoomerang [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Boomerang';
		comment: 'Critical hits have a 75% chance to return one round to the magazine. A returned round gives the next shot 50% increased Weapon Damage.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectBoomerangRule;
		relatedTo: #boomerang;
		yourself
]

{ #category : 'gameplay rules' }
CGTGShotDamageTalents >> perfectBoomerangRule [
	<gameplayRuleSpec>
	^ self boomerangRuleWithChance: 0.75 damageBonus: 0.50
]

{ #category : 'talents' }
CGTGShotDamageTalents >> perfectBrazen [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Brazen';
		comment: 'Hit one enemy with at least 4 pellets to amplify the next shot by 1% per pellet in PvE or 3% per pellet in PvP, counting up to 8 pellets.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectBrazenRule;
		relatedTo: #brazen;
		yourself
]

{ #category : 'gameplay rules' }
CGTGShotDamageTalents >> perfectBrazenRule [
	<gameplayRuleSpec>
	^ self
		brazenRuleWithMinimumPellets: 4
		pveRate: 0.01
		pvpRate: 0.03
]
