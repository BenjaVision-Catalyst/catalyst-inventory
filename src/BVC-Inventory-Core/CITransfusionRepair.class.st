"
Repair and optional ally bonus armor produced by a Transfusion shot.
"
Class {
	#name : 'CITransfusionRepair',
	#superclass : 'CFObject',
	#instVars : [
		'repairAmount',
		'bonusArmorFraction',
		'bonusArmorDurationSeconds'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CITransfusionRepair class >> amount: amount bonusArmorFraction: fraction durationSeconds: seconds [
	^ self new
		initializeAmount: amount
		bonusArmorFraction: fraction
		durationSeconds: seconds
]

{ #category : 'accessing' }
CITransfusionRepair >> bonusArmorDurationSeconds [
	^ bonusArmorDurationSeconds
]

{ #category : 'descriptions' }
CITransfusionRepair >> bonusArmorDurationSecondsDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #bonusArmorDurationSeconds;
		label: 'Bonus Armor duration (seconds)';
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CITransfusionRepair >> bonusArmorFraction [
	^ bonusArmorFraction
]

{ #category : 'descriptions' }
CITransfusionRepair >> bonusArmorFractionDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #bonusArmorFraction;
		label: 'Bonus Armor fraction';
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CITransfusionRepair >> initializeAmount: amount bonusArmorFraction: fraction durationSeconds: seconds [
	repairAmount := amount.
	bonusArmorFraction := fraction.
	bonusArmorDurationSeconds := seconds.
	^ self
]

{ #category : 'accessing' }
CITransfusionRepair >> repairAmount [
	^ repairAmount
]

{ #category : 'descriptions' }
CITransfusionRepair >> repairAmountDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #repairAmount;
		label: 'Repair amount';
		beReadOnly;
		yourself
]
