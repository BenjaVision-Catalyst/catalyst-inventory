Class {
	#name : 'BaselineOfCatalystInventory',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfCatalystInventory',
	#package : 'BaselineOfCatalystInventory'
}

{ #category : 'baselines' }
BaselineOfCatalystInventory >> baseline: spec [
	<baseline>
	spec
		for: #common
		do: [ spec
				baseline: 'CatalystFoundation'
				with: [ spec repository: 'github://BenjaVisionPro/CatalystFoundation:main/src'.
					spec loads: #('foundation-core') ].
			spec
				package: 'BVC-Inventory-Core'
				with: [ spec requires: #('CatalystFoundation') ].
			spec
				package: 'BVC-Inventory-TypeCatalog'
				with: [ spec requires: #('BVC-Inventory-Core') ].
			spec group: 'TypeCatalog' with: #('BVC-Inventory-TypeCatalog').
			spec
				package: 'BVC-Inventory-GearSimulation'
				with: [ spec requires: #('BVC-Inventory-Core') ].
			spec
				package: 'BVC-Inventory-GearSimulation-Tests'
				with: [ spec requires: #('BVC-Inventory-GearSimulation') ].
			spec
				package: 'BVC-Inventory-Tests'
				with: [ spec requires: #('BVC-Inventory-Core') ].
			spec
				baseline: 'CatalystRuntime'
				with: [ spec repository: 'github://BenjaVisionPro/CatalystRuntime:main/src' ].
			spec
				package: 'BVC-Inventory-Runtime'
				with: [ spec
						requires: #('BVC-Inventory-Core' 'BVC-Inventory-TypeCatalog' 'CatalystRuntime') ].
			spec
				baseline: 'CatalystUsers'
				with: [ spec repository: 'github://BenjaVision-Catalyst/catalyst-users:main/src'.
					spec loads: #('connect') ].
			spec
				package: 'BVC-Inventory-Connect-Tests'
				with: [ spec
						requires: #('BVC-Inventory-Runtime' 'CatalystUsers' 'BVC-Inventory-GearSimulation') ].
			spec group: 'Tests' with: #('BVC-Inventory-Tests').
			spec group: 'ConnectTests' with: #('BVC-Inventory-Connect-Tests').
			spec group: 'Runtime' with: #('BVC-Inventory-Runtime').
			spec group: 'Core' with: #('BVC-Inventory-Core').
			spec group: 'GearSimulation' with: #('BVC-Inventory-GearSimulation').
			spec
				group: 'GearSimulationTests'
				with: #('BVC-Inventory-GearSimulation-Tests').
			spec
				package: 'BVC-Gear-Model'
				with: [ spec requires: #('CatalystFoundation') ].
			spec package: 'BVC-Gear-Runtime' with: [ spec requires: #('BVC-Gear-Model') ].
			self thatGamePackages: spec.
			spec
				package: 'BVC-Gear-Inventory'
				with: [ spec requires: #('BVC-Gear-Runtime' 'BVC-Inventory-Runtime') ].
			spec
				package: 'BVC-Gear-Simulation'
				with: [ spec requires: #('BVC-Gear-Inventory') ].
			spec
				package: 'BVC-Gear-Tests'
				with: [ spec
						requires: #('BVC-Gear-Inventory' 'BVC-Gear-Simulation' 'BVC-Gear-ThatGame-Core') ].
			spec group: 'CatalystGearModel' with: #('BVC-Gear-Model').
			spec group: 'CatalystGearThatGame' with: #('BVC-Gear-ThatGame-Core').
			spec
				group: 'CatalystGearServer'
				with: #('BVC-Gear-Inventory' 'BVC-Gear-ThatGame-Core').
			spec
				group: 'CatalystGearSimulation'
				with: #('BVC-Gear-Simulation' 'BVC-Gear-ThatGame-Core').
			spec group: 'CatalystGearTests' with: #('BVC-Gear-Tests').
			spec group: 'Development' with: #('Runtime' 'Tests' 'CatalystGearTests').
			spec group: 'default' with: #('Core') ]
]

{ #category : 'baselines' }
BaselineOfCatalystInventory >> thatGamePackageRequirements [
	^ {#('AssaultRifles' 'SharedDefinitions' 'Talents').
		#('BrandSets' 'Modifications' 'SharedDefinitions' 'Talents').
		#('Classified-AcesAndEights' 'SharedDefinitions').
		#('Classified-Aegis' 'SharedDefinitions').
		#('Classified-BreakingPoint' 'SharedDefinitions').
		#('Classified-Cavalier' 'SharedDefinitions').
		#('Classified-ConcentratedCompany' 'SharedDefinitions').
		#('Classified-CoreStrength' 'SharedDefinitions').
		#('Classified-EclipseProtocol' 'SharedDefinitions').
		#('Classified-EmberEngine' 'SharedDefinitions').
		#('Classified-FoundryBulwark' 'SharedDefinitions').
		#('Classified-FutureInitiative' 'SharedDefinitions').
		#('Classified-HardWired' 'SharedDefinitions').
		#('Classified-Heartbreaker' 'SharedDefinitions').
		#('Classified-Hotshot' 'SharedDefinitions').
		#('Classified-HuntersFury' 'SharedDefinitions').
		#('Classified-MeasuredAssembly' 'SharedDefinitions').
		#('Classified-NegotiatorsDilemma' 'SharedDefinitions').
		#('Classified-OngoingDirective' 'SharedDefinitions').
		#('Classified-OrtizExuro' 'SharedDefinitions').
		#('Classified-OrtizReficere' 'SharedDefinitions').
		#('Classified-Refactor' 'SharedDefinitions').
		#('Classified-Rigger' 'SharedDefinitions').
		#('Classified-StrikersBattlegear' 'SharedDefinitions').
		#('Classified-SystemCorruption' 'SharedDefinitions').
		#('Classified-TipOfTheSpear' 'SharedDefinitions').
		#('Classified-TippingScales' 'SharedDefinitions').
		#('Classified-TruePatriot' 'SharedDefinitions').
		#('Classified-UmbraInitiative' 'SharedDefinitions').
		#('Classified-Virtuoso' 'SharedDefinitions').
		#('Gadgets' 'Talents').
		#('LightMachineGuns' 'SharedDefinitions' 'Talents').
		#('LootPools').
		#('MarksmanRifles' 'SharedDefinitions' 'Talents').
		#('Modifications').
		#('Pistols' 'SharedDefinitions' 'Talents').
		#('Rifles' 'SharedDefinitions' 'Talents').
		#('SharedDefinitions' 'Modifications').
		#('Shotguns' 'SharedDefinitions' 'Talents').
		#('Specialization-Demolitionist' 'Gadgets' 'LootPools' 'Modifications' 'SharedDefinitions' 'Talents').
		#('Specialization-Firewall' 'Gadgets' 'LootPools' 'Modifications' 'SharedDefinitions').
		#('Specialization-Gunner' 'Gadgets' 'LootPools' 'Modifications' 'SharedDefinitions' 'Talents').
		#('Specialization-Sharpshooter' 'Gadgets' 'LootPools' 'Modifications' 'SharedDefinitions').
		#('Specialization-Survivalist' 'Gadgets' 'LootPools' 'Modifications' 'SharedDefinitions' 'Talents').
		#('Specialization-Technician' 'Gadgets' 'LootPools' 'Modifications' 'SharedDefinitions').
		#('SubmachineGuns' 'SharedDefinitions' 'Talents').
		#('Talents' 'SharedDefinitions').
		#('Wearables' 'SharedDefinitions' 'Talents')}
]

{ #category : 'baselines' }
BaselineOfCatalystInventory >> thatGamePackages: spec [
	| prefix requirements |
	prefix := 'BVC-Gear-ThatGame-'.
	requirements := self thatGamePackageRequirements.
	requirements
		do: [ :package | 
			spec
				package: prefix , package first
				with: [ spec
						requires: #('BVC-Gear-Model')
								, (package allButFirst collect: [ :dependency | prefix , dependency ]) ] ].
	spec
		package: 'BVC-Gear-ThatGame-Core'
		with: [ spec requires: (requirements collect: [ :package | prefix , package first ]) ]
]
