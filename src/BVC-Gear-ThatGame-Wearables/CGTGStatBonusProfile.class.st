Class {
	#name : 'CGTGStatBonusProfile',
	#superclass : 'CFObject',
	#instVars : [
		'flatStats',
		'groupedStats',
		'scope'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'instance creation' }
CGTGStatBonusProfile class >> flat: flat grouped: grouped scope: aScope [
	^ self new
		initializeFlat: flat
		grouped: grouped
		scope: aScope
]

{ #category : 'validation' }
CGTGStatBonusProfile >> catalogDependencies [
	^ flatStats
		, (groupedStats
				flatCollect: [ :entry | 
					{entry key.
						entry value} ]) , scope catalogDependencies
]

{ #category : 'stats' }
CGTGStatBonusProfile >> contributionsFor: amount [
	amount = 0 ifTrue: [ ^ #() ].
	^ (flatStats
		collect: [ :attribute | 
			CGStatContribution
				flat: amount
				to: attribute
				scope: scope ])
		, (groupedStats
				collect: [ :entry | 
					CGStatContribution
						groupBonus: amount
						to: entry key
						group: entry value
						scope: scope ])
]

{ #category : 'initialization' }
CGTGStatBonusProfile >> initializeFlat: flat grouped: grouped scope: aScope [
	flatStats := flat asArray copy.
	groupedStats := grouped asArray copy.
	scope := aScope.
	^ self
]
