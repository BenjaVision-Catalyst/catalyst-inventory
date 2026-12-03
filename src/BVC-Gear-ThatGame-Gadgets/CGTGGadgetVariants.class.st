"
Provides shared authoring for ThatGame gadget variants.
"
Class {
	#name : 'CGTGGadgetVariants',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-Gadgets',
	#package : 'BVC-Gear-ThatGame-Gadgets'
}

{ #category : 'gadget stats' }
CGTGGadgetVariants >> flatTiers: amounts [
	^ amounts
		collect: [ :amount | 
			{#flat.
				amount} ]
]

{ #category : 'catalog building' }
CGTGGadgetVariants >> gadgetModSocketNamed: aLabel accepting: aModName attribute: anAttributeName maximum: aMaximum [
	^ (CGSocketSpec label: aLabel interface: #gadgetModInterface)
		allowedMods: {aModName};
		limit: anAttributeName
			minimum: 0
			maximum: aMaximum;
		yourself
]

{ #category : 'gadget authoring' }
CGTGGadgetVariants >> gadgetNamed: aName variant: aVariant type: aType cooldown: cooldownName tracks: someTracks [
	^ CGGadgetSpec new
		itemClass: CGGadget;
		type: aType;
		label: aName;
		configure: [ :gadget | 
			gadget
				maximumExpertiseLevel: 30;
				variantLabel: aVariant
					tracks: someTracks
					cooldown: (someTracks detect: [ :track | track label = cooldownName ]) ];
		yourself
]

{ #category : 'gadget stats' }
CGTGGadgetVariants >> relativeTiers: fractions [
	^ fractions
		collect: [ :fraction | 
			{#relative.
				fraction} ]
]

{ #category : 'gadget stats' }
CGTGGadgetVariants >> track: aLabel unit: aUnit base: aMagnitude tiers: someAdjustments [
	^ CGGadgetStatTrack
		named: aLabel
		unit: aUnit
		base: aMagnitude
		tiers: someAdjustments
]

{ #category : 'gadget stats' }
CGTGGadgetVariants >> unchangedTiers [
	^ #(unchanged unchanged unchanged unchanged unchanged unchanged unchanged)
]

{ #category : 'gadget stats' }
CGTGGadgetVariants >> unspecifiedTiers [
	^ #(nil nil nil nil nil nil nil)
]
