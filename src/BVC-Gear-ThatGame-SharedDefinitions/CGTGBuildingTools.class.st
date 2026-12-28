Class {
	#name : 'CGTGBuildingTools',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-SharedDefinitions',
	#package : 'BVC-Gear-ThatGame-SharedDefinitions'
}

{ #category : 'catalog definitions' }
CGTGBuildingTools >> surveyProjector [
	<itemDefinition>
	^ CGItemSpec new
		itemClass: CGTool;
		label: 'Survey Projector';
		comment: 'Projects construction guides onto a surface.';
		type: #surveyProjectorType;
		addFixed: #optimalRange magnitude: 100;
		configure: [ :tool | tool catalogKey: #'tool.building.surveyProjector' ];
		yourself
]

{ #category : 'catalog definitions' }
CGTGBuildingTools >> surveyProjectorType [
	<itemTypeDefinition>
	^ CGItemTypeSpec new
		typeClass: CGToolType;
		label: 'Survey Projector';
		configure: [ :toolType | toolType auxiliary: true ];
		yourself
]
