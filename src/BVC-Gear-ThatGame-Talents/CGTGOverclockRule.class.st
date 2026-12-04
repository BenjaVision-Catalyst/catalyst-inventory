"
Shares reload speed and cooldown reductions around the wearer's deployed gadgets.
"
Class {
	#name : 'CGTGOverclockRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'reloadSpeed',
		'bonus',
		'radius',
		'secondsPerSecond'
	],
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'movement' }
CGTGOverclockRule >> activeGroupsOn: anEvent in: aBuild [
	| distances deployed |
	distances := anEvent factAt: #gadgetDistances.
	deployed := distances select: [ :entry | aBuild isGadgetDeployed: entry key ].
	^ deployed
		collect: [ :entry | 
			entry key
				-> ((entry value select: [ :distance | distance value <= radius ]) collect: #key) ]
]

{ #category : 'publishing' }
CGTGOverclockRule >> catalogDependencies [
	^ {reloadSpeed}
]

{ #category : 'gameplay' }
CGTGOverclockRule >> cooldownEffectsOn: anEvent from: previous to: next in: aBuild [
	| start finish recipients effects |
	(anEvent kind == #gadgetSupportObserved
		and: [ previous notNil and: [ next notNil and: [ previous period == next period ] ] ])
		ifFalse: [ ^ #() ].
	start := previous observedAt.
	finish := anEvent time.
	finish <= start ifTrue: [ ^ #() ].
	recipients := next continuingRecipientsFrom: previous.
	effects := OrderedCollection new.
	recipients
		do: [ :actor | 
			actor == anEvent source
				ifTrue: [ (aBuild coolingGadgetsAt: finish)
						do: [ :gadget | 
							| timer seconds |
							timer := aBuild currentGadgetCooldownFor: gadget.
							seconds := (timer coolingSecondsFrom: start until: finish)
									* secondsPerSecond.
							seconds > 0
								ifTrue: [ effects
										add: (CGGadgetCooldownReduction
												of: gadget
												seconds: seconds
												token: timer resetToken) ] ] ]
				ifFalse: [ effects
						add: (CGGadgetCooldownSupportEffect
								to: actor
								from: start
								until: finish
								secondsPerSecond: secondsPerSecond) ] ].
	^ effects
]

{ #category : 'gameplay' }
CGTGOverclockRule >> effectsFor: anEvent in: aBuild origin: anItem [
	| previous next |
	previous := aBuild ruleStateFor: self origin: anItem.
	next := self
			nextStateAfter: anEvent
			state: previous
			in: aBuild
			origin: anItem.
	next == previous ifTrue: [ ^ #() ].
	^ (self
		reloadChangesFrom: previous
		to: next
		replacing: anItem)
		, (self
				cooldownEffectsOn: anEvent
				from: previous
				to: next
				in: aBuild)
]

{ #category : 'encounter state' }
CGTGOverclockRule >> nextStateAfter: anEvent state: previous in: aBuild origin: anItem [
	| period groups |
	period := (aBuild equipmentPeriodFor: anItem) ifNil: [ ^ nil ].
	anEvent kind == #gadgetSupportObserved
		ifTrue: [ ^ CGTGOverclockState
				during: period
				at: anEvent time
				groups: (self activeGroupsOn: anEvent in: aBuild) ].
	(previous isNil or: [ previous period ~~ period ]) ifTrue: [ ^ nil ].
	groups := previous groups
			select: [ :group | 
				(aBuild isGadgetDeployed: group key)
					and: [ ((#(gadgetDeploymentEnded gadgetBroken) includes: anEvent kind)
							and: [ group key == anEvent source ]) not ] ].
	groups size = previous groups size ifTrue: [ ^ previous ].
	^ CGTGOverclockState
		during: period
		at: previous observedAt
		groups: groups
]

{ #category : 'testing' }
CGTGOverclockRule >> receivesEventsWhileUnequipped [
	^ true
]

{ #category : 'gameplay' }
CGTGOverclockRule >> reloadChangesFrom: previous to: next replacing: anItem [
	| before after removed added |
	before := previous
			ifNil: [ #() ]
			ifNotNil: [ :presentValue | presentValue recipients ].
	after := next
			ifNil: [ #() ]
			ifNotNil: [ :presentValue | presentValue recipients ].
	removed := before reject: [ :actor | after identityIncludes: actor ].
	added := after reject: [ :actor | before identityIncludes: actor ].
	^ (removed
		collect: [ :actor | CGSustainedStatEffect revokeFor: actor replacing: anItem ])
		, (added
				collect: [ :actor | 
					CGSustainedStatEffect
						grant: {CGStatContribution
									flat: bonus
									to: reloadSpeed
									scope: CGStatScope unrestricted}
						to: actor
						replacing: anItem ])
]

{ #category : 'configuring' }
CGTGOverclockRule >> reloadSpeed: anAttribute bonus: reloadBonus radius: metres secondsPerSecond: extraSeconds [
	self requireCatalogDraft.
	reloadSpeed := anAttribute.
	bonus := reloadBonus.
	radius := metres.
	secondsPerSecond := extraSeconds
]
