Class {
	#name : 'CGTGRigger',
	#superclass : 'CGTGClassifiedGear',
	#category : 'BVC-Gear-ThatGame-Classified-Rigger',
	#package : 'BVC-Gear-ThatGame-Classified-Rigger'
}

{ #category : 'catalog building' }
CGTGRigger >> bestBuds [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Best Buds';
		comment: 'Raises Tend and Befriend Gadget Damage from 25% to 50% in PvE and from 14% to 18% in PvP.';
		scope: 'Rigger chest';
		yourself
]

{ #category : 'catalog building' }
CGTGRigger >> completeUptime [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Complete Uptime';
		comment: 'Cancelling one of your deployed gadgets resets its cooldown.';
		scope: 'Rigger backpack';
		yourself
]

{ #category : 'catalog building' }
CGTGRigger >> rigger [
	<itemSetDefinition>
	^ (self
		classifiedNamed: 'Rigger'
		configureCore: [ :piece | self addUtilityCoreTo: piece ])
		bonusAt: 2 with: {CGSetStatSpec flat: 0.15 to: #gadgetHaste};
		bonusAt: 3
			with: {CGSetStatSpec
						groupBonus: 0.15
						to: #gadgetDuration
						group: #gadgetDurabilityGroup};
		bonusAt: 4 talents: #(tendAndBefriend);
		upgrade: #bestBuds
			forType: #chest
			atPieces: 4;
		upgrade: #completeUptime
			forType: #backpack
			atPieces: 4;
		lootFrom: #(lootLightZone lootDarkZone);
		yourself
]

{ #category : 'catalog building' }
CGTGRigger >> tendAndBefriend [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Tend and Befriend';
		comment: 'Deploying a gadget or using, retargeting or repairing one you have deployed adds 25% Gadget Damage to that gadget for ten seconds in PvE, or 14% for five seconds in PvP. The bonus expires before another interaction can trigger it.';
		scope: 'Four Rigger pieces';
		addGameplayRule: #tendAndBefriendRule;
		yourself
]

{ #category : 'catalog building' }
CGTGRigger >> tendAndBefriendRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #(gadgetDamage gadgetBonusGroup)
		build: [ :damage :group | 
			CGTGTendAndBefriendRule new
				gadgetDamage: damage group: group;
				yourself ])
		linking: #(bestBuds completeUptime)
			configure: [ :rule :chest :backpack | rule bestBuds: chest completeUptime: backpack ];
		yourself
]
