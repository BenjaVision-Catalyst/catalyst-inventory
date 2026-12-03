"
Amplifies damage for each full tenth of the target’s combined armour and health remaining.
"
Class {
	#name : 'CGTGBlossomHarvestRule',
	#superclass : 'CGTGWeaponDamageTalentRule',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'stats' }
CGTGBlossomHarvestRule >> damageBonusFor: facts [
	| fraction |
	fraction := facts targetArmourAndHealthFraction ifNil: [ ^ 0 ].
	^ (fraction * 10) floor * magnitude
]
