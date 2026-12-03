"
Declares reusable groups of gadget variants for deployment talents.
"
Class {
	#name : 'CGTGGadgetPools',
	#superclass : 'CFObject',
	#category : 'BVC-Gear-ThatGame-Gadgets',
	#package : 'BVC-Gear-ThatGame-Gadgets'
}

{ #category : 'gadget pools' }
CGTGGadgetPools >> explosiveDeliveryGadgets [
	<itemPoolDefinition>
	^ CGPoolSpec new
		poolClass: CGItemPool;
		label: 'Explosive Delivery Gadgets';
		members: #(trapShock trapHealing trapShrapnel decoyHolographicDistraction pulseRemote turretAssault turretIncinerator turretSniper turretArtillery hiveRestorer hiveStinger hiveReviver hiveBooster hiveArtificer seekerExplosive seekerCluster seekerMender);
		yourself
]

{ #category : 'gadget pools' }
CGTGGadgetPools >> perfectlyTamperProofGadgets [
	<itemPoolDefinition>
	^ CGPoolSpec new
		poolClass: CGItemPool;
		label: 'Perfectly Tamper Proof Gadgets';
		members: #(pulseRemote turretAssault turretIncinerator turretSniper turretArtillery hiveRestorer hiveStinger hiveReviver hiveBooster hiveArtificer decoyHolographicDistraction);
		yourself
]

{ #category : 'gadget pools' }
CGTGGadgetPools >> tamperProofGadgets [
	<itemPoolDefinition>
	^ CGPoolSpec new
		poolClass: CGItemPool;
		label: 'Tamper Proof Gadgets';
		members: #(pulseRemote turretAssault turretIncinerator turretSniper turretArtillery hiveRestorer hiveStinger hiveReviver hiveBooster hiveArtificer);
		yourself
]
