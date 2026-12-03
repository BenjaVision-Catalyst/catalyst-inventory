"
A weapon supplied by a specialization. Its sealed profile defines base combat values, reserve capacity, the amount delivered by a full ammo grant, and salvo size.
"
Class {
	#name : 'CGSignatureWeapon',
	#superclass : 'CGWeapon',
	#instVars : [
		'profile'
	],
	#category : 'BVC-Gear-Model',
	#package : 'BVC-Gear-Model'
}

{ #category : 'catalog building' }
CGSignatureWeapon >> catalogDependencies [
	^ super catalogDependencies , {profile}
]

{ #category : 'accessing' }
CGSignatureWeapon >> profile [
	^ profile
]

{ #category : 'accessing' }
CGSignatureWeapon >> profile: aProfile [
	self requireCatalogDraft.
	aProfile validate.
	aProfile sealCatalogDefinition.
	profile := aProfile
]

{ #category : 'accessing' }
CGSignatureWeapon >> roundsPerTrigger [
	^ self profile unitsPerSalvo
]
