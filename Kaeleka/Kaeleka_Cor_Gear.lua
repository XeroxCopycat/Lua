-- Setup vars that are user-dependent.  Can override this function in a sidecar file.
function user_job_setup()
    state.OffenseMode:options('Normal', 'Acc', 'FullAcc')
    state.RangedMode:options('Normal', 'Acc', 'FullAcc')
    state.WeaponskillMode:options('Normal', 'Acc', 'Fodder')
    state.CastingMode = M{['description']='Quick Draw Mode', 'Normal', 'Fodder'}
    state.IdleMode:options('Normal', 'Regen', 'Refresh')
	state.PhysicalDefenseMode:options('PDT')
	state.MagicalDefenseMode:options('MDT')
	state.ResistDefenseMode:options('MEVA')
	state.HybridMode:options('Normal', 'DT')
	state.ExtraMeleeMode = M{['description']='Extra Melee Mode', 'None', 'DWMid', 'DWMax', 'SubtleBlow'}
	state.Weapons:options('Savage', 'SavageShield', 'LeadenSalute', 'LeadenShield', 'HotShot', 'LastStand', 'Wildfire', 'Aeolian', 'Evisceration')
	state.CompensatorMode:options('Always', '300', '1000', 'Never')

    gear.RAbullet = "Chrono Bullet"
    gear.WSbullet = "Chrono Bullet"
    gear.MAbullet = "Living Bullet" --For MAB WS, do not put single-use bullets here.
    gear.QDbullet = "Hauksbok Bullet"
    options.ammo_warning_limit = 15
    --Ikenga_vest_bonus = 190  -- It is 190 at R20. Uncomment if you need to manually adjust because you are using below R20

    -- Additional local binds
	send_command('bind ^` gs c cycle ElementalMode')
	send_command('bind !` gs c elemental quickdraw')
	send_command('bind ^backspace input /ja "Double-up" <me>')
	send_command('bind @backspace input /ja "Snake Eye" <me>')
	send_command('bind !backspace input /ja "Fold" <me>')
	send_command('bind ^@!backspace input /ja "Crooked Cards" <me>')
	send_command('bind ^\\\\ input /ja "Random Deal" <me>')
    send_command('bind !\\\\ input /ja "Bolter\'s Roll" <me>')
	send_command('bind ^@!\\\\ gs c toggle LuzafRing')
	send_command('bind @f7 gs c toggle RngHelper')
	--send_command('bind !r gs c weapons DualSavageWeapons;gs c update')
	send_command('bind ^q gs c weapons Savage;gs c update')
	send_command('bind !q gs c weapons LeadenSalute;gs c update')
	send_command('bind @pause roller roll')

    select_default_macro_book()
end

-- Define sets and vars used by this job file.
function init_gear_sets()
-------------------------------------------------------------------------------------------------------------------
-- START DEFINING THE SETS
-------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------
-- PRECAST SETS
-------------------------------------------------------------------------------------------------------------------
-- ### Precast sets to enhance JAs ###
	sets.precast.JA['Triple Shot'] = {body="Chasseur's Frac +3"}
    sets.precast.JA['Snake Eye'] = {legs="Lanun Trews +3"} --(Upgrade to +4)
	sets.precast.JA['Wild Card'] = {feet="Lanun Bottes +4"}
    sets.precast.JA['Random Deal'] = {body="Lanun Frac +4"}
    sets.precast.FoldDoubleBust = {hands="Lanun Gants +3"} --(Upgrade to +4)


-- ### Fast Cast gear ###
	sets.precast.FC = {	-- DT -15, FC +47/80
		head={ name="Carmine Mask +1", augments={'Accuracy+20','Mag. Acc.+12','"Fast Cast"+4',}},						
		body={ name="Taeon Tabard", augments={'DEF+19','"Fast Cast"+4','Phalanx +3',}},									
		hands={ name="Leyline Gloves", augments={'Accuracy+15','Mag. Acc.+15','"Mag.Atk.Bns."+15','"Fast Cast"+3',}},	
		legs="Chas. Culottes +3",																						
		feet={ name="Carmine Greaves +1", augments={'Accuracy+12','DEX+12','MND+20',}},									
		neck="Voltsurge Torque",																						
		waist="Plat. Mog. Belt",																						
		left_ear="Loquac. Earring",																						
		right_ear="Eabani Earring",																						
		left_ring="Rahab Ring",																							
		right_ring="Kishar Ring",																						
		back="Null Shawl",																								
	}

  -- Fast cast for specific spells
	sets.precast.FC.Cure = set_combine(sets.precast.FC, {})
    sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, {
		body="Passion Jacket", 																							
		neck="Magoraga Beads",																							
	}) 


-- ### Phantom Roll precast ###
    sets.precast.CorsairRoll = { --DT 50, Phtm. roll +8, Phtm. roll duration +190, Phtm. roll effect +50
		main={ name="Rostam", augments={'Path: C',}},																	
		range={ name="Compensator", augments={'DMG:+15','AGI+15','Rng.Acc.+15',}},										
		head="Lanun Tricorne +3", 																						
		body="Chasseur's Frac +3",																						
		hands="Chasseur's Gants +3",																					
		legs="Chas. Culottes +3",																						
		feet="Nyame Sollerets",																							
		neck="Regal Necklace",																							
		waist="Plat. Mog. Belt",																						
		left_ear="Alabaster Earring",																					
		right_ear="Eabani Earring",																						
		left_ring="Murky Ring",																							
		right_ring="Luzaf's Ring",																						
		back={ name="Camulus's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
	}

  -- Larger AOE on Phantom Roll
	sets.precast.LuzafRing = {right_ring="Luzaf's Ring"}
    
  -- Precast sets for Specific rolls
	sets.precast.CorsairRoll["Caster's Roll"] = set_combine(sets.precast.CorsairRoll, {legs="Chasseur's Culottes +3"})
	sets.precast.CorsairRoll["Courser's Roll"] = set_combine(sets.precast.CorsairRoll, {feet="Chasseur's Bottes +3"})
    sets.precast.CorsairRoll["Blitzer's Roll"] = set_combine(sets.precast.CorsairRoll, {head="Chasseur's Tricorne +3"})
    sets.precast.CorsairRoll["Tactician's Roll"] = set_combine(sets.precast.CorsairRoll, {body="Chasseur's Frac +3"})
    sets.precast.CorsairRoll["Allies' Roll"] = set_combine(sets.precast.CorsairRoll, {hands="Chasseur's Gants +3"})


-- ### Quick Draw Sets ###
	sets.precast.CorsairShot = {
		ammo="Hauksbok Bullet",
		head="Nyame Helm", --(Ikenga's Hat, Aug. to R30)
		body="Lanun Frac +4",
		hands={ name="Carmine Fin. Ga. +1", augments={'Rng.Atk.+20','"Mag.Atk.Bns."+12','"Store TP"+6',}},
		legs="Nyame Flanchard",
		feet="Lanun Bottes +4",
		neck="Baetyl Pendant",
		waist="Eschan Stone", --(Skyrmir Belt +1)
		left_ear="Moonshade Earring", --(Crematio Earring)
		right_ear="Friomisi Earring",
		left_ring="Shiva Ring +1", --(Fenrir Ring +1)
		right_ring="Dingir Ring",
		back={ name="Camulus's Mantle", augments={'AGI+20','Mag. Acc+20 /Mag. Dmg.+20','AGI+10','Weapon skill damage +10%','Mag. Evasion+15',}}, --(Ambu Cape: AGI +30, M.Acc/M.Dmg +20, MAB +10, DT -5)
	}

	sets.precast.CorsairShot.Resistant = set_combine(sets.precast.CorsairShot, {
		ammo="Animikii Bullet",
		head="Laksa. Tricorne +3", --(Upgrade to +4)
		body="Chasseur's Frac +3",
		hands="Laksa. Gants +3", --(Upgrade to +4)
		legs="Chas. Culottes +3",
		feet="Chass. Bottes +3",
		neck="Null Loop",
		waist="Null Belt",
		left_ear="Alabaster Earring", 
		right_ear={ name="Chas. Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Crit.hit rate+5',}},
		left_ring="Regal Ring",
		right_ring="Metamor. Ring +1",
		back="Null Shawl",
	})
	
	sets.precast.CorsairShot.Fodder = set_combine(sets.precast.CorsairShot, {feet="Chass. Bottes +4"})
		
  -- Specific Quickdraw shots
	sets.precast.CorsairShot['Dark Shot'] = set_combine(sets.precast.CorsairShot.Resistant, {})
	sets.precast.CorsairShot['Light Shot'] = set_combine{sets.precast.CorsairShot.Resistant, {}}


-- ### Ranged preshot gear ###
	sets.precast.RA = { --DT -15 [PDT -18], Rapid Shot +18, Snapshot +70
		head="Ikenga's Hat", --Snapshot +6 (Aug. to R30)
		body="Oshosi Vest +1", --Snapshot +14 
		hands="Lanun Gants +3", --Snapshot +13
		legs={ name="Adhemar Kecks +1", augments={'AGI+12','"Rapid Shot"+13','Enmity-6',}}, --Rapid Shot +13, Snapshot +10
		feet="Meg. Jam. +2", --PDT -3, Snapshot +10
		neck={ name="Comm. Charm +2", augments={'Path: A',}}, --Snapshot +4
		waist="Yemaya Belt", --Rapid Shot +4
		left_ear="Alabaster Earring", --DT -5
		right_ear="Eabani Earring", --Eva. +15, M.Eva +8
		left_ring="Murky Ring", --DT -10
		right_ring="Crepuscular Ring", --Snapshot +3
		back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','AGI+10','"Snapshot"+10','Damage taken-5%',}}, --Snapshot +10
	}
	
	sets.precast.RA.Flurry = set_combine(sets.precast.RA, { --Rapid Shot +67, Snapshot +45
		head="Chass. Tricorne +3", --Rapid Shot +18
		body="Laksa. Frac +3", --Rapid Shot +20 (Upgrade to +4)
		hands={ name="Carmine Fin. Ga. +1", augments={'Rng.Atk.+20','"Mag.Atk.Bns."+12','"Store TP"+6',}}, --Rapid Shot +11, Snapshot +8
	})
	
	sets.precast.RA.Flurry2 = set_combine(sets.precast.RA, {})


-- ### Step & Waltz sets for /DNC ###
	sets.precast.Steps = { --Base Acc 1508
		head="Chass. Tricorne +3",
		body="Chasseur's Frac +3",
		hands="Chasseur's Gants +3",
		legs="Chas. Culottes +3",
		feet="Chass. Bottes +3",
		neck="Null Loop",
		waist="Null Belt",
		left_ear="Alabaster Earring",
		right_ear={ name="Chas. Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Crit.hit rate+5',}},
		left_ring="Cacoethic Ring +1",
		right_ring="Chirich Ring +1",
		back="Null Shawl",
	}
	
	sets.precast.Waltz = { --DT -41, Waltz pot. +31%
		head="Nyame Helm", --DT -7
		body="Passion Jacket", --Waltz pot. +13%
		hands="Nyame Gauntlets", --DT -7
		legs="Dashing Subligar", --Waltz pot. +10%
		feet="Rawhide Boots", --Waltz pot. +8%
		neck="Unmoving Collar +1",
		waist="Plat. Mog. Belt", --DT -7
		left_ear="Alabaster Earring", --DT -5
		right_ear="Handler's Earring", --(Hoxne Earring)
		left_ring="Murky Ring", --DT -10
		right_ring="Metamor. Ring +1", 
		back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','AGI+10','"Snapshot"+10','Damage taken-5%',}}, --DT -5 (Ambu Cape: CHA +30, Eva./M.Eva +20, Waltz pot. +10%, DT -5)
	}
	
	sets.precast.Waltz['Healing Waltz'] = {}	
	sets.Self_Waltz = set_combine(sets.precast.waltz, {head="Mummu Bonnet +2"})
    
	
------------------------------------------------------------------------------------------------------------------- 
-- Midcast Sets
-------------------------------------------------------------------------------------------------------------------
-- ### Fast recast set ###
	sets.midcast.FastRecast = sets.precast.FC
   
  -- Fast recast for specific spells
	sets.Cure_Received = {waist="Gishdubar Sash"}
    sets.midcast.Utsusemi = sets.midcast.FastRecast

-- ### Dark Magic spells (used for /DRK Aminon only) ###
	sets.midcast['Dark Magic'] = {
		main={ name="Rostam", augments={'Path: B',}},
		sub={ name="Rostam", augments={'Path: A',}},
		range="Fomalhaut",
		ammo="Animikii Bullet",
		head="Laksa. Tricorne +3",
		body="Chasseur's Frac +3",
		hands="Laksa. Gants +3",
		legs="Chas. Culottes +3",
		feet="Chass. Bottes +3",
		neck="Null Loop",
		waist="Null Belt",
		left_ear="Alabaster Earring",
		right_ear={ name="Chas. Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Crit.hit rate+5',}},
		left_ring="Regal Ring", 
		right_ring="Metamor. Ring +1", --(Stikini Ring +1)
		back="Null Shawl",
	}


-- ### Midshot Gear ###
  -- Ranged Attack, Normal
	sets.midcast.RA = { --Base R.Acc 1509, DT -36/50, Store TP +98
        ammo="Chrono Bullet", 
		head="Malignance Chapeau", --DT -6, Store TP +8
		body="Malignance Tabard", --DT -9, Store TP +11
		hands="Malignance Gloves", --DT -5, Store TP +12
		legs="Chas. Culottes +3", --DT -12, Store TP +12
		feet="Malignance Boots", --DT -4, Store TP +9
		neck="Iskur Gorget" --Store TP +8
		waist="Yemaya Belt", --Store TP +4
		left_ear="Dedition Earring", --Store TP +8
		right_ear="Telos Earring", --Store TP +5
		left_ring="Chirich Ring +1", --Store TP +6
		right_ring="Crepuscular Ring", --Store TP +5
		back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','Rng.Acc.+10','"Store TP"+10','Mag. Evasion+15',}}, --Store TP +10
	}

  -- Ranged Attack, Accuracy 
    sets.midcast.RA.Acc = set_combine(sets.midcast.RA, { --Base R.Acc 1534, DT -41/50, Store TP +84
		left_ear="Beyla Earring",
		left_ring="Cacoethic Ring +1",
	})
	
  -- Ranged Attack, Full Accuracy
	sets.midcast.RA.FullAcc = set_combine(sets.midcast.RA.Acc, { --Base R.Acc 1644, DT --44/50, Store TP +57
		head="Chass. Tricorne +3", --DT -10
		body="Chasseur's Frac +3", --DT -13
		hands="Malignance Gloves", --DT -5, Store TP +12
		legs="Chas. Culottes +3", --DT -12, Store TP +12
		feet="Malignance Boots", --DT -4, Store TP +9 
		neck="Iskur Gorget" --Store TP +8
		waist="Yemaya Belt", --Store TP +4
		left_ear="Beyla Earring",
		right_ear={ name="Chas. Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Crit.hit rate+5',}},
		left_ring="Cacoethic Ring +1",
		right_ring="Crepuscular Ring", --Store TP +5
		back="Null Shawl", --Store TP +7
	})
	

-- ### Extra ramged sets, applied on top of ranged attacks ###t
	sets.buff['Triple Shot'] = set_combine(sets.midcast.RA, {
		head="Oshosi Mask +1", --Triple Shot +5, Triple Shot Dmg +13
		body="Chasseur's Frac +3", --Triple Shot +14
		hands="Lanun Gants +3", --Triple Shot: Occ. becomes Quad Shot
		legs="Osh. Trousers +1", --Triple Shot +6
		feet="Osh. Leggings +1", --Triple Shot +3
	})
	

-------------------------------------------------------------------------------------------------------------------
-- Idle & Resting sets
-------------------------------------------------------------------------------------------------------------------
-- ### Base idle set ###   
	sets.idle = { --DT -50, Regen +15
		head="Chass. Tricorne +3", --DT -10 (Null Masque)
		body="Chasseur's Frac +3", --DT -13
		hands="Meg. Gloves +2", --Set (2-piece): Regen +3
		legs="Chas. Culottes +3", --DT -12
		feet="Meg. Jam. +2", 
		neck="Bathy Choker +1", --Regen +3
		waist="Null Belt", --Regen +3
		left_ear="Alabaster Earring", --DT -5
		right_ear="Infused Earring", --Regen +1
		left_ring="Murky Ring", --DT -10
		right_ring="Chirich Ring +1", --Regen +2
		back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','Rng.Acc.+10','"Store TP"+10','Mag. Evasion+15',}}, --(Ambu Cape: FC +10, Regen +5)
	}

  -- Refresh idle set
	sets.idle.Refresh = set_combine(sets.idle, {neck="Sybil Scarf"})
  
  -- Regain idle set
	sets.idle.Regain = set_combine(sets.idle, {})
  
  -- Regen idle set
	sets.idle.Regen = set_combine(sets.idle, { --DT -5 [PDT -31], Regen +23
		head="Meghanada Visor +2", --PDT -5, Set (5-pieces): Regen +12 (Null Masque)
		body="Meg. Cuirie +2", --PDT -8
		legs="Meg. Chausses +2", --PDT -6
		left_ring="Chirich Ring +1", --Regen +2
	}) 


-- ### Resting set ###
	sets.Resting = { --Regen +20
		head="Meghanada Visor +2", --Set: Regen +12 (Null Masque)
		body="Meg. Cuirie +2",
		hands="Meg. Gloves +2",
		legs="Meg. Chausses +2",
		feet="Meg. Jam. +2",
		neck="Bathy Choker +1", --Regen +3
		waist="Null Belt", --Regen +3
		left_ear="Alabaster Earring", --DT -5
		right_ear="Infused Earring", --Regen +1
		left_ring="Chirich Ring +1", --Regen +2
		right_ring="Chirich Ring +1", --Regen +2
		back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','Rng.Acc.+10','"Store TP"+10','Mag. Evasion+15',}}, --(Ambu Cape: FC +10, Regen +5)
	}


-------------------------------------------------------------------------------------------------------------------
-- Defense Sets
-------------------------------------------------------------------------------------------------------------------
-- ### Physical damage taken ###
    sets.defense.PDT = { --DT -50
        head="Malignance Chapeau", --DT -6
		body="Malignance Tabard", --DT -9
		hands="Malignance Gloves", --DT -5
		legs="Malignance Tights", --DT -7
		feet="Malignance Boots", --DT -4
		neck="Loricate Torque +1", --DT -6
		waist="Null Belt", --Eva. +30
		left_ear="Alabaster Earring", --DT -5
		right_ear="Eabani Earring", --Eva. +15
		left_ring="Murky Ring", --DT -10
		right_ring="Warden's Ring", --PDT -3, Enemy crit. hit rate -5%, Resist Death +10 
		back="Null Shawl", --Eva. +50
	}

  -- Magical damage taken
    sets.defense.MDT = set_combine(sets.defense.PDT, {
		head="Nyame Helm", --DT -7
		body="Nyame Mail", --DT -9
		hands="Nyame Gauntlets", --DT -7
		legs="Nyame Flanchard", --DT -8
		feet="Nyame Sollerets", --DT -7
		neck="Warder's Charm +1", --Elem. resist +20, Occ. absorbs magic dmg. taken
		waist="Carrier's Sash", --Elem. resist +15
		right_ear="Arete del Luna", --Light resist +15~25 (Aug. to +1, R15)
		right_ring="Archon Ring", --Occ. annuls severe magic dmg. taken
	})
	
  -- Magic Evasion
	sets.defense.MEVA = set_combine(sets.defense.MDT, {
		right_ear="Eabani Earring", 
		left_ring="Vengeful Ring",
		back="Null Shawl",
	})
	
-- ### Misc. defensive sets ###
  -- Kiting
    sets.Kiting = {right_ring="Shneddick Ring"}
	
	
-------------------------------------------------------------------------------------------------------------------
-- Offensive Sets
-------------------------------------------------------------------------------------------------------------------
-- ### Engaged sets, single wield ###
    sets.engaged = { --Base Acc. 1303, DT -24, DA +19, TA +5, Store TP +80
		head="Malignance Chapeau", --DT -6, Store TP +8
		body="Malignance Tabard", --DT -9, Store TP +11
		hands="Malignance Gloves", --DT -5, Store TP +12
		legs={ name="Samnuha Tights", augments={'STR+10','DEX+10','"Dbl.Atk."+3','"Triple Atk."+3',}}, --DA +3, TA +3, Store TP +7
		feet="Malignance Boots", --DT -4, Store TP +9
		neck="Iskur Gorget", --Store TP +8
		waist="Sailfi Belt +1", --DA +5, TA +2
		left_ear="Dedition Earring", --Store TP +8
		right_ear="Telos Earring", --DA +1, Store TP +5
		left_ring="Petrov Ring", --DA +1, Store TP +5
		right_ring="Epona's Ring", --DA +3, TA +3
		back="Null Shawl", --DA +7, Store TP +7
	}
	
    sets.engaged.Acc = set_combine(sets.engaged, { --Base acc. 1341, DT -29, DA +15, TA +2, Store TP +74
		left_ear="Alabaster Earring", --DT -5
		left_ring="Chirich Ring +1", --Store TP +6
		right_ring="Chirich Ring +1", --Store TP +6
	})
	
	sets.engaged.FullAcc = set_combine(sets.engaged, { --Base acc. 1473, DT -46, DA +8, Store TP +70
		legs="Chas. Culottes +3", --DT -12, Store TP +12
		neck="Null Loop", --DT -5, Acc. +50
		waist="Null Belt", --Acc. +30
		left_ear="Alabaster Earring", --DT -5, Acc. +10 (Aug. to R30)
		left_ring="Cacoethic Ring +1", --Acc. +11 (Aug. to R15)
	})
    
	sets.engaged.Fodder = set_combine(sets.engaged, { --Base acc. 1272, DT -4, DA +19, TA +20, Store TP +56
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}}, --TA +4
		body={ name="Adhemar Jacket +1", augments={'DEX+12','AGI+12','Accuracy+20',}}, --TA +4
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}}, --TA +4, Store TP +7
	})
	
	sets.engaged.DT = set_combine(sets.engaged, { --Base acc. 1377, DT -50, DA +16, TA +5, Store TP +72
		legs="Chas. Culottes +3", --DT -12, Store TP +12
		left_ear="Alabaster Earring", --DT -5
		left_ring="Murky Ring", --DT -10
	})
	
	sets.engaged.DT.Acc = set_combine(sets.engaged.DT, { --Base acc. 1393, DT -50, DA +13, TA +2, Store TP +78 
		right_ring="Chirich Ring +1", --Store TP +6
	})
	
	sets.engaged.DT.FullAcc = set_combine(sets.engaged.DT, { --Base acc. 1463, DT -50, DA +10, Store TP +70
		neck="Null Loop", --DT -5, Acc. +50
		waist="Null Belt", --Acc. +30
	})
	
	
-- ### Engaged sets, Dual Wield ###
    sets.engaged.DW = { --Base Acc. 1303, DT -24, DA +14, TA +6, Store TP +79, Dual-Wield +11
		head="Malignance Chapeau", --DT -6, Store TP +8
		body="Malignance Tabard", --DT -9, Store TP +11
		hands="Malignance Gloves", --DT -5, Store TP +12
		legs={ name="Samnuha Tights", augments={'STR+10','DEX+10','"Dbl.Atk."+3','"Triple Atk."+3',}}, --DA +3, TA +3, Store TP +7
		feet="Malignance Boots", --DT -4, Store TP +9
		neck="Iskur Gorget", --Store TP +8
		waist="Reiki Yotai", --Store TP +4, Dual-Wield +7
		left_ear="Dedition Earring", --Store TP +8
		right_ear="Eabani Earring", --Dual-Wield +4
		left_ring="Petrov Ring", --DA +1, Store TP +5
		right_ring="Epona's Ring", --DA +3, TA +3
		back="Null Shawl", --DA +7, Store TP +7
	}
	
    sets.engaged.DW.Acc = set_combine(sets.engaged.DW, { --Base acc. 1341, DT -29, DA 10, TA +3, Store TP +78, Dual-Wield +11
		left_ear="Alabaster Earring", --DT -5
		left_ring="Chirich Ring +1", --Store TP +6
		right_ring="Chirich Ring +1", --Store TP +6
	})
	
	sets.engaged.DW.FullAcc = set_combine(sets.engaged.DW.Acc, { --Base acc. 1391, DT -34, DA +10, TA +3, Store TP +70, Dual-Wield +11
		neck="Null Loop", --DT -5, Acc. +50
	})
	
	sets.engaged.DW.Fodder = set_combine(sets.engaged.DW, { --Base acc. 1290, DT -4, DA +15, TA +18, Store TP +60, Dual-Wield +13 
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}}, --TA +4
		body={ name="Adhemar Jacket +1", augments={'DEX+12','AGI+12','Accuracy+20',}}, --TA +4, Dual-Wield +6
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}}, --TA +4, Store TP +7
		right_ear="Telos Earring", --DA +1, Store TP +5
	})
	
    sets.engaged.DT.DW = set_combine(sets.engaged.DW, {
		legs="Chas. Culottes +3", --DT -12, Store TP +12
		left_ear="Alabaster Earring", --DT -5
		left_ring="Murky Ring", --DT -10
	})
	
	sets.engaged.DT.DW.Acc = set_combine(sets.engaged.DT.DW, {
		right_ring="Chirich Ring +1", --Store TP +6
	})
	
	sets.engaged.DT.DW.FullAcc = set_combine(sets.engaged.DT.DW, {
		neck="Null Loop", --DT -5, Acc. +50
	})
	
		
-- ### Extra melee modes applied on top of melee sets ###
	sets.DWMid = {
		waist="Reiki Yotai", --Store TP +4, Dual-Wield +7
		right_ear="Eabani Earring", --Dual-Wield +4
		back={ name="Camulus's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dual Wield"+10','Phys. dmg. taken-10%',}}, --Dual-wield +10
	}
	
	sets.DWMax = {}
	
	sets.SubtleBlow = {
		head="Volte Tiara", --Subtle Blow +6
		body="Volte Brais", --Subtle Blow +10
		neck="Bathy Choker +1", --Subtle Blow +11
		left_ear="Digni. Earring", --Subtle Blow +5
		left_ring="Chirich Ring +1", --Subtle Blow +10
		right_ring="Chirich Ring +1", --Subtle Blow +10
	}
	
---------------------------------------------------------------------------------------------------------------
-- Weapon & weaponskill sets
---------------------------------------------------------------------------------------------------------------
-- ### Weapon sets ###
	sets.weapons.Savage = {main="Naegling", sub="Gleti's Knife", range="Ataktos"}
	 sets.weapons.SavageShield = {main="Naegling", sub="Nusku Shield", range="Ataktos"}
	sets.weapons.LeadenSalute = main={ name="Rostam", augments={'Path: A',}}, sub="Tauret", range="Death Penalty"}
	 sets.weapons.LeadenShield = main={ name="Rostam", augments={'Path: A',}}, sub="Nusku Shield", range="Death Penalty"}
	sets.weapons.HotShot = {main="Naegling", sub="Tauret", range="Fomalhaut"}
	sets.weapons.LastStand = {main="Crepuscular Knife", sub="Gleti's Knife", range="Fomalhaut"}
	sets.weapons.Wildfire = {main="Naegling", sub="Tauret", range="Death Penalty"}
	sets.weapons.Aeolian = {main="Tauret", sub="Naegling", range="Ataktos"}
	sets.weapons.Evisceration = {main="Tauret", sub="Gleti's Knife", range="Earp"}
	
-- ### Default weaponskill gear ###
    sets.precast.WS = { --DT -31, DA +16, TA +2, WS Acc. +10, WSD +71, TP Bonus +250
		--ammo="Bayoux Bullet",
        head="Nyame Helm", --DT -7, DA +3, WSD +9
		body="Nyame Mail", --DT -9, DA +3, WSD +10
		hands="Chasseur's Gants +3", --WSD +12
		legs="Nyame Flanchard", --DT -8, DA +3, WSD +9
		feet="Nyame Sollerets", --DT -7, DA +2, WSD +8
		neck="Rep. Plat. Medal", 
		waist="Sailfi Belt +1", --DA +5, TA +2
		left_ear="Moonshade Earring", --TP Bonus +250
		right_ear="Ishvara Earring", --WSD +3 (Hoxne Earring, MR 6+)
		left_ring="Cornelia's Ring", --WS Acc. +10, WSD +10
		right_ring="Regal Ring",
		back={ name="Camulus's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Mag. Evasion+15',}}, --WSD +10 (Ambu Cape: STR +30, Acc./Atk. +20, WSD +10, DT -5)
    }

    sets.precast.WS.Acc = set_combine(sets.precast.WS, {})
	sets.precast.WS.FullAcc = set_combine(sets.precast.WS.Acc, {})
	sets.precast.WS.PDL = set_combine(sets.precast.WS, {
		head="Malignance Chapeau", --(Clem. Somen, Aug. to R30)
		body="Ikenga's Vest", --(Aug. to R30)
		feet="Lanun Bottes +4",
		neck={ name="Comm. Charm +2", augments={'Path: A',}},
		right_ring="Sroda Ring",
	})
	
	sets.precast.WS.DT = set_combine(sets.precast.WS, { --DT -48, DA +18, TA +2, WSD +54
		hands="Nyame Gauntlets", --DT -7, DA +2, WSD +8
		left_ring="Murky Ring", --DT -10 (Aug. to R30)
	})
	
	sets.precast.WS.DT.Acc = set_combine(sets.precast.WS.DT, {})
	sets.precast.WS.DT.FullAcc = set_combine(sets.precast.WS.DT.Acc, {})
	sets.precast.WS.DT.PDL = set_combine(sets.precast.WS.DT, {
		neck={ name="Comm. Charm +2", augments={'Path: A',}},
		right_ring="Sroda Ring", 
	})


-- ### Dagger Weaponskills ###
  -- Aeolian Edge
	sets.precast.WS['Aeolian Edge'] = set_combine(sets.precast.WS, {
		ammo="Hauksbok Bullet",
		body="Lanun Frac +4",
		hands="Nyame Gauntlets",
		feet="Lanun Bottes +4",
		neck="Baetyl Pendant",
		waist="Orpheus's Sash",
		right_ear="Friomisi Earring",
		left_ring="Cornelia's Ring",
		back={ name="Camulus's Mantle", augments={'AGI+20','Mag. Acc+20 /Mag. Dmg.+20','AGI+10','Weapon skill damage +10%','Mag. Evasion+15',}}, --(Ambu Cape: INT +30, M.Acc/M.Dmg +20, WSD +10, DT -5)
	})
	
	sets.precast.WS['Aeolian Edge'].DT = set_combine(sets.precast.WS.DT, {
		left_ring="Murky Ring", --DT -10 (Aug. to R30)
	})
	
    --Evisceration
	sets.precast.WS['Evisceration'] = set_combine(sets.precast.WS, {
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body="Mummu Jacket +2", --(Clemency Haramaki, Aug. to R30)
		hands="Mummu Wrists +2", --(Clemency Kote, Aug. to R30)
		legs="Mummu Kecks +2", --(Clemency Haidate, Aug. to R30)
		feet="Mummu Gamash. +2", --(Clemency Sune-Ate, Aug. to R30)
		neck="Fotia Gorget",
		waist="Fotia Belt",
		left_ear="Odr Earring",
		right_ear="Mache Earring +1", --(Hoxne Earring)
		left_ring="Begrudging Ring",
		back={ name="Camulus's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}, --(Ambu Cape: DEX +30, Acc./Atk. +20, Crit. hit rate +10%, DT -5)
	})
	
	sets.precast.WS['Evisceration'].Acc = set_combine(sets.precast.WS.Acc, sets.precast.WS['Evisceration'], {})
	sets.precast.WS['Evisceration'].FullAcc = set_combine(sets.precast.WS.FullAcc, sets.precast.WS['Evisceration'], {})
	sets.precast.WS['Evisceration'].PDL = set_combine(sets.precast.WS.PDL, sets.precast.WS['Evisceration'], {
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}}, --(Clemency Somen)
	})
	
	sets.precast.WS['Evisceration'].DT = set_combine(sets.precast.WS.DT, {})
	sets.precast.WS['Evisceration'].DT.Acc = set_combine(sets.precast.WS.DT.Acc, sets.precast.WS['Evisceration'].DT, {})
	sets.precast.WS['Evisceration'].DT.FullAcc = set_combine(sets.precast.WS.DT.FullAcc, sets.precast.WS['Evisceration'].DT, {})
	sets.precast.WS['Evisceration'].DT.PDL = set_combine(sets.precast.WS.DT.PDL, sets.precast.WS['Evisceration'].DT, {
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}}, --(Clemency Somen)
	})

-- ### Gun Weaponskills ###
  -- Hot Shot
    sets.precast.WS['Hot Shot'] = set_combine(sets.precast.WS, {})
	sets.precast.WS['Hot Shot'].Acc = set_combine(sets.precast.WS.Acc, sets.precast.WS['Hot Shot'], {})
	sets.precast.WS['Hot Shot'].FullAcc = set_combine(sets.precast.WS.FullAcc, sets.precast.WS['Hot Shot'], {})
	sets.precast.WS['Hot Shot'].PDL = set_combine(sets.precast.WS.PDL, sets.precast.WS['Hot Shot'], {})
	sets.precast.WS['Hot Shot'].DT = set_combine(sets.precast.WS.DT, {})
	sets.precast.WS['Hot Shot'].DT.Acc = set_combine(sets.precast.WS.DT.Acc, sets.precast.WS['Hot Shot'].DT, {})
	sets.precast.WS['Hot Shot'].DT.FullAcc = set_combine(sets.precast.WS.DT.FullAcc, sets.precast.WS['Hot Shot'].DT, {})
	sets.precast.WS['Hot Shot'].DT.PDL = set_combine(sets.precast.WS.DT.PDL, sets.precast.WS['Hot Shot'].DT, {})

  -- Last Stand
    sets.precast.WS['Last Stand'] = set_combine(sets.precast.WS, {})
	sets.precast.WS['Last Stand'].Acc = set_combine(sets.precast.WS.Acc, sets.precast.WS['Last Stand'], {})
	sets.precast.WS['Last Stand'].FullAcc = set_combine(sets.precast.WS.FullAcc, sets.precast.WS['Last Stand'], {})
	sets.precast.WS['Last Stand'].PDL = set_combine(sets.precast.WS.PDL, sets.precast.WS['Last Stand'], {})
	sets.precast.WS['Last Stand'].DT = set_combine(sets.precast.WS.DT, {})
	sets.precast.WS['Last Stand'].DT.Acc = set_combine(sets.precast.WS.DT.Acc, sets.precast.WS['Last Stand'].DT, {})
	sets.precast.WS['Last Stand'].DT.FullAcc = set_combine(sets.precast.WS.DT.FullAcc, sets.precast.WS['Last Stand'].DT, {})
	sets.precast.WS['Last Stand'].DT.PDL = set_combine(sets.precast.WS.DT.PDL, sets.precast.WS['Last Stand'].DT, {})
	
  -- Leaden Salute
	sets.precast.WS['Leaden Salute'] = set_combine(sets.precast.WS, { --DT -15, WSD +39
		ammo="Living Bullet", --MAB +35
		head="Pixie Hairpin +1", --Dark ele. MAB +27
		body="Lanun Frac +4", --MAB +64
		hands="Nyame Gauntlets", --DT -7, MAB +30, WSD +8
		legs="Nyame Flanchard", --DT -8, MAB +30, WSD +9
		feet="Lanun Bottes +4", --MAB +58, WSD +12
		neck={ name="Comm. Charm +2", augments={'Path: A',}}, --M.Dmg +25, MAB +7
		waist="Eschan Stone", --MAB +7 (Skyrmir Cord +1)
		left_ear="Moonshade Earring", --TP Bonus +250
		right_ear="Friomisi Earring", --MAB +10
		left_ring="Dingir Ring", --MAB +10
		right_ring="Archon Ring", --Dark ele. M.Atk/M.Acc +5
		back={ name="Camulus's Mantle", augments={'AGI+20','Mag. Acc+20 /Mag. Dmg.+20','AGI+10','Weapon skill damage +10%','Mag. Evasion+15',}}, --WSD +10
	})
	
	sets.precast.WS['Leaden Salute'].DT = set_combine(sets.precast.WS.DT, {
		left_ear="Alabaster Earring",
		left_ring="Murky Ring",
	})

  -- Terminus
	sets.precast.WS['Terminus'] = set_combine(sets.precast.WS, {})
	sets.precast.WS['Terminus'].Acc = set_combine(sets.precast.WS.Acc, sets.precast.WS['Terminus'], {})
	sets.precast.WS['Terminus'].FullAcc = set_combine(sets.precast.WS.FullAcc, sets.precast.WS['Terminus'], {})
	sets.precast.WS['Terminus'].PDL = set_combine(sets.precast.WS.PDL, sets.precast.WS['Terminus'], {})
	sets.precast.WS['Terminus'].DT = set_combine(sets.precast.WS.DT, {})
	sets.precast.WS['Terminus'].DT.Acc = set_combine(sets.precast.WS.DT.Acc, sets.precast.WS['Terminus'].DT, {})
	sets.precast.WS['Terminus'].DT.FullAcc = set_combine(sets.precast.WS.DT.FullAcc, sets.precast.WS['Terminus'].DT, {})
	sets.precast.WS['Terminus'].DT.PDL = set_combine(sets.precast.WS.DT.PDL, sets.precast.WS['Terminus'].DT, {})
	
  -- Wildfire
	sets.precast.WS['Wildfire'] = set_combine(sets.precast.WS, {})
	sets.precast.WS['Wildfire'].DT = set_combine(sets.precast.WS.DT, {})


-- ### Sword Weaponskills ###
  -- Requiescat
    sets.precast.WS['Requiescat'] = set_combine(sets.precast.WS, {})
	sets.precast.WS['Requiescat'].Acc = set_combine(sets.precast.WS.Acc, sets.precast.WS['Requiescat'], {})
	sets.precast.WS['Requiescat'].FullAcc = set_combine(sets.precast.WS.FullAcc, sets.precast.WS['Requiescat'], {})
	sets.precast.WS['Requiescat'].PDL = set_combine(sets.precast.WS.PDL, sets.precast.WS['Requiescat'], {})
	sets.precast.WS['Requiescat'].DT = set_combine(sets.precast.WS.DT, {})
	sets.precast.WS['Requiescat'].DT.Acc = set_combine(sets.precast.WS.DT.Acc, sets.precast.WS['Requiescat'].DT, {})
	sets.precast.WS['Requiescat'].DT.FullAcc = set_combine(sets.precast.WS.DT.FullAcc, sets.precast.WS['Requiescat'].DT, {})
	sets.precast.WS['Requiescat'].DT.PDL = set_combine(sets.precast.WS.DT.PDL, sets.precast.WS['Requiescat'].DT, {})
	
  -- Savage Blade
	sets.precast.WS['Savage Blade'] = set_combine(sets.precast.WS, {})
	sets.precast.WS['Savage Blade'].Acc = set_combine(sets.precast.WS.Acc, sets.precast.WS['Savage Blade'], {})
	sets.precast.WS['Savage Blade'].FullAcc = set_combine(sets.precast.WS.FullAcc, sets.precast.WS['Savage Blade'], {})
	sets.precast.WS['Savage Blade'].PDL = set_combine(sets.precast.WS.PDL, sets.precast.WS['Savage Blade'], {})
	sets.precast.WS['Savage Blade'].DT = set_combine(sets.precast.WS.DT, {})
	sets.precast.WS['Savage Blade'].DT.Acc = set_combine(sets.precast.WS.DT.Acc, sets.precast.WS['Savage Blade'].DT, {})
	sets.precast.WS['Savage Blade'].DT.FullAcc = set_combine(sets.precast.WS.DT.FullAcc, sets.precast.WS['Savage Blade'].DT, {})
	sets.precast.WS['Savage Blade'].DT.PDL = set_combine(sets.precast.WS.DT.PDL, sets.precast.WS['Savage Blade'].DT, {})
	
	
-- ### Swaps when using WS at 3000 TP ###
	sets.MaxTP = {left_ear="Lugra Earring +1"}
	sets.AccMaxTP = {}
 
 
-------------------------------------------------------------------------------------------------------------------
-- Miscelaneous Sets
-------------------------------------------------------------------------------------------------------------------
-- ### Auto-equip and use bullet pouch when primary ammo is low ###
	sets.BulletPouch = {waist="Chr. Bul. Pouch"}

-- ### Gear equiped when critical debuffs are applied ###
	sets.buff.Doom = set_combine(sets.buff.Doom, {neck="Nicander's Necklace", waist="Gishdubar Sash"})
    	
-- ### Treasure Hunter gear ###
	sets.TreasureHunter = set_combine(sets.TreasureHunter, {
		body="Volte Jupon",
		right_ring="Hoxne Ring",
	})
end

-------------------------------------------------------------------------------------------------------------------
-- Miscelaneous
-------------------------------------------------------------------------------------------------------------------
	-- Selects default macro book on initial load or subjob change.
	function select_default_macro_book()
		set_macro_page(1, 17)
	end

--------------------------------------
--AutoWS when a specific weapon set is selected
--------------------------------------
	autows_list = {
		['Default']='Savage Blade',
		['Savage']='Savage Blade',
		['LeadenSalute']='Leaden Salute',
		['HotShot']='Hot Shot',
		['LastStand']='Last Stand',
		['Wildfire']='Wildfire',
		['Aeolian']='Aeolian Edge',
		['Evisceration']='Evisceration',
	}