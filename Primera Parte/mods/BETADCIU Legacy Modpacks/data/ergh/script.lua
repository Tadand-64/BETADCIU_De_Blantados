-- ==== [Compat BETADCIU Legacy 1.8.1 -> Reworked 1.2.0] (agregado automaticamente) ====
__LGCOMPAT = __LGCOMPAT or {tw = {}, n = 0, fake = {cameraSystem = 'betadciu', totalDamageTaken = 0, bfStrumStyle = '', ['Stage.bfXOffset'] = 0, ['Stage.bfYOffset'] = 0, ['Stage.gfXOffset'] = 0, ['Stage.gfYOffset'] = 0, ['Stage.dadXOffset'] = 0, ['Stage.dadYOffset'] = 0}}
do
	local L = __LGCOMPAT
	local A = {}
	for _, n in ipairs({'changeIcon', 'cameraShake', 'cameraFlash', 'cameraFade', 'playAnim', 'setGraphicSize', 'screenCenter', 'changeDadAuto', 'changeBFAuto', 'doTweenAlpha', 'doTweenZoom', 'doTweenX', 'doTweenY', 'noteTweenY', 'getRandomFloat', 'getRandomInt', 'removeLuaScript', 'callMethod', 'setPropertyFromGroup', 'initLuaShader', 'setCameraShader', 'setSpriteShader', 'setShaderFloat', 'removeCameraShader'}) do A[n] = _G[n] end
	L.A = L.A or A; A = L.A
	local function def(n, f) if _G[n] == nil then _G[n] = f end end
	local function hex(r, g, b) return string.format('%02X%02X%02X', math.floor(r or 255), math.floor(g or 255), math.floor(b or 255)) end
	local CAMS = {game = 'camGame', camgame = 'camGame', hud = 'camHUD', camhud = 'camHUD', other = 'camOther', camother = 'camOther'}
	local function cam(c) if c == nil or c == '' then return 'camGame' end return CAMS[string.lower(c)] or c end
	local function shortCam(c) local k = cam(c); if k == 'camHUD' then return 'hud' elseif k == 'camOther' then return 'other' end return 'game' end
	local function tag(prefix, cb, arg)
		L.n = L.n + 1
		local t = '__lg_' .. prefix .. L.n
		if cb ~= nil and cb ~= '' then L.tw[t] = {cb, arg} end
		return t
	end

	-- Propiedades que el motor Reworked ya no tiene
	local ALIAS = {healthBarBG = 'healthBar.bg', timeBarBG = 'timeBar.bg', camFollowPos = 'camFollow'}
	local FAKE = {cameraSystem = true, totalDamageTaken = true, bfStrumStyle = true, disableSenTanIcons = true,
		['Stage.bfXOffset'] = true, ['Stage.bfYOffset'] = true, ['Stage.gfXOffset'] = true, ['Stage.gfYOffset'] = true, ['Stage.dadXOffset'] = true, ['Stage.dadYOffset'] = true, ['Stage.stopBGDancing'] = true, ['Stage.pixelShitPart1'] = true, ['Stage.pixelShitPart2'] = true}
	local STAGEOK = {['Stage.curStage'] = 1, ['Stage.gfXOffset'] = 1, ['Stage.gfYOffset'] = 1, ['Stage.bfXOffset'] = 1, ['Stage.bfYOffset'] = 1,
		['Stage.dadXOffset'] = 1, ['Stage.dadYOffset'] = 1, ['Stage.hideGirlfriend'] = 1, ['Stage.camZoom'] = 1, ['Stage.altPrefix'] = 1, ['Stage.altSuffix'] = 1}
	local function fix(v)
		if type(v) ~= 'string' then return v end
		local root, rest = string.match(v, '^([%w_]+)(.*)$')
		if root and ALIAS[root] then return ALIAS[root] .. rest end
		if root == 'Stage' and not STAGEOK[v] and string.sub(rest, 1, 1) == '.' then return string.sub(rest, 2) end
		return v
	end
	L.fix = fix
	if not L.wrapped then
		L.wrapped = true
		local gp, sp = getProperty, setProperty
		if gp then getProperty = function(v, ...) if FAKE[v] then return L.fake[v] end return gp(fix(v), ...) end end
		local gpc = getPropertyFromClass
		if gpc then getPropertyFromClass = function(c, v, ...)
			if c == 'flixel.FlxG' and v == 'save.data.botplay' then return gp('cpuControlled') end
			if c == 'flixel.FlxG' and v == 'save.data.downscroll' then return downscroll end
			if c == 'flixel.FlxG' and v == 'save.data.poltatoPC' then return false end
			return gpc(c, v, ...)
		end end
		if sp then setProperty = function(v, val, ...) if FAKE[v] then L.fake[v] = val; return val end return sp(fix(v), val, ...) end end
	end

	-- Scripts de escenario: recordar sus sprites para ocultarlos cuando el escenario cambia
	if type(scriptName) == 'string' and string.find(string.lower(scriptName), '/stages/', 1, true) and not L.stageWrapped then
		L.stageWrapped = true
		L.stageTags = {}
		for _, fn in ipairs({'makeLuaSprite', 'makeAnimatedLuaSprite', 'makeLuaText', 'makeLuaBackdrop'}) do
			local orig = _G[fn]
			if type(orig) == 'function' then
				_G[fn] = function(t, ...) if type(t) == 'string' then L.stageTags[t] = true end return orig(t, ...) end
			end
		end
	end
	def('RGBColor', function(r, g, b, a)
		local v = math.floor(a or 255) * 16777216 + math.floor(r or 0) * 65536 + math.floor(g or 0) * 256 + math.floor(b or 0)
		if v >= 2147483648 then v = v - 4294967296 end
		return v
	end)
	def('addCamZoom', function(z) setProperty('camGame.zoom', getProperty('camGame.zoom') + (z or 0)) end)
	def('addHudZoom', function(z) setProperty('camHUD.zoom', getProperty('camHUD.zoom') + (z or 0)) end)
	def('changeBFIcon', function(id) A.changeIcon('iconP1', id) end)
	def('changeDadIcon', function(id) A.changeIcon('iconP2', id) end)
	def('changeBFIconNew', function(id) A.changeIcon('iconP1', id) end)
	def('changeDadIconNew', function(id) A.changeIcon('iconP2', id) end)
	def('stopIdle', function(id, b) setProperty(id .. '.stopIdle', b == true) end)
	def('shakeCam', function(i, d) A.cameraShake('game', i, d) end)
	def('shakeHUD', function(i, d) A.cameraShake('hud', i, d) end)
	def('flashCam', function(r, g, b, d, f, c) A.cameraFlash(shortCam(c), hex(r, g, b), d or 1, f == true) end)
	def('flashCamHUD', function(r, g, b, d, f) A.cameraFlash('hud', hex(r, g, b), d or 1, f == true) end)
	def('fadeCam', function(r, g, b, d, f, c) A.cameraFade(shortCam(c), hex(r, g, b), d or 1, true, f ~= true) end)
	def('fadeCamPsych', function(c, color, d, fadeOut, forced) A.cameraFade(shortCam(c), color, d or 1, forced == true, fadeOut == true) end)
	def('flashCamPsych', function(c, color, d, forced) A.cameraFlash(shortCam(c), color, d or 1, forced == true) end)
	def('getCameraX', function() return getProperty('camGame.x') end)
	def('getCameraY', function() return getProperty('camGame.y') end)
	def('removeCurrentTrackedAsset', function() end)
	def('removeCurrentTrackedSound', function() end)
	def('playBGAnimation', function(id, anim, force, rev) A.playAnim(id, anim, force == true, rev == true) end)
	def('playBGAnimation2', function(id, anim, force, rev) A.playAnim(id, anim, force == true, rev == true) end)
	def('setActorScale', function(s, id)
		local w = getProperty(id .. '.width')
		if w then A.setGraphicSize(id, math.floor(w * s), 0, true) end
	end)
	def('setActorScreenCenter', function(id, pos) A.screenCenter(id, pos or 'xy') end)
	def('changeDadCharacter', function(id, x, y)
		A.changeDadAuto(id)
		if x then setProperty('dad.x', x) end
		if y then setProperty('dad.y', y) end
	end)
	def('changeBoyfriendCharacter', function(id, x, y)
		A.changeBFAuto(id)
		if x then setProperty('boyfriend.x', x) end
		if y then setProperty('boyfriend.y', y) end
	end)
	def('tweenAlpha', function(obj, value, time, ease) A.doTweenAlpha(tag('a'), obj, value, time or 1, ease or 'linear') end)
	def('tweenCameraZoomIn', function(z, t, ease, cb) A.doTweenZoom(tag('z', cb, 'camera'), 'camGame', z, t or 1, ease or 'cubeIn') end)
	def('tweenCameraZoomOut', function(z, t, ease, cb) A.doTweenZoom(tag('z', cb, 'camera'), 'camGame', z, t or 1, ease or 'cubeOut') end)
	def('tweenCameraZoom', function(z, t, cb) A.doTweenZoom(tag('z', cb, 'camera'), 'camGame', z, t or 1, 'linear') end)
	def('tweenHudZoom', function(z, t, cb) A.doTweenZoom(tag('z', cb, 'camera'), 'camHUD', z, t or 1, 'linear') end)
	def('doTweenScaleX', function(t, obj, v, d, e) A.doTweenX(t, obj .. '.scale', v, d or 1, e or 'linear') end)
	def('doTweenScaleY', function(t, obj, v, d, e) A.doTweenY(t, obj .. '.scale', v, d or 1, e or 'linear') end)
	def('tweenY', function(n, y, t, e) A.noteTweenY(tag('ny'), n, y, t or 1, e or 'linear') end)
	def('tweenCamZoom', function(z, t) A.doTweenZoom(tag('z'), 'camGame', z, t or 1, 'linear') end)
	def('generateRandomInt', function(a, b) return A.getRandomInt(a, b) end)
	def('offCamFollow', function() setProperty('isCameraOnForcedPos', false) end)
	def('generateNumberFromRange', function(a, b) return A.getRandomFloat(a, b) end)
	def('closeLuaScript', function(f) A.removeLuaScript(f) end)
	def('playStrumAnim', function(isDad, id, time)
		local grp = isDad and 'opponentStrums' or 'playerStrums'
		pcall(function()
			A.callMethod(grp .. '.members[' .. math.floor(id or 0) .. '].playAnim', {'confirm', true})
			A.setPropertyFromGroup(grp, math.floor(id or 0), 'resetAnim', time or 0.15)
		end)
	end)

	local SH = {grayscale = 'grayscale', greyscale = 'grayscale', ca = 'chromaticabberation', chromaticabberation = 'chromaticabberation',
		invert = 'invert', invertcolor = 'invert', bloom = 'bloom', glitch = 'glitch', sketch = 'sketch', desaturation = 'desaturation', fisheye = 'fisheye', distortion = 'distortbg'}
	def('addEffect', function(obj, effect, v1)
		local sh = SH[string.lower(effect or 'grayscale')] or 'grayscale'
		A.initLuaShader(sh)
		local c = CAMS[string.lower(obj or '')]
		if c then A.setCameraShader(c, sh) else A.setSpriteShader(obj, sh) end
		if sh == 'chromaticabberation' and v1 then A.setShaderFloat(c or obj, 'offset', v1, sh) end
	end)
	def('clearEffects', function(c) A.removeCameraShader(cam(c)) end)
end
-- ==== [fin compat] ====

screenshottingShit = false

function onCreatePost()
    setupThings()
    addTheDamnSprites()

    if screenshottingShit then
        addHaxeLibrary("Lib", "openfl")
        setProperty("camHUD.alpha", 0, false)
        setProperty("ratingsAlpha", 0)
        runHaxeCode([[
            Lib.application.window.borderless = true;
            Lib.application.window.maximized = false;
            Lib.application.window.fullscreen = false;
        ]])--just taking a screenshot a transition
    else
        addHaxeLibrary("Lib", "openfl")
        runHaxeCode([[
            Lib.application.window.borderless = false;
        ]])
    end

   -- setProperty("camGame.scale.x", 0.5)

    --setProperty("playbackRate", 1.5)
end

walkingChar = ""
walkingCharY = 0
walking = false

function onSongStart()
    doTweenAlpha("startfade", "blackScreen", 0, (stepCrochet*64)/1000, "cubein")
    doTweenZoom("startzoom", "camGame", 0.8, (stepCrochet*64)/1000, "cubeinout")
end

function onEvent(n, v1, v2)
    if n == "Set Property" then
        if v1 == "impostorDefeat.alpha" and v2 == "1" then
            setObjectOrder("epicness", getObjectOrder("dad") - 1)
			doTweenAlpha("epicAlpha", "epicness", 0.7, (stepCrochet*4/1000), "sineinout")

            playAnim("impostorDefeat", "kill", true,false,6)
            setObjectOrder("impostorDefeat", getObjectOrder("dad") - 1)

            cameraShake("game", 0.005, (stepCrochet*9/1000), true)
        elseif v1 == "intro.alpha" and v2 == "1" then
            playAnim("intro", "EddsworldIntroHalloween", true, false, 0)
        end
    end
    if n == "Change Character" then
        if v2 == "chika" then
            setProperty("dad.y", getProperty("dad.y")-800)
            doTweenY("dadTweenY", "dad", getProperty("dad.y")+800, 0.4, "backinout")
            playSound("falling", 0.8)
        end

        if v2 == "sonic-rotw-extras" then
            changeIcon("iconP2", "sonic-rotw-angry")
        end

        if v1 == "dad" and v2 ~= "sonic-rotw-extras" and v2 ~= "sonic-rotw-angry" then
            cancelTween("iconP2Spin")
            setProperty("iconP2.angle", 0)
            doTweenAngle("iconP2Spin", "iconP2", 360, (stepCrochet*4)/1000, "quintout")
        end
        
        if v1 == "bf" or v1 == "boyfriend" then
            cancelTween("iconP1Spin")
            setProperty("iconP1.angle", 0)
            doTweenAngle("iconP1Spin", "iconP1", 360, (stepCrochet*4)/1000, "quintout")
        end

        if v2 == "impostor-black" then
            setProperty(v1..".singDuration", 3)
        end
    end

    if n == "Change Stage" then
        if v1 == "subway-vm" then
            cameraFlash("game", "FFFFFF", 1, true)
            setProperty("followCharsObj.visible", true)
            cancelTween("startfade")
            cancelTween("startzoom")

            setProperty("blackScreen.alpha", 0)

            triggerEvent("Change Moving Camera Pos", "", "")
        end

        if v1 == "tcos-cafeteria" then
            addClipRect("tableleftclip", 0, 55, 2000, 100)
        end

        if v1 == "defeat-optimized" then
            changeBFAuto(getProperty("boyfriend.curCharacter")) --offset for the new stage
            cameraFlash("game", "FF0000", 1, true)
            setProperty("impostorDefeat.alpha", 0, false)
            setObjectOrder("dad", getObjectOrder("boyfriend") + 1)

            cancelTween("epicAlpha")
            setProperty("epicness.alpha", 0)
        end
        if v1 == "delcapo" then
            setProperty("followCharsObj.visible", false)
            snapCam(1025, 330)
            setPropertyFromClass("flixel.FlxG", "camera.zoom", 3.3)
            setProperty("fakeScreen.alpha",1)-- transition new screen
            setProperty("fakeScreenFilter.alpha", 0.35)
            setProperty("defaultCamZoom", 0.8)
            setProperty("followCharsObj.visible", true)

            setObjectOrder("fakeScreen", getObjectOrder("screen")+1)
            setObjectOrder("fakeScreenFilter", getObjectOrder("fakeScreen")+1)
        end
        if v1 == "eddhouse-c-halloween-optimized" then
            setProperty("fakeScreen.alpha", 0)
            setProperty("fakeScreenFilter.alpha", 0)
            
            cameraFlash("hud", "FFFFFF", 1, false)

            setProperty("pumpkin.alpha", 0)
            setProperty("mark.alpha", 0)
            setProperty("jon.alpha", 0)
        
            setProperty("matt.alpha", 1)
            setProperty("matt.x", -80)
            objectPlayAnimation("matt", "idle", true);
        
            setProperty("tom2.alpha", 1)
            setProperty("tom2.x", 1400)
            objectPlayAnimation("tom2", "idle", true);        
        end
        if v1 == "stage-singstar-sonic" then
            cancelTween("iconP2Spin")
            setProperty("iconP2.angle", 0)
            doTweenAngle("iconP2Spin", "iconP2", 360, (stepCrochet*4)/1000, "quintout")
        end
       

        if v1 == "awesomemixstage" then
            
        end
    end
    if n == "Blank Event" then
        if v1 == "portal in" then
            doTweenY("portalin", "portalcase", -300, (stepCrochet*4)/1000, "cubeout")
        end

        if v1 == "portal open" then
            playAnim("portalcase", "open", true)
            setProperty("owlhousescrn.alpha", 1)
         
        end

        if v1 == "portal zoom" then
            doTweenX("portalzoomx", "portalcase.scale", 1.5, (stepCrochet*4)/1000, "quadout")
            doTweenY("portalzoomy", "portalcase.scale", 1.2, (stepCrochet*4)/1000, "quadout")

            doTweenX("scrnzoomx", "owlhousescrn.scale", 1.5, (stepCrochet*4)/1000, "quadout")
            doTweenY("scrnzoomy", "owlhousescrn.scale", 1.5, (stepCrochet*4)/1000, "quadout")

            doTweenAlpha("whitescreenfade", "whitescreen", 1, (stepCrochet*4)/1000, "quadout")
        end

        if v1 == "change icon" then
            local vals = {}

			if v2 ~= nil then
				for val in string.gmatch(v2, "[^%s]+") do
					table.insert(vals, val)	
				end
			end

            changeIcon(vals[1], vals[2])

            cancelTween(vals[1].."Spin")
            setProperty(vals[1]..".angle", 0)
            doTweenAngle(vals[1].."Spin", vals[1], 360, (stepCrochet*4)/1000, "quintout")
        end

        if v1 == "mirror matt" then
            cameraFlash("hud", "0xFFFFFFFF", 1, true)
            setProperty("overlay_2.alpha", 1)

            triggerEvent("Change Character", "bf", "mirror-matt-am")
            changeBFAuto("mirror-matt-am", true)
            setObjectCamera("boyfriend", "camGame2")
            
            changeIcon("iconP1", getProperty("boyfriend.healthIcon"))
            setHealthBarColors(getProperty("dad1"..".iconColor"):sub(3), getProperty("boyfriend"..".iconColor"):sub(3))
            setObjectPosition("boyfriend", 600, 600)          
        end

        if v1 == "start chika 2d" then
            setProperty("defaultCamZoom2", 0.9)
            triggerEvent("Change Moving Camera Pos", "", "")
            triggerEvent("Change Moving Camera Focus", "dad1", "boyfriend1")

            changeIcon("iconP2", getProperty("dad1.healthIcon"))
            cancelTween("iconP2Spin")
            setProperty("iconP2.angle", 0)
            doTweenAngle("iconP2Spin", "iconP2", 360, (stepCrochet*4)/1000, "quintout")

            
            changeIcon("iconP1", getProperty("boyfriend1.healthIcon"))
            cancelTween("iconP1Spin")
            setProperty("iconP1.angle", 0)
            doTweenAngle("iconP1Spin", "iconP1", 360, (stepCrochet*4)/1000, "quintout")

            setHealthBarColors(getProperty("dad1"..".iconColor"):sub(3), getProperty("boyfriend1"..".iconColor"):sub(3))

            pushRatingsToCam2 = true
        end

        if v1 == "setup chika and 2d" then
            loadStageOffsets("stucoroom-rw")

            triggerEvent("Change Character", "dad1", "chika-rw")
            triggerEvent("Change Character", "boyfriend1", "2d-sleeping")
            triggerEvent("Change Character", "gf1", "nogf")

            setObjectCamera("dad1", "camGame2")
            setObjectCamera("boyfriend1", "camGame2")
            setObjectCamera("gf1", "camGame2")

            setObjectPosition("gf1", 400 + getProperty("Stage.gfXOffset"), 130 + getProperty("Stage.gfYOffset"))
        end

        if v1 == "return camGame" then
            triggerEvent("Blank Event", "Complete Timer", "heartUpdate")
            removeSpriteShader("camGame")
            setProperty("camGame2.alpha", 0)
            setProperty("bg_2.alpha", 0)
            setProperty("gf1.alpha", 0)

            setProperty("portalcase.alpha", 0)
            setProperty("owlhousescrn.alpha", 0)

            cancelTween("whitescreenfade")
            setProperty("whitescreen.alpha", 0)

            cameraFade("game", "FFFFFF", 1, false, true)
            pushRatingsToCam2 = false

            triggerEvent("Change Moving Camera Focus", "dad", "boyfriend")
            updateHUD()
            --cameraFlash("hud", "0xFFF9E793", 1, true)
        end

        if v1 == "do heart transition" then
            setProperty("camGame2.zoom", 1.3)
            setProperty("defaultCamZoom2", 1.3)

            doHeart()
            setProperty("camGame2.alpha", 1)
        end

        if v1 == "Set on Luas" then
			local vals = {}
			local stringtobool={ ["true"]=true, ["false"]=false }

			if v2 ~= nil then
				for val in string.gmatch(v2, "[^%s]+") do
					table.insert(vals, val)	
				end
			end

			setOnLuas(vals[1], stringtobool[vals[2]])
		end

        if v1 == "setup screenshot" then
            triggerEvent("Play Animation", "singRIGHT", "bf")
            runHaxeCode(
                [[ 
                    try {
                        for (i in game.comboGroup){
                            i.visible = false;
                        }

                        var sprite =  game.getLuaObject("fakeScreen", false);
                        var pixels = sprite.pixels;
                        pixels.draw(FlxG.camera.canvas);
                    } catch (e:Dynamic) {}
                ]]
            )
        end

        if v1 == "Add Camera Zoom 2" then
            local daTable = {}

            if v2 ~= nil then
                for val in string.gmatch(v2, "[^%s]+") do
                    table.insert(daTable, val)	
                end
            end

            if #daTable < 2 then
                daTable = {0.015, 0.03}
            end
            
            setProperty("camGame2.zoom", getProperty("camGame2.zoom") + daTable[1])
            setProperty("camGame3.zoom", getProperty("camGame3.zoom") + daTable[1])
            setProperty("camHUD.zoom", getProperty("camHUD.zoom") + daTable[2])
        end

        if v1 == "camGame out" then
            --changeIcon("iconP1", getProperty("boyfriend1.healthIcon"))

            doTweenY("camGameout", "camGame", 1000, (stepCrochet*8)/1000, "circinout")
            setProperty("defaultCamZoom", 0.5)

            doTweenAlpha("paperout", "paperbg_2", 0, (stepCrochet*8)/1000, "cubeout")
        end

        if v1 == "spin to normal" then
            if v2 == "opponent" then
                local bfStrum = getProperty("bfStrumStyle")

                for i = 0,3 do
                    cancelTween(i.."Angle")
                    setPropertyFromGroup("strumLineNotes", i, "angle", 0)
                    setPropertyFromGroup("strumLineNotes", i, "texture", "normal")
                    noteTweenAngle(i.."Angle", i, 360, (stepCrochet*4/1000), "quintout")
                end
    
                for i = 0, getProperty("notes.length") - 1 do
                    if getPropertyFromGroup("notes", i, "mustPress") == false then
                        setPropertyFromGroup("notes", i, "texture", "normal")
                    end
                end

                setProperty("bfStrumStyle", bfStrum)
            end

            if v2 == "player" then
                for i = 4,7 do
                    cancelTween(i.."Angle")
                    setPropertyFromGroup("strumLineNotes", i, "angle", 0)
                    setPropertyFromGroup("strumLineNotes", i, "texture", "normal")
                    noteTweenAngle(i.."Angle", i, 360, (stepCrochet*4/1000), "quintout")
                end
    
                for i = 0, getProperty("notes.length") - 1 do
                    if getPropertyFromGroup("notes", i, "mustPress") == true then
                        setPropertyFromGroup("notes", i, "texture", "normal")
                    end
                end
            end
        end

        if v1 == "change to steph" then
            changeIcon("iconP1", getProperty("boyfriend1.healthIcon"))
            cancelTween("iconP1Spin")
            setProperty("iconP1.angle", 0)
            doTweenAngle("iconP1Spin", "iconP1", 360, (stepCrochet*4)/1000, "quintout")

            setHealthBarColors(getProperty("dad1"..".iconColor"):sub(3), getProperty("boyfriend1"..".iconColor"):sub(3))
            setObjectCamera("dad1", "camGame2")

            triggerEvent("Change Moving Camera Focus", "", "boyfriend1")
            triggerEvent("Change Moving Camera Pos", "", "")
            triggerEvent("Change Moving Camera Pos", "current", "current")

            local ratingSkin = {}

            setProperty("Stage.pixelShitPart1", "")
            setProperty("Stage.pixelShitPart2", "")
            pushRatingsToCam2 = true
        end

        if v1 == "switch to mat" then
            setGlobalFromScript(tostring("mods/"..currentModDirectory.."/data/"..string.lower(songName).."/cameraFollow"), "ofsCam", "camGame2")
            setGlobalFromScript(tostring("mods/"..currentModDirectory.."/data/"..string.lower(songName).."/cameraFollow"), "initOfs", "30")

            setProperty("camGame2.alpha", 1)
            setProperty("camGame2.zoom", 0.9)
            setProperty("defaultCamZoom2", 0.9)
            setProperty("paperbg_2.alpha", 1)
            
            setObjectOrder("camGame", getObjectOrder("dad1") - 1)
           -- 

            runHaxeCode([[
              try {
                var tag = "]].."matCamWidth"..[[";
                var tag2 = "]].."matCamHeight"..[[";
        
                game.modchartTweens.set(tag, FlxTween.tween(game.camGame, {width: 544}, ]]..(stepCrochet*4/1000)..[[, {ease: FlxEase.circOut,
                        onComplete: function(twn:FlxTween) {
                            ModchartState.callOnCompleted("tween", tag);
                        }
                    }
                )); 

                game.modchartTweens.set(tag2, FlxTween.tween(game.camGame, {height: 306 }, ]]..(stepCrochet*4/1000)..[[, {ease: FlxEase.circOut,
                        onComplete: function(twn:FlxTween) {
                            ModchartState.callOnCompleted("tween", tag);
                        }
                    }
                )); 
              } catch (e:Dynamic) {}
           ]])

            doTweenX("matCamX", "camGame", 690, (stepCrochet*4)/1000, "circout")
            doTweenY("matCamY", "camGame", 240, (stepCrochet*4)/1000, "circout")
            doTweenZoom("matCamZoom", "camGame", 0.49, (stepCrochet*4)/1000, "circout")

            setProperty("Stage.dadXOffset", 0)
            setProperty("Stage.dadYOffset", 200)
            setProperty("Stage.bfXOffset", 200)
            setProperty("Stage.bfYOffset", 200)

            triggerEvent("Change Character", "dad1", "matpat-am")
            triggerEvent("Change Character", "boyfriend1", "steph-am")
            setObjectCamera("dad1", "camGame3")
            setObjectCamera("boyfriend1", "camGame2")

            changeIcon("iconP2", getProperty("dad1.healthIcon"))
            cancelTween("iconP2Spin")
            setProperty("iconP2.angle", 0)
            doTweenAngle("iconP2Spin", "iconP2", 360, (stepCrochet*4)/1000, "quintout")

            setHealthBarColors(getProperty("dad1"..".iconColor"):sub(3), getProperty("boyfriend"..".iconColor"):sub(3))
  
            triggerEvent("Change Moving Camera Focus", "dad1", "boyfriend")
            triggerEvent("Change Moving Camera Pos", "581.5 478", "581.5 478")

            setProperty("camGame.targetOffset.x", 1000)
            setProperty("camGame.targetOffset.y", 50)

            triggerEvent("Blank Event", "spin to normal", "opponent")
            updateHUD()

            setProperty("dad1.y", getProperty("dad1.y") + 1000)
            doTweenY("dad1Y", "dad1", getProperty("dad1.y") - 1000, (stepCrochet*4)/1000, "cubeout")
            setProperty("camGame3.zoom", 0.9)
        end

        if v1 == "owl house flash" then
            if v2 == "in" then
               -- tweenColor('owlhouseflash', (stepCrochet*4/1000), getColorFromHex('FFE987'), getColorFromHex('FFFFFF'))
               -- setProperty('owlhouseflash.alpha', 0.4)
            end
        end


        if v1 == "beam transition" then
            if v2 == "in" then
                setProperty("beam.alpha", 0.8)
                setProperty("beam.scale.x", 0.01)
                doTweenX("beamscale", "beam.scale", 4.5, 0.2, "elasticout")
            end

            if v2 == "out" then
                setProperty("beam.alpha", 0.8)
                cancelTween("beamscale")
                setProperty("beam.scale.x", 4.5)
                doTweenX("beamscale", "beam.scale", 0, 0.2, "elasticout")
            end
        end

        if v1 == "set zoom note timer" then
            setGlobalFromScript(tostring("mods/"..currentModDirectory.."/custom_notetypes/Zoom Emphasis Note"), "timer", stepCrochet* (tonumber(v2)) / 1000)
        end

        if v1 == "nat zoom" then
            cancelTween("startzoom")
            triggerEvent("Snap Moving Camera To Target", "boyfriend")
            instantSnapCam(getProperty("camFollow.x") + 100, getProperty("camFollow.y"))
            doTweenZoom("startzoom", "camGame", 1.4, (stepCrochet*2)/1000, "elasticout")
        end

        if v1 == "cancel tween" then
			cancelTween(v2)
		end

		if v1 == "Complete Tween" then
            cancelTween(v2)
            callScript(scriptName, "onTweenCompleted", {v2, 0, 0})
        end

        if v1 == "Complete Timer" then
            cancelTimer(v2)
            callScript(scriptName, "onTimerCompleted", {v2, 0, 0})
        end

        if v1 == "tween the crowd" then
            local time = (stepCrochet*6)/1000
            local fakeCrowd = {"fakeCrowd1","fakeCrowd2","fakeCrowd3"}
            for i = 1, #fakeCrowd do
                setProperty(fakeCrowd[i]..".alpha", 1)
                setProperty(fakeCrowd[i]..".y", getProperty(fakeCrowd[i]..".y")+1000)
                doTweenY(fakeCrowd[i].."tweenY", fakeCrowd[i], getProperty(fakeCrowd[i]..".y")-1000, time, "cubeOut")
            end
            cameraFade("game", "000000", time, true)
        end

        if v1 == "tween the crowd out" then
            for i = 1,3 do
                screenCenter("fakeCrowd"..i)
            end

            setProperty("fakeCrowd2.y", getProperty("fakeCrowd1.y") + 350)
            setProperty("fakeCrowd3.y", getProperty("fakeCrowd2.y") + 100)
    
            local time = (stepCrochet*6)/1000
            
            local fakeCrowd = {"fakeCrowd1","fakeCrowd2","fakeCrowd3"}
            for i = 1, #fakeCrowd do
                cancelTween(fakeCrowd[i].."tweenY")
                doTweenY(fakeCrowd[i].."tweenY", fakeCrowd[i], getProperty(fakeCrowd[i]..".y")+1000, time, "cubeIn")
            end

            cameraFade("game", "000000", time, true,true)
        end

        if v1 == "chika appears" then
            walking = true
            doTweenX("dad1", "dad1", getProperty("dad1.x") + 400, (stepCrochet*12)/1000, "linear")
            changeDadAuto("sonic-rotw-extras")
            playAnim("dad", "huh", true)
            setProperty("dad.stopIdle", true)
            setProperty("dad.specialAnim", true)
        end

        if v1 == "disable walking" then
            walking = false
            doTweenY("dad1Y", "dad1", walkingCharY, 0.1)
        end

        if v1 == "to the ground!" then
            doTweenY("dad1TwenY", "dad1", getProperty("dad1.y") + (400), (stepCrochet*2)/1000, "backin")
            playSound("prepareToFall", 0.8)
            --addClipRect("dad1", -100, 200, getProperty("dad1.width"), 200) --so that you don"t see him fall 
        end

        if v1 == "flavor transition1" then
            doTweenX("transition", "transition", -700, (stepCrochet*4)/1000);
            runTimer("spinsour", (stepCrochet*2.5)/1000)
            runTimer("spinsweet", (stepCrochet*5)/1000)
        end
    end
end

function onTweenCompleted(t)
    if t == "transition" then
        doTweenX("transition2", "transition", 1280, (stepCrochet*4)/1000);
    end

    if t == "startzoom" or t == "matCamZoom" then
        setProperty("defaultCamZoom", getProperty("camGame.zoom"))
    end
end

function onTimerCompleted(t, l, ll)
    if t == "heartUpdate" then
        local number = 10 - ll
        local text = string.format("%02d", number)
    
        loadGraphic("heart", "backgrounds/kaguya/hearttransition/hearttransition00"..text)
        
        runHaxeCode(
            [[
                try {
                    var sprite =  game.getLuaObject("heart", false);
                    var pixels = sprite.pixels;
        
                    var shader = ModchartState.getShader("camGame", "ActualMaskShader");
        
                    shader.setSampler2D("iChannel1", pixels);
                } catch (e:Dynamic) {}
            ]]
        )
    end

    if t == "spinsour" then
        for i = 0,3 do
            setPropertyFromGroup("strumLineNotes", i, "texture", "sour")
            noteTweenAngle(i.."Angle", i, 360, (stepCrochet*4/1000), "quintout")
        end

        for i = 0, getProperty("notes.length") - 1 do
            if getPropertyFromGroup("notes", i, "mustPress") == false then
                setPropertyFromGroup("notes", i, "texture", "sour")
            end
        end
    end

    if t == "spinsweet" then
        for i = 4,7 do
            setPropertyFromGroup("strumLineNotes", i, "texture", "sweet")
            noteTweenAngle(i.."Angle", i, 360, (stepCrochet*4/1000), "quintout")
        end

        for i = 0, getProperty("notes.length") - 1 do
            if getPropertyFromGroup("notes", i, "mustPress") then
                setPropertyFromGroup("notes", i, "texture", "sweet")
            end
        end


    end
end

isPsychUI = true
timeBarCharacter = "dad"
isChika = false

function onSectionHit()
    updateHUD()
end

function updateHUD()
	if getPropertyFromClass("flixel.FlxG", "save.data.psychUI") == true then -- kade ui	
		if charGhostActive then
			local daPlChar = getGlobalFromScript(movingCamScriptName, "playerFocus")
			local daOpChar = getGlobalFromScript(movingCamScriptName, "opponentFocus")

			if mustHitSection then
				doTweenColor("timecolor", "timeBar", getProperty(daPlChar..".iconColor"):sub(3), (stepCrochet*4)/1000, "sineinout")
			
			else
				doTweenColor("timecolor", "timeBar", getProperty(daOpChar..".iconColor"):sub(3), (stepCrochet*4)/1000, "sineinout")
			end
		else
			if gfSection then
				doTweenColor("timecolor", "timeBar", getProperty("gf.iconColor"):sub(3), (stepCrochet*4)/1000, "sineinout")
			else
				if mustHitSection then
					doTweenColor("timecolor", "timeBar", getProperty("boyfriend.iconColor"):sub(3), (stepCrochet*4)/1000, "sineinout")
				else
					doTweenColor("timecolor", "timeBar", getProperty("dad.iconColor"):sub(3), (stepCrochet*4)/1000, "sineinout")
				end
			end
		end
	end
end

function onUpdate(elapsed)
    --triggerEvent("Print Moving Camera Pos", nil, nil)

    local currentBeat = (songPos / 1000)*(bpm/60)

    --[[if walking == true then
        setProperty(walkingChar..".y", walkingCharY - 5 * math.cos((currentBeat* 2) * math.pi))
    end

    if getProperty("Stage.curStage") == "stage-singstar-sonic" and isChika then
        setProperty("questionmark.alpha", 1)
        setObjectCamera("questionmark", "camGame")
        setScrollFactor("questionmark", 1, 1)    
        setObjectOrder("questionmark", getObjectOrder("dad1")+1)
        setProperty("questionmark.x", getProperty("dad1.x")+270)
        setProperty("questionmark.y", getProperty("dad1.y")-120)
        setProperty("questionmark.angle", 15)
    end]]--
end

pushRatingsToCam2 = false

function onUpdateScore()
    if pushRatingsToCam2 then
        runHaxeCode([[
            try {
                for (i in game.comboGroup)
                {
                    if (i != null){
                        i.cameras = [game.variables.get("camGame2")];
                    }
                }
            } catch (e:Dynamic) {}
        ]])
    end
end

function onCountdownTick(tick)
	local assets = {"countdownOnYourMarks", "countdownReady", "countdownSet", "countdownGo"}

	for i = 1, #assets do
		if i == tick + 1 then
			setObjectCamera(assets[i], "camOther")
		end
	end
end

function onBeatHit()
    if danced then
		objectPlayAnimation("thepeep_2",  "danceLeft")
	else
		objectPlayAnimation("thepeep_2",  "danceRight")
	end

	danced = not danced

    if getProperty("Stage.curStage") == "eddhouse-c-halloween-optimized" then

		if curBeat % getProperty("gfSpeed") == 0 then
			objectPlayAnimation("matt", "idle", true)
			objectPlayAnimation("tom2", "idle", true)
		end
	end
end

testing = true

charGhostActive = false
charGhostScriptName = ""
movingCamActive = false;
movingCamScriptName = false;

function setupThings()
    isPsychUI = getPropertyFromClass("flixel.FlxG", "save.data.psychUI")

    if testing ~= true then
        setProperty("camGame.zoom", 1)
        setProperty("camHUD.zoom", 8)
    end

    for _, value in pairs(getRunningScripts()) do
		if (string.match(value, "charGhost")) then
			charGhostActive = true
			charGhostScriptName = value
		end
	
		if (string.match(value, "cameraFollow")) then
			movingCamActive = true
			movingCamScriptName = value
		end
	end

    triggerEvent("Change Moving Camera Pos", "middle", "middle")
    triggerEvent("Snap Moving Camera To Target", "middle", "middle")
    setProperty("defaultCamZoom", 1.2)
    setProperty("camGame.zoom", 1.2)
    
    setProperty("followCharsObj.visible", false)
    setGlobalFromScript(tostring("mods/"..currentModDirectory.."/custom_notetypes/Zoom Emphasis Note"), "timer", stepCrochet* 2.9 / 1000)

    setupAwesomeRoom()
    setupStucoRoom()

    addHaxeLibrary("ModchartState")
end

function setupAwesomeRoom()
    makeLuaSprite("bg1_2", "backgrounds/fnaf/awesomix/BG1", -750, -320);
	setScrollFactor("bg1_2", 0.8, 0.8);
	scaleObject("bg1_2", 0.8, 0.8);
	addLuaSprite("bg1_2", false);
    setObjectCamera("bg1_2", "camGame2")

	makeAnimatedLuaSprite("thepeep_2", "backgrounds/fnaf/awesomix/bunny", 550, 350);
	addAnimationByIndices("thepeep_2", "danceLeft", "GF Dancing Beat", "2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17", 24)
	addAnimationByIndices("thepeep_2", "danceRight", "GF Dancing Beat", "18,19,20,21,22,23,24,25,26,27,28,29,30,0,1", 24)

	addAnimationByPrefix("thepeep_2","SidetoSide","GF Dancing Beat", 48, true)
	scaleObject("thepeep_2", 0.59, 0.59)
	addLuaSprite("thepeep_2", false);
    setObjectCamera("thepeep_2", "camGame2")
	
	makeLuaSprite("bg2_2", "backgrounds/fnaf/awesomix/BG2", -800, -300);
	setScrollFactor("bg2_2", 0.9, 0.9);
	scaleObject("bg2_2", 0.8, 0.8);
	addLuaSprite("bg2_2", false);
    setObjectCamera("bg2_2", "camGame2")

    makeLuaSprite("paperbg_2", "backgrounds/fnaf/paperbg", -400, 0);
	scaleObject("paperbg_2", 1.5, 1.5);
	setObjectCamera("paperbg_2", "camGame2")
    setProperty("paperbg_2.alpha", 0)
	addLuaSprite("paperbg_2", true)

    makeLuaSprite("overlay_2", "backgrounds/fnaf/awesomix/vcrshit", 0, 0);
	scaleObject("overlay_2", 1, 1);
	setObjectCamera("overlay_2", "hud")
	setProperty("overlay_2.alpha", 0)
	addLuaSprite("overlay_2", true)
end

function setupStucoRoom()
    makeLuaSprite("bg_2", "backgrounds/kaguya/romance warzone/Student_Council_Background_Assets", -350, -150)
    addLuaSprite("bg_2", false)
    setObjectCamera("bg_2", "camGame2")
end

function addTheDamnSprites()
    for i = 1,10 do
        local daNo = i

        if daNo < 10 then
            daNo = "0"..i
        end

        precacheImage("backgrounds/kaguya/hearttransition/hearttransition00"..daNo)
    end

    precacheImage("icons/icon-steph-mirror-matt-am")

    -- removeShit("image", "backgrounds/flavorrave/closeup/TransitionOut")
    makeAnimatedLuaSprite("impostorDefeat", "backgrounds/impostor/defeat/defeat_death", -550, 200)
	addAnimationByPrefix("impostorDefeat", "kill", "black kill 1", 24, false)--using the "black kill 1" prefix because it is the "prepare to kill" anim
    setProperty("impostorDefeat.alpha", 0)
	addLuaSprite("impostorDefeat", false)

    makeLuaSprite("fakeScreen", "white", 850, 205);
    scaleObject("fakeScreen", 0.25, 0.25, true)
    setProperty("fakeScreen.angle", -2)
    setProperty("fakeScreen.antialiasing", false)
    setProperty("fakeScreen.alpha", 0)
    addLuaSprite("fakeScreen", true);

    makeLuaSprite("fakeScreenFilter", "backgrounds/tioda/delcapo/screenfilter", 870, 200);
    scaleObject("fakeScreenFilter", 2.1, 2.1)
    setBlendMode("fakeScreenFilter", "ADD")
    setProperty("fakeScreenFilter.antialiasing", true)
    setProperty("fakeScreenFilter.alpha", 0)
    addLuaSprite("fakeScreenFilter", false);

    makeAnimatedLuaSprite("intro", "backgrounds/eddsworld/EddsworldIntroHalloween", 570, -800)
	addAnimationByPrefix("intro", "EddsworldIntroHalloween", "EddsworldIntroHalloween", 28, false)
	setProperty("intro.antialiasing", true)
	screenCenter("intro")
    setProperty("intro.alpha", 0)
	setObjectCamera("intro",  "hud")
	addLuaSprite("intro", true)

    --removeShit("image", "backgrounds/singstar/veryback")

    for i = 1,3 do 
        if i == 1 then
            makeAnimatedLuaSprite("fakeCrowd"..i, "backgrounds/singstar/stageCrowd_sonic", 0,0);
        elseif i == 2 then
            makeAnimatedLuaSprite("fakeCrowd"..i, "backgrounds/singstar/veryback", 0,0);
        elseif i == 3 then
            makeAnimatedLuaSprite("fakeCrowd"..i, "backgrounds/singstar/stageCrowd_sonic_2", 0, 0);
        end

        addAnimationByPrefix("fakeCrowd"..i, "bop", "stage trolls", 24, true)
        setObjectCamera("fakeCrowd"..i, "hud")
        scaleObject("fakeCrowd"..i, 0.6, 0.7, true)
        screenCenter("fakeCrowd"..i)
        addLuaSprite("fakeCrowd"..i, false)

        if i == 2 then
            setProperty("fakeCrowd"..i..".y", getProperty("fakeCrowd1.y")+ 350)
            setProperty("fakeCrowd"..i..".flipX", true)
        elseif i == 3 then
            setProperty("fakeCrowd"..i..".y", getProperty("fakeCrowd2.y")+ 100)
            setObjectOrder("fakeCrowd"..i, getObjectOrder("fakeCrowd2")+1)        
        end

        setProperty("fakeCrowd"..i..".alpha", 0)
       

        makeHealthIcon("questionmark", "question", false)
        setProperty("questionmark.alpha", 0)
    end    

    makeLuaSprite("transition", "backgrounds/flavorrave/closeup/TransitionOut", -2600, 0);
	setScrollFactor("transition", 0, 0);
	addLuaSprite("transition", false);
	setObjectCamera("transition", "hud");

    makeAnimatedLuaSprite("beam", "backgrounds/impostor/henry/orbitalstation/beam", 0, 0)
    addAnimationByPrefix("beam", "beam", "beam", 24, true)
    scaleObject("beam", 4.5, 4.5)
    screenCenter("beam", "x")
	setProperty("beam.alpha", 0)
    setObjectCamera("beam", "hud")
    addLuaSprite("beam", false)

    makeLuaSprite("blackScreen", "", 0, 0)
    makeGraphic("blackScreen", screenWidth, screenHeight, "0xFF000000")
    setObjectCamera("blackScreen", "other")
    addLuaSprite("blackScreen", true)

    makeLuaSprite("epicness", "", 800, 800);
	makeGraphic("epicness",10,10,"0xFF000000")
	setProperty("epicness.scale.x", 300)
	setProperty("epicness.scale.y", 300)
	addLuaSprite("epicness", false);
	setProperty("epicness.alpha", 0)

    makeLuaSprite("screenshotSprite", "white", 0, 0)
    setProperty("screenshotSprite.alpha", 0)
    setObjectCamera("screenshotSprite", "hud")
    addLuaSprite("screenshotSprite", false)
    setObjectOrder("screenshotSprite", 1)

    makeLuaSprite("heart", "backgrounds/kaguya/hearttransition/hearttransition0001", 0, 0)
    setObjectCamera("heart", "hud")
    setProperty("heart.alpha", 0)
    setSpriteShader("heart", "ActualMaskShader")
    setShaderSampler2D("heart", "iChannel1", "white")
    addLuaSprite("heart", true)

    makeLuaSprite("owlhousescrn", "backgrounds/disney/owlhouse/owlhousebg", -500, -200)
    setObjectCamera("owlhousescrn", "hud")
    setProperty("owlhousescrn.alpha", 0)
   --scaleObject("owlhousescrn", 1, 0.8)
    addLuaSprite("owlhousescrn", false)

    makeLuaSprite("whitescreen", "backgrounds/disney/owlhouse/owlhousebg", 0, 0)
    makeGraphic("whitescreen", 1280, 720, "FFFFFF")
    setObjectCamera("whitescreen", "hud")
    setProperty("whitescreen.alpha", 0)
    addLuaSprite("whitescreen", false)

    makeAnimatedLuaSprite("portalcase", "backgrounds/disney/owlhouse/portalcase", 0, -300 + 1000)
    addAnimationByIndices("portalcase", "idle", "portalcaseopencut", "0", 24)
    addAnimationByPrefix("portalcase", "open", "portalcaseopencut", 24, false)
    scaleObject("portalcase", 1, 0.8)
	--setProperty("portalcase.alpha", 0)
    setObjectCamera("portalcase", "hud")
    playAnim("portalcase", "idle")
    addLuaSprite("portalcase", false)
end

function changeNotesAndTextures(skin)
	for i = 0,7 do
		setPropertyFromGroup("strumLineNotes", i, "texture", skin)
	end

	local daSection = curSection

	if daSection % 2 == 1 then -- in case the event moves back 1
		daSection = curSection + 1
	end

	for i = 0,70 do
		if getPropertyFromGroup("notes", i, "noteSection") == daSection then
			setPropertyFromGroup("notes", i, "texture", skin)
		end
	end
end

function removeShit(tag, key)
	if tag == "sound" then
		removeCurrentTrackedSound(key)
		doFunction("uncacheSound", key)
	else
		removeCurrentTrackedAsset(key)
		doFunction("uncacheImage", key)
	end
end

function daSnapCam(x, y)
	if isPsych or getProperty("cameraSystem") == "psych" then
		setProperty("camFollowPos.x", x)
		setProperty("camFollowPos.y", y)
	else
		snapCam(x,y)
	end
end

function instantSnapCam(x, y)
	daSnapCam(x, y)
	triggerEvent("Camera Follow Pos", x, y)
end

function doHeart()
    setSpriteShader("camGame", "ActualMaskShader")
    addHaxeLibrary("ModchartState")

    runTimer("heartUpdate", 0.04166, 10)
end

function loadStageOffsets(stage)
    addHaxeLibrary("StageData", "")

    runHaxeCode([[
      try {
        var curStage = "]]..stage..[[";

        var stageData = StageData.getStageFile(curStage);

        game.Stage.bfXOffset = stageData.boyfriend[0] - 770;
        game.Stage.bfYOffset = stageData.boyfriend[1] - 100;
        game.Stage.gfXOffset = stageData.girlfriend[0] - 400;
        game.Stage.gfYOffset = stageData.girlfriend[1] - 130;
        game.Stage.dadXOffset = stageData.opponent[0] - 100;
        game.Stage.dadYOffset = stageData.opponent[1] - 100;
      } catch (e:Dynamic) {}
    ]])
end

function setObjectPosition(tag, x, y)
	setProperty(tag..".x", x)
	setProperty(tag..".y", y)
end

-- ==== [Compat BETADCIU Legacy: puente de callbacks antiguos -> Reworked] ====
do
	local L = __LGCOMPAT
	local function chain(name, extra)
		local prev = _G[name]
		_G[name] = function(...)
			local r
			if type(prev) == 'function' then r = prev(...) end
			extra(...)
			return r
		end
	end
	local function pos() if getSongPosition then return getSongPosition() end return 0 end
	if type(start) == 'function' then chain('onCreatePost', function() start(songName) end) end
	if type(update) == 'function' then chain('onUpdate', function(e) update(e) end) end
	if type(beatHit) == 'function' then chain('onBeatHit', function() beatHit(curBeat) end) end
	if type(stepHit) == 'function' then chain('onStepHit', function() stepHit(curStep) end) end
	if type(playerOneSing) == 'function' or type(bfNoteHit) == 'function' then
		chain('goodNoteHit', function(i, d, t, s, dt)
			if type(playerOneSing) == 'function' then playerOneSing(d, pos()) end
			if type(bfNoteHit) == 'function' then bfNoteHit(d, s, t, dt) end
		end)
	end
	if type(playerTwoSing) == 'function' or type(dadNoteHit) == 'function' then
		chain('opponentNoteHit', function(i, d, t, s, dt)
			if type(dadNoteHit) == 'function' then dadNoteHit(d, s, t, dt) end
			if type(playerTwoSing) == 'function' then playerTwoSing(d, pos()) end
		end)
	end
	if type(bfPreNoteHit) == 'function' then chain('goodNoteHitPre', function(i, d, t, s, dt) bfPreNoteHit(d, s, t, dt) end) end
	if type(dadPreNoteHit) == 'function' then chain('opponentNoteHitPre', function(i, d, t, s, dt) dadPreNoteHit(d, s, t, dt) end) end
	if type(playerOneMiss) == 'function' then chain('noteMiss', function(i, d, t, s, dt) playerOneMiss(d, pos(), dt) end) end
	if type(playerOneTurn) == 'function' or type(playerTwoTurn) == 'function' then
		chain('onMoveCamera', function(focus)
			local one = (focus == 'boyfriend') or (focus == 'gf' and mustHitSection == true)
			if one then
				if type(playerOneTurn) == 'function' then playerOneTurn() end
			elseif type(playerTwoTurn) == 'function' then playerTwoTurn() end
		end)
	end
	-- En el Legacy, onStartCountdown se llamaba DESPUES de crear las flechas; en el Reworked se llama antes.
	-- Se mueve al inicio de onCountdownStarted (ya con flechas) y se recrean defaultStrumNX/Y.
	do
		local legacyOSC = onStartCountdown
		local prevOCS = onCountdownStarted
		local done = false
		if type(legacyOSC) == 'function' then
			onStartCountdown = function() end
		end
		onCountdownStarted = function(...)
			if not done then
				done = true
				for i = 0, 7 do
					local ok, x = pcall(getPropertyFromGroup, 'strumLineNotes', i, 'x')
					if ok and x ~= nil then
						_G['defaultStrum' .. i .. 'X'] = math.floor(x)
						_G['defaultStrum' .. i .. 'Y'] = math.floor(getPropertyFromGroup('strumLineNotes', i, 'y') or 0)
						_G['defaultStrum' .. i .. 'Angle'] = math.floor(getPropertyFromGroup('strumLineNotes', i, 'angle') or 0)
						_G['defaultStrum' .. i .. 'Alpha'] = math.floor(getPropertyFromGroup('strumLineNotes', i, 'alpha') or 1)
					end
				end
				if type(legacyOSC) == 'function' then legacyOSC() end
			end
			if type(prevOCS) == 'function' then return prevOCS(...) end
		end
	end
	if L.stageTags then
		chain('onDestroy', function()
			for t in pairs(L.stageTags) do
				pcall(function() if luaSpriteExists == nil or luaSpriteExists(t) then setProperty(t .. '.visible', false) end end)
			end
		end)
	end
	chain('onTweenCompleted', function(t)
		local cb = L.tw[t]
		if cb then
			L.tw[t] = nil
			if type(_G[cb[1]]) == 'function' then _G[cb[1]](cb[2]) end
		end
	end)
end
