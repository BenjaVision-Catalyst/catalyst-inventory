"
Declares a set, its pieces and the bonuses earned at each threshold.
"
Class {
	#name : 'CGItemSetSpec',
	#superclass : 'CGLabelledDefinitionSpec',
	#instVars : [
		'setClass',
		'thresholds',
		'pieces'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'instance creation' }
CGItemSetSpec class >> brand [
	^ self new
		setClass: CGBrandSet;
		yourself
]

{ #category : 'instance creation' }
CGItemSetSpec class >> classified [
	^ self new
		setClass: CGClassifiedSet;
		yourself
]

{ #category : 'pieces' }
CGItemSetSpec >> addPiece: anItemSpec [
	pieces add: anItemSpec
]

{ #category : 'bonuses' }
CGItemSetSpec >> bonusAt: aCount pve: pveStats pvp: pvpStats [
	thresholds
		add: (CGSetBonusSpec
				pieces: aCount
				pve: pveStats
				pvp: pvpStats)
]

{ #category : 'bonuses' }
CGItemSetSpec >> bonusAt: aCount with: someStats [
	self
		bonusAt: aCount
		pve: someStats
		pvp: nil
]

{ #category : 'initialization' }
CGItemSetSpec >> initialize [
	super initialize.
	thresholds := OrderedCollection new.
	pieces := OrderedCollection new
]

{ #category : 'accessing' }
CGItemSetSpec >> pieces [
	^ pieces copy
]

{ #category : 'accessing' }
CGItemSetSpec >> setClass [
	^ setClass
]

{ #category : 'private' }
CGItemSetSpec >> setClass: aClass [
	setClass := aClass
]

{ #category : 'accessing' }
CGItemSetSpec >> thresholds [
	^ thresholds copy
]
