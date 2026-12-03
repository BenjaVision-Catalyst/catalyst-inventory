"
Declares Standard and Perfect chest talents and their shared selection pool.
"
Class {
	#name : 'CGTGChestTalents',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'talents' }
CGTGChestTalents >> braced [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Braced';
		comment: 'Increases Weapon Handling while in cover by 45% in PvE and 42% in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #bracedRule;
		yourself
]

{ #category : 'talent rules' }
CGTGChestTalents >> bracedPve: aPvEBonus pvp: aPvPBonus [
	^ CGGameplayRuleSpec
		references: #(weaponHandling)
		build: [ :handling | 
			CGTGBracedRule new
				weaponHandling: handling
					pve: aPvEBonus
					pvp: aPvPBonus;
				yourself ]
]

{ #category : 'talent rules' }
CGTGChestTalents >> bracedRule [
	<gameplayRuleSpec>
	^ self bracedPve: 0.45 pvp: 0.42
]

{ #category : 'talent pools' }
CGTGChestTalents >> chestTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Chest Talents';
		members: #(braced efficient empathicResolve entrench explosiveDelivery focus glassCannon gunslinger headhunter intimidate kineticMomentum madBomber obliterate overwatch protectedReload reassigned skilled spark spotter tagTeam tamperProof trauma unbreakable vanguard);
		yourself
]

{ #category : 'attributes' }
CGTGChestTalents >> damageDealt [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Damage Dealt';
		unit: #points;
		yourself
]

{ #category : 'stat calculations' }
CGTGChestTalents >> damageDealtStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #damageDealt
		groups: #()
		caps: #()
]

{ #category : 'talents' }
CGTGChestTalents >> glassCannon [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Glass Cannon';
		comment: 'All damage you deal is amplified by 25% in PvE and 20% in PvP. All damage you take is amplified by 50% in PvE and 40% in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #glassCannonRule;
		yourself
]

{ #category : 'talent rules' }
CGTGChestTalents >> glassCannonPve: pveFactors pvp: pvpFactors [
	^ CGGameplayRuleSpec
		references: #(damageDealt damageTaken)
		build: [ :dealt :taken | 
			CGTGGlassCannonRule new
				damageDealt: dealt
					damageTaken: taken
					pve: pveFactors
					pvp: pvpFactors;
				yourself ]
]

{ #category : 'talent rules' }
CGTGChestTalents >> glassCannonRule [
	<gameplayRuleSpec>
	^ self glassCannonPve: #(1.25 1.50) pvp: #(1.20 1.40)
]

{ #category : 'talents' }
CGTGChestTalents >> gunslinger [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Gunslinger';
		comment: 'Swapping weapons increases Total Weapon Damage by 23% for 5 seconds in PvE or by 15% for 4 seconds in PvP. Swapping while the bonus is active removes it and prevents it from reactivating for the same duration.';
		scope: 'Equipped chest';
		addGameplayRule: #gunslingerRule;
		yourself
]

{ #category : 'talent rules' }
CGTGChestTalents >> gunslingerPve: aPvEBonus pvp: aPvPBonus [
	^ CGGameplayRuleSpec
		references: #(weaponDamage totalWeaponDamageGroup)
		build: [ :damage :group | 
			CGTGGunslingerRule new
				weaponDamage: damage
					group: group
					pve: aPvEBonus
					for: 5
					pvp: aPvPBonus
					for: 4;
				yourself ]
]

{ #category : 'talent rules' }
CGTGChestTalents >> gunslingerRule [
	<gameplayRuleSpec>
	^ self gunslingerPve: 0.23 pvp: 0.15
]

{ #category : 'talents' }
CGTGChestTalents >> obliterate [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Obliterate';
		comment: 'Critical hits against enemies add 1% Total Weapon Damage for 10 seconds per hit. Stacks up to 20 times in PvE and 16 times in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #obliterateRule;
		yourself
]

{ #category : 'talent rules' }
CGTGChestTalents >> obliteratePveCap: aPvELimit pvpCap: aPvPLimit [
	^ CGGameplayRuleSpec
		references: #(weaponDamage totalWeaponDamageGroup)
		build: [ :damage :group | 
			CGTGObliterateRule new
				weaponDamage: damage
					group: group
					pveCap: aPvELimit
					pvpCap: aPvPLimit;
				yourself ]
]

{ #category : 'talent rules' }
CGTGChestTalents >> obliterateRule [
	<gameplayRuleSpec>
	^ self obliteratePveCap: 20 pvpCap: 16
]

{ #category : 'talents' }
CGTGChestTalents >> spotter [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Spotter';
		comment: 'Amplifies Weapon Damage and Gadget Damage against pulsed enemies by 15% in PvE and 10% in PvP.';
		scope: 'Equipped chest';
		addGameplayRule: #spotterRule;
		yourself
]

{ #category : 'talent rules' }
CGTGChestTalents >> spotterPve: aPvEFactor pvp: aPvPFactor [
	^ CGGameplayRuleSpec
		references: #(weaponDamage gadgetDamage)
		build: [ :weapon :gadget | 
			CGTGSpotterRule new
				weaponDamage: weapon
					gadgetDamage: gadget
					pve: aPvEFactor
					pvp: aPvPFactor;
				yourself ]
]

{ #category : 'talent rules' }
CGTGChestTalents >> spotterRule [
	<gameplayRuleSpec>
	^ self spotterPve: 1.15 pvp: 1.10
]
