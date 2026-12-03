"
Repairs a fraction of missing armor on critical hits under the threshold or during the defeat window.
"
Class {
	#name : 'CGTGClutchRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'weaponDamageBonus',
		'pve',
		'pvp'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'publishing' }
CGTGClutchRule >> catalogDependencies [
	^ {weaponDamageBonus}
]

{ #category : 'gameplay' }
CGTGClutchRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| period armor windows mode profile expiry missing |
	(anEvent hitEnemy
		and: [ (anEvent factAt: #critical) == true
				and: [ aBuild includesEquippedWeapon: anEvent source ] ]) ifFalse: [ ^ #() ].
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ #() ].
	armor := (anEvent factAt: #wearerArmor) ifNil: [ ^ #() ].
	missing := armor maximum - armor current.
	missing <= 0 ifTrue: [ ^ #() ].
	mode := anEvent combatMode.
	profile := self profileFor: mode.
	windows := self
			windowsFrom: (aBuild ruleStateFor: self origin: anItem)
			during: period.
	expiry := windows at: mode ifAbsent: [ anEvent time ].
	(armor current * 100 < (armor maximum * profile first)
		or: [ anEvent time < expiry ]) ifFalse: [ ^ #() ].
	^ {CGGameplayEffect
			kind: #repairArmor
			target: armor wearer
			value: missing * profile second
			confirms: #armorRepaired}
]

{ #category : 'testing' }
CGTGClutchRule >> isDefeatOn: anEvent in: aBuild [
	anEvent kind == #grenadeResolved
		ifTrue: [ ^ ((anEvent factAt: #grenadeDefeats) ifNil: [ 0 ]) > 0 ].
	^ anEvent isWearerDefeatIn: aBuild
]

{ #category : 'encounter state' }
CGTGClutchRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anItem [
	| period windows mode duration |
	(self isDefeatOn: anEvent in: aBuild) ifFalse: [ ^ previous ].
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ nil ].
	mode := anEvent combatMode.
	duration := (self profileFor: mode) third.
	mode == #pve
		ifTrue: [ duration := duration + (self redCoreCountIn: aBuild) min: 10 ].
	windows := (self windowsFrom: previous during: period) copy.
	windows at: mode put: anEvent time + duration.
	^ period -> windows
]

{ #category : 'profiles' }
CGTGClutchRule >> profileFor: aMode [
	^ aMode == #pvp ifTrue: [ pvp ] ifFalse: [ pve ]
]

{ #category : 'equipment' }
CGTGClutchRule >> redCoreCountIn: aBuild [
	^ aBuild equippedItems
		count: [ :item | 
			item item isGear
				and: [ (item majorAttributeRolls
						anySatisfy: [ :roll | roll value attribute == weaponDamageBonus ])
						or: [ item item attributeLayout fixedValues
								anySatisfy: [ :value | value attribute == weaponDamageBonus ] ] ] ]
]

{ #category : 'configuring' }
CGTGClutchRule >> weaponDamageCore: anAttribute pve: pveProfile pvp: pvpProfile [
	self requireCatalogDraft.
	weaponDamageBonus := anAttribute.
	pve := pveProfile asArray copy.
	pvp := pvpProfile asArray copy
]

{ #category : 'encounter state' }
CGTGClutchRule >> windowsFrom: previous during: aPeriod [
	^ (previous notNil and: [ previous key == aPeriod ])
		ifTrue: [ previous value ]
		ifFalse: [ Dictionary new ]
]
