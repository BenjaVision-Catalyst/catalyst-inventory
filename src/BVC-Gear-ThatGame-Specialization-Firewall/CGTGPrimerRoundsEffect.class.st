"
A timed Primer Rounds debuff that is replaced by the newest application to the same recipient.
"
Class {
	#name : 'CGTGPrimerRoundsEffect',
	#superclass : 'CGTimedStatEffect',
	#category : 'BVC-Gear-ThatGame-Specialization-Firewall',
	#package : 'BVC-Gear-ThatGame-Specialization-Firewall'
}

{ #category : 'stats' }
CGTGPrimerRoundsEffect >> timedStatReplacementKey [
	^ CGTGPrimerRoundsEffect
]
