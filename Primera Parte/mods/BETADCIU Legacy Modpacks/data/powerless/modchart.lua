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


function start(song) 
	setProperty('Stage.dadXOffset', 870)
	setProperty('Stage.dadYOffset', 0)
	setProperty('ratingsAlpha', 0)

	setProperty('stopCountdown', true)
	characterPlayAnim('boyfriend', 'deathLoop', true)
	runTimer('intro2', 0.5)

	updateHealthbar(getProperty('boyfriend.iconColor'), '')

	setPropertyFromClass('flixel.FlxG', 'camera.zoom', 1)
	setProperty('defaultCamZoom', 1)

	setProperty('scoreTxt.alpha', 0)

	for i = 1, #stuff do
		setProperty(stuff[i]..'.alpha', 0)
	end

	setProperty('Stage.altSuffix', '-whisper')

	for i = 0,3 do
		setPropertyFromGroup('Stage.introAssets', i, i, 'notes/noStrums')
	end
	
end

stuff = {'iconP1', 'healthBar', 'healthBarBG', 'sonic', 'fleet'}

function onStartCountdown()	
	for i = 0,3 do
		setPropertyFromGroup('strumLineNotes', i, 'x', getPropertyFromGroup('strumLineNotes', i+4, 'x') + 640)

		setPropertyFromGroup('strumLineNotes', i+4, 'x', getPropertyFromGroup('strumLineNotes', i+4, 'x') - 320)
	end

	for i = 1, 3 do
		doTweenAlpha(stuff[i], stuff[i], 1, crochet/1000 * 4, 'cubeinout')
	end
end

function onStepHit()

	if curStep == 1 then
		setProperty('fleet.alpha', 1)
	end

	for i = 1, #onSteps do
		if curStep == onSteps[i] - 16 then
			doTweenAlpha('fx', 'fx', 0.8, (stepCrochet * 12)/1000, 'linear')
		
		end

		if curStep == onSteps[i] - 4 then
			daLoops = 0
			runTimer('openStatic', 0.00001)
		end

		if curStep == onSteps[i] then
			fleetON(false)
		end
	end

	for i = 1, #offSteps do
		if curStep == offSteps[i] - 16 then
			doTweenAlpha('fx', 'fx', 0.8, (stepCrochet * 12)/1000, 'linear')
		
		end

		if curStep == offSteps[i] - 4 then
			daLoops = 0
			runTimer('openStatic', 0.00001)
		end

		if curStep == offSteps[i] then
			fleetOFF(false)
		end
	end

	if curStep == 596 or curStep == 728 then
		fleetON(false)
	end

	if curStep == 600 or curStep == 724 then
		fleetOFF(false)
	end

	if curStep == 960 - 16 then
		doTweenAlpha('fx', 'fx', 0.8, (stepCrochet * 12)/1000, 'linear')
	
	end

	if curStep == 960 - 4 then
		daLoops = 0
		runTimer('openStatic', 0.00001)
	end


	if curStep == 960 then
		fleetON(true)
	end

	if curStep == 992 or curStep == 1280 then
		for i = 0,3 do
            noteTweenX(i, i, getPropertyFromGroup('strumLineNotes', i, 'x') - 640, 2, 'cubeinout')
            noteTweenX(i+4, i+4, getPropertyFromGroup('strumLineNotes', i+4, 'x') - 320, 2, 'cubeinout')
        end
	end

	if curStep == 1024 - 16 then
		doTweenAlpha('fx', 'fx', 0.8, (stepCrochet * 12)/1000, 'linear')
	
	end

	if curStep == 1024 - 4 then
		daLoops = 0
		runTimer('openStatic', 0.00001)
	end


	if curStep == 1024 then
		fleetOFF(true)
	end

	if curStep == 1088 then
		for i = 0,3 do
			setPropertyFromGroup('strumLineNotes', i, 'x', getPropertyFromGroup('strumLineNotes', i, 'x') + 640)
	
			setPropertyFromGroup('strumLineNotes', i+4, 'x', getPropertyFromGroup('strumLineNotes', i+4, 'x') + 320)
		end
	end

	if curStep == 1280 then
		changeDadAuto('fleetway-phantasm')
		setProperty('dad.alpha', 0)
		setProperty('iconP2.alpha', 0)
		doTweenAlpha('dad', 'dad', 0.5, (stepCrochet * 4)/1000, 'linear')
		doTweenAlpha('iconP2', 'iconP2', 1, (stepCrochet * 4)/1000, 'linear')
	end
end

onSteps = {128, 512, 704, 1088}
offSteps = {384, 576, 832, 1216} 
staticStep = 0

function fleetON(ghost)
	cancelTween('fx')
	setProperty('fx.visible', true)
	setProperty('fx.alpha', 0.8)
	setProperty('sonic.alpha', 0)
	doTweenAlpha('fleetON', 'fx', 0, 1, 'linear')
	playSound('stat', 0.1)
	changeBFAuto('fleetway-phantasm')
	updateHealthbar(getProperty('boyfriend.iconColor'), '')
	setProperty('iconP2.alpha', 1)
	setProperty('iconP1.alpha', 0)
	setProperty('dad.alpha', 0)
	
	if ghost == true then
		changeDadAuto('sonic-phantasm')
		setProperty('dad.alpha', 0.5)
		changeBFIcon('sonic-phantasm')
		changeDadIcon('fleetway-phantasm')
		
		setProperty('iconP2.alpha', 1)
		setProperty('iconP1.alpha', 1)
		updateHealthbar(getProperty('boyfriend.iconColor'), getProperty('dad.iconColor'))
	end
end

function fleetOFF(ghost)
	cancelTween('fx')
	setProperty('fx.visible', true)
	setProperty('fx.alpha', 0.8)
	setProperty('sonic.alpha', 1)
	doTweenAlpha('fleetON', 'fx', 0, 1, 'linear')
	playSound('stat', 0.1)
    changeBFAuto('sonic-phantasm')
	updateHealthbar(getProperty('boyfriend.iconColor'), '')
	setProperty('iconP2.alpha', 0)
	setProperty('iconP1.alpha', 1)
	setProperty('dad.alpha', 0)

	if ghost == true then
		changeDadAuto('fleetway-phantasm')
		setProperty('dad.alpha', 0.5)
		setProperty('iconP2.alpha', 1)
	end
end

daLoops = 0

function onTimerCompleted(tag, loops, loopsleft)
	
	if tag == 'intro2' then
		characterPlayAnim('boyfriend', 'introR', true)
		runTimer('lag', 0.3)
		runTimer('start', 1)
		doTweenAlpha('sonic', 'sonic', 1, crochet/1000 * 4, 'cubeinout')
	end

	if tag == 'lag' then
		playSound('sonicIntroR', 1)

	end

	if tag == 'start' then
		setProperty('stopCountdown', false)
		startCountdown('boo')
	end

	if tag == 'openStatic' then
		daLoops = daLoops + 1
		
		if getProperty('fx.visible') == true then
			setProperty('fx.visible', false)
		else
			setProperty('fx.visible', true)
		end
		
		if daLoops <= 2 then
			runTimer('openStatic', (stepCrochet * 1)/1000)
		elseif daLoops >= 3 and daLoops <= 7 then
			runTimer('openStatic', (stepCrochet * 0.5)/1000)
		end
	end
	
end

function goodNoteHit(i, note, noteType, isSustain, dType)
	if getProperty('boyfriend.curCharacter') == 'fleetway-phantasm' and getProperty('health') >= 0.1 and isSustain == false then
		if getPropertyFromGroup('notes', i, 'rating') == 'good' then
			setProperty('health', getProperty('health') - 0.02)
		end

		if getPropertyFromGroup('notes', i, 'rating') == 'sick' then
			setProperty('health', getProperty('health') - 0.0475)
		end

		setProperty('health', getProperty('health') - 0.02)
	end
end

function opponentNoteHit(i, note, noteType, isSustain, dType)
	if getProperty('health') >= 0.1 and isSustain == false and getProperty('dad.curCharacter') == 'fleetway-phantasm' then
		setProperty('health', getProperty('health') - 0.02)
	end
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
