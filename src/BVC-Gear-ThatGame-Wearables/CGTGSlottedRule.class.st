Class {
	#name : 'CGTGSlottedRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'minorAttributes',
		'flatStats',
		'groupedStats',
		'pveBonus',
		'pvpBonus'
	],
	#category : 'BVC-Gear-ThatGame-Wearables',
	#package : 'BVC-Gear-ThatGame-Wearables'
}

{ #category : 'initialization' }
CGTGSlottedRule >> bonus: amount [
	self pveBonus: amount pvpBonus: amount
]

{ #category : 'validation' }
CGTGSlottedRule >> catalogDependencies [
	^ minorAttributes , flatStats
		, (groupedStats
				flatCollect: [ :entry | 
					{entry key.
						entry value} ])
]

{ #category : 'gameplay' }
CGTGSlottedRule >> effectsFor: anEvent in: aBuild origin: aMask [
	^ #()
]

{ #category : 'initialization' }
CGTGSlottedRule >> minorAttributes: attributes flatStats: flat groupedStats: grouped [
	minorAttributes := attributes.
	flatStats := flat.
	groupedStats := grouped
]

{ #category : 'initialization' }
CGTGSlottedRule >> pveBonus: pve pvpBonus: pvp [
	pveBonus := pve.
	pvpBonus := pvp
]

{ #category : 'stats' }
CGTGSlottedRule >> statContributionsFor: aContext in: aBuild origin: aMask [
	| count magnitude scope |
	count := aMask minorAttributeRolls
			count: [ :roll | minorAttributes identityIncludes: roll value attribute ].
	count = 0 ifTrue: [ ^ #() ].
	magnitude := count
			* (aContext effectiveCombatMode == #pvp ifTrue: [ pvpBonus ] ifFalse: [ pveBonus ]).
	scope := CGStatScope unrestricted.
	^ (flatStats
		collect: [ :attribute | 
			CGStatContribution
				flat: magnitude
				to: attribute
				scope: scope ])
		, (groupedStats
				collect: [ :entry | 
					CGStatContribution
						groupBonus: magnitude
						to: entry key
						group: entry value
						scope: scope ])
]
