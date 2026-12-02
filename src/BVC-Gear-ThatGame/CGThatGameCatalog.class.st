"
Builds the ThatGame catalog through the public Gear authoring API and validates the draft at publication.
"
Class {
	#name : 'CGThatGameCatalog',
	#superclass : 'CGCatalog',
	#category : 'BVC-Gear-ThatGame',
	#package : 'BVC-Gear-ThatGame'
}

{ #category : 'catalog building' }
CGThatGameCatalog class >> buildCatalog [
	^ self newDraft validate
]

{ #category : 'catalog building' }
CGThatGameCatalog class >> defineItemTypesIn: aCatalog [
	#('Assault Rifle' 'Submachine Gun' 'Light Machine Gun' 'Shotgun' 'Rifle' 'Marksman Rifle')
		do: [ :name | aCatalog define: CGWeaponType named: name ].
	aCatalog
		define: CGWeaponType
		named: 'Pistol'
		configure: [ :type | type auxiliary: true ].
	#('Mask' 'Backpack' 'Chest' 'Gloves' 'Kneepads')
		do: [ :name | aCatalog define: CGGearType named: name ].
	#('Chem Launcher' 'Decoy' 'Drone' 'Firefly' 'Hive' 'Pulse' 'Seeker' 'Shield' 'Smart Cover' 'Sticky Bomb' 'Trap' 'Turret')
		do: [ :name | aCatalog define: CGGadgetType named: name ]
]

{ #category : 'catalog building' }
CGThatGameCatalog class >> defineSharedAttributesIn: aCatalog [
	| weaponStats |
	weaponStats := #(#('Weapon Damage' points) #('Rate of Fire' roundsPerMinute) #('Magazine Capacity' rounds) #('Reload Time' seconds) #('Optimal Range' metres))
			collect: [ :entry | 
				aCatalog
					define: CGAttribute
					named: entry first
					configure: [ :attribute | attribute unit: entry second ] ].
	aCatalog
		define: CGAttributePool
		named: 'Weapon Base Stats'
		configure: [ :pool | weaponStats do: [ :attribute | pool add: attribute ] ].
	#(#('Critical Hit Chance' fraction) #('Critical Hit Damage' fraction) #('Headshot Damage' fraction) #('Armour' points) #('Health' points) #('Gadget Damage' points) #('Gadget Haste' fraction) #('Utility' count))
		do: [ :entry | 
			aCatalog
				define: CGAttribute
				named: entry first
				configure: [ :attribute | attribute unit: entry second ] ]
]

{ #category : 'catalog building' }
CGThatGameCatalog class >> defineSocketInterfacesIn: aCatalog [
	#('Long Optics Rail' 'Short Optics Rail' 'Micro Optics Rail' 'Iron Sights' 'Long Underbarrel Rail' 'Short Underbarrel Rail' 'Tubular Magazine' 'Ammunition Belt' 'Integrated Magazine' 'Marksman 7.62 Magazine' '7.62 Magazine' '5.56 Magazine')
		do: [ :name | aCatalog define: CGSocketInterface named: name ]
]

{ #category : 'catalog building' }
CGThatGameCatalog class >> defineSpecializationsIn: aCatalog [
	#('Demolitionist' 'Firewall' 'Gunner' 'Sharpshooter' 'Survivalist' 'Technician')
		do: [ :name | aCatalog define: CGSpecialization named: name ]
]

{ #category : 'catalog building' }
CGThatGameCatalog class >> defineStatRulesIn: aCatalog [
	| weaponDamage totalWeaponDamage |
	weaponDamage := aCatalog define: CGCalculationGroup named: 'Weapon Damage'.
	totalWeaponDamage := aCatalog
			define: CGCalculationGroup
			named: 'Total Weapon Damage'.
	aCatalog
		defineStatRuleFor: (aCatalog named: 'Weapon Damage' among: aCatalog attributes)
		groups: {weaponDamage.
				totalWeaponDamage}
		caps: #().
	aCatalog
		defineStatRuleFor: (aCatalog
				named: 'Magazine Capacity'
				among: aCatalog attributes)
		groups: #()
		caps: #()
]

{ #category : 'catalog building' }
CGThatGameCatalog class >> newDraft [
	| catalog |
	catalog := self new.
	self defineSharedAttributesIn: catalog.
	self defineStatRulesIn: catalog.
	self defineItemTypesIn: catalog.
	self defineSocketInterfacesIn: catalog.
	self defineSpecializationsIn: catalog.
	^ catalog
]

{ #category : 'catalog publishing' }
CGThatGameCatalog >> sealForRelease [
	self isCatalogSealed ifFalse: [ self validate ].
	^ super sealForRelease
]
