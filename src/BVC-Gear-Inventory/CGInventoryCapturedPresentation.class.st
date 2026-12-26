Class {
	#name : 'CGInventoryCapturedPresentation',
	#superclass : 'Object',
	#instVars : [
		'tiles',
		'identity',
		'slots',
		'sections',
		'summary',
		'weapons'
	],
	#category : 'BVC-Gear-Inventory',
	#package : 'BVC-Gear-Inventory'
}

{ #category : 'capturing' }
CGInventoryCapturedPresentation class >> capture: row [
	"Preserve the authoritative editor projection without loading executable catalogue rules on the serving VM."
	^ self new capture: row
]

{ #category : 'capturing' }
CGInventoryCapturedPresentation >> capture: row [
	| view |
	view := CGInventoryItemPresentation on: row.
	weapons := CGInventoryProfileGraph weaponSlotsFor: row.
	view isAvailable ifTrue: [
		tiles := view tileFields.
		identity := view identityFields.
		slots := view modSlots.
		sections := view inspectorSections.
		"Number labels are strings on the wire. Freeze decimal rendering on the source VM."
		sections do: [ :section | section third do: [ :entry |
			entry last isDictionary ifTrue: [ entry last at: 'numberLabels' ifPresent: [ :labels |
				entry last at: 'numberLabels' put: (labels collect: [ :pair |
					pair collect: [ :part | part isFloat ifTrue: [ part asString ] ifFalse: [ part ] ] ]) ] ] ] ].
		summary := view summary ].
	^ self
]

{ #category : 'accessing' }
CGInventoryCapturedPresentation >> identityFields [
	^ identity copy
]

{ #category : 'accessing' }
CGInventoryCapturedPresentation >> inspectorSections [
	^ sections
]

{ #category : 'accessing' }
CGInventoryCapturedPresentation >> isAvailable [
	^ tiles notNil
]

{ #category : 'accessing' }
CGInventoryCapturedPresentation >> modSlots [
	^ slots
]

{ #category : 'accessing' }
CGInventoryCapturedPresentation >> summary [
	^ summary
]

{ #category : 'accessing' }
CGInventoryCapturedPresentation >> tileFields [
	^ tiles copy
]

{ #category : 'accessing' }
CGInventoryCapturedPresentation >> weaponSlots [
	^ weapons
]
