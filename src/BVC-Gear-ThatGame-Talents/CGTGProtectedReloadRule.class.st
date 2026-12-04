"
Shares bonus armor with the wearer and allies for their individual reload intervals.
"
Class {
	#name : 'CGTGProtectedReloadRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'armour',
		'bonusArmour',
		'pve',
		'pvp'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'configuring' }
CGTGProtectedReloadRule >> armour: anArmourAttribute bonusArmour: aBonusAttribute pve: pveProfile pvp: pvpProfile [
	self requireCatalogDraft.
	armour := anArmourAttribute.
	bonusArmour := aBonusAttribute.
	pve := pveProfile asArray copy.
	pvp := pvpProfile asArray copy
]

{ #category : 'gameplay' }
CGTGProtectedReloadRule >> bonusOn: anEvent in: aBuild [
	| armor actor mode profile fraction cores |
	(anEvent factAt: #reloading) == true ifFalse: [ ^ nil ].
	armor := (anEvent factAt: #wearerArmor) ifNil: [ ^ nil ].
	actor := anEvent source.
	mode := anEvent combatMode.
	profile := mode == #pvp ifTrue: [ pvp ] ifFalse: [ pve ].
	actor == armor wearer
		ifTrue: [ fraction := profile first ]
		ifFalse: [ (anEvent factAt: #allied) == true ifFalse: [ ^ nil ].
			cores := aBuild equippedItems
					count: [ :item | item majorAttributeRolls anySatisfy: [ :roll | roll value attribute == armour ] ].
			fraction := profile second * (cores min: 6) / 6 ].
	^ fraction > 0 ifTrue: [ mode -> (fraction * armor maximum) ]
]

{ #category : 'publishing' }
CGTGProtectedReloadRule >> catalogDependencies [
	^ {armour.
		bonusArmour}
]

{ #category : 'gameplay' }
CGTGProtectedReloadRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| before after actor newBonus contribution |
	before := aBuild ruleStateFor: self origin: aVest.
	after := self
			nextStateAfter: anEvent
			state: before
			in: aBuild
			origin: aVest.
	before == after ifTrue: [ ^ #() ].
	after
		ifNil: [ ^ before keys
				collect: [ :recipient | CGSustainedStatEffect revokeFor: recipient replacing: aVest ] ].
	actor := anEvent source.
	newBonus := after
			at: actor
			ifAbsent: [ ^ {CGSustainedStatEffect revokeFor: actor replacing: aVest} ].
	contribution := CGStatContribution
			flat: newBonus value
			to: bonusArmour
			scope: (CGStatScope sourceType: nil combatMode: newBonus key).
	^ {CGSustainedStatEffect
			grant: {contribution}
			to: actor
			replacing: aVest}
]

{ #category : 'encounter state' }
CGTGProtectedReloadRule >> nextStateAfter: anEvent state: previousState in: aBuild origin: aVest [
	| actor nextBonus previousBonus next |
	(aBuild equippedItems identityIncludes: aVest) ifFalse: [ ^ nil ].
	anEvent kind == #actorReloadChanged ifFalse: [ ^ previousState ].
	actor := anEvent source.
	nextBonus := self bonusOn: anEvent in: aBuild.
	previousBonus := previousState
			ifNotNil: [ :state | state at: actor ifAbsent: [ nil ] ].
	nextBonus = previousBonus ifTrue: [ ^ previousState ].
	next := previousState
			ifNil: [ IdentityDictionary new ]
			ifNotNil: [ :presentValue | presentValue copy ].
	nextBonus
		ifNil: [ next removeKey: actor ifAbsent: [  ] ]
		ifNotNil: [ next at: actor put: nextBonus ].
	^ next ifEmpty: [ nil ]
]

{ #category : 'testing' }
CGTGProtectedReloadRule >> receivesEventsWhileUnequipped [
	^ true
]
