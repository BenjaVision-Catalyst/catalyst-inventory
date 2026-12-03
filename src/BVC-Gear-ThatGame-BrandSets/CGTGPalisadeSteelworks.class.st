Class {
	#name : 'CGTGPalisadeSteelworks',
	#superclass : 'CGTGNamedWearableGear',
	#category : 'BVC-Gear-ThatGame-BrandSets',
	#package : 'BVC-Gear-ThatGame-BrandSets'
}

{ #category : 'named vests' }
CGTGPalisadeSteelworks >> combustor [
	<itemDefinition>
	| piece |
	piece := self
			vestNamed: 'Combustor'
			brand: #palisadeSteelworks
			talent: #perfectlyExplosiveDelivery.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]

{ #category : 'brand sets' }
CGTGPalisadeSteelworks >> palisadeSteelworks [
	<itemSetDefinition>
	^ (self
		brandNamed: 'Palisade Steelworks'
		configureCore: [ :piece | self addArmourCoreTo: piece ])
		bonusAt: 1 with: {CGSetStatSpec flat: 0.1 to: #armourOnKill};
		bonusAt: 2
			pve: {CGSetStatSpec flat: 0.24 to: #protectionFromElites}
			pvp: {CGSetStatSpec flat: 0.12 to: #protectionFromElites};
		bonusAt: 3 with: {CGSetStatSpec flat: 1 to: #gadgetTier};
		yourself
]

{ #category : 'talents' }
CGTGPalisadeSteelworks >> perfectlyExplosiveDelivery [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Explosive Delivery';
		comment: 'A thrown compatible gadget emits a damage pulse after landing and repeats until the deployment ends. In PvE, the first pulse comes after 1.5 seconds and repeats every 5 seconds within 5 metres, dealing 25–100% of the reference grenade damage. In PvP, it starts after 2.5 seconds and repeats every 8 seconds within 3 metres, dealing 20–80%. Gadget Tier sets the damage.';
		scope: 'Equipped chest';
		addGameplayRule: #perfectlyExplosiveDeliveryRule;
		relatedTo: #explosiveDelivery;
		yourself
]

{ #category : 'talent rules' }
CGTGPalisadeSteelworks >> perfectlyExplosiveDeliveryRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec references: #() build: [ CGTGExplosiveDeliveryRule new ])
		linking: #(explosiveDeliveryGadgets)
			configure: [ :rule :pool | rule eligibleGadgets: pool ];
		yourself
]

{ #category : 'talents' }
CGTGPalisadeSteelworks >> perfectlyTamperProof [
	<talentDefinition>
	^ CGTalentSpec new
		label: 'Perfectly Tamper Proof';
		comment: 'Your Hive, Turret, Remote Pulse, or Decoy shocks an enemy who approaches after a 2-second arm time. In PvE, the radius is 3 metres and the cooldown is 8 seconds per deployment. In PvP, the radius is 4 metres and the cooldown is 10 seconds per deployment.';
		scope: 'Equipped backpack';
		addGameplayRule: #perfectlyTamperProofRule;
		relatedTo: #tamperProof;
		yourself
]

{ #category : 'talent rules' }
CGTGPalisadeSteelworks >> perfectlyTamperProofRule [
	<gameplayRuleSpec>
	^ (CGGameplayRuleSpec
		references: #()
		build: [ CGTGTamperProofRule new
				pveCooldown: 8 pvpCooldown: 10;
				yourself ])
		linking: #(perfectlyTamperProofGadgets)
			configure: [ :rule :gadgets | rule eligibleGadgets: gadgets ];
		yourself
]

{ #category : 'named backpacks' }
CGTGPalisadeSteelworks >> proxy [
	<itemDefinition>
	| piece |
	piece := self
			backpackNamed: 'Proxy'
			brand: #palisadeSteelworks
			talent: #perfectlyTamperProof.
	self addArmourCoreTo: piece.
	^ piece
		lootFrom: #(lootLightZone);
		yourself
]
