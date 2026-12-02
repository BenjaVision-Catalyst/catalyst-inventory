"
Checks socket compatibility, value limits, factory parts and carried modification fitting.
"
Class {
	#name : 'CGItemFittingTest',
	#superclass : 'TestCase',
	#category : 'BVC-Gear-Tests',
	#package : 'BVC-Gear-Tests'
}

{ #category : 'fixtures' }
CGItemFittingTest >> modFor: anInterface reusable: isReusable [
	| type |
	type := CGModificationType new
			socketInterfaces: {anInterface};
			yourself.
	^ CGMod new
		type: type;
		reusable: isReusable;
		yourself
]

{ #category : 'fixtures' }
CGItemFittingTest >> rollMod: aMod slot: aSlot value: aValue [
	| request |
	request := CGAttributeRollRequest
			slot: aSlot
			minimum: aValue
			maximum: aValue.
	^ aMod newInstanceUsing: nil requests: {request}
]

{ #category : 'tests' }
CGItemFittingTest >> testCarriedModFittingsRejectCycles [
	| interface socket left right |
	interface := CGSocketInterface new
			label: 'Stacking mount';
			yourself.
	socket := CGItemSocket interface: interface.
	left := (self modFor: interface reusable: false)
			sockets: {socket};
			newInstance.
	right := (self modFor: interface reusable: false)
			sockets: {socket};
			newInstance.
	left fit: right in: socket.
	self should: [ right fit: left in: socket ] raise: Error.
	self assert: left fittedTo isNil.
	self assert: right fittedTo host identicalTo: left
]

{ #category : 'tests' }
CGItemFittingTest >> testCarriedRollsRespectSocketLimitsAndCanMoveAfterRemoval [
	| interface attribute attributeSlot limits socket mod low first second high host other fitting |
	interface := CGSocketInterface new
			label: 'Gear mod';
			yourself.
	attribute := CGAttribute new
			label: 'Critical Hit Chance';
			yourself.
	attributeSlot := CGAttributeSlot
			rules: {CGAttributeRollRule attribute: attribute maximum: 10}.
	limits := {CGSocketValueLimit
				attribute: attribute
				minimum: 4
				maximum: 6}.
	mod := self modFor: interface reusable: false.
	mod
		attributeLayout: (CGAttributeLayout
				fixed: #()
				major: #()
				minor: {attributeSlot}).
	socket := CGItemSocket
			interface: interface
			allowedMods: {mod}
			valueLimits: limits.
	low := self
			rollMod: mod
			slot: attributeSlot
			value: 3.
	first := self
			rollMod: mod
			slot: attributeSlot
			value: 4.
	second := self
			rollMod: mod
			slot: attributeSlot
			value: 6.
	high := self
			rollMod: mod
			slot: attributeSlot
			value: 7.
	host := self weaponWithSockets: {socket}.
	other := self weaponWithSockets: {socket}.
	fitting := host fit: first in: socket.
	self assert: first fittedTo identicalTo: fitting.
	self assert: fitting attributeValues first magnitude equals: 4.
	self should: [ host fit: mod in: socket ] raise: Error.
	self should: [ host fit: low in: socket ] raise: Error.
	self should: [ host fit: high in: socket ] raise: Error.
	self should: [ other fit: first in: socket ] raise: Error.
	self assert: (host fittingAt: socket) identicalTo: fitting.
	self assert: high fittedTo isNil.
	host fit: second in: socket.
	self assert: first fittedTo isNil.
	self assert: (host removeFittingAt: socket) identicalTo: second.
	self assert: second fittedTo isNil.
	self assert: (other fit: second in: socket) modification identicalTo: second.
	self assert: second minorAttributeRolls first value magnitude equals: 6
]

{ #category : 'tests' }
CGItemFittingTest >> testFactoryModIsBoundAndLocked [
	| interface mod replacement locked empty host fitting |
	interface := CGSocketInterface new
			label: 'Optic';
			yourself.
	mod := self modFor: interface reusable: false.
	replacement := self modFor: interface reusable: true.
	locked := CGItemSocket interface: interface fixedMod: mod.
	empty := CGItemSocket interface: interface.
	host := self
			weaponWithSockets: {locked.
					empty}.
	fitting := host fittingAt: locked.
	self assert: fitting isLocked.
	self assert: fitting modDefinition identicalTo: mod.
	self assert: (host fittingAt: empty) isNil.
	self should: [ host removeFittingAt: locked ] raise: Error.
	self should: [ host fit: replacement in: locked ] raise: Error.
	self assert: (host fittingAt: locked) identicalTo: fitting
]

{ #category : 'tests' }
CGItemFittingTest >> testItemCanOverrideItsTypeSocketLayout [
	| interface original extra type item instance |
	interface := CGSocketInterface new
			label: 'Rail';
			yourself.
	original := CGItemSocket interface: interface.
	extra := CGItemSocket interface: interface.
	type := self weaponTypeWithSockets: {original}.
	item := CGWeapon new
			type: type;
			sockets: {original.
					extra};
			yourself.
	instance := item newInstance.
	self assert: instance sockets size equals: 2.
	self assert: instance sockets second identicalTo: extra.
	self assert: type sockets size equals: 1.
	self
		should: [ item
				sockets: {original.
						original} ]
		raise: Error
]

{ #category : 'tests' }
CGItemFittingTest >> testReusableDefinitionFitsDistinctSocketsAndHosts [
	| interface mod firstSocket secondSocket host copy fitting description |
	interface := CGSocketInterface new
			label: 'Rail';
			yourself.
	mod := self modFor: interface reusable: true.
	firstSocket := CGItemSocket interface: interface.
	secondSocket := CGItemSocket interface: interface.
	host := self
			weaponWithSockets: {firstSocket.
					secondSocket}.
	copy := self weaponWithSockets: {firstSocket}.
	fitting := host fit: mod in: firstSocket.
	host fit: mod in: secondSocket.
	copy fit: mod in: firstSocket.
	self assert: fitting socket identicalTo: firstSocket.
	self assert: fitting host identicalTo: host.
	self assert: fitting modification identicalTo: mod.
	self assert: (host fit: mod in: firstSocket) identicalTo: fitting.
	self assert: (host fittingAt: secondSocket) modification identicalTo: mod.
	self assert: (copy fittingAt: firstSocket) modification identicalTo: mod.
	self should: [ host fit: mod newInstance in: firstSocket ] raise: Error.
	description := fitting magritteDescription children
			detect: [ :field | field label = 'Modification' ].
	self assert: (description read: fitting) identicalTo: mod
]

{ #category : 'tests' }
CGItemFittingTest >> testSocketLimitsCoverAuthoredModificationValues [
	| interface attribute value limits mod socket host |
	interface := CGSocketInterface new
			label: 'Optic';
			yourself.
	attribute := CGAttribute new
			label: 'Zoom';
			yourself.
	value := CGAttributeValue attribute: attribute magnitude: 7.
	limits := {CGSocketValueLimit
				attribute: attribute
				minimum: nil
				maximum: 6}.
	mod := self modFor: interface reusable: true.
	mod
		attributeLayout: (CGAttributeLayout
				fixed: {value}
				major: #()
				minor: #()).
	socket := CGItemSocket
			interface: interface
			allowedMods: nil
			valueLimits: limits.
	host := self weaponWithSockets: {socket}.
	self should: [ host fit: mod in: socket ] raise: Error.
	self
		should: [ CGItemSocket
				interface: interface
				allowedMods: nil
				valueLimits: limits
				fixedMod: mod ]
		raise: Error.
	self assert: (host fittingAt: socket) isNil
]

{ #category : 'tests' }
CGItemFittingTest >> testSocketsRequireTheExactInterfaceAndAllowedDefinition [
	| interface sameName allowed unlisted wrongInterface socket impostor host |
	interface := CGSocketInterface new
			label: 'Rail';
			yourself.
	sameName := CGSocketInterface new
			label: 'Rail';
			yourself.
	allowed := self modFor: interface reusable: true.
	unlisted := self modFor: interface reusable: true.
	wrongInterface := self modFor: sameName reusable: true.
	socket := CGItemSocket
			interface: interface
			allowedMods: {allowed.
					wrongInterface}
			valueLimits: #().
	impostor := CGItemSocket interface: interface.
	host := self weaponWithSockets: {socket}.
	self should: [ host fit: allowed in: impostor ] raise: Error.
	self should: [ host fit: unlisted in: socket ] raise: Error.
	self should: [ host fit: wrongInterface in: socket ] raise: Error.
	self assert: (host fittingAt: socket) isNil.
	self assert: (host fit: allowed in: socket) modification identicalTo: allowed
]

{ #category : 'fixtures' }
CGItemFittingTest >> weaponTypeWithSockets: someSockets [
	^ CGWeaponType new
		sockets: someSockets;
		yourself
]

{ #category : 'fixtures' }
CGItemFittingTest >> weaponWithSockets: someSockets [
	^ CGWeapon new
		type: (self weaponTypeWithSockets: someSockets);
		newInstance
]
