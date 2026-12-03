Class {
	#name : 'CGTGOrtizAssaultInterfaceRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamage'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'catalog' }
CGTGOrtizAssaultInterfaceRule >> catalogDependencies [
	^ {weaponDamage}
]

{ #category : 'gameplay' }
CGTGOrtizAssaultInterfaceRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| state section defeated |
	state := (aBuild ruleStateFor: self origin: aWeapon) ifNil: [ ^ #() ].
	(self leavesScopeOn: anEvent origin: aWeapon)
		ifTrue: [ ^ state
				ifEmpty: [ #() ]
				ifNotEmpty: [ {CGGameplayEffect
							kind: #clearHighlightedBodySections
							target: aWeapon
							value: nil} ] ].
	defeated := anEvent defeatedEnemy.
	(defeated notNil and: [ state includesKey: defeated ])
		ifTrue: [ ^ {CGGameplayEffect
					kind: #clearHighlightedBodySection
					target: defeated
					value: (state at: defeated)} ].
	section := self
			newSectionOn: anEvent
			state: state
			origin: aWeapon.
	section
		ifNotNil: [ ^ {CGGameplayEffect
					kind: #highlightBodySection
					target: anEvent target
					value: section} ].
	(anEvent source == aWeapon and: [ anEvent shotHitEnemy ]) ifFalse: [ ^ #() ].
	section := state at: anEvent target ifAbsent: [ ^ #() ].
	(anEvent factAt: #bodySection) == section ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			modifyShotDamageOf: aWeapon
			with: (CGStatContribution
					amplifier: 8 / 5
					to: weaponDamage
					scope: CGStatScope equippedItem)}
]

{ #category : 'private' }
CGTGOrtizAssaultInterfaceRule >> leavesScopeOn: anEvent origin: aWeapon [
	(anEvent weaponSwap ifNotNil: [ :swap | swap source == aWeapon ]) == true
		ifTrue: [ ^ true ].
	^ anEvent source == aWeapon and: [ anEvent kind == #weaponUnscoped ]
]

{ #category : 'private' }
CGTGOrtizAssaultInterfaceRule >> newSectionOn: anEvent state: previous origin: aWeapon [
	| sections sample |
	(anEvent source == aWeapon
		and: [ anEvent kind == #weaponTargetSections
				and: [ (previous includesKey: anEvent target) not ] ]) ifFalse: [ ^ nil ].
	sections := anEvent factAt: #bodySections.
	sections ifEmpty: [ ^ nil ].
	sections size = 1 ifTrue: [ ^ sections first ].
	sample := (anEvent factAt: #targetSample)
			ifNil: [ self
					error: 'Ortiz Assault Interface needs the confirmed sample for several body sections' ].
	^ sections at: ((sample * sections size) floor + 1 min: sections size)
]

{ #category : 'gameplay' }
CGTGOrtizAssaultInterfaceRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	| next defeated section |
	(self leavesScopeOn: anEvent origin: aWeapon) ifTrue: [ ^ nil ].
	(anEvent source == aWeapon and: [ anEvent kind == #weaponScoped ])
		ifTrue: [ ^ previous ifNil: [ IdentityDictionary new ] ].
	previous ifNil: [ ^ nil ].
	defeated := anEvent defeatedEnemy.
	(defeated notNil and: [ previous includesKey: defeated ])
		ifTrue: [ next := previous copy.
			next removeKey: defeated.
			^ next ].
	section := (self
			newSectionOn: anEvent
			state: previous
			origin: aWeapon) ifNil: [ ^ previous ].
	next := previous copy.
	next at: anEvent target put: section.
	^ next
]

{ #category : 'catalog' }
CGTGOrtizAssaultInterfaceRule >> weaponDamage: anAttribute [
	self requireCatalogDraft.
	weaponDamage := anAttribute
]
