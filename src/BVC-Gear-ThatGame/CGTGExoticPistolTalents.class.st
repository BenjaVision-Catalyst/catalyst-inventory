Class {
	#name : 'CGTGExoticPistolTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Weapons'
}

{ #category : 'definitions' }
CGTGExoticPistolTalents >> busyLittleBeeRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGBusyLittleBeeRule new
				weaponDamage: damage;
				yourself ]
]

{ #category : 'definitions' }
CGTGExoticPistolTalents >> busyLittleBeeTalent [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Busy Little Bee';
		comment: 'Hitting each distinct enemy grants one stack, up to 10. Swapping away activates a Weapon Damage amplifier of 20% per stack on the drawn weapon for 10 seconds. Another weapon swap cancels the bonus. The amplifier excludes the Headhunter bonus.';
		scope: 'Equipped weapon';
		addGameplayRule: #busyLittleBeeRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistolTalents >> fasterThanReloading [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Faster than Reloading';
		comment: 'Holstering Whiplash for 5 seconds reloads and primes it. Drawing it while primed reloads the Primary and Secondary weapons and grants Whiplash 20% Rate of Fire and 50% Weapon Damage. The bonuses end when the magazine empties, you reload, or you swap away.';
		scope: 'Equipped weapon';
		addGameplayRule: #fasterThanReloadingRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistolTalents >> fasterThanReloadingRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup rateOfFire weaponTalentGroup)
		build: [ :damage :damageGroup :rate :rateGroup | 
			CGTGFasterThanReloadingRule new
				weaponDamage: damage
				damageGroup: damageGroup
				rateOfFire: rate
				talentGroup: rateGroup ]
]

{ #category : 'definitions' }
CGTGExoticPistolTalents >> libertyOrDeath [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Liberty or Death';
		comment: 'Enemy hits grant 2% Weapon Damage per stack, up to 30. A headshot spends all stacks to repair 3% of maximum Shield Health per stack.';
		scope: 'Equipped weapon';
		addGameplayRule: #libertyOrDeathRule;
		yourself
]

{ #category : 'definitions' }
CGTGExoticPistolTalents >> libertyOrDeathRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup)
		build: [ :damage :group | CGTGLibertyOrDeathRule new weaponDamage: damage group: group ]
]
