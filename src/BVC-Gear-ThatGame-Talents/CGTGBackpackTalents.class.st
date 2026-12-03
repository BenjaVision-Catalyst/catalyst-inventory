"
Collects the shared selection of Standard talents for regular backpacks.
"
Class {
	#name : 'CGTGBackpackTalents',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-Talents',
	#package : 'BVC-Gear-ThatGame-Talents'
}

{ #category : 'talent pools' }
CGTGBackpackTalents >> backpackTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Backpack Talents';
		members: #(adrenalineRush bloodsucker calculated clutch combinedArms companion composure concussion creepingDeath energize galvanize leadership opportunistic overclock protector safeguard shockAndAwe techSupport unstoppableForce versatile vigilance wicked);
		yourself
]
