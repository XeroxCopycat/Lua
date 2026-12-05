function character_user_job_setup()

	-- Options: Override default values	
	state.OffenseMode:options('Normal', 'Acc', 'FullAcc', 'Fodder')
	state.HybridMode:options('PDT', 'PDTBlock', 'MDT' 'MEVA')
	state.WeaponskillMode:options('Match', 'Normal', 'Acc')
	state.CastingMode:options('Normal', 'SIRD')
	state.Passive:options('None', 'AbsorbMP')
	state.PhysicalDefenseMode:options('PDT')
	state.MagicalDefenseMode:options('MDT')
	state.ResistDefenseMode:options('MEVA')
	state.IdleMode:options('Normal', 'PDT', 'MDT', 'MEVA', 'Regen', 'Refresh', 'Regain')
	state.Weapons:options('None','SakpataAegis','SakpataOchain','NaeglingBlurred','ClubOchain')
	
	state.ExtraDefenseMode = M{['description']='Extra Defense Mode','None','MP','Twilight'}

	-- Additional local binds
	send_command('bind !` gs c SubJobEnmity')
	send_command('bind ^backspace input /ja "Shield Bash" <t>')
	send_command('bind @backspace input /ja "Cover" <stpt>')
	send_command('bind !backspace input /ja "Sentinel" <me>')
	send_command('bind @= input /ja "Chivalry" <me>')
	send_command('bind != input /ja "Palisade" <me>')
	send_command('bind ^delete input /ja "Provoke" <stnpc>')
	send_command('bind !delete input /ma "Cure IV" <stal>')
	send_command('bind @delete input /ma "Flash" <stnpc>')
	send_command('bind !f11 gs c cycle ExtraDefenseMode')
	send_command('bind @` gs c cycle RuneElement')
	send_command('bind ^pause gs c toggle AutoRuneMode')
	send_command('bind @f8 gs c toggle AutoTankMode')
	send_command('bind @f10 gs c toggle TankAutoDefense')
	send_command('bind ^@!` gs c cycle SkillchainMode')
	
	select_default_macro_book()
	update_defense_mode()
end

function init_gear_sets()
	
-------------------------------------------------------------------------------------------------------------------
-- START DEFINING THE SETS
-------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------
-- PRECAST SETS
-------------------------------------------------------------------------------------------------------------------
-- ## Enmity ##
	sets.Enmity = { --DT -29, Enmity +89
		ammo="Sapience Orb", --Enmity +2
		head="Loess Barbuta +1", --DT -10, Enmity +9~14
		body={ name="Souv. Cuirass +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',}}, --DT -10, Enmity +20
		hands="Cab. Gauntlets +2", --Enmity +8 (Upgrade to +4)
		legs={ name="Souv. Diechlings +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',}}, --DT -4, Enmity +9
		feet="Chev. Sabatons +3", --Enmity +15
		neck="Moonlight Necklace" --Emnity +15
		waist="Flume Belt +1", --PDT -4, Convert 2% of dmg. taken to MP
		left_ear="Alabaster Earring", --DT -5
		right_ear="Friomisi Earring", --Enmity +2
		left_ring="Begrudging Ring", --Enmity +5
		right_ring="Petrov Ring", --Enmity +4
		back="Null Shawl", --(Ambu Cape: Enmity +10, DT -5)
	}
	
	sets.Enmity.DT = set_combine(sets.Enmity, { --DT -47, Enmity +80
		ammo="Staunch Tathlum +1", --DT -3, SIRD -11%
		head="Loess Barbuta +1", --DT -10, Enmity +9~14
		body={ name="Souv. Cuirass +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',}}, --DT -10, Enmity +20
		hands="Cab. Gauntlets +2", --Enmity +8 (Upgrade to +4)
		legs={ name="Souv. Diechlings +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',}}, --DT -4, Enmity +9
		feet="Chev. Sabatons +3", --Enmity +15
		neck="Moonlight Necklace" --Emnity +15
		waist="Flume Belt +1", --PDT -4, Convert 2% of dmg. taken to MP
		left_ear="Alabaster Earring", --DT -5
		right_ear={ name="Chev. Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+15','Mag. Acc.+15','Damage taken-5%',}}, --DT -5
		left_ring="Murky Ring", --DT -10
		right_ring="Petrov Ring", --Enmity +4
		back="Null Shawl", --(Ambu Cape: Enmity +10, DT -5)
	})
	
	sets.Enmity.SIRD = set_combine(sets.Enmity, { --DT -23, SIRD -99/104, Enmity +61
		ammo="Staunch Tathlum +1", --DT -3, SIRD -11%
		head={ name="Souveran Schaller", augments={'HP+80','Enmity+7','Potency of "Cure" effect received +10%',}}, --SIRD -15%, Enmity +7 (Souv. Schaller +1)
		body="Chev. Cuirass +3", --SIRD -20%, Enmity +16
		hands="Cab. Gauntlets +2", --Enmity +8 (Upgrade to +4)
		legs={ name="Carmine Cuisses +1", augments={'Accuracy+20','Attack+12','"Dual Wield"+6',}}, --SIRD -20%
		feet="Chev. Sabatons +3", --Enmity +15
		neck="Moonlight Necklace" --Emnity +15, SIRD -15%
		waist="Rumination Sash", --SIRD -10%
		left_ring="Murky Ring", --DT -10, SIRD -3%
		right_ring="Evanescence Ring", --SIRD -5%
	})
	
		
-- ### Fast Cast sets for spells ###
	sets.precast.FC = { --DT -24, FC +56/80
		ammo="Sapience Orb", --FC +2
		head={ name="Carmine Mask +1", augments={'Accuracy+20','Mag. Acc.+12','"Fast Cast"+4',}}, --FC +10
		body="Rev. Surcoat +3", --DT -11, FC +10 (Upgrade to +4)
		hands={ name="Leyline Gloves", augments={'Accuracy+15','Mag. Acc.+15','"Mag.Atk.Bns."+15','"Fast Cast"+3',}}, --FC +8
		legs={ name="Chev. Cuisses +3", --DT -13
		feet="Chev. Sabatons +3", --FC +13
		neck="Voltsurge Torque", --FC +4
		waist="Carrier's Sash", 
		left_ear="Loquac. Earring", --FC +2
		right_ear="Etiolation Earring", --FC +1
		left_ring="Rahab Ring", --FC +2
		right_ring="Kishar Ring", --FC +4
		back="Null Shawl", --(Ambu Cape: FC +10, Regen +5)
	}
	
	sets.precast.FC.DT = set_combine(sets.precast.FC, { --DT -50, FC +52/80
		head="Chev. Armet +3", --DT -11, FC +9
		right_ear={ name="Chev. Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+15','Mag. Acc.+15','Damage taken-5%',}}, --DT -5
		left_ring="Murky Ring", --DT -10, SIRD -3%
	})
		
	sets.precast.FC['Enhancing Magic'] = set_combine(sets.precast.FC, {waist="Siegel Sash"})
	sets.precast.FC['Enhancing Magic'].DT = set_combine(sets.precast.FC.DT, {waist="Siegel Sash"})
	sets.precast.FC.Cure = set_combine(sets.precast.FC, {})

-- ### Precast sets to enhance JAs ###
	sets.precast.JA['Invincible'] = set_combine(sets.Enmity,{})
	sets.precast.JA['Holy Circle'] = set_combine(sets.Enmity,{})
	sets.precast.JA['Sentinel'] = set_combine(sets.Enmity,{feet="Cab. Leggings +3"})
	sets.precast.JA['Rampart'] = set_combine(sets.Enmity,{}) 
	sets.precast.JA['Fealty'] = set_combine(sets.Enmity,{})
	sets.precast.JA['Divine Emblem'] = set_combine(sets.Enmity,{})
	sets.precast.JA['Cover'] = set_combine(sets.Enmity, {}) 
	
	sets.precast.JA['Invincible'].DT = set_combine(sets.Enmity.DT,{})
	sets.precast.JA['Holy Circle'].DT = set_combine(sets.Enmity.DT,{})
	sets.precast.JA['Sentinel'].DT = set_combine(sets.Enmity.DT,{feet="Cab. Leggings +3"})
	sets.precast.JA['Rampart'].DT = set_combine(sets.Enmity.DT,{}) 
	sets.precast.JA['Fealty'].DT = set_combine(sets.Enmity.DT,{})
	sets.precast.JA['Divine Emblem'].DT = set_combine(sets.Enmity.DT,{})
	sets.precast.JA['Cover'].DT = set_combine(sets.Enmity.DT, {}) 
	
	-- add mnd for Chivalry
	sets.precast.JA['Chivalry'] = {hands="Cab. Gauntlets +2"}
	sets.precast.JA['Chivalry'].DT = {hands="Cab. Gauntlets +2"}

	sets.precast.JA['Shield Bash'] = set_combine(sets.Enmity, {})		
	sets.precast.JA['Provoke'] = set_combine(sets.Enmity, {})
	sets.precast.JA['Warcry'] = set_combine(sets.Enmity, {})
	sets.precast.JA['Palisade'] = set_combine(sets.Enmity, {})
	sets.precast.JA['Intervene'] = set_combine(sets.Enmity, {})
	sets.precast.JA['Defender'] = set_combine(sets.Enmity, {})
	sets.precast.JA['Berserk'] = set_combine(sets.Enmity, {})
	sets.precast.JA['Aggressor'] = set_combine(sets.Enmity, {})
	
	sets.precast.JA['Shield Bash'].DT = set_combine(sets.Enmity.DT, {})		
	sets.precast.JA['Provoke'].DT = set_combine(sets.Enmity.DT, {})
	sets.precast.JA['Warcry'].DT = set_combine(sets.Enmity.DT, {})
	sets.precast.JA['Palisade'].DT = set_combine(sets.Enmity.DT, {})
	sets.precast.JA['Intervene'].DT = set_combine(sets.Enmity.DT, {})
	sets.precast.JA['Defender'].DT = set_combine(sets.Enmity.DT, {})
	sets.precast.JA['Berserk'].DT = set_combine(sets.Enmity.DT, {})
	sets.precast.JA['Aggressor'].DT = set_combine(sets.Enmity.DT, {})

	-- Waltz set (chr and vit)
	sets.precast.Waltz = {}
		
	-- Don't need any special gear for Healing Waltz.
	sets.precast.Waltz['Healing Waltz'] = {}
	
	sets.precast.Step = {}
		
	sets.precast.JA['Violent Flourish'] = {}
		
	sets.precast.JA['Animated Flourish'] = set_combine(sets.Enmity, {})
  
------------------------------------------------------------------------------------------------------------------- 
-- MIDCAST SETS
-------------------------------------------------------------------------------------------------------------------
-- ### Fast recast ###
	sets.midcast.FastRecast = sets.precast.FC
	sets.midcast.FastRecast.DT = sets.precast.FC.DT

-- ### Blue Magic ###
	sets.midcast['Blue Magic'] = set_combine(sets.Enmity, {})
	sets.midcast['Blue Magic'].SIRD = set_combine(sets.Enmity.SIRD, {})

	sets.midcast.Cocoon = set_combine(sets.Enmity.SIRD, {})
	
-- ### Divine Magic ###
	sets.midcast['Divine Magic'] = set_combine(sets.Enmity, {})
	sets.midcast['Divine Magic'].SIRD = set_combine(sets.Enmity.SIRD, {})
	
  -- Specific divine magic spells
	sets.midcast.Flash = set_combine(sets.Enmity, {})
	sets.midcast.Flash.SIRD = set_combine(sets.Enmity.SIRD, {})
	
-- ### Enhancing Magic ###
	sets.midcast['Enhancing Magic'] = set_combine(sets.Enmity, {
		head={ name="Carmine Mask +1", augments={'Accuracy+20','Mag. Acc.+12','"Fast Cast"+4',}}, --Enh. magic skill +11
		body="Shab. Cuirass +1", --Enh. magic duration +10%
		--hands="Regal Gauntlets",
		legs={ name="Carmine Cuisses +1", augments={'Accuracy+20','Attack+12','"Dual Wield"+6',}}, --Enh. magic skill +18 (Rev. Breeches +4)
		--left_ear="Mimir Earring",
		neck="Melic Torque", --Enh. magic skill +10
		waist="Siegel Sash", --Enh. magic cast time -8%
		--left_ring="Stikini Ring +1"
		--right_ring="Stikini Ring +1"
	})
	
	sets.midcast['Enhancing Magic'].SIRD = set_combine(sets.Enmity.SIRD, {})
	sets.midcast.Phalanx = set_combine(sets.midcast['Enhancing Magic'], { --Phalanx +19
		main="Sakpata's Sword", --Phalanx +5
		--sub="Priwen",
		hands={ name="Souv. Handschuhs", augments={'HP+80','Enmity+7','Potency of "Cure" effect received +10%',}}, --Phalanx +4
		legs="Sakpata's Cuisses", --Phalanx +5
		feet={ name="Souveran Schuhs +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',}}, --Phalanx +5
	})
	
	sets.midcast.Phalanx.SIRD = set_combine(sets.midcast['Enhancing Magic'].SIRD, { --SIRD -79%/104, Phalanx +19
		main="Sakpata's Sword", --Phalanx +5
		--sub="Priwen",
		hands={ name="Souv. Handschuhs", augments={'HP+80','Enmity+7','Potency of "Cure" effect received +10%',}}, --Phalanx +4
		legs="Sakpata's Cuisses", --Phalanx +5
		feet={ name="Souveran Schuhs +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',}}, --Phalanx +5
		neck="Moonlight Necklace" --SIRD -15%
	})
	
	sets.midcast.Phalanx.DT = set_combine(sets.midcast.Phalanx.SIRD, {})
	sets.midcast.Protect = set_combine(sets.midcast['Enhancing Magic'], {})
	sets.midcast.Shell = set_combine(sets.midcast['Enhancing Magic'], {})
	sets.midcast.Reprisal = {
		head="Chev. Armet +3",
		feet="Rev. Leggings +2",
		neck="Combatant's Torque",
		right_ear={ name="Chev. Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+15','Mag. Acc.+15','Damage taken-5%',}}, 
	}
	
	sets.midcast.Stoneskin = set_combine(sets.midcast['Enhancing Magic'], {waist="Siegel Sash"})

	sets.Enhancing_Received = {}
	sets.Phalanx_Received = {
		main="Sakpata's Sword", --Phalanx +5
		--sub="Priwen",
		hands={ name="Souv. Handschuhs", augments={'HP+80','Enmity+7','Potency of "Cure" effect received +10%',}}, --Phalanx +4
		legs="Sakpata's Cuisses", --Phalanx +5
		feet={ name="Souveran Schuhs +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',}}, --Phalanx +5
	}
	
	sets.Self_Refresh = {}
	
-- ### Healing Magic ###
	sets.midcast['Healing Magic'] = set_combine(sets.Enmity, {})
	sets.midcast['Healing Magic'].SIRD = set_combine(sets.Enmity, {})
	
	sets.midcast.Cure = set_combine(sets.Enmity, {})
	sets.midcast.Cure.SIRD = set_combine(sets.Enmity.SIRD, {})
	sets.midcast.Cure.DT = set_combine(sets.Enmity.DT, {}
	
	sets.Self_Healing = set_combine(sets.enmity, {})
	sets.Self_Healing.SIRD = set_combine(sets.enmity.SIRD, {})
	sets.Self_Healing.DT = {}
	
	sets.Cure_Received = {}
	
	
-- ## Dark Magic ##
	sets.midcast.Stun = set_combine(sets.Enmity, {})
	sets.midcast.Stun.SIRD = set_combine(sets.Enmity.SIRD, {})
	

-------------------------------------------------------------------------------------------------------------------
-- IDLE & RESTING SETS
-------------------------------------------------------------------------------------------------------------------
-- ### Idle sets ###
	sets.idle = { --DT -50, Regen +20
		ammo="Staunch Tathlum +1", --Resist ailments +11, DT -3
		head="Chev. Armet +3", --DT -11, Convert 8% of phys. dmg. taken to MP, Set: Occ. absorbs dmg. taken
		body="Sacro Breastplate", --Regen +13
		hands="Chev. Gauntlets +3", --DT -11, Set: Occ. absorbs dmg. taken
		legs="Chev. Cuisses +3", --DT -13,  Set: Occ. absorbs dmg. taken
		feet="Rev. Leggings +2", --Convert 5% of dmg. taken to MP
		neck="Bathy Choker +1", --Regen +3
		waist="Null Belt", --Regen +3
		left_ear="Alabaster Earring", --DT -5
		right_ear="Infused Earring", --Regen +1
		left_ring="Murky Ring", --DT -10
		right_ring="Warden's Ring", --Death resist +10, Enemy crit. hit rate -5%
		back="Null Shawl", --Ambu Cape (FC +10, Regen +5)
	}
		
	sets.idle.Refresh = set_combine(sets.idle, {neck="Vim Torque +1"}) --(Null Masque)
	sets.idle.Regain = set_combine(sets.idle, {}) --(Null Masque)
	sets.idle.Regen = set_combine(sets.idle, {right_ring="Chirich Ring +1"})
	
	sets.idle.PDT = set_combine(sets.idle, {
		body="Chev. Cuirass +3",
		neck="Loricate Torque +1", --DT -6
		waist="Flume Belt +1", --PDT -4, Convert 2% of dmg. taken to MP
		right_ear={ name="Chev. Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+15','Mag. Acc.+15','Damage taken-5%',}},
	})
	
	sets.idle.MDT = set_combine(sets.idle.PDT, { --DT -50
		body="Chev. Cuirass +3", --Dmg. taken based on Enmity, Set: Occ. absorbs dmg. taken
		neck="Warder's Charm +1", --Elem. resist +20
		waist="Carrier's Sash", --Elem. resist +15 
		right_ear="Eabani Earring", --M.Eva. +8
		right_ring="Archon Ring", --Occ. annuls severe magic dmg. taken
	})
	
	sets.idle.MEVA = set_combine(sets.idle.PDT, {
		head="Nyame Helm",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
		neck="Moonlight Necklace" --M.Eva +15
		waist="Null Belt", --M.Eva +50
		left_ear="Hearty Earring", --All status resist +5
		right_ear="Eabani Earring", --M.Eva +8
		left_ring="Vengeful Ring", --M.Eva +9
		right_ring="Warden's Ring", --Death resist +10
		back="Null Shawl", --M.Eva +50
	})
		
-- ### Resting sets ###
	sets.resting = { --DT -26, Refresh +1~3, Regen +25,
		ammo="Staunch Tathlum +1", --DT -3 (Homiliary)
		head="Twilight Helm", --Regen +2 (Null Masque)
		body="Sacro Breastplate", --Regen +13
		hands="Volte Moufles", --Regen +2 (Regal Gauntlets)
		legs="Chev. Cuisses +3", --DT -11
		feet="Nyame Sollerets", --DT -7
		neck="Vim Torque +1", --Refresh: +1~3
		waist="Null Belt", --Regen +3
		left_ear="Alabaster Earring", --DT -5
		right_ear="Infused Earring", --Regen +1
		left_ring="Chirich Ring +1", --Regen +2 (Stikini Ring +1)
		right_ring="Chirich Ring +1", --Regen +2 (Stikini Ring +1)
		back="Null Shawl", --(Ambu Cape: FC +10, Regen +5)
	}
	

-- ### Misc. idle sets ###
	sets.latent_refresh = {waist="Fucho-no-obi"}
	sets.latent_refresh_grip = {}
	sets.latent_regen = {}
	sets.DayIdle = {}
	sets.NightIdle = {}

-------------------------------------------------------------------------------------------------------------------
-- DEFENSE SETS
-------------------------------------------------------------------------------------------------------------------
-- ### Physical damage taken ###
	sets.defense.PDT = {
		ammo="Eluder's Sachet",
		head="Chev. Armet +3",
		body="Chev. Cuirass +3",
		hands="Chev. Gauntlets +3",
		legs="Chev. Cuisses +3",
		feet="Rev. Leggings +2",
		neck="Loricate Torque +1",
		waist="Flume Belt +1",
		left_ear="Alabaster Earring",
		right_ear={ name="Chev. Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+15','Mag. Acc.+15','Damage taken-5%',}},
		left_ring="Murky Ring",
		right_ring="Warden's Ring",
		back="Null Shawl", --(Ambu cape: DEF, Eva./M.Eva, FC +10, Regen +5)
	}

  -- Magic damage taken
	sets.defense.MDT = set_combine(sets.defense.PDT, {
		ammo="Staunch Tathlum +1",
		neck="Warder's Charm +1",
		waist="Carrier's Sash",
		right_ear="Eabani Earring",
		right_ring="Archon Ring",
	})

  -- Magic evasion
	sets.defense.MEVA = set_combine(sets.defense.PDT, {
		ammo="Staunch Tathlum +1",
		head="Nyame Helm",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
		neck="Moonlight Necklace",
		waist="Null Belt",
		left_ear="Hearty Earring",
		right_ear="Eabani Earring",
		left_ring="Vengeful Ring",
	})


-- ### Misc. defensive sets, applied on top of defense and idle sets ###
	sets.Kiting = {right_ring="Shneddick Ring"}

-------------------------------------------------------------------------------------------------------------------
-- ENGAGED SETS
-------------------------------------------------------------------------------------------------------------------
-- ## Engaged sets, single wield ##
	sets.engaged = { --Base acc. 1208, DT -50, DA +52, TA +2, Store TP +38
		ammo="Coiste Bodhar", --DA +3, Store TP +3
		head="Hjarrandi Helm", --DT -10, DA +6, Store TP +7
		body="Sakpata's Plate", --DT -10, DA +8
		hands="Sakpata's Gauntlets", --DT -8, DA +6
		legs="Sakpata's Cuisses", --DT -9, DA +7
		feet="Sakpata's Leggings", --DT -6, DA +4
		neck="Vim Torque +1", --Store TP +10, Latent: Regain +20
		waist="Sailfi Belt +1", --DA +5, TA +2
		left_ear="Alabaster Earring", --DT -5
		right_ear="Brutal Earring", --DA +5, Store TP +1
		left_ring="Petrov Ring", --DA +1, Store TP +5
		right_ring="Moonlight Ring", --DT -5, Store TP +5
		back="Null Shawl", --DA +7, Store TP +7
	}
	
	sets.engaged.Acc = set_combine(sets.engaged, {})
	sets.engqage.FullAcc = set_combine(sets.engaged.Acc, {})
	sets.engaged.Fodder = set_combine(sets.engaged, {})
	
-- ## Engaged sets w/ Hoxne Ampulla ##
	sets.engaged.Hoxne = { --DT -50, DA +100, Store TP +54
		ammo="Hoxne Ampulla", --Enchantment: 1,000 gil > DA +100
		head="Hjarrandi Helm", --DT -10, Store TP +7
		body="Hjarrandi Breast.", --DT -12, Store TP +10
		hands="Sakpata's Gauntlets", --DT -8
		legs="Sakpata's Cuisses", --DT -9
		feet="Sakpata's Leggings", --DT -6
		neck="Vim Torque +1", --Store TP +10, Latent: Regain +20
		waist="Sailfi Belt +1", --DA +5, TA +2
		left_ear="Alabaster Earring", --DT -5
		right_ear="Dedition Earring", --Store TP +8
		left_ring="Chirich Ring +1", --Store TP +6
		right_ring="Chirich Ring +1", --Store TP +6
		back="Null Shawl", --Store TP +7 (Ambu Cape: DEX +20, Acc/M.Acc +30, Store TP +10, DT -5)
	}
	sets.engaged.Hoxne.Acc = set_combine(sets.engaged.Hoxne, {})
	sets.engaged.Hoxne.FullAcc = set_combine(sets.engaged.Hoxne.Acc, {})
	sets.engaged.Hoxne.Fodder = set_combine(sets.engaged.Hoxne, {})
	
-- ## Engaged sets, DT hybrid ##
	sets.engaged.DT = {}
	sets.engaged.DT.Acc = {}
	sets.engaged.DT.FullAcc = {}
	sets.engaged.DT.Hoxne = {}
	sets.engaged.DT.Hoxne.Acc = {}
	sets.engaged.DT.Hoxne.FullAcc = {}


-------------------------------------------------------------------------------------------------------------------
-- WEAPON SETS
-------------------------------------------------------------------------------------------------------------------

-------------------------------------------------------------------------------------------------------------------
-- WEAPONSKILL SETS
-------------------------------------------------------------------------------------------------------------------
-- ### Default weaponskill set ###
	sets.precast.WS = {}
	sets.precast.WS.DT = {}
	sets.precast.WS.Hoxne = {}
	sets.precast.WS.Acc = {}
	sets.precast.WS.PDL = {}

  -- Sword weaponskills
	-- Atonement
	sets.precast.WS['Atonement'] = {}
	
	-- Chant du Cygne
	sets.precast.WS['Chant du Cygne'] = set_combine(sets.precast.WS, {})
	sets.precast.WS['Chant du Cygne'].DT = set_combine(sets.precast.WS['Chant du Cygne'], sets.precast.WS.Acc, {})
	sets.precast.WS['Chant du Cygne'].Hoxne = set_combine(set_combine(sets.precast.WS['Chant du Cygne'],sets.precast.WS.Hoxne, {})
	sets.precast.WS['Chant du Cygne'].Acc = set_combine(sets.precast.WS['Chant du Cygne'], sets.precast.WS.Acc, {})
	sets.precast.WS['Chant du Cygne'].PDL = set_combine(sets.precast.WS['Chant du Cygne'], sets.precast.WS.PDL, {})
	
	-- Flat Blade
	sets.precast.WS['Flat Blade'] = {}
	sets.precast.WS['Requiescat'] = set_combine(sets.precast.WS, {})
	sets.precast.WS['Requiescat'].Acc = set_combine(sets.precast.WS.Acc, {})

	-- Imperator
	
	-- Knights of Round

	-- Red Lotus Blade
	
	-- Requiescat
	sets.precast.WS['Requiescat'] = set_combine(sets.precast.WS, {})
	sets.precast.WS['Requiescat'].Acc = set_combine(sets.precast.WS.Acc, {})
	
	-- Sanguine Blade
	sets.precast.WS['Sanguine Blade'] = {}

	-- Savage Blade
	sets.precast.WS['Savage Blade'] = set_combine(sets.precast.WS, {n})
	sets.precast.WS['Savage Blade'].Acc = set_combine(sets.precast.WS.Acc, })
	
	-- Seraph Blade
	
	-- Swift Blade

	-- Swap to these on Moonshade using WS if at 3000 TP
	sets.MaxTP = {}
	sets.AccMaxTP = {}
	
-------------------------------------------------------------------------------------------------------------------
-- MISCELANEOUS SETS
-------------------------------------------------------------------------------------------------------------------

	

	
	--------------------------------------
	-- Idle/resting/defense/etc sets
	--------------------------------------



	--------------------------------------
	-- Defense sets
	--------------------------------------
	
	-- Extra defense sets.  Apply these on top of melee or defense sets.
	sets.Knockback = {}
	sets.MP = {}
	sets.passive.AbsorbMP = }
	sets.MP_Knockback = {}
	sets.Twilight = {}
	sets.TreasureHunter = set_combine(sets.TreasureHunter, {})
	
	-- Weapons sets
	sets.weapons.SakpataAegis = {}
	sets.weapons.NaeglingBlurred = {}
	sets.weapons.SakpataOchain = {}
	sets.weapons.ClubOchain = {}
	sets.weapons.DualWeapons = {}
	
	sets.defense.Block = {}
		
	sets.defense.PDT = {}
		
	sets.defense.PDT_HP = {}
		
	sets.defense.MDT = {}
		
	sets.defense.MDT_HP = {}

	sets.defense.MEVA = {}
		
	sets.defense.MEVA_HP = {}
		
	sets.defense.PDT_Reraise = set_combine(sets.defense.PDT_HP,{})
	sets.defense.MDT_Reraise = set_combine(sets.defense.MDT_HP,{})
		
	--------------------------------------
	-- Engaged sets
	--------------------------------------
	
	sets.engaged = {}

	sets.engaged.Acc = {}

	sets.engaged.DW = {}

	sets.engaged.DW.Acc = {}

	sets.engaged.Tank = {}
		
	sets.engaged.DDTank = {}
		
	sets.engaged.Acc.DDTank = {}
		
	sets.engaged.NoShellTank = {}
		
	sets.engaged.Reraise = set_combine(sets.engaged.Tank, sets.Reraise)
	sets.engaged.Acc.Reraise = set_combine(sets.engaged.Acc.Tank, sets.Reraise)
		
	--------------------------------------
	-- Custom buff sets
	--------------------------------------
	sets.buff.Doom = set_combine(sets.buff.Doom, {})
	sets.buff.Sleep = {}
	sets.buff.Cover = {"}
end

-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
	-- Default macro set/book
	if player.sub_job == 'NIN' then
		set_macro_page(1, 19)
	elseif player.sub_job == 'RUN' then
		set_macro_page(1, 19)
	elseif player.sub_job == 'RDM' then
		set_macro_page(1, 19)
	elseif player.sub_job == 'BLU' then
		set_macro_page(1, 19)
	elseif player.sub_job == 'DNC' then
		set_macro_page(1, 19)
	else
		set_macro_page(1, 19) --War/Etc
	end
end