"
Amplifies damage for each full tenth of the target’s combined armour and health remaining.
"
Class {
	#name : 'CGTGBlossomHarvestRule',
	#superclass : 'CGTGWeaponDamageTalentRule',
	#category : 'BVC-Gear-ThatGame-AssaultRifles',
	#package : 'BVC-Gear-ThatGame-AssaultRifles'
}

{ #category : 'stats' }
CGTGBlossomHarvestRule >> damageBonusFor: facts [
	| fraction |
	fraction := facts targetArmourAndHealthFraction ifNil: [ ^ 0 ].
	^ (fraction * 10) floor * magnitude
]
