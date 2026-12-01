function onCreate()
    -- screenPulseDDTO setup
    makeLuaSprite('screenPulseDDTO', 'backgrounds/ddlc/ddto/bad_ending/vignetteend', 0, 0)
    setScrollFactor('screenPulseDDTO', 1, 1)
    setObjectCamera('screenPulseDDTO', 'camHUD')

    setGraphicSize('screenPulseDDTO', screenWidth, screenHeight)
    updateHitbox('screenPulseDDTO')
    screenCenter('screenPulseDDTO', 'xy')

    setProperty('screenPulseDDTO.alpha', 0.0001)
    addLuaSprite('screenPulseDDTO', true)
end


function onEvent(name, value1, value2)
    if name == 'Stab Border DDTO' then
        local val1 = tonumber(value1)
        if val1 == nil or val1 ~= val1 then
            val1 = 0.5
        end

        cancelTween('screenPulseTweenDDTO')
        setProperty('screenPulseDDTO.alpha', 1)
        doTweenAlpha('screenPulseTweenDDTO', 'screenPulseDDTO', 0.001, val1, 'circOut')
    end
end
