Class {
	#name : 'CGTGAbridgedRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'gameplay' }
CGTGAbridgedRule >> effectsFor: anEvent in: aBuild origin: aMask [
	^ #()
]

{ #category : 'gameplay' }
CGTGAbridgedRule >> grantIn: aBuild origin: aMask [
	| primary secondary ownedTalents ownedRules talents rules |
	primary := (aBuild equippedHandheldInRole: #primary) ifNil: [ ^ nil ].
	secondary := (aBuild equippedHandheldInRole: #secondary) ifNil: [ ^ nil ].
	(primary type == secondary type
		and: [ primary item canShareTalents and: [ secondary item canShareTalents ] ])
		ifFalse: [ ^ nil ].
	ownedTalents := primary talents.
	ownedRules := ownedTalents flatCollect: #gameplayRules.
	talents := secondary talents
			reject: [ :talent | 
				(ownedTalents identityIncludes: talent)
					or: [ talent gameplayRules anySatisfy: #triggersOnWeaponSwap ] ].
	rules := (talents flatCollect: #gameplayRules)
			reject: [ :rule | ownedRules identityIncludes: rule ].
	rules ifEmpty: [ ^ nil ].
	^ (CGGameplayRuleGrant
		from: aMask
		sourcing: secondary
		to: primary
		rules: rules)
		combatMode: #pve;
		yourself
]
