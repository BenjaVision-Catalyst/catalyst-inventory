"
Authors Measured and Perfectly Measured with the same magazine behavior.
"
Class {
	#name : 'CGTGMeasuredTalents',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'talents' }
CGTGMeasuredTalents >> measured [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Measured';
		comment: 'The first half of the magazine grants 25% Rate of Fire and reduces Weapon Damage by 25%. The second half reduces Rate of Fire by 18% and grants 30% Total Weapon Damage. The middle round of an odd-capacity magazine uses the normal stats.';
		scope: 'Equipped weapon';
		addGameplayRule: #measuredRule;
		yourself
]

{ #category : 'gameplay rules' }
CGTGMeasuredTalents >> measuredRule [
	<gameplayRuleSpec>
	^ self measuredRuleWithFirstHalfDamage: -0.25 secondHalfDamage: 0.30
]

{ #category : 'gameplay rules' }
CGTGMeasuredTalents >> measuredRuleWithFirstHalfDamage: firstHalfDamage secondHalfDamage: secondHalfDamage [
	^ CGGameplayRuleSpec
		references: #(rateOfFire weaponTalentGroup weaponDamage weaponDamageGroup totalWeaponDamageGroup)
		build: [ :rate :rateGroup :damage :damageGroup :totalDamageGroup | 
			| scope |
			scope := CGStatScope equippedItem.
			CGTGMagazineHalfRule
				firstHalf: {CGStatContribution
							groupBonus: 0.25
							to: rate
							group: rateGroup
							scope: scope.
						CGStatContribution
							groupBonus: firstHalfDamage
							to: damage
							group: damageGroup
							scope: scope}
				secondHalf: {CGStatContribution
							groupBonus: -0.18
							to: rate
							group: rateGroup
							scope: scope.
						CGStatContribution
							groupBonus: secondHalfDamage
							to: damage
							group: totalDamageGroup
							scope: scope} ]
]

{ #category : 'talents' }
CGTGMeasuredTalents >> perfectlyMeasured [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Measured';
		comment: 'The first half of the magazine grants 25% Rate of Fire and reduces Weapon Damage by 30%. The second half reduces Rate of Fire by 18% and grants 38% Total Weapon Damage. The middle round of an odd-capacity magazine uses the normal stats.';
		scope: 'Equipped weapon';
		addGameplayRule: #perfectlyMeasuredRule;
		relatedTo: #measured;
		yourself
]

{ #category : 'gameplay rules' }
CGTGMeasuredTalents >> perfectlyMeasuredRule [
	<gameplayRuleSpec>
	^ self measuredRuleWithFirstHalfDamage: -0.30 secondHalfDamage: 0.38
]
