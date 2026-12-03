"
Declares the Standard and Perfect gadget-deployment gear talents.
"
Class {
	#name : 'CGTGDeploymentTalents',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-Gadgets',
	#package : 'BVC-Gear-ThatGame-Gadgets'
}

{ #category : 'talents' }
CGTGDeploymentTalents >> explosiveDelivery [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Explosive Delivery';
		comment: 'A thrown compatible gadget emits a damage pulse after landing and repeats until the deployment ends. In PvE, the first pulse comes after 1.5 seconds and repeats every 5 seconds within 5 metres, dealing 25–100% of the reference grenade damage. In PvP, it starts after 2.5 seconds and repeats every 8 seconds within 3 metres, dealing 20–80%. Gadget Tier sets the damage.';
		scope: 'Equipped chest';
		addGameplayRule: #explosiveDeliveryRule;
		yourself
]

{ #category : 'talent rules' }
CGTGDeploymentTalents >> explosiveDeliveryRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec references: #() build: [ CGTGExplosiveDeliveryRule new ])
		linking: #(explosiveDeliveryGadgets)
			configure: [ :rule :pool | rule eligibleGadgets: pool ];
		yourself
]

{ #category : 'talents' }
CGTGDeploymentTalents >> tamperProof [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Tamper Proof';
		comment: 'Your Hive, Turret, or Remote Pulse shocks an enemy who approaches after a 2-second arm time. In PvE, the radius is 3 metres and the cooldown is 10 seconds per deployment. In PvP, the radius is 4 metres and the cooldown is 15 seconds per deployment.';
		scope: 'Equipped chest';
		addGameplayRule: #tamperProofRule;
		yourself
]

{ #category : 'talent rules' }
CGTGDeploymentTalents >> tamperProofRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #()
		build: [ CGTGTamperProofRule new
				pveCooldown: 10 pvpCooldown: 15;
				yourself ])
		linking: #(tamperProofGadgets)
			configure: [ :rule :gadgets | rule eligibleGadgets: gadgets ];
		yourself
]
