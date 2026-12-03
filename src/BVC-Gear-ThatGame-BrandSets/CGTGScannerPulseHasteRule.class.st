"
Applies the wearable haste bonus only to the catalog Scanner Pulse gadget.
"
Class {
	#name : 'CGTGScannerPulseHasteRule',
	#superclass : 'CGGameplayRule',
	#instVars : [
		'scannerPulse',
		'attribute',
		'haste'
	],
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'configuring' }
CGTGScannerPulseHasteRule >> attribute: anAttribute haste: aHasteAttribute [
	self requireCatalogDraft.
	attribute := anAttribute.
	haste := aHasteAttribute
]

{ #category : 'publishing' }
CGTGScannerPulseHasteRule >> catalogDependencies [
	^ {attribute.
		haste.
		scannerPulse}
]

{ #category : 'gameplay' }
CGTGScannerPulseHasteRule >> effectsFor: anEvent in: aBuild origin: anItem [
	^ #()
]

{ #category : 'configuring' }
CGTGScannerPulseHasteRule >> scannerPulse: aGadget [
	self requireCatalogDraft.
	scannerPulse := aGadget
]

{ #category : 'stat calculation' }
CGTGScannerPulseHasteRule >> statContributionsFor: aContext in: aBuild origin: anItem [
	| source |
	source := aContext sourceItem ifNil: [ ^ #() ].
	source item == scannerPulse ifFalse: [ ^ #() ].
	^ (anItem attributeValues select: [ :value | value attribute == attribute ])
		collect: [ :value | 
			CGStatContribution
				flat: value magnitude
				to: haste
				scope: CGStatScope unrestricted ]
]
