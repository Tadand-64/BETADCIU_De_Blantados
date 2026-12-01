bgPath = 'backgrounds/impostor/victory/'

function onCreate()
    luaDebugMode = true
    makeAnimatedLuaSprite("victoryText", bgPath..'victorytext', 410, 75)
    addAnimationByPrefix('victoryText', 'expand', 'VICTORY', 24, false)
    setScrollFactor('victoryText', 0.8, 0.8)
    addLuaSprite('victoryText')

    makeAnimatedLuaSprite("bgVic", bgPath..'vic_bgchars', -97.75, 191.85)
    addAnimationByPrefix('bgVic', 'bop', 'lol thing', 24, false)
    setScrollFactor('bgVic', 0.9, 0.9)
    addLuaSprite('bgVic')

    makeLuaSprite("fogBack", bgPath..'fog_back', 338.15, 649.4)
    setScrollFactor('fogBack', 0.95, 0.95)
    setProperty('fogBack.alpha', 0.16)
    addLuaSprite('fogBack')

    makeLuaSprite("fogMid", bgPath..'fog_mid', -192.9, 607.25)
    setScrollFactor('fogMid', 0.975, 0.975)
    setProperty('fogMid.alpha', 0.19)
    addLuaSprite('fogMid')

    makeLuaSprite("spotlights", bgPath..'victory_spotlights', 119.4, 0)
    setProperty('spotlights.alpha', 0.69) -- nice.
    setBlendMode('spotlights', 'add')
    addLuaSprite('spotlights', true)

    makeAnimatedLuaSprite("vicPulse", bgPath..'victory_pulse', -269.85, 261.05)
    addAnimationByPrefix('vicPulse', 'pulsate', 'animatedlight', 24, false)
    setBlendMode('vicPulse', 'add')
    addLuaSprite('vicPulse', true)

    makeLuaSprite("fogFront", bgPath..'fog_front', -875.8, 873.70)
    setScrollFactor('fogFront', 1.5, 1.5)
    setProperty('fogFront.alpha', 0.44)
    addLuaSprite('fogFront', true)
end

function onBeatHit()
    if curBeat % 2 == 0 then
        playAnim("victoryText", 'expand', true)
    end
    if curBeat % 1 == 0 then
        playAnim("vicPulse", 'pulsate', true)
        playAnim("bgVic", 'bop', true)
    end
end