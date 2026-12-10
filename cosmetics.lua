if not betterCoins then return end

local SWTM_EMOTION_NETURAL = 1
local SWTM_EMOTION_ANGRY = 2
local SWTM_EMOTION_GLAD = 3
local SWTM_EMOTION_SCARY = 4
local SWTM_EMOTION_FRICK = 5

local SOUND_SCARY_SCREAM = audio_stream_load("sonic-exe-scream.mp3")
audio_stream_set_volume_channel(SOUND_SCARY_SCREAM, MOD_AUDIO_CHANNEL_SFX)

local sweetumFrickJumpX = 0
local sweetumFrickJumpY = 0
local sweetumFrickJumpVelX = 0
local sweetumFrickJumpVelY = 0

local m = gMarioStates[0]
local sweetumState = {
    prevEmotion = SWTM_EMOTION_NETURAL,
    emotion = SWTM_EMOTION_NETURAL,
    emotionState = 0,
    emotionTimer = 0,
    emotionTimerTarget = 30,
    -- Emotion Data
    [SWTM_EMOTION_NETURAL] = {
        tex = get_texture_info("Sweetums-React"),
    },
    [SWTM_EMOTION_ANGRY] = {
        tex = get_texture_info("Sweetums-React-Angry"),
    },
    [SWTM_EMOTION_GLAD] = {
        tex = get_texture_info("Sweetums-React-Glad"),
    },
    [SWTM_EMOTION_SCARY] = {
        tex = get_texture_info("Sweetums-React-Scary"),
    },
    [SWTM_EMOTION_FRICK] = {
        tex = get_texture_info("Sweetums-React-Angry"),
        func = function (state)
            local sH = djui_hud_get_screen_height()
            if state.emotionState == 0 then
                play_sound(SOUND_ACTION_UNSTUCK_FROM_GROUND, gGlobalSoundSource)
                sweetumFrickJumpX = 0
                sweetumFrickJumpY = sH*0.5 - 32
                local jumpAngle = 0x1000 + math.random()*0x1000
                local jumpVel = 5 + math.random()*5
                sweetumFrickJumpVelX = sins(jumpAngle)*jumpVel
                sweetumFrickJumpVelY = coss(jumpAngle)*jumpVel
                state.emotionState = state.emotionState + 1
            elseif state.emotionState == 1 then
                sweetumFrickJumpX = sweetumFrickJumpX + sweetumFrickJumpVelX
                sweetumFrickJumpY = sweetumFrickJumpY - sweetumFrickJumpVelY

                sweetumFrickJumpVelY = sweetumFrickJumpVelY - 0.5
                if sweetumFrickJumpY > sH + 100 then
                    state.emotionState = state.emotionState + 1
                end
            elseif state.emotionState == 2 then
                state.emotion = SWTM_EMOTION_NETURAL
            end

            djui_hud_render_texture(state[SWTM_EMOTION_SCARY].tex, sweetumFrickJumpX, sweetumFrickJumpY, 1, 1)
        end,
    },
}

local function sweetum_hud_render()
    djui_hud_set_resolution(RESOLUTION_N64)
    local sW = djui_hud_get_screen_width()
    local sH = djui_hud_get_screen_height()

    local emotionData = sweetumState[sweetumState.emotion]

    local x = 0
    local y = sH*0.5 - 32
    djui_hud_set_color(255, 255, 255, 255)
    djui_hud_render_texture(emotionData.tex, x, y, 1, 1)

    -- Emotion System
    if emotionData.func then
        emotionData.func(sweetumState)
    elseif sweetumState.emotion ~= SWTM_EMOTION_NETURAL then
        if sweetumState.emotionTimer > sweetumState.emotionTimerTarget then
            sweetumState.emotion = SWTM_EMOTION_NETURAL
        end
    else
        if math.random() < 0.01 then
            sweetumState.emotion = math.random(2, #sweetumState)
        end
    end

    sweetumState.emotionTimer = sweetumState.emotionTimer + 1
    if sweetumState.prevEmotion ~= sweetumState.emotion then
        sweetumState.prevEmotion = sweetumState.emotion
        sweetumState.emotionTimer = 0
        sweetumState.emotionState = 0
        sweetumState.emotionTimerTarget = 10 + math.random()*80

        audio_stream_stop(SOUND_SCARY_SCREAM)
        if sweetumState.emotion == SWTM_EMOTION_SCARY then
            audio_stream_play(SOUND_SCARY_SCREAM, true, 0.8)
            if math.random() < 0.2 then
                sweetumState.emotionTimerTarget = 150
            else
                sweetumState.emotionTimerTarget = 2 + math.random()*8
            end
        end
    end
end

betterCoins.add_cosmetic({
    name = "Sweetums' Judgement",
    key = "sweetJudge",
    desc = "A Cosmetic that summons him.",
    --texture = get_texture_info(),
    hooks = {
        [HOOK_ON_HUD_RENDER_BEHIND] = sweetum_hud_render,
    }
})