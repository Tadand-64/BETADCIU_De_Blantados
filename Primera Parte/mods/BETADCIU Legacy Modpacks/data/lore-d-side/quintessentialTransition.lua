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
    -- quintessential stuff
        makeLuaSprite('quinttransitionbg', '', 0, 0)
        makeGraphic('quinttransitionbg', 1920, 1080, 'FFFFFF')
        setProperty('quinttransitionbg.color', getColorFromHex("A0B9D5"))
        addLuaSprite('quinttransitionbg', true)

        makeLuaText('quintnumber', '3', 1000, -200, 10)
        setObjectOrder('quintnumber', getObjectOrder('quinttransitionbg') + 1)
        setProperty('quintnumber.angle',  -15)
        addLuaText('quintnumber')
        setTextSize('quintnumber', 800)
        setTextBorder('quintnumber', 0, '0x00FFFFFF')

        scaleObject('quintnumber', 1.1, 0.9, false)
        setTextFont('quintnumber', 'timesbd.ttf')

        local mikus = {'mikutransition', 'mikutransitionwhite'}

        for i = 1, #mikus do
            makeLuaCharacter(mikus[i], 'miku-fefn-blue', true)
            setObjectPosition(mikus[i], 660, 220)
            characterZoom(mikus[i], 1.3)

            objectColorTransform('mikutransitionwhite', '0xFFFFFFFF')
            setProperty(mikus[i]..'.alpha', 0)
        end

        makeLuaSprite('quinttriangle1', 'backgrounds/quintuplets/trianglething', 0, 0)
        makeLuaSprite('quinttriangle2', 'backgrounds/quintuplets/trianglething', 1280 - getProperty('quinttriangle1.width'), 720 - getProperty('quinttriangle1.height'))
        setProperty('quinttriangle2.angle', 180)

        for i = 1,2 do
            setProperty('quinttriangle'..i..'.color', getColorFromHex("6794B7"))
            addLuaSprite('quinttriangle'..i, true)
        end

        makeAnimatedLuaSprite('quinttoplines', 'backgrounds/quintuplets/TransitionLines', -100, -74)
        addAnimationByPrefix('quinttoplines', 'in', 'AnimatedLines', 24, false)
        setProperty('quinttoplines.angle', -15)
        addLuaSprite('quinttoplines', true)

        for i = 1,2 do 
            makeAnimatedLuaSprite('quintbottomlines'..i, 'backgrounds/quintuplets/TransitionLines', 100, 584 + (96 * (i-1)))
            addAnimationByPrefix('quintbottomlines'..i, 'in', 'AnimatedLines', 24, false)
            setProperty('quintbottomlines'..i..'.angle', -15)
            setProperty('quintbottomlines'..i..'.flipY')
            addLuaSprite('quintbottomlines'..i, true) 
        end

        --setProperty('quintbottomlines2.color', getColorFromHex('FF0000'))

        for i = 1,2 do
            makeLuaSprite('quintbigline'..i, '', -100, -20)
            makeGraphic('quintbigline'..i, 1920, 60, 'FFFFFF')
            setProperty('quintbigline'..i..'.angle', -15)
            setProperty('quintbigline'..i..'.antialiasing', true)
            addLuaSprite('quintbigline'..i, true)
        end

        setObjectPosition('quintbigline2', -100, 565)

        makeAnimatedLuaSprite('toubuntext', 'backgrounds/quintuplets/TransitionTexts', -30, -20)
        addAnimationByPrefix('toubuntext', 'toubun', 'ToubunTextScaled', 0, false)
        setProperty('toubuntext.angle', -15)
        addLuaSprite('toubuntext',  true)

        makeAnimatedLuaSprite('quintessentialtext', 'backgrounds/quintuplets/TransitionTexts', 470, 560)
        addAnimationByPrefix('quintessentialtext', 'quintessential', 'QuintessentialTextScaled', 0, false)
        setProperty('quintessentialtext.angle', -15)
        addLuaSprite('quintessentialtext', true)

        makeLuaSprite('quintscreenthing', '', 0, 0)
        makeGraphic('quintscreenthing', 1920, 1080, 'FFFFFF')
        setProperty('quintscreenthing.alpha', 0)
        addLuaSprite('quintscreenthing', true)

        local quintObjects = {'quinttoplines', 'quintbottomlines1', 'quintbottomlines2', 'quintnumber', 'quinttransitionbg', 'mikutransition', 'mikutransitionwhite', 'quinttriangle1', 'quinttriangle2', 'toubuntext', 'quintessentialtext', 'quintbigline1', 'quintbigline2'}

        for i = 1,#quintObjects do
            setObjectCamera(quintObjects[i], 'hud')
            setProperty(quintObjects[i]..'.alpha', 0)
        end
    -- end
end

function transitionIn()
    setProperty('quinttoplines.alpha', 0.25)
    objectPlayAnimation('quinttoplines', 'in', true)
    doTweenAlpha('quinttoplines'..'alf', 'quinttoplines', 0.5, (stepCrochet*4)/1000, 'cubeout')

    setProperty('quinttoplines.x', getProperty('quinttoplines.x')-150)
    doTweenX('quinttoplinesx', 'quinttoplines', getProperty('quinttoplines.x')+50, (stepCrochet*2)/1000)

    for i = 1,2 do
        setProperty('quintbottomlines'..i..'.alpha', 0.25)
        objectPlayAnimation('quintbottomlines'..i, 'in', true)
        doTweenAlpha('quintbottomlines'..i..'alf', 'quintbottomlines'..i, 0.5, (stepCrochet*4)/1000, 'cubeout')
    
        setProperty('quintbottomlines'..i..'.x', getProperty('quintbottomlines'..i..'.x')+150)
        doTweenX('quintbottomlines'..i..'x', 'quintbottomlines'..i, getProperty('quintbottomlines'..i..'.x')-50, (stepCrochet*2)/1000)
    end

    runTimer('actualtransitionin', (stepCrochet*2)/1000)
end

function actuallyTransitionIn()
	local texts = {'toubuntext', 'quintessentialtext'}
    for i = 1,2 do
        local mult = 1
        if i == 2 then
            mult = -1
        end
        setProperty('quinttriangle'..i..'.alpha', 0.25)
        doTweenAlpha('quinttriangle'..i..'alf', 'quinttriangle'..i, 1, (stepCrochet*4)/1000, 'cubeout')

        setProperty('quinttriangle'..i..'.x', getProperty('quinttriangle'..i..'.x') - (100 * mult))
        doTweenX('quinttriangle'..i..'x', 'quinttriangle'..i, getProperty('quinttriangle'..i..'.x') + (100 * mult), (stepCrochet*4)/1000, 'cubeout')

        setProperty(texts[i]..'.alpha', 0.25)
        doTweenAlpha(texts[i]..'alf', texts[i], 1, (stepCrochet*4)/1000, 'cubeout')

        setProperty(texts[i]..'.x', getProperty(texts[i]..'.x') - (100 * mult))
        doTweenX(texts[i]..'x', texts[i], getProperty(texts[i]..'.x') + (100 * mult), (stepCrochet*4)/1000, 'cubeout')

        doTweenColor(texts[i]..'.color', texts[i], '0xFFA9C3D8', (stepCrochet*4)/1000, 'cubeout')
        
        setProperty('quintbigline'..i..'.alpha', 0.25)
        doTweenColor('quintbigline'..i..'.color', 'quintbigline'..i, '0xFFA9C3D8', (stepCrochet*4)/1000, 'cubeout')
        doTweenY('quintbigline'..i..'scale', 'quintbigline'..i..'.scale', 0.06, (stepCrochet*4)/1000, 'cubeout')
    end			

    doTweenX('quinttoplinesx', 'quinttoplines', -100, (stepCrochet*4)/1000, 'cubeout')

    for i = 1,2 do
        doTweenX('quintbottomlines'..i..'x', 'quintbottomlines'..i, 100, (stepCrochet*4)/1000, 'cubeout')
    end

    doTweenAlpha('quinttransitionbg', 'quinttransitionbg', 1, (stepCrochet*4)/1000)

    local mikus = {'mikutransition', 'mikutransitionwhite'}

    for i = 1, #mikus do
        setObjectPosition(mikus[i], 560, 220)
        doTweenX(mikus[i]..'x', mikus[i], 660, (stepCrochet*4)/1000, 'cubeout')
    end

    setProperty('quintnumber.alpha', 0.25)
    doTweenColor('quintnumbercolor', 'quintnumber', '0xFFC6D9E9', (stepCrochet*4)/1000, 'cubeout')
    doTweenAlpha('quintnumberalf', 'quintnumber', 1, (stepCrochet)*4/1000, 'cubeout')
    doTweenX('quintnumberx', 'quintnumber', getProperty('quintnumber.x')-100, (stepCrochet)*4/1000, 'cubeout')
    doTweenY('quintnumbery', 'quintnumber', getProperty('quintnumber.y')+20, (stepCrochet)*4/1000, 'cubeout')

    setProperty('mikutransitionwhite'..'.alpha', 0.25)
    doTweenAlpha('mikutransitionwhitealf', 'mikutransitionwhite', 0.5, (stepCrochet*2)/1000, 'quadout')
end

function transitionOut()
    --[[local allTweens = getMapKeys('modchartTweens')

    for i = 1, #allTweens do
        cancelTween(allTweens[i])
    end]]--

    alphaZeroStuff = {'quinttransitionbg', 'mikutransition', 'mikutransitionwhite', 'toubuntext', 'quintessentialtext', 'quintnumber'}
    changeObjectAlphas()

    for i = 1,2 do
        setProperty('quinttriangle'..i..'.alpha', 0.35)
        doTweenAlpha('quinttriangle'..i..'alf', 'quinttriangle'..i, 0, (stepCrochet*6)/1000, 'cubeout')
    end			

    setProperty('quintscreenthing.alpha', 0.5)
    doTweenAlpha('quint', 'quintscreenthing', 0, (stepCrochet*8)/1000, 'cubeout')
end

function onTweenCompleted(t)
	if t == 'mikutransitionwhitealf' then
		doTweenAlpha('mikutransitionwhitealf2', 'mikutransitionwhite', 0, (stepCrochet*2)/1000, 'quadout')
		doTweenAlpha('mikutransitionalf', 'mikutransition', 1, (stepCrochet*2)/1000, 'quadout')

	end

    if t == 'quintbigline1scale' then
        doTweenAlpha('quinttoplines'..'alf', 'quinttoplines', 0, (stepCrochet*2)/1000, 'quadout')

        for i = 1,2 do
              doTweenAlpha('quintbigline'..i..'alf', 'quintbigline'..i, 0, (stepCrochet*2)/1000, 'quadout')
              doTweenAlpha('quintbottomlines'..i..'alf', 'quintbottomlines'..i, 0, (stepCrochet*2)/1000, 'quadout')
        end
    end
end

function onTimerCompleted(t)
    if t == 'actualtransitionin' then
        actuallyTransitionIn()
    end
end

alphaOneStuff = {}
alphaZeroStuff = {}

function changeObjectAlphas()
	
	if #alphaOneStuff > 0 then
		for i = 1, #alphaOneStuff do
			setProperty(alphaOneStuff[i]..'.alpha', 1)
		end
	end
	
	if #alphaZeroStuff > 0 then
		for i = 1, #alphaZeroStuff do
			setProperty(alphaZeroStuff[i]..'.alpha', 0)
		end
	end
end

function setObjectPosition(obj, x, y)
	setProperty(obj..'.x', x)
	setProperty(obj..'.y', y)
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
