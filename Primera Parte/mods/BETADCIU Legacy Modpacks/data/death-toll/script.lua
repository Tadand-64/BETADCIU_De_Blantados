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

function onCreate()
    setProperty('camGame.zoom', 0.85) 
    setProperty('defaultCamZoom', 0.85)
    setProperty('ratingsAlpha', 0)

    --changeDadAuto('pico-perspective')
    --removeShit('image', 'characters/sonic_m')  
    --removeShit('sound', 'mods/BETADCIU/songs/death-toll/Voices.ogg') 
    
    makeHealthIcon('iconP3', 'pico', true)
    setProperty('iconP3.alpha', 0)

    --setPlaybackRate(1.75)

    addTheDamnSprites()
end

function onUpdate()
    setProperty('iconP3.scale.x', getProperty('iconP1.scale.x'))
	setProperty('iconP3.scale.y', getProperty('iconP1.scale.y'))
    setProperty('iconP3.x', getProperty('iconP1.x'))
    setProperty('iconP3.y', getProperty('iconP1.y'))
	setProperty('iconP3.animation.curAnim.curFrame', getProperty('iconP1.animation.curAnim.curFrame'))

    if (keyJustPressed('space') or getPropertyFromClass('flixel.FlxG', 'save.data.botplay')) and firingLaser then
		firingLaser = false
		triggerEvent("Play Animation", 'dodge', "boyfriend1")
	end

    if healthbarTweening == true then
        updateHealthbar('', inBetweenColor(getProperty('boyfriend.iconColor'):sub(3), getProperty('boyfriend1.iconColor'):sub(3), getProperty('iconColorObj.x'), true))
    end    
end

function removeShit(tag, key)
	if tag == 'sound' then
		removeCurrentTrackedSound(key)
		doFunction('uncacheSound', key)
	else
		removeCurrentTrackedAsset(key)
		doFunction('uncacheImage', key)
	end
end

opponentZoom = 0.85 
playerZoom = 0.75

zoomOnSection = true

function onSectionHit()
    if zoomOnSection == true then
        if getProperty('defaultCamZoom') ~= opponentZoom and not mustHitSection then
            setProperty('defaultCamZoom', opponentZoom)
        end

        if getProperty('defaultCamZoom') ~= playerZoom and mustHitSection then
            setProperty('defaultCamZoom', playerZoom) 
        end
    end

    if curSection == 81 then
        setProperty("UBar.visible", true)
        setProperty("LBar.visible", true)
    end

    if curSection == 112 then
        doTweenY("UBar", "UBar", getProperty('UBar.y')-200, (stepCrochet*16)/1000, 'cubeinout')
        doTweenY("LBar", "LBar", getProperty('LBar.y')+200, (stepCrochet*16)/1000, 'cubeinout')
    end

    if curSection == 114 then
        setProperty('boyfriend1.alpha', 1)
        setProperty('boyfriend.alpha', 0)

        setProperty('iconP3.alpha', 0)
        setProperty('iconP1.alpha', 1)
        changeBFIcon(getProperty('boyfriend1.healthIcon'))
        updateHealthbar('', getProperty('boyfriend1.iconColor'))
    end
    
    if curSection == 146 then
        doTweenZoom("camHUD", "camHUD", 3, stepCrochet*32/1000, 'cubeinout')
    end
end

function onEvent(n, v1, v2)
	if n == 'Dad Dead End Laser' then
		firingLaser = true
    end

    if n == 'Play Animation' then
        if v1 == 'youmf' then
            opponentZoom = 1.1
        end

        if v1 == 'angry' then
            setProperty('dad.stopIdle', true)
        end

        if v1 == 'hey' then
            zoomOnSection = false
            instantSnapCam(350, 700)
            setProperty('followCharsObj.visible', false)
            setProperty('camGame.zoom', 2)
            setProperty('defaultCamZoom', 2)

            setProperty('camHUD.alpha', 0)
         --   triggerEvent("Add Camera Zoom", 0.1, 0.05)

            local chars = {'dad', 'boyfriend', 'gf', 'boyfriend1', 'bf-de'}

            for i = 1, #chars do
                setProperty(chars[i]..'.stopIdle', true)
            end
        end
    end
end

function instantSnapCam(xval,yval)
	snapCam(xval, yval)
	triggerEvent('Camera Follow Pos', xval, yval)
end

firingLaser = false
healthbarTweening = false

iconY = 0

ogStrumPos = {}
healthBarPos = {}

function onStepHit (step)   

    if curStep == 1 then
    
    end

    if curStep == 1151 then
        playerZoom = 0.95
    end

    if curStep == 1272 then
        doTweenAlpha('camHUD', 'camHUD', 0, (stepCrochet*4)/1000, 'sineinout')
    end

    if curStep == 1296 then
        opponentZoom = 0.85
    end

    if curStep == 1424 then
        playerZoom = 0.75

        healthbarTweening = true

        doTweenAlpha('boyfriend1', 'boyfriend1', 0.5, (stepCrochet*(128))/1000, 'cubein')
        doTweenAlpha('boyfriend', 'boyfriend', 0.5, (stepCrochet*(128))/1000, 'cubein')

        doTweenAlpha('iconP3', 'iconP3', 0.5, (stepCrochet*(128))/1000, 'cubein')
        doTweenAlpha('iconP1', 'iconP1', 0.5, (stepCrochet*(128))/1000, 'cubein')
    end

    if curStep == 1552 or curStep == 1616 then
        doFlicker(0.7, 0.3)
    end

    if curStep == 1584 or curStep == 1648 then
        doFlicker(0.4, 0.6)
    end

    if curStep == 1680 then
        doFlicker(0.8, 0.2)
    end

    if curStep == 1680 + 64 then
        doFlicker(1, 0)
    end

    if curStep == 1680 + 32 or curStep == 1680 + 96 then
        doFlicker(0.6, 0.4)
    end

    if curStep == 1800 then
        doTweenAlpha('boyfriend1flicker', 'boyfriend1', 1, (stepCrochet*(8))/1000, 'sineinout')
        doTweenAlpha('boyfriendflicker', 'boyfriend', 0, (stepCrochet*(8))/1000, 'sineinout')
        doTweenAlpha('iconP3flicker', 'iconP3', 1, (stepCrochet*(8))/1000, 'sineinout')
        doTweenAlpha('iconP1flicker', 'iconP1', 0, (stepCrochet*(8))/1000, 'sineinout')
        doTweenX('iconColorObj', 'iconColorObj', 1, (stepCrochet*(8))/1000, 'sineinout')
    end

    if curStep == 1808 then
        healthbarTweening = false

        setProperty('iconP3.alpha', 0)
        setProperty('iconP1.alpha', 1)
        changeBFIcon(getProperty('boyfriend1.healthIcon'))
        updateHealthbar('', getProperty('boyfriend1.iconColor'))
    end

    if curStep == 2368 then
        opponentZoom = 1.1
    end

    if curStep == 2384 then
        opponentZoom = 0.85
    end

end

function doFlicker(alpha, alpha1)
    healthbarTweening = true
    doTweenAlpha('boyfriend1flicker', 'boyfriend1', alpha, (stepCrochet*(32))/1000, 'sineinout')
    doTweenAlpha('boyfriendflicker', 'boyfriend', alpha1, (stepCrochet*(32))/1000, 'sineinout')

    doTweenAlpha('iconP3flicker', 'iconP3', alpha, (stepCrochet*(32))/1000, 'sineinout')
    doTweenAlpha('iconP1flicker', 'iconP1', alpha1, (stepCrochet*(32))/1000, 'sineinout')

    doTweenX('iconColorObj', 'iconColorObj', alpha, (stepCrochet*(32))/1000, 'sineinout')
end

function addTheDamnSprites()
    makeLuaSprite('iconColorObj', "", 0, 0)
    makeGraphic('iconColorObj', 1, 1, 'FFFFFF')
    setProperty('iconColorObj.visible', false)
    setObjectCamera('iconColorObj', 'other')
    addLuaSprite('iconColorObj')

    --THE TOP BAR
	makeLuaSprite('UBar', '', 0, -100)
	makeGraphic('UBar', 1500, 200, '000000')
	setObjectCamera('UBar', 'hud')
    setProperty("UBar.visible", false)
	addLuaSprite('UBar', false)

	--THE BOTTOM BAR
	makeLuaSprite('LBar', '', 0, 620)
	makeGraphic('LBar', 1500, 200, '000000')
	setObjectCamera('LBar', 'hud')
    setProperty("LBar.visible", false)
	addLuaSprite('LBar', false)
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
