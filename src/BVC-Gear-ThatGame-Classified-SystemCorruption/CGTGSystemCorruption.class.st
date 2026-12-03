Class {
	#name : 'CGTGSystemCorruption',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-SystemCorruption',
	#package : 'BVC-Gear-ThatGame-Classified-SystemCorruption'
}

{ #category : 'catalog building' }
CGTGSystemCorruption >> addSystemCorruptionCoreTo: aPiece [
	(#(mask gloves) includes: aPiece type)
		ifTrue: [ self addWeaponDamageCoreTo: aPiece ]
		ifFalse: [ self addArmourCoreTo: aPiece ]
]

{ #category : 'catalog building' }
CGTGSystemCorruption >> compilerOptimization [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Compiler Optimization';
		comment: 'Reduces the Hackstep Protocol cooldown from 20 to 15 seconds in PvE or from 18 to 14 seconds in PvP.';
		scope: 'System Corruption chest';
		yourself
]

{ #category : 'catalog building' }
CGTGSystemCorruption >> hackstepProtocol [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Hackstep Protocol';
		comment: 'Replaces armor kits with an instant, unlimited-use ability. It repairs 20% armor, grants 50% bonus armor and hides the nameplate for five seconds in PvE. In PvP it repairs 30% armor and grants 30% bonus armor with the same durations. The cooldown is 20 seconds in PvE and 18 in PvP. Bonus armor amplifies weapon, gadget, melee and grenade damage by 2% per 5% in PvE, capped at 20%, or 2% per 4% in PvP, capped at 26%.';
		scope: 'Four System Corruption pieces';
		addGameplayRule: #hackstepRule;
		yourself
]

{ #category : 'catalog building' }
CGTGSystemCorruption >> hackstepRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(weaponDamage gadgetDamage meleeDamage grenadeDamage)
		build: [ :weapon :gadget :melee :grenade | 
			CGTGHackstepRule new
				damageAttributes: {weapon.
						gadget.
						melee.
						grenade};
				yourself ])
		linking: #(hackstepProtocol compilerOptimization multithreadedExecution)
			configure: [ :rule :ability :chest :backpack | 
				rule
					hackstepProtocol: ability
					compilerOptimization: chest
					multithreadedExecution: backpack ];
		yourself
]

{ #category : 'catalog building' }
CGTGSystemCorruption >> multithreadedExecution [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Multithreaded Execution';
		comment: 'Increases Hackstep Protocol bonus armor from 50% to 100% in PvE and from 30% to 50% in PvP.';
		scope: 'System Corruption backpack';
		yourself
]

{ #category : 'catalog building' }
CGTGSystemCorruption >> systemCorruption [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'System Corruption'
		configureCore: [ :piece | self addSystemCorruptionCoreTo: piece ])
		bonusAt: 2
			pve: {CGSetStatSpec flat: 0.15 to: #armourOnKill}
			pvp: {CGSetStatSpec flat: 0.12 to: #armourOnKill};
		bonusAt: 3
			pve: {CGSetStatSpec flat: 0.40 to: #disruptResistance.
					CGSetStatSpec flat: 0.40 to: #pulseResistance}
			pvp: {CGSetStatSpec flat: 0.50 to: #disruptResistance.
					CGSetStatSpec flat: 0.40 to: #pulseResistance};
		bonusAt: 4 talents: #(hackstepProtocol);
		upgrade: #compilerOptimization
			forType: #chest
			atPieces: 4;
		upgrade: #multithreadedExecution
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootDarkZone lootSeasonalCaches);
		yourself
]
