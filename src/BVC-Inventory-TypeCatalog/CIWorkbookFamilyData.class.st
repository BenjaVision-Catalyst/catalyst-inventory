Class {
	#name : 'CIWorkbookFamilyData',
	#superclass : 'Object',
	#category : 'BVC-Inventory-TypeCatalog',
	#package : 'BVC-Inventory-TypeCatalog'
}

{ #category : 'registration' }
CIWorkbookFamilyData class >> bonusFrom: record [
	| modifier |
	modifier := CIGearModifier
			stat: record first
			operation: #add
			magnitude: record second
			targetClass: nil
			duration: #whileEquipped.
	modifier unit: record third.
	^ modifier
]

{ #category : 'accessing' }
CIWorkbookFamilyData class >> brandIdentifierFor: name [
	^ 'brand.workbook.'
		, (name asLowercase select: [ :each | each isAlphaNumeric ]) asString
]

{ #category : 'workbook data' }
CIWorkbookFamilyData class >> brandRows [
	^ #(#('5.11 Tactical' #(#(name '5.11 Tactical' 'Brandsets!C2') #(coreOrSlotRule 'Armor' 'Brandsets!D2') #(pveOnePiece '12% Protection from Elites' 'Brandsets!E2') #(pveTwoPiece '100% Increased Threat' 'Brandsets!F2') #(pveThreePiece '30% Hazard Protection' 'Brandsets!G2') #(release 'Release' 'Brandsets!H2') #(pvpOnePiece '10% Protection from Elites' 'Brandsets!K2') #(pvpTwoPiece '100% Increased Threat' 'Brandsets!L2') #(pvpThreePiece '30% Hazard Protection' 'Brandsets!M2')) #(#(1 #(protectionFromElites 0.12 fraction) #(protectionFromElites 0.1 fraction) 'Brandsets!E2,K2') #(2 #(increasedThreat 1 fraction) #(increasedThreat 1 fraction) 'Brandsets!F2,L2') #(3 #(hazardProtection 0.3 fraction) #(hazardProtection 0.4 fraction) 'Brandsets!G2,M2; Ubisoft TUY8S3.1 p. 2'))) #('Badger Tuff' #(#(name 'Badger Tuff' 'Brandsets!C3') #(coreOrSlotRule 'Armor' 'Brandsets!D3') #(pveOnePiece '12% Shotgun Damage' 'Brandsets!E3') #(pveTwoPiece '10% Armor on Kill' 'Brandsets!F3') #(pveThreePiece '15% Total Armor' 'Brandsets!G3') #(release 'Release' 'Brandsets!H3') #(pvpOnePiece '12% Shotgun Damage' 'Brandsets!K3') #(pvpTwoPiece '12% Armor on Kill' 'Brandsets!L3') #(pvpThreePiece '12% Total Armor' 'Brandsets!M3')) #(#(1 #(shotgunDamage 0.12 fraction) #(shotgunDamage 0.1 fraction) 'Brandsets!E3,K3; Ubisoft TUY8S3.2 p. 1') #(2 #(armorOnKill 0.1 fraction) #(armorOnKill 0.12 fraction) 'Brandsets!F3,L3') #(3 #(totalArmor 0.15 fraction) #(totalArmor 0.14 fraction) 'Brandsets!G3,M3; Ubisoft TUY8S3.2 p. 1'))) #('Belstone Armory' #(#(name 'Belstone Armory' 'Brandsets!C4') #(coreOrSlotRule 'Armor' 'Brandsets!D4') #(pveOnePiece '1% Armor Regen' 'Brandsets!E4') #(pveTwoPiece '100% Increased Threat' 'Brandsets!F4') #(pveThreePiece '36% Protection from Elites' 'Brandsets!G4') #(release 'TU 11' 'Brandsets!H4') #(pvpOnePiece '1% Armor Regen' 'Brandsets!K4') #(pvpTwoPiece '100% Increased Threat' 'Brandsets!L4') #(pvpThreePiece '20% Protection from Elites' 'Brandsets!M4')) #(#(1 #(armorRegeneration 0.01 fraction) #(armorRegeneration 0.01 fraction) 'Brandsets!E4,K4') #(2 #(increasedThreat 1 fraction) #(increasedThreat 1 fraction) 'Brandsets!F4,L4') #(3 #(protectionFromElites 0.36 fraction) #(protectionFromElites 0.2 fraction) 'Brandsets!G4,M4'))) #('Brazos de Arcabuz' #(#(name 'Brazos de Arcabuz' 'Brandsets!C5') #(coreOrSlotRule 'Armor' 'Brandsets!D5') #(pveOnePiece '10% Skill Haste' 'Brandsets!E5') #(pveTwoPiece '1 Skill Tier' 'Brandsets!F5') #(pveThreePiece '50% Magazine Size' 'Brandsets!G5') #(release 'TU 16' 'Brandsets!H5') #(pvpOnePiece '10% Skill Haste' 'Brandsets!K5') #(pvpTwoPiece '1 Skill Tier' 'Brandsets!L5') #(pvpThreePiece '50% Magazine Size' 'Brandsets!M5')) #(#(1 #(skillHaste 0.1 fraction) #(skillHaste 0.1 fraction) 'Brandsets!E5,K5') #(2 #(skillTier 1 skillTier) #(skillTier 1 skillTier) 'Brandsets!F5,L5') #(3 #(magazineSize 0.5 fraction) #(magazineSize 0.5 fraction) 'Brandsets!G5,M5'))) #('Gila Guard' #(#(name 'Gila Guard' 'Brandsets!C6') #(coreOrSlotRule 'Armor' 'Brandsets!D6') #(pveOnePiece '5% Total Armor' 'Brandsets!E6') #(pveTwoPiece '20% Hazard Protection' 'Brandsets!F6') #(pveThreePiece '2% Armor Regen' 'Brandsets!G6') #(release 'Release' 'Brandsets!H6') #(pvpOnePiece '5% Total Armor' 'Brandsets!K6') #(pvpTwoPiece '15% Hazard Protection' 'Brandsets!L6') #(pvpThreePiece '2% Armor Regen' 'Brandsets!M6')) #(#(1 #(totalArmor 0.05 fraction) #(totalArmor 0.07 fraction) 'Brandsets!E6,K6; Ubisoft TUY8S3.2 p. 1') #(2 #(hazardProtection 0.2 fraction) #(hazardProtection 0.3 fraction) 'Brandsets!F6,L6; Ubisoft TUY8S3.2 p. 1') #(3 #(armorRegeneration 0.02 fraction) #(armorRegeneration 0.01 fraction) 'Brandsets!G6,M6; Ubisoft TUY8S3.2 p. 1'))) #('Golan Gear Ltd' #(#(name 'Golan Gear Ltd' 'Brandsets!C7') #(coreOrSlotRule 'Armor' 'Brandsets!D7') #(pveOnePiece '20% Explosive Resistance' 'Brandsets!E7') #(pveTwoPiece '1.5% Armor Regen' 'Brandsets!F7') #(pveThreePiece '150% Increased Threat' 'Brandsets!G7') #(release 'TU 8' 'Brandsets!H7') #(pvpOnePiece '20% Explosive Resistance' 'Brandsets!K7') #(pvpTwoPiece '1.5% Armor Regen' 'Brandsets!L7') #(pvpThreePiece '150% Increased Threat' 'Brandsets!M7')) #(#(1 #(explosiveResistance 0.2 fraction) #(explosiveResistance 0.3 fraction) 'Brandsets!E7,K7; Ubisoft TUY8S3.1 p. 2') #(2 #(armorRegeneration 0.015 fraction) #(armorRegeneration 0.005 fraction) 'Brandsets!F7,L7; Ubisoft TUY8S3.1 p. 2') #(3 #(increasedThreat 1.5 fraction) #(increasedThreat 1.5 fraction) 'Brandsets!G7,M7'))) #('Habsburg Guard' #(#(name 'Habsburg Guard' 'Brandsets!C8') #(coreOrSlotRule 'Armor' 'Brandsets!D8') #(pveOnePiece '13% Headshot Damage' 'Brandsets!E8') #(pveTwoPiece '24% Marksman Rifle Damage' 'Brandsets!F8') #(pveThreePiece '25% Status Effects' 'Brandsets!G8') #(release 'TU 17' 'Brandsets!H8') #(pvpOnePiece '13% Headshot Damage' 'Brandsets!K8') #(pvpTwoPiece '24% Marksman Rifle Damage' 'Brandsets!L8') #(pvpThreePiece '25% Status Effects' 'Brandsets!M8')) #(#(1 #(headshotDamage 0.13 fraction) #(headshotDamage 0.06 fraction) 'Brandsets!E8,K8; Ubisoft TUY8S3.2 p. 2') #(2 #(marksmanRifleDamage 0.24 fraction) #(marksmanRifleDamage 0.1 fraction) 'Brandsets!F8,L8; Ubisoft TUY8S3.2 p. 2') #(3 #(statusEffects 0.25 fraction) #(statusEffects 0.12 fraction) 'Brandsets!G8,M8; Ubisoft TUY8S3.2 p. 2'))) #('Lengmo' #(#(name 'Lengmo' 'Brandsets!C9') #(coreOrSlotRule 'Armor' 'Brandsets!D9') #(pveOnePiece '15% Reload Speed' 'Brandsets!E9') #(pveTwoPiece '24% LMG Damage' 'Brandsets!F9') #(pveThreePiece '30% Weapon Handling' 'Brandsets!G9') #(release 'TU 19' 'Brandsets!H9') #(pvpOnePiece '15% Reload Speed' 'Brandsets!K9') #(pvpTwoPiece '12% LMG Damage' 'Brandsets!L9') #(pvpThreePiece '30% Weapon Handling' 'Brandsets!M9')) #(#(1 #(reloadSpeed 0.15 fraction) #(reloadSpeed 0.15 fraction) 'Brandsets!E9,K9') #(2 #(lmgDamage 0.24 fraction) #(lmgDamage 0.12 fraction) 'Brandsets!F9,L9') #(3 #(weaponHandling 0.3 fraction) #(weaponHandling 0.3 fraction) 'Brandsets!G9,M9'))) #('Palisade Steelworks' #(#(name 'Palisade Steelworks' 'Brandsets!C10') #(coreOrSlotRule 'Armor' 'Brandsets!D10') #(pveOnePiece '10% Armor on Kill' 'Brandsets!E10') #(pveTwoPiece '24% Protection from Elites' 'Brandsets!F10') #(pveThreePiece '1+ Skill Tier' 'Brandsets!G10') #(release 'TU 20' 'Brandsets!H10') #(pvpOnePiece '10% Armor on Kill' 'Brandsets!K10') #(pvpTwoPiece '12% Protection from Elites' 'Brandsets!L10') #(pvpThreePiece '1+ Skill Tier' 'Brandsets!M10')) #(#(1 #(armorOnKill 0.1 fraction) #(armorOnKill 0.1 fraction) 'Brandsets!E10,K10') #(2 #(protectionFromElites 0.24 fraction) #(protectionFromElites 0.12 fraction) 'Brandsets!F10,L10') #(3 #(skillTier 1 skillTier) #(skillTier 1 skillTier) 'Brandsets!G10,M10'))) #('Uzina Getica' #(#(name 'Uzina Getica' 'Brandsets!C11') #(coreOrSlotRule 'Armor' 'Brandsets!D11') #(pveOnePiece '5% Total Armor' 'Brandsets!E11') #(pveTwoPiece '10% Armor on Kill' 'Brandsets!F11') #(pveThreePiece '30% Hazard Protection' 'Brandsets!G11') #(release 'TU 15' 'Brandsets!H11') #(pvpOnePiece '5% Total Armor' 'Brandsets!K11') #(pvpTwoPiece '10% Armor on Kill' 'Brandsets!L11') #(pvpThreePiece '30% Hazard Protection' 'Brandsets!M11')) #(#(1 #(totalArmor 0.05 fraction) #(totalArmor 0.07 fraction) 'Brandsets!E11,K11; Ubisoft TUY8S3.2 p. 2') #(2 #(armorOnKill 0.1 fraction) #(armorOnKill 0.12 fraction) 'Brandsets!F11,L11; Ubisoft TUY8S3.2 p. 2') #(3 #(hazardProtection 0.3 fraction) #(hazardProtection 0.4 fraction) 'Brandsets!G11,M11; Ubisoft TUY8S3.2 p. 2'))) #('Yaahl Gear' #(#(name 'Yaahl Gear' 'Brandsets!C12') #(coreOrSlotRule 'Armor' 'Brandsets!D12') #(pveOnePiece '10% Hazard Protection' 'Brandsets!E12') #(pveTwoPiece '10% Weapon Damage' 'Brandsets!F12') #(pveThreePiece '40% Pulse Resistance' 'Brandsets!G12') #(release 'Release' 'Brandsets!H12') #(pvpOnePiece '10% Hazard Protection' 'Brandsets!K12') #(pvpTwoPiece '10% Weapon Damage' 'Brandsets!L12') #(pvpThreePiece '40% Pulse Resistance' 'Brandsets!M12')) #(#(1 #(hazardProtection 0.1 fraction) #(hazardProtection 0.2 fraction) 'Brandsets!E12,K12; Ubisoft TUY8S3.1 p. 2') #(2 #(weaponDamage 0.1 fraction) #(weaponDamage 0.08 fraction) 'Brandsets!F12,L12; Ubisoft TUY8S3.1 p. 2') #(3 #(pulseResistance 0.4 fraction) #(pulseResistance 0.5 fraction) 'Brandsets!G12,M12; Ubisoft TUY8S3.1 p. 2'))) #('Alps Summit Armaments' #(#(name 'Alps Summit Armaments' 'Brandsets!C13') #(coreOrSlotRule 'Skill Tier' 'Brandsets!D13') #(pveOnePiece '18% Repair Skills' 'Brandsets!E13') #(pveTwoPiece '30% Skill Duration' 'Brandsets!F13') #(pveThreePiece '30% Skill Haste' 'Brandsets!G13') #(release 'Release' 'Brandsets!H13') #(pvpOnePiece '18% Repair Skills' 'Brandsets!K13') #(pvpTwoPiece '30% Skill Duration' 'Brandsets!L13') #(pvpThreePiece '30% Skill Haste' 'Brandsets!M13')) #(#(1 #(repairSkills 0.18 fraction) #(repairSkills 0.18 fraction) 'Brandsets!E13,K13') #(2 #(skillDuration 0.3 fraction) #(skillDuration 0.3 fraction) 'Brandsets!F13,L13') #(3 #(skillHaste 0.3 fraction) #(skillHaste 0.3 fraction) 'Brandsets!G13,M13'))) #('China Light Industries' #(#(name 'China Light Industries' 'Brandsets!C14') #(coreOrSlotRule 'Skill Tier' 'Brandsets!D14') #(pveOnePiece '15% Explosive Damage' 'Brandsets!E14') #(pveTwoPiece '20% Status Effects' 'Brandsets!F14') #(pveThreePiece '30% Skill Haste' 'Brandsets!G14') #(release 'Release' 'Brandsets!H14') #(pvpOnePiece '15% Explosive Damage' 'Brandsets!K14') #(pvpTwoPiece '8% Status Effects' 'Brandsets!L14') #(pvpThreePiece '20% Skill Haste' 'Brandsets!M14')) #(#(1 #(explosiveDamage 0.15 fraction) #(explosiveDamage 0.15 fraction) 'Brandsets!E14,K14') #(2 #(statusEffects 0.2 fraction) #(statusEffects 0.08 fraction) 'Brandsets!F14,L14') #(3 #(skillHaste 0.3 fraction) #(skillHaste 0.2 fraction) 'Brandsets!G14,M14'))) #('Electrique' #(#(name 'Electrique' 'Brandsets!C15') #(coreOrSlotRule 'Skill Tier' 'Brandsets!D15') #(pveOnePiece '10% Status Effect' 'Brandsets!E15') #(pveTwoPiece '20% Hazard Protection' 'Brandsets!F15') #(pveThreePiece '8% Skill Efficiency' 'Brandsets!G15') #(release 'TU 18' 'Brandsets!H15') #(pvpOnePiece '10% Status effect' 'Brandsets!K15') #(pvpTwoPiece '20% Electricity Protection' 'Brandsets!L15') #(pvpThreePiece '6% Skill Efficiency' 'Brandsets!M15')) #(#(1 #(statusEffects 0.1 fraction) #(statusEffects 0.06 fraction) 'Brandsets!E15,K15; Ubisoft TUY8S3.1 p. 2') #(2 #(hazardProtection 0.2 fraction) #(hazardProtection 0.3 fraction) 'Brandsets!F15,L15; Ubisoft TUY8S3.1 p. 2') #(3 #(skillEfficiency 0.08 fraction) #(skillEfficiency 0.06 fraction) 'Brandsets!G15,M15'))) #('Empress International' #(#(name 'Empress International' 'Brandsets!C16') #(coreOrSlotRule 'Skill Tier' 'Brandsets!D16') #(pveOnePiece '10% Skill Health' 'Brandsets!E16') #(pveTwoPiece '13% Skill Damage' 'Brandsets!F16') #(pveThreePiece '8% Skill Efficiency' 'Brandsets!G16') #(release 'TU 12' 'Brandsets!H16') #(pvpOnePiece '10% Skill Health' 'Brandsets!K16') #(pvpTwoPiece '13% Skill Damage' 'Brandsets!L16') #(pvpThreePiece '8% Skill Efficiency' 'Brandsets!M16')) #(#(1 #(skillHealth 0.1 fraction) #(skillHealth 0.1 fraction) 'Brandsets!E16,K16') #(2 #(skillDamage 0.13 fraction) #(skillDamage 0.13 fraction) 'Brandsets!F16,L16') #(3 #(skillEfficiency 0.08 fraction) #(skillEfficiency 0.08 fraction) 'Brandsets!G16,M16'))) #('Hana-U Corporation' #(#(name 'Hana-U Corporation' 'Brandsets!C17') #(coreOrSlotRule 'Skill Tier' 'Brandsets!D17') #(pveOnePiece '10% Skill Haste' 'Brandsets!E17') #(pveTwoPiece '13% Skill Damage' 'Brandsets!F17') #(pveThreePiece '18% Weapon Damage' 'Brandsets!G17') #(release 'TU 8' 'Brandsets!H17') #(pvpOnePiece '10% Skill Haste' 'Brandsets!K17') #(pvpTwoPiece '13% Skill Damage' 'Brandsets!L17') #(pvpThreePiece '18% Weapon Damage' 'Brandsets!M17')) #(#(1 #(skillHaste 0.1 fraction) #(skillHaste 0.1 fraction) 'Brandsets!E17,K17') #(2 #(skillDamage 0.13 fraction) #(skillDamage 0.13 fraction) 'Brandsets!F17,L17') #(3 #(weaponDamage 0.18 fraction) #(weaponDamage 0.18 fraction) 'Brandsets!G17,M17'))) #('Murakami Industries' #(#(name 'Murakami Industries' 'Brandsets!C18') #(coreOrSlotRule 'Skill Tier' 'Brandsets!D18') #(pveOnePiece '15% Skill Duration' 'Brandsets!E18') #(pveTwoPiece '35% Repair Skills' 'Brandsets!F18') #(pveThreePiece '18% Skill Damage' 'Brandsets!G18') #(release 'Release' 'Brandsets!H18') #(pvpOnePiece '15% Skill Duration' 'Brandsets!K18') #(pvpTwoPiece '35% Repair Skills' 'Brandsets!L18') #(pvpThreePiece '18% Skill Damage' 'Brandsets!M18')) #(#(1 #(skillDuration 0.15 fraction) #(skillDuration 0.15 fraction) 'Brandsets!E18,K18') #(2 #(repairSkills 0.35 fraction) #(repairSkills 0.35 fraction) 'Brandsets!F18,L18') #(3 #(skillDamage 0.18 fraction) #(skillDamage 0.18 fraction) 'Brandsets!G18,M18'))) #('Richter & Kaiser GmbH' #(#(name 'Richter & Kaiser GmbH' 'Brandsets!C19') #(coreOrSlotRule 'Skill Tier' 'Brandsets!D19') #(pveOnePiece '10% Skill Haste' 'Brandsets!E19') #(pveTwoPiece '40% Explosive Resistance' 'Brandsets!F19') #(pveThreePiece '52% Repair Skills' 'Brandsets!G19') #(release 'Release' 'Brandsets!H19') #(pvpOnePiece '10% Skill Haste' 'Brandsets!K19') #(pvpTwoPiece '40% Explosive Resistance' 'Brandsets!L19') #(pvpThreePiece '52% Repair Skills' 'Brandsets!M19')) #(#(1 #(skillHaste 0.1 fraction) #(skillHaste 0.1 fraction) 'Brandsets!E19,K19') #(2 #(explosiveResistance 0.4 fraction) #(explosiveResistance 0.4 fraction) 'Brandsets!F19,L19') #(3 #(repairSkills 0.52 fraction) #(repairSkills 0.52 fraction) 'Brandsets!G19,M19'))) #('Shiny Monkey' #(#(name 'Shiny Monkey' 'Brandsets!C20') #(coreOrSlotRule 'Skill Tier' 'Brandsets!D20') #(pveOnePiece '15% Skill Duration' 'Brandsets!E20') #(pveTwoPiece '5% Skill Efficiency' 'Brandsets!F20') #(pveThreePiece '52% Repair Skills' 'Brandsets!G20') #(release 'TU 23' 'Brandsets!H20') #(pvpOnePiece '15% Skill Duration' 'Brandsets!K20') #(pvpTwoPiece '5% Skill Efficiency' 'Brandsets!L20') #(pvpThreePiece '52% Repair Skills' 'Brandsets!M20')) #(#(1 #(skillDuration 0.15 fraction) #(skillDuration 0.15 fraction) 'Brandsets!E20,K20') #(2 #(skillEfficiency 0.05 fraction) #(skillEfficiency 0.05 fraction) 'Brandsets!F20,L20') #(3 #(repairSkills 0.52 fraction) #(repairSkills 0.52 fraction) 'Brandsets!G20,M20'))) #('Edelweiss GPz' #(#(name 'Edelweiss GPz' 'Brandsets!C21') #(coreOrSlotRule 'Skill Tier' 'Brandsets!D21') #(pveOnePiece '18% Repair Skills' 'Brandsets!E21') #(pveTwoPiece '20% Skill Haste' 'Brandsets!F21') #(pveThreePiece '8% Skill Efficiency' 'Brandsets!G21') #(release 'TU 28' 'Brandsets!H21') #(pvpOnePiece '18% Repair Skills' 'Brandsets!K21') #(pvpTwoPiece '20% Skill Haste' 'Brandsets!L21') #(pvpThreePiece '8% Skill Efficiency' 'Brandsets!M21')) #(#(1 #(repairSkills 0.18 fraction) #(repairSkills 0.18 fraction) 'Brandsets!E21,K21') #(2 #(skillHaste 0.2 fraction) #(skillHaste 0.2 fraction) 'Brandsets!F21,L21') #(3 #(skillEfficiency 0.08 fraction) #(skillEfficiency 0.08 fraction) 'Brandsets!G21,M21'))) #('Wyvern Wear' #(#(name 'Wyvern Wear' 'Brandsets!C22') #(coreOrSlotRule 'Skill Tier' 'Brandsets!D22') #(pveOnePiece '8% Skill Damage' 'Brandsets!E22') #(pveTwoPiece '20% Status Effects' 'Brandsets!F22') #(pveThreePiece '45% Skill Duration' 'Brandsets!G22') #(release 'Release' 'Brandsets!H22') #(pvpOnePiece '8% Skill Damage' 'Brandsets!K22') #(pvpTwoPiece '20% Status Effects' 'Brandsets!L22') #(pvpThreePiece '45% Skill Duration' 'Brandsets!M22')) #(#(1 #(skillDamage 0.08 fraction) #(skillDamage 0.08 fraction) 'Brandsets!E22,K22') #(2 #(statusEffects 0.2 fraction) #(statusEffects 0.2 fraction) 'Brandsets!F22,L22') #(3 #(skillDuration 0.45 fraction) #(skillDuration 0.45 fraction) 'Brandsets!G22,M22'))) #('Airaldi Holdings' #(#(name 'Airaldi Holdings' 'Brandsets!C23') #(coreOrSlotRule 'Weapon Damage' 'Brandsets!D23') #(pveOnePiece '12% Marksman Rifle Damage' 'Brandsets!E23') #(pveTwoPiece '26% Headshot Damage' 'Brandsets!F23') #(pveThreePiece '5% Damage to Armor' 'Brandsets!G23') #(release 'Release' 'Brandsets!H23') #(pvpOnePiece '12% Marksman Rifle Damage' 'Brandsets!K23') #(pvpTwoPiece '26% Headshot Damage' 'Brandsets!L23') #(pvpThreePiece '5% Damage to Armor' 'Brandsets!M23')) #(#(1 #(marksmanRifleDamage 0.12 fraction) #(marksmanRifleDamage 0.06 fraction) 'Brandsets!E23,K23; Ubisoft TUY8S3.2 p. 2') #(2 #(headshotDamage 0.26 fraction) #(headshotDamage 0.1 fraction) 'Brandsets!F23,L23; Ubisoft TUY8S3.2 p. 2') #(3 #(damageToArmor 0.05 fraction) #(damageToArmor 0.06 fraction) 'Brandsets!G23,M23; Ubisoft TUY8S3.2 p. 2'))) #('Unit Alloys' #(#(name 'Unit Alloys' 'Brandsets!C24') #(coreOrSlotRule 'Weapon Damage' 'Brandsets!D24') #(pveOnePiece '5% Rate of Fire' 'Brandsets!E24') #(pveTwoPiece '24% Assault Rifle Damage' 'Brandsets!F24') #(pveThreePiece '50% Magazine Size' 'Brandsets!G24') #(release 'TU 26' 'Brandsets!H24') #(pvpOnePiece '5% Rate of Fire' 'Brandsets!K24') #(pvpTwoPiece '24% Assault Rifle Damage' 'Brandsets!L24') #(pvpThreePiece '50% Magazine Size' 'Brandsets!M24')) #(#(1 #(rateOfFire 0.05 fraction) #(rateOfFire 0.05 fraction) 'Brandsets!E24,K24') #(2 #(assaultRifleDamage 0.24 fraction) #(assaultRifleDamage 0.24 fraction) 'Brandsets!F24,L24') #(3 #(magazineSize 0.5 fraction) #(magazineSize 0.5 fraction) 'Brandsets!G24,M24'))) #('Česká Výroba s.r.o.' #(#(name 'Česká Výroba s.r.o.' 'Brandsets!C25') #(coreOrSlotRule 'Weapon Damage' 'Brandsets!D25') #(pveOnePiece '8% Critical Hit Chance' 'Brandsets!E25') #(pveTwoPiece '24% Shotgun Damage' 'Brandsets!F25') #(pveThreePiece '30% Hazard Protection' 'Brandsets!G25') #(release 'TU 8' 'Brandsets!H25') #(pvpOnePiece '8% Critical Hit Chance' 'Brandsets!K25') #(pvpTwoPiece '12% Shotgun Damage' 'Brandsets!L25') #(pvpThreePiece '30% Hazard Protection' 'Brandsets!M25')) #(#(1 #(criticalHitChance 0.08 fraction) #(criticalHitChance 0.06 fraction) 'Brandsets!E25,K25; Ubisoft TUY8S3.1 p. 2') #(2 #(shotgunDamage 0.24 fraction) #(shotgunDamage 0.12 fraction) 'Brandsets!F25,L25') #(3 #(hazardProtection 0.3 fraction) #(hazardProtection 0.4 fraction) 'Brandsets!G25,M25; Ubisoft TUY8S3.1 p. 2'))) #('Douglas & Harding' #(#(name 'Douglas & Harding' 'Brandsets!C26') #(coreOrSlotRule 'Weapon Damage' 'Brandsets!D26') #(pveOnePiece '24% Pistol Damage' 'Brandsets!E26') #(pveTwoPiece '20% Skill Health' 'Brandsets!F26') #(pveThreePiece '50% Accuracy' 'Brandsets!G26') #(release 'Release' 'Brandsets!H26') #(pvpOnePiece '24% Pistol Damage' 'Brandsets!K26') #(pvpTwoPiece '20% Skill Health' 'Brandsets!L26') #(pvpThreePiece '50% Accuracy' 'Brandsets!M26')) #(#(1 #(pistolDamage 0.24 fraction) #(pistolDamage 0.24 fraction) 'Brandsets!E26,K26') #(2 #(skillHealth 0.2 fraction) #(skillHealth 0.2 fraction) 'Brandsets!F26,L26') #(3 #(accuracy 0.5 fraction) #(accuracy 0.5 fraction) 'Brandsets!G26,M26'))) #('Fenris Group AB' #(#(name 'Fenris Group AB' 'Brandsets!C27') #(coreOrSlotRule 'Weapon Damage' 'Brandsets!D27') #(pveOnePiece '12% Assault Rifle Damage' 'Brandsets!E27') #(pveTwoPiece '32% Magazine Size' 'Brandsets!F27') #(pveThreePiece '50% Stability' 'Brandsets!G27') #(release 'Release' 'Brandsets!H27') #(pvpOnePiece '12% Assault Rifle Damage' 'Brandsets!K27') #(pvpTwoPiece '20% Magazine Size' 'Brandsets!L27') #(pvpThreePiece '50% Stability' 'Brandsets!M27')) #(#(1 #(assaultRifleDamage 0.12 fraction) #(assaultRifleDamage 0.12 fraction) 'Brandsets!E27,K27') #(2 #(magazineSize 0.32 fraction) #(magazineSize 0.2 fraction) 'Brandsets!F27,L27') #(3 #(stability 0.5 fraction) #(stability 0.5 fraction) 'Brandsets!G27,M27'))) #('Grupo Sombra S.A.' #(#(name 'Grupo Sombra S.A.' 'Brandsets!C28') #(coreOrSlotRule 'Weapon Damage' 'Brandsets!D28') #(pveOnePiece '13% Critical Hit Damage' 'Brandsets!E28') #(pveTwoPiece '20% Explosive Damage' 'Brandsets!F28') #(pveThreePiece '39% Headshot Damage' 'Brandsets!G28') #(release 'TU 8' 'Brandsets!H28') #(pvpOnePiece '13% Critical Hit Damage' 'Brandsets!K28') #(pvpTwoPiece '20% Explosive Damage' 'Brandsets!L28') #(pvpThreePiece '39% Headshot Damage' 'Brandsets!M28')) #(#(1 #(criticalHitDamage 0.13 fraction) #(criticalHitDamage 0.1 fraction) 'Brandsets!E28,K28; Ubisoft TUY8S3.2 p. 2') #(2 #(explosiveDamage 0.2 fraction) #(explosiveDamage 0.15 fraction) 'Brandsets!F28,L28; Ubisoft TUY8S3.2 p. 2') #(3 #(headshotDamage 0.39 fraction) #(headshotDamage 0.14 fraction) 'Brandsets!G28,M28; Ubisoft TUY8S3.2 p. 2'))) #('Imminence Armaments' #(#(name 'Imminence Armaments' 'Brandsets!C29') #(coreOrSlotRule 'Weapon Damage' 'Brandsets!D29') #(pveOnePiece '6% Weapon Damage' 'Brandsets!E29') #(pveTwoPiece '48% Pistol Damage' 'Brandsets!F29') #(pveThreePiece '30% Skill Health' 'Brandsets!G29') #(release 'TU 24' 'Brandsets!H29') #(pvpOnePiece '6% Weapon Damage' 'Brandsets!K29') #(pvpTwoPiece '22% Pistol Damage' 'Brandsets!L29') #(pvpThreePiece '30% Skill Health' 'Brandsets!M29')) #(#(1 #(weaponDamage 0.06 fraction) #(weaponDamage 0.06 fraction) 'Brandsets!E29,K29') #(2 #(pistolDamage 0.48 fraction) #(pistolDamage 0.22 fraction) 'Brandsets!F29,L29') #(3 #(skillHealth 0.3 fraction) #(skillHealth 0.3 fraction) 'Brandsets!G29,M29'))) #('Legatus S.p.A' #(#(name 'Legatus S.p.A' 'Brandsets!C30') #(coreOrSlotRule 'Weapon Damage' 'Brandsets!D30') #(pveOnePiece '15% Magazine size' 'Brandsets!E30') #(pveTwoPiece '24% SMG Damage' 'Brandsets!F30') #(pveThreePiece '105% Optimal Range' 'Brandsets!G30') #(release 'TU 22' 'Brandsets!H30') #(pvpOnePiece '10% Magazine size' 'Brandsets!K30') #(pvpTwoPiece '12% SMG Damage' 'Brandsets!L30') #(pvpThreePiece '75% Optimal Range' 'Brandsets!M30')) #(#(1 #(magazineSize 0.15 fraction) #(magazineSize 0.1 fraction) 'Brandsets!E30,K30') #(2 #(smgDamage 0.24 fraction) #(smgDamage 0.12 fraction) 'Brandsets!F30,L30') #(3 #(optimalRange 1.05 fraction) #(optimalRange 0.75 fraction) 'Brandsets!G30,M30'))) #('Overlord Armaments' #(#(name 'Overlord Armaments' 'Brandsets!C31') #(coreOrSlotRule 'Weapon Damage' 'Brandsets!D31') #(pveOnePiece '12% Rifle Damage' 'Brandsets!E31') #(pveTwoPiece '30% Accuracy' 'Brandsets!F31') #(pveThreePiece '30% Weapon Handling' 'Brandsets!G31') #(release 'Release' 'Brandsets!H31') #(pvpOnePiece '12% Rifle Damage' 'Brandsets!K31') #(pvpTwoPiece '30% Accuracy' 'Brandsets!L31') #(pvpThreePiece '30% Weapon Handling' 'Brandsets!M31')) #(#(1 #(rifleDamage 0.12 fraction) #(rifleDamage 0.08 fraction) 'Brandsets!E31,K31; Ubisoft TUY8S3.2 p. 2') #(2 #(accuracy 0.3 fraction) #(accuracy 0.3 fraction) 'Brandsets!F31,L31') #(3 #(weaponHandling 0.3 fraction) #(weaponHandling 0.3 fraction) 'Brandsets!G31,M31'))) #('Petrov Defense Group' #(#(name 'Petrov Defense Group' 'Brandsets!C32') #(coreOrSlotRule 'Weapon Damage' 'Brandsets!D32') #(pveOnePiece '12% LMG Damage' 'Brandsets!E32') #(pveTwoPiece '15% Weapon Handling' 'Brandsets!F32') #(pveThreePiece '50% Ammo Capacity' 'Brandsets!G32') #(release 'Release' 'Brandsets!H32') #(pvpOnePiece '12% LMG Damage' 'Brandsets!K32') #(pvpTwoPiece '15% Weapon Handling' 'Brandsets!L32') #(pvpThreePiece '50% Ammo Capacity' 'Brandsets!M32')) #(#(1 #(lmgDamage 0.12 fraction) #(lmgDamage 0.12 fraction) 'Brandsets!E32,K32') #(2 #(weaponHandling 0.15 fraction) #(weaponHandling 0.15 fraction) 'Brandsets!F32,L32') #(3 #(ammoCapacity 0.5 fraction) #(ammoCapacity 0.5 fraction) 'Brandsets!G32,M32'))) #('Providence Defense' #(#(name 'Providence Defense' 'Brandsets!C33') #(coreOrSlotRule 'Weapon Damage' 'Brandsets!D33') #(pveOnePiece '13% Headshot Damage' 'Brandsets!E33') #(pveTwoPiece '8% Critical Hit Chance' 'Brandsets!F33') #(pveThreePiece '13% Critical Hit Damage' 'Brandsets!G33') #(release 'Release' 'Brandsets!H33') #(pvpOnePiece '13% Headshot Damage' 'Brandsets!K33') #(pvpTwoPiece '8% Critical Hit Chance' 'Brandsets!L33') #(pvpThreePiece '13% Critical Hit Damage' 'Brandsets!M33')) #(#(1 #(headshotDamage 0.13 fraction) #(headshotDamage 0.06 fraction) 'Brandsets!E33,K33; Ubisoft TUY8S3.2 p. 2') #(2 #(criticalHitChance 0.08 fraction) #(criticalHitChance 0.08 fraction) 'Brandsets!F33,L33') #(3 #(criticalHitDamage 0.13 fraction) #(criticalHitDamage 0.2 fraction) 'Brandsets!G33,M33; Ubisoft TUY8S3.2 p. 2'))) #('Royal Works' #(#(name 'Royal Works' 'Brandsets!C34') #(coreOrSlotRule 'Weapon Damage' 'Brandsets!D34') #(pveOnePiece '5% Weapon Handling' 'Brandsets!E34') #(pveTwoPiece '24% LMG damage' 'Brandsets!F34') #(pveThreePiece '50% Accuracy' 'Brandsets!G34') #(release 'TU 27' 'Brandsets!H34') #(pvpOnePiece '5% Weapon Handling' 'Brandsets!K34') #(pvpTwoPiece '12% LMG damage' 'Brandsets!L34') #(pvpThreePiece '40% Accuracy' 'Brandsets!M34')) #(#(1 #(weaponHandling 0.05 fraction) #(weaponHandling 0.05 fraction) 'Brandsets!E34,K34') #(2 #(lmgDamage 0.24 fraction) #(lmgDamage 0.12 fraction) 'Brandsets!F34,L34') #(3 #(accuracy 0.5 fraction) #(accuracy 0.4 fraction) 'Brandsets!G34,M34'))) #('Sokolov Concern' #(#(name 'Sokolov Concern' 'Brandsets!C35') #(coreOrSlotRule 'Weapon Damage' 'Brandsets!D35') #(pveOnePiece '12% SMG Damage' 'Brandsets!E35') #(pveTwoPiece '13% Critical Hit Damage' 'Brandsets!F35') #(pveThreePiece '8% Critical Hit Chance' 'Brandsets!G35') #(release 'Release' 'Brandsets!H35') #(pvpOnePiece '12% SMG Damage' 'Brandsets!K35') #(pvpTwoPiece '13% Critical Hit Damage' 'Brandsets!L35') #(pvpThreePiece '8% Critical Hit Chance' 'Brandsets!M35')) #(#(1 #(smgDamage 0.12 fraction) #(smgDamage 0.12 fraction) 'Brandsets!E35,K35') #(2 #(criticalHitDamage 0.13 fraction) #(criticalHitDamage 0.13 fraction) 'Brandsets!F35,L35') #(3 #(criticalHitChance 0.08 fraction) #(criticalHitChance 0.08 fraction) 'Brandsets!G35,M35'))) #('Urban Lookout' #(#(name 'Urban Lookout' 'Brandsets!C36') #(coreOrSlotRule 'Weapon Damage' 'Brandsets!D36') #(pveOnePiece '5% weapon handling' 'Brandsets!E36') #(pveTwoPiece '24% Marksman Rifle Damage' 'Brandsets!F36') #(pveThreePiece '45% Skill Duration' 'Brandsets!G36') #(release 'TU 25' 'Brandsets!H36') #(pvpOnePiece '10% weapon handling' 'Brandsets!K36') #(pvpTwoPiece '12% Marksman Rifle Damage' 'Brandsets!L36') #(pvpThreePiece '30% Skill Duration' 'Brandsets!M36')) #(#(1 #(weaponHandling 0.05 fraction) #(weaponHandling 0.1 fraction) 'Brandsets!E36,K36') #(2 #(marksmanRifleDamage 0.24 fraction) #(marksmanRifleDamage 0.1 fraction) 'Brandsets!F36,L36; Ubisoft TUY8S3.2 p. 2') #(3 #(skillDuration 0.45 fraction) #(skillDuration 0.3 fraction) 'Brandsets!G36,M36'))) #('Walker, Harris & Co.' #(#(name 'Walker, Harris & Co.' 'Brandsets!C37') #(coreOrSlotRule 'Weapon Damage' 'Brandsets!D37') #(pveOnePiece '6% Weapon Damage' 'Brandsets!E37') #(pveTwoPiece '5% Damage to Armor' 'Brandsets!F37') #(pveThreePiece '10% Damage to Health' 'Brandsets!G37') #(release 'TU 10' 'Brandsets!H37') #(pvpOnePiece '6% Weapon Damage' 'Brandsets!K37') #(pvpTwoPiece '5% Damage to Armor' 'Brandsets!L37') #(pvpThreePiece '10% Damage to Health' 'Brandsets!M37')) #(#(1 #(weaponDamage 0.06 fraction) #(weaponDamage 0.06 fraction) 'Brandsets!E37,K37') #(2 #(damageToArmor 0.05 fraction) #(damageToArmor 0.05 fraction) 'Brandsets!F37,L37') #(3 #(healthDamage 0.1 fraction) #(healthDamage 0.1 fraction) 'Brandsets!G37,M37'))) #('Zwiadowka Sp. z o.o.' #(#(name 'Zwiadowka Sp. z o.o.' 'Brandsets!C38') #(coreOrSlotRule 'Weapon Damage' 'Brandsets!D38') #(pveOnePiece '15% Magazine size' 'Brandsets!E38') #(pveTwoPiece '24% Rifle Damage' 'Brandsets!F38') #(pveThreePiece '30% Weapon Handling' 'Brandsets!G38') #(release 'TU 21' 'Brandsets!H38') #(pvpOnePiece '15% Magazine size' 'Brandsets!K38') #(pvpTwoPiece '24% Rifle Damage' 'Brandsets!L38') #(pvpThreePiece '30% Weapon Handling' 'Brandsets!M38')) #(#(1 #(magazineSize 0.15 fraction) #(magazineSize 0.1 fraction) 'Brandsets!E38,K38; Ubisoft TUY8S3.2 p. 2') #(2 #(rifleDamage 0.24 fraction) #(rifleDamage 0.14 fraction) 'Brandsets!F38,L38; Ubisoft TUY8S3.2 p. 2') #(3 #(weaponHandling 0.3 fraction) #(weaponHandling 0.3 fraction) 'Brandsets!G38,M38'))))
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> brandTierFrom: record [
	| tier |
	tier := CIGearFamilyTier
			pieces: record first
			modifiers: {self bonusFrom: record second}
			trigger: nil
			consumeOn: nil
			limit: 1.
	tier pvpModifiers: {self bonusFrom: record third} evidence: record fourth.
	^ tier
]

{ #category : 'workbook data' }
CIWorkbookFamilyData class >> classifiedRows [
	^ #(#('Aces & Eights' 'acesAndEights' #(#(coreOrSlotRule 'Weapon Damage' 'Gearsets!B2') #(twoPiece '30% / MMR Damage /  / 30% / Rifle damage' 'Gearsets!C2') #(threePiece '30% / Headshot Damage  / 30%  / weapon handling' 'Gearsets!D2') #(fourPiece 'Dead Man''s Hand /  / Flip a card when landing shots with a Rifle or Marksman rifle.  /  / After 5 cards are flipped, the damage of your next shot is amplified by 75%.  / More shots are enhanced the better the hand revealed.  /  / Four of a Kind: 4 shots / Full House: 3 shots / Aces and Eights: 2 shots.  /  / Flip an additional card on headshots.' 'Gearsets!E2') #(vestTalent 'No Limit /  / Increases Dead Man''s Hand damage bonus  / from 75% to 100%.' 'Gearsets!F2') #(backpackTalent 'Ace in the Sleeve /  / Amplifies 1 extra shot when revealing your hand' 'Gearsets!G2') #(multiplierNotes 'Amplifier' 'Gearsets!H2') #(acquisition 'LZ and DZ' 'Gearsets!I2') #(name 'Aces & Eights' 'Gearsets!A3'))) #('Aegis' 'aegis' #(#(coreOrSlotRule 'Armor' 'Gearsets!B4') #(twoPiece '70% / Health' 'Gearsets!C4') #(threePiece '15% / Total Armor' 'Gearsets!D4') #(fourPiece 'Stoic /  / Get +4% Damage Resistance for every enemy that is targeting you. /  / The bonus is multiplied by 1.X, where X is the number of agents in your group.' 'Gearsets!E4') #(vestTalent 'Deceit /  / Enemies targeting your Decoy also count towards the Stoic Damage Reduction bonus.' 'Gearsets!F4') #(backpackTalent 'Polyethylene Plating /  / Increase Stoic Damage Resistance bonus from 4% to 5%.' 'Gearsets!G4') #(multiplierNotes 'Utility /' 'Gearsets!H4') #(acquisition 'LZ and DZ' 'Gearsets!I4') #(name 'Aegis' 'Gearsets!A5'))) #('Breaking Point' 'breakingPoint' #(#(coreOrSlotRule 'Weapon Damage' 'Gearsets!B6') #(twoPiece '30% / Rifle Damage /  / 30% / MMR Damage' 'Gearsets!C6') #(threePiece '30% / Headshot Damage /  /  30% / Weapon Handling' 'Gearsets!D6') #(fourPiece 'On Point /  / Hitting a shot with a rifle or MMR grants 1 stack, max stack equal to magazine size.  / Reloading grants 2% handling and 4% WD per stack for 20s. No stacks gained while bonuses are active.  / Once timer runs out magazine is refilled. Reloading will stop effect.  / Reloading with stacks while inactive will remove all stacks and refill magazine' 'Gearsets!E6') #(vestTalent 'Point of no Return /  / Increase on point bonuses timer from 20s - 40s' 'Gearsets!F6') #(backpackTalent 'Point of honor  /  / Increases On Point Weapon Damage bonus from 4 to 9.' 'Gearsets!G6') #(multiplierNotes 'Additive to  / All Weapon Damage' 'Gearsets!H6') #(acquisition 'LZ and DZ' 'Gearsets!I6') #(name 'Breaking Point' 'Gearsets!A7'))) #('Cavalier' 'cavalier' #(#(coreOrSlotRule 'Armor' 'Gearsets!B8') #(twoPiece '30% / Hazard Protection' 'Gearsets!C8') #(threePiece '40% / Repair Skills' 'Gearsets!D8') #(fourPiece 'Charging /  / For each second spent out of cover during combat, Agents will get 5% reduced incoming skill damage. Max 50% /  / Charged /  / While fully charged, gain immunity to any movement speed debuff and share this with all of the agents hazard protection and the incoming skill damage with all allies for 10 seconds. /  / After Charged is consumed, Charging buff will resume if still in combat and out of cover!' 'Gearsets!E8') #(vestTalent 'Overcharging: /  / Increases Charger max incoming damage protection to 70%' 'Gearsets!F8') #(backpackTalent 'Safe Charging: /  / Charging gives 10% protection per second.' 'Gearsets!G8') #(multiplierNotes 'Utility' 'Gearsets!H8') #(acquisition 'LZ and DZ' 'Gearsets!I8') #(name 'Cavalier' 'Gearsets!A9'))) #('Concentrated Company' 'concentratedCompany' #(#(coreOrSlotRule 'Weapon Damage' 'Gearsets!B10') #(twoPiece '10% Weapon Damage' 'Gearsets!C10') #(threePiece '30% Weapon Handling' 'Gearsets!D10') #(fourPiece 'Camaraderie /  / Shooting an enemy marks them for 10 seconds. /  / When a marked enemy dies, receive one stack of 3% Weapon Damage and 3% Critical Hit Damage for each Ally or Skill that has contributed to killing that enemy. /  / Max stacks is 35. Stacks decay every 10 seconds. / Maximum amount of marks that can be placed is 4.' 'Gearsets!E10') #(vestTalent 'All for One /  / Increase the amount of marks that can be placed from 4 to 8.' 'Gearsets!F10') #(backpackTalent 'One for All /  / Increase the Weapon Damage bonus per stack from 3% to 6%.' 'Gearsets!G10') #(multiplierNotes 'Additive to  / All Weapon Damage and Critical Hit Damage' 'Gearsets!H10') #(acquisition 'LZ and DZ' 'Gearsets!I10') #(name 'Concentrated Company' 'Gearsets!A11'))) #('Core Strength' 'coreStrength' #(#(coreOrSlotRule 'Weapon Damage' 'Gearsets!B12') #(twoPiece '10% Weapon Handling' 'Gearsets!C12') #(threePiece '5% Weapon Damage /  / 5% Armor /  / 5% Skill Efficiency' 'Gearsets!D12') #(fourPiece 'Core Exercise /  / For each Core attribute, receive 40% of the other two Core Attributes'' bonuses. /  / Skill Tiers count as 15% Skill Efficiency when these attributes are applied. /  / All pieces from this Gear Set, apart from the Backpack, will feature random Core Attributes' 'Gearsets!E12') #(vestTalent 'Inner Core / Increase the percentage of the bonuses you receive from the other Cores from 40% to 75%' 'Gearsets!F12') #(backpackTalent 'Outer Core / This Talent does not provide a direct change to the Core Exercise Talent. /  / This Backpack features three Core Attributes' 'Gearsets!G12') #(multiplierNotes 'Weapon Damage' 'Gearsets!H12') #(acquisition 'LZ' 'Gearsets!I12') #(coreOrSlotRule 'Skill Tier' 'Gearsets!B13') #(name 'Core Strength' 'Gearsets!A14') #(coreOrSlotRule 'Armor' 'Gearsets!B14'))) #('Eclipse Protocol' 'eclipseProtocol' #(#(coreOrSlotRule 'Skill Tier' 'Gearsets!B15') #(twoPiece '15% / Status Effects' 'Gearsets!C15') #(threePiece '15% / Skill Haste /  / 30% / Hazard Protection' 'Gearsets!D15') #(fourPiece 'Indirect Transmission /  / On kill: / > Spread status effects of that enemy to all enemies within 10m / > Refresh 50% of status effect durations' 'Gearsets!E15') #(vestTalent 'Proliferation /  / Increases Indirect Transmission range  / from 10m to 15m /  / Increases refresh percentage from / 50% to 75%.' 'Gearsets!F15') #(backpackTalent 'Symptom Aggravator /  / Amplifies all damage you deal to  / status affected targets by 30%' 'Gearsets!G15') #(multiplierNotes 'Backpack:  / Amplifier to all sources' 'Gearsets!H15') #(acquisition 'LZ and DZ' 'Gearsets!I15') #(name 'Eclipse Protocol' 'Gearsets!A16'))) #('Ember Engine' 'emberEngine' #(#(coreOrSlotRule 'Skill Tier' 'Gearsets!B17') #(twoPiece '8% / Skill Efficiency' 'Gearsets!C17') #(threePiece '30% / Status Effects' 'Gearsets!D17') #(fourPiece 'Spontaneous Combustion /  /  /  Every Status Effect you apply has a 40% chance of also applying Burn to the enemy. /  If the Status Effect initially applied was Burn, the enemy will receive +25% Burn Damage for the duration of the Burn.' 'Gearsets!E17') #(vestTalent 'Flashpoint /  / Increase the chance of applying Burn of Spontaneous Combustion to 60% /  /' 'Gearsets!F17') #(backpackTalent 'White Hot /  / Increase the Duration of the Burn Damage debuff of Spontaneous Combustion by 50%' 'Gearsets!G17') #(name 'Ember Engine' 'Gearsets!A18'))) #('Foundry Bulwark' 'foundryBulwark' #(#(coreOrSlotRule 'Armor' 'Gearsets!B19') #(twoPiece '10% / Total Armor' 'Gearsets!C19') #(threePiece '1% / Armor Regen /  / 50% / Shield Health' 'Gearsets!D19') #(fourPiece 'Makeshift Repairs /  / Whenever you or your shield take damage, / 25% of that amount is repaired to both over 10s.' 'Gearsets!E19') #(vestTalent 'Improved Materials /  / Decreases time taken for Makeshift Repairs / from 10s to 5s.' 'Gearsets!F19') #(backpackTalent 'Process Refinery /  / Increases Makeshift Repairs from 25% over 10s / to 35% over 10s' 'Gearsets!G19') #(multiplierNotes 'Utility' 'Gearsets!H19') #(acquisition 'LZ and DZ /' 'Gearsets!I19') #(name 'Foundry Bulwark /' 'Gearsets!A20'))) #('Future Initiative' 'futureInitiative' #(#(coreOrSlotRule 'Skill Tier' 'Gearsets!B21') #(twoPiece '30% / Repair-skills' 'Gearsets!C21') #(threePiece '30% / Skill Duration /  / 15% / Skill Haste' 'Gearsets!D21') #(fourPiece 'Ground Control /  / Increases you and your allies'' total weapon and skill damage / by 15% when at full armor. /  / When you repair an ally, you and all allies within 5m of you / are also repaired for 60% of that amount.' 'Gearsets!E21') #(vestTalent 'Tactical Superiority /  / Increases Ground Control damage bonus / from 15% to 25%' 'Gearsets!F21') #(backpackTalent 'Advanced Combat Tactics /  / Increases Ground Control proximity repair / from 60% to 120%' 'Gearsets!G21') #(multiplierNotes 'Total weapon/ Skill Damage' 'Gearsets!H21') #(acquisition 'LZ and DZ /' 'Gearsets!I21') #(name 'Future Initiative  /' 'Gearsets!A22'))) #('Hard Wired' 'hardWired' #(#(coreOrSlotRule 'Skill Tier' 'Gearsets!B23') #(twoPiece '15%  / Skill Haste' 'Gearsets!C23') #(threePiece '15% / Skill Damage /  / 30% / Repair Skills' 'Gearsets!D23') #(fourPiece 'Feedback Loop /  / Whenever you use or cancel a skill,  / > your other skill''s cooldown is reduced by 30s  / > total skill repair is increased by 10% for 20s. / > total skill damage is increased by 10% for 20s. /  / Cooldown: 10s.' 'Gearsets!E23') #(vestTalent 'Positive Reinforcement /  / Increases Feedback Loop skill damage  / and repair bonus from +10% to +25%' 'Gearsets!F23') #(backpackTalent 'Short Circuit /  / Decreases Feedback Loop cooldown from 10s to 5s.' 'Gearsets!G23') #(multiplierNotes 'Total Skill Damage' 'Gearsets!H23') #(acquisition 'LZ and DZ' 'Gearsets!I23') #(name 'Hard Wired' 'Gearsets!A24'))) #('Heartbreaker' 'heartbreaker' #(#(coreOrSlotRule 'Armor' 'Gearsets!B25') #(twoPiece '15% / Assault Rifle Damage /  / 15% / LMG Damage' 'Gearsets!C25') #(threePiece '15% / Weapon Handling' 'Gearsets!D25') #(fourPiece 'Heartstopper /  / Headshots apply pulse 5s. / Weapon hits on pulsed enemies add and refreshes a stack of +1% bonus armor and +1.1% weapon damage to pulsed enemies for 5s. Max stack is 50. /  / Two stacks are lost per second.' 'Gearsets!E25') #(vestTalent 'Max BPM /  / Max stack is now 100.' 'Gearsets!F25') #(backpackTalent 'Cold /  / Stacks now supply +2% bonus armor' 'Gearsets!G25') #(multiplierNotes 'Separate Multiplier, stacks additively /  / (1 + 0.011 * n), n being number of stacks /  / n max is 50 without chest / n max is 100 with chest' 'Gearsets!H25') #(acquisition 'LZ and DZ' 'Gearsets!I25') #(name 'Heartbreaker' 'Gearsets!A26'))) #('Hotshot' 'hotshot' #(#(coreOrSlotRule 'Weapon Damage' 'Gearsets!B27') #(twoPiece '30% / Marksman Rifle Damage /  /' 'Gearsets!C27') #(threePiece '30% / Headshot Damage /  / 30% / Weapon Handling' 'Gearsets!D27') #(fourPiece 'Headache /  / First Headshot with a Marksman Rifle will increase next headshot by 80%, second consecutive headshot with a Marksman Rifle will give +10% armor (if at full armor it will give bonus armor max +50% of current armor value), third consecutive headshot will refill magazine.  /  / From the fourth headshot forward agents will get all 3 bonuses for each consecutive headshot kill. Missing a headshot will reset the cycle' 'Gearsets!E27') #(vestTalent 'Stand Tall  /  / Increases bonus Armor from 50% to 100%  /' 'Gearsets!F27') #(backpackTalent 'Lucky /  / Agents can miss a headshot before resetting the cycle' 'Gearsets!G27') #(multiplierNotes 'Amplifier' 'Gearsets!H27') #(acquisition 'LZ and DZ' 'Gearsets!I27') #(name 'Hotshot' 'Gearsets!A28'))) #('Hunter''s Fury' 'huntersFury' #(#(coreOrSlotRule 'Weapon Damage' 'Gearsets!B29') #(twoPiece '15% / Shotgun Damage /  / 15% / SMG Damage' 'Gearsets!C29') #(threePiece '20% / Armor on kill /  / 50% / Health on Kill' 'Gearsets!D29') #(fourPiece 'Apex Predator /  / Enemies within 15m receive a debuff, amplifying your weapon damage against them by +20%.  /  / Killing a debuffed enemy with your weapon disorients other enemies within 5m, and amplifies weapon damage by 5% for 10s,  / stacking up to 5 times.' 'Gearsets!E29') #(vestTalent 'Endless Hunger /  / Increases the duration of Apex Predator stacks from 10s to 30s.' 'Gearsets!F29') #(backpackTalent 'Overwhelming Force /  /  Increases the radius of disorient on Apex Predator kills from 5m to 10m.' 'Gearsets!G29') #(multiplierNotes 'Weapon damage amplifier towards enemies within 15m /  / On kill stacking buff is self multiplicative weapon damage amplifier / 1.05 ^ n / n ranges from 0 to 5' 'Gearsets!H29') #(acquisition 'LZ and DZ' 'Gearsets!I29') #(name 'Hunter''s Fury /' 'Gearsets!A30'))) #('Measured Assembly' 'measuredAssembly' #(#(coreOrSlotRule 'Skill Tier' 'Gearsets!B31') #(twoPiece '15% / Skill Haste' 'Gearsets!C31') #(threePiece '60% / Repair Skills /  / 40% / Explosive Resistance' 'Gearsets!D31') #(fourPiece 'Huddle /  / Recieve +1 Skill Tier for each ally Agent that is within the range of the hive or Smart Cover. While at Skill Tier 6, having at least one ally Agent in the range of your Hive or Smart Cover for 4s will grant Overcharge for 15s Cooldown: 40s /  / Mortars and enemy Skills that enter the range of your Hive or Smart Cover will be destroyed. cooldown 10s. The cooldown is 20% faster for each ally agent within the range of your hive or smart cover.' 'Gearsets!E31') #(vestTalent 'Hivemind /  /  Decrease the Overcharge cooldown from 40 to 25.' 'Gearsets!F31') #(backpackTalent 'Smart Cooperation /  / Decrease the cooldown for destroying Mortars and enemy skills from 10 to 1' 'Gearsets!G31') #(multiplierNotes 'Utility' 'Gearsets!H31') #(acquisition 'LZ and DZ' 'Gearsets!I31') #(name 'Measured Assembly' 'Gearsets!A32'))) #('Negotiator''s Dilemma' 'negotiatorsDilemma' #(#(coreOrSlotRule 'Weapon Damage' 'Gearsets!B33') #(twoPiece '15% / Critical Hit Chance' 'Gearsets!C33') #(threePiece '20% / Critical Hit Damage' 'Gearsets!D33') #(fourPiece 'Crowd Control /  / Critical hits mark enemies for 20s, up to 3 marks total.  /  / When you critically hit a marked enemy, all other marked enemies / take 60% of the damage dealt.  /  / Whenever a marked enemy dies, gain +10% critical hit damage, / stacking up to 10 times, or until combat ends.' 'Gearsets!E33') #(vestTalent 'Target Rich Environment /  / Increases Crowd Control mark count  / from 3 to 5.' 'Gearsets!F33') #(backpackTalent 'Critical Measures /  / Increases Crowd Control damage to  / additional marked enemies from 60% to 112%.' 'Gearsets!G33') #(multiplierNotes 'Critical Hit Damage' 'Gearsets!H33') #(acquisition 'LZ and DZ' 'Gearsets!I33') #(name 'Negotiator''s Dilemma' 'Gearsets!A34'))) #('Ongoing Directive' 'ongoingDirective' #(#(coreOrSlotRule 'Weapon Damage' 'Gearsets!B35') #(twoPiece '15% / Status Effects' 'Gearsets!C35') #(threePiece '30% / Reload Speed' 'Gearsets!D35') #(fourPiece 'Rules of Engagement /  / Shooting a status affected enemy will apply a mark. /  / Killing a marked enemy grants a full clip of Hollow-Point Ammo for your active weapon, and half a clip of the agent''s active weapon to the rest of the party. /  / Marklast for 10 Seconds. /  / Hollow-Point Ammo amplifies weapon damage by 40% and applies bleed on hit.' 'Gearsets!E35') #(vestTalent 'Parabellum Rounds /  / Increases Hollow-Point Ammo weapon damage amplification to 60% /  / Does not effect party ammo.' 'Gearsets!F35') #(backpackTalent 'Trauma Specialist /  / Increases duration of bleed status effects by 50% all bleed damage done by 100%' 'Gearsets!G35') #(multiplierNotes 'Bullet Amplifier' 'Gearsets!H35') #(acquisition 'LZ and DZ' 'Gearsets!I35') #(name 'Ongoing Directive' 'Gearsets!A36'))) #('Ortiz: Exuro' 'ortizExuro' #(#(coreOrSlotRule 'Skill Tier' 'Gearsets!B37') #(twoPiece '20% / Burn Duration /   / 15% / Skill Health' 'Gearsets!C37') #(threePiece '40% / Burn Damage' 'Gearsets!D37') #(fourPiece 'Ortiz Incinerator Turret Prototype /  / The Incinerator Turret spins 360°. You are immune to your own Incinerator Turret''s fire. The Incinerator Turret explodes when disabled.' 'Gearsets!E37') #(vestTalent 'Chain Combustion /  / Enemies set ablaze by the Ortiz Incinerator Turret Prototype ignite other enemies within 10m.' 'Gearsets!F37') #(backpackTalent 'Heatstroke /  / +40% Weapon Damage to enemies set on fire by the Ortiz Incinerator Turret Prototype. /  / +25% Ortiz Incinerator Turret Prototype Range.' 'Gearsets!G37') #(multiplierNotes 'Backpack:  / Amplifier, not WD' 'Gearsets!H37') #(acquisition 'LZ and DZ' 'Gearsets!I37') #(name 'Ortiz: Exuro' 'Gearsets!A38'))) #('Ortiz: Reficere' 'ortizReficere' #(#(coreOrSlotRule 'Skill Tier' 'Gearsets!B39') #(twoPiece '+8.0% Skill Efficiency' 'Gearsets!C39') #(threePiece '+60.0% Repair Skills' 'Gearsets!D39') #(fourPiece 'Ortiz Rapid Application Nanite Prototype /  / Healing Skills'' Duration and Range are decreased by 75%, but their Healing Efficiency is increased by 100%. /  / Healing an Ally with a Skill will provide them 30% Hazard Protection for 10s. Cooldown per ally: 10s.' 'Gearsets!E39') #(vestTalent 'Overcharged Nanites /  /  / Increase the Healing Efficiency bonus from 100% to 150%.' 'Gearsets!F39') #(backpackTalent 'Improved Dampeners /  / Decrease the Duration and Range reduction from 75% to 25%.' 'Gearsets!G39') #(multiplierNotes 'Utility' 'Gearsets!H39') #(acquisition 'LZ and DZ' 'Gearsets!I39') #(release 'TU 28' 'Gearsets!J39') #(name 'Ortiz: Reficere' 'Gearsets!A40'))) #('Refactor' 'refactor' #(#(coreOrSlotRule 'Mask / Chest / Holster' 'Gearsets!B41') #(twoPiece '15% / Status Effects' 'Gearsets!C41') #(threePiece '25% Skill Damage' 'Gearsets!D41') #(fourPiece 'Return to Sender /  / For PvE: Receive repairs of 10% of the damage dealt by your Skills. Your allies will receive repairs of 20% of the damage dealt by your Skills. /  / For PvP: Receive repairs of 5% of the damage dealt by your Skills. Your allies will receive repairs of 10% of the damage dealt by your Skills.' 'Gearsets!E41') #(vestTalent 'Increased Interest /  / For PvE: Increase the repairs received from Return to Sender from 10% to 25%, and from 20% to 35% /  / For PvP: Increase the repairs received from Return to Sender from 5% to 15%, and from 10% to 20%' 'Gearsets!F41') #(backpackTalent 'Over-engineered /  / While at full Armor, repairs received from Return to Sender will provide Bonus Armor, up to 80% of your Total Armor. Does not apply to allies.' 'Gearsets!G41') #(multiplierNotes 'Utility' 'Gearsets!H41') #(acquisition 'LZ and DZ' 'Gearsets!I41') #(name 'Refactor' 'Gearsets!A42') #(coreOrSlotRule 'Backpack / Gloves / Kneepads' 'Gearsets!B42'))) #('Rigger' 'rigger' #(#(coreOrSlotRule 'Skill Tier' 'Gearsets!B43') #(twoPiece '15% / Skill Haste' 'Gearsets!C43') #(threePiece '15% / Skill Duration' 'Gearsets!D43') #(fourPiece 'Tend and Befriend /  / Interacting with your deployed skills grants the skill 25% skill damage for 10s. This buff cannot be refreshed. /  / Interactions include: / Using / Deploying the Skill / Changing the skills target / Healing the skill /' 'Gearsets!E43') #(vestTalent 'Best Buds /  / Increase the damage buff from 25% to 50%' 'Gearsets!F43') #(backpackTalent 'Complete Uptime /  / Cancelling your skills will reset their cooldown.' 'Gearsets!G43') #(multiplierNotes 'Skill damage' 'Gearsets!H43') #(acquisition 'LZ and DZ' 'Gearsets!I43') #(name 'Rigger' 'Gearsets!A44'))) #('Striker''s Battlegear' 'strikersBattlegear' #(#(coreOrSlotRule 'Weapon Damage' 'Gearsets!B45') #(twoPiece '15% / Weapon Handling' 'Gearsets!C45') #(threePiece '15% / Rate of Fire' 'Gearsets!D45') #(fourPiece 'Striker''s Gamble /  / Weapon hits increase total weapon damage by 0.65%,  / stacking up to 100 times.  /  / 1 stacks lost per second between 0 to 50 stacks;  / 2 stacks lost per second between 51 and 100 stacks.' 'Gearsets!E45') #(vestTalent 'Press the Advantage /  / Increases max stacks for Striker’s Gamble from 100 to 200. /   / 3 stacks lost per second between 101 and 200 stacks.' 'Gearsets!F45') #(backpackTalent 'Risk Management /  / Increases total weapon damage gained per stack of Striker’s Gamble from 0.65% to 0.9%.' 'Gearsets!G45') #(multiplierNotes '"TWD" is actually Amplifier /  / Amplifier, stacks additively /  / (1 + 0.0065 * n) without backpack / (1 + 0.0090 * n) with backpack /  / n ranges from 1 to 100, or 1 to 200 with chest' 'Gearsets!H45') #(acquisition 'LZ and DZ' 'Gearsets!I45') #(name 'Striker''s Battlegear' 'Gearsets!A46'))) #('System Corruption' 'systemCorruption' #(#(coreOrSlotRule 'Mask / Gloves / Holster' 'Gearsets!B47') #(twoPiece '15% / Armor on Kill' 'Gearsets!C47') #(threePiece '40% / Disrupt Resistance /  / 40% / Pulse Resistance' 'Gearsets!D47') #(fourPiece 'Hackstep Protocol /  / Replaces armor kits with an instant, infinite-use ability. /  / > Grants 50% bonus armor for 5s / > Hides your nameplate for 5s.  / > Repairs 20% of your armor / > Increases total weapon damage by 2% per 5%  / bonus armor gained, up to 20%  /  / Ability cooldown: 20s' 'Gearsets!E47') #(vestTalent 'Compiler Optimization /  / Decreases Hackstep Protocol cooldown  / from 20s to 15s.' 'Gearsets!F47') #(backpackTalent 'Multithreaded Execution /  / Increases Hackstep Protocol bonus armor / from 50% to 100%.' 'Gearsets!G47') #(multiplierNotes 'Functions as an amp.applies to skills, melee and grenades, bullets.' 'Gearsets!H47') #(acquisition 'DZ only, Seasonal Caches' 'Gearsets!I47') #(name 'System Corruption / (Dark Zone Exclusive)' 'Gearsets!A48') #(coreOrSlotRule 'Backpack / Chest / Kneepads' 'Gearsets!B48'))) #('Tip of the Spear' 'tipOfTheSpear' #(#(coreOrSlotRule 'Weapon Damage' 'Gearsets!B49') #(twoPiece '20% / Signature Weapon Damage' 'Gearsets!C49') #(threePiece '10% / Weapon Damage' 'Gearsets!D49') #(fourPiece 'Aggressive Recon /  / Getting a Signature Weapon kill gives +15%. Signature Weapon Damage for 10s and +25% Reload Speed for the next reload of the weapon (the bonuses do not stack). /  / Automatically regenerate Signature Weapon Ammo every 60s.' 'Gearsets!E49') #(vestTalent 'Specialized Destruction /  / Increase Aggressive Recon Signature Weapon Damage bonus from 15% to 30%.  / Every 3rd Signature Weapon kill generates Signature Weapon ammo.' 'Gearsets!F49') #(backpackTalent 'Signature Moves /  / +50% Weapon Damage for 15s after fully depleting the Signature Weapon of ammo. /  / Doubles the amount of ammo generated by Aggressive Recon.' 'Gearsets!G49') #(multiplierNotes 'Total Weapon damage /  / Spec Weapon Amplifier' 'Gearsets!H49') #(acquisition 'LZ and DZ' 'Gearsets!I49') #(name 'Tip of the Spear' 'Gearsets!A50'))) #('Tipping Scales' 'tippingScales' #(#(coreOrSlotRule 'Weapon Damage' 'Gearsets!B51') #(twoPiece '30% / Mag Size' 'Gearsets!C51') #(threePiece '30% / LMG Damage' 'Gearsets!D51') #(fourPiece 'Throttle Control /  /     Shooting builds stacks to a max of 50. Each stack provides +0.5% Weapon Handling and +5% Critical Hit Damage. /  /     Lose 6 stacks per second while not shooting. No stacks are lost if an enemy is Suppressed.' 'Gearsets!E51') #(vestTalent 'Sustainability /  / Increase the maximum number of stacks from 50 to 75.' 'Gearsets!F51') #(backpackTalent 'Snowball /  / Increase the Critical Hit Damage received per stack from 5% to 8%.' 'Gearsets!G51') #(multiplierNotes 'Critical Hit Damage' 'Gearsets!H51') #(acquisition 'LZ and DZ' 'Gearsets!I51') #(name 'Tipping Scales' 'Gearsets!A52'))) #('True Patriot' 'truePatriot' #(#(coreOrSlotRule 'Armor' 'Gearsets!B53') #(twoPiece '15% / Weapon Handling' 'Gearsets!C53') #(threePiece '30% / Magazine Size' 'Gearsets!D53') #(fourPiece 'Red, White and Blue /  / Enemies you shoot receive stacking debuffs of Red/White/Blue. / Changes every 2 seconds. /  / Red: Amplifies the enemy''s damage taken by 15%.  / White: Hitting the enemy restores you and your allies'' armor by 2% / once every second / Blue: Decreases enemy damage dealt by 10%. /  / Full Flag: Enemies that die while under the effect of all three debuffs / create a 5m explosion, dealing damage equal to their total health and armor.  / Explosion strength is reduced on Named enemy deaths.' 'Gearsets!E53') #(vestTalent 'Waving the Flag /  / Increases Red, White, and Blue rotation speed  / to 1 second.' 'Gearsets!F53') #(backpackTalent 'Patriotic Boost /  / Increases Red, White, and Blue debuff strength.  /  / Red: From 15% to 30% / White: From 2% to 5% / Blue: From 10% to 20%.' 'Gearsets!G53') #(multiplierNotes 'Red: Amplifier /  /  /  /  / Full Flag: Explosion is scaled off of the True Patriot player''s HP/Armor' 'Gearsets!H53') #(acquisition 'LZ and DZ' 'Gearsets!I53') #(name 'True Patriot' 'Gearsets!A54'))) #('Umbra Initiative' 'umbraInitiative' #(#(coreOrSlotRule 'Weapon Damage' 'Gearsets!B55') #(twoPiece '15% / Critical Chance' 'Gearsets!C55') #(threePiece '30% / Reload Speed' 'Gearsets!D55') #(fourPiece 'From the Shadows Into the Light /  / From the Shadows: While out of cover and in combat, gain 10 Stacks per second up to 50. Each stack will give 0.8% Armor regen when it is consumed. Stacks consume, 10 stacks per second, only in cover. /  / Into the Light: While in cover, gain 10 Stacks per second up to 50. Each stack will give 1.2% Critical damage increase and 0.4% RPM. Buff does not apply while shooting from cover. While out of cover Agents lose 2 stacks per second at normal speed and 1 stack per second if sprinting. /' 'Gearsets!E55') #(vestTalent 'From the Shadows /  / Increases Max stacks For Into the Light from 50 to 100, stack gain from 10 to 20 and stack consumption from 10 to 20.  / (buffs the damage talent)' 'Gearsets!F55') #(backpackTalent 'Into the Light /  / Increases Max stacks From the Shadows from 50 to 100, stack gain from 10 to 20. / (buffs the armor regen talent)' 'Gearsets!G55') #(multiplierNotes 'Critical Hit Damage  / and / Rate of Fire' 'Gearsets!H55') #(acquisition 'LZ and DZ' 'Gearsets!I55') #(name 'Umbra Initiative' 'Gearsets!A56'))) #('Virtuoso' 'virtuoso' #(#(coreOrSlotRule 'Weapon Damage' 'Gearsets!B57') #(twoPiece '15% / Weapon Handling /  / 15% / Magazine Size' 'Gearsets!C57') #(threePiece '15% / Weapon Damage' 'Gearsets!D57') #(fourPiece 'Symphony /  / Kills Beyond 25 Meters: +40% Weapon Damage to Shotguns, SMGs, and Pistols; +20% Weapon Damage to Assault Rifles and LMGs; and +25% Bonus Armor for 15s. /  / Kills Within 25 Meters: +40% Weapon Damage to Marksman Rifles and Rifles; +20% Weapon Damage to Assault Rifles and LMGs; and +30% Headshot Damage for 15s. /  / Intermittently killing enemies from both ranges builds up stacks. At 4 stacks, all bonuses are multiplied by 1.5 and triggered simultaneously for 15s. No stacks gained while talent is active.' 'Gearsets!E57') #(vestTalent 'Fortissimo /  / Double the weapon dmg bonus from symphony' 'Gearsets!F57') #(backpackTalent 'Accelerando  /  / decreases the number of stacks needed to proc the symphony double buffs from 4 to 3.' 'Gearsets!G57') #(multiplierNotes 'All Weapon Damage' 'Gearsets!H57') #(acquisition 'LZ and DZ' 'Gearsets!I57') #(name 'Virtuoso' 'Gearsets!A58'))))
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerAiraldiAndTipOfTheSpearGearIn: catalog [
	| airaldi spear base chest backpack |
	airaldi := catalog gearFamilyAt: (self brandIdentifierFor: 'Airaldi Holdings').
	(catalog
		typeAt: (catalog namedGearReferenceAt: 'Pristine Example') itemDefinitionIdentifier)
		gearFamily: airaldi.
	spear := CIGearFamily
			id: 'tipOfTheSpear'
			manufacturer: 'Tip of the Spear'
			tiers: (#(#(2 #(#(signatureWeaponDamage 0.20)) nil 'Gearsets!C49') #(3 #(#(weaponDamage 0.10)) nil 'Gearsets!D49') #(4 #() nil 'Gearsets!E49:H49'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'tipOfTheSpear.aggressiveRecon'
					name: 'Aggressive Recon'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#signatureKillDamageAmplification -> 0.15.
							#signatureKillDamageSeconds -> 10.
							#signatureNextReloadSpeedBonus -> 0.25.
							#signatureAmmoRegenerationSeconds -> 60.
							#signatureAmmoGenerationMultiplier -> 1} asDictionary
					comment: 'Signature weapon kills grant damage amplification for 10 seconds and increased speed on the next reload. The bonuses do not stack. Signature ammo regenerates every 60 seconds.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'tipOfTheSpear.specializedDestruction'
					name: 'Specialized Destruction'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#signatureKillDamageAmplification -> 0.30.
							#signatureKillsPerAmmoGrant -> 3} asDictionary
					comment: 'Raises signature weapon damage amplification on kill to 30% and generates ammo every third signature weapon kill.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'tipOfTheSpear.signatureMoves'
					name: 'Signature Moves'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#totalWeaponDamageOnSignatureAmmoDepleted -> 0.50.
							#signatureAmmoDepletedBonusSeconds -> 15.
							#signatureAmmoGenerationMultiplier -> 2} asDictionary
					comment: 'Fully depleting signature ammo grants 50% total weapon damage for 15 seconds. Doubles Aggressive Recon ammo generation.').
	spear
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: spear.
	self
		registerRegularPiecesFor: airaldi
		classified: false
		core: 'gear.core.weaponDamage'
		evidence: 'Brandsets!D23, Gear Named + Exotics!H43:J43, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: spear
		classified: true
		core: 'gear.core.weaponDamage'
		evidence: 'Gearsets!B49:H49, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerAlpsAndHuntersFuryGearIn: catalog [
	| alps fury base chest backpack |
	alps := catalog
			gearFamilyAt: (self brandIdentifierFor: 'Alps Summit Armaments').
	#('Percussive Maintenance' 'Motherly Love')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: alps ].
	fury := CIGearFamily
			id: 'huntersFury'
			manufacturer: 'Hunter''s Fury'
			tiers: (#(#(2 #(#(shotgunDamage 0.15) #(smgDamage 0.15)) nil 'Gearsets!C29') #(3 #(#(armorOnKill 0.20) #(healthOnKill 0.50)) nil 'Gearsets!D29') #(4 #() nil 'Gearsets!E29:H29'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'huntersFury.apexPredator'
					name: 'Apex Predator'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#apexDebuffRadiusMetres -> 15.
							#apexDebuffWeaponAmplification -> 0.20.
							#apexKillStackAmplification -> 0.05.
							#apexKillStackCap -> 5.
							#apexKillStackDurationSeconds -> 10.
							#apexDisorientRadiusMetres -> 5} asDictionary
					comment: 'Amplifies weapon damage against enemies within 15 m. Weapon kills against affected enemies disorient nearby enemies and grant a stacking damage amplifier.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'huntersFury.endlessHunger'
					name: 'Endless Hunger'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#apexKillStackDurationSeconds -> 30} asDictionary
					comment: 'Increases Apex Predator stack duration from 10 to 30 seconds.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'huntersFury.overwhelmingForce'
					name: 'Overwhelming Force'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#apexDisorientRadiusMetres -> 10} asDictionary
					comment: 'Increases the disorient radius from 5 to 10 metres.').
	fury
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: fury.
	self
		registerRegularPiecesFor: alps
		classified: false
		core: 'gear.core.skillTier'
		evidence: 'Brandsets!D13, Gear Named + Exotics!H16:J16, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: fury
		classified: true
		core: 'gear.core.weaponDamage'
		evidence: 'Gearsets!B29:H29, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerBadgerAndUmbraGearIn: catalog [
	| badger umbra base chest backpack |
	badger := catalog gearFamilyAt: (self brandIdentifierFor: 'Badger Tuff').
	(catalog
		typeAt: (catalog namedGearReferenceAt: 'Zero F’s') itemDefinitionIdentifier)
		gearFamily: badger.
	umbra := CIGearFamily
			id: 'umbraInitiative'
			manufacturer: 'Umbra Initiative'
			tiers: (#(#(2 #(#(criticalHitChance 0.15)) nil 'Gearsets!C55') #(3 #(#(reloadSpeed 0.30)) nil 'Gearsets!D55') #(4 #() nil 'Gearsets!E55:H55'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'umbraInitiative.fromTheShadowsIntoTheLight'
					name: 'From the Shadows Into the Light'
					eligibility: #set
					parameters: {#umbraShadowsCap -> 50.
							#umbraShadowsGainPerSecond -> 10.
							#umbraShadowsConsumptionPerSecond -> 10.
							#umbraArmorRegenPerStack -> 0.008.
							#umbraLightCap -> 50.
							#umbraLightGainPerSecond -> 10.
							#umbraLightDecayPerSecond -> 2.
							#umbraLightSprintDecayPerSecond -> 1.
							#umbraCriticalHitDamagePerStack -> 0.012.
							#umbraRateOfFirePerStack -> 0.004.
							#requiredPieces -> 4} asDictionary
					comment: 'Build From the Shadows stacks out of cover in combat and spend them in cover for armor regeneration. Build Into the Light stacks in cover for critical damage and rate of fire outside cover. Movement outside cover drains the light stacks more slowly while sprinting.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'umbraInitiative.fromTheShadows'
					name: 'From the Shadows'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#umbraLightCap -> 100.
							#umbraLightGainPerSecond -> 20} asDictionary
					comment: 'Raises the Into the Light cap to 100 and gain to 20 stacks per second. Gearsets F55 also lists consumption increasing from 10 to 20 without a matching base consumption rule for Into the Light in E55.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'umbraInitiative.intoTheLight'
					name: 'Into the Light'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#umbraShadowsCap -> 100.
							#umbraShadowsGainPerSecond -> 20} asDictionary
					comment: 'Raises the From the Shadows cap to 100 and gain to 20 stacks per second.').
	umbra
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: umbra.
	self
		registerRegularPiecesFor: badger
		classified: false
		core: 'gear.core.armor'
		evidence: 'Brandsets!D3, Gear Named + Exotics!H35:J35, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: umbra
		classified: true
		core: 'gear.core.weaponDamage'
		evidence: 'Gearsets!B55:H55, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerBelstoneAndVirtuosoGearIn: catalog [
	| belstone virtuoso base chest backpack |
	belstone := catalog gearFamilyAt: (self brandIdentifierFor: 'Belstone Armory').
	#('Liquid Engineer' 'Everyday Carrier')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: belstone ].
	virtuoso := CIGearFamily
			id: 'virtuoso'
			manufacturer: 'Virtuoso'
			tiers: (#(#(2 #(#(weaponHandling 0.15) #(magazineSize 0.15)) nil 'Gearsets!C57') #(3 #(#(weaponDamage 0.15)) nil 'Gearsets!D57') #(4 #() nil 'Gearsets!E57:H57'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'virtuoso.symphony'
					name: 'Symphony'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#symphonyRangeMetres -> 25.
							#symphonyDurationSeconds -> 15.
							#symphonyRequiredStacks -> 4.
							#symphonyCombinedMultiplier -> 1.5.
							#symphonyWeaponDamageMultiplier -> 1.
							#symphonyCloseWeaponClasses -> #(rifle marksmanRifle).
							#symphonyFarWeaponClasses -> #(shotgun smg pistol).
							#symphonySharedWeaponClasses -> #(assaultRifle lmg).
							#symphonyRangeWeaponDamage -> 0.40.
							#symphonySharedWeaponDamage -> 0.20.
							#symphonyCloseHeadshotDamage -> 0.30.
							#symphonyFarBonusArmor -> 0.25} asDictionary
					comment: 'Kills grant distinct bonuses within and beyond 25 metres. Qualifying kills from both ranges build stacks while the talent is inactive. At the threshold both bonuses trigger for 15 seconds at 1.5 times their normal values.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'virtuoso.fortissimo'
					name: 'Fortissimo'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#symphonyWeaponDamageMultiplier -> 2} asDictionary
					comment: 'Doubles Symphony weapon damage bonuses.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'virtuoso.accelerando'
					name: 'Accelerando'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#symphonyRequiredStacks -> 3} asDictionary
					comment: 'Lowers the threshold for simultaneous Symphony bonuses from four stacks to three.').
	virtuoso
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: virtuoso.
	self
		registerRegularPiecesFor: belstone
		classified: false
		core: 'gear.core.armor'
		evidence: 'Brandsets!D4, Gear Named + Exotics!H7:J7,H30:J30, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: virtuoso
		classified: true
		core: 'gear.core.weaponDamage'
		evidence: 'Gearsets!B57:H57, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerBrazosAndAcesGearIn: catalog [
	| brazos aces base chest backpack |
	brazos := catalog gearFamilyAt: (self brandIdentifierFor: 'Brazos de Arcabuz').
	(catalog
		typeAt: (catalog namedGearReferenceAt: 'Hermano') itemDefinitionIdentifier)
		gearFamily: brazos.
	aces := CIGearFamily
			id: 'acesAndEights'
			manufacturer: 'Aces & Eights'
			tiers: (#(#(2 #(#(marksmanRifleDamage 0.30) #(rifleDamage 0.30)) nil 'Gearsets!C2') #(3 #(#(headshotDamage 0.30) #(weaponHandling 0.30)) nil 'Gearsets!D2') #(4 #() nil 'Gearsets!E2:H2'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'acesAndEights.deadMansHand'
					name: 'Dead Man''s Hand'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#deadMansHandWeaponClasses -> #(rifle marksmanRifle).
							#deadMansHandCardsToReveal -> 5.
							#deadMansHandCardsPerHit -> 1.
							#deadMansHandExtraCardsOnHeadshot -> 1.
							#deadMansHandAmplification -> 0.75.
							#deadMansHandDefaultShots -> 1.
							#deadMansHandFourOfAKindShots -> 4.
							#deadMansHandFullHouseShots -> 3.
							#deadMansHandAcesAndEightsShots -> 2.
							#deadMansHandExtraShots -> 0} asDictionary
					comment: 'Rifle or marksman rifle hits flip a card, with an extra card on headshots. After five cards the revealed hand sets how many upcoming shots receive the damage amplifier.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'acesAndEights.noLimit'
					name: 'No Limit'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#deadMansHandAmplification -> 1.0} asDictionary
					comment: 'Raises Dead Man''s Hand damage amplification from 75% to 100%.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'acesAndEights.aceInTheSleeve'
					name: 'Ace in the Sleeve'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#deadMansHandExtraShots -> 1} asDictionary
					comment: 'Amplifies one additional shot when a hand is revealed.').
	aces
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: aces.
	self
		registerRegularPiecesFor: brazos
		classified: false
		core: 'gear.core.armor'
		evidence: 'Brandsets!D5, Gear Named + Exotics!H8:J8, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: aces
		classified: true
		core: 'gear.core.weaponDamage'
		evidence: 'Gearsets!B2:H2, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerCeskaAndAegisGearIn: catalog [
	| ceska aegis base chest backpack |
	ceska := catalog gearFamilyAt: (self brandIdentifierFor: 'Česká Výroba s.r.o.').
	#('Devil''s Due' 'Turmoil')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: ceska ].
	aegis := CIGearFamily
			id: 'aegis'
			manufacturer: 'Aegis'
			tiers: (#(#(2 #(#(health 0.70)) nil 'Gearsets!C4') #(3 #(#(totalArmor 0.15)) nil 'Gearsets!D4') #(4 #() nil 'Gearsets!E4:H4'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'aegis.stoic'
					name: 'Stoic'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#stoicResistancePerEnemy -> 0.04.
							#stoicCountsDecoyTargets -> false} asDictionary
					comment: 'Gain 4% Damage Resistance per enemy targeting you, multiplied by 1.X where X is the number of agents in your group.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'aegis.deceit'
					name: 'Deceit'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#stoicCountsDecoyTargets -> true} asDictionary
					comment: 'Enemies targeting your Decoy also count toward Stoic.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'aegis.polyethylenePlating'
					name: 'Polyethylene Plating'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#stoicResistancePerEnemy -> 0.05} asDictionary
					comment: 'Raises Stoic Damage Resistance from 4% to 5% per enemy.').
	aegis
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: aegis.
	self
		registerRegularPiecesFor: ceska
		classified: false
		core: 'gear.core.weaponDamage'
		evidence: 'Brandsets!D25, Gear Named + Exotics!H18:J18,H63:J63, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: aegis
		classified: true
		core: 'gear.core.armor'
		evidence: 'Gearsets!B4:H4, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerChinaLightAndMeasuredAssemblyGearIn: catalog [
	| chinaLight measured base chest backpack |
	chinaLight := catalog
			gearFamilyAt: (self brandIdentifierFor: 'China Light Industries').
	(catalog
		typeAt: (catalog namedGearReferenceAt: 'Strategic Alignment') itemDefinitionIdentifier)
		gearFamily: chinaLight.
	measured := CIGearFamily
			id: 'measuredAssembly'
			manufacturer: 'Measured Assembly'
			tiers: (#(#(2 #(#(skillHaste 0.15)) nil 'Gearsets!C31') #(3 #(#(repairSkills 0.60) #(explosiveResistance 0.40)) nil 'Gearsets!D31') #(4 #() nil 'Gearsets!E31:H31'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'measuredAssembly.huddle'
					name: 'Huddle'
					eligibility: #set
					parameters: {#requiredPieces -> 4} asDictionary
					comment: 'Nearby allies in Hive or Smart Cover range grant Utility and can enable Overcharge. The Gadget can intercept mortars and hostile Gadgets.').
	base
		gadgetTalentRule: (catalog gearFamilyReferenceAt: 'Measured Assembly') gadgetTalentRule.
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'measuredAssembly.hivemind'
					name: 'Hivemind'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4} asDictionary
					comment: 'Reduces the Huddle Overcharge cooldown from 40 to 25 seconds.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'measuredAssembly.smartCooperation'
					name: 'Smart Cooperation'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4} asDictionary
					comment: 'Reduces the Huddle base interception cooldown from 10 seconds to 1 second.').
	measured
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: measured.
	self
		registerRegularPiecesFor: chinaLight
		classified: false
		core: 'gear.core.skillTier'
		evidence: 'Brandsets!D14, Gear Named + Exotics!H12:J12, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: measured
		classified: true
		core: 'gear.core.skillTier'
		evidence: 'Gearsets!B31:H31, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerDouglasAndBreakingPointGearIn: catalog [
	| douglas breakingPoint base chest backpack |
	douglas := catalog gearFamilyAt: (self brandIdentifierFor: 'Douglas & Harding').
	(catalog
		typeAt: (catalog namedGearReferenceAt: 'Punch Drunk') itemDefinitionIdentifier)
		gearFamily: douglas.
	breakingPoint := CIGearFamily
			id: 'breakingPoint'
			manufacturer: 'Breaking Point'
			tiers: (#(#(2 #(#(rifleDamage 0.30) #(marksmanRifleDamage 0.30)) nil 'Gearsets!C6') #(3 #(#(headshotDamage 0.30) #(weaponHandling 0.30)) nil 'Gearsets!D6') #(4 #() nil 'Gearsets!E6:H6'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'breakingPoint.onPoint'
					name: 'On Point'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#onPointWeaponClasses -> #(rifle marksmanRifle).
							#onPointHandlingPerStack -> 0.02.
							#onPointWeaponDamagePerStack -> 0.04.
							#onPointDurationSeconds -> 20} asDictionary
					comment: 'Eligible hits build stacks up to magazine capacity. Reloading with stacks while inactive consumes them, refills the magazine and grants weapon handling and additive weapon damage. The magazine refills on expiration. Reloading during the bonus ends it.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'breakingPoint.pointOfNoReturn'
					name: 'Point of No Return'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#onPointDurationSeconds -> 40} asDictionary
					comment: 'Extends On Point from 20 seconds to 40 seconds.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'breakingPoint.pointOfHonor'
					name: 'Point of Honor'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#onPointWeaponDamagePerStack -> 0.09} asDictionary
					comment: 'Raises On Point Weapon Damage from 4% to 9% per stack.').
	breakingPoint
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: breakingPoint.
	self
		registerRegularPiecesFor: douglas
		classified: false
		core: 'gear.core.weaponDamage'
		evidence: 'Brandsets!D26, Gear Named + Exotics!H2:J2, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: breakingPoint
		classified: true
		core: 'gear.core.weaponDamage'
		evidence: 'Gearsets!B6:H6, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerEdelweissAndStrikersBattlegearGearIn: catalog [
	| edelweiss striker source base upgrades |
	edelweiss := catalog gearFamilyAt: (self brandIdentifierFor: 'Edelweiss GPz').
	#('Momma Badger' 'Benefactor')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: edelweiss ].
	source := catalog gearFamilyAt: 'redLotusAssault'.
	striker := CIGearFamily
			id: 'strikersBattlegear'
			manufacturer: 'Striker''s Battlegear'
			tiers: source tiers.
	base := catalog
			registerTalent: (CIItemTalent
					id: 'strikersBattlegear.strikersGamble'
					name: source setTalent displayName
					eligibility: #set
					parameters: source setTalent parameters
					comment: source setTalent comment).
	upgrades := Dictionary new.
	#('Chest' 'Backpack')
		do: [ :slot | 
			| existing parameters |
			existing := source upgradeAtSlot: slot.
			parameters := existing parameters.
			parameters at: #familyId put: striker id.
			upgrades
				at: slot
				put: (catalog
						registerTalent: (CIItemTalent
								id: striker id , '.' , existing id
								name: existing displayName
								eligibility: existing eligibility
								parameters: parameters
								comment: (slot = 'Chest'
										ifTrue: [ 'Raises the Striker stack cap to 200 and decays three stacks per second above 100.' ]
										ifFalse: [ 'Raises the Striker damage amplifier to 0.9% per stack.' ]))) ].
	striker setTalent: base slotUpgrades: upgrades.
	catalog registerGearFamily: striker.
	self
		registerRegularPiecesFor: edelweiss
		classified: false
		core: 'gear.core.skillTier'
		evidence: 'Brandsets!D21, Gear Named + Exotics!H26:J26, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: striker
		classified: true
		core: 'gear.core.weaponDamage'
		evidence: 'Gearsets!B45:H45, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerElectriqueAndNegotiatorsDilemmaGearIn: catalog [
	| electrique negotiator base chest backpack |
	electrique := catalog gearFamilyAt: (self brandIdentifierFor: 'Electrique').
	#('Lavoisier' 'Henri' 'Snow Machine')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: electrique ].
	negotiator := CIGearFamily
			id: 'negotiatorsDilemma'
			manufacturer: 'Negotiator''s Dilemma'
			tiers: (#(#(2 #(#(criticalHitChance 0.15)) nil 'Gearsets!C33') #(3 #(#(criticalHitDamage 0.20)) nil 'Gearsets!D33') #(4 #() nil 'Gearsets!E33:H33'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'negotiatorsDilemma.crowdControl'
					name: 'Crowd Control'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#markDurationSeconds -> 20.
							#maxMarks -> 3.
							#damageTransferFraction -> 0.60.
							#criticalHitDamagePerMarkedDeath -> 0.10.
							#maxDeathStacks -> 10} asDictionary
					comment: 'Critical hits mark enemies. Critical hits on a marked enemy transfer damage to other marked enemies. Marked deaths build critical hit damage until combat ends.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'negotiatorsDilemma.targetRichEnvironment'
					name: 'Target Rich Environment'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#maxMarks -> 5} asDictionary
					comment: 'Increases the Crowd Control mark cap from three to five.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'negotiatorsDilemma.criticalMeasures'
					name: 'Critical Measures'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#damageTransferFraction -> 1.12} asDictionary
					comment: 'Increases damage transferred to other marked enemies from 60% to 112%.').
	negotiator
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: negotiator.
	self
		registerRegularPiecesFor: electrique
		classified: false
		core: 'gear.core.skillTier'
		evidence: 'Brandsets!D15, Gear Named + Exotics!H13:J13, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: negotiator
		classified: true
		core: 'gear.core.weaponDamage'
		evidence: 'Gearsets!B33:H33, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerEmpressAndOngoingDirectiveGearIn: catalog [
	| empress directive base chest backpack |
	empress := catalog
			gearFamilyAt: (self brandIdentifierFor: 'Empress International').
	#('Battery Pack' 'Caesar''s Guard')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: empress ].
	directive := CIGearFamily
			id: 'ongoingDirective'
			manufacturer: 'Ongoing Directive'
			tiers: (#(#(2 #(#(statusEffects 0.15)) nil 'Gearsets!C35') #(3 #(#(reloadSpeed 0.30)) nil 'Gearsets!D35') #(4 #() nil 'Gearsets!E35:H35'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'ongoingDirective.rulesOfEngagement'
					name: 'Rules of Engagement'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#markDurationSeconds -> 10.
							#wearerMagazineFraction -> 1.
							#partyMagazineFraction -> 0.50.
							#wearerAmmoDamageMultiplier -> 1.40.
							#partyAmmoDamageMultiplier -> 1.40} asDictionary
					comment: 'Shooting a status-affected enemy marks it for ten seconds. Killing a marked enemy grants the wearer a full magazine and party members half a magazine of Hollow-Point Ammo. It amplifies damage and applies Bleed.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'ongoingDirective.parabellumRounds'
					name: 'Parabellum Rounds'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#wearerAmmoDamageMultiplier -> 1.60} asDictionary
					comment: 'Raises the wearer’s Hollow-Point weapon damage amplification to 60%. Party ammunition remains at 40%.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'ongoingDirective.traumaSpecialist'
					name: 'Trauma Specialist'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#bleedDurationMultiplier -> 1.50.
							#bleedDamageMultiplier -> 2} asDictionary
					comment: 'Increases Bleed duration by 50% and Bleed damage by 100%.').
	directive
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: directive.
	self
		registerRegularPiecesFor: empress
		classified: false
		core: 'gear.core.skillTier'
		evidence: 'Brandsets!D16, Gear Named + Exotics!H19:J19, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: directive
		classified: true
		core: 'gear.core.weaponDamage'
		evidence: 'Gearsets!B35:H35, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerFenrisAndCavalierGearIn: catalog [
	| fenris cavalier base chest backpack |
	fenris := catalog gearFamilyAt: (self brandIdentifierFor: 'Fenris Group AB').
	(catalog
		typeAt: (catalog namedGearReferenceAt: 'Ferocious Calm') itemDefinitionIdentifier)
		gearFamily: fenris.
	cavalier := CIGearFamily
			id: 'cavalier'
			manufacturer: 'Cavalier'
			tiers: (#(#(2 #(#(hazardProtection 0.30)) nil 'Gearsets!C8') #(3 #(#(repairSkills 0.40)) nil 'Gearsets!D8') #(4 #() nil 'Gearsets!E8:H8'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'cavalier.charging'
					name: 'Charging'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#cavalierProtectionPointsPerSecond -> 5.
							#cavalierMaximumProtectionPoints -> 50.
							#cavalierChargedDurationSeconds -> 10} asDictionary
					comment: 'Gain incoming gadget damage protection each second out of cover during combat. At full charge, gain movement speed debuff immunity and share that immunity, hazard protection and gadget damage protection with allies for 10 seconds. After Charged is consumed, Charging can resume out of cover in combat.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'cavalier.overcharging'
					name: 'Overcharging'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#cavalierMaximumProtectionPoints -> 70} asDictionary
					comment: 'Raises the Charging protection cap from 50% to 70%.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'cavalier.safeCharging'
					name: 'Safe Charging'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#cavalierProtectionPointsPerSecond -> 10} asDictionary
					comment: 'Raises protection gained each second from 5% to 10%.').
	cavalier
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: cavalier.
	self
		registerRegularPiecesFor: fenris
		classified: false
		core: 'gear.core.weaponDamage'
		evidence: 'Brandsets!D27, Gear Named + Exotics!H36:J36, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: cavalier
		classified: true
		core: 'gear.core.armor'
		evidence: 'Gearsets!B8:H8, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerGilaAndEclipseGearIn: catalog [
	| gila eclipse source upgrades talent |
	gila := catalog gearFamilyAt: (self brandIdentifierFor: 'Gila Guard').
	#('Nightwatcher' 'Chill Out' 'Pointman')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: gila ].
	source := catalog gearFamilyAt: 'jupiterTechnologies'.
	eclipse := CIGearFamily
			id: 'eclipseProtocol'
			manufacturer: 'Eclipse Protocol'
			tiers: source tiers.
	talent := catalog
			registerTalent: (CIItemTalent
					id: 'eclipseProtocol.indirectTransmission'
					name: source setTalent displayName
					eligibility: #set
					parameters: source setTalent parameters
					comment: source setTalent comment).
	upgrades := Dictionary new.
	#('Chest' 'Backpack')
		do: [ :slot | 
			| upgrade parameters |
			upgrade := source upgradeAtSlot: slot.
			parameters := upgrade parameters.
			parameters at: #familyId put: eclipse id.
			upgrades
				at: slot
				put: (catalog
						registerTalent: (CIItemTalent
								id: 'eclipseProtocol.' , upgrade id
								name: upgrade displayName
								eligibility: upgrade eligibility
								parameters: parameters
								comment: (slot = 'Chest'
										ifTrue: [ 'Extends Eclipse Protocol status spread to 15 m and refreshes 75% of status duration.' ]
										ifFalse: [ 'Amplifies all damage against status-affected targets by 30% with the four-piece set active.' ]))) ].
	eclipse setTalent: talent slotUpgrades: upgrades.
	catalog registerGearFamily: eclipse.
	self
		registerRegularPiecesFor: gila
		classified: false
		core: 'gear.core.armor'
		evidence: 'Brandsets!D6, Gear Named + Exotics!H3:J3, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: eclipse
		classified: true
		core: 'gear.core.skillTier'
		evidence: 'Gearsets!B15:G15, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerGolanAndEmberGearIn: catalog [
	| golan ember base chest backpack |
	golan := catalog gearFamilyAt: (self brandIdentifierFor: 'Golan Gear Ltd').
	#('Anarchist''s Cookbook' 'Hunter-Killer')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: golan ].
	ember := CIGearFamily
			id: 'emberEngine'
			manufacturer: 'Ember Engine'
			tiers: (#(#(2 #(#(skillEfficiency 0.08)) nil 'Gearsets!C17') #(3 #(#(statusEffects 0.30)) nil 'Gearsets!D17') #(4 #() nil 'Gearsets!E17:G17'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'emberEngine.spontaneousCombustion'
					name: 'Spontaneous Combustion'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#burnApplicationChance -> 0.40.
							#burnDamageBonus -> 0.25.
							#burnDebuffDurationMultiplier -> 1} asDictionary
					comment: 'Applying a status effect has a 40% chance to apply Burn. If the applied effect was Burn, the target takes 25% extra Burn damage for its duration.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'emberEngine.flashpoint'
					name: 'Flashpoint'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#burnApplicationChance -> 0.60} asDictionary
					comment: 'Increases the chance to apply Burn to 60%.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'emberEngine.whiteHot'
					name: 'White Hot'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#burnDebuffDurationMultiplier -> 1.50} asDictionary
					comment: 'Increases the duration of the Burn Damage debuff by 50%.').
	ember
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: ember.
	self
		registerRegularPiecesFor: golan
		classified: false
		core: 'gear.core.armor'
		evidence: 'Brandsets!D7, Gear Named + Exotics!H11:J11, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: ember
		classified: true
		core: 'gear.core.skillTier'
		evidence: 'Gearsets!B17:G17, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerGrupoAndConcentratedCompanyGearIn: catalog [
	| grupo company base chest backpack |
	grupo := catalog gearFamilyAt: (self brandIdentifierFor: 'Grupo Sombra S.A.').
	#('Festive Delivery' 'Door-Kicker’s Knock')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: grupo ].
	company := CIGearFamily
			id: 'concentratedCompany'
			manufacturer: 'Concentrated Company'
			tiers: (#(#(2 #(#(weaponDamage 0.10)) nil 'Gearsets!C10') #(3 #(#(weaponHandling 0.30)) nil 'Gearsets!D10') #(4 #() nil 'Gearsets!E10:H10'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'concentratedCompany.camaraderie'
					name: 'Camaraderie'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#camaraderieMarkDurationSeconds -> 10.
							#camaraderieMarkCap -> 4.
							#camaraderieStackCap -> 35.
							#camaraderieStackDecayIntervalSeconds -> 10.
							#camaraderieWeaponDamagePerStack -> 0.03.
							#camaraderieCriticalHitDamagePerStack -> 0.03} asDictionary
					comment: 'Shooting marks enemies for 10 seconds. On a marked death, gain one stack per contributing ally or gadget. Stacks are capped at 35 and decay every 10 seconds. Each stack adds weapon and critical hit damage.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'concentratedCompany.allForOne'
					name: 'All for One'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#camaraderieMarkCap -> 8} asDictionary
					comment: 'Raises the Camaraderie mark limit from four to eight.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'concentratedCompany.oneForAll'
					name: 'One for All'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#camaraderieWeaponDamagePerStack -> 0.06} asDictionary
					comment: 'Raises Camaraderie Weapon Damage from 3% to 6% per stack.').
	company
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: company.
	self
		registerRegularPiecesFor: grupo
		classified: false
		core: 'gear.core.weaponDamage'
		evidence: 'Brandsets!D28, Gear Named + Exotics!H27:J27,H37:J37, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: company
		classified: true
		core: 'gear.core.weaponDamage'
		evidence: 'Gearsets!B10:H10, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerHabsburgAndFoundryGearIn: catalog [
	| habsburg foundry base chest backpack |
	habsburg := catalog gearFamilyAt: (self brandIdentifierFor: 'Habsburg Guard').
	#('The Courier' 'Cherished')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: habsburg ].
	foundry := CIGearFamily
			id: 'foundryBulwark'
			manufacturer: 'Foundry Bulwark'
			tiers: (#(#(2 #(#(totalArmor 0.10)) nil 'Gearsets!C19') #(3 #(#(armorRegeneration 0.01) #(shieldHealth 0.50)) nil 'Gearsets!D19') #(4 #() nil 'Gearsets!E19:G19'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'foundryBulwark.makeshiftRepairs'
					name: 'Makeshift Repairs'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#damageRepairFraction -> 0.25.
							#damageRepairSeconds -> 10} asDictionary
					comment: 'Repairs the wearer and shield for 25% of damage taken by either over 10 seconds.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'foundryBulwark.improvedMaterials'
					name: 'Improved Materials'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#damageRepairSeconds -> 5} asDictionary
					comment: 'Reduces Makeshift Repairs time from 10 to 5 seconds.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'foundryBulwark.processRefinery'
					name: 'Process Refinery'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#damageRepairFraction -> 0.35} asDictionary
					comment: 'Raises Makeshift Repairs from 25% to 35% of damage taken.').
	foundry
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: foundry.
	self
		registerRegularPiecesFor: habsburg
		classified: false
		core: 'gear.core.armor'
		evidence: 'Brandsets!D8, Gear Named + Exotics!H9:J9, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: foundry
		classified: true
		core: 'gear.core.armor'
		evidence: 'Gearsets!B19:G19, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerHanaUAndOrtizExuroGearIn: catalog [
	| hana ortiz base chest backpack |
	hana := catalog gearFamilyAt: (self brandIdentifierFor: 'Hana-U Corporation').
	(catalog
		typeAt: (catalog namedGearReferenceAt: 'Force Multiplier') itemDefinitionIdentifier)
		gearFamily: hana.
	ortiz := CIGearFamily
			id: 'ortizExuro'
			manufacturer: 'Ortiz: Exuro'
			tiers: (#(#(2 #(#(burnDuration 0.20) #(skillHealth 0.15)) nil 'Gearsets!C37') #(3 #(#(burnDamage 0.40)) nil 'Gearsets!D37') #(4 #() nil 'Gearsets!E37:H37'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'ortizExuro.turretPrototype'
					name: 'Ortiz Incinerator Turret Prototype'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#rotationDegrees -> 360.
							#wearerImmuneToOwnTurretFire -> true.
							#explodesWhenDisabled -> true} asDictionary
					comment: 'The Incinerator Turret rotates 360 degrees. The wearer is immune to its fire and the turret explodes when disabled.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'ortizExuro.chainCombustion'
					name: 'Chain Combustion'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#chainIgnitionRadiusMetres -> 10} asDictionary
					comment: 'Enemies ignited by the prototype ignite other enemies within 10 m.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'ortizExuro.heatstroke'
					name: 'Heatstroke'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#prototypeTurretRangeIncrease -> 0.25.
							#weaponDamageAmplificationAgainstPrototypeBurn -> 0.40} asDictionary
					comment: 'Increases prototype range by 25% and amplifies weapon damage by 40% against enemies ignited by the prototype.').
	ortiz
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: ortiz.
	self
		registerRegularPiecesFor: hana
		classified: false
		core: 'gear.core.skillTier'
		evidence: 'Brandsets!D17, Gear Named + Exotics!H21:J21, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: ortiz
		classified: true
		core: 'gear.core.skillTier'
		evidence: 'Gearsets!B37:H37, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerImminenceAndCoreStrengthGearIn: catalog [
	| imminence strength base chest backpack cores |
	imminence := catalog
			gearFamilyAt: (self brandIdentifierFor: 'Imminence Armaments').
	#('Cap''n' 'Cloak')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: imminence ].
	strength := CIGearFamily
			id: 'coreStrength'
			manufacturer: 'Core Strength'
			tiers: (#(#(2 #(#(weaponHandling 0.10)) nil 'Gearsets!C12') #(3 #(#(weaponDamage 0.05) #(totalArmor 0.05) #(skillEfficiency 0.05)) nil 'Gearsets!D12') #(4 #() nil 'Gearsets!E12:H12'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'coreStrength.coreExercise'
					name: 'Core Exercise'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#coreExerciseTransferFraction -> 0.40.
							#coreExerciseEfficiencyPerUtilityTier -> 0.15} asDictionary
					comment: 'Each core grants 40% of the other two core bonuses. Utility tiers count as 15% Gadget Efficiency per tier for the transfer.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'coreStrength.innerCore'
					name: 'Inner Core'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#coreExerciseTransferFraction -> 0.75} asDictionary
					comment: 'Raises Core Exercise transfers from 40% to 75%.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'coreStrength.outerCore'
					name: 'Outer Core'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4} asDictionary
					comment: 'The backpack has three cores. Outer Core does not directly modify Core Exercise.').
	strength
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: strength.
	self
		registerRegularPiecesFor: imminence
		classified: false
		core: 'gear.core.weaponDamage'
		evidence: 'Brandsets!D29, Gear Named + Exotics!H24:J24,H66:J66, Attribute Info!A66'
		in: catalog.
	cores := #('gear.core.weaponDamage' 'gear.core.armor' 'gear.core.skillTier')
			collect: [ :id | catalog attributeCatalogue definitionAt: id ].
	self
		registerRegularPiecesFor: strength
		classified: true
		coreSlots: [ :slot | 
			slot = 'Backpack'
				ifTrue: [ #('core' 'armorCore' 'utilityCore')
						with: cores
						collect: [ :id :definition | self regularCoreSlot: id definition: definition ] ]
				ifFalse: [ {CIGearAttributeSlot
							id: 'core'
							role: #core
							choices: cores
							fixed: nil
							minimum: nil
							maximum: nil} ] ]
		evidence: 'Gearsets!B12:H12, B13:B14, Attribute Info!E23:E25,A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerIn: catalog [
	self brandRows
		do: [ :record | 
			| identifier |
			identifier := self brandIdentifierFor: record first.
			catalog
				registerGearFamilyReference: (CIGearFamilyWorkbookReference
						name: record first
						kind: #brand
						fields: record second
						runtimeFamily: identifier).
			catalog
				registerGearFamily: (CIGearFamily
						id: identifier
						manufacturer: record first
						tiers: (record third collect: [ :tier | self brandTierFrom: tier ])) ].
	self classifiedRows
		do: [ :record | 
			catalog
				registerGearFamilyReference: (CIGearFamilyWorkbookReference
						name: record first
						kind: #gearSet
						fields: record third
						runtimeFamily: record second) ].
	(catalog gearFamilyReferenceAt: 'Measured Assembly')
		gadgetTalentRule: CIHuddleRule new.
	(catalog gearFamilyReferenceAt: 'Hard Wired')
		gadgetTalentRule: CIHardWiredFeedbackLoopRule new.
	(catalog gearFamilyReferenceAt: 'Rigger')
		gadgetTalentRule: CIRiggerGadgetRule new
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerLegatusGearIn: catalog [
	| legatus |
	legatus := catalog gearFamilyAt: (self brandIdentifierFor: 'Legatus S.p.A').
	#('Visionario' 'Vigil')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: legatus ].
	self
		registerRegularPiecesFor: legatus
		classified: false
		core: 'gear.core.weaponDamage'
		evidence: 'Brandsets!D30, Gear Named + Exotics!H5:J5,H17:J17, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerLengmoAndFutureInitiativeGearIn: catalog [
	| lengmo future base chest backpack |
	lengmo := catalog gearFamilyAt: (self brandIdentifierFor: 'Lengmo').
	#('Backbone' 'Carpenter')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: lengmo ].
	future := CIGearFamily
			id: 'futureInitiative'
			manufacturer: 'Future Initiative'
			tiers: (#(#(2 #(#(repairSkills 0.30)) nil 'Gearsets!C21') #(3 #(#(skillDuration 0.30) #(skillHaste 0.15)) nil 'Gearsets!D21') #(4 #() nil 'Gearsets!E21:G21'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'futureInitiative.groundControl'
					name: 'Ground Control'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#fullArmorDamageBonus -> 0.15.
							#proximityRepairFraction -> 0.60.
							#proximityRepairRadiusMetres -> 5} asDictionary
					comment: 'At full Armor, the wearer and allies gain 15% total weapon and Gadget damage. Repairing an ally also repairs the wearer and allies within 5 m for 60% of that amount.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'futureInitiative.tacticalSuperiority'
					name: 'Tactical Superiority'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#fullArmorDamageBonus -> 0.25} asDictionary
					comment: 'Raises the Ground Control damage bonus to 25%.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'futureInitiative.advancedCombatTactics'
					name: 'Advanced Combat Tactics'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#proximityRepairFraction -> 1.20} asDictionary
					comment: 'Raises the Ground Control proximity repair to 120%.').
	future
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: future.
	self
		registerRegularPiecesFor: lengmo
		classified: false
		core: 'gear.core.armor'
		evidence: 'Brandsets!D9, Gear Named + Exotics!H10:J10, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: future
		classified: true
		core: 'gear.core.skillTier'
		evidence: 'Gearsets!B21:G21, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerMurakamiAndOrtizReficereGearIn: catalog [
	| murakami reficere base chest backpack |
	murakami := catalog
			gearFamilyAt: (self brandIdentifierFor: 'Murakami Industries').
	(catalog
		typeAt: (catalog namedGearReferenceAt: 'Emperor’s Guard') itemDefinitionIdentifier)
		gearFamily: murakami.
	reficere := CIGearFamily
			id: 'ortizReficere'
			manufacturer: 'Ortiz: Reficere'
			tiers: (#(#(2 #(#(skillEfficiency 0.08)) nil 'Gearsets!C39') #(3 #(#(repairSkills 0.60)) nil 'Gearsets!D39') #(4 #() nil 'Gearsets!E39:H39'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'ortizReficere.nanitePrototype'
					name: 'Ortiz Rapid Application Nanite Prototype'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#healingGadgetDurationAndRangeReduction -> 0.75.
							#healingEfficiencyIncrease -> 1.0.
							#allyHazardProtectionBonus -> 0.30.
							#allyProtectionDurationSeconds -> 10.
							#allyProtectionCooldownSeconds -> 10} asDictionary
					comment: 'Healing Gadgets trade duration and range for healing efficiency. Gadget healing grants the ally Hazard Protection for 10 seconds with an independent cooldown per ally.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'ortizReficere.overchargedNanites'
					name: 'Overcharged Nanites'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#healingEfficiencyIncrease -> 1.50} asDictionary
					comment: 'Increases the healing efficiency bonus from 100% to 150%.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'ortizReficere.improvedDampeners'
					name: 'Improved Dampeners'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#healingGadgetDurationAndRangeReduction -> 0.25} asDictionary
					comment: 'Reduces the healing Gadget duration and range penalty from 75% to 25%.').
	reficere
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: reficere.
	self
		registerRegularPiecesFor: murakami
		classified: false
		core: 'gear.core.skillTier'
		evidence: 'Brandsets!D18, Gear Named + Exotics!H64:J64, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: reficere
		classified: true
		core: 'gear.core.skillTier'
		evidence: 'Gearsets!B39:H39, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerOverlordGearIn: catalog [
	| overlord |
	overlord := catalog
			gearFamilyAt: (self brandIdentifierFor: 'Overlord Armaments').
	(catalog
		typeAt: (catalog namedGearReferenceAt: 'Fox’s Prayer') itemDefinitionIdentifier)
		gearFamily: overlord.
	self
		registerRegularPiecesFor: overlord
		classified: false
		core: 'gear.core.weaponDamage'
		evidence: 'Brandsets!D31, Gear Named + Exotics!H61:J61, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerPalisadeAndHardWiredGearIn: catalog [
	| palisade hardWired base chest backpack |
	palisade := catalog
			gearFamilyAt: (self brandIdentifierFor: 'Palisade Steelworks').
	#('Proxy' 'Combustor')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: palisade ].
	hardWired := CIGearFamily
			id: 'hardWired'
			manufacturer: 'Hard Wired'
			tiers: (#(#(2 #(#(skillHaste 0.15)) nil 'Gearsets!C23') #(3 #(#(skillDamage 0.15) #(repairSkills 0.30)) nil 'Gearsets!D23') #(4 #() nil 'Gearsets!E23:G23'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'hardWired.feedbackLoop'
					name: 'Feedback Loop'
					eligibility: #set
					parameters: {#requiredPieces -> 4} asDictionary
					comment: 'Using or canceling a Gadget reduces the other Gadget’s cooldown by 30 seconds and grants 10% total Gadget damage and repair for 20 seconds. Cooldown is 10 seconds.').
	base
		gadgetTalentRule: (catalog gearFamilyReferenceAt: 'Hard Wired') gadgetTalentRule.
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'hardWired.positiveReinforcement'
					name: 'Positive Reinforcement'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4} asDictionary
					comment: 'Raises the Feedback Loop total Gadget damage and repair bonuses to 25%.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'hardWired.shortCircuit'
					name: 'Short Circuit'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4} asDictionary
					comment: 'Reduces the Feedback Loop cooldown to 5 seconds.').
	hardWired
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: hardWired.
	self
		registerRegularPiecesFor: palisade
		classified: false
		core: 'gear.core.armor'
		evidence: 'Brandsets!D10, Gear Named + Exotics!H22:J22, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: hardWired
		classified: true
		core: 'gear.core.skillTier'
		evidence: 'Gearsets!B23:G23, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerPetrovGearIn: catalog [
	| petrov |
	petrov := catalog
			gearFamilyAt: (self brandIdentifierFor: 'Petrov Defense Group').
	#('Vedmedytsya Vest' 'Contractor’s Gloves')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: petrov ].
	self
		registerRegularPiecesFor: petrov
		classified: false
		core: 'gear.core.weaponDamage'
		evidence: 'Brandsets!D32, Gear Named + Exotics!H33:J33,H51:J51, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerProvidenceGearIn: catalog [
	| providence |
	providence := catalog
			gearFamilyAt: (self brandIdentifierFor: 'Providence Defense').
	#('The Gift' 'The Sacrifice')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: providence ].
	self
		registerRegularPiecesFor: providence
		classified: false
		core: 'gear.core.weaponDamage'
		evidence: 'Brandsets!D33, Gear Named + Exotics!H15:J15,H34:J34, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerRegularPiecesFor: family classified: classified core: coreBySlot evidence: evidence in: catalog [
	^ self
		registerRegularPiecesFor: family
		classified: classified
		coreSlots: [ :slot | 
			| coreId |
			coreId := coreBySlot isString
					ifTrue: [ coreBySlot ]
					ifFalse: [ coreBySlot at: slot ].
			{self
					regularCoreSlot: 'core'
					definition: (catalog attributeCatalogue definitionAt: coreId)} ]
		evidence: evidence
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerRegularPiecesFor: family classified: classified coreSlots: coreSlotsFor evidence: evidence in: catalog [
	| attributes minorChoices prefix familyToken |
	attributes := catalog attributeCatalogue.
	minorChoices := attributes definitionsIn: #gearMinor.
	familyToken := family manufacturer
			select: [ :character | character isAlphaNumeric ].
	prefix := (classified ifTrue: [ 'gear.classified.' ] ifFalse: [ 'gear.' ])
			, familyToken.
	CIThatGameLaunchCatalog gearSlots
		do: [ :slotSpec | 
			| slot itemName identifier minors sockets layout definition talentIds |
			slot := slotSpec first.
			itemName := familyToken
					, (slot = 'KneePads' ifTrue: [ 'Kneepads' ] ifFalse: [ slot ]).
			identifier := prefix , '.' , slot asLowercase , '.' , itemName.
			minors := (classified
					ifTrue: [ #('minor1') ]
					ifFalse: [ #('minor1' 'minor2') ])
					collect: [ :id | 
						CIGearAttributeSlot
							id: id
							role: #minor
							choices: minorChoices
							fixed: nil
							minimum: nil
							maximum: nil ].
			sockets := (#('Mask' 'Chest' 'Backpack') includes: slot)
					ifTrue: [ {CIItemSocket id: 'gearMod1' interface: #gearMod} ]
					ifFalse: [ #() ].
			layout := CIGearGenerationLayout
					slots: (coreSlotsFor value: slot) , minors
					modSockets: sockets
					evidence: evidence.
			definition := CIWorkbookFamilyGearType
					id: identifier
					name: family manufacturer , ' ' , slotSpec second
					slot: slot
					layout: layout
					sockets: #()
					information: Dictionary new.
			definition gearFamily: family.
			talentIds := classified
					ifTrue: [ #() ]
					ifFalse: [ slot = 'Chest'
							ifTrue: [ #('obliterate' 'unbreakable' 'overwatch' 'skilled' 'tamperProof' 'tagTeam' 'glassCannon' 'spotter' 'braced' 'explosiveDelivery' 'kineticMomentum' 'gunslinger' 'focus' 'spark' 'intimidate' 'headhunter' 'empathicResolve' 'vanguard' 'protectedReload' 'entrench' 'efficient' 'madBomber' 'trauma' 'reassigned') ]
							ifFalse: [ slot = 'Backpack'
									ifTrue: [ #('composure' 'combinedArms' 'creepingDeath' 'calculated' 'overclock' 'techSupport' 'energize' 'shockAndAwe' 'vigilance' 'versatile' 'unstoppableForce' 'companion' 'concussion' 'wicked' 'opportunistic' 'clutch' 'safeguard' 'bloodsucker' 'leadership' 'protector' 'adrenalineRush' 'galvanize') ]
									ifFalse: [ #() ] ] ].
			definition
				eligibleTalents: (talentIds collect: [ :id | catalog talentAt: id ]).
			catalog register: definition.
			catalog talentPool: talentIds for: identifier.
			sockets
				do: [ :socket | catalog modCatalogue registerSocket: socket forItem: identifier ] ]
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerRichterKaiserAndRefactorGearIn: catalog [
	| richter refactor base chest backpack cores |
	richter := catalog
			gearFamilyAt: (self brandIdentifierFor: 'Richter & Kaiser GmbH').
	refactor := CIGearFamily
			id: 'refactor'
			manufacturer: 'Refactor'
			tiers: (#(#(2 #(#(statusEffects 0.15)) nil 'Gearsets!C41') #(3 #(#(skillDamage 0.25)) nil 'Gearsets!D41') #(4 #() nil 'Gearsets!E41:H41'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'refactor.returnToSender'
					name: 'Return to Sender'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#pveWearerRepairFraction -> 0.10.
							#pveAllyRepairFraction -> 0.20.
							#pvpWearerRepairFraction -> 0.05.
							#pvpAllyRepairFraction -> 0.10} asDictionary
					comment: 'Gadget damage repairs the wearer and allies at the documented PvE or PvP rates.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'refactor.increasedInterest'
					name: 'Increased Interest'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#pveWearerRepairFraction -> 0.25.
							#pveAllyRepairFraction -> 0.35.
							#pvpWearerRepairFraction -> 0.15.
							#pvpAllyRepairFraction -> 0.20} asDictionary
					comment: 'Increases the Return to Sender repair fractions for the wearer and allies in PvE and PvP.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'refactor.overEngineered'
					name: 'Over-engineered'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#maximumWearerBonusArmorFraction -> 0.80} asDictionary
					comment: 'At full Armor, Return to Sender grants the wearer bonus armor up to 80% of Total Armor.').
	refactor
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: refactor.
	cores := {'Mask' -> 'gear.core.skillTier'.
			'Chest' -> 'gear.core.skillTier'.
			'Backpack' -> 'gear.core.armor'.
			'Gloves' -> 'gear.core.armor'.
			'KneePads' -> 'gear.core.armor'} asDictionary.
	self
		registerRegularPiecesFor: richter
		classified: false
		core: 'gear.core.skillTier'
		evidence: 'Brandsets!D19, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: refactor
		classified: true
		core: cores
		evidence: 'Gearsets!B41:B42, Gearsets!C41:H41, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerRoyalWorksGearIn: catalog [
	| royalWorks |
	royalWorks := catalog gearFamilyAt: (self brandIdentifierFor: 'Royal Works').
	#('Bulldog' 'Robin')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: royalWorks ].
	self
		registerRegularPiecesFor: royalWorks
		classified: false
		core: 'gear.core.weaponDamage'
		evidence: 'Brandsets!D34, Gear Named + Exotics!H25:J25,H47:J47, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerShinyMonkeyAndRiggerGearIn: catalog [
	| shinyMonkey rigger base chest backpack |
	shinyMonkey := catalog gearFamilyAt: (self brandIdentifierFor: 'Shiny Monkey').
	#('Axel' 'Grease')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: shinyMonkey ].
	rigger := CIGearFamily
			id: 'rigger'
			manufacturer: 'Rigger'
			tiers: (#(#(2 #(#(skillHaste 0.15)) nil 'Gearsets!C43') #(3 #(#(skillDuration 0.15)) nil 'Gearsets!D43') #(4 #() nil 'Gearsets!E43:H43'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'rigger.tendAndBefriend'
					name: 'Tend and Befriend'
					eligibility: #set
					parameters: {#requiredPieces -> 4} asDictionary
					comment: 'Using, deploying, retargeting, or healing the Gadget gives it 25% damage for ten seconds. An active buff cannot refresh.').
	base
		gadgetTalentRule: (catalog gearFamilyReferenceAt: 'Rigger') gadgetTalentRule.
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'rigger.bestBuds'
					name: 'Best Buds'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4} asDictionary
					comment: 'Raises the Tend and Befriend Gadget damage bonus to 50%.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'rigger.completeUptime'
					name: 'Complete Uptime'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4} asDictionary
					comment: 'Canceling a Gadget resets its cooldown.').
	rigger
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: rigger.
	self
		registerRegularPiecesFor: shinyMonkey
		classified: false
		core: 'gear.core.skillTier'
		evidence: 'Brandsets!D20, Gear Named + Exotics!H23:J23, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: rigger
		classified: true
		core: 'gear.core.skillTier'
		evidence: 'Gearsets!B43:H43, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerSokolovGearIn: catalog [
	| sokolov |
	sokolov := catalog gearFamilyAt: (self brandIdentifierFor: 'Sokolov Concern').
	(catalog
		typeAt: (catalog namedGearReferenceAt: 'Firm Handshake') itemDefinitionIdentifier)
		gearFamily: sokolov.
	self
		registerRegularPiecesFor: sokolov
		classified: false
		core: 'gear.core.weaponDamage'
		evidence: 'Brandsets!D35, Gear Named + Exotics!H54:J54, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerTacticalAndTippingScalesGearIn: catalog [
	| tactical scales base chest backpack |
	tactical := catalog gearFamilyAt: (self brandIdentifierFor: '5.11 Tactical').
	(catalog
		typeAt: (catalog namedGearReferenceAt: 'Deathgrips') itemDefinitionIdentifier)
		gearFamily: tactical.
	scales := CIGearFamily
			id: 'tippingScales'
			manufacturer: 'Tipping Scales'
			tiers: (#(#(2 #(#(magazineSize 0.30)) nil 'Gearsets!C51') #(3 #(#(lmgDamage 0.30)) nil 'Gearsets!D51') #(4 #() nil 'Gearsets!E51:H51'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'tippingScales.throttleControl'
					name: 'Throttle Control'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#throttleStackCap -> 50.
							#throttleWeaponHandlingPerStack -> 0.005.
							#throttleCriticalHitDamagePerStack -> 0.05.
							#throttleStackLossPerIdleSecond -> 6} asDictionary
					comment: 'Shooting builds stacks that increase Weapon Handling and Critical Hit Damage. Lose six stacks per second while idle unless an enemy is suppressed.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'tippingScales.sustainability'
					name: 'Sustainability'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#throttleStackCap -> 75} asDictionary
					comment: 'Increases the Throttle Control stack cap from 50 to 75.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'tippingScales.snowball'
					name: 'Snowball'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#throttleCriticalHitDamagePerStack -> 0.08} asDictionary
					comment: 'Increases Throttle Control Critical Hit Damage per stack from 5% to 8%.').
	scales
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: scales.
	self
		registerRegularPiecesFor: tactical
		classified: false
		core: 'gear.core.armor'
		evidence: 'Brandsets!D2, Gear Named + Exotics!H50:J50, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: scales
		classified: true
		core: 'gear.core.weaponDamage'
		evidence: 'Gearsets!B51:H51, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerUnitAlloysAndTruePatriotGearIn: catalog [
	| alloys patriot base chest backpack |
	alloys := catalog gearFamilyAt: (self brandIdentifierFor: 'Unit Alloys').
	(catalog
		typeAt: (catalog namedGearReferenceAt: 'Equalizer') itemDefinitionIdentifier)
		gearFamily: alloys.
	patriot := CIGearFamily
			id: 'truePatriot'
			manufacturer: 'True Patriot'
			tiers: (#(#(2 #(#(weaponHandling 0.15)) nil 'Gearsets!C53') #(3 #(#(magazineSize 0.30)) nil 'Gearsets!D53') #(4 #() nil 'Gearsets!E53:H53'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'truePatriot.redWhiteAndBlue'
					name: 'Red, White and Blue'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#flagRotationSeconds -> 2.
							#flagRedDamageTakenAmplification -> 0.15.
							#flagWhiteArmorRepair -> 0.02.
							#flagWhiteRepairIntervalSeconds -> 1.
							#flagBlueDamageDealtReduction -> 0.10.
							#fullFlagRadiusMetres -> 5.
							#fullFlagWeakerAgainstNamedDeaths -> true} asDictionary
					comment: 'Shots apply stacking Red, White, and Blue debuffs. Death with all three triggers a five-metre explosion.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'truePatriot.wavingTheFlag'
					name: 'Waving the Flag'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#flagRotationSeconds -> 1} asDictionary
					comment: 'Speeds up the flag rotation to one second.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'truePatriot.patrioticBoost'
					name: 'Patriotic Boost'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#flagRedDamageTakenAmplification -> 0.30.
							#flagWhiteArmorRepair -> 0.05.
							#flagBlueDamageDealtReduction -> 0.20} asDictionary
					comment: 'Raises Red amplification to 30%, White repair to 5%, and Blue damage reduction to 20%.').
	patriot
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: patriot.
	self
		registerRegularPiecesFor: alloys
		classified: false
		core: 'gear.core.weaponDamage'
		evidence: 'Brandsets!D24, Gear Named + Exotics!H49:J49, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: patriot
		classified: true
		core: 'gear.core.armor'
		evidence: 'Gearsets!B53:H53, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerUrbanLookoutGearIn: catalog [
	| urbanLookout |
	urbanLookout := catalog
			gearFamilyAt: (self brandIdentifierFor: 'Urban Lookout').
	(catalog
		typeAt: (catalog namedGearReferenceAt: 'Sleight') itemDefinitionIdentifier)
		gearFamily: urbanLookout.
	self
		registerRegularPiecesFor: urbanLookout
		classified: false
		core: 'gear.core.weaponDamage'
		evidence: 'Brandsets!D36, Gear Named + Exotics!H44:J44, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerUzinaAndHeartbreakerGearIn: catalog [
	| uzina heartbreaker base chest backpack |
	uzina := catalog gearFamilyAt: (self brandIdentifierFor: 'Uzina Getica').
	#('The Setup' 'Closer')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: uzina ].
	heartbreaker := CIGearFamily
			id: 'heartbreaker'
			manufacturer: 'Heartbreaker'
			tiers: (#(#(2 #(#(assaultRifleDamage 0.15) #(lmgDamage 0.15)) nil 'Gearsets!C25') #(3 #(#(weaponHandling 0.15)) nil 'Gearsets!D25') #(4 #() nil 'Gearsets!E25:H25'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'heartbreaker.heartstopper'
					name: 'Heartstopper'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#pulseSeconds -> 5.
							#stackDurationSeconds -> 5.
							#maxStacks -> 50.
							#decayPerSecond -> 2.
							#bonusArmorPerStack -> 0.01.
							#weaponDamagePerStack -> 0.011} asDictionary
					comment: 'Headshots Pulse for five seconds. Weapon hits on pulsed enemies add and refresh stacks of bonus armor and weapon damage against pulsed enemies.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'heartbreaker.maxBpm'
					name: 'Max BPM'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#maxStacks -> 100} asDictionary
					comment: 'Raises the Heartstopper stack cap to 100.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'heartbreaker.cold'
					name: 'Cold'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#bonusArmorPerStack -> 0.02} asDictionary
					comment: 'Raises Heartstopper bonus armor per stack to 2%.').
	heartbreaker
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: heartbreaker.
	self
		registerRegularPiecesFor: uzina
		classified: false
		core: 'gear.core.armor'
		evidence: 'Brandsets!D11, Gear Named + Exotics!H20:J20, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: heartbreaker
		classified: true
		core: 'gear.core.armor'
		evidence: 'Gearsets!B25:H25, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerWalkerHarrisGearIn: catalog [
	| walkerHarris |
	walkerHarris := catalog
			gearFamilyAt: (self brandIdentifierFor: 'Walker, Harris & Co.').
	#('Matador' 'Chainkiller')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: walkerHarris ].
	self
		registerRegularPiecesFor: walkerHarris
		classified: false
		core: 'gear.core.weaponDamage'
		evidence: 'Brandsets!D37, Gear Named + Exotics!H14:J14,H31:J31, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerWyvernAndSystemCorruptionGearIn: catalog [
	| wyvern corruption base chest backpack cores |
	wyvern := catalog gearFamilyAt: (self brandIdentifierFor: 'Wyvern Wear').
	(catalog
		typeAt: (catalog namedGearReferenceAt: 'Impetus') itemDefinitionIdentifier)
		gearFamily: wyvern.
	corruption := CIGearFamily
			id: 'systemCorruption'
			manufacturer: 'System Corruption'
			tiers: (#(#(2 #(#(armorOnKill 0.15)) nil 'Gearsets!C47') #(3 #(#(disruptResistance 0.40) #(pulseResistance 0.40)) nil 'Gearsets!D47') #(4 #() nil 'Gearsets!E47:H47'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'systemCorruption.hackstepProtocol'
					name: 'Hackstep Protocol'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#hackstepCooldownSeconds -> 20.
							#hackstepBonusArmor -> 0.50.
							#hackstepBonusArmorSeconds -> 5.
							#hackstepNameplateHiddenSeconds -> 5.
							#hackstepArmorRepair -> 0.20.
							#hackstepBonusArmorStep -> 0.05.
							#hackstepDamageAmplificationPerStep -> 0.02.
							#hackstepMaximumDamageAmplification -> 0.20.
							#hackstepDamageSources -> #(weapon gadget melee grenade)} asDictionary
					comment: 'Replaces armor kits with an instant, unlimited-use ability. Grants bonus armor, hides the nameplate, repairs armor and amplifies damage based on bonus armor gained.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'systemCorruption.compilerOptimization'
					name: 'Compiler Optimization'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#hackstepCooldownSeconds -> 15} asDictionary
					comment: 'Reduces the Hackstep Protocol cooldown from 20 to 15 seconds.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'systemCorruption.multithreadedExecution'
					name: 'Multithreaded Execution'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#hackstepBonusArmor -> 1} asDictionary
					comment: 'Increases Hackstep Protocol bonus armor from 50% to 100%.').
	corruption
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: corruption.
	cores := {'Mask' -> 'gear.core.weaponDamage'.
			'Gloves' -> 'gear.core.weaponDamage'.
			'Chest' -> 'gear.core.armor'.
			'Backpack' -> 'gear.core.armor'.
			'KneePads' -> 'gear.core.armor'} asDictionary.
	self
		registerRegularPiecesFor: wyvern
		classified: false
		core: 'gear.core.skillTier'
		evidence: 'Brandsets!D22, Gear Named + Exotics!H46:J46, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: corruption
		classified: true
		core: cores
		evidence: 'Gearsets!B47:B48, Gearsets!C47:H47, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerYaahlAndHotshotGearIn: catalog [
	| yaahl hotshot base chest backpack |
	yaahl := catalog gearFamilyAt: (self brandIdentifierFor: 'Yaahl Gear').
	(catalog
		typeAt: (catalog namedGearReferenceAt: 'The Hollow Man') itemDefinitionIdentifier)
		gearFamily: yaahl.
	hotshot := CIGearFamily
			id: 'hotshot'
			manufacturer: 'Hotshot'
			tiers: (#(#(2 #(#(marksmanRifleDamage 0.30)) nil 'Gearsets!C27') #(3 #(#(headshotDamage 0.30) #(weaponHandling 0.30)) nil 'Gearsets!D27') #(4 #() nil 'Gearsets!E27:H27'))
					collect: [ :tier | CIGameItemTypes launchFamilyTierFrom: tier ]).
	base := catalog
			registerTalent: (CIItemTalent
					id: 'hotshot.headache'
					name: 'Headache'
					eligibility: #set
					parameters: {#requiredPieces -> 4.
							#nextHeadshotAmplification -> 0.80.
							#armorPerHeadshotReward -> 0.10.
							#maximumBonusArmorFraction -> 0.50.
							#allowedMisses -> 0} asDictionary
					comment: 'Consecutive marksman rifle headshots grant the next-headshot bonus, then armor, then a magazine refill. Starting with the fourth, headshot kills grant all three. A missed headshot resets the cycle.').
	chest := catalog
			registerTalent: (CIItemTalent
					id: 'hotshot.standTall'
					name: 'Stand Tall'
					eligibility: #Chest
					parameters: {#requiredPieces -> 4.
							#maximumBonusArmorFraction -> 1} asDictionary
					comment: 'Raises the Headache bonus armor cap from 50% to 100%.').
	backpack := catalog
			registerTalent: (CIItemTalent
					id: 'hotshot.lucky'
					name: 'Lucky'
					eligibility: #Backpack
					parameters: {#requiredPieces -> 4.
							#allowedMisses -> 1} asDictionary
					comment: 'Allows a missed headshot before the cycle resets.').
	hotshot
		setTalent: base
		slotUpgrades: {'Chest' -> chest.
				'Backpack' -> backpack} asDictionary.
	catalog registerGearFamily: hotshot.
	self
		registerRegularPiecesFor: yaahl
		classified: false
		core: 'gear.core.armor'
		evidence: 'Brandsets!D12, Gear Named + Exotics!H6:J6, Attribute Info!A66'
		in: catalog.
	self
		registerRegularPiecesFor: hotshot
		classified: true
		core: 'gear.core.weaponDamage'
		evidence: 'Gearsets!B27:H27, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> registerZwiadowkaGearIn: catalog [
	| zwiadowka |
	zwiadowka := catalog
			gearFamilyAt: (self brandIdentifierFor: 'Zwiadowka Sp. z o.o.').
	#('Bober' 'Eagles Grasp')
		do: [ :name | 
			(catalog typeAt: (catalog namedGearReferenceAt: name) itemDefinitionIdentifier)
				gearFamily: zwiadowka ].
	self
		registerRegularPiecesFor: zwiadowka
		classified: false
		core: 'gear.core.weaponDamage'
		evidence: 'Brandsets!D38, Gear Named + Exotics!H42:J42,H53:J53, Attribute Info!A66'
		in: catalog
]

{ #category : 'registration' }
CIWorkbookFamilyData class >> regularCoreSlot: identifier definition: coreDefinition [
	| coreId |
	coreId := coreDefinition id.
	^ coreId = 'gear.core.skillTier'
		ifTrue: [ CIGearAttributeSlot
				id: identifier
				role: #core
				choices: {coreDefinition}
				fixed: 1
				minimum: nil
				maximum: nil ]
		ifFalse: [ CIGearAttributeSlot
				id: identifier
				role: #core
				choices: {coreDefinition}
				fixed: nil
				minimum: (coreId = 'gear.core.weaponDamage'
						ifTrue: [ 0.015 ]
						ifFalse: [ 16594 ])
				maximum: (coreId = 'gear.core.weaponDamage'
						ifTrue: [ 0.15 ]
						ifFalse: [ 170000 ]) ]
]
