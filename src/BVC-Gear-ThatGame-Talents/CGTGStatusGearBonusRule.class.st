"
Starts an equipped gear bonus when this build confirms an applied hostile status.
"
Class {
	#name : 'CGTGStatusGearBonusRule',
	#superclass : 'CGTGTimedGearBonusRule',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'testing' }
CGTGStatusGearBonusRule >> activatesOn: anEvent in: aBuild [
	^ anEvent kind == #statusApplied
		and: [ anEvent target notNil
				and: [ (anEvent factAt: #status) notNil
						and: [ (anEvent factAt: #targetIsEnemy) ~~ false ] ] ]
]
