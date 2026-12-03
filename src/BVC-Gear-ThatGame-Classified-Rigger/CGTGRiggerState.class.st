Class {
	#name : 'CGTGRiggerState',
	#superclass : 'CFObject',
	#instVars : [
		'buffs',
		'pendingResets'
	],
	#category : 'BVC-Gear-ThatGame-Classified-Rigger',
	#package : 'BVC-Gear-ThatGame-Classified-Rigger'
}

{ #category : 'accessing' }
CGTGRiggerState >> buffFor: aGadget [
	^ buffs at: aGadget ifAbsent: [ nil ]
]

{ #category : 'buffs' }
CGTGRiggerState >> discardBuffFor: aGadget [
	buffs removeKey: aGadget ifAbsent: [  ]
]

{ #category : 'cooldowns' }
CGTGRiggerState >> discardResetFor: aGadget [
	pendingResets remove: aGadget ifAbsent: [  ]
]

{ #category : 'cooldowns' }
CGTGRiggerState >> hasQueuedResetFor: aGadget [
	^ pendingResets includes: aGadget
]

{ #category : 'initialization' }
CGTGRiggerState >> initialize [
	super initialize.
	buffs := IdentityDictionary new.
	pendingResets := IdentitySet new
]

{ #category : 'testing' }
CGTGRiggerState >> isEmpty [
	^ buffs isEmpty and: [ pendingResets isEmpty ]
]

{ #category : 'copying' }
CGTGRiggerState >> postCopy [
	super postCopy.
	buffs := buffs copy.
	pendingResets := pendingResets copy
]

{ #category : 'timing' }
CGTGRiggerState >> pruneAt: aTime mode: aMode in: aBuild [
	buffs := buffs select: [ :buff | buff isActiveAt: aTime inMode: aMode ].
	(buffs keys reject: [ :gadget | aBuild includesEquippedGadget: gadget ])
		do: [ :gadget | buffs removeKey: gadget ].
	pendingResets := pendingResets
			select: [ :gadget | aBuild includesEquippedGadget: gadget ]
]

{ #category : 'cooldowns' }
CGTGRiggerState >> queueResetFor: aGadget [
	pendingResets add: aGadget
]

{ #category : 'buffs' }
CGTGRiggerState >> record: aBuff for: aGadget [
	buffs at: aGadget put: aBuff
]
