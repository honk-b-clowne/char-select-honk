-- name: [CS] \\#fdfd69\\Honk \\#00baff\\B. \\#fd00cc\\Clowne
-- description: who is that... q\n\nMade by: guess\n\n\\#ff7777\\This Pack requires Character Select\nto use as a Library!

local TEXT_MOD_NAME = get_active_mod().name

-- Stops mod from loading if Character Select isn't on, Does not need to be touched
if not _G.charSelectExists then
    djui_popup_create("\\#ffffdc\\\n"..TEXT_MOD_NAME.."\nRequires the Character Select Mod\nto use as a Library!\n\nPlease turn on the Character Select Mod\nand Restart the Room!", 6)
    return 0
end

--[[
    Everything from here down is character data, and is loaded at the end of the file

    Note that most things here are noted out via use of '--', if there is any
    functionality you'd want to use then remove the '--' in front of the functions.

    If needbe, Replace CHAR in the tables with your character's name
    Ex: E_MODEL_CHAR -> E_MODEL_SQUISHY

    Ensure all file naming is unique from other mods.
    Prefixing your files with your character's name should work fine
    Ex: life-icon.png -> squis-icon.png

    API Documentation for Character Select can be found below:
    https://github.com/Squishy6094/character-select-coop/wiki/API-Documentation

    Use this if you're curious on how anything here works >v<
]]
--- Pets n Such ---

if _G.wpets then
    local E_MODEL_BUCKET = smlua_model_util_get_id('bucket_geo')
    local ID_BUCKET = _G.wpets.add_pet({
	    name = "Bucket", credit = "Honk B. Clowne",
	    description = "bro it's bucket",
	    modelID = E_MODEL_BUCKET,
	    scale = 1.0, yOffset = 0, flying = false
    })

    _G.wpets.set_pet_anims_head(ID_BUCKET)

    _G.wpets.set_pet_sounds(ID_BUCKET, {
	    spawn = 'frying_pan_hit_02.ogg',
	    happy = 'bucket.ogg',
	    vanish = 'frying_pan_hit_02.ogg',
	    step = nil,
    })
end

--- Load Models ---
local E_MODEL_HONK = smlua_model_util_get_id("honk_geo")      -- Located in "actors"

--- Load Textures ---
local TEX_HONK_LIFE_ICON = get_texture_info("Honk64-life-icon-32p") -- Located in "textures"

-- All sound files are located in "sound" folder
local VOICETABLE_HONK = {
    [CHAR_SOUND_OKEY_DOKEY] =        'honk_burp.ogg', -- Starting game
	[CHAR_SOUND_LETS_A_GO] =         'honk_burp.ogg', -- Starting level
	[CHAR_SOUND_GAME_OVER] =         'honk_gameover.ogg', -- Game Overed
	[CHAR_SOUND_PUNCH_YAH] =         {'honk_dash1.ogg', 'honk_dash2.ogg', 'honk_dash3.ogg'}, -- Punch 1
	[CHAR_SOUND_PUNCH_WAH] =         {'honk_dash1.ogg', 'honk_dash2.ogg', 'honk_dash3.ogg'}, -- Punch 2
	[CHAR_SOUND_PUNCH_HOO] =         {'honk_dash1.ogg', 'honk_dash2.ogg', 'honk_dash3.ogg'}, -- Punch 3
	[CHAR_SOUND_YAH_WAH_HOO] =       {'honk_ay.ogg', 'honk_chu.ogg', 'honk_bup.ogg'}, -- First Jump Sounds
	[CHAR_SOUND_HOOHOO] =            'toad_hoo.ogg', -- Second jump sound
	[CHAR_SOUND_YAHOO_WAHA_YIPPEE] = 'toad_yeahhaha.ogg', -- Triple jump sounds
	[CHAR_SOUND_UH] =                'honk_crash1.ogg', -- Soft wall bonk
	[CHAR_SOUND_UH2] =               'honk_jeez.ogg', -- Quick ledge get up
	[CHAR_SOUND_UH2_2] =             'honk_bb_nice.ogg', -- Landing after long jump
	[CHAR_SOUND_DOH] =               'honk_crash2.ogg', -- Hard wall bonk
	[CHAR_SOUND_OOOF] =              'honk_bb_wtf.ogg', -- Attacked in air
	[CHAR_SOUND_OOOF2] =             {'honk_bb_dammit0.ogg', 'honk_bb_dammit1.ogg'}, -- Land from hard bonk
	[CHAR_SOUND_HAHA] =              'honk_bb_alright.ogg', -- Landing triple jump
	[CHAR_SOUND_HAHA_2] =            'honk_ohmygod.ogg', -- Landing in water from big fall
	[CHAR_SOUND_YAHOO] =             {'toad_hoo.ogg', 'toad_yeahhaha.ogg'}, -- Long jump
	[CHAR_SOUND_DOH] =               {'honk_bb_ow1.ogg', 'honk_bb_ow2.ogg', 'honk_bb_ow3.ogg'}, -- Long jump wall bonk
	[CHAR_SOUND_WHOA] =              'honk_lucky.ogg', -- Grabbing ledge
	[CHAR_SOUND_EEUH] =              'honk_ohmygod.ogg', -- Climbing over ledge
	[CHAR_SOUND_WAAAOOOW] =          'Screams_Male_03.ogg', -- Falling a long distance
	[CHAR_SOUND_TWIRL_BOUNCE] =      {'honk_spin1.ogg', 'honk_spin2.ogg', 'honk_spin3.ogg'}, -- Bouncing off of a flower spring
	[CHAR_SOUND_GROUND_POUND_WAH] =  'honk_bup.ogg', -- Ground Pound after startup
	[CHAR_SOUND_WAH2] =              'honk_bb_thatswhatimtalkinabout.ogg', -- Throwing something
	[CHAR_SOUND_HRMM] =              'honk_myshoulder.ogg', -- Lifting something
	[CHAR_SOUND_HERE_WE_GO] =        'honk_bb_ohokay.ogg', -- Star get
	[CHAR_SOUND_SO_LONGA_BOWSER] =   {'honk_bb_dididothat.ogg', 'honk_sorry.ogg', 'honk_bb_misinput.ogg'}, -- Throwing Bowser
--DAMAGE
	[CHAR_SOUND_ATTACKED] =          {'honk_bb_ow1.ogg', 'honk_bb_ow2.ogg', 'honk_bb_ow3.ogg'}, -- Damaged
	[CHAR_SOUND_PANTING] =           'honk_low.ogg', -- Low health
	[CHAR_SOUND_PANTING_COLD] =      'honk_phew.ogg', -- Getting cold
	[CHAR_SOUND_ON_FIRE] =           {'honk_bb_scream0.ogg', 'honk_bb_scream1.ogg', 'Screams_Male_03.ogg'},  -- Burned
--SLEEP SOUNDS
	[CHAR_SOUND_IMA_TIRED] =         'honk_sleepy.ogg', -- Mario feeling tired
	[CHAR_SOUND_YAWNING] =           'YawnOfAgony.ogg', -- Mario yawning before he sits down to sleep
	[CHAR_SOUND_SNORING1] =          'honk_snore1.ogg', -- Snore Inhale
	[CHAR_SOUND_SNORING2] =          'honk_snore2.ogg', -- Exhale
	[CHAR_SOUND_SNORING3] =          'honk_sleeptalk.ogg', -- Sleep talking / mumbling
--COUGHING (USED IN THE GAS MAZE)
	[CHAR_SOUND_COUGHING1] =         'honk_laugh1.ogg', -- Cough take 1
	[CHAR_SOUND_COUGHING2] =         'honk_laugh2.ogg', -- Cough take 2
	[CHAR_SOUND_COUGHING3] =         'honk_laugh3.ogg', -- Cough take 3
--DEATH
	[CHAR_SOUND_DYING] =             'honk_bb_sorryidied.ogg', -- Dying from damage
	[CHAR_SOUND_DROWNING] =          'honk_drown.ogg', -- Running out of air underwater
	[CHAR_SOUND_MAMA_MIA] =          {'honk_bb_yousuck.ogg', 'honk_real.ogg'}, -- Booted out of level
}

_G.charSelect.character_add_voice(E_MODEL_HONK, VOICETABLE_HONK)


local CAPTABLE_HONK = {
    normal = smlua_model_util_get_id("honk_capnormal_geo"),
    wing = smlua_model_util_get_id("honk_capwing_geo"),
    metal = smlua_model_util_get_id("honk_capmetal_geo"),
}

local PALETTE_HONK = {
    [PANTS]  = "252525",
    [SHIRT]  = "ffffff",
    [GLOVES] = "00baff",
    [SHOES]  = "ffffff",
    [HAIR]   = "ffffff",
    [SKIN]   = "fdfd69",
    [CAP]    = "00baff",
	[EMBLEM] = "fd00cc"
}
local PALETTE_HONK_CLASSIC = {
    [PANTS]  = "252525",
    [SHIRT]  = "ffffff",
    [GLOVES] = "fd00cc",
    [SHOES]  = "ffffff",
    [HAIR]   = "ffffff",
    [SKIN]   = "fdfd69",
    [CAP]    = "fd00cc",
	[EMBLEM] = "00baff"
}
local PALETTE_HONK_RETRO = {
    [PANTS]  = "000000",
    [SHIRT]  = "ffffff",
    [GLOVES] = "5182ff",
    [SHOES]  = "ffffff",
    [HAIR]   = "ffffff",
    [SKIN]   = "cbd320",
    [CAP]    = "5182ff",
	[EMBLEM] = "db41c3"
}
local PALETTE_HONK_SANS = {
    [PANTS]  = "000000",
    [SHIRT]  = "ffffff",
    [GLOVES] = "00baff",
    [SHOES]  = "00baff",
    [HAIR]   = "ffffff",
    [SKIN]   = "ffffff",
    [CAP]    = "00baff",
	[EMBLEM] = "00baff"
}
local PALETTE_HONK_KING = {
    [PANTS]  = "fcb800",
    [SHIRT]  = "fcb800",
    [GLOVES] = "ac1000",
    [SHOES]  = "ac1000",
    [HAIR]   = "ffffff",
    [SKIN]   = "fcb800",
    [CAP]    = "fcb800",
	[EMBLEM] = "ac1000"
}
local PALETTE_HONK_HENGUS = {
    [PANTS]  = "087093",
    [SHIRT]  = "00ffad",
    [GLOVES] = "252525",
    [SHOES]  = "ffffff",
    [HAIR]   = "ffffff",
    [SKIN]   = "09baf5",
    [CAP]    = "c59040",
	[EMBLEM] = "252525"
}
local PALETTE_HONK_GAMI = {
    [PANTS]  = "c24445",
    [SHIRT]  = "c24445",
    [GLOVES] = "39191a",
    [SHOES]  = "ffffff",
    [HAIR]   = "ffffff",
    [SKIN]   = "6d4635",
    [CAP]    = "d7663a",
	[EMBLEM] = "39191a"
}
local PALETTE_HONK_SQUISHY = {
    [PANTS]  = "2a2a30",
    [SHIRT]  = "d5c600",
    [GLOVES] = "121331",
    [SHOES]  = "ffffff",
    [HAIR]   = "ffffff",
    [SKIN]   = "3d2121",
    [CAP]    = "2a2a30",
	[EMBLEM] = "0e2502"
}
local PALETTE_HONK_GREEN = {
    [PANTS]  = "062200",
    [SHIRT]  = "38b114",
    [GLOVES] = "38b114",
    [SHOES]  = "ffffff",
    [HAIR]   = "ffffff",
    [SKIN]   = "68d343",
    [CAP]    = "38b114",
	[EMBLEM] = "38b114"
}


local HEALTH_METER_HONK = {
    label = {
        left = get_texture_info("honkhealth-left"),
        right = get_texture_info("honkhealth-right"),
    },
    pie = {
        [1] = get_texture_info("honkhealth-1"),
        [2] = get_texture_info("honkhealth-2"),
        [3] = get_texture_info("honkhealth-3"),
        [4] = get_texture_info("honkhealth-4"),
        [5] = get_texture_info("honkhealth-5"),
        [6] = get_texture_info("honkhealth-6"),
        [7] = get_texture_info("honkhealth-7"),
        [8] = get_texture_info("honkhealth-8"),
    }
}
    
-- Animations
local newAnims = {
    [charSelect.CS_ANIM_MENU] = "CS_INTRO",
    [CHAR_ANIM_DIVE] = "DIVE",
}

--[[
    Everything from here down where the data is applied

    Note that nothing here other than the 'character_add' function
    is required for a custom character, if you don't have the assets
    then feel free to remove the function from the functions below
]]

local function on_character_select_load()
    -- Adds the custom character to the Character Select Menu
    CT_HONK = _G.charSelect.character_add(
        "Honk B. Clowne", -- Character Name
        "lol", -- Description
        "i did this", -- Credits
        "fdfd69",           -- Menu Color
        E_MODEL_HONK,       -- Character Model
        CT_MARIO,           -- Override Character
        TEX_HONK_LIFE_ICON, -- Life Icon
        1                   -- Camera Scale
    )
    _G.charSelect.character_set_nickname(CT_HONK, "Honk")

    _G.charSelect.character_add_caps(E_MODEL_HONK, CAPTABLE_HONK)

    -- Adds a celebration star to your character
    -- (Models do not exist in template)
    --_G.charSelect.character_add_celebration_star(E_MODEL_CHAR, E_MODEL_CHAR_STAR, TEX_CHAR_STAR_ICON)

    -- Adds a palette to your character
    _G.charSelect.character_add_palette_preset(E_MODEL_HONK, PALETTE_HONK, "the silly")

    _G.charSelect.character_add_palette_preset(E_MODEL_HONK, PALETTE_HONK_CLASSIC, "old")

    _G.charSelect.character_add_palette_preset(E_MODEL_HONK, PALETTE_HONK_RETRO, "older")

    _G.charSelect.character_add_palette_preset(E_MODEL_HONK, PALETTE_HONK_SANS, "mega lovin' ya")

    _G.charSelect.character_add_palette_preset(E_MODEL_HONK, PALETTE_HONK_KING, "card cueen")

    _G.charSelect.character_add_palette_preset(E_MODEL_HONK, PALETTE_HONK_HENGUS, "blue man! ahh!!!")

    _G.charSelect.character_add_palette_preset(E_MODEL_HONK, PALETTE_HONK_GAMI, "the titular")

    _G.charSelect.character_add_palette_preset(E_MODEL_HONK, PALETTE_HONK_SQUISHY, "li'l miss coins")

    _G.charSelect.character_add_palette_preset(E_MODEL_HONK, PALETTE_HONK_GREEN, "green honk")

    -- Physbones for the orbs
    init_physbone_chain(E_MODEL_HONK, 0, .3, 1, 90, 90, nil) -- Left Orb
    init_physbone_chain(E_MODEL_HONK, 1, .3, 1, 90, 90, nil) -- Right Orb
    init_physbone_chain(E_MODEL_HONK, 2, .3, 1, 90, 90, nil) -- Left Orb (Capless)
    init_physbone_chain(E_MODEL_HONK, 3, .3, 1, 90, 90, nil) -- Right Orb (Capless)

    _G.charSelect.character_add_health_meter(CT_HONK, HEALTH_METER_HONK)

    -- Gives your character(s) a category in the menu
    _G.charSelect.character_set_category(CT_CHAR, TEXT_MOD_NAME)

    -- Loads Animations
    _G.charSelect.character_add_animations(E_MODEL_HONK, newAnims)

    -- Adds credits to the credits menu
    _G.charSelect.credit_add(TEXT_MOD_NAME, "Honk B. Clowne", "honk")
    _G.charSelect.credit_add(TEXT_MOD_NAME, "Squishy6094", "Better Coins Compatability")
    _G.charSelect.credit_add(TEXT_MOD_NAME, "Denpakei", "Animation, Physbone help")
    _G.charSelect.credit_add(TEXT_MOD_NAME, "FunkyMonkeyJay", "Coding, Physbone help")
    _G.charSelect.credit_add(TEXT_MOD_NAME, "Boom! Buster, Mario Kart 64", "I stole voicelines from these")
end

-- Waits until the API is fully loaded before adding chars, just to be safe
hook_event(HOOK_ON_MODS_LOADED, on_character_select_load)