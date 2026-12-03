"
Declares resistance to individual statuses and the matching fitted gear contributions.
"
Class {
	#name : 'CGTGStatusResistance',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-Modifications',
	#package : 'BVC-Gear-ThatGame-Modifications'
}

{ #category : 'attributes' }
CGTGStatusResistance class >> attributes [
	^ #(burnResistance bleedResistance shockResistance disruptResistance blindResistance deafResistance disorientResistance ensnareResistance)
]

{ #category : 'attributes' }
CGTGStatusResistance >> bleedResistance [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Bleed Resistance';
		unit: #fraction;
		yourself
]

{ #category : 'stat calculations' }
CGTGStatusResistance >> bleedResistanceStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #bleedResistance
		groups: #()
		caps: #()
]

{ #category : 'attributes' }
CGTGStatusResistance >> blindResistance [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Blind Resistance';
		unit: #fraction;
		yourself
]

{ #category : 'stat calculations' }
CGTGStatusResistance >> blindResistanceStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #blindResistance
		groups: #()
		caps: #()
]

{ #category : 'modification contributions' }
CGTGStatusResistance >> contributionFor: anAttribute [
	^ CGAttributeModifierSpec
		from: anAttribute
		to: anAttribute
		operation: #flat
		group: nil
		scope: CGStatScope unrestricted
]

{ #category : 'attributes' }
CGTGStatusResistance >> deafResistance [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Deaf Resistance';
		unit: #fraction;
		yourself
]

{ #category : 'stat calculations' }
CGTGStatusResistance >> deafResistanceStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #deafResistance
		groups: #()
		caps: #()
]

{ #category : 'attributes' }
CGTGStatusResistance >> disorientResistance [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Disorient Resistance';
		unit: #fraction;
		yourself
]

{ #category : 'stat calculations' }
CGTGStatusResistance >> disorientResistanceStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #disorientResistance
		groups: #()
		caps: #()
]

{ #category : 'attributes' }
CGTGStatusResistance >> disruptResistance [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Disrupt Resistance';
		unit: #fraction;
		yourself
]

{ #category : 'stat calculations' }
CGTGStatusResistance >> disruptResistanceStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #disruptResistance
		groups: #()
		caps: #()
]

{ #category : 'attributes' }
CGTGStatusResistance >> ensnareResistance [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Ensnare Resistance';
		unit: #fraction;
		yourself
]

{ #category : 'stat calculations' }
CGTGStatusResistance >> ensnareResistanceStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #ensnareResistance
		groups: #()
		caps: #()
]

{ #category : 'modification contributions' }
CGTGStatusResistance >> gearBleedResistanceRule [
	<attributeModifierDefinition>
	^ self contributionFor: #bleedResistance
]

{ #category : 'modification contributions' }
CGTGStatusResistance >> gearBlindResistanceRule [
	<attributeModifierDefinition>
	^ self contributionFor: #blindResistance
]

{ #category : 'modification contributions' }
CGTGStatusResistance >> gearBurnResistanceRule [
	<attributeModifierDefinition>
	^ self contributionFor: #burnResistance
]

{ #category : 'modification contributions' }
CGTGStatusResistance >> gearDeafResistanceRule [
	<attributeModifierDefinition>
	^ self contributionFor: #deafResistance
]

{ #category : 'modification contributions' }
CGTGStatusResistance >> gearDisorientResistanceRule [
	<attributeModifierDefinition>
	^ self contributionFor: #disorientResistance
]

{ #category : 'modification contributions' }
CGTGStatusResistance >> gearDisruptResistanceRule [
	<attributeModifierDefinition>
	^ self contributionFor: #disruptResistance
]

{ #category : 'modification contributions' }
CGTGStatusResistance >> gearEnsnareResistanceRule [
	<attributeModifierDefinition>
	^ self contributionFor: #ensnareResistance
]

{ #category : 'modification contributions' }
CGTGStatusResistance >> gearShockResistanceRule [
	<attributeModifierDefinition>
	^ self contributionFor: #shockResistance
]

{ #category : 'attributes' }
CGTGStatusResistance >> shockResistance [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Shock Resistance';
		unit: #fraction;
		yourself
]

{ #category : 'stat calculations' }
CGTGStatusResistance >> shockResistanceStat [
	<statRuleDefinition>
	^ CGStatRuleSpec
		attribute: #shockResistance
		groups: #()
		caps: #()
]
