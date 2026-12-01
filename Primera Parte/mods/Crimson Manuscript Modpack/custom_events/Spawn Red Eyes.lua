

function onCreate()
    precacheImage("backgrounds/ddlc/ddto/bad_ending/EyeMidwayBG")
    
    makeAnimatedLuaSprite("funnyEyes", "backgrounds/ddlc/ddto/bad_ending/EyeMidwayBG", 0, 0)
    addAnimationByPrefix("funnyEyes", "idle", "MidwayBG", 24, true)
    playAnim("funnyEyes", "idle", true)

    setScrollFactor("funnyEyes", 1, 1)
    setProperty("funnyEyes" .. ".alpha", 0.0001)
    setObjectCamera("funnyEyes", "camHUD")
    
    setGraphicSize("funnyEyes", screenWidth, screenHeight, true)
    screenCenter("funnyEyes", "xy")
    addLuaSprite("funnyEyes", false)
end

function onEvent(name, value1, value2)
    if name == "Spawn Red Eyes" then
        local val1 = (value1 or ""):lower()

        if val1 == "fadeout" then
            -- Fade the eyes out
            local duration = tonumber(value2)
            if duration == nil or duration ~= duration then -- NaN check
                duration = 1
            end

            doTweenAlpha("eyesFadeOut", "funnyEyes", 0.001, duration, "circOut")
        else
            setProperty("funnyEyes" .. ".alpha", 1)
            playAnim("funnyEyes", "idle", true)
            cameraFlash("game", "FF0000", 0.5, true)
        end
    end
end
