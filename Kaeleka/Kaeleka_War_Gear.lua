function user_job_setup()
	-- Options: Override default values
    state.OffenseMode:options('Normal', 'Acc', 'FullAcc', 'Fodder')
    state.WeaponskillMode:options('Match', 'Normal', 'Acc', 'FullAcc', 'PDL')
    state.HybridMode:options('Normal', 'DT', 'Hoxne')
    state.PhysicalDefenseMode:options('PDT')
    state.MagicalDefenseMode:options('MDT')
	state.ResistDefenseMode:options('MEVA')
	state.IdleMode:options('Normal', 'Regen', 'Refresh', 'Sphere', 'Reraise')
    state.ExtraMeleeMode = M{['description']='Extra Melee Mode', 'None', 'DWMid', 'DWMax', 'SubtleBlow'}
	state.Weapons:options('Naegling', 'Loxotic', 'Chango', 'AgwuClaymore', 'ShiningOne', 'DualSavage', 'ProcDagger', 'ProcSword', 'ProcGreatSword', 'ProcKatana', 'ProcScythe', 'ProcPolearm', 'ProcGreatKatana', 'ProcClub', 'ProcStaff')

	-- Additional local binds
	send_command('bind ^` input /ja "Hasso" <me>')
	send_command('bind !` input /ja "Seigan" <me>')
	send_command('bind @` gs c cycle SkillchainMode')
	send_command('bind !r gs c weapons Sword;gs c update')

	--Ikenga_axe_bonus = 300  -- It is 300 at R25. Uncomment if you need to manually adjust because you are using below R25 or above
	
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
	sets.precast.JA['Aggressor'] = {head="Pumm. Mask +4", body="Agoge Lorica +3"} --(Upgrade to +4)
	sets.precast.JA['Berserk'] = {body="Pummeler's Lorica +3", feet="Agoge Calligae +3", back="Cichol's Mantle"} --(Upgrade to +4)
	sets.precast.JA['Blood Rage'] = {body="Boii Lorica +3"} 
	sets.precast.JA['Brazen Rush'] = {}
	sets.precast.JA['Mighty Strikes'] = {head="Agoge Mufflers +3"} --(Upgrade to +4)
	sets.precast.JA['Defender'] = {hands="Agoge Mufflers +3"} --(Upgrade to +4)
	sets.precast.JA['Provoke'] = set_combine(sets.Enmity, {})
	sets.precast.JA['Restraint'] = {hands="Boii Mufflers +3"}
	sets.precast.JA['Retaliation'] = {hands="Pummeler's Mufflers +3", feet="Boii Calligae +3"} --(Upgrade to +4)
	sets.precast.JA['Warcry'] = {head="Agoge Mask +3"} --(Upgrade to +4)
	sets.precast.JA["Warrior's Charge"] = {legs="Agoge Cuisses +3"} --(Upgrade to +4)
	sets.precast.JA['Tomahawk'] = {feet="Agoge Calligae +3", ammo="Thr. Tomahawk"} --(Upgrade to +4)

-- ### Enmity Set ###
    sets.Enmity = { --DT 25 [PDT -50/MDT -25], Enmity +93
		ammo="Sapience Orb",
		head="Pumm. Mask +4",
		body={ name="Souv. Cuirass +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',}},
		hands="Pumm. Mufflers +3",
		legs={ name="Souv. Diechlings +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',}},
		feet={ name="Souveran Schuhs +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',}},
		neck="Moonlight Necklace",
		waist="Flume Belt +1",
		left_ear="Alabaster Earring",
		right_ear="Friomisi Earring",
		left_ring="Petrov Ring",
		right_ring="Begrudging Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}, --(Ambu Cape: 
	}
	
	sets.passive.Twilight = {
		head="Twilight Helm", 
		--body="Twilight Mail",
	}
	
	
-- ### Fast cast sets ###
	sets.precast.FC = { --DT -32 [PDT -46/MDT -32], FC +37
		ammo="Sapience Orb",
		head="Sakpata's Helm",
		body="Sacro Breastplate",
		hands={ name="Leyline Gloves", augments={'Accuracy+15','Mag. Acc.+15','"Mag.Atk.Bns."+15','"Fast Cast"+3',}},
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
		neck="Voltsurge Torque",
		waist="Flume Belt +1",
		left_ear="Etiolation Earring",
		right_ear="Loquac. Earring",
		left_ring="Murky Ring",
		right_ring="Rahab Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
	}
	
  -- Fast cast sets / specific spells
    -- Utsusemi
	sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, {neck="Magoraga Beads"})
	

-- ### Flourish sets for /DNC ###
	sets.precast.Flourish1 = set_combine(sets.Enmity, {})
	sets.precast.Flourish2 = set_combine(sets.Enmity, {})


-- ### Waltz sets for /DNC ###
  -- Curing Waltz
	sets.precast.Waltz = { --CHA +314, DT -50, Waltz Pot. +10%
		ammo="Staunch Tathlum +1",
		head="Boii Mask +3",
		body="Nyame Mail",
		hands="Sakpata's Gauntlets",
		legs="Dashing Subligar",
		feet="Nyame Sollerets",
		neck="Unmoving Collar +1",
		waist="Flume Belt +1",
		left_ear="Alabaster Earring",
		right_ear="Handler's Earring",
		left_ring="Murky Ring",
		right_ring="Metamor. Ring +1",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}, --(Ambu Cape: CHA +30, Eva./M.Eva. +20, Waltz Pot. +10%, DT -5)
	}
	
	sets.precast.Waltz['Healing Waltz'] = {}

    
-- ### Step sets for /DNC ###
	sets.precast.Step = { --Base Acc. 1529, DT -24 [PDT -34/MDT -24]
		ammo="Seeth. Bomblet +1",
		head="Pumm. Mask +4",
		body="Tatena. Harama. +1",
		hands="Tatena. Gote +1",
		legs="Pumm. Cuisses +4",
		feet="Pumm. Calligae +4",
		neck="Null Loop",
		waist="Null Belt",
		left_ear="Alabaster Earring",
		right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+18','Mag. Acc.+18','Crit.hit rate+7','STR+11 VIT+11',}},
		left_ring="Regal Ring",
		right_ring="Chirich Ring +1",
		back="Null Shawl",
	}


------------------------------------------------------------------------------------------------------------------- 
-- MIDCAST SETS
-------------------------------------------------------------------------------------------------------------------
-- ### Fast recast ###
	sets.midcast.FastRecast = { --DT -32 [PDT -46/MDT -32], FC +37
		ammo="Sapience Orb",
		head="Sakpata's Helm",
		body="Sacro Breastplate",
		hands={ name="Leyline Gloves", augments={'Accuracy+15','Mag. Acc.+15','"Mag.Atk.Bns."+15','"Fast Cast"+3',}},
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
		neck="Voltsurge Torque",
		waist="Flume Belt +1",
		left_ear="Etiolation Earring",
		right_ear="Loquac. Earring",
		left_ring="Murky Ring",
		right_ring="Rahab Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
	}

  -- Fast reset for specific spells
	sets.midcast.Cure = {right_ring="Lebeche Ring"}
	sets.midcast.Utsusemi = set_combine(sets.midcast.FastRecast, {neck="Magoraga Beads"})
	
	sets.Self_Healing = {
		legs={ name="Souv. Diechlings +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',}},
		waist="Gishdubar Sash",
	}


-------------------------------------------------------------------------------------------------------------------
-- IDLE SETS
-------------------------------------------------------------------------------------------------------------------
-- ### Base Idle Set ###
	sets.idle = { --DT -40 [PDT -50/MDT -47], Regen +24
		ammo="Staunch Tathlum +1",
		head="Volte Salade", --(Null Masque)
		body="Sacro Breastplate",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
		neck="Bathy Choker +1",
		waist="Null Belt",
		left_ear="Alabaster Earring",
		right_ear="Infused Earring",
		left_ring="Murky Ring",
		right_ring="Chirich Ring +1",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}, --(Ambu Cape: FC +10, Regen +5)
	}
		
  -- Refresh set
	sets.idle.Refresh = set_combine(sets.idle, { --DT -40 [PDT -50/MDT -47], Regen +21, Refresh +1~3
		neck="Vim Torque +1",
	}) 
	
  -- Regain set
	sets.idle.Regain = set_combine(sets.idle, { --DT -40 [PDT -50/MDT -47], Regen +10, Sphere: Regain +5
		body="Makora Meikogai"
	})
	
  -- Regen set
	sets.idle.Regen = set_combine(sets.idle, { --Regen +27
		hands="Volte Moufles", 
		left_ring="Chirich Ring +1",
	})
	
	
-- ### Resting set ###
	sets.Resting = { --Regen +27
		ammo="Staunch Tathlum +1",
		head="Volte Salade",
		body="Sacro Breastplate",
		hands="Volte Moufles",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
		neck="Bathy Choker +1",
		waist="Null Belt",
		left_ear="Alabaster Earring",
		right_ear="Infused Earring",
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
	}
	
-------------------------------------------------------------------------------------------------------------------
-- DEFENSE SETS
-------------------------------------------------------------------------------------------------------------------
-- ### Damage taken sets ###
	sets.defense.PDT = {
		ammo="Eluder's Sachet",
		head="Sakpata's Helm",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
		neck="Loricate Torque +1",
		waist="Flume Belt +1",
		left_ear="Alabaster Earring",
		right_ear="Odnowa Earring +1",
		left_ring="Murky Ring",
		right_ring="Warden's Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
	}

	sets.defense.MDT = set_combine(sets.defense.PDT, {
		ammo="Staunch Tathlum +1",
		head="Nyame Helm",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
		neck="Warder's Charm +1",
		waist="Carrier's Sash",
		right_ear="Eabani Earring",
		right_ring="Archon Ring",
		back="Null Shawl",
	})
	
	sets.defense.MEVA = set_combine(sets.defense.MDT, {
		neck="Moonlight Necklace",
		waist="Null Belt",
		left_ear="Hearty Earring",
		right_ear="Eabani Earring",
		left_ring="Vengeful Ring",
		right_ring="Warden's Ring",
	})
	

-- ### Extra defensive/idle sets, applied on top of other sets ###
	sets.Kiting = {right_ring="Shneddick Ring"}
	--sets.Reraise = {head="Twilight Helm", body="Twilight Mail"}
	sets.buff.Doom = set_combine(sets.buff.Doom, {neck="Nicander's Necklace", waist="Gishdubar Sash"})
	sets.buff.Sleep = {neck="Vim Torque +1"}
	
	
-------------------------------------------------------------------------------------------------------------------
-- ENGAGED SETS
-------------------------------------------------------------------------------------------------------------------
-- ### Engaged set, single wield ###
	sets.engaged = { --Base Acc. 1327, Haste +25%, DT -23 [PDT -38/MDT -23], DA +72/TA +2/QA +3, Store TP +33, Latent: Regain +20
		ammo="Coiste Bodhar", --DA +3, Store TP +3
		head="Hjarrandi Helm", --DT -10, DA +6, Store TP +7
		body="Agoge Lorica +3", --DA +7
		hands="Sakpata's Gauntlets", --DT -8, DA +6, Store TP +4
		legs="Pumm. Cuisses +4", --PDT -5, DA +11
		feet="Pumm. Calligae +4", --DA +9, Store TP +4
		neck="Vim Torque +1", --Store TP +10, Latent: Regain +20
		waist="Sailfi Belt +1", --DA +5, TA +2
		left_ear="Schere Earring", --DA +6 (Aug. to R30)
		right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+18','Mag. Acc.+18','Crit.hit rate+7','STR+11 VIT+11',}}, --DA +9 
		left_ring="Moonlight Ring", --DT -5, Store TP +5
		right_ring="Niqmaddu Ring", --QA +3
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
	}
	
	sets.engaged.Acc = set_combine(sets.engaged, { --Base Acc. 1384, Haste +25%, DT -23 [PDT -28/MDT -23], DA +72, Store TP +31
		neck={ name="War. Beads +2", augments={'Path: A',}},
		right_ring="Regal Ring",
		back="Null Shawl",
	})
	
	sets.engaged.FullAcc = set_combine(sets.engaged.Acc, { --Base Acc. 1529, Haste +25%, DT -24 [PDT -29/MDT -24], DA +36, Store TP +22
		ammo="Seeth. Bomblet +1",
		head="Pumm. Mask +4",
		body="Boii Lorica +3",
		hands="Boii Mufflers +3",
		neck="Null Loop",
		waist="Null Belt",
		left_ear="Alabaster Earring",
		left_ring="Cacoethic Ring +1",
	})
	
	sets.engaged.Fodder = set_combine(sets.engaged, { --Base Acc. 1403, Haste +25%, DA +29/TA +20/QA +3, Store TP +49~65 
		head="Flam. Zucchetto +2",
		body="Tatena. Harama. +1",
		hands="Tatena. Gote +1",
		legs="Tatena. Haidate +1",
		feet="Tatena. Sune. +1",
		waist="Kentarch Belt +1",
		left_ring="Petrov Ring",
		back="Null Shawl",
	})
	
	sets.engaged.DT = set_combine(sets.engaged, { --Base Acc. 1286, Haste +25%, DT -50, DA +36/TA +2, Store TP +64
		body="Hjarrandi Breast.",
		legs="Revelation Brais",
		feet="Revelation Sab.",
		left_ear="Alabaster Earring",
		back="Null Shawl",
	})
	
	sets.engaged.DT.Acc = set_combine(sets.engaged.DT, { --Base Acc. 1337, Haste +25%, DT -50, DA +44, Store TP +39
		ammo="Seeth. Bomblet +1",
		neck={ name="War. Beads +2", augments={'Path: A',}},
		right_ring="Chirich Ring +1", 
	})
	
	sets.engaged.DT.FullAcc = set_combine(sets.engaged.DT.Acc, { --Base Acc. 1483, Haste +25%, DT -50, DA +27, Store TP +22
		head="Pumm. Mask +4",
		body="Boii Lorica +3",
		legs="Pumm. Cuisses +4",
		feet="Boii Calligae +3",
		neck="Null Loop",
		waist="Null Belt",
		left_ring="Murky Ring",
		right_ring="Regal Ring",
	})
	
	sets.engaged.Hoxne = set_combine(sets.engaged, { --Base Acc. 1300, Haste +25%, DT -35, DA +100, Store TP +78
		ammo="Hoxne Ampulla",
		head="Revelation Masque",
		body="Revelation Plate.",
		hands="Revelation Gaunt.",
		legs="Revelation Brais",
		feet="Revelation Sab.",
		waist="Sweordfaetels +1",
		left_ear="Dedition Earring",
		right_ear="Telos Earring",
		right_ring="Chirich Ring +1",
		back="Null Shawl", --(Ambu Cape: DEX +20, Acc. +30/Atk. +20, Store TP +10, DT -5)
	})
	
	sets.engaged.Hoxne.Acc = set_combine(sets.engaged.Hoxne, { --Base Acc. 1376, Haste +25%, DT -45, DA +100, Store TP +52~56
		neck="Null Loop",
		waist="Kentarch Belt +1",
		left_ear="Alabaster Earring",
	})
	
	sets.engaged.Hoxne.FullAcc = set_combine(sets.engaged.Hoxne, { --Base Acc. 1501, Haste 25%, DT -44 [PDT -50/MDT -44], DA +100, Store TP +18
		head="Pumm. Mask +4",
		body="Boii Lorica +3",
		hands="Boii Mufflers +3",
		legs="Pumm. Cuisses +4",
		feet="Pumm. Calligae +4",
		waist="Null Belt",
		right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+18','Mag. Acc.+18','Crit.hit rate+7','STR+11 VIT+11',}},
		right_ring="Regal Ring",
	})
	
	sets.engaged.Hoxne.Fodder = set_combine(sets.engaged.Hoxne, { --Base Acc. 1364, Haste +25%, DA +100/TA +22, Store TP +59~75 
		head="Flam. Zucchetto +2",
		body="Tatena. Harama. +1",
		hands="Tatena. Gote +1",
		legs="Tatena. Haidate +1",
		feet="Tatena. Sune. +1",
		left_ear="Dedition Earring",
		right_ear="Telos Earring",
		left_ring="Chirich Ring +1",
	})

	
-- ## Dual-wield sets ##
	sets.engaged.DW = set_combine(sets.engaged, {
		legs="Revelation Brais", --DT -7, Store TP +7
		waist="Reiki Yotai", --DW +7
		right_ear="Eabani Earring", --DW +4
	})
	
	sets.engaged.DW.Acc = set_combine(sets.engaged.Acc, sets.engaged.DW, {})
	sets.engaged.DW.FullAcc = set_combine(sets.engaged.FullAcc, sets.engaged.DW, {})
	sets.engaged.DW.Hoxne = set_combine(sets.engaged.Hoxne, sets.engaged.DW, {})
	sets.engaged.DW.DT = set_combine(sets.engaged.DT, sets.engaged.DW, {})
	sets.engaged.DW.Acc.DT = set_combine(sets.engaged.Acc, sets.engaged.DW, {})
	sets.engaged.DW.FullAcc.DT = set_combine(sets.engaged.FullAcc, sets.engaged.DW, {})
	sets.engaged.DW.Hoxne.DT =set_combine(sets.engaged.Hoxne, sets.engaged.DW, {})
	
	
-- ### Extra melee sets (equipped on top of engaged sets) ###
	sets.DWMid = {}
	sets.DWMax = set_combine(sets.DWMid, {})
	
	sets.SubtleBlow = set_combine(sets.engaged, { --Subtle Blow +50, Subtle Blow II +5
		body="Sacro Breastplate",
		hands="Sakpata's Gauntlets", 
		neck="Bathy Choker +1", 
		right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+18','Mag. Acc.+18','Crit.hit rate+7','STR+11 VIT+11',}}, 
		left_ring="Chirich Ring +1", 
		right_ring="Niqmaddu Ring", 
	})


-------------------------------------------------------------------------------------------------------------------
-- Weapon sets
-------------------------------------------------------------------------------------------------------------------
-- ## Weapon sets ## 
	sets.weapons.Naegling = {main="Naegling", sub="Blurred Shield +1"}
	 sets.weapons.DualNaegling = {main="Naegling", sub="Blurred Knife +1"}
	sets.weapons.Loxotic = {main="Loxotic Mace +1", sub="Blurred Shield +1"}
	sets.weapons.Chango = {main="Chango", sub="Utu Grip"}
	sets.weapons.AgwuClaymore = {main="Agwu's Claymore", sub="Utu Grip"}
	sets.weapons.ShiningOne = {main="Shining One", sub="Utu Grip"}

  -- Proc weapons (Enabled in Abyssea only)
	sets.weapons.ProcDagger = {main="Qutrub Knife", sub=empty}
	sets.weapons.ProcSword = {main="Ibushi Shinai", sub=empty}
	sets.weapons.ProcGreatSword = {main="Lament", sub=empty}
	sets.weapons.ProcKatana = {main="Debahocho", sub=empty}
	sets.weapons.ProcScythe = {main="Lost Sickle", sub=empty}
	sets.weapons.ProcPolearm = {main="Tzee Xicu's Blade", sub=empty}
	sets.weapons.ProcGreatKatana = {main="Zanmato", sub=empty}
	sets.weapons.ProcClub = {main="Soulflayer's Wand", sub=empty}
	sets.weapons.ProcStaff = {main="Ranine Staff", sub=empty}
	
-------------------------------------------------------------------------------------------------------------------
-- Weaponskill sets
-------------------------------------------------------------------------------------------------------------------
-- ## Default weaponskill set ###
    sets.precast.WS = { --STR 401, Base Acc. 1271, DT -24 [PDT -34/MDT -24], WS Acc. +10, WSD +77%
		ammo="Knobkierrie", 
		head="Agoge Mask +4",
		body="Nyame Mail",
		hands="Boii Mufflers +3",
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
		neck={ name="War. Beads +2", augments={'Path: A',}},
		waist="Sailfi Belt +1",
		left_ear="Moonshade Earring",
		right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+18','Mag. Acc.+18','Crit.hit rate+7','STR+11 VIT+11',}},
		left_ring="Cornelia's Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
	}
	
	sets.precast.WS.Acc = set_combine(sets.precast.WS, {})
	sets.precast.WS.FullAcc = set_combine(sets.precast.WS.Acc, {})
	sets.precast.WS.PDL = set_combine(sets.precast.WS, { --
		body="Sakpata's Plate", 
		legs="Boii Cuisses +3",
		right_ring="Sroda Ring",
	})
	
	sets.precast.WS.DT = set_combine(sets.precast.WS, { --STR 380, Base Acc. 1254, DT -43 [PDT -50/MDT -43], WSD +64%
		head="Nyame Helm",
		hands="Nyame Gauntlets",
		left_ear="Alabaster Earring",
	})
	
	sets.precast.WS.DT.Acc = set_combine(sets.precast.WS.DT, {})
	sets.precast.WS.DT.FullAcc = set_combine(sets.precast.WS.DT.Acc, {})
	sets.precast.WS.DT.PDL = set_combine(sets.precast.WS.DT, { ----STR +397, Base Acc. 1234, DT -44 [PDT -50/MDT -44], WSD +60%, PDL +20
		body="Sakpata's Plate", 
		legs="Boii Cuisses +3",
		right_ring="Sroda Ring",
	})
	
	sets.precast.WS.Hoxne = set_combine(sets.precast.WS, { --STR +395, Base Acc. 1218, DT -24 [PDT -34/MDT -24], DA +100, WS Acc. +10, WSD +71%
		ammo="Hoxne Ampulla",
		neck="Rep. Plat. Medal",
	})
	
	sets.precast.WS.Hoxne.Acc = set_combine(sets.precast.WS.Hoxne, {})
	sets.precast.WS.Hoxne.FullAcc = set_combine(sets.precast.WS.Hoxne.Acc, {})
	sets.precast.WS.Hoxne.PDL = set_combine(sets.precast.WS.Hoxne, {
		body="Sakpata's Plate", 
		legs="Boii Cuisses +3",
		right_ring="Sroda Ring",
	})

  -- Club Weaponskills
	-- Judgement
	sets.precast.WS['Judgement'] = set_combine(sets.precast.WS, {right_ring="Regal Ring"})
	sets.precast.WS['Judgement'].Acc = set_combine(sets.precast.WS, sets.precast.WS['Judgement'], {})
	sets.precast.WS['Judgement'].FullAcc = set_combine(sets.precast.WS.Acc, sets.precast.WS['Judgement'].Acc, {})
	sets.precast.WS['Judgement'].PDL = set_combine(sets.precast.WS.PDL, sets.precast.WS['Judgement'], {})
	sets.precast.WS['Judgement'].DT = set_combine(sets.precast.WS.DT, sets.precast.WS['Judgement'], {})
	sets.precast.WS['Judgement'].DT.Acc = set_combine(sets.precast.WS.DT.Acc, sets.precast.WS['Judgement'].DT, {})
	sets.precast.WS['Judgement'].DT.FullAcc = set_combine(sets.precast.WS.DT.FullAcc, sets.precast.WS['Judgement'].DT.Acc, {})
	sets.precast.WS['Judgement'].DT.PDL = set_combine(sets.precast.WS.DT.PDL, sets.precast.WS['Judgement'].DT, {})
	sets.precast.WS['Judgement'].Hoxne = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Judgement'], {})
	sets.precast.WS['Judgement'].Hoxne.Acc = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Judgement'].Hoxne, {})
	sets.precast.WS['Judgement'].Hoxne.FullAcc = set_combine(sets.precast.WS.Hoxne.Acc, sets.precast.WS['Judgement'].Hoxne.Acc, {})
	sets.precast.WS['Judgement'].Hoxne.PDL = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Judgement'].Hoxne, {})
	
  -- Great Axe Weaponskills
	-- Fell Cleave
	sets.precast.WS['Fell Cleave'] = set_combine(sets.precast.WS, {})
	sets.precast.WS['Fell Cleave'].Acc = set_combine(sets.precast.WS, sets.precast.WS['Fell Cleave'], {})
	sets.precast.WS['Fell Cleave'].FullAcc = set_combine(sets.precast.WS.Acc, sets.precast.WS['Fell Cleave'].Acc, {})
	sets.precast.WS['Fell Cleave'].PDL = set_combine(sets.precast.WS, sets.precast.WS['Fell Cleave'], {})
	sets.precast.WS['Fell Cleave'].DT = set_combine(sets.precast.WS, sets.precast.WS['Fell Cleave'], {})
	sets.precast.WS['Fell Cleave'].DT.Acc = set_combine(sets.precast.WS.DT, sets.precast.WS['Fell Cleave'].DT, {})
	sets.precast.WS['Fell Cleave'].DT.FullAcc = set_combine(sets.precast.WS.DT.Acc, sets.precast.WS['Fell Cleave'].DT.Acc, {})
	sets.precast.WS['Fell Cleave'].DT.PDL = set_combine(sets.precast.WS.DT, sets.precast.WS['Fell Cleave'].DT, {})
	sets.precast.WS['Fell Cleave'].Hoxne = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Fell Cleave'], {})
	sets.precast.WS['Fell Cleave'].Hoxne.Acc = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Fell Cleave'].Hoxne, {})
	sets.precast.WS['Fell Cleave'].Hoxne.FullAcc = set_combine(sets.precast.WS.Hoxne.Acc, sets.precast.WS['Fell Cleave'].Hoxne.Acc, {})
	sets.precast.WS['Fell Cleave'].Hoxne.PDL = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Fell Cleave'].Hoxne, {})
	
    -- Full Break
	sets.precast.WS['Full Break'] = set_combine(sets.precast.WS, {})
	sets.precast.WS['Full Break'].Acc = set_combine(sets.precast.WS, sets.precast.WS['Full Break'], {})
	sets.precast.WS['Full Break'].FullAcc = set_combine(sets.precast.WS.Acc, sets.precast.WS['Full Break'].Acc, {})
	sets.precast.WS['Full Break'].PDL = set_combine(sets.precast.WS, sets.precast.WS['Full Break'], {})
	sets.precast.WS['Full Break'].DT = set_combine(sets.precast.WS, sets.precast.WS['Full Break'], {})
	sets.precast.WS['Full Break'].DT.Acc = set_combine(sets.precast.WS.DT, sets.precast.WS['Full Break'].DT, {})
	sets.precast.WS['Full Break'].DT.FullAcc = set_combine(sets.precast.WS.DT.Acc, sets.precast.WS['Full Break'].DT.Acc, {})
	sets.precast.WS['Full Break'].DT.PDL = set_combine(sets.precast.WS.DT, sets.precast.WS['Full Break'].DT, {})
	sets.precast.WS['Full Break'].Hoxne = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Full Break'], {})
	sets.precast.WS['Full Break'].Hoxne.Acc = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Full Break'].Hoxne, {})
	sets.precast.WS['Full Break'].Hoxne.FullAcc = set_combine(sets.precast.WS.Hoxne.Acc, sets.precast.WS['Full Break'].Hoxne.Acc, {})
	sets.precast.WS['Full Break'].Hoxne.PDL = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Full Break'].Hoxne, {})
	
    -- Ukko's Fury 
	sets.precast.WS["Ukko's Fury"] = set_combine(sets.precast.WS, {
		ammo="Yetshila +1",
		head="Revelation Masque",
		body="Revelation Plate.",
		legs="Revelation Brais",
		feet="Boii Calligae +3",
		neck={ name="War. Beads +2", augments={'Path: A',}},
		waist="Sailfi Belt +1",
		left_ear="Thrud Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Begrudging Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}, --(Ambu Cape: DEX +30, Acc./Atk. +20, Crit. hit rate +10%, DT -5)
	})
	
	sets.precast.WS["Ukko's Fury"].Acc = set_combine(sets.precast.WS.Acc, sets.precast.WS["Ukko's Fury"], {})
	sets.precast.WS["Ukko's Fury"].FullAcc = set_combine(sets.precast.WS.FullAcc, sets.precast.WS["Ukko's Fury"].Acc, {})
	sets.precast.WS["Ukko's Fury"].PDL = set_combine(sets.precast.WS.PDL, sets.precast.WS["Ukko's Fury"], {
		legs="Boii Cuisses +3",
		feet="Boii Calligae +3",
		back="Alabaster Mantle", --(Aug. to R30)
	})
	
	sets.precast.WS["Ukko's Fury"].DT = set_combine(sets.precast.WS, sets.precast.WS["Ukko's Fury"], {})
	sets.precast.WS["Ukko's Fury"].DT.Acc = set_combine(sets.precast.WS.DT, sets.precast.WS["Ukko's Fury"].DT, {})
	sets.precast.WS["Ukko's Fury"].DT.FullAcc = set_combine(sets.precast.WS.DT.Acc, sets.precast.WS["Ukko's Fury"].DT.Acc, {})
	sets.precast.WS["Ukko's Fury"].DT.PDL = set_combine(sets.precast.WS.DT, sets.precast.WS["Ukko's Fury"].DT, {})
	sets.precast.WS["Ukko's Fury"].Hoxne = set_combine(sets.precast.WS.Hoxne, sets.precast.WS["Ukko's Fury"], {})
	sets.precast.WS["Ukko's Fury"].Hoxne.Acc = set_combine(sets.precast.WS.Hoxne, sets.precast.WS["Ukko's Fury"].Hoxne, {})
	sets.precast.WS["Ukko's Fury"].Hoxne.FullAcc = set_combine(sets.precast.WS.Hoxne.Acc, sets.precast.WS["Ukko's Fury"].Hoxne.Acc, {})
	sets.precast.WS["Ukko's Fury"].Hoxne.PDL = set_combine(sets.precast.WS.Hoxne, sets.precast.WS["Ukko's Fury"].Hoxne, {})
	
    -- Upheaval
	sets.precast.WS['Upheaval'] = set_combine(sets.precast.WS, {
		right_ear="Thrud Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Regal Ring",
		back={ name="Cichol's Mantle", augments={'VIT+20','Accuracy+20 Attack+20','VIT+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
	})
	
	sets.precast.WS['Upheaval'].Acc = set_combine(sets.precast.WS.Acc, sets.precast.WS['Upheaval'], {})
	sets.precast.WS['Upheaval'].FullAcc = set_combine(sets.precast.WS.FullAcc, sets.precast.WS['Upheaval'].Acc, {})
	sets.precast.WS['Upheaval'].PDL = set_combine(sets.precast.WS.PDL, sets.precast.WS['Upheaval'], {
		hands="Sakpata's Gauntlets",
		feet="Revelation Sab.",
		left_ring="Niqmaddu Ring",
	})
	
	sets.precast.WS['Upheaval'].DT = set_combine(sets.precast.WS, sets.precast.WS['Upheaval'], {})
	sets.precast.WS['Upheaval'].DT.Acc = set_combine(sets.precast.WS.DT, sets.precast.WS['Upheaval'].DT, {})
	sets.precast.WS['Upheaval'].DT.FullAcc = set_combine(sets.precast.WS.DT.Acc, sets.precast.WS['Upheaval'].DT.Acc, {})
	sets.precast.WS['Upheaval'].DT.PDL = set_combine(sets.precast.WS.DT, sets.precast.WS['Upheaval'].DT, {})
	sets.precast.WS['Upheaval'].Hoxne = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Upheaval'], {})
	sets.precast.WS['Upheaval'].Hoxne.Acc = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Upheaval'].Hoxne, {})
	sets.precast.WS['Upheaval'].Hoxne.FullAcc = set_combine(sets.precast.WS.Hoxne.Acc, sets.precast.WS['Upheaval'].Hoxne.Acc, {})
	sets.precast.WS['Upheaval'].Hoxne.PDL = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Upheaval'].Hoxne, {})
	
  -- Great Sword Weaponskills
	-- Resolution
	sets.precast.WS['Resolution'] = set_combine(sets.precast.WS, {
		ammo="Coiste Bodhar",
		head="Agoge Mask +4",
		body="Agoge Lorica +3", --(Upgrade to +4)
		hands="Agoge Mufflers +3", --(Upgrade to +4)
		feet="Revelation Sab.", --(Aug. to R30)
		waist="Fotia Belt",
		right_ear="Schere Earring",
		left_ring="Regal Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}}, --(Ambu Cape: STR +30, Acc./Atk. +20, DA +10, DT -5)
	})
	
	sets.precast.WS['Resolution'].Acc = set_combine(sets.precast.WS.Acc, sets.precast.WS['Resolution'], {})
	sets.precast.WS['Resolution'].FullAcc = set_combine(sets.precast.WS.FullAcc, sets.precast.WS['Resolution'].Acc, {})
	sets.precast.WS['Resolution'].PDL = set_combine(sets.precast.WS.PDL, sets.precast.WS['Resolution'], {
		head="Revelation Masque",
		body="Revelation Plate.",
		hands="Revelation Gaunt.",
		neck="Fotia Gorget",
		right_ring="Sroda Ring",
	})
	
	sets.precast.WS['Resolution'].DT = set_combine(sets.precast.WS.DT, sets.precast.WS['Resolution'], {})
	sets.precast.WS['Resolution'].DT.Acc = set_combine(sets.precast.WS.DT.Acc, sets.precast.WS['Resolution'].DT, {})
	sets.precast.WS['Resolution'].DT.FullAcc = set_combine(sets.precast.WS.DT.FullAcc, sets.precast.WS['Resolution'].DT.Acc, {})
	sets.precast.WS['Resolution'].DT.PDL = set_combine(sets.precast.WS.DT.PDL, sets.precast.WS['Resolution'].DT, {})
	sets.precast.WS['Resolution'].Hoxne = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Resolution'], {})
	sets.precast.WS['Resolution'].Hoxne.Acc = set_combine(sets.precast.WS.Hoxne.Acc, sets.precast.WS['Resolution'].Hoxne, {})
	sets.precast.WS['Resolution'].Hoxne.FullAcc = set_combine(sets.precast.WS.Hoxne.FullAcc, sets.precast.WS['Resolution'].Hoxne.Acc, {})
	sets.precast.WS['Resolution'].Hoxne.PDL = set_combine(sets.precast.WS.Hoxne.PDL, sets.precast.WS['Resolution'].Hoxne, {})
    
  -- Polearm Weaponskills
	-- Impulse Drive (STR/Crit)
	sets.precast.WS['Impulse Drive'] = set_combine(sets.precast.WS, {
		ammo="Yetshila +1",
		head="Boii Mask +3",
		body="Revelation Plate.",
		legs="Revelation Brais",
		feet="Boii Calligae +3",
		left_ring="Begrudging Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}}, --(Ambu Cape: STR +30, Acc./Atk. +20, Crit. hit rate +10%, DT -5)
	})
	
	sets.precast.WS['Impulse Drive'].Acc = set_combine(sets.precast.WS.Acc, sets.precast.WS['Impulse Drive'], {})
	sets.precast.WS['Impulse Drive'].FullAcc = set_combine(sets.precast.WS.FullAcc, sets.precast.WS['Impulse Drive'].Acc, {})
	sets.precast.WS['Impulse Drive'].PDL = set_combine(sets.precast.WS.PDL, sets.precast.WS['Impulse Drive'], {
		head="Revelation Masque",
		body="Revelation Plate.",
		hands="Revelation Gaunt.",
		left_ring="Sroda Ring",
		back="Alabaster Mantle",
	})
	
	sets.precast.WS['Impulse Drive'].DT = set_combine(sets.precast.WS, sets.precast.WS['Impulse Drive'], {})
	sets.precast.WS['Impulse Drive'].DT.Acc = set_combine(sets.precast.WS.DT, sets.precast.WS['Impulse Drive'].DT, {})
	sets.precast.WS['Impulse Drive'].DT.FullAcc = set_combine(sets.precast.WS.DT.Acc, sets.precast.WS['Impulse Drive'].DT.Acc, {})
	sets.precast.WS['Impulse Drive'].DT.PDL = set_combine(sets.precast.WS.DT, sets.precast.WS['Impulse Drive'].DT, {})
	sets.precast.WS['Impulse Drive'].Hoxne = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Impulse Drive'], {})
	sets.precast.WS['Impulse Drive'].Hoxne.Acc = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Impulse Drive'].Hoxne, {})
	sets.precast.WS['Impulse Drive'].Hoxne.FullAcc = set_combine(sets.precast.WS.Hoxne.Acc, sets.precast.WS['Impulse Drive'].Hoxne.Acc, {})
	sets.precast.WS['Impulse Drive'].Hoxne.PDL = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Impulse Drive'].Hoxne, {})
	
    -- Stardiver (STR/Crit: STR +257, DT -40, Crit rate +52)
	sets.precast.WS['Resolution'] = set_combine(sets.precast.WS, {
		ammo="Yetshila +1",
		head="Boii Mask +3",
		body="Revelation Plate.",
		legs="Revelation Brais",
		feet="Boii Calligae +3",
		left_ring="Begrudging Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}}, --(Ambu Cape: STR +30, Acc./Atk. +20, Crit. hit rate +10%, DT -5)
	})
	
	sets.precast.WS['Resolution'].Acc = set_combine(sets.precast.WS.Acc, sets.precast.WS['Resolution'], {})
	sets.precast.WS['Resolution'].FullAcc = set_combine(sets.precast.WS.FullAcc, sets.precast.WS['Resolution'].Acc, {})
	sets.precast.WS['Resolution'].PDL = set_combine(sets.precast.WS.PDL, sets.precast.WS['Resolution'], {
		head="Revelation Masque",
		body="Revelation Plate.",
		hands="Revelation Gaunt.",
		left_ring="Sroda Ring",
		back="Alabaster Mantle",
	})
	
	sets.precast.WS['Resolution'].DT = set_combine(sets.precast.WS.DT, sets.precast.WS['Resolution'], {})
	sets.precast.WS['Resolution'].DT.Acc = set_combine(sets.precast.WS.DT.Acc, sets.precast.WS['Resolution'].DT, {})
	sets.precast.WS['Resolution'].DT.FullAcc = set_combine(sets.precast.WS.DT.FullAcc, sets.precast.WS['Resolution'].DT.Acc, {})
	sets.precast.WS['Resolution'].DT.PDL = set_combine(sets.precast.WS.DT.PDL, sets.precast.WS['Resolution'].DT, {})
	sets.precast.WS['Resolution'].Hoxne = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Resolution'], {})
	sets.precast.WS['Resolution'].Hoxne.Acc = set_combine(sets.precast.WS.Hoxne.Acc, sets.precast.WS['Resolution'].Hoxne, {})
	sets.precast.WS['Resolution'].Hoxne.FullAcc = set_combine(sets.precast.WS.Hoxne.FullAcc, sets.precast.WS['Resolution'].Hoxne.Acc, {})
	sets.precast.WS['Resolution'].Hoxne.PDL = set_combine(sets.precast.WS.Hoxne.PDL, sets.precast.WS['Resolution'].Hoxne, {})
	
  -- Sword Weaponskills
	-- Sanguine Blade
	sets.precast.WS['Sanguine Blade'] = set_combine(sets.precast.WS, {
		ammo="Ghastly Tathlum +1",
		head="Pixie Hairpin +1",
		hands="Nyame Gauntlets",
		neck="Baetyl Pendant",
		waist="Orpheus's Sash",
		right_ear="Friomisi Earring",
		right_ring="Archon Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}}, --(Ambu Cape: INT +30, MAcc./M.Dmg +20, WSD +10, DT -5)
	})
	
	sets.precast.WS['Sanguine Blade'].DT = set_combine(sets.precast.WS, sets.precast.WS['Sanguine Blade'], {})
	sets.precast.WS['Sanguine Blade'].Hoxne = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Sanguine Blade'], {})
	
    -- Savage Blade
	sets.precast.WS['Savage Blade'] = set_combine(sets.precast.WS, {})
	sets.precast.WS['Savage Blade'].Acc = set_combine(sets.precast.WS, sets.precast.WS['Savage Blade'], {})
	sets.precast.WS['Savage Blade'].FullAcc = set_combine(sets.precast.WS.Acc, sets.precast.WS['Savage Blade'].Acc, {})
	sets.precast.WS['Savage Blade'].PDL = set_combine(sets.precast.WS, sets.precast.WS['Savage Blade'], {})
	sets.precast.WS['Savage Blade'].DT = set_combine(sets.precast.WS, sets.precast.WS['Savage Blade'], {})
	sets.precast.WS['Savage Blade'].DT.Acc = set_combine(sets.precast.WS.DT, sets.precast.WS['Savage Blade'].DT, {})
	sets.precast.WS['Savage Blade'].DT.FullAcc = set_combine(sets.precast.WS.DT.Acc, sets.precast.WS['Savage Blade'].DT.Acc, {})
	sets.precast.WS['Savage Blade'].DT.PDL = set_combine(sets.precast.WS.DT, sets.precast.WS['Savage Blade'].DT, {})
	sets.precast.WS['Savage Blade'].Hoxne = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Savage Blade'], {})
	sets.precast.WS['Savage Blade'].Hoxne.Acc = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Savage Blade'].Hoxne, {})
	sets.precast.WS['Savage Blade'].Hoxne.FullAcc = set_combine(sets.precast.WS.Hoxne.Acc, sets.precast.WS['Savage Blade'].Hoxne.Acc, {})
	sets.precast.WS['Savage Blade'].Hoxne.PDL = set_combine(sets.precast.WS.Hoxne, sets.precast.WS['Savage Blade'].Hoxne, {})


-- ### Misc. weaponskill swaps, used when using WS at 3000 TP ###
	sets.MaxTP = {left_ear="Lugra Earring +1"}
	sets.AccMaxTP = {}
	sets.AccDayMaxTPWSEars = {}
	sets.DayMaxTPWSEars = {}
	sets.AccDayWSEars = {}
	sets.DayWSEars = {}
		
-- Specialty weaponskill set overrides
	sets.AccWSMightyCharge = {}
	sets.AccWSCharge = {}
	sets.AccWSMightyCharge = {}
	sets.WSMightyCharge = {}
	sets.WSCharge = {}
	sets.WSMighty = {}


-------------------------------------------------------------------------------------------------------------------
-- Miscelaneous Sets
-------------------------------------------------------------------------------------------------------------------
-- ### Gear equipped to counteract specific debuffs ###
  -- Vs. Doom (Cursna effect received +45)
	sets.buff.Doom = set_combine(sets.buff.Doom, { 
		legs="Shabti Cuisses +1", --Cursna effect received +15
		neck="Nicander's Necklace", --Cursna effect received +20, Holy Water effect +30
		waist="Gishdubar Sash", --Cursna effect received +10
		--right_ring="Purity Ring", 
	}) 
	
  -- Vs. Sleep
	sets.buff.Sleep = {neck="Vim Torque +1"}

-- ### Gear for specific buffs that have to be kept equipped ###
	sets.buff.Retaliation = {hands="Pumm. Mufflers +3", feet="Boii Calligae +3"} --(Upgrade to +4)
	sets.buff.Restraint = {hands="Boii Mufflers +3"}
	
-- ### Gear equiped when specific spells are cast on us ###
  -- Cure effect received
	sets.Cure_Received = { --Cure effect received +38/30
		legs={ name="Souv. Diechlings +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',}}, --Cure effect +23
		feet={ name="Souveran Schuhs +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',}}, --Cure effect +15
	}
	
  -- Phalanx received
	sets.Phalanx_Received = { --Phalanx +14
		--main="Deacon Sword"
		--head="Yorium Barbuta" --(Aug. w/ Phalanx +3, OR Odyssean Helm w/ Phalanx +3~5)
		--body="Yorium Cuirass" --(Aug. w/ Phalanx +3, OR Odyssean Chestplate w/ Phalanx +3~5
		hands={ name="Souv. Handschuhs", augments={'HP+80','Enmity+7','Potency of "Cure" effect received +10%',}}, --Phalanx +4 (Souv. Handschuhs +1)
		legs="Sakpata's Cuisses", --Phalanx +5
		feet={ name="Souveran Schuhs +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',}}, --Phalanx +5
	}

-- ### Treasure Hunter (Treasure Hunter +4, Treasure Hunter effect +5% ###
	sets.TreasureHunter = set_combine(sets.TreasureHunter, {
        body="Volte Jupon", --Treasure Hunter +2
		right_ring="Hoxne Ring", --Treasure Hunter +2, TH Effect +5%
	})	
end
	
-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
	if player.sub_job == 'DRG' then
		set_macro_page(1, 1)
	elseif player.sub_job == 'SAM' then
		set_macro_page(2, 1)
	elseif player.sub_job == 'DNC' then
		set_macro_page(3, 1)
	elseif player.sub_job == 'NIN' then
		set_macro_page(4, 1)
	else
		set_macro_page(1, 1)

	end
end