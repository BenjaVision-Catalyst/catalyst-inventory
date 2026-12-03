Class {
	#name : 'CGGameplayRuleGrant',
	#superclass : 'CFObject',
	#instVars : [
		'provider',
		'source',
		'recipient',
		'rules'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGGameplayRuleGrant class >> from: aProvider sourcing: aSource to: aRecipient rules: someRules [
	^ self new
		initializeProvider: aProvider
		source: aSource
		recipient: aRecipient
		rules: someRules
]

{ #category : 'initialization' }
CGGameplayRuleGrant >> initializeProvider: aProvider source: aSource recipient: aRecipient rules: someRules [
	provider := aProvider.
	source := aSource.
	recipient := aRecipient.
	rules := someRules asArray copy.
	^ self
]

{ #category : 'accessing' }
CGGameplayRuleGrant >> provider [
	^ provider
]

{ #category : 'accessing' }
CGGameplayRuleGrant >> recipient [
	^ recipient
]

{ #category : 'enumerating' }
CGGameplayRuleGrant >> rulesDo: aBlock [
	rules do: aBlock
]

{ #category : 'comparing' }
CGGameplayRuleGrant >> sameActivationAs: anotherGrant [
	^ provider == anotherGrant provider
		and: [ source == anotherGrant source and: [ recipient == anotherGrant recipient ] ]
]

{ #category : 'accessing' }
CGGameplayRuleGrant >> source [
	^ source
]
