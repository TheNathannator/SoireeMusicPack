--- STEAMODDED HEADER
--- MOD_NAME: Soirée
--- MOD_ID: Soirée
--- PREFIX: soiree
--- MOD_AUTHOR: [Vongola]
--- MOD_DESCRIPTION: Adds the Soirée music pack to Balatro. https://www.youtube.com/@vongol
--- BADGE_COLOUR: 680d6d
--- DEPENDENCIES: [Steamodded>=1.0.0~BETA-0301c]
--- VERSION: 1.0.0
--- PRIORITY: 1

----------------------------------------------
------------MOD CODE -------------------------

SMODS.Sound({
    key = "music1",
    path = "music1.ogg",
})

SMODS.Sound({
    key = "music2",
    path = "music2.ogg",
})

SMODS.Sound({
    key = "music3",
    path = "music3.ogg",
})

SMODS.Sound({
    key = "music4",
    path = "music4.ogg",
})

SMODS.Sound({
    key = "music5",
    path = "music5.ogg",
})

SMODS.Atlas({
    key = "modicon",
    path = "soiree_icon.png",
    px = 120,
    py = 120,
}):register()

local function enable_music(enabled)
    local soiree_music1 = SMODS.Sounds["soiree_music1"]
    local soiree_music2 = SMODS.Sounds["soiree_music2"]
    local soiree_music3 = SMODS.Sounds["soiree_music3"]
    local soiree_music4 = SMODS.Sounds["soiree_music4"]
    local soiree_music5 = SMODS.Sounds["soiree_music5"]

    if enabled then
        soiree_music1:create_replace_sound("music1")
        soiree_music2:create_replace_sound("music2")
        soiree_music3:create_replace_sound("music3")
        soiree_music4:create_replace_sound("music4")
        soiree_music5:create_replace_sound("music5")
    else
        local function remove_override(id, sound)
            -- HACK: remove sound from the sound override table
            -- SMODS.Sound.replace_sounds is not documented, so this is liable to
            -- break in future Steamodded versions if the implementation changes
            local replace = SMODS.Sound.replace_sounds[id]
            if replace and replace.key == sound.key then
                SMODS.Sound.replace_sounds[id] = nil
            end
        end

        remove_override("music1", soiree_music1)
        remove_override("music2", soiree_music2)
        remove_override("music3", soiree_music3)
        remove_override("music4", soiree_music4)
        remove_override("music5", soiree_music5)
    end
end

local config = SMODS.current_mod.config
enable_music(config.enable)

SMODS.current_mod.config_tab = function()
    return {n = G.UIT.ROOT, config = {r = 0.1, minw = 5.15, align = "cm", padding = 0.2, colour = G.C.BLACK}, nodes = {
        create_toggle({
            label = localize('soiree_enable', 'labels'),
            w = 1.25,
            ref_table = config,
            ref_value = 'enable',
            callback = enable_music,
        }),
    }}
end
