Class {
	#name : 'CGTGLengmo',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named backpacks' }
CGTGLengmo >> backbone [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Backbone'
			brand: #lengmo
			talent: #perfectlyUnstoppableForce.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'named vests' }
CGTGLengmo >> carpenter [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Carpenter'
			brand: #lengmo
			talent: #perfectlyMadBomber.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'brand sets' }
CGTGLengmo >> lengmo [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Lengmo'
		configureCore: [ :piece | self addArmourCoreTo: piece ])
		bonusAt: 1 with: {CGSetStatSpec flat: 0.15 to: #reloadSpeed};
		bonusAt: 2
			pve: (self weaponDamage: 0.24 for: #lightMachineGun)
			pvp: (self weaponDamage: 0.12 for: #lightMachineGun);
		bonusAt: 3 with: {CGSetStatSpec flat: 0.3 to: #weaponHandling};
		yourself
]

{ #category : 'talents' }
CGTGLengmo >> perfectlyMadBomber [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Mad Bomber';
		comment: 'Increases grenade radius by 75%. Aiming a grenade grants 15% bonus armor and holding fire enables grenade cooking in-game. A lethal grenade refunds one grenade. These effects apply in both modes.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectlyMadBomberRule;
		relatedTo: #madBomber;
		yourself
]

{ #category : 'talent rules' }
CGTGLengmo >> perfectlyMadBomberRule [
	<gameplayRuleSpec>
	^ CGTGConsumableChestTalents new madBomberRadiusBonus: 0.75
]

{ #category : 'talents' }
CGTGLengmo >> perfectlyUnstoppableForce [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Unstoppable Force';
		comment: 'In PvE, each enemy defeat adds 7% Total Weapon Damage for 15 seconds, up to 5 stacks. In PvP, each enemy defeat adds 18% for 10 seconds, up to 2 stacks. Each grenade defeat adds 2 stacks in either mode.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectlyUnstoppableForceRule;
		relatedTo: #unstoppableForce;
		yourself
]

{ #category : 'talent rules' }
CGTGLengmo >> perfectlyUnstoppableForceRule [
	<gameplayRuleSpec>
	^ CGTGBackpackCombatTalents new
		unstoppableForcePve: #(0.07 15 5 2)
		pvp: #(0.18 10 2 2)
]
