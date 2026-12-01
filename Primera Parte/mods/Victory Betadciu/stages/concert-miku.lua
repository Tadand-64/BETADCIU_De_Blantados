function onCreate()
    quickAdd('back', 'backgrounds/hatsunemiku/projectFunkin/bg', -737, -479, 0.6, 0.6, false, 1.2, 1.2)
    -------
    makeAnimatedLuaSprite('speakerbg', 'backgrounds/hatsunemiku/projectFunkin/speakers', -104, -104)
    addAnimationByPrefix('speakerbg', 'speakerbg', 'backspeakers', 24, false)
    setScrollFactor('speakerbg', 0.8, 0.8)
    addLuaSprite('speakerbg', false)

    quickAdd('backBase', 'backgrounds/hatsunemiku/projectFunkin/floorback', -515, 340, 0.85, 0.85, false, 1.4, 1.4)
    -------
    quickAdd('base', 'backgrounds/hatsunemiku/projectFunkin/floor', -594, 932, 1, 1, false, 1.4, 1.4)
    -------
    makeAnimatedLuaSprite('crowd', 'backgrounds/hatsunemiku/projectFunkin/crowd', -248, 1400)
    addAnimationByPrefix('crowd', 'bump', 'Crowd', 24, true)
    setScrollFactor('crowd', 1.1, 1.1);
    scaleObject('crowd', 0.8, 0.7);
    addLuaSprite('crowd', true)
    -----
    quickAdd('gradient', 'backgrounds/hatsunemiku/projectFunkin/grad', -350, -200, 0.6, 0.6, true, 1, 1)
    setProperty('gradient.alpha', 0.75)
    setBlendMode('gradient', 'add')
    screenCenter('gradient', 'xy')
    scaleObject('gradient', 1.2, 1.26);
end

local danced = false;

function onBeatHit()
    danced = not danced
    if curBeat % 2 == 0 then
        playAnimations('crowd', 'bump', true)
    end

    playAnimations('speakerbg', 'speakerbg', true)
end

function playAnimations(spriteName, animName, loop)
    if getProperty(spriteName .. '.active') then
        playAnim(spriteName, animName, loop)
    end
end

function quickAdd(name, path, x, y, scrollFactorX, scrollFactorY, front, scaleX, scaleY) -- Feel free to use my Function for optimizing code lol - M4TR1CUL4S0 ;)
    makeLuaSprite(name, path, x, y)
    setScrollFactor(name, scrollFactorX, scrollFactorY)
    scaleObject(name, scaleX, scaleY);
    if scaleX == nil then
        scaleX = 1
    end
    if scaleY == nil then
        scaleY = 1
    end
    addLuaSprite(name, front)
end