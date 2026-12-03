"
Adds weapon damage for each complete tenth of the magazine that is missing.
"
Class {
	#name : 'CGThatGameOptimistRule',
	#superclass : 'CGThatGameWeaponDamageTalentRule',
	#instVars : [
		'group'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'catalog' }
CGThatGameOptimistRule >> catalogDependencies [
	^ super catalogDependencies , {group}
]

{ #category : 'stats' }
CGThatGameOptimistRule >> damageBonusFor: facts [
	^ facts magazineCapacity
		ifNil: [ 0 ]
		ifNotNil: [ :capacity | (capacity - facts roundsRemaining) * 10 // capacity * magnitude ]
]

{ #category : 'stats' }
CGThatGameOptimistRule >> damageContributionFor: aBonus [
	^ CGStatContribution
		groupBonus: aBonus
		to: attribute
		group: group
		scope: CGStatScope equippedItem
]

{ #category : 'configuring' }
CGThatGameOptimistRule >> group: aGroup [
	self requireCatalogDraft.
	group := aGroup
]
