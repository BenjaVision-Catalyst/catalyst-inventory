"
Authored starting handling values for the ThatGame weapon catalog. Variants share their platform values where their handling character is shared.
"
Class {
	#name : 'CGTGWeaponHandlingTuning',
	#superclass : 'Object',
	#category : 'BVC-Gear-ThatGame-Core',
	#package : 'BVC-Gear-ThatGame-Core'
}

{ #category : 'weapon ratings' }
CGTGWeaponHandlingTuning >> allGroupedRatings [
	^ self assaultRifles , self auxiliaryShotguns , self lightMachineGuns
		, self marksmanRifles , self pistols , self rifles , self shotguns
		, self signatureWeapons , self submachineGuns
]

{ #category : 'archetype ratings' }
CGTGWeaponHandlingTuning >> archetypeDefaults [
	^ #(#('Assault Rifle' 65 63) #('Auxiliary Shotgun' 25 35) #('Light Machine Gun' 56 50) #('Marksman Rifle' 88 52) #('Pistol' 64 60) #('Rifle' 78 55) #('Shotgun' 42 46) #('Signature Weapon' 60 50) #('Submachine Gun' 52 64))
]

{ #category : 'weapon ratings' }
CGTGWeaponHandlingTuning >> assaultRifles [
	^ #(#(68 65 'ACR') #(76 67 'ACR-E' 'The Archivist') #(56 43 'AK-M' 'Black Market AK-M' 'Black Market AK-M Replica' 'Military AK-M' 'Manic' 'First Sight') #(61 65 'AUG A3-CQC' 'Invisible Hand') #(66 65 'CTAR-21' 'The Railsplitter') #(73 73 'Carbine 7' 'The Drill') #(67 69 'Custom P416 G3' 'Military P416' 'Glory Daze') #(65 55 'F2000' 'F2000 Replica' 'Shield Splinterer') #(65 46 'FAL' 'FAL SA-58' 'FAL SA-58 Para' 'FAL SA-58 Para Replica' 'Goalie') #(62 53 'FAMAS 2010' 'FAMAS 2010 Replica' 'Burn Out' 'Huntsman') #(64 65 'G36 C') #(68 70 'G36 Enhanced' 'G36 Enhanced Replica' 'Military G36' 'Born Great' 'Caretaker') #(52 65 'Honey Badger' 'Savage Wolverine') #(72 62 'Mk16' 'SOCOM Mk16' 'Tactical Mk 16' 'Tactical Mk 16 Replica' 'Lud') #(62 65 'PDR' 'First Bloom' 'Test Subject') #(68 68 'Police M4' 'Police M4 Replica' 'Lexington' 'Pyromaniac') #(72 64 'Sig Sauer 556' 'Mechanical Animal') #(63 56 'TKB-408' 'Kingbreaker' 'Strega') #(63 57 'Agitator') #(66 64 'Caduceus') #(66 66 'Capacitor') #(49 62 'Chameleon') #(67 58 'Eagle Bearer') #(68 75 'St. Elmo''s Engine') #(75 46 'The Bighorn'))
]

{ #category : 'weapon ratings' }
CGTGWeaponHandlingTuning >> auxiliaryShotguns [
	^ #(#(24 33 'Backup Boomstick') #(28 39 'Firestarter'))
]

{ #category : 'archetype ratings' }
CGTGWeaponHandlingTuning >> configureAimProfilesIn: aCatalog [
	"Ideal reticle scale and recoil character for each game archetype."

	#(#('Assault Rifle' 1.2 6 0.85 3 0.7 1.1 5.3) #('Auxiliary Shotgun' 4 10 1.8 3.5 1.35 2.6 5) #('Light Machine Gun' 1.6 7.5 1.1 2.8 0.95 1.35 4.7) #('Marksman Rifle' 0.65 4 1.3 2.8 0.55 2.4 4.5) #('Pistol' 1.35 6.5 0.8 3.8 0.65 1.4 6) #('Rifle' 0.95 5.5 0.95 3.1 0.65 1.8 5) #('Shotgun' 3.5 10 1.6 3.3 1.2 2.4 4.8) #('Signature Weapon' 1.25 7 1.15 2.8 1.0 2.7 4.2) #('Submachine Gun' 1.8 8 0.95 4.1 0.8 0.85 6))
		do: [ :row |
			(aCatalog named: row first among: aCatalog itemTypes)
				aimProfile: (CGWeaponAimProfile
						idleSpread: row second
						maximumSpread: row third
						bloomPerShot: row fourth
						spreadRecovery: row fifth
						recoilKick: (row at: 6) @ (row at: 7)
						recoilRecovery: (row at: 8)) ]
]

{ #category : 'weapon ratings' }
CGTGWeaponHandlingTuning >> lightMachineGuns [
	^ #(#(54 46 'M249 B' 'The Stinger' 'Black Friday') #(52 48 'Tactical M249 Para') #(58 52 'Military MK46' 'Military MK46 Replica' 'Gear Shift') #(59 53 'Infantry MG5' 'Infantry MG5 Replica' 'Bellringer' 'Big Show' 'Sleipner') #(56 49 'MG5') #(55 42 'Black Market M60 E6' 'Black Market M60 E6 Replica' 'Military M60 E4' 'Good Times') #(53 40 'Classic M60' 'Classic M60 Replica' 'The Headline-grabber' 'Pestilence') #(63 56 'Black Market RPK-74' 'Black Market RPK-74 Replica' 'Classic RPK-74' 'Military RPK-74' 'Rusty' 'New Reliable') #(68 57 'Custom L86 A2' 'Custom L86 A2 Replica' 'Military L86 LSW') #(72 58 'Tabula Rasa') #(56 53 'HK GR9' 'Cricket' 'Dare' 'Bluescreen') #(53 50 'IWI NEGEV' 'Carnage') #(56 50 'Stoner LAMG' 'Quiet Roar') #(62 54 'Big Alejandro') #(51 51 'Bullet King') #(58 49 'Iron Lung') #(61 54 'Pakhan'))
]

{ #category : 'weapon ratings' }
CGTGWeaponHandlingTuning >> marksmanRifles [
	^ #(#(88 42 'Classic M44 Carbine' 'Classic M44 Carbine Replica' 'Hunting M44' 'Instigator' 'Oh Carol' 'The White Death') #(90 44 'Custom M44') #(88 64 'Covert SRS' 'SRS A1' 'SRS A1 Replica' 'Pinprick') #(93 54 'M700 Carbon' 'M700 Carbon Replica' 'M700 Tactical' 'Brutus') #(92 50 'Model 700' 'Model 700 Replica') #(95 50 'Ekim''s Long Stick') #(88 62 'SR-1' 'SR-1 Replica' 'Designated Hitter') #(80 49 'Paratrooper SVD' 'Surplus SVD' 'Commando' 'Dread Edict') #(81 45 'Handbasket') #(85 58 'G28' 'Relic') #(87 60 'SOCOM Mk20 SSR' 'SOCOM MK20 SSR Replica' 'The Darkness' 'Sacrum Imperium') #(90 56 'Tactical .308' 'Scalpel' 'Shroud') #(89 53 'Adrestia') #(94 63 'Mantis') #(98 34 'Nemesis'))
]

{ #category : 'weapon ratings' }
CGTGWeaponHandlingTuning >> pistols [
	^ #(#(67 41 '586 Magnum' 'Police 686 Magnum' 'Police 686 Magnum Replica') #(70 44 'Diceros' 'Diceros Replica' 'Diceros Special' 'Orbit' 'Prophet') #(54 36 'Snubnosed Diceros') #(70 37 'The Harvest') #(48 55 '93R' 'Sharpshooter''s 93R') #(65 63 'Custom PF45' 'First Wave PF45' 'Lightning Rod') #(63 31 'D50' 'Survivalist D50' 'Liberty') #(64 68 'Kard-45' 'TDI "Kard" Custom') #(65 56 'M1911' 'Tactical M1911' 'Tactical M1911 Replica') #(66 58 'M45A1' 'Mozambique Special') #(64 76 'Maxim 9') #(62 73 'Military M9' 'Military M9 Replica' 'Officer''s M9 A1') #(61 72 'Px4 Storm Type F' 'Px4 Storm Type T' 'Px4 Storm Type T Replica') #(61 69 'P320 XCompact') #(63 63 'Quickstep') #(61 67 'X-45' 'X-45 Tactical' 'X-45 Tactical Replica') #(68 76 'Busy Little Bee') #(64 69 'Mosquito') #(79 35 'Regulus') #(43 48 'Tempest') #(65 55 'Whiplash'))
]

{ #category : 'weapon ratings' }
CGTGWeaponHandlingTuning >> ratingsByWeaponName [
	| index |
	index := Dictionary new.
	self allGroupedRatings
		do: [ :group |
			| handling |
			handling := CGWeaponHandling
					accuracy: group first / 100
					stability: group second / 100.
			(group allButFirst: 2)
				do: [ :label |
					(index includesKey: label)
						ifTrue: [ self error: 'Duplicate weapon handling entry: ' , label ].
					index at: label put: handling ] ].
	^ index
]

{ #category : 'weapon ratings' }
CGTGWeaponHandlingTuning >> rifles [
	^ #(#(82 39 '1886' 'The Virginian' 'Diamondback') #(77 63 'ACR SS' 'Trader') #(76 70 'USC .45 ACP' 'USC .45 ACP Replica' 'Achilles') #(86 52 'Classic M1A' 'Baker''s Dozen' 'Stage Left') #(76 47 'M1A CQB' 'M1A CQB Replica' 'Socom M1A') #(78 60 'LVOA-C' 'LVOA-C Replica') #(72 60 'Lightweight M4' 'Surge') #(73 47 'M16A2' 'M16A2 Replica' 'Whisper') #(82 56 'Military MK17' 'Police MK17' 'Police MK17 Replica' 'Everlasting Gaze') #(73 47 'Resolute Mk47' 'Harmony' 'Merciless' 'Ruthless') #(80 53 'SIG 716' 'SIG 716 Replica' 'Artist''s Tool') #(74 50 'SIG 716 CQB') #(79 64 'UIC15 MOD2') #(74 58 'Urban MDR' 'Urban MDR Replica' 'Vindicator') #(80 59 'Bittersweet') #(45 82 'Cooler') #(81 56 'Doctor Home') #(80 36 'The Ravenous'))
]

{ #category : 'weapon ratings' }
CGTGWeaponHandlingTuning >> shotguns [
	^ #(#(37 48 'ACS-12' 'Lefty' 'Rock n'' Roll' 'Stack Broker') #(36 43 'Black Market SASG-12 S' 'Black Market SASG-12 S Replica' 'SASG-12' 'Tactical SASG-12 K' 'Tsunami') #(27 30 'Double Barrel Shotgun' 'Double Barrel Shotgun Replica' 'Boomstick') #(23 28 'Sawed-Off Double Barrel') #(47 44 'Custom M870 MCS' 'Custom M870 MCS Replica' 'Military M870' 'M870 Express' 'M870 Express Replica' 'Cuélebre' 'Lockdown') #(48 51 'KSG Shotgun') #(58 50 'The Send-Off') #(43 52 'Marine Super 90' 'Super 90' 'Super 90 Replica' 'Enforcer') #(37 45 'Tactical Super 90 SBS' 'Tactical Super 90 SBS Replica') #(50 52 'Like Glue') #(43 47 'SPAS-12' 'SPAS-12 Replica') #(50 49 'Thorn') #(40 51 'Six12' 'The Mop') #(46 40 'Lullaby' 'Sweet Dreams') #(47 47 'Overlord') #(44 52 'Scorpio') #(100 43 'The Sheriff'))
]

{ #category : 'weapon ratings' }
CGTGWeaponHandlingTuning >> signatureWeapons [
	^ #(#(87 60 'Crossbow') #(32 85 'K8-JetStream Flamethrower') #(54 42 'M32A1 Multi-shot Grenade Launcher') #(49 64 'Minigun') #(69 40 'P-017 Launcher') #(97 29 'TAC-50 C Rifle'))
]

{ #category : 'weapon ratings' }
CGTGWeaponHandlingTuning >> submachineGuns [
	^ #(#(54 67 'AUG A3 Para XS' 'Enhanced AUG A3P' 'Tactical AUG A3P' 'Tactical AUG A3P Replica' 'Interchange') #(45 61 'Black Market T821' 'Black Market T821 Replica' 'Police T821') #(56 66 'CMMG Banshee' 'The Grudge') #(48 63 'Converted SMG-9' 'Converted SMG-9 A2' 'Converted SMG-9 Replica' 'Purist') #(58 67 'MP5 ST' 'MP5 ST Replica' 'MP5-N' 'MP5A2' 'Cabaret') #(50 70 'MP7' 'Swap Chain') #(62 71 'MPX' 'Safety Distance' 'The Apartment') #(48 57 'M1928' 'Tommy Gun' 'Grown Great') #(52 59 'The Sleigher') #(54 74 'P90' 'P90 Replica' 'Emeline''s Guard' 'The Chatterbox') #(53 68 'Enhanced PP-19' 'PP-19' 'Cold Relations') #(49 57 'Police UMP-45' 'Tactical UMP-45' 'Tactical UMP-45 Replica') #(56 62 'Slingshot') #(47 71 'Tactical Vector SBR 9mm' 'Vector SBR 9mm') #(46 67 'Vector SBR .45 ACP' 'Vector SBR .45 ACP Replica' 'Dark Winter' 'Froth') #(50 61 'Backfire') #(44 55 'Lady Death') #(47 65 'Ouroboros') #(56 62 'Oxpecker') #(51 64 'Underboss'))
]
