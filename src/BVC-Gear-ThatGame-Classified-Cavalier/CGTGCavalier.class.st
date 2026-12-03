Class {
	#name : 'CGTGCavalier',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-Cavalier',
	#package : 'BVC-Gear-ThatGame-Classified-Cavalier'
}

{ #category : 'catalog building' }
CGTGCavalier >> cavalier [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Cavalier'
		configureCore: [ :piece | self addArmourCoreTo: piece ])
		bonusAt: 2 with: {CGSetStatSpec flat: 0.30 to: #hazardProtection};
		bonusAt: 3 with: {CGSetStatSpec flat: 0.40 to: #gadgetRepairBonus};
		bonusAt: 4 talents: #(charging);
		upgrade: #overcharging
			forType: #chest
			atPieces: 4;
		upgrade: #safeCharging
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGCavalier >> cavalierChargingRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(damageTaken hazardProtectionStat movementDebuffImmunity)
		build: [ :damage :hazard :immunity | 
			CGTGChargingRule new
				damageTaken: damage
					hazardProtectionRule: hazard
					movementDebuffImmunity: immunity;
				yourself ])
		linking: #(overcharging safeCharging)
			configure: [ :rule :chest :backpack | rule chestTalent: chest backpackTalent: backpack ];
		yourself
]

{ #category : 'catalog building' }
CGTGCavalier >> charging [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Charging / Charged';
		comment: 'Each second out of cover in combat reduces incoming gadget damage by 5% up to 50% in PvE, or by 8% up to 48% in PvP. At full charge you gain movement speed debuff immunity and share it, your Hazard Protection and your incoming gadget damage reduction with allies for ten seconds in PvE or 18 seconds in PvP. PvP sharing requires a premade party.';
		scope: 'Four Cavalier pieces';
		addGameplayRule: #cavalierChargingRule;
		yourself
]

{ #category : 'catalog building' }
CGTGCavalier >> movementDebuffImmunity [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Movement Debuff Immunity';
		unit: #fraction;
		yourself
]

{ #category : 'catalog building' }
CGTGCavalier >> movementDebuffImmunityStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #movementDebuffImmunity
		groups: #()
		caps: #()
]

{ #category : 'catalog building' }
CGTGCavalier >> overcharging [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Overcharging';
		comment: 'With four Cavalier pieces and the set''s chest equipped, maximum incoming gadget damage reduction rises to 70% in PvE or 72% in PvP.';
		scope: 'Cavalier chest';
		yourself
]

{ #category : 'catalog building' }
CGTGCavalier >> safeCharging [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Safe Charging';
		comment: 'With four Cavalier pieces and the set''s backpack equipped, each second out of cover in combat grants 10% incoming gadget damage reduction in PvE or 12% in PvP.';
		scope: 'Cavalier backpack';
		yourself
]
