Class {
	#name : 'CGTGDistributedRepairRule',
	#superclass : 'CGTGArmorKitRule',
	#category : 'BVC-Gear-ThatGame-Gameplay',
	#package : 'BVC-Gear-ThatGame',
	#tag : 'Gameplay'
}

{ #category : 'gameplay' }
CGTGDistributedRepairRule >> kitEffectsFor: anEvent [
	| repair wearer eligible |
	wearer := anEvent source.
	repair := CGArmorRepair fraction: 1 durationSeconds: 5.
	eligible := (anEvent factAt: #alliedDistances)
			select: [ :entry | entry key ~~ wearer and: [ entry value <= 20 ] ].
	^ {self repair: repair for: wearer}
		, (eligible collect: [ :entry | self repair: repair for: entry key ])
]
