function onCreate()
    precacheImage("backgrounds/ddlc/ddto/bad_ending/MarkovEyes")
end

local eyeSprites = {}

function onEvent(n, v1, v2, v3)
    if n == 'Eye Popup DDTO' then
        local val1 = tonumber(v1) or 0
        local val2 = tonumber(v2) or 0

        local eyeName = 'eye_' .. #eyeSprites + 1
        local eye = nil

        for _, existingEye in ipairs(eyeSprites) do
            if getProperty(existingEye .. '.visible') == false then
                eye = existingEye
                break
            end
        end

        if not eye then
            eye = 'eye_' .. (#eyeSprites + 1)

            makeAnimatedLuaSprite(eye, 'backgrounds/ddlc/ddto/bad_ending/MarkovEyes', 0, 0)   
            addAnimationByPrefix(eye, 'idle', 'MarkovWindow', 24, false)
            playAnim(eye, 'idle', true)
            setScrollFactor(eye, 0, 0)
            setObjectCamera(eye, "camHUD")
            
            addLuaSprite(eye, true)
            setObjectOrder(eye, getObjectOrder("scoreTxt") + 1)
        else
            setProperty(eye .. '.visible', true)
            playAnim(eye, 'idle', true)
        end

        setProperty(eye..".x", val1)
        setProperty(eye..".y", val2)
        
        table.insert(eyeSprites, eye)

        runTimer('eyeTimer_' .. eye, 4.61)
    end
end

function onTimerCompleted(tag)
    if tag:find('eyeTimer_') then
        local eye = tag:sub(10)
        if eye then
            setProperty(eye .. '.visible', false)
        end
    end
end
