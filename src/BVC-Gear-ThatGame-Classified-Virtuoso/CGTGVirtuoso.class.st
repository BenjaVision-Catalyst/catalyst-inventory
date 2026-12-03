Class {
	#name : 'CGTGVirtuoso',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-Virtuoso',
	#package : 'BVC-Gear-ThatGame-Classified-Virtuoso'
}

{ #category : 'catalog building' }
CGTGVirtuoso >> accelerando [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Accelerando';
		comment: 'Reduces the number of alternating range stacks that trigger both Symphony profiles from four to three.';
		scope: 'Virtuoso backpack';
		yourself
]

{ #category : 'catalog building' }
CGTGVirtuoso >> fortissimo [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Fortissimo';
		comment: 'Doubles Symphony Weapon Damage bonuses.';
		scope: 'Virtuoso chest';
		yourself
]

{ #category : 'catalog building' }
CGTGVirtuoso >> symphony [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Symphony';
		comment: 'A defeat within 25 metres adds 40% Rifle and Marksman Rifle Damage and 30% Headshot Damage in PvE. A farther defeat adds 40% Shotgun, SMG and Pistol Damage and 25% bonus armor. Both give 20% Assault Rifle and LMG Damage for 15 seconds. PvP lasts eight seconds and uses 38% close damage, 26% headshot damage, 22% far damage, 30% far bonus armor and 24% shared weapon damage. Alternating qualifying ranges while buffs are inactive builds four stacks. The fourth grants both profiles at 1.5 times strength.';
		scope: 'Four Virtuoso pieces';
		addGameplayRule: #symphonyRule;
		yourself
]

{ #category : 'catalog building' }
CGTGVirtuoso >> symphonyRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(weaponDamage weaponDamageGroup headshotDamage)
		build: [ :damage :group :headshot | 
			CGTGSymphonyRule new
				weaponDamage: damage
					group: group
					headshotDamage: headshot;
				yourself ])
		linking: #(rifle marksmanRifle shotgun submachineGun pistol assaultRifle lightMachineGun fortissimo accelerando)
			configure: [ :rule :rifle :marksman :shotgun :smg :pistol :ar :lmg :chest :backpack | 
				rule
					closeWeapons: {rifle.
							marksman}
					farWeapons: {shotgun.
							smg.
							pistol}
					sharedWeapons: {ar.
							lmg}
					fortissimo: chest
					accelerando: backpack ];
		yourself
]

{ #category : 'catalog building' }
CGTGVirtuoso >> virtuoso [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Virtuoso'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 2
			with: {CGSetStatSpec flat: 0.15 to: #weaponHandling.
					CGSetStatSpec
						groupBonus: 0.15
						to: #magazineCapacity
						group: #magazineSizeGroup};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.15
						to: #weaponDamage
						group: #weaponDamageGroup};
		bonusAt: 4 talents: #(symphony);
		upgrade: #fortissimo
			forType: #chest
			atPieces: 4;
		upgrade: #accelerando
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]
