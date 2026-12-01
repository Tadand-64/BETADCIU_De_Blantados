-- ==== [Compat BETADCIU Legacy 1.8.1 -> Reworked 1.2.0] (agregado automaticamente) ====
__LGCOMPAT = __LGCOMPAT or {tw = {}, n = 0, fake = {cameraSystem = 'betadciu', totalDamageTaken = 0, bfStrumStyle = ''}}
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
		['Stage.stopBGDancing'] = true, ['Stage.pixelShitPart1'] = true, ['Stage.pixelShitPart2'] = true}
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

function onCreatePost()
    addTheDamnSprites()
    setupShader()

    local daTimelul = (stepCrochet*2)/1000
    setGlobalFromScript("custom_notetypes/Zoom Emphasis Note", "inZoom", 1.1)
    setGlobalFromScript("custom_notetypes/Zoom Emphasis Note", "outZoom", 0.8)
    setGlobalFromScript("custom_notetypes/Zoom Emphasis Note", "ease", "cubeOut")
    setGlobalFromScript("custom_notetypes/Zoom Emphasis Note", "timer", (stepCrochet*2.9)/1000)


    if getProperty("Stage.curStage") == 'tentunpdate' then
        setupStage()
    end

    triggerEvent("Change Moving Camera Pos", "middle", "middle")
    triggerEvent("Snap Moving Camera To Target", "middle", "middle")
    setProperty("defaultCamZoom", 1.2)
    setProperty("camGame.zoom", 1.2)
    
    setProperty("followCharsObj.visible", false)
    setGlobalFromScript(tostring("mods/"..currentModDirectory.."/custom_notetypes/Zoom Emphasis Note"), "timer", stepCrochet* 2.9 / 1000)
end

function onSongStart()
    doTweenAlpha("startfade", "blackScreen", 0, (stepCrochet*64)/1000, "cubein")
    doTweenZoom("startzoom", "camGame", 0.8, (stepCrochet*64)/1000, "cubeinout")
end

canStartFade = true
canShader = false

function onEvent(n,v1,v2)
    if n == "Blank Event" then
        if v1 == "cancel tween" then
			cancelTween(v2)
		end

		if v1 == "Complete Tween" then
            cancelTween(v2)
            callScript(scriptName, "onTweenCompleted", {v2, 0, 0})
        end
        
        if v1 == "canFade" and v2 == false then
            canStartFade = false
        end

        if v1 == "snap cam to target" then
			local vals = {}
	
			if v2 ~= nil then
				for val in string.gmatch(v2, "[^%s]+") do
					table.insert(vals, val)	
				end
			end

            triggerEvent("Snap Moving Camera To Target", vals[1], vals[2])
        end

        if v1 == "final note" then
			triggerEvent("Change Moving Camera Focus", "dad", "boyfriend")
			triggerEvent("Snap Moving Camera To Target", "middle", "middle")
			setProperty("followCharsObj.visible", false)

            setProperty("defaultCamZoom", 0.9)

            setProperty("gfSpeed", 2)

            cameraFlash("other", "FFFFFF", 1, true)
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

        if v1 == "set zoom note timer" then
            setGlobalFromScript(tostring("mods/"..currentModDirectory.."/custom_notetypes/Zoom Emphasis Note"), "timer", stepCrochet* (tonumber(v2)) / 1000)
        end

        if v1 == "banger zoom in" then
            cancelTween("blackScreenalpha")
            setProperty("blackScreen.alpha", 0)

            setProperty("camGame.zoom", 0.9)
            doTweenZoom("camGameinitZoom", "camGame", 1.2, (stepCrochet*2)/1000, "elasticInOut")
            setProperty("defaultCamZoom", 1.2)    
            
            setProperty("followCharsObj.visible", false)
            setCamFollow(1380,870);
            doTweenX("camFollowX", "camFollow", 1380, (stepCrochet*2)/1000, "linear")
            --setProperty("cameraSpeed", 8)
        end
        if v1 == "Reset." then
            setProperty("defaultCamZoom", 0.8)    
            setProperty("followCharsObj.visible", true)
            triggerEvent("Change Moving Camera Pos", "","")
        end
        if v1 == 'Flash White' then
            cameraFlash("other", "FFFFFF", v2, true)
        end
        if v1 == 'toggle stuff' then
            local alphaOneStuff = {'tankWatchtower','tankWatchtower2','tankWatchtower3'}
            for i = 1, #alphaOneStuff do
                setProperty(alphaOneStuff[i]..'.alpha', 1)
            end        
            
            cancelTween("startfade")
            cancelTween("startzoom")

            setProperty("blackScreen.alpha", 0)

            cancelTween("epicnessAlphaTween")
            setProperty("epicness.alpha", 0)
            triggerEvent("Change Moving Camera Pos", "", "")
        end
        if v1 == 'they are coming!' then
            local alphaOneStuff = {'tank0','tank2','tank3','tank5'}
            for i = 1, #alphaOneStuff do
                setProperty(alphaOneStuff[i]..'.alpha', 1)
                setProperty(alphaOneStuff[i]..'.y', getProperty(alphaOneStuff[i]..'.y')+600)
                doTweenY(alphaOneStuff[i]..'TweenY', alphaOneStuff[i], getProperty(alphaOneStuff[i]..'.y')-600, (stepCrochet*6)/1000, "sineOut")
            end        
        end
        if v1 == 'canshader' then
            if v2 == "true" then
                canShader = true
            else
                canShader = false
            end
        end
        if v1 == 'epicness cool thing' then
            setObjectOrder("epicness", getObjectOrder("tankWatchtower2")+1)
            doTweenAlpha("epicnessAlphaTween", "epicness", 0.6, (stepCrochet*2)/1000, "sineOut")  
        end

        if v1 == "nat zoom" then
            cancelTween("startzoom")
            triggerEvent("Snap Moving Camera To Target", "boyfriend")
            instantSnapCam(getProperty("camFollow.x") + 100, getProperty("camFollow.y"))
            doTweenZoom("startzoom", "camGame", 1.4, (stepCrochet*2)/1000, "elasticout")
        end

        if v1 == 'do that cool stuff' then
            if daCoolStuff == false then
                daCoolStuff = true
            else
                daCoolStuff = false
            end
        end
        if v1 == 'scared' then--i just made this bc Play Animation hates me :(
            setProperty("gf.specialAnim", false)
            setProperty("boyfriend.specialAnim", false)

            playAnim("boyfriend", "scared", true);
            playAnim("gf", "sad", true);

            setProperty("boyfriend.specialAnim", true)
            setProperty("gf.specialAnim", true)

            setProperty("dad.specialAnim", false)
        end
        if v1 == 'flash black' then
            cameraFlash("other", "000000", v2, true)
        end
    end
end

function onBeatHit()
    if curBeat % getProperty("gfSpeed") == 0 then
        objectPlayAnimation("stevebop", "idle", true)
        objectPlayAnimation("tankbop", "idle", true)
    end

    if curBeat % 1 == 0 and canShader == true then
		cancelTween("camBright")
		cancelTween("camCon")
		cancelTween("camSat")
		cancelTween("camBlur")

		setShaderFloat("camGame", "brightness", 0.15)
		setShaderFloat("camGame", "contrast", 1.25)
		setShaderFloat("camGame", "saturation", 1.5)
		setShaderFloat("camGame", "Size", 1, "GaussianBlurShader")

		doTweenShaderFloat("camBright", "camGame", "bcsShader", "brightness", 0, (stepCrochet*4)/1000, "cubeinout")
		doTweenShaderFloat("camCon", "camGame", "bcsShader", "contrast", 1, (stepCrochet*4)/1000, "cubeinout")
		doTweenShaderFloat("camSat", "camGame", "bcsShader", "saturation", 1, (stepCrochet*4)/1000, "cubeinout")
		doTweenShaderFloat("camBlur", "camGame", "GaussianBlurShader", "Size", 0, (stepCrochet*4)/1000, "cubeinout")
	end
end

function addTheDamnSprites()
    makeLuaSprite("blackScreen", nil, 0, 0)
    makeGraphic("blackScreen", 1920, 1080, '000000')--1080p baby
    setObjectCamera("blackScreen", 'camHUD')
    addLuaSprite("blackScreen", true)

    makeLuaSprite("epicness", nil, 0, 0)
    makeGraphic("epicness", 1920, 1080, '000000')--1080p baby
    setScrollFactor("epicness", 0,0);
    screenCenter("epicness", 'xy')
    setObjectOrder("epicness", getObjectOrder("boyfriend")+1)
    setProperty("epicness.alpha", 0)
    addLuaSprite("epicness", false)

    makeLuaSprite("rightFade", "backgrounds/misc/coolfadething3", 200, 0)
    setProperty("rightFade.angle", 90)
    scaleObject("rightFade", 1.5, 1.5, true)
    setProperty("rightFade.alpha", 0)
    addLuaSprite("rightFade", false)
    setObjectCamera("rightFade", "camHUD")
    setObjectOrder("rightFade", getObjectOrder("camHUD")-1)

    makeLuaSprite("leftFade", "backgrounds/misc/coolfadething3", -800, 0)
    setProperty("leftFade.angle", -90)
    scaleObject("leftFade", 1.5, 1.5, true)
    setProperty("leftFade.alpha", 0)
    addLuaSprite("leftFade", false)
    setObjectCamera("leftFade", "camHUD")
    setObjectOrder("leftFade", getObjectOrder("camHUD")-1)

    makeAnimatedLuaSprite("stevebop", "backgrounds/d-sides/W7/SteveIdle", 650, 100)
    addAnimationByPrefix("stevebop", "idle", "SteveIdle", 24, false)
    setScrollFactor("stevebop", 0.95, 0.95)
    setObjectOrder("stevebop", getObjectOrder("gf") - 1)
    addLuaSprite("stevebop", false)

    makeAnimatedLuaSprite("tankbop", "backgrounds/d-sides/W7/TankIdle", 1340, 100)
    addAnimationByPrefix("tankbop", "idle", "TankIdle", 24, false)
    setScrollFactor("tankbop", 0.95, 0.95)
    setProperty("tankbop.flipX", true)
    setObjectOrder("tankbop", getObjectOrder("gf") - 1)
    addLuaSprite("tankbop", false)
end

function setupStage()
    local alphaZeroStuff = {'tankWatchtower','tankWatchtower2','tankWatchtower3','tank0','tank2','tank3','tank5'}
    for i = 1, #alphaZeroStuff do
        setProperty(alphaZeroStuff[i]..'.alpha', 0)
    end
end

function onTweenCompleted(t)
    if t == "startzoom" or t == "matCamZoom" then
        setProperty("defaultCamZoom", getProperty("camGame.zoom"))
    end
end


function setupShader()
	initLuaShader("bcsShader")
	setSpriteShader('camGame', "bcsShader")

	initLuaShader("GaussianBlurShader")
	setSpriteShader('camGame', "GaussianBlurShader")

	setShaderFloat("camGame", "brightness", 0)
	setShaderFloat("camGame", "contrast", 1)
	setShaderFloat("camGame", "saturation", 1)

	setShaderFloat("camGame", "Size", 0, "GaussianBlurShader")
end

function doTweenShaderFloat(tag, character, shaderName, floatName, newFloat, duration, ease)
    addHaxeLibrary("ModchartState")
	addHaxeLibrary("Std")

    runHaxeCode([[
		var tag = "]]..tag..[[";
		var leShader = ModchartState.getShader("]]..character..[[", "]]..shaderName..[[");

		game.modchartTweens.set(tag, FlxTween.num(leShader.getFloat("]]..floatName..[["), ]]..newFloat..[[, ]]..duration..[[, {ease: FlxEase.]]..ease..[[,
				onComplete: function(twn:FlxTween) {
					ModchartState.callOnCompleted("tween", tag);
				}
			}, function(num){
				leShader.setFloat("]]..floatName..[[", num); 
			}
		)); 
    ]]);
end

daCoolStuff = false

function onSectionHit()
    if mustHitSection == true then
        daCoolFocus = 'player'
    else
        daCoolFocus = 'opponent'
    end
end

function opponentNoteHit(i, note, noteType, isSustain, dType)
    if (not isSustain and daCoolStuff == true) and (daCoolFocus == 'opponent' or curStep >= 951) then
        local clearcodelol = {'leftFade', 'rightFade'}

        for i = 1, #clearcodelol do
            cancelTween(clearcodelol[i].."ColorTween")
            setProperty(clearcodelol[i]..".alpha", 1)
            doTweenAlpha(clearcodelol[i].."ColorTween", clearcodelol[i], 0, (stepCrochet*4)/1000, "sineout")
        end

        local colors = {"C84C9C", "08FCFC", "18FC04", "FF3C3C"}

        for i = 1, #clearcodelol do
            setProperty(clearcodelol[i]..".color", getColorFromHex(colors[note+1]))
        end
    end
end

function goodNoteHit(i, note, noteType, isSustain, dType)
    if not isSustain and daCoolStuff == true and (daCoolFocus == 'player' or curStep >= 951) then
        local clearcodelol = {'leftFade', 'rightFade'}

        for i = 1, #clearcodelol do
            cancelTween(clearcodelol[i].."ColorTween")
            setProperty(clearcodelol[i]..".alpha", 1)
            doTweenAlpha(clearcodelol[i].."ColorTween", clearcodelol[i], 0, (stepCrochet*4)/1000, "sineout")
        end

        local colors = {"C84C9C", "08FCFC", "18FC04", "FF3C3C"}

        for i = 1, #clearcodelol do
            setProperty(clearcodelol[i]..".color", getColorFromHex(colors[note+1]))
        end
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
