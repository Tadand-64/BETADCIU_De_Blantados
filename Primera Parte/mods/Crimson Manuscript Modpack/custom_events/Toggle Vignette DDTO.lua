function onCreate()
    makeLuaSprite('vignetteDDTO', 'backgrounds/ddlc/ddto/bad_ending/vignette', 0, 0)
    setScrollFactor('vignetteDDTO', 0, 0)
    setObjectCamera('vignetteDDTO', 'camHUD') 
    setProperty('vignetteDDTO.alpha', 0.00001)
    
    addLuaSprite('vignetteDDTO', true)
end


function onEvent(name, value1, value2)
    if name == 'Toggle Vignette DDTO' then
        local val1 = tonumber(value1)
        local val2 = tonumber(value2)

        if val1 == nil or val1 ~= val1 then
            val1 = 0
        end

        if val2 == nil or val2 ~= val2 or val2 == 0 then
            val2 = 0.0001
        end

        cancelTween('vignetteAlphaTween')

        doTweenAlpha('vignetteAlphaTween', 'vignetteDDTO', val1, val2, 'linear')
    end
end