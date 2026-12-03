Class {
	#name : 'CGTGSepticShockRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'damageTaken'
	],
	#category : 'BVC-Gear-ThatGame-Gameplay - Weapons',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay - Weapons'
}

{ #category : 'private' }
CGTGSepticShockRule >> activeExpiriesOn: aTarget at: aTime in: previous [
	previous ifNil: [ ^ #() ].
	^ (previous at: aTarget ifAbsent: [ #() ]) select: [ :expiry | expiry > aTime ]
]

{ #category : 'private' }
CGTGSepticShockRule >> activeTargetsIn: previous at: aTime [
	| active |
	active := IdentityDictionary new.
	previous
		ifNotNil: [ previous
				keysAndValuesDo: [ :target :expiries | 
					| unexpired |
					unexpired := expiries select: [ :expiry | expiry > aTime ].
					unexpired ifNotEmpty: [ active at: target put: unexpired ] ] ].
	^ active
]

{ #category : 'private' }
CGTGSepticShockRule >> affectsTargetOf: anEvent origin: aWeapon [
	^ anEvent source == aWeapon and: [ anEvent shotHitEnemy ]
]

{ #category : 'catalog' }
CGTGSepticShockRule >> catalogDependencies [
	^ {damageTaken}
]

{ #category : 'catalog' }
CGTGSepticShockRule >> damageTaken: anAttribute [
	self requireCatalogDraft.
	damageTaken := anAttribute
]

{ #category : 'private' }
CGTGSepticShockRule >> damageTakenEffectFor: anEvent [
	^ CGReplacingTimedStatEffect
		grant: {CGStatContribution
					amplifier: 6 / 5
					to: damageTaken
					scope: CGStatScope unrestricted}
		to: anEvent target
		expiresAt: anEvent time + 10
		replacing: self
]

{ #category : 'gameplay' }
CGTGSepticShockRule >> effectsFor: anEvent in: aBuild origin: aWeapon [
	| effects prior count fraction |
	(self affectsTargetOf: anEvent origin: aWeapon) ifFalse: [ ^ #() ].
	fraction := anEvent pelletHitFraction.
	(fraction notNil and: [ fraction > 0 ])
		ifFalse: [ self
				error: 'Septic Shock needs confirmed pellets fired and landed on this enemy' ].
	prior := (self
			activeExpiriesOn: anEvent target
			at: anEvent time
			in: (aBuild ruleStateFor: self origin: aWeapon)) size.
	count := self newCountAfter: anEvent previous: prior.
	effects := OrderedCollection new.
	#(2 4 6)
		with: #(poison disorient shock)
		do: [ :threshold :status | 
			(prior < threshold and: [ count >= threshold ])
				ifTrue: [ effects
						add: (CGTGPelletStatusEffect
								apply: status
								to: anEvent target
								pelletHitFraction: fraction) ] ].
	((prior < 8 and: [ count >= 8 ]) or: [ prior < 9 and: [ count = 9 ] ])
		ifTrue: [ effects add: (self damageTakenEffectFor: anEvent) ].
	^ effects
]

{ #category : 'private' }
CGTGSepticShockRule >> newCountAfter: anEvent previous: previousCount [
	^ previousCount + ((anEvent factAt: #venomStacks) ifNil: [ 1 ]) min: 9
]

{ #category : 'gameplay' }
CGTGSepticShockRule >> nextStateAfter: anEvent state: previous origin: aWeapon [
	| active target hits expiries count defeated |
	hits := self affectsTargetOf: anEvent origin: aWeapon.
	defeated := anEvent defeatedEnemy.
	(hits not
		and: [ previous isNil or: [ defeated isNil and: [ anEvent kind ~~ #encounterTick ] ] ])
		ifTrue: [ ^ previous ].
	active := self activeTargetsIn: previous at: anEvent time.
	defeated ifNotNil: [ active removeKey: defeated ifAbsent: [  ] ].
	hits
		ifTrue: [ target := anEvent target.
			expiries := active at: target ifAbsent: [ #() ].
			count := self newCountAfter: anEvent previous: expiries size.
			active
				at: target
				put: expiries , (Array new: count - expiries size withAll: anEvent time + 10) ].
	^ active ifEmpty: [ nil ] ifNotEmpty: [ active ]
]
