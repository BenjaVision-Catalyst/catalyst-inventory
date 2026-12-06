"
Player-facing talent descriptions for ThatGame. Gear retains the full authored descriptions and gameplay rules for combat.
"
Class {
	#name : 'CGInventoryTalentDescription',
	#superclass : 'Object',
	#classInstVars : [
		'descriptions'
	],
	#category : 'BVC-Gear-Inventory',
	#package : 'BVC-Gear-Inventory'
}

{ #category : 'authoring' }
CGInventoryTalentDescription class >> authoredDescriptions [
	^ {'Ablative Nano-Plating'
			-> 'When your armor or an ally’s armor breaks, the actor who lost armor gains bonus armor equal to 80% of your maximum armor for ten seconds, with a 45-second cooldown per recipient. A defeat with your active specialization’s signature weapon clears the cooldowns.'.
		'Adrenaline Rush'
			-> 'An enemy within 10 metres grants 20% of your maximum armor as bonus armor, up to 3 stacks. Each stack lasts 5 seconds and each enemy has a 5-second cooldown.'.
		'Advanced Combat Tactics'
			-> 'With four Future Initiative pieces and the set''s backpack equipped, Ground Control proximity repairs restore 120% of the triggering repair.'.
		'Aggressive Recon'
			-> 'A signature weapon kill amplifies its damage by 15% for 10 seconds and increases its next reload speed by 25%. The bonuses do not stack. Regenerates signature ammunition every 60 seconds.'.
		'All for One'
			-> 'With four Concentrated Company pieces and the set''s chest equipped, Camaraderie can mark up to eight enemies.'.
		'Apex Predator'
			-> 'Amplifies Weapon Damage against enemies within 15 metres by 20%. A weapon kill within that range disorients other enemies within five metres of the defeated enemy and adds a ten-second damage stack. Up to five stacks each multiply Weapon Damage by 1.05.'.
		'Best Buds' -> 'Raises Tend and Befriend Gadget Damage from 25% to 50%.'.
		'Bleeding Edge'
			-> 'Weapon hits against enemies within 15 metres apply Bleed. For one through five nearby bleeding enemies, the wearer repairs 3%, 6%, 12%, 24%, or 48% of maximum armor per second.'.
		'Bloodsucker'
			-> 'Each enemy defeat grants 10% of maximum armor as bonus armor, up to 10 stacks. Each defeat refreshes the stacks’ shared 10-second duration.'.
		'Bond'
			-> 'A nearby ally within ten metres grants the wearer and allies 30% Critical Hit Damage, 15% Gadget Efficiency, and 2% Armour Regeneration Rate. With an owned gadget within ten metres, the wearer gains 15% Critical Hit Damage, 7.5% Gadget Efficiency, and 1% Armour Regeneration Rate. The ally profile takes priority.'.
		'Braced' -> 'Increases Weapon Handling while in cover by 45%.'.
		'Brazen'
			-> 'Hit one enemy with at least 6 pellets to amplify the next shot by 3.5% per pellet, counting up to 8 pellets.'.
		'Camaraderie'
			-> 'Shooting an enemy marks them for ten seconds. When a marked enemy dies, gain one stack per confirmed allied actor or gadget that contributed to the defeat. Up to 35 stacks each grant 3% Weapon Damage and 3% Critical Hit Damage. One stack decays every ten seconds and up to four enemies can be marked.'.
		'Chain Combustion'
			-> 'Enemies ignited by the Ortiz Incinerator Turret Prototype spread Burn to other enemies within ten metres.'.
		'Challenger'
			-> 'Reduces incoming damage from an enemy within 20 metres by 25%.'.
		'Charging / Charged'
			-> 'Each second out of cover in combat reduces incoming gadget damage by 5%, up to 50%. At full charge you gain movement speed debuff immunity and share it, your Hazard Protection and your incoming gadget damage reduction with allies for ten seconds.'.
		'Chemical Agent'
			-> 'Eligible status effects grant Catalysis, up to 12 stacks. Each affected enemy within 25 metres grants one stack per second. Being affected grants two per second. Each stack adds 2% Weapon Damage and 2% Status Effects. With no eligible source, stacks decay by one per second after five seconds. At 12 stacks, defeating a status-affected enemy grants 25% Bonus Armor and 20% Reload Speed for five seconds. Burn does not interrupt aiming.'.
		'Clutch'
			-> 'Critical hits repair 2.5% of missing armor while below 15% armor. After a defeat, critical hits can repair at any armor level for 4 seconds plus 1 second per Weapon Damage core, up to 10 seconds.'.
		'Cold' -> 'Raises Heartstopper bonus armor per stack from 1% to 2%.'.
		'Combat Medic'
			-> 'Manual revive speed increases by 80%, Weakened duration decreases by 50%, and Hive Efficiency increases by 45%. Both participants take 50% less damage during a revive and for five seconds after a Hive revive or ten seconds after a manual revive. A successful revive grants one Gadget Tier for five seconds below tier six. At tier six, it grants 15 seconds of Overcharge.'.
		'Combined Arms'
			-> 'Hitting an enemy with a weapon increases Total Gadget Damage by 25% for 3 seconds.'.
		'Compiler Optimization'
			-> 'Reduces the Hackstep Protocol cooldown from 20 to 15 seconds.'.
		'Core Exercise'
			-> 'Each equipped gear core grants a 40% share of the other two core bonuses. One Utility tier is worth 15% Gadget Efficiency for the conversion.'.
		'Critical Measures'
			-> 'Raises Crowd Control shared damage from 60% to 112% of the confirmed hit.'.
		'Crowd Control'
			-> 'Weapon critical hits mark up to three enemies for 20 seconds. A critical hit on an already marked enemy deals 60% of its confirmed damage to each other marked enemy. Each marked death grants 10% Critical Hit Damage up to ten times. The bonuses end with combat.'.
		'Dead Man''s Hand'
			-> 'Rifle and Marksman Rifle hits flip one card, or two on a headshot. Revealing five cards amplifies upcoming shots by 75%. Four of a Kind grants four amplified shots, Full House three, Aces and Eights two, and any other hand one.'.
		'Efficient'
			-> 'After this vest has been equipped for 10 seconds, using an armor kit has a 50% chance to retain the kit. Specialization armor-kit bonuses increase by 100%.'.
		'Empathic Resolve'
			-> 'Repairing an ally increases their Total Weapon Damage and Gadget Damage by 3–15%. Repairing yourself gives 1–7%. Gadget Tier sets the bonus. It lasts 20 seconds.'.
		'Entrench'
			-> 'Below 30% armor, headshots from cover repair 20% of maximum armor with a 2-second cooldown.'.
		'Escape Plan'
			-> 'Vaulting, climbing or dropping grants 10% movement speed for three seconds. Standing still for five seconds grants 20% for five seconds, and receiving a status effect grants 10% for five seconds. The strongest bonus applies up to 20% and does not stack with other movement speed bonuses. Status effects impose half their normal movement penalty.'.
		'Explosive Delivery'
			-> 'A thrown compatible gadget emits a damage pulse after landing and repeats until the deployment ends. The first pulse comes after 1.5 seconds and repeats every 5 seconds within 5 metres, dealing 25–100% of the reference grenade damage. Gadget Tier sets the damage.'.
		'Feedback Loop'
			-> 'Using or cancelling a gadget shortens the other gadget''s cooldown by 30 seconds and increases total gadget damage and repair by 10% for 20 seconds. The trigger cooldown is 10 seconds.'.
		'Fireworks Show'
			-> 'Replaces Concussion Grenades with Festive Grenades. A Festive Grenade hit triggers explosions on up to two other enemies within 20 metres. The explosions use the game’s reference explosion damage.'.
		'Flashpoint'
			-> 'With four Ember Engine pieces and the set''s chest equipped, the chance of applying Burn rises to 60%.'.
		'Focus'
			-> 'While aiming through a scope of at least 8×, each full second increases Total Weapon Damage by 5%, up to 50%.'.
		'From the Shadows Into the Light'
			-> 'Out of cover in combat, gain ten armor stacks per second up to 50. In cover, spend ten armor stacks per second, restoring 0.8% armor per stack. In cover, also gain ten weapon stacks per second up to 50. Out of cover, each weapon stack adds 1.2% Critical Hit Damage and 0.4% Rate of Fire. Weapon stacks decay at two per second out of cover, or one while sprinting.'.
		'Galvanize'
			-> 'Applying Blind, Ensnare, Confuse, or Shock to an enemy grants you and allies within 20 metres of that enemy bonus armor equal to 40% of your maximum armor for 10 seconds.'.
		'Glass Cannon'
			-> 'All damage you deal is amplified by 25%. All damage you take is amplified by 50%.'.
		'Ground Control'
			-> 'At four pieces, increases total Weapon Damage and Gadget Damage for each group member at full regular armour by 15%. When the wearer repairs an ally, repairs the wearer and allies within five metres for 60% of the amount.'.
		'Gunslinger'
			-> 'Swapping weapons increases Total Weapon Damage by 23% for 5 seconds. Swapping while the bonus is active removes it and prevents it from reactivating for the same duration.'.
		'Hackstep Protocol'
			-> 'Replaces armor kits with an instant, unlimited-use ability. It repairs 20% armor, grants 50% bonus armor and hides the nameplate for five seconds. The cooldown is 20 seconds. Bonus armor amplifies weapon, gadget, melee and grenade damage by 2% per 5%, capped at 20%.'.
		'Harrier Pride'
			-> 'Defeats and groups of three hits dealt grant red stacks. Groups of three hits taken grant blue stacks. Red grants 0.5% Weapon Damage and blue 0.5% Damage Resistance per stack. At 80 combined stacks, convert the stacks to 0.5% Damage Resistance per red and 0.5% Weapon Damage per blue. The converted bonus lasts until the next conversion.'.
		'Headache'
			-> 'Consecutive Marksman Rifle headshots prepare a next-headshot amplifier, then restore armor, then refill the magazine. From the fourth headshot onward, headshot kills grant all three rewards. The next headshot deals 80% more damage. Armor rewards restore 10% of maximum armor. At full armor, this grants bonus armor up to 50%. A missed headshot resets the cycle.'.
		'Headhunter'
			-> 'After a headshot defeat, the next hit gains 125% of the killing blow’s damage within 30 seconds. The bonus is capped at 800% of Weapon Damage, rising to 1250% above 150% Headshot Damage.'.
		'Heartstopper'
			-> 'Headshots apply Pulse for five seconds. Weapon hits on enemies already affected by Pulse grant a stack and refresh the five-second window. Each stack grants 1% bonus armor and amplifies Weapon Damage against pulsed enemies by 1.1%. Stacks cap at 50 and decay by two per second.'.
		'Heatstroke'
			-> 'Amplifies Weapon Damage against enemies burning from your Ortiz Incinerator Turret Prototype by 40%. Increases the prototype range by 25%.'.
		'Hoarder'
			-> 'Adds three grenade slots. Grenade radius increases by 50%, and grenade damage increases by 35%. Each additional enemy in the blast adds 25 percentage points of Grenade Damage. Regenerates one grenade every 30 seconds while carrying fewer than two.'.
		'Impervious'
			-> 'Grants 40% Hazard Protection to you and allies within ten metres.'.
		'Improved Dampeners'
			-> 'Reduces the prototype duration and range penalty from 75% to 25%.'.
		'Improved Materials'
			-> 'With four Foundry Bulwark pieces and the set''s backpack equipped, Makeshift Repairs restores 35% of damage taken.'.
		'Increased Interest'
			-> 'Raises Return to Sender to 25% wearer repair and 35% ally repair.'.
		'Indirect Transmission'
			-> 'Defeating an enemy spreads your active status effects on them to enemies within ten metres. The spread uses 50% of the remaining status duration.'.
		'Inner Core'
			-> 'With four Core Strength pieces and the set''s chest equipped, Core Exercise transfers 75% of the other cores'' reference bonuses.'.
		'Intimidate'
			-> 'While you have bonus armor, gain three stacks per full second up to nine stacks. Against enemies within 10 metres, stack a 4% Weapon Damage multiplier. Lose all stacks when your bonus armor is gone.'.
		'Iron Grip'
			-> 'Halves the recoil penalty when hip-firing or blind-firing from cover.'.
		'Kill Confirmed'
			-> 'Enemies you defeat drop trophies. Collecting one grants 5% Weapon Damage per offensive core, 10% Bonus Armor per defensive core, and 5% Gadget Efficiency per utility core for ten seconds. Each trophy also grants a stack worth 1% Weapon Damage, 1% Gadget Efficiency, and 0.1% Armour Regeneration Rate. The long bonus lasts 300 seconds with up to 30 stacks.'.
		'Kinetic Momentum'
			-> 'In combat, each active or ready gadget builds up to 15 stacks. Each stack grants 1.5% Total Gadget Damage and 2% Total Gadget Repair. A gadget loses its stacks when its cooldown starts.'.
		'Leadership'
			-> 'Completing a cover-to-cover move grants you and all allies bonus armor equal to 15% of your maximum armor. The grant doubles if you finish within 10 metres of an enemy. The grant and cooldown each last 10 seconds.'.
		'Makeshift Repairs'
			-> 'When you or your Shield take damage, both receive repair equal to 25% of the damage taken over ten seconds.'.
		'Multithreaded Execution'
			-> 'Increases Hackstep Protocol bonus armor from 50% to 100%.'.
		'No Limit'
			-> 'With four Aces & Eights pieces and the set''s chest equipped, Dead Man''s Hand amplifies shots by 100%.'.
		'Obliterate'
			-> 'Critical hits against enemies add 1% Total Weapon Damage for 10 seconds per hit. Stacks up to 20 times.'.
		'On Point'
			-> 'Rifle and Marksman Rifle hits build stacks up to the magazine capacity while the bonus is inactive. Reloading spends the stacks. Each stack grants 2% Weapon Handling and 4% Weapon Damage for 20 seconds. Reloading during the bonus ends it. The magazine refills when the timer expires.'.
		'One for All'
			-> 'With four Concentrated Company pieces and the set''s backpack equipped, Camaraderie grants 6% Weapon Damage per stack.'.
		'One in the Hand… Two in the Bag'
			-> 'Throwing a grenade refunds that grenade and grants one Gadget Tier for 15 seconds. At tier six it grants 15 seconds of Overcharge. Cooldown is 60 seconds. Adds one Armour Kit, three grenades, 25% Ammunition Capacity, 10% Gadget Repair, and 10% Status Effects.'.
		'Ortiz Rapid Application Nanite Prototype'
			-> 'Healing gadgets lose 75% of their duration and range and gain 100% healing. Healing an ally gives 30% Hazard Protection for ten seconds, with a cooldown of the same length for each ally.'.
		'Ostracize'
			-> 'Shooting an enemy marks them while multiple enemies remain in combat. Only one mark can be active. The mark lasts 15 seconds, the marked enemy deals 600% additional damage to you, and you deal 20% additional damage to other enemies. The mark clears when its target dies or only one enemy remains.'.
		'Over the Top'
			-> 'Damaging an enemy with a grenade or hitting one with a melee attack activates Seeing Red. It grants 25% total weapon damage and 100% melee damage for 20 seconds, followed by a 60-second cooldown. A melee hit or a grenade effect that hits an enemy clears the cooldown.'.
		'Overcharged Nanites'
			-> 'Raises the prototype healing bonus from 100% to 150%.'.
		'Overcharging'
			-> 'With four Cavalier pieces and the set''s chest equipped, maximum incoming gadget damage reduction rises to 70%.'.
		'Overwatch'
			-> 'After 10 seconds in cover, you and your allies gain 12% Total Weapon Damage and Gadget Damage. The bonus lasts while you stay in cover or move directly between cover positions.'.
		'Pack Instincts'
			-> 'The last enemy hit grants a bonus to you and your allies. Under 15 m grants 25% Critical Hit Damage. From 15 m to under 25 m grants 10% Critical Hit Chance and Damage. At 25 m or farther, gain 25% Critical Hit Chance. Each distance band contributes once per recipient.'.
		'Parabellum Rounds'
			-> 'Raises the wearer''s Hollow-Point Ammo amplification from 40% to 60%. The party still receives the base amplification.'.
		'Parkour!'
			-> 'Vaulting or completing a cover-to-cover move reloads your drawn weapon. It grants bonus armor equal to 25% of maximum armor for five seconds.'.
		'Patriotic Boost'
			-> 'Raises Red, White and Blue to 30% increased enemy damage taken, 5% armor repair and 20% reduced enemy damage.'.
		'Perfect Adrenaline Rush'
			-> 'An enemy within 10 metres grants 23% of your maximum armor as bonus armor, up to 3 stacks. Each stack lasts 5 seconds and each enemy has a 5-second cooldown.'.
		'Perfect Bloodsucker'
			-> 'Each enemy defeat grants 12% of maximum armor as bonus armor, up to 10 stacks. Each defeat refreshes the stacks’ shared 10-second duration.'.
		'Perfect Braced' -> 'Increases Weapon Handling while in cover by 50%.'.
		'Perfect Brazen'
			-> 'Hit one enemy with at least 4 pellets to amplify the next shot by 1% per pellet, counting up to 8 pellets.'.
		'Perfect Clutch'
			-> 'Critical hits repair 2.5% of missing armor while below 20% armor. After a defeat, critical hits can repair at any armor level for 4 seconds plus 1 second per Weapon Damage core, up to 10 seconds.'.
		'Perfect Combined Arms'
			-> 'Hitting an enemy with a weapon increases Total Gadget Damage by 30% for 3 seconds.'.
		'Perfect Empathic Resolve'
			-> 'Repairing an ally increases their Total Weapon Damage and Gadget Damage by 3–20%. Repairing yourself gives 1–15%. Gadget Tier sets the bonus. It lasts 10 seconds.'.
		'Perfect Entrench'
			-> 'Below 30% armor, headshots from cover repair 30% of maximum armor with a 2-second cooldown.'.
		'Perfect Focus'
			-> 'While aiming through a scope of at least 8×, each full second increases Total Weapon Damage by 6%, up to 60%.'.
		'Perfect Galvanize'
			-> 'Applying Blind, Ensnare, Confuse, or Shock to an enemy grants you and allies within 30 metres of that enemy bonus armor equal to 50% of your maximum armor for 10 seconds.'.
		'Perfect Glass Cannon'
			-> 'All damage you deal is amplified by 30%. All damage you take is amplified by 60%.'.
		'Perfect Gunslinger'
			-> 'Swapping weapons increases Total Weapon Damage by 28% for 5 seconds. Swapping while the bonus is active removes it and prevents it from reactivating for the same duration.'.
		'Perfect Headhunter'
			-> 'After a headshot defeat, the next hit gains 150% of the killing blow’s damage within 30 seconds. The bonus is capped at 800% of Weapon Damage, rising to 1250% above 150% Headshot Damage.'.
		'Perfect Intimidate'
			-> 'While you have bonus armor, gain three stacks per full second up to ten stacks. Against enemies within 10 metres, stack a 4% Weapon Damage multiplier. Lose all stacks when your bonus armor is gone.'.
		'Perfect Kinetic Momentum'
			-> 'In combat, each active or ready gadget builds up to 18 stacks. Each stack grants 1.5% Total Gadget Damage and 2% Total Gadget Repair. A gadget loses its stacks when its cooldown starts.'.
		'Perfect Leadership'
			-> 'Completing a cover-to-cover move grants you and all allies bonus armor equal to 20% of your maximum armor. The grant triples if you finish within 10 metres of an enemy. The grant and cooldown each last 10 seconds.'.
		'Perfect Obliterate'
			-> 'Critical hits against enemies add 1% Total Weapon Damage for 10 seconds per hit. Stacks up to 24 times.'.
		'Perfect Overwatch'
			-> 'After 8 seconds in cover, you and your allies gain 14% Total Weapon Damage and Gadget Damage. The bonus lasts while you stay in cover or move directly between cover positions.'.
		'Perfect Protected Reload'
			-> 'Gain bonus armor equal to 40% of your maximum armor while reloading. Each other ally gains up to 30% while they reload, based on the number of armor cores you have equipped.'.
		'Perfect Shock and Awe'
			-> 'Applying a status effect to an enemy increases Total Gadget Damage and Total Gadget Repair by 20% for 27 seconds.'.
		'Perfect Spark'
			-> 'Damaging an enemy with a gadget increases Total Weapon Damage by 18% for 20 seconds.'.
		'Perfect Spotter'
			-> 'Amplifies Weapon Damage and Gadget Damage against pulsed enemies by 20%.'.
		'Perfect Streamline'
			-> 'Increases Weapon Damage by 47% while none of your equipped gadgets are deployed or on cooldown.'.
		'Perfect Tech Support'
			-> 'Defeating an enemy with a gadget increases Total Gadget Damage by 25% for 27 seconds.'.
		'Perfect Trauma'
			-> 'Head hits apply Blind. Chest hits apply Bleed. Each effect has a separate 20-second cooldown.'.
		'Perfect Unbreakable'
			-> 'When your armor is depleted, repair 100% of maximum armor with a 55-second cooldown.'.
		'Perfect Vanguard'
			-> 'Deploying a Shield makes it invulnerable for 5 seconds and grants other allies 50% of your maximum armor as bonus armor for 20 seconds, with a 25-second cooldown.'.
		'Perfectly Efficient'
			-> 'After this vest has been equipped for 10 seconds, using an armor kit has a 75% chance to retain the kit. Specialization armor-kit bonuses increase by 100%.'.
		'Perfectly Explosive Delivery'
			-> 'A thrown compatible gadget emits a damage pulse after landing and repeats until the deployment ends. The first pulse comes after 1.5 seconds and repeats every 5 seconds within 5 metres, dealing 25–100% of the reference grenade damage. Gadget Tier sets the damage.'.
		'Perfectly Skilled'
			-> 'Gadget defeats have a 30% chance to reset gadget cooldowns. With none cooling, the successful roll is saved for the next cooldown.'.
		'Perfectly Tamper Proof'
			-> 'Your Hive, Turret, Remote Pulse, or Decoy shocks an enemy who approaches within 3 metres after a 2-second arm time, with an 8-second cooldown per deployment.'.
		'Perfectly Unstoppable Force'
			-> 'Each enemy defeat adds 7% Total Weapon Damage for 15 seconds, up to 5 stacks. Each grenade defeat adds 2 stacks.'.
		'Point of Honor'
			-> 'With four Breaking Point pieces and the set''s backpack equipped, On Point grants 9% Weapon Damage per stack.'.
		'Point of No Return'
			-> 'With four Breaking Point pieces and the set''s chest equipped, On Point lasts 40 seconds.'.
		'Polyethylene Plating'
			-> 'With four Aegis pieces and the set''s backpack equipped, Stoic grants 5% Damage Resistance per enemy.'.
		'Positive Reinforcement'
			-> 'With four Hard Wired pieces and the set''s chest equipped, Feedback Loop increases total gadget damage and repair by 25%.'.
		'Press the Advantage'
			-> 'Raises the Striker''s Gamble cap from 100 to 200 stacks. Above 100, stacks decay by three per second.'.
		'Process Refinery'
			-> 'With four Foundry Bulwark pieces and the set''s chest equipped, Makeshift Repairs completes in five seconds.'.
		'Proliferation'
			-> 'With four Eclipse Protocol pieces and the set''s chest equipped, Indirect Transmission reaches 15 metres and uses 75% of the remaining status duration.'.
		'Protected Reload'
			-> 'Gain bonus armor equal to 20% of your maximum armor while reloading. Each other ally gains up to 18% while they reload, based on the number of armor cores you have equipped.'.
		'Reassigned'
			-> 'An enemy defeat grants one random special-ammo round for your sidearm. Cooldown is 15 seconds.'.
		'Red, White and Blue'
			-> 'Weapon hits apply the current flag, rotating every two seconds. Red amplifies damage taken by 15%, White allows one 2% armor repair per second for you and your allies, and Blue reduces enemy damage by 10%. A Full Flag death causes an explosion within five metres, based on the wearer''s total health and armor. Named enemies produce a smaller explosion.'.
		'Return to Sender'
			-> 'Confirmed damage by your equipped gadgets repairs your armor by 10% of the damage. It also repairs each ally within 45 metres for 20%.'.
		'Risk Management'
			-> 'Raises the Striker''s Gamble amplifier per stack from 0.65% to 0.9%.'.
		'Rules of Engagement'
			-> 'Shooting a status-affected enemy marks them for ten seconds. Killing a marked enemy with your weapon grants a magazine of Hollow-Point Ammo for that weapon and half a magazine for each ally''s active weapon. Hollow-Point Ammo adds 40% Weapon Damage and applies Bleed on a hit.'.
		'Safe Charging'
			-> 'With four Cavalier pieces and the set''s backpack equipped, each second out of cover in combat grants 10% incoming gadget damage reduction.'.
		'Shock and Awe'
			-> 'Applying a status effect to an enemy increases Total Gadget Damage and Total Gadget Repair by 20% for 20 seconds.'.
		'Short Circuit'
			-> 'With four Hard Wired pieces and the set''s backpack equipped, Feedback Loop can trigger every five seconds.'.
		'Skilled'
			-> 'Gadget defeats have a 25% chance to reset gadget cooldowns. With none cooling, the successful roll is saved for the next cooldown.'.
		'Slotted'
			-> 'Each red minor attribute grants 10% Critical Hit Damage. Each yellow minor grants 5% Gadget Efficiency. Each blue minor grants 1% Armour Regeneration Rate.'.
		'Smart Cooperation'
			-> 'Reduces the Huddle base interception cooldown from ten seconds to one second.'.
		'Smoke Screen'
			-> 'When your armor breaks, deploy smoke at your feet. It conceals you for three seconds and has a 40-second cooldown.'.
		'Snowball'
			-> 'Raises Throttle Control Critical Hit Damage per stack from 5% to 8%.'.
		'Spark'
			-> 'Damaging an enemy with a gadget increases Total Weapon Damage by 15% for 15 seconds.'.
		'Spontaneous Combustion'
			-> 'An enemy status application has a 40% chance of also applying Burn. An initially applied Burn makes the target take 25% more Burn damage for the duration of that Burn.'.
		'Spotter'
			-> 'Amplifies Weapon Damage and Gadget Damage against pulsed enemies by 15%.'.
		'Stand Tall' -> 'Raises the Headache bonus armor cap from 50% to 100%.'.
		'Stoic'
			-> 'Each enemy targeting you adds 4% Damage Resistance. Multiply the result using the number of agents in your group as the decimal part of the multiplier.'.
		'Streamline'
			-> 'Increases Weapon Damage by 42% while none of your equipped gadgets are deployed or on cooldown.'.
		'Striker''s Gamble'
			-> 'Confirmed weapon hits add a stack up to 100. Each stack adds 0.65% to the Striker damage amplifier. Up to 50 stacks decay by one per second. Above 50 and through 100, two stacks decay per second.'.
		'Sustainability' -> 'Raises the Throttle Control cap from 50 to 75 stacks.'.
		'Symphony'
			-> 'A defeat within 25 metres adds 40% Rifle and Marksman Rifle Damage and 30% Headshot Damage. A farther defeat adds 40% Shotgun, SMG and Pistol Damage and 25% bonus armor. Both give 20% Assault Rifle and LMG Damage for 15 seconds. Alternating qualifying ranges while buffs are inactive builds four stacks. The fourth grants both profiles at 1.5 times strength.'.
		'Symptom Aggravator'
			-> 'With four Eclipse Protocol pieces and the set''s backpack equipped, amplifies all damage you deal to status-affected targets by 30%.'.
		'Tactical Superiority'
			-> 'With four Future Initiative pieces and the set''s chest equipped, Ground Control grants 25% total Weapon Damage and Gadget Damage at full armour.'.
		'Tamper Proof'
			-> 'Your Hive, Turret, or Remote Pulse shocks an enemy who approaches within 3 metres after a 2-second arm time, with a 10-second cooldown per deployment.'.
		'Target Rich Environment'
			-> 'Raises the Crowd Control mark cap from three to five targets.'.
		'Tech Support'
			-> 'Defeating an enemy with a gadget increases Total Gadget Damage by 25% for 25 seconds.'.
		'Tend and Befriend'
			-> 'Deploying a gadget or using, retargeting or repairing one you have deployed adds 25% Gadget Damage to that gadget for ten seconds. The bonus expires before another interaction can trigger it.'.
		'The Trap'
			-> 'Keep an enemy in the scoped crosshair for 1 second to tag it, up to 10 enemies. Defeating a tagged enemy with a headshot Burns the other tagged enemies and reduces their Movement Speed to 50% for 10 seconds. The effect has a 30-second cooldown. Headshot defeats shorten the running cooldown by 10 seconds.'.
		'Throttle Control'
			-> 'Confirmed shots build up to 50 stacks. Each stack grants 0.5% Weapon Handling and 5% Critical Hit Damage. While idle, stacks fall by six per second unless an enemy is suppressed.'.
		'Toxic Delivery'
			-> 'Applying a status effect to an enemy deals damage over ten seconds. The total starts at 50% of Concussion Grenade damage and increases with your Status Effects bonus.'.
		'Transference Overclock'
			-> 'Each effective gadget tier grants 15% Hive gadget haste. Detonating a Hive refreshes your gadget cooldowns and grants Overcharge for 15 seconds. At tier six, allies also receive the benefit, with a 120-second cooldown for each ally.'.
		'Trauma'
			-> 'Head hits apply Blind. Chest hits apply Bleed. Each effect has a separate 30-second cooldown.'.
		'Trauma Specialist'
			-> 'Increases the wearer''s Bleed duration by 50% and Bleed damage by 100%.'.
		'Unbreakable'
			-> 'When your armor is depleted, repair 95% of maximum armor with a 60-second cooldown.'.
		'Unstoppable Force'
			-> 'Each enemy defeat adds 5% Total Weapon Damage for 15 seconds, up to 5 stacks. Each grenade defeat adds 2 stacks.'.
		'Vanguard'
			-> 'Deploying a Shield makes it invulnerable for 5 seconds and grants other allies 45% of your maximum armor as bonus armor for 20 seconds, with a 25-second cooldown.'.
		'Vicious Cycle'
			-> 'Damage taken grants one stack, up to 30. Each stack adds 1.5% Weapon Damage. Taking damage at 30 stacks resets the stacks, purges status effects and creates an allied healing cloud. The cloud restores 5% of maximum armor for ten seconds.'.
		'Waving the Flag'
			-> 'Shortens each Red, White and Blue phase from two seconds to one.'.
		'Weakest Link'
			-> 'Amplifies weapon damage against the lowest-ranked enemies currently in combat by 30%.'.
		'White Hot'
			-> 'With four Ember Engine pieces and the set''s backpack equipped, the Burn damage debuff lasts 50% longer.'}
]

{ #category : 'private' }
CGInventoryTalentDescription class >> descriptions [
	^ descriptions
		ifNil: [ descriptions := Dictionary newFrom: self authoredDescriptions ]
]

{ #category : 'presentation' }
CGInventoryTalentDescription class >> for: talent [
	| fullDescription |
	fullDescription := talent comment ifNil: [ ^ nil ] ifNotNil: #asString.
	(fullDescription asLowercase includesSubstring: 'pvp')
		ifFalse: [ ^ fullDescription ].
	^ self descriptions at: talent label asString ifAbsent: [ nil ]
]
