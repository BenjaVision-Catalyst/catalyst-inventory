"
Offensive damage or defensive bonuses emitted by detonating Ravenous primers.
"
Class {
	#name : 'CIRavenousDetonation',
	#superclass : 'CFObject',
	#instVars : [
		'targetIdentifier',
		'weaponDamageMultiplier',
		'bonusArmorFraction',
		'armorPlateAmplification',
		'durationSeconds'
	],
	#category : 'BVC-Inventory-Core',
	#package : 'BVC-Inventory-Core'
}

{ #category : 'instance creation' }
CIRavenousDetonation class >> target: targetId damageMultiplier: multiplier bonusArmor: armor armorPlateAmplification: plates durationSeconds: seconds [
	^ self new
		initializeTarget: targetId
		damageMultiplier: multiplier
		bonusArmor: armor
		armorPlateAmplification: plates
		durationSeconds: seconds
]

{ #category : 'accessing' }
CIRavenousDetonation >> armorPlateAmplification [
	^ armorPlateAmplification
]

{ #category : 'descriptions' }
CIRavenousDetonation >> armorPlateAmplificationDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #armorPlateAmplification;
		label: 'Armor plate damage amplification';
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIRavenousDetonation >> bonusArmorFraction [
	^ bonusArmorFraction
]

{ #category : 'descriptions' }
CIRavenousDetonation >> bonusArmorFractionDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #bonusArmorFraction;
		label: 'Bonus Armor fraction';
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIRavenousDetonation >> durationSeconds [
	^ durationSeconds
]

{ #category : 'descriptions' }
CIRavenousDetonation >> durationSecondsDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #durationSeconds;
		label: 'Defensive bonus duration (seconds)';
		beReadOnly;
		yourself
]

{ #category : 'initialization' }
CIRavenousDetonation >> initializeTarget: targetId damageMultiplier: multiplier bonusArmor: armor armorPlateAmplification: plates durationSeconds: seconds [
	targetIdentifier := targetId copy.
	weaponDamageMultiplier := multiplier.
	bonusArmorFraction := armor.
	armorPlateAmplification := plates.
	durationSeconds := seconds.
	^ self
]

{ #category : 'accessing' }
CIRavenousDetonation >> targetIdentifier [
	^ targetIdentifier copy
]

{ #category : 'descriptions' }
CIRavenousDetonation >> targetIdentifierDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #targetIdentifier;
		label: 'Target identifier';
		beReadOnly;
		yourself
]

{ #category : 'accessing' }
CIRavenousDetonation >> weaponDamageMultiplier [
	^ weaponDamageMultiplier
]

{ #category : 'descriptions' }
CIRavenousDetonation >> weaponDamageMultiplierDescription [
	<magritteDescription>
	^ MANumberDescription new
		accessor: #weaponDamageMultiplier;
		label: 'Detonation Weapon Damage multiplier';
		beReadOnly;
		yourself
]
