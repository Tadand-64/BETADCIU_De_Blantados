turnOffBotplay = false -- bar transition thing

function onCreate()
    luaDebugMode = true
    addTheSprites()
    precacheNoteSplashes() -- temp function since this is not implemented on the source yet
end

holdsEnabledDefault = true

function onCreatePost()
    holdsEnabledDefault = getPropertyFromClass("ClientPrefs", "data.holdCovers")
    setupStuff()
end

ogStrumXPos = {}
ogStrumYPos = {}
HQStrumXPos = {57, 185, 313, 441, 707, 835, 963, 1091}

-- FIX: en este engine las flechas pueden no existir todavia en onStartCountdown.
-- Se guardan sus posiciones solo cuando ya existen (y con valores por defecto si no).
local function captureStrumPositions()
    if #ogStrumXPos >= 8 then return end
    local tmpX, tmpY = {}, {}
    for i = 0,7 do
        local x = getPropertyFromGroup('strumLineNotes', i, 'x')
        local y = getPropertyFromGroup('strumLineNotes', i, 'y')
        if x == nil or y == nil then return end
        tmpX[i+1] = x
        tmpY[i+1] = y
    end
    ogStrumXPos = tmpX
    ogStrumYPos = tmpY
end

local function fallbackStrumPositions()
    if #ogStrumXPos >= 8 then return end
    for i = 0,7 do
        ogStrumXPos[i+1] = (i < 4) and (92 + 112*i) or (732 + 112*(i-4))
        ogStrumYPos[i+1] = downscroll and 570 or 50
    end
end

function onStartCountdown()
    captureStrumPositions()
end

function onCountdownStarted()
    captureStrumPositions()
end


function onEvent(n, v1, v2)
    switch(n, {
        ['Blank Event'] = function ()
            switch(v1 , {
                ['show hud'] = function ()
                    if v2 ~= 'instant' then
                        doTweenAlpha('camHUDAlphaTween', 'camHUD', 1, 1, "sineOut")
                    end
                end,

                ['victory start'] = function ()
                    if v2 == "finish" then
                        cancelTween("camHUDAlphaTween")
                        setProperty("camHUD.alpha", 1)
                        return
                    end
                    doTweenAlpha('camHUDAlphaTween', 'camHUD', 1, 1, "sineOut")
                    setProperty("bgJelq.alpha", 1)
                end,

                ['do dot transition'] = function ()
					cameraFlash("camHUDnoZoom", 'FFFFFF', 1, true)

					for i = 0,100 do
						setProperty('dot'..i..'.x', 0)
						setProperty('dot'..i..'.y', -1000)
						setProperty("dot"..i..".alpha", 1)
						setProperty("dot"..i..".x", getRandomInt(-100, daWidth + 100))
						setProperty("dot"..i..".y", getProperty("dot"..i..".y") - getRandomInt(-500, 500))
						setProperty("dot"..i..".velocity.x", getRandomInt(-50, 50))
						setProperty("dot"..i..".velocity.y", getRandomInt(1500, 3000))
		
						local colorTable = {"FDD784", "E589A0", "6FC0D6", "B3586F"}
		
						setProperty("dot"..i..".color", getColorFromHex(colorTable[getRandomInt(1, 4)]))
						setObjectOrder("dot"..i, getObjectOrder("iconP2") + 1)
		
						setObjectCamera("dot"..i, "camHUDnoZoom")
					end		
				end,

                ['eternal star setup'] = function ()
                    triggerEvent("HQ Ratings")
					triggerEvent("Change Moving Camera Pos", "", "")
					changeGFAuto('emptygf')

                    setProperty("camGame.zoom", getProperty('camGame.zoom') + 0.10)
                    setProperty("camHUD.zoom", getProperty('camHUD.zoom') + 0.15)

					setProperty('kyubey.x', getProperty('speaker.x')+325)
					setProperty('kyubey.y', getProperty('speaker.y')-70)

					setProperty('mami.alpha', 0)
					setProperty('kyubey.alpha', 1)
                    setProperty("bgJelq.alpha", 0)
                    setObjectOrder("kyubey", getObjectOrder("boyfriend")-1)
				end,

                ['snap shit'] = function ()
                    switch(v2, {
                        ['miku'] = function ()
                            setProperty('kyubey.alpha', 0)
                            triggerEvent("HQ Ratings")

                            -- triggerEvent("Snap Moving Camera To Target", "dad")
                            setProperty("followChars", false)
                            cameraSnap("camGame", 529, 692)
                            setProperty('camFollow.x', 529)
                            setProperty('camFollow.y', 692)
                            setProperty("defaultCamZoom", 1.4)
                            setProperty("camGame.zoom", 1.4)
                        end,
                        ['2011x'] = function ()
                            setProperty("followChars", true)
                            triggerEvent("Snap Moving Camera To Target", "boyfriend")
                            setProperty("followChars", false)
                            cameraSnap("camGame", 1303, 787)
                            setProperty('camFollow.x', 1303)
                            setProperty('camFollow.y', 787)
                        end,
                        ['teto'] = function ()
                            setProperty("icicles foreground.y", -400)
                            setProperty("icicles background.y", -275)

                            setProperty("followChars", true)
                            setProperty('dad.x', getProperty('dad.x') + 290)
                            triggerEvent("Change Moving Camera Pos", "", "")
                            triggerEvent("Snap Moving Camera To Target", "dad")
                            setProperty("followChars", false)
                            cameraSnap("camGame", 550, 273)
                            setProperty('camFollow.x', 550)
                            setProperty('camFollow.y', 273)
                            setProperty("defaultCamZoom", 1.3)
                            setProperty("camGame.zoom", 1.3)

                            setProperty("boyfriend.alpha", 0)
                        end,
                        ['mighty'] = function ()
                            setProperty("followChars", true)
                            triggerEvent("Snap Moving Camera To Target", "boyfriend")
                            setProperty("followChars", false)
                            cameraSnap("camGame", 1120, 450)
                            setProperty('camFollow.x', 1120)
                            setProperty('camFollow.y', 450)

                            setProperty("dad.alpha", 0)
                            setProperty("boyfriend.alpha", 1)
                        end
                    })

                    setProperty("camGame.zoom", getProperty('camGame.zoom') + 0.10)
                    setProperty("camHUD.zoom", getProperty('camHUD.zoom') + 0.15)
                end,

                ['setup i miss the quiet'] = function ()
                    -- setObjectCamera('blackscreen', 'camHUDnoZoom')
                    -- setProperty("blackscreen.alpha", 1)

                    setProperty("camHUD.zoom", getProperty('camHUD.zoom') + 0.15)
                    changeStage("Blank Stage") -- hehe
                    setProperty("dad.alpha", 0)
                    setProperty("boyfriend.alpha", 0)

                    -- setProperty("blackscreen.alpha", 0)
                end,

                ['imtq stuff'] = function ()
                    setProperty("dad.x", getProperty("dad.x") + 790)
                    setProperty("dad.y", getProperty("dad.y") + 1000)

                    doTweenY("dadYTween", 'dad', getProperty("dad.y") - 800, (stepCrochet*1)/1000, 'backOut')
                end,

                ['imtq 2'] = function ()
                    cameraFlash("game", "FFFFFF", 1, true)
                    setProperty("defaultCamZoom", 0.45)

                    setProperty("followChars", true)
                    triggerEvent("Change Moving Camera Pos", "1145 578", "1145 578")
                    
                    
                    -- setObjectOrder("imtq_bluefade", getObjectOrder("dad")+1)
                    setObjectOrder("circle", getObjectOrder("dad")-1)
                    
                    scaleObject("circle", 5, 1.6)
                    setProperty("circle.x", getProperty("dad.x")+310)
                    setProperty("circle.y", getProperty("dad.y")+670)
                    setObjectOrder("circle", getObjectOrder("dad")-2)
                    setProperty("circle.alpha", 1)
                    setProperty('imtq_bluefade.alpha', 1)
                    setProperty("imtq_Visualizer.alpha", 1)

                    setProperty("boyfriend.alpha", 0)

                    -- middlescroll
                        for i = 0,3 do
                            noteTweenX("noteMiddle"..(i+4), i+4, ogStrumXPos[i+5]-320, 1, "backOut")
                            noteTweenAlpha("noteMiddleAlpha"..i, i, 0.35, 0.5, "sineIn")
                        end

                        noteTweenX("noteMiddle0", 0, ogStrumXPos[1], 1, "backOut")
                        noteTweenX("noteMiddle1", 1, ogStrumXPos[2], 1, "backOut")

                        noteTweenX("noteMiddle2", 2, ogStrumXPos[7], 1, "backOut")
                        noteTweenX("noteMiddle3", 3, ogStrumXPos[8], 1, "backOut")
                    -- end
                end,

                ['fade imtq'] = function ()
                    local objsToFade = {'circle', 'imtq_bluefade', 'imtq_Visualizer', 'dad'}
                    for i, obj in ipairs(objsToFade) do
                        doTweenAlpha(obj.."alphaTween", obj, 0, (stepCrochet*2)/1000, "cubeOut")
                    end
                end,

                ['unfade lore'] = function ()
                    playAnim('boyfriend', 'idle', true)

                    triggerEvent("Change Moving Camera Pos", "404 436", "1052 433")
                    -- cameraSnap('camGame', 404, 436)

                    setProperty("camGame.zoom", 1)
                    doTweenZoom("gamezoomtween", "camGame", 0.8, (stepCrochet*3)/1000, "cubeIn")
                    setProperty("defaultCamZoom", 0.8)

                    local objsToFade = {'bgspec', 'tv-bg', 'bg', 'window', 'dad', 'boyfriend'}
                    for i, obj in ipairs(objsToFade) do
                        setProperty(obj..'.alpha', 0)
                        doTweenAlpha(obj.."alphaTween", obj, 1, (stepCrochet*3)/1000, "cubeIn")
                    end

                    -- middlescroll off
                        for i = 0,7 do
                            cancelTween(i..'Twen')
                            cancelTween(i..'AngleTwen')
                            setPropertyFromGroup('strumLineNotes', (i+1), 'angle', -360)
                            noteTweenAngle(i..'AngleTwen', (i+1), 0, 1, 'cubeout')
                        end
        
                        for i = 0,3 do
                            cancelTween("noteMiddle"..i);cancelTween("noteMiddle"..(i+4))    
                            noteTweenX("noteMiddle"..(i+4), i+4,  ogStrumXPos[i+5], 1, 'backout')
                            noteTweenX('noteMiddle'..i, i, ogStrumXPos[i+1], 1, 'backout')
        
                            cancelTween("noteMiddleAlpha"..i)
                            noteTweenAlpha("noteMiddleAlpha"..i, i, 1, 0.5, "sineIn")
                        end
                    -- end
                end,

                ['tween gameboy'] = function ()
                    doTweenScale('gameboyScale', 'gb', 1.69, (stepCrochet*4)/1000, "cubeOut")
                    cancelTween('gamezoomtween')
                    doTweenZoom("gamezoomtween", "camGame", 0.6, (stepCrochet*7)/1000, "cubeOut")
                    setProperty("defaultCamZoom", 0.6)

                    doTweenZoom("hudzoomtween", "camHUD", 0.7, (stepCrochet*7)/1000, "cubeOut")
                    defaultHudZoom = 0.5
                    isGameBoyTweening = true

                    -- note shit
                        for i = 0,3 do
                            cancelTween("noteMiddle"..i);cancelTween("noteMiddle"..(i+4));
                            noteTweenX("noteMiddle"..(i+4), i+4,  ogStrumXPos[i+5]-50, (stepCrochet*7)/1000, "cubeOut")
                            noteTweenX('noteMiddle'..i, i, ogStrumXPos[i+1]+50, (stepCrochet*7)/1000, "cubeOut")
                        end
                    -- end
                end,

                ['somari setup'] = function ()
                    characterZoom('boyfriend', 0.3)
                    setProperty('boyfriend.x', getProperty('gf.x')-70)
                    setProperty('boyfriend.y', getProperty('gf.y')-40)
                    triggerEvent("Change Moving Camera Pos", "650 335", "650 335")
                    cameraSnap('camGame', 650, 335)

                    setProperty("building.x", getProperty("building.x")-200)
                    setProperty("building.y", getProperty("building.y")-130)

                    setProperty("defaultCamZoom", getProperty("defaultCamZoom")-0.05)
                    setProperty("camGame.zoom", getProperty("defaultCamZoom")+0.15)

                    setTextFont('scoreTxt', 'mariones.ttf')
                    setTextSize('scoreTxt', 13)

                    if holdsEnabledDefault then
                        setProperty('enabledHolds', false)
                    end
                end,

                ['plantroom setup'] = function ()
                    setProperty("gb.alpha", 0)
                    setProperty("camHUD.zoom", 1)
                    defaultHudZoom = 1
                    
                    setTextFont('scoreTxt', 'vcr.ttf')
                    setTextSize('scoreTxt', 20)

                    triggerEvent("Change Moving Camera Pos", "", "")
                    triggerEvent("Snap Moving Camera To Target", "dad", "")

                    setProperty("epicness.y", 600)
                    setProperty("epicness.x", 600)
                    setProperty("epicness.alpha", 0.6)
                    setObjectOrder("epicness", getObjectOrder('gf')+1)
                    setProperty("vignette_white.alpha", 1)
                    setProperty("defaultCamZoom", 1.3)

                    cameraFade('game', 'FFFFFF', (stepCrochet*8)/1000, true, true) -- looks better

                    -- note shit
                        for i = 0,3 do
                            cancelTween("noteMiddle"..i);cancelTween("noteMiddle"..(i+4));
                            noteTweenX("noteMiddle"..(i+4), i+4,  ogStrumXPos[i+5], 0.01, "cubeOut")
                            noteTweenX('noteMiddle'..i, i, ogStrumXPos[i+1], 0.01, "cubeOut")
                        end
                    -- end

                    if holdsEnabledDefault then
                        setProperty('enabledHolds', true)
                    end
                end,

                ['steup cafeteria'] = function ()
                    triggerEvent("Change Moving Camera Pos", "", "")
                    triggerEvent("Snap Moving Camera To Target", "bf", "")

                    setProperty("epicness.y", -100)
                    setProperty("epicness.x", -100)
                    setObjectOrder("epicness", getObjectOrder('gf')+1)
                    setProperty("defaultCamZoom", 1.3)
                    cameraFade('game', 'FFFFFF', (stepCrochet*6)/1000, true, true)
                end,

                ['setup school'] = function ()
                    triggerEvent("Change Moving Camera Pos", "480 380", "880 380")
                    cameraSnap("game", 480, 380)

                    setProperty("epicness.y", -100)
                    setProperty("epicness.x", -100)

                    setProperty("boyfriend.x", getProperty("boyfriend.x")-100)
                    setProperty("boyfriend.y", getProperty("boyfriend.y")-200)

                    setObjectOrder("epicness", getObjectOrder('dad')-1)
                    setProperty("defaultCamZoom", 1.4)
                    cameraFade('game', 'FFFFFF', (stepCrochet*6)/1000, true, true)
                end,

                ['jami in'] = function ()
                    setProperty('dad1.y', getProperty('dad1.y')+600)
                    setProperty('dad1.alpha', 1)

                    doTweenY("dad1y", 'dad1', getProperty('dad1.y')-600, (stepCrochet*2)/1000, "cubeOut")
                end,

                ["jami transition"] = function()
                    setProperty("dad1.alpha", 0)
                    setProperty("jamiTransition.alpha", 1)
                    playAnim("jamiTransition", "idle", true, false, 12)
                end,

                ['insanity setup'] = function ()
                    setObjectOrder('gf', getObjectOrder("lights")-1)
                    setObjectOrder('dad', getObjectOrder("lights")-1)
                    setObjectOrder('boyfriend', getObjectOrder("lights")-1)

                    setProperty("vignette_white.alpha", 0)
                    setProperty("epicness.alpha", 0)
                    setProperty("jamiTransition.alpha", 0)
                end,

                ['camera trans'] = function ()
                    if v2 == 'in' then
                        doTweenX("camGameTweenX", 'camGame', -1280, (stepCrochet*6)/1000, 'expoIn')
                        setProperty("defaultCamZoom", getProperty("defaultCamZoom")+0.20)
                    else
                        cancelTween("camGameTweenX")
                        setProperty("camGame.x", 1280)
                        doTweenX("camGameTweenX", 'camGame', 0, (stepCrochet*6)/1000, 'expoOut')
                    end
                end,

                ['green hill setup'] = function ()
                    setProperty('defaultCamZoom', 0.75)
                    setProperty("camGame.zoom",  0.75+0.20)

                    setObjectOrder('gf', getObjectOrder("greenhillRings")+1)
                    setObjectOrder('dad', getObjectOrder("gf")+1)
                    setObjectOrder('boyfriend', getObjectOrder("dad")+1)

                    triggerEvent("Change Moving Camera Pos", "", "")
                    triggerEvent("Snap Moving Camera To Target", "boyfriend", "")

                    setObjectOrder('greenHillRocks', getObjectOrder("boyfriend")+1)
                end,

                ['starman setup'] = function ()
                    triggerEvent("Change Moving Camera Pos", "794 334.5", "1676 494")

                    setObjectOrder("dad2", getObjectOrder("dad")-1)

                    setProperty('boyfriend.color', getColorFromHex('C09090'))
                    setProperty('boyfriend.x', getProperty("boyfriend.x")+80)
                    setProperty('SS_GF_scared_Assets.alpha', 0)

                    setProperty('dad2.x', getProperty("dad2.x")+590)
                    setProperty('dad2.y', getProperty("dad2.y")-140)
                end,

                ['fire trans'] = function ()
                    local time = (stepCrochet*2)/1000

                    if v2 == "in" then
                        doTweenY('fire', 'firetrans', -360, time, 'linear')
                        doTweenY('fire2', 'firetrans2', -360 + getProperty("firetrans.height") - 10, time, 'linear')
                        playSound("s3k-firesound", 0.6, "s3k-firesound")
                    else
                        cameraFlash("game", "FF0000", 0.2, true)
                        doTweenY('fire', 'firetrans', -360-920, time, 'linear')
                        doTweenY('fire2', 'firetrans2', -360-920 + getProperty("firetrans.height") - 10, time, 'linear')
                    end
                end,

                ['bar trans'] = function ()
                    if v2 == 'out' then
                        doTweenY('realbartop', 'realbartop', -400, (stepCrochet*4)/1000, 'backout')
                        doTweenY('realbarbot', 'realbarbot', 720, (stepCrochet*4)/1000, 'backout')            
                        return
                    end
                    setProperty('realbarbot.alpha', 1)
                    setProperty('realbartop.alpha', 1)
            
                    doTweenY('realbartop', 'realbartop', -40, (stepCrochet*4)/1000, 'backout')
                    doTweenY('realbarbot', 'realbarbot', 360, (stepCrochet*4)/1000, 'backout')
                end,

                ['manga setup'] = function ()
                    triggerEvent("Change Notes And Textures", "normal", "")
                    setProperty("dad2.alpha", 0)
                    
                    triggerEvent("Change Moving Camera Pos", "797.5 360", "1263.5 360")

                    setObjectOrder("boyfriend", getObjectOrder("dad")-1)
                    setProperty("boyfriend.x", getProperty('boyfriend.x')+600)

                    characterZoom('dad', 0.8)
                    setProperty("dad.y", getProperty('dad.y')+100)

                    local stuff = {'strumleft', 'strumdown', 'strumup', 'strumright'}
                    for _, obj in ipairs(stuff) do
                        setProperty(obj..".visible", false)
                    end
                    for i=0, getProperty('notes.length')-1 do
                        if getPropertyFromGroup('notes', i, 'noteType') == 'D Type 6 Note' then
                            setPropertyFromGroup('notes', i, 'visible', false)
                        end
                    end            
                    
                    setProperty("firetrans.alpha", 0)
                    setProperty("firetrans2.alpha", 0)
                    setObjectCamera('overlay', 'camHUDnoZoom')
                end,

                ['the final setup'] = function ()
                    setObjectOrder("dad", getObjectOrder('gf')+1)
                    setObjectOrder("boyfriend", getObjectOrder('gf')+1)
                end,

                ['set on luas'] = function ()
                    local vals = {}
                    local stringtobool={ ["true"]=true, ["false"]=false }
        
                    if v2 ~= nil then
                        for val in string.gmatch(v2, "[^%s]+") do
                            table.insert(vals, val)	
                        end
                    end
        
                    setOnLuas(vals[1], stringtobool[vals[2]])
        
                    if v2 == 'mustHitSection false' or v2 == 'mustHitSection true'then
                        callOnLuas("onSectionHit")
                        --debugPrint('mustHitTriggered')
                    end
                end,

                ['white fade'] = function ()
                    if v2 == "true" then
                        cameraFade('game', 'FFFFFF', (stepCrochet*6)/1000, true, true)
                    else
                        cameraFade('game', 'FFFFFF', (stepCrochet*8)/1000, true)
                    end
                end,

                ['debug camera position'] = function ()
                    debugPrint('x:'..getProperty('camFollow.x'))
                    debugPrint('y:'..getProperty('camFollow.y'))
                end,

                ['botplay'] = function ()
                    if getProperty('cpuControlled') == false and turnOffBotplay == false then
                        turnOffBotplay = true
                    end

                    if turnOffBotplay == true then
                        setProperty('cpuControlled', not getProperty('cpuControlled'))
                    end
                end
            })
        end,

        ['Set Property'] = function ()
            if v1 == 'static.alpha' then
                if v2 == '1' then
                    setProperty("ratingsAlpha", 0)
                else
                    setProperty("ratingsAlpha", 1)
                end
            end
        end,

        ['Change Notes And Textures'] = function ()
            for i = 0,7 do
                cancelTween(i..'AngleTwen')
                setPropertyFromGroup('strumLineNotes', (i+1), 'angle', -360)
                noteTweenAngle(i..'AngleTwen', (i+1), 0, 1, 'cubeout')
            end

            if v1 == "holyQuintet" then
                for i = 0,7 do
                    setPropertyFromGroup('strumLineNotes', i, 'x', HQStrumXPos[i+1])
                    if downscroll then
                        setPropertyFromGroup('strumLineNotes', i, 'y', 535)
                    else
                        setPropertyFromGroup('strumLineNotes', i, 'y', 50)
                    end
                end   
            elseif v1 == 'nes-pixel' then
                for i = 0,3 do
                    setPropertyFromGroup('strumLineNotes', i+4, 'x', ogStrumXPos[i+5]-50)
                    setPropertyFromGroup('strumLineNotes', i, 'x', ogStrumXPos[i+1]+50)
                end 
            elseif v1 ~= 'ourple' then
                for i = 0,7 do
                    setPropertyFromGroup('strumLineNotes', i, 'x', ogStrumXPos[i+1])
                    setPropertyFromGroup('strumLineNotes', i, 'y', ogStrumYPos[i+1])
                end 
            end
        end
    })
end

function onTweenCompleted(tag)
    if tag == "gameboyScaleX" then
        isGameBoyTweening = false
    end
end

function setupStuff()
    local thingsToHide = {'healthBar', 'timeBar', 'timeTxt', 'iconP1', 'iconP2'}
    for i, obj in ipairs(thingsToHide) do
        setProperty(obj..'.visible', false)
    end
    daWidth = screenWidth
    setProperty("gf.alpha", 0)

    setRating()

    setProperty("camHUD.alpha", 0)

    setProperty('dad1.x', getProperty('dad1.x')-400) -- jami transition setup
    setObjectCamera('dad1', "camOther")
    characterZoom('dad1', 1.8)
    -- setProperty('dad1.antialiasing', false)                
end

isGameBoyTweening = false

function onUpdate(elapsed)
    if getProperty("isDead") == false then
        if getPropertyFromClass("ClientPrefs", "data.holdCovers") ~= false and getProperty("isDead") ~= true then
            setProperty('opponentHoldCovers.alpha', getPropertyFromGroup("strumLineNotes", 1, "alpha"))
        end

        if isGameBoyTweening then
            screenCenter("gb")
        end
    end
end

defaultHudZoom = 1

function onUpdatePost(elapsed)
    if getProperty('isDead') == false then
        if getProperty('camZooming') then -- custom lerp for hud so i can change the zoom
            runHaxeCode("game.camHUD.zoom = FlxMath.lerp("..defaultHudZoom..", camHUD.zoom, Math.exp(-"..elapsed.." * 3.125 * game.camZoomingDecay * game.camZoomingSpeed * game.playbackRate));")
        end
    end
end

function onUpdateScore(missed)
    setProperty("health", 2)

    setRating()
end

function onBeatHit()
    if curBeat % 1 == 0 then
        playAnim("bgJelq", 'bop', true)
    end
end

function addTheSprites()
    makeLuaCharacter('kyubey', 'gf-kyubey-atlas') -- i don't want the lag of this atlas shit loading...
	setProperty('kyubey.alpha', 0.0001)

    makeAnimatedLuaSprite("bgJelq", 'backgrounds/impostor/victory/vic_jelq', 835.65, 478.3) -- putting this here so i don't have to optimize this for other betadciu's
    addAnimationByPrefix('bgJelq', 'bop', 'jelqeranim', 24, false)
    setScrollFactor('bgJelq', 0.975, 0.975)
    setProperty("bgJelq.alpha", 0.0001)
    addLuaSprite('bgJelq')

    makeLuaSprite("blackscreen")
    makeGraphic("blackscreen", 1280, 720, "000000")
    setObjectCamera("blackscreen", "other")
    screenCenter("blackscreen")
    setProperty("blackscreen.alpha", 0)
    addLuaSprite("blackscreen", true)

    makeLuaSprite("epicness")
    makeGraphic("epicness", 1280, 720, "000000")
    scaleObject("epicness", 2, 2, true)
    screenCenter("epicness")
    setProperty("epicness.alpha", 0)
    addLuaSprite("epicness", false)

    for i = 0,100 do -- will 100 dot's lag the game? guess we'll find out later
		makeLuaSprite("dot"..i, "backgrounds/hq/madoka/misc/dot", 0, 1500)
		setObjectCamera("dot"..i,"hud")
		local daScale = getRandomFloat(0.5, 2)
		scaleObject("dot"..i, daScale, daScale)
		setProperty("dot"..i..".alpha", 0.0001)
		addLuaSprite("dot"..i, true)		
	end

    imtqStage()

    makeAnimatedLuaSprite('static',"backgrounds/doki/home/HomeStatic",270,100)
    addAnimationByPrefix('static','idle','HomeStatic',24,true)
	setProperty("static.alpha", 0.0001)
    setObjectCamera('static','camHUDnoZoom')
	screenCenter("static")
	addLuaSprite('static')

    makeLuaSprite('gb', 'backgrounds/misc/gameboy', 0, 0)
    scaleObject('gb', 3.69, 3.69)
    screenCenter('gb')
    setObjectCamera('gb','camAboveHUD')
    setProperty('gb.antialiasing', false)
    addLuaSprite('gb', false)   

    makeLuaSprite('vignette_white', 'backgrounds/misc/white_vignette', 0, 0)
    screenCenter('vignette_white')
    setObjectCamera('vignette_white','camAboveHUD')
    scaleObject("vignette_white", 1.2, 1.1)
    screenCenter("vignette_white")
    setProperty("vignette_white.alpha", 0)
    addLuaSprite('vignette_white', false)   

    local jamiScale = 1.3
    makeAnimatedLuaSprite('jamiTransition', 'backgrounds/FI/jami/jami', -(110 * jamiScale), -(300 * jamiScale))
    scaleObject('jamiTransition', jamiScale, jamiScale)
    addAnimationByPrefix('jamiTransition', 'idle', 'swipe instance ', 24, false)
    setObjectCamera('jamiTransition', 'camOther')
    setProperty('jamiTransition.alpha', 0)
    addLuaSprite('jamiTransition')

    -- makeLuaCharacter('jami', 'jamiroquai', true)
    -- setProperty('jami.x', getProperty('jami.x')-400)
    -- setObjectCamera('jami', "camOther")
    -- characterZoom('jami', 1.8)
    -- setProperty('jami.antialiasing', false)

    makeAnimatedLuaSprite('firetrans', 'backgrounds/ourple/trapped/fire', 0, 920)
    addAnimationByPrefix('firetrans', 'fire', 'fire', 24, true)
    setGraphicSize('firetrans', 1280, 720)
    setObjectCamera('firetrans', 'camHUDnoZoom')
    addLuaSprite('firetrans', true)

    makeAnimatedLuaSprite('firetrans2', 'backgrounds/ourple/trapped/fire', 0, getProperty("firetrans.y") + getProperty("firetrans.height")-10)
    addAnimationByPrefix('firetrans2', 'fire', 'fire', 24, true)
    setGraphicSize('firetrans2', 1280, 720)
    setObjectCamera('firetrans2', 'camHUDnoZoom')
    setProperty("firetrans2.flipY", true)
    addLuaSprite('firetrans2', true)

    makeLuaSprite('realbartop','',0, -290)
	makeGraphic('realbartop',1280, 400,'000000')
	addLuaSprite('realbartop',false)

	makeLuaSprite('realbarbot','',0, 610)
	makeGraphic('realbarbot',1280, 400,'000000')
	addLuaSprite('realbarbot',false)

	setScrollFactor('realbartop',0,0)
	setScrollFactor('realbarbot',0,0)
	setProperty('realbarbot.alpha', 0)
	setProperty('realbartop.alpha', 0)
	setObjectCamera('realbartop','other')
	setObjectCamera('realbarbot','other')
end

function onCountdownTick(tick)
    local thingsToBop = {'bgJelq', 'vicPulse', 'bgVic'}
    if tick == 0 or tick == 2 then
        for i, obj in ipairs(thingsToBop) do
            if obj == 'vicPulse' then
                playAnim("vicPulse", 'pulsate', true)
            else
                playAnim(obj, 'bop', true)
            end
        end
    end
end

function onSongStart()
    captureStrumPositions()
    fallbackStrumPositions()
    local thingsToBop = {'bgJelq', 'vicPulse', 'bgVic'}
    for i, obj in ipairs(thingsToBop) do
        if obj == 'vicPulse' then
            playAnim("vicPulse", 'pulsate', true)
        else
            playAnim(obj, 'bop', true)
        end
    end
end

function imtqStage() -- few objects so i'll not make a dedicated lua for it
    local bgPath = 'backgrounds/sonic/exe/lordx/imtq/'
    makeLuaSprite('imtq_bluefade', bgPath..'bgbluefade', -400, -800)
	addLuaSprite('imtq_bluefade', true)
	setProperty('imtq_bluefade.alpha', 0)
    setBlendMode('imtq_bluefade', 'ADD')
	scaleObject('imtq_bluefade', 3, 3)

    makeLuaSprite("circle", "backgrounds/misc/circle_genesis")
    scaleObject("circle", 3.0, 1.2)
    setProperty("circle.alpha", 0.0001)
    setProperty("circle.antialiasing", false)
    addLuaSprite("circle")

    makeAnimatedLuaSprite('imtq_Visualizer', bgPath..'visualizerLines', -120, -600) -- not a real visualizer lol
    addAnimationByPrefix('imtq_Visualizer', 'idle', 'idle', 35, true) 
    scaleObject('imtq_Visualizer', 2.5,2.5)
    setProperty("imtq_Visualizer.alpha", 0.0001)
    addLuaSprite('imtq_Visualizer', true)
end

function setRating()
    local missed = misses
    local rateText = ''

    missed = misses..(missLimited and (' / '..missLimitCount) or '')
    if ratingName ~= '?' then
        rateText = round(rating * 100, 2)..'%'..((misses == 0) and (' ['..ratingFC..']') or '')
    else
        rateText = '?'
    end

    setTextString('scoreTxt', 'Score: Who cares? You already won! | Combo Breaks: '..missed.. ' | Accuracy: '..rateText)
end

function round(num, numDecimalPlaces)
	local mult = 10^(numDecimalPlaces or 0)
	return math.floor(num * mult + 0.5) / mult
end

_G.switch = function(param, case_table)
    local case = case_table[param]
    if case then return case() end
    local def = case_table['default']
    return def and def() or nil
end

function precacheNoteSplashes()
    local noteSplashes = {'holyQuintet', 'M1KU', 'ourple'}
    -- for i, noteSplash in ipairs(noteSplashes) do
    --     precacheImage("notes/noteSplashes-"..noteSplash, getPropertyFromClass("ClientPrefs", "data.allowGPU"))
    -- end
end

function doTweenScale(tag, vars, value, duration, ease) -- too lazy to write two tweens everytime
    doTweenX(tag.."X", vars..'.scale', value, duration, ease)
    doTweenY(tag.."Y", vars..'.scale', value, duration, ease)
end