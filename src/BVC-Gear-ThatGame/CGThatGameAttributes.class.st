"
Authors the shared ThatGame attributes and attribute pools.
"
Class {
	#name : 'CGThatGameAttributes',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'attributes' }
CGThatGameAttributes class >> weaponMinorMaximums [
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
		#swapSpeed -> 0.15}
]

{ #category : 'attributes' }
CGThatGameAttributes >> accuracy [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Accuracy';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> armour [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Armour';
		unit: #points;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> criticalHitChance [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Critical Hit Chance';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> criticalHitDamage [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Critical Hit Damage';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> damageToArmour [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Damage to Armour';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> damageToTargetsOutOfCover [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Damage to Targets Out of Cover';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> gadgetDamage [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Damage';
		unit: #points;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> gadgetHaste [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Gadget Haste';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> headshotDamage [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Headshot Damage';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> health [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Health';
		unit: #points;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> healthDamage [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Health Damage';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> magazineCapacity [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Magazine Capacity';
		unit: #rounds;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> magazineSizeBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Magazine Size Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> optimalRange [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Optimal Range';
		unit: #metres;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> optimalRangeBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Optimal Range Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> rateOfFire [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Rate of Fire';
		unit: #roundsPerMinute;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> rateOfFireBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Rate of Fire Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> reloadSpeed [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Reload Speed';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> reloadTime [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Reload Time';
		unit: #seconds;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> stability [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Stability';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> swapSpeed [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Swap Speed';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> utility [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Utility';
		unit: #count;
		yourself
]

{ #category : 'pools' }
CGThatGameAttributes >> weaponBaseStats [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGAttributePool;
		label: 'Weapon Base Stats';
		members: #(weaponDamage rateOfFire magazineCapacity reloadTime optimalRange);
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> weaponDamage [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Weapon Damage';
		unit: #points;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> weaponDamageBonus [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Weapon Damage Bonus';
		unit: #fraction;
		yourself
]

{ #category : 'attributes' }
CGThatGameAttributes >> weaponHandling [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Weapon Handling';
		unit: #fraction;
		yourself
]

{ #category : 'pools' }
CGThatGameAttributes >> weaponMinorAttributes [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGAttributePool;
		label: 'Weapon Minor Attributes';
		members: (self class weaponMinorMaximums collect: #key);
		yourself
]
