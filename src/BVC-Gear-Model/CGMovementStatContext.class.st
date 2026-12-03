"
Carries the confirmed fact that another movement speed bonus is active.
"
Class {
	#name : 'CGMovementStatContext',
	#superclass : 'CGStatContext',
	#instVars : [
		'otherMovementBonusActive'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'movement facts' }
CGMovementStatContext >> otherMovementBonusActive [
	^ otherMovementBonusActive
]

{ #category : 'movement facts' }
CGMovementStatContext >> otherMovementBonusActive: aBoolean [
	(#(nil false true) includes: aBoolean)
		ifFalse: [ self error: 'A movement bonus fact must be true, false or unknown' ].
	otherMovementBonusActive := aBoolean
]
