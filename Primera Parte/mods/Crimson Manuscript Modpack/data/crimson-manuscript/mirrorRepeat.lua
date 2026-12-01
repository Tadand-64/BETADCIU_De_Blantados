local useOnGame = true
local useOnHUD = false

local defaultX = 0
local defaultY = 0
local defaultAngle = 0
local defaultZoom = 1

local defaultDirections = 16.0
local defaultQuality = 1.0
local defaultRadius = 0

function onCreatePost()
    makeLuaSprite('mirror', '', defaultX,defaultY)
    setProperty('mirror.angle', defaultAngle)
    makeLuaSprite('mirrorZoom', '', defaultZoom,0)

    initLuaShader("mirror_repeat")
    makeLuaShader("MirrorRepeat", "mirror_repeat")
    makeLuaSprite("mirrorRepeatObj", "")
    setSpriteShader("mirrorRepeatObj", "MirrorRepeat")

    if useOnGame then 
        setCameraShader("camGame", "MirrorRepeat")
    end
    if useOnHUD then
        setCameraShader("camHUD", "MirrorRepeat")
    end

   
    updateShader()
end

function updateShader()
    setShaderFloat("mirrorRepeatObj", "x", getProperty("mirror.x"))
    setShaderFloat("mirrorRepeatObj", "y", getProperty("mirror.y"))
    setShaderFloat("mirrorRepeatObj", "angle", getProperty("mirror.angle"))
    setShaderFloat("mirrorRepeatObj", "zoom", getProperty("mirrorZoom.x"))
end

function onUpdatePost(elapsed)
    updateShader()
end
--[[
function onBeatHit()

    --example tweens, you can do these in a different script
    if curBeat == 4 then 
        doTweenX('mirrorX', 'mirror', 1, crochet*0.001, 'cubeOut')
        doTweenY('mirrorY', 'mirror', 1, crochet*0.001, 'cubeOut')
        doTweenAngle('mirrorAngle', 'mirror', 360, crochet*0.001*4, 'cubeOut')
        doTweenX('mirrorZoom', 'mirrorZoom', 2, crochet*0.001, 'cubeOut') --tweens the zoom

        doTweenX('blurSize', 'blurSize', 8, crochet*0.001, 'cubeOut') --tweens the blur
        doTweenX('blurQuality', 'blurQuality', 3, crochet*0.001, 'cubeOut')
        doTweenX('blurDirections', 'blurDirections', 16, crochet*0.001, 'cubeOut')
    end
end
]]--