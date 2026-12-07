Class {
	#name : 'CGTGMiningTools',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'catalog definitions' }
CGTGMiningTools >> intakeRate [
	<attributeDefinition>
	^ CGAttribute new
		label: 'Intake Rate';
		unit: #fraction;
		yourself
]

{ #category : 'catalog definitions' }
CGTGMiningTools >> laserBlockCutter [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGTool;
		label: 'Laser Block Cutter';
		comment: 'Handheld laser cutter for releasing blocks from solid rock.';
		type: #laserBlockCutterType;
		configure: [ :tool | tool catalogKey: #'tool.mining.laserBlockCutter' ];
		yourself
]

{ #category : 'catalog definitions' }
CGTGMiningTools >> laserBlockCutterType [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGToolType;
		label: 'Block Cutter';
		addMajor: #weaponDamageBonus maximum: 0.15;
		addMinor: #stability maximum: 0.12;
		yourself
]

{ #category : 'catalog definitions' }
CGTGMiningTools >> looseMaterialCollector [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGTool;
		label: 'Loose-Material Collector';
		comment: 'Handheld collector for sand, soil, gravel and loose rock chips.';
		type: #looseMaterialCollectorType;
		configure: [ :tool | tool catalogKey: #'tool.mining.looseMaterialCollector' ];
		yourself
]

{ #category : 'catalog definitions' }
CGTGMiningTools >> looseMaterialCollectorType [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGToolType;
		label: 'Material Collector';
		addMajor: #intakeRate maximum: 0.15;
		addMinor: #reloadSpeed maximum: 0.12;
		yourself
]
