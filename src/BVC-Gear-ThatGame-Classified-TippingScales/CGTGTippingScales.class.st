Class {
	#name : 'CGTGTippingScales',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-TippingScales',
	#package : 'BVC-Gear-ThatGame-Classified-TippingScales'
}

{ #category : 'catalog building' }
CGTGTippingScales >> snowball [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Snowball';
		comment: 'Raises Throttle Control Critical Hit Damage per stack from 5% to 8% in PvE and from 2% to 3% in PvP.';
		scope: 'Tipping Scales backpack';
		yourself
]

{ #category : 'catalog building' }
CGTGTippingScales >> sustainability [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Sustainability';
		comment: 'Raises the Throttle Control cap from 50 to 75 stacks in PvE and from 40 to 60 in PvP.';
		scope: 'Tipping Scales chest';
		yourself
]

{ #category : 'catalog building' }
CGTGTippingScales >> throttleControl [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Throttle Control';
		comment: 'Confirmed shots build up to 50 stacks in PvE or 40 in PvP. In PvE each stack grants 0.5% Weapon Handling and 5% Critical Hit Damage. In PvP it grants 0.6% Weapon Handling and 2% Critical Hit Damage. While idle, stacks fall by six per second in PvE or four in PvP unless an enemy is suppressed.';
		scope: 'Four Tipping Scales pieces';
		addGameplayRule: #throttleControlRule;
		yourself
]

{ #category : 'catalog building' }
CGTGTippingScales >> throttleControlRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(weaponHandling criticalHitDamage)
		build: [ :handling :damage | 
			CGTGThrottleControlRule new
				weaponHandling: handling criticalHitDamage: damage;
				yourself ])
		linking: #(sustainability snowball)
			configure: [ :rule :chest :backpack | rule sustainability: chest snowball: backpack ];
		yourself
]

{ #category : 'catalog building' }
CGTGTippingScales >> tippingScales [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Tipping Scales'
		configureCore: [ :piece | self addWeaponDamageCoreTo: piece ])
		bonusAt: 2
			with: {CGSetStatSpec
						groupBonus: 0.30
						to: #magazineCapacity
						group: #magazineSizeGroup};
		bonusAt: 3 with: (self weaponDamage: 0.30 for: #lightMachineGun);
		bonusAt: 4 talents: #(throttleControl);
		upgrade: #sustainability
			forType: #chest
			atPieces: 4;
		upgrade: #snowball
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]
