Class {
	#name : 'CGTGExoticSubmachineGunTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-SubmachineGuns',
	#package : 'BVC-Gear-ThatGame-SubmachineGuns'
}

{ #category : 'definitions' }
CGTGExoticSubmachineGunTalents >> breatheFree [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Breathe Free';
		comment: 'Moving adds 4 stacks per second and sprinting adds 8, up to the fitted magazine capacity. Each shot spends one available stack and amplifies its damage by 75%. Defeating an enemy grants 20% Movement Speed for 10 seconds.';
		scope: 'Equipped weapon';
		addGameplayRule: #breatheFreeRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunTalents >> breatheFreeRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage movementSpeed movementSpeedGroup magazineCapacityStat)
		build: [ :damage :move :group :capacity | 
			CGTGBreatheFreeRule new
				weaponDamage: damage
				movementSpeed: move
				group: group
				magazineCapacity: capacity ]
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunTalents >> ganglandHit [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Gangland Hit';
		comment: 'An enemy hit marks its target or transfers the agent’s existing mark. Each agent can mark one enemy, and each enemy can hold up to four marks. Damage to marked targets is amplified by 20%, plus 5 percentage points for each other agent’s mark.';
		scope: 'Equipped weapon';
		addGameplayRule: #ganglandHitRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunTalents >> ganglandHitRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGGanglandHitRule new
				weaponDamage: damage;
				yourself ]
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunTalents >> incessantChatter [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Incessant Chatter';
		comment: 'Reloading gives 25% Rate of Fire per enemy within 15 metres, up to 5 stacks, until the magazine ends. Defeating an enemy restores up to 50% of the magazine’s capacity.';
		scope: 'Equipped weapon';
		addGameplayRule: #incessantChatterRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunTalents >> incessantChatterRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(rateOfFire weaponTalentGroup magazineCapacityStat)
		build: [ :rate :group :capacity | 
			CGTGIncessantChatterRule new
				rateOfFire: rate
				group: group
				magazineCapacity: capacity ]
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunTalents >> paymentInKind [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Payment in Kind';
		comment: 'Dealing damage to an enemy adds 2% Critical Hit Damage for 10 seconds, up to 100 stacks. Reloading applies a 10-second Bleed to the wearer that deals 0.5% armor damage per active stack. Parkour! reloads do not apply Bleed.';
		scope: 'Equipped weapon';
		addGameplayRule: #paymentInKindRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunTalents >> paymentInKindRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(criticalHitDamage)
		build: [ :damage | 
			CGTGPaymentInKindRule new
				criticalHitDamage: damage;
				yourself ]
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunTalents >> ruleThemAll [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Rule Them All';
		comment: 'A status effect applied to the wearer in combat charges half the rounds in the next magazine. Charged rounds apply that status to enemies hit during combat.';
		scope: 'Equipped weapon';
		addGameplayRule: #ruleThemAllRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunTalents >> ruleThemAllRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(magazineCapacityStat)
		build: [ :capacity | 
			CGTGRuleThemAllRule new
				magazineCapacity: capacity;
				yourself ]
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunTalents >> symbiosis [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Symbiosis';
		comment: 'A deployed Shield loses 10% Shield Health per second. While it is deployed, damage dealt by this weapon repairs the Shield for 25% of the damage dealt.';
		scope: 'Equipped weapon';
		addGameplayRule: #symbiosisRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticSubmachineGunTalents >> symbiosisRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec references: #() build: [ CGTGSymbiosisRule new ]
]
