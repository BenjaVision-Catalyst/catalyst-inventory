"
Shares direct gadget eligibility and continuous equipment checks for deployment talents.
"
Class {
	#name : 'CGTGGadgetDeploymentRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'eligibleGadgets'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'publishing' }
CGTGGadgetDeploymentRule >> catalogDependencies [
	^ {eligibleGadgets}
]

{ #category : 'configuring' }
CGTGGadgetDeploymentRule >> eligibleGadgets: aPool [
	self requireCatalogDraft.
	eligibleGadgets := aPool
]

{ #category : 'encounter state' }
CGTGGadgetDeploymentRule >> entriesIn: state during: aVestPeriod [
	^ (state notNil and: [ state key == aVestPeriod ])
		ifTrue: [ state value ]
		ifFalse: [ IdentityDictionary new ]
]

{ #category : 'testing' }
CGTGGadgetDeploymentRule >> includesGadget: aGadget in: aBuild [
	^ (aBuild includesEquippedGadget: aGadget)
		and: [ eligibleGadgets includes: aGadget item ]
]

{ #category : 'encounter state' }
CGTGGadgetDeploymentRule >> stateWith: entries during: aVestPeriod [
	^ entries ifEmpty: [ nil ] ifNotEmpty: [ aVestPeriod -> entries ]
]
