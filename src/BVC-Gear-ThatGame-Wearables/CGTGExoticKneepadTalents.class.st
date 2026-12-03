Class {
	#name : 'CGTGExoticKneepadTalents',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'catalog building' }
CGTGExoticKneepadTalents >> escapePlan [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Escape Plan';
		comment: 'In PvE, vaulting, climbing or dropping grants 10% movement speed for three seconds. Standing still for five seconds grants 20% for five seconds, and receiving a status effect grants 10% for five seconds. The strongest bonus applies up to 20% and does not stack with other movement speed bonuses. Status effects impose half their normal movement penalty. In PvP, grants 6% movement speed and reduces the status movement penalty by 30%.';
		scope: 'Equipped kneepads';
		addGameplayRule: #escapePlanRule;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticKneepadTalents >> escapePlanRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(movementSpeed movementSpeedGroup statusMovementImpairment)
		build: [ :speed :group :impairment | 
			CGTGEscapePlanRule new
				movementSpeed: speed
					group: group
					statusMovementImpairment: impairment;
				yourself ]
]

{ #category : 'catalog building' }
CGTGExoticKneepadTalents >> explosiveStaggerResistance [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Explosive Stagger Resistance';
		unit: #fraction;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticKneepadTalents >> explosiveStaggerResistanceStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #explosiveStaggerResistance
		groups: #()
		caps: #()
]

{ #category : 'catalog building' }
CGTGExoticKneepadTalents >> impervious [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Impervious';
		comment: 'Grants 40% Hazard Protection to you and allies within ten metres in PvE or 30 metres in PvP.';
		scope: 'Equipped kneepads';
		addGameplayRule: #imperviousRule;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticKneepadTalents >> imperviousRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(hazardProtection)
		build: [ :protection | 
			CGTGImperviousRule new
				hazardProtection: protection;
				yourself ]
]

{ #category : 'catalog building' }
CGTGExoticKneepadTalents >> ostracize [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Ostracize';
		comment: 'Shooting an enemy marks them while multiple enemies remain in combat. Only one mark can be active. In PvE, the mark lasts 15 seconds, the marked enemy deals 600% additional damage to you, and you deal 20% additional damage to other enemies. In PvP the mark lasts four seconds and the corresponding bonuses are 220% and 22%. The mark clears when its target dies or only one enemy remains.';
		scope: 'Equipped kneepads';
		addGameplayRule: #ostracizeRule;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticKneepadTalents >> ostracizeRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage damageTaken)
		build: [ :damage :incoming | 
			CGTGOstracizeRule new
				weaponDamage: damage damageTaken: incoming;
				yourself ]
]

{ #category : 'catalog building' }
CGTGExoticKneepadTalents >> parkour [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Parkour!';
		comment: 'Vaulting or completing a cover-to-cover move reloads your drawn weapon. It grants bonus armor equal to 25% of maximum armor for five seconds in PvE or 30% for three seconds in PvP.';
		scope: 'Equipped kneepads';
		addGameplayRule: #parkourRule;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticKneepadTalents >> parkourRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec references: #() build: [ CGTGParkourRule new ]
]

{ #category : 'catalog building' }
CGTGExoticKneepadTalents >> standYourGround [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Stand Your Ground';
		comment: 'Prevents stagger from ordinary explosions. Each stationary second adds 3% total weapon damage, up to ten stacks. Movement removes one stack per second.';
		scope: 'Equipped kneepads';
		addGameplayRule: #standYourGroundRule;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticKneepadTalents >> standYourGroundRule [
	<gameplayRuleSpec>
	^ CGGameplayRuleSpec
		references: #(weaponDamage totalWeaponDamageGroup explosiveStaggerResistance)
		build: [ :damage :group :resistance | 
			CGTGStandYourGroundRule new
				weaponDamage: damage
					group: group
					staggerResistance: resistance;
				yourself ]
]

{ #category : 'catalog building' }
CGTGExoticKneepadTalents >> statusMovementImpairment [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Status Movement Impairment';
		unit: #fraction;
		yourself
]

{ #category : 'catalog building' }
CGTGExoticKneepadTalents >> statusMovementImpairmentStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #statusMovementImpairment
		groups: #()
		caps: #()
]
