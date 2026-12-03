"
Collects the shared selection of Standard talents for regular backpacks.
"
Class {
	#name : 'CGTGBackpackTalents',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'talent pools' }
CGTGBackpackTalents >> backpackTalents [
	<poolDefinition>
	^ CGPoolSpec new
		poolClass: CGTalentPool;
		label: 'Backpack Talents';
		members: #(adrenalineRush bloodsucker clutch combinedArms companion composure concussion galvanize leadership protector safeguard shockAndAwe techSupport unstoppableForce versatile vigilance wicked);
		yourself
]
