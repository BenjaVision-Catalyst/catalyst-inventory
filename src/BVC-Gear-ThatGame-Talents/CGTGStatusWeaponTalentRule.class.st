"
Arms a status after confirmed defeats by this carried weapon and applies it on the next confirmed hit. Contributes damage against a target with that status.
"
Class {
	#name : 'CGTGStatusWeaponTalentRule',
	#superclass : 'CGTGWeaponDamageTalentRule',
	#instVars : [
		'status',
		'killThreshold',
		'damageGroup'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'catalog' }
CGTGStatusWeaponTalentRule >> catalogDependencies [
	^ damageGroup
		ifNil: [ super catalogDependencies ]
		ifNotNil: [ super catalogDependencies , {damageGroup} ]
]

{ #category : 'stats' }
CGTGStatusWeaponTalentRule >> damageBonusFor: facts [
	^ (facts targetHasStatus: status) ifTrue: [ magnitude ] ifFalse: [ 0 ]
]

{ #category : 'stats' }
CGTGStatusWeaponTalentRule >> damageContributionFor: aBonus [
	damageGroup ifNil: [ ^ super damageContributionFor: aBonus ].
	^ CGStatContribution
		groupBonus: aBonus
		to: attribute
		group: damageGroup
		scope: CGStatScope equippedItem
]

{ #category : 'configuring' }
CGTGStatusWeaponTalentRule >> damageGroup: aGroup [
	self requireCatalogDraft.
	damageGroup := aGroup
]

{ #category : 'gameplay' }
CGTGStatusWeaponTalentRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	(self isHit: anEvent from: aWeapon) ifFalse: [ ^ #() ].
	(aBuild ruleStateFor: self origin: aWeapon) = killThreshold ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #applyStatus
			target: anEvent target
			value: status
			confirms: #statusApplied}
]

{ #category : 'testing' }
CGTGStatusWeaponTalentRule >> isHit: anEvent from: aWeapon [
	^ anEvent kind = #weaponHit
		and: [ anEvent source == aWeapon and: [ anEvent target notNil ] ]
]

{ #category : 'gameplay' }
CGTGStatusWeaponTalentRule >> nextStateAfter: anEvent state: previousKills origin: aWeapon [
	| count |
	(self isHit: anEvent from: aWeapon) ifFalse: [ ^ previousKills ].
	count := previousKills = killThreshold
			ifTrue: [ nil ]
			ifFalse: [ previousKills ].
	(anEvent factAt: #defeatedTarget) == true
		ifTrue: [ ^ (count ifNil: [ 0 ]) + 1 ].
	^ count
]

{ #category : 'configuring' }
CGTGStatusWeaponTalentRule >> status: aStatus afterKills: aCount [
	self requireCatalogDraft.
	aStatus isSymbol ifFalse: [ self error: 'Expected a status symbol' ].
	(aCount isInteger and: [ aCount > 0 ])
		ifFalse: [ self error: 'A status talent needs a positive defeat threshold' ].
	status := aStatus.
	killThreshold := aCount
]
