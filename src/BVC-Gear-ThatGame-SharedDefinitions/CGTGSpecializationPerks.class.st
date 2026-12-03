Class {
	#name : 'CGTGSpecializationPerks',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'catalog building' }
CGTGSpecializationPerks >> coverArmor: aFraction in: aCoverState [
	^ CGGameplayRuleSpec
		references: #(situationalBonusArmor)
		build: [ :armor | 
			CGTGCoverArmorRule new
				bonusArmor: armor
					state: aCoverState
					fraction: aFraction;
				yourself ]
]

{ #category : 'catalog building' }
CGTGSpecializationPerks >> flatBonus: anAmount to: anAttributeName scope: aScope [
	^ CGGameplayRuleSpec
		references: {anAttributeName}
		build: [ :attribute | 
			CGStatModifierRule
				contributions: {CGStatContribution
							flat: anAmount
							to: attribute
							scope: aScope} ]
]

{ #category : 'catalog building' }
CGTGSpecializationPerks >> groupBonus: anAmount to: anAttributeName group: aGroupName [
	^ CGGameplayRuleSpec
		references: {anAttributeName.
				aGroupName}
		build: [ :attribute :group | 
			CGStatModifierRule
				contributions: {CGStatContribution
							groupBonus: anAmount
							to: attribute
							group: group
							scope: CGStatScope unrestricted} ]
]

{ #category : 'catalog building' }
CGTGSpecializationPerks >> perkNamed: aLabel category: aCategory comment: aComment [
	^ CGSpecializationPerkSpec new
		specialization: self specialization;
		label: aLabel;
		category: aCategory;
		comment: aComment;
		yourself
]

{ #category : 'catalog building' }
CGTGSpecializationPerks >> rifleHeadshotBonus: anAmount [
	^ (CGGameplayRuleSpec
		references: #()
		build: [ CGTGPassiveStatRule new
				bonuses: #();
				yourself ])
		linking: #(headshotDamage rifle marksmanRifle)
			configure: [ :rule :headshot :rifle :marksman | 
				rule
					addBonuses: ({rifle.
							marksman}
							collect: [ :type | 
								CGStatContribution
									flat: anAmount
									to: headshot
									scope: (CGStatScope sourceType: type) ]) ];
		yourself
]

{ #category : 'catalog building' }
CGTGSpecializationPerks >> specialization [
	^ self subclassResponsibility
]

{ #category : 'catalog building' }
CGTGSpecializationPerks >> tacticalDamageBonus: aFraction when: aCondition [
	^ CGGameplayRuleSpec
		references: #(weaponDamage gadgetDamage grenadeDamage meleeDamage)
		build: [ :weapon :gadget :grenade :melee | 
			CGTGTacticalLinkRule new
				condition: aCondition
					contributions: ({weapon.
							gadget.
							grenade.
							melee}
							collect: [ :attribute | 
								CGStatContribution
									amplifier: 1 + aFraction
									to: attribute
									scope: CGStatScope unrestricted ]);
				yourself ]
]

{ #category : 'catalog building' }
CGTGSpecializationPerks >> weaponDamageBonus: anAmount for: aTypeName [
	^ (CGGameplayRuleSpec
		references: #()
		build: [ CGTGPassiveStatRule new
				bonuses: #();
				yourself ])
		linking: #(weaponDamage weaponDamageGroup) , {aTypeName}
			configure: [ :rule :damage :group :type | 
				rule
					addBonuses: {CGStatContribution
								groupBonus: anAmount
								to: damage
								group: group
								scope: (CGStatScope sourceType: type)} ];
		yourself
]
