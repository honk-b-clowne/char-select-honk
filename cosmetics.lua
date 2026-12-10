if not betterCoins then return end

betterCoins.add_cosmetic({
    name = "Sweetums' Judgement",
    key = "sweetJudge",
    desc = "A Cosmetic that summons him.",
    --texture = get_texture_info(),
    hooks = {
        [HOOK_ON_HUD_RENDER_BEHIND] = function()
            djui_hud_set_resolution(RESOLUTION_N64)
            local sW = djui_hud_get_screen_width()
            local sH = djui_hud_get_screen_height()
            
            local x = 0
            local y = sH*0.5 - 32
            djui_hud_render_rect(x, y, 64, 64)
        end,
    }
})