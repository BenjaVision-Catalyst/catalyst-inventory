"
Authors the backpack talents for swaps, defeats, position and headshots.
"
Class {
	#name : 'CGTGBackpackCombatTalents',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talents' }
CGTGBackpackCombatTalents >> companion [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Companion';
		comment: 'Increases Total Weapon Damage by 15% while within 5 metres of an eligible ally or gadget.';
		scope: 'Equipped backpack';
		addGameplayRule: #companionRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackCombatTalents >> companionBonus: fraction within: metres [
	^ CGGameplayRuleSpec
		references: #(weaponDamage totalWeaponDamageGroup)
		build: [ :damage :group | 
			CGTGCompanionRule new
				weaponDamage: damage group: group;
				bonus: fraction;
				radius: metres;
				yourself ]
]

{ #category : 'talent rules' }
CGTGBackpackCombatTalents >> companionRule [
	<gameplayRuleSpec>
	^ self companionBonus: 0.15 within: 5
]

{ #category : 'talents' }
CGTGBackpackCombatTalents >> composure [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Composure';
		comment: 'Increases Total Weapon Damage by 15% while in cover.';
		scope: 'Equipped backpack';
		addGameplayRule: #composureRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackCombatTalents >> composureBonus: fraction [
	^ CGGameplayRuleSpec
		references: #(weaponDamage totalWeaponDamageGroup)
		build: [ :damage :group | 
			CGTGComposureRule new
				weaponDamage: damage group: group;
				bonus: fraction;
				yourself ]
]

{ #category : 'talent rules' }
CGTGBackpackCombatTalents >> composureRule [
	<gameplayRuleSpec>
	^ self composureBonus: 0.15
]

{ #category : 'talents' }
CGTGBackpackCombatTalents >> concussion [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Concussion';
		comment: 'A headshot grants 10% Total Weapon Damage for 1.5 seconds, or 5 seconds with a Marksman Rifle. Defeating an enemy with a headshot also grants 15% for 10 seconds. Both bonuses can apply together.';
		scope: 'Equipped backpack';
		addGameplayRule: #concussionRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackCombatTalents >> concussionHitBonus: fraction [
	^ (CGGameplayRuleSpec
		references: #(weaponDamage totalWeaponDamageGroup)
		build: [ :damage :group | 
			CGTGConcussionRule new
				weaponDamage: damage group: group;
				yourself ])
		linking: #(marksmanRifle)
			configure: [ :rule :marksmanType | rule marksmanRifle: marksmanType hitBonus: fraction ];
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackCombatTalents >> concussionRule [
	<gameplayRuleSpec>
	^ self concussionHitBonus: 0.10
]

{ #category : 'talents' }
CGTGBackpackCombatTalents >> perfectCompanion [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Companion';
		comment: 'Increases Total Weapon Damage by 20% while within 10 metres of an eligible ally or gadget.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectCompanionRule;
		relatedTo: #companion;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackCombatTalents >> perfectCompanionRule [
	<gameplayRuleSpec>
	^ self companionBonus: 0.20 within: 10
]

{ #category : 'talents' }
CGTGBackpackCombatTalents >> perfectComposure [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Composure';
		comment: 'Increases Total Weapon Damage by 20% while in cover.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectComposureRule;
		relatedTo: #composure;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackCombatTalents >> perfectComposureRule [
	<gameplayRuleSpec>
	^ self composureBonus: 0.20
]

{ #category : 'talents' }
CGTGBackpackCombatTalents >> perfectConcussion [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Concussion';
		comment: 'A headshot grants 20% Total Weapon Damage for 1.5 seconds, or 5 seconds with a Marksman Rifle. Defeating an enemy with a headshot also grants 15% for 10 seconds. Both bonuses can apply together.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectConcussionRule;
		relatedTo: #concussion;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackCombatTalents >> perfectConcussionRule [
	<gameplayRuleSpec>
	^ self concussionHitBonus: 0.20
]

{ #category : 'talents' }
CGTGBackpackCombatTalents >> perfectVersatile [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfect Versatile';
		comment: 'Swapping between your Primary and Secondary weapons amplifies the incoming weapon’s damage for 10 seconds. Shotguns and Submachine Guns gain 45% below 15 metres. Rifles and Marksman Rifles gain 45% beyond 25 metres. Light Machine Guns and Assault Rifles gain 20% from 15 through 25 metres. Each weapon type can activate the bonus once every 5 seconds.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectVersatileRule;
		relatedTo: #versatile;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackCombatTalents >> perfectVersatileRule [
	<gameplayRuleSpec>
	^ self versatileEdgeFactor: 1.45 middleFactor: 1.20
]

{ #category : 'talents' }
CGTGBackpackCombatTalents >> perfectlyUnstoppableForce [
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
CGTGBackpackCombatTalents >> perfectlyUnstoppableForceRule [
	<gameplayRuleSpec>
	^ self unstoppableForcePve: #(0.07 15 5 2) pvp: #(0.18 10 2 2)
]

{ #category : 'talents' }
CGTGBackpackCombatTalents >> unstoppableForce [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Unstoppable Force';
		comment: 'In PvE, each enemy defeat adds 5% Total Weapon Damage for 15 seconds, up to 5 stacks. Each grenade defeat adds 2 stacks. In PvP, each enemy defeat adds 14% for 6 seconds, up to 2 stacks. A grenade defeat adds 1 stack in PvP.';
		scope: 'Equipped backpack';
		addGameplayRule: #unstoppableForceRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackCombatTalents >> unstoppableForcePve: pve pvp: pvp [
	^ CGGameplayRuleSpec
		references: #(weaponDamage totalWeaponDamageGroup)
		build: [ :damage :group | 
			CGTGUnstoppableForceRule new
				weaponDamage: damage group: group;
				pve: pve pvp: pvp;
				yourself ]
]

{ #category : 'talent rules' }
CGTGBackpackCombatTalents >> unstoppableForceRule [
	<gameplayRuleSpec>
	^ self unstoppableForcePve: #(0.05 15 5 2) pvp: #(0.14 6 2 1)
]

{ #category : 'talents' }
CGTGBackpackCombatTalents >> versatile [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Versatile';
		comment: 'Swapping between your Primary and Secondary weapons amplifies the incoming weapon’s damage for 10 seconds. Shotguns and Submachine Guns gain 35% below 15 metres. Rifles and Marksman Rifles gain 35% beyond 25 metres. Light Machine Guns and Assault Rifles gain 10% from 15 through 25 metres. Each weapon type can activate the bonus once every 5 seconds.';
		scope: 'Equipped backpack';
		addGameplayRule: #versatileRule;
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackCombatTalents >> versatileEdgeFactor: edge middleFactor: middle [
	^ (CGGameplayRuleSpec references: #() build: [ CGTGVersatileRule new ])
		linking: #(weaponDamage shotgun submachineGun lightMachineGun assaultRifle rifle marksmanRifle)
			configure: [ :rule :damage :shotgunType :submachineGunType :lmgType :assaultRifleType :rifleType :marksmanRifleType | 
				rule
					weaponDamage: damage
					closeTypes: {shotgunType.
							submachineGunType}
					midTypes: {lmgType.
							assaultRifleType}
					farTypes: {rifleType.
							marksmanRifleType}
					edgeFactor: edge
					midFactor: middle ];
		yourself
]

{ #category : 'talent rules' }
CGTGBackpackCombatTalents >> versatileRule [
	<gameplayRuleSpec>
	^ self versatileEdgeFactor: 1.35 middleFactor: 1.10
]
