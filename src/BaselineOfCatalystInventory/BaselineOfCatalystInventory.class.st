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
			spec
				package: 'BVC-Gear-ThatGame'
				with: [ spec requires: #('BVC-Gear-Model') ].
			spec
				package: 'BVC-Gear-Inventory'
				with: [ spec requires: #('BVC-Gear-Runtime' 'BVC-Inventory-Runtime') ].
			spec
				package: 'BVC-Gear-Simulation'
				with: [ spec requires: #('BVC-Gear-Inventory') ].
			spec
				package: 'BVC-Gear-Tests'
				with: [ spec
						requires: #('BVC-Gear-Inventory' 'BVC-Gear-Simulation' 'BVC-Gear-ThatGame') ].
			spec group: 'CatalystGearModel' with: #('BVC-Gear-Model').
			spec
				group: 'CatalystGearServer'
				with: #('BVC-Gear-Inventory' 'BVC-Gear-ThatGame').
			spec
				group: 'CatalystGearSimulation'
				with: #('BVC-Gear-Simulation' 'BVC-Gear-ThatGame').
			spec group: 'CatalystGearTests' with: #('BVC-Gear-Tests').
			spec group: 'default' with: #('Core').
			spec package: 'BVC-Inventory-Carried' ].
	spec
		for: #gemstone
		do: [ spec
				package: 'BVC-Gear-Inventory-GemStone'
				with: [ spec requires: #('BVC-Inventory-Carried' 'BVC-Gear-Runtime') ].
			spec
				group: 'CatalystGearGemStoneServer'
				with: #('BVC-Gear-Inventory-GemStone') ]
]
