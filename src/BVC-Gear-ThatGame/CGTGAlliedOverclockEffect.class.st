Class {
	#name : 'CGTGAlliedOverclockEffect',
	#superclass : 'CGGameplayEffect',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'instance creation' }
CGTGAlliedOverclockEffect class >> offeredTo: aRecipient mode: aMode [
	^ (self
		kind: #offerAlliedOverclock
		target: aRecipient
		value: nil
		confirms: #alliedOverclockReceived)
		combatMode: aMode;
		yourself
]

{ #category : 'gameplay' }
CGTGAlliedOverclockEffect >> confirmedAt: aTime [
	^ CGTGAlliedOverclockEvent confirmedInvitation: self at: aTime
]
