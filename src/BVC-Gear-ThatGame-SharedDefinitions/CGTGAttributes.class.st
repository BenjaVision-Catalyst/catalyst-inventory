"
Authors the shared ThatGame attributes and attribute pools.
"
Class {
	#name : 'CGTGAttributes',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'attributes' }
CGTGAttributes class >> weaponMinorMaximums [
	^ {#damageToArmour -> 0.06.
		#criticalHitChance -> 0.095.
		#healthDamage -> 0.095.
		#damageToTargetsOutOfCover -> 0.10.
		#headshotDamage -> 0.10.
		#criticalHitDamage -> 0.10.
		#reloadSpeed -> 0.12.
		#stability -> 0.12.
		#accuracy -> 0.12.
		#optimalRangeBonus -> 0.24.
		#magazineSizeBonus -> 0.125.
		#rateOfFireBonus -> 0.05.
		#swapSpeed -> 0.15.
		#armourRegeneration -> 4925.
		#explosiveResistance -> 0.10.
		#hazardProtection -> 0.10.
		#health -> 18935.
		#gadgetRepairBonus -> 0.20.
		#gadgetDamageBonus -> 0.10.
		#gadgetHaste -> 0.12.
		#statusEffects -> 0.10}
]

{ #category : 'attributes' }
CGTGAttributes >> accuracy [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Accuracy';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> armour [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Armour';
		unit: #points;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> armourOnKill [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Armour on Kill';
		unit: #fraction;
		yourself
]

{ #category : 'catalog building' }
CGTGAttributes >> bleedDamage [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Bleed Damage';
		unit: #points;
		yourself
]

{ #category : 'catalog building' }
CGTGAttributes >> bleedDuration [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Bleed Duration';
		unit: #seconds;
		yourself
]

{ #category : 'catalog building' }
CGTGAttributes >> burnDamage [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Burn Damage';
		unit: #points;
		yourself
]

{ #category : 'catalog building' }
CGTGAttributes >> burnDuration [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Burn Duration';
		unit: #seconds;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> burnResistance [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Burn Resistance';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> criticalHitChance [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Critical Hit Chance';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> criticalHitDamage [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Critical Hit Damage';
		unit: #fraction;
		yourself
]

{ #category : 'definitions' }
CGTGAttributes >> damageTaken [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Damage Taken';
		unit: #points;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> damageToArmour [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Damage to Armour';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> damageToTargetsOutOfCover [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Damage to Targets Out of Cover';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> gadgetDamage [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Damage';
		unit: #points;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> gadgetHaste [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Haste';
		unit: #fraction;
		yourself
]

{ #category : 'catalog building' }
CGTGAttributes >> gadgetRange [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Range';
		unit: #metres;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> gadgetRepair [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Repair';
		unit: #points;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> gadgetTier [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Tier';
		unit: #points;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> hazardProtection [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Hazard Protection';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> headshotDamage [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Headshot Damage';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> health [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Health';
		unit: #points;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> healthDamage [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Health Damage';
		unit: #fraction;
		yourself
]

{ #category : 'catalog building' }
CGTGAttributes >> healthOnKill [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Health on Kill';
		unit: #fraction;
		yourself
]

{ #category : 'definitions' }
CGTGAttributes >> intrinsicAccuracyBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Intrinsic Accuracy Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'definitions' }
CGTGAttributes >> intrinsicWeaponDamageBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Intrinsic Weapon Damage Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> magazineCapacity [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Magazine Capacity';
		unit: #rounds;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> magazineSizeBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Magazine Size Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'definitions' }
CGTGAttributes >> meleeDamage [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Melee Damage';
		unit: #points;
		yourself
]

{ #category : 'definitions' }
CGTGAttributes >> meleeDamageBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Melee Damage Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> movementSpeed [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Movement Speed';
		unit: #metresPerSecond;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> optimalRange [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Optimal Range';
		unit: #metres;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> optimalRangeBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Optimal Range Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> rateOfFire [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Rate of Fire';
		unit: #roundsPerMinute;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> rateOfFireBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Rate of Fire Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> reloadSpeed [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Reload Speed';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> reloadTime [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Reload Time';
		unit: #seconds;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> scopeMagnification [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Scope Magnification';
		unit: #multiplier;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> stability [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Stability';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> swapSpeed [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Swap Speed';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> threat [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Threat';
		unit: #points;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> utility [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Utility';
		unit: #count;
		yourself
]

{ #category : 'pools' }
CGTGAttributes >> weaponBaseStats [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGAttributePool;
		label: 'Weapon Base Stats';
		members: #(weaponDamage rateOfFire magazineCapacity reloadTime optimalRange);
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> weaponDamage [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Weapon Damage';
		unit: #points;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> weaponDamageBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Weapon Damage Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGTGAttributes >> weaponHandling [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Weapon Handling';
		unit: #fraction;
		yourself
]

{ #category : 'pools' }
CGTGAttributes >> weaponMinorAttributes [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGAttributePool;
		label: 'Weapon Minor Attributes';
		members: (self class weaponMinorMaximums collect: #key);
		yourself
]
