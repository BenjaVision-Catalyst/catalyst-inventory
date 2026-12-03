Class {
	#name : 'CGTGHeartbreaker',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-Heartbreaker',
	#package : 'BVC-Gear-ThatGame-Classified-Heartbreaker'
}

{ #category : 'catalog building' }
CGTGHeartbreaker >> cold [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Cold';
		comment: 'Raises Heartstopper bonus armor per stack from 1% to 2% in PvE and from 0.6% to 1.4% in PvP.';
		scope: 'Heartbreaker backpack';
		yourself
]

{ #category : 'catalog building' }
CGTGHeartbreaker >> heartbreaker [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Heartbreaker'
		configureCore: [ :piece | self addArmourCoreTo: piece ])
		bonusAt: 2
			with: (self weaponDamage: 0.15 for: #assaultRifle)
					, (self weaponDamage: 0.15 for: #lightMachineGun);
		bonusAt: 3 with: {CGSetStatSpec flat: 0.15 to: #weaponHandling};
		bonusAt: 4 talents: #(heartstopper);
		upgrade: #maxBpm
			forType: #chest
			atPieces: 4;
		upgrade: #cold
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGHeartbreaker >> heartstopper [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Heartstopper';
		comment: 'Headshots apply Pulse for five seconds. Weapon hits on enemies already affected by Pulse grant a stack and refresh the five-second window. Each stack grants 1% bonus armor and amplifies Weapon Damage against pulsed enemies by 1.1% in PvE. Both values are 0.6% in PvP. Stacks cap at 50 and decay by two per second.';
		scope: 'Four Heartbreaker pieces';
		addGameplayRule: #heartstopperRule;
		yourself
]

{ #category : 'catalog building' }
CGTGHeartbreaker >> heartstopperRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(weaponDamage)
		build: [ :damage | 
			CGTGHeartstopperRule new
				weaponDamage: damage;
				yourself ])
		linking: #(maxBpm cold)
			configure: [ :rule :chest :backpack | rule maxBpm: chest cold: backpack ];
		yourself
]

{ #category : 'catalog building' }
CGTGHeartbreaker >> maxBpm [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Max BPM';
		comment: 'Raises the Heartstopper stack cap from 50 to 100.';
		scope: 'Heartbreaker chest';
		yourself
]
