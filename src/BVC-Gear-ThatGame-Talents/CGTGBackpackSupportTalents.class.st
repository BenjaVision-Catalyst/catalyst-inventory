"
Authors the backpack talents that share support, apply effects, or adjust gadget timing.
"
Class {
	#name : 'CGTGBackpackSupportTalents',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'talents' }
CGTGBackpackSupportTalents >> calculated [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Calculated';
		comment: 'Defeating an enemy from cover reduces each active Gadget cooldown by 10% of its remaining time.';
		scope: 'Equipped backpack';
		addGameplayRule: #calculatedRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackSupportTalents >> calculatedFraction: fraction [
	^ CGGameplayRuleSpec
		references: #()
		build: [ CGTGCalculatedRule new
				fraction: fraction;
				yourself ]
]

{ #category : 'talent rules' }
CGTGBackpackSupportTalents >> calculatedRule [
	<gameplayRuleSpec>
	^ self calculatedFraction: 0.10
]

{ #category : 'talents' }
CGTGBackpackSupportTalents >> creepingDeath [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Creeping Death';
		comment: 'Applying a status effect to an enemy also applies it to other enemies within 8 metres of that target. Cooldown is 15 seconds.';
		scope: 'Equipped backpack';
		addGameplayRule: #creepingDeathRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackSupportTalents >> creepingDeathRadius: radius cooldown: cooldown [
	^ CGGameplayRuleSpec
		references: #()
		build: [ CGTGCreepingDeathRule new
				radius: radius cooldown: cooldown;
				yourself ]
]

{ #category : 'talent rules' }
CGTGBackpackSupportTalents >> creepingDeathRule [
	<gameplayRuleSpec>
	^ self creepingDeathRadius: 8 cooldown: 15
]

{ #category : 'talents' }
CGTGBackpackSupportTalents >> energize [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Energize';
		comment: 'Using an armor kit grants +1 Gadget Tier for 15 seconds. At Gadget Tier 6, it grants Overcharge for 15 seconds instead. Cooldown is 60 seconds.';
		scope: 'Equipped backpack';
		addGameplayRule: #energizeRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackSupportTalents >> energizeCooldown: seconds [
	^ CGGameplayRuleSpec
		references: #(gadgetTier)
		build: [ :tier | 
			CGTGEnergizeRule new
				gadgetTier: tier cooldown: seconds;
				yourself ]
]

{ #category : 'talent rules' }
CGTGBackpackSupportTalents >> energizeRule [
	<gameplayRuleSpec>
	^ self energizeCooldown: 60
]

{ #category : 'talents' }
CGTGBackpackSupportTalents >> opportunistic [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Opportunistic';
		comment: 'Hitting an enemy with a Shotgun or Marksman Rifle amplifies the damage it takes from all sources by 10% for 5 seconds.';
		scope: 'Equipped backpack';
		addGameplayRule: #opportunisticRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackSupportTalents >> opportunisticFactor: factor [
	^ (CGGameplayRuleSpec references: #() build: [ CGTGOpportunisticRule new ])
		linking: #(damageTaken shotgun marksmanRifle)
			configure: [ :rule :damage :shotgunType :marksmanType | 
				rule
					damageTaken: damage
					weapons: {shotgunType.
							marksmanType}
					factor: factor ];
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackSupportTalents >> opportunisticRule [
	<gameplayRuleSpec>
	^ self opportunisticFactor: 1.10
]

{ #category : 'talents' }
CGTGBackpackSupportTalents >> overclock [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Overclock';
		comment: 'You and allies within 7 metres of one of your deployed gadgets gain 25% Reload Speed and reduce active Gadget cooldowns by an extra 0.2 seconds per second in range.';
		scope: 'Equipped backpack';
		addGameplayRule: #overclockRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackSupportTalents >> overclockRadius: radius reloadBonus: bonus secondsPerSecond: extra [
	^ CGGameplayRuleSpec
		references: #(reloadSpeed)
		build: [ :speed | 
			CGTGOverclockRule new
				reloadSpeed: speed
					bonus: bonus
					radius: radius
					secondsPerSecond: extra;
				yourself ]
]

{ #category : 'talent rules' }
CGTGBackpackSupportTalents >> overclockRule [
	<gameplayRuleSpec>
	^ self
		overclockRadius: 7
		reloadBonus: 0.25
		secondsPerSecond: 0.2
]
