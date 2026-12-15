if not betterCoins then return end

local SWTM_EMOTION_NETURAL = 1
local SWTM_EMOTION_ANGRY = 2
local SWTM_EMOTION_GLAD = 3
local SWTM_EMOTION_SCARY = 4
local SWTM_EMOTION_FRICK = 5

local SOUND_SCARY_SCREAM = audio_stream_load("sonic-exe-scream.mp3")
audio_stream_set_volume_channel(SOUND_SCARY_SCREAM, MOD_AUDIO_CHANNEL_SFX)

local TEX_SWEETUMS_FRICK_TINY = get_texture_info("Sweetums-Frick-Tiny")
local TEX_SWEETUMS_FRICK_HEAD = get_texture_info("Sweetums-Frick-Head")
local TEX_SWEETUMS_FRICK_BODY = get_texture_info("Sweetums-Frick-Body")

local function rot_x(x, y, angle)
    return x * coss(angle) - y * sins(angle)
end

local function rot_y(x, y, angle)
    return x * sins(angle) + y * coss(angle)
end

local sweetumFrickTinyX = 0
local sweetumFrickTinyY = 0
local sweetumFrickTinyVelX = 0
local sweetumFrickTinyVelY = 0
local sweetumFrickRot = 0

local sweetumFrickAngleSpeed = 0;
local sweetumFrickGrabbed = false;
local sweetumFrickThrown = false;
local sweetumFrickXSpeed = 0;
local sweetumFrickYSpeed = 0;
local sweetumFrickBodyAngle = 0;
local sweetumFrickJumpOffset = 480;
local sweetumFrickJumpSpeed = 0;
local sweetumFrickAttackTimer = 0
local sweetumFrickAngleSpeed = 0;
local sweetumFrickRandomizer = 0;
local sweetumFrickGrabDelay = 30;
local sweetumFrickImageAngle = 0;
local sweetumFrickLastCam = 0
local sweetumFrickCamVelTarget = 0
local sweetumFrickCamVel = 0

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
        tex = get_texture_info("Sweetums-React-Empty"),
        func = function (state)
            local l = gLakituState
            local sW = djui_hud_get_screen_width()
            local sH = djui_hud_get_screen_height()
            local CurX = 0;
            local CurY = 0;
            local TargX = 0;
            local TargY = 0;
            sweetumFrickCamVelTarget = sweetumFrickCamVelTarget - math.s16(l.yaw - sweetumFrickLastCam)/0x2000*10
            sweetumFrickCamVelTarget = math.lerp(sweetumFrickCamVelTarget, 0, 0.1)
            sweetumFrickCamVel = math.lerp(sweetumFrickCamVel, sweetumFrickCamVelTarget, 0.1)
            sweetumFrickLastCam = l.yaw
            if state.emotionState == 0 then
                play_sound_with_freq_scale(SOUND_ACTION_UNSTUCK_FROM_GROUND, gGlobalSoundSource, 1.1)
                sweetumFrickTinyX = 0
                sweetumFrickTinyY = sH*0.5 - 32
                local jumpAngle = 0x1000 + math.random()*0x1000
                local jumpVel = 5 + math.random()*5
                sweetumFrickTinyVelX = sins(jumpAngle)*jumpVel
                sweetumFrickTinyVelY = coss(jumpAngle)*jumpVel
                state.emotionState = state.emotionState + 1
            elseif state.emotionState == 1 then
                sweetumFrickTinyX = sweetumFrickTinyX + sweetumFrickTinyVelX
                sweetumFrickTinyY = sweetumFrickTinyY - sweetumFrickTinyVelY
                sweetumFrickRot = sweetumFrickRot + (math.abs(sweetumFrickTinyVelY) + 1)*0x200

                sweetumFrickTinyVelY = sweetumFrickTinyVelY - 0.5
                if sweetumFrickTinyY > sH + 100 then
                    state.emotionState = state.emotionState + 1
                end
            elseif state.emotionState == 2 then
                sweetumFrickAngleSpeed = 0;
                sweetumFrickGrabbed = false;
                sweetumFrickThrown = false;
                sweetumFrickX = 0;
                sweetumFrickY = 0;
                sweetumFrickXSpeed = 0;
                sweetumFrickYSpeed = 0;
                sweetumFrickBodyAngle = 0;
                sweetumFrickJumpOffset = 240;
                sweetumFrickJumpSpeed = 0;
                sweetumFrickAttackTimer = 0
                sweetumFrickAngleSpeed = 0;
                sweetumFrickRandomizer = 0.8 + math.random()*0.4;
                sweetumFrickGrabDelay = 30;
                sweetumFrickImageAngle = 0;

                state.emotionState = state.emotionState + 1
            elseif state.emotionState == 3 then
                sweetumFrickX = sW*0.5 + rot_x(0, -80, sweetumFrickImageAngle) + sweetumFrickCamVel*10;
                sweetumFrickY = sH*0.5 + sweetumFrickJumpOffset + rot_y(0, -80, sweetumFrickImageAngle) - math.abs(sweetumFrickCamVel)*5;
                sweetumFrickJumpOffset = sweetumFrickJumpOffset + sweetumFrickJumpSpeed;
                sweetumFrickJumpSpeed = math.lerp(sweetumFrickJumpSpeed, (64 - sweetumFrickJumpOffset) / 4, 0.25);
                sweetumFrickImageAngle = degrees_to_sm64(math.sin(sweetumFrickAttackTimer * 10 * 1) * 10)*(math.min(12 - math.abs(sweetumFrickCamVel)/10, 1)) - sweetumFrickCamVel/10*0x2000;
                if math.abs(sweetumFrickCamVel) > 9 then
                    sweetumFrickXSpeed = sweetumFrickCamVel
                    sweetumFrickYSpeed = -math.abs(sweetumFrickCamVel)*0.5
                    play_sound_with_freq_scale(SOUND_ACTION_UNSTUCK_FROM_GROUND, gGlobalSoundSource, 0.9)
                    state.emotionState = state.emotionState + 1
                end
            elseif state.emotionState == 4 then
                sweetumFrickX = sweetumFrickX + sweetumFrickXSpeed;
                sweetumFrickY = sweetumFrickY + sweetumFrickYSpeed;
                sweetumFrickImageAngle = math.lerp(sweetumFrickImageAngle, atan2s(-sweetumFrickYSpeed, -sweetumFrickXSpeed), 0.1);
                sweetumFrickYSpeed = sweetumFrickYSpeed + 0.5;
                
                if (math.abs(sweetumFrickX - sW*0.5) > sW or math.abs(sweetumFrickY - sH*0.5) > sH) then
                    state.emotion = SWTM_EMOTION_NETURAL
                end
                --[[
                {
                    Active = false;
                    AttackTimer = 0;
                    audio_play_sound(SOUND_Crash, 8, false, 0.75, sign(320 - x), 1);
                }]]
            end

            --[[
            depth = 1;

            if (!Active)
            {
                var TimeToAttack = lerp(25, 11, AI / 20);
                
                if (AttackTimer > (TimeToAttack * Randomizer))
                {
                    initialize();
                    Active = true;
                    x = -999;
                    y = -999;
                    audio_play_sound(SOUND_Drop, 8, false, 0.5);
                    audio_play_sound(SOUND_Popup, 8, false, 0.5);
                    audio_play_sound((irandom(5) == 3) ? choose_from_array(SOUND_AppearRare) : choose_from_array(SOUND_Appear), 10, false, 0.8);
                }
            }
            else if (!Grabbed && !Thrown)
            {
            }
            else if (Grabbed && !Thrown)
            {
                var _XSpeed = (TargX - CurX) / 2;
                var _YSpeed = (TargY - CurY) / 2;
                var TargAngle = point_direction(0, 0, _XSpeed, 0) - 90;
                
                if (point_distance(0, 0, _XSpeed, 0) > 2)
                    image_angle += ((TargAngle - image_angle) / 10);
                
                image_angle += AngleSpeed;
                AngleSpeed = lerp(AngleSpeed, angle_difference(0, image_angle) * 0.3, 0.05);
                x += ((global.MouseX - x) / 2);
                y += ((global.MouseY - y) / 2);
                
                if (mouse_check_button_released(mb_left))
                {
                    XSpeed = (TargX - CurX) / 3;
                    YSpeed = (TargY - CurY) / 3;
                    
                    if (point_distance(XSpeed, YSpeed, 0, 0) >= 8)
                    {
                        Grabbed = false;
                        Thrown = true;
                        audio_play_sound(SOUND_Thrown, 8, false);
                        audio_play_sound(choose_from_array(SOUND_Yell), 10, false);
                    }
                    else
                    {
                        Grabbed = false;
                    }
                }
            }
            else if (Thrown)
            {
            }

                if (point_distance(x + rot_x(0, 80, image_angle), y + rot_y(0, 80, image_angle), global.MouseX, global.MouseY) <= 96 && mouse_check_button_pressed(mb_left) && GrabDelay <= 0)
                {
                    Grabbed = true;
                    audio_play_sound(SOUND_Pluck, 8, false);
                    mouse_clear(mb_left);
                }

                GrabDelay--;

                --state.emotion = SWTM_EMOTION_NETURAL
            end]]

            if state.emotionState < 3 then
                djui_hud_set_rotation(sweetumFrickRot, 0.5, 0.5)
                djui_hud_render_texture(TEX_SWEETUMS_FRICK_TINY, sweetumFrickTinyX, sweetumFrickTinyY, 1, 1)
            else
                local scale = 0.5
                --body
                djui_hud_set_rotation(sweetumFrickBodyAngle, scale, scale)
                djui_hud_render_texture(TEX_SWEETUMS_FRICK_BODY, sweetumFrickX + rot_x(0, 80, -sweetumFrickImageAngle) - TEX_SWEETUMS_FRICK_BODY.width*scale*0.5, sweetumFrickY + rot_y(0, 80, -sweetumFrickImageAngle) - TEX_SWEETUMS_FRICK_BODY.height*scale*0.5, scale, scale);
                --ears
                --djui_hud_render_texture(state[SWTM_EMOTION_SCARY].tex, 0, x + rot_x(-50, 0, image_angle), y + rot_y(-50, 0, image_angle), -1, 1, BodyAngle, c_white, 1);
                --djui_hud_render_texture(state[SWTM_EMOTION_SCARY].tex, 1, x + rot_x(50, 0, image_angle), y + rot_y(50, 0, image_angle), 1, 1, BodyAngle, c_white, 1);
                --head
                djui_hud_set_rotation(sweetumFrickImageAngle, scale, scale)
                djui_hud_render_texture(TEX_SWEETUMS_FRICK_HEAD, sweetumFrickX - TEX_SWEETUMS_FRICK_HEAD.width*scale*0.5, sweetumFrickY - TEX_SWEETUMS_FRICK_HEAD.height*scale*0.5, scale, scale);
            end
            djui_hud_set_rotation(0, 0, 0)
            sweetumFrickBodyAngle = sweetumFrickBodyAngle + ((math.s16(sweetumFrickImageAngle - sweetumFrickBodyAngle))) / 5;

            sweetumFrickAttackTimer = sweetumFrickAttackTimer + 0.016666666666666666*2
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