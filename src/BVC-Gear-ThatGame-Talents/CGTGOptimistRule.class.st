"
Adds weapon damage for each complete tenth of the magazine that is missing.
"
Class {
	#name : 'CGTGOptimistRule',
	#superclass : 'CGTGWeaponDamageTalentRule',
	#instVars : [
		'group'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'catalog' }
CGTGOptimistRule >> catalogDependencies [
	^ super catalogDependencies , {group}
]

{ #category : 'stats' }
CGTGOptimistRule >> damageBonusFor: facts [
	^ facts magazineCapacity
		ifNil: [ 0 ]
		ifNotNil: [ :capacity | (capacity - facts roundsRemaining) * 10 // capacity * magnitude ]
]

{ #category : 'stats' }
CGTGOptimistRule >> damageContributionFor: aBonus [
	^ CGStatContribution
		groupBonus: aBonus
		to: attribute
		group: group
		scope: CGStatScope equippedItem
]

{ #category : 'configuring' }
CGTGOptimistRule >> group: aGroup [
	self requireCatalogDraft.
	group := aGroup
]
