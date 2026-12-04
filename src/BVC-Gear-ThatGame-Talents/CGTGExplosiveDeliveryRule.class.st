"
Schedules the game damage pulses for one eligible thrown gadget deployment.
"
Class {
	#name : 'CGTGExplosiveDeliveryRule',
	#superclass : 'CGTGGadgetDeploymentRule',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'encounter state' }
CGTGExplosiveDeliveryRule >> activeSchedulesIn: schedules during: aVestPeriod in: aBuild [
	| active |
	active := IdentityDictionary new.
	(self entriesIn: schedules during: aVestPeriod)
		keysAndValuesDo: [ :gadget :schedule | 
			((aBuild equipmentPeriodFor: gadget) == schedule equipmentPeriod
				and: [ aBuild isGadgetDeployed: gadget ])
				ifTrue: [ active at: gadget put: schedule ] ].
	^ active
]

{ #category : 'gameplay' }
CGTGExplosiveDeliveryRule >> effectsFor: anEvent in: aBuild origin: aVest [
	| period active gadgets pulses |
	anEvent kind == #encounterTick ifFalse: [ ^ #() ].
	period := (aBuild equipmentPeriodFor: aVest) ifNil: [ ^ #() ].
	active := self
			activeSchedulesIn: (aBuild ruleStateFor: self origin: aVest)
			during: period
			in: aBuild.
	gadgets := aBuild equippedItems.
	pulses := gadgets
			flatCollect: [ :gadget | 
				active
					at: gadget
					ifPresent: [ :schedule | self pulsesFor: schedule through: anEvent time ]
					ifAbsent: [ #() ] ].
	^ pulses
		sorted: [ :first :second | 
			first scheduledAt = second scheduledAt
				ifTrue: [ (gadgets findFirst: [ :gadget | gadget == first target ])
						<= (gadgets findFirst: [ :gadget | gadget == second target ]) ]
				ifFalse: [ first scheduledAt < second scheduledAt ] ]
]

{ #category : 'encounter state' }
CGTGExplosiveDeliveryRule >> nextStateAfter: anEvent state: previous in: aBuild origin: aVest [
	| period active gadget profile |
	(#(gadgetLanded gadgetDeploymentEnded gadgetBroken encounterTick)
		includes: anEvent kind) ifFalse: [ ^ previous ].
	period := (aBuild equipmentPeriodFor: aVest) ifNil: [ ^ nil ].
	active := self
			activeSchedulesIn: previous
			during: period
			in: aBuild.
	gadget := anEvent source.
	(#(gadgetDeploymentEnded gadgetBroken) includes: anEvent kind)
		ifTrue: [ active removeKey: gadget ifAbsent: [  ] ].
	(anEvent kind == #gadgetLanded
		and: [ (anEvent factAt: #thrown) == true
				and: [ (self includesGadget: gadget in: aBuild)
						and: [ (aBuild isGadgetDeployed: gadget) and: [ (active includesKey: gadget) not ] ] ] ])
		ifTrue: [ profile := self profileFor: anEvent combatMode.
			active
				at: gadget
				put: (CGTGDeliverySchedule
						period: (aBuild equipmentPeriodFor: gadget)
						landing: anEvent
						nextAt: anEvent time + profile first) ].
	anEvent kind == #encounterTick
		ifTrue: [ active
				keysAndValuesDo: [ :each :schedule | 
					| count repeat |
					count := self pulseCountFor: schedule through: anEvent time.
					count > 0
						ifTrue: [ repeat := (self profileFor: schedule landing combatMode) second.
							active
								at: each
								put: (schedule movingNextTo: schedule nextAt + (count * repeat)) ] ] ].
	^ self stateWith: active during: period
]

{ #category : 'profiles' }
CGTGExplosiveDeliveryRule >> profileFor: aMode [
	"Initial delay, repeat interval, radius, and low and high damage fractions."

	^ aMode == #pvp ifTrue: [ #(2.5 8 3 0.20 0.80) ] ifFalse: [ #(1.5 5 5 0.25 1) ]
]

{ #category : 'scheduling' }
CGTGExplosiveDeliveryRule >> pulseCountFor: aSchedule through: aTime [
	| repeat |
	aTime < aSchedule nextAt ifTrue: [ ^ 0 ].
	repeat := (self profileFor: aSchedule landing combatMode) second.
	^ ((aTime - aSchedule nextAt) / repeat) floor + 1
]

{ #category : 'gameplay' }
CGTGExplosiveDeliveryRule >> pulsesFor: aSchedule through: aTime [
	| profile anEvent tier damage first repeat count |
	anEvent := aSchedule landing.
	profile := self profileFor: anEvent combatMode.
	tier := anEvent factAt: #gadgetTier.
	damage := (anEvent factAt: #referenceDamage)
			* (profile fourth + ((profile fifth - profile fourth) * tier / 6)).
	first := aSchedule nextAt.
	repeat := profile second.
	count := self pulseCountFor: aSchedule through: aTime.
	^ (0 to: count - 1)
		collect: [ :index | 
			CGGadgetDamagePulse
				from: anEvent
				scheduledAt: first + (index * repeat)
				radius: profile third
				damage: damage ]
]
