"
Adds Total Gadget Repair while the wearer has full regular armor.
"
Class {
	#name : 'CGTGSafeguardRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'repair',
		'group',
		'bonus'
	],
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'publishing' }
CGTGSafeguardRule >> catalogDependencies [
	^ {repair.
		group}
]

{ #category : 'gameplay' }
CGTGSafeguardRule >> effectsFor: anEvent in: aBuild origin: anItem [
	^ #()
]

{ #category : 'configuring' }
CGTGSafeguardRule >> repair: anAttribute group: aGroup bonus: aFraction [
	self requireCatalogDraft.
	repair := anAttribute.
	group := aGroup.
	bonus := aFraction
]

{ #category : 'stat calculation' }
CGTGSafeguardRule >> statContributionsFor: aContext in: aBuild origin: anItem [
	| armor |
	armor := aContext wearerArmor ifNil: [ ^ #() ].
	armor current = armor maximum ifFalse: [ ^ #() ].
	^ {CGStatContribution
			groupBonus: bonus
			to: repair
			group: group
			scope: CGStatScope unrestricted}
]
