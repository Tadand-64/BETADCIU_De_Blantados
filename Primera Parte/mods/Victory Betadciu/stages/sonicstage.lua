function onCreate()
precacheImage("backgrounds/d-sides/mighty/main stage spoopy")

        makeLuaSprite('background ladders', 'backgrounds/d-sides/mighty/background ladders', -200, -290)
        setScrollFactor('background ladders', 0.9, 0.9)
        addLuaSprite('background ladders', false)

        makeLuaSprite('icicles background', 'backgrounds/d-sides/mighty/icicles background', -121, -75)
        setScrollFactor('icicles background', 0.9, 0.9)
        addLuaSprite('icicles background', false)

        makeLuaSprite('main stage', 'backgrounds/d-sides/mighty/main stage', -490, 6)
        setScrollFactor('main stage', 0.9, 0.9)

        makeLuaSprite('main stage spoopy', 'backgrounds/d-sides/mighty/main stage spoopy', -490, 6)
        setScrollFactor('main stage spoopy', 0.9, 0.9)
        setProperty("main stage spoopy.alpha", 0)

        makeLuaSprite('icicles foreground', 'backgrounds/d-sides/mighty/icicles foreground', -576, -200)
        setScrollFactor('icicles foreground', 2, 2)
        scaleObject('icicles foreground', 1.3, 1.3)

        addLuaSprite('background ladders', false)
        addLuaSprite('icicles backgrounds', false)
        addLuaSprite('main stage', false)
        addLuaSprite('main stage spoopy', false)
        addLuaSprite('icicles foreground', true)

end

function onEvent(n, v1, v2)
        if n == 'ChangeDaStage' then
                if v1 == 'exe' then
                        setProperty("main stage spoopy.alpha", 1)
                        setProperty("main stage.alpha", 0)          
                elseif v1 == 'faker' then
                        setProperty("main stage.alpha", 1)          
                        setProperty("main stage spoopy.alpha", 0)
                end
        end
end