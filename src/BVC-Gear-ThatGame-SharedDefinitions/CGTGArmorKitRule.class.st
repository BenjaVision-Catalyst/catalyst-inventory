Class {
	#name : 'CGTGArmorKitRule',
	#superclass : 'CGGameplayRule',
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'gameplay' }
CGTGArmorKitRule >> effectsFor: anEvent in: aBuild origin: aPerk [
	anEvent kind == #armorKitUsed ifFalse: [ ^ #() ].
	^ self kitEffectsFor: anEvent
]

{ #category : 'gameplay' }
CGTGArmorKitRule >> instantArmorRepairFor: aRecipient [
	^ self repair: (CGArmorRepair instantFraction: 1) for: aRecipient
]

{ #category : 'gameplay' }
CGTGArmorKitRule >> kitEffectsFor: anEvent [
	^ self subclassResponsibility
]

{ #category : 'gameplay' }
CGTGArmorKitRule >> repair: aRepair for: aRecipient [
	^ CGGameplayEffect
		kind: #repairArmor
		target: aRecipient
		value: aRepair
		confirms: #armorRepairStarted
]
