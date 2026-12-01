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
	precacheImage('blinds');

	makeAnimatedLuaSprite('tordPress', 'backgrounds/eddsworld/tordPress', 0, 0)
	addAnimationByPrefix('tordPress', 'press', 'TordIdlePress', 24, false)
	addLuaSprite('tordPress', true)
	setProperty('tordPress.x', getProperty('dad.x') - 10)
	setProperty('tordPress.y', getProperty('dad.y'))
	setProperty('tordPress.visible', false)

	makeAnimatedLuaSprite('eddWTF', 'backgrounds/eddsworld/eddWTF', 0, 0)
	addAnimationByPrefix('eddWTF', 'wtf', 'EddWTF', 24, false)
	setProperty('eddWTF.flipX', true)
	setProperty('eddWTF.antialiasing', true)
	addLuaSprite('eddWTF', true)
	setProperty('eddWTF.x', getProperty('boyfriend.x') + 5)
	setProperty('eddWTF.y', getProperty('boyfriend.y') - 8)
	setProperty('eddWTF.visible', false)

	makeLuaSprite('flash', '', 0, 900);
	makeGraphic('flash',10,10,'0xFF000000')
	setProperty('flash.scale.x', 300)
	setProperty('flash.scale.y', 300)
	setObjectCamera('flash', 'hud')
	setObjectOrder('flash', getObjectOrder('scoreTxt') + 1)
	addLuaSprite('flash', false);
	setProperty('flash.alpha', 0)
end

function onStartCountdown()
	setPropertyFromClass('Conductor', 'songPosition', -480)
end

xx = 600;
yy = 450;
xx2 = 900;
yy2 = 450;
ofs = 30;
mustHit = true
stopFollow = false
cameraShake = true

function onUpdate(elapsed)
	if (getProperty('dad.animation.name') == 'idle' or getProperty('dad.animation.name') == 'danceRight') and mustHit == false and stopFollow == false then
        setCamFollow(xx, yy)
    end

    if (getProperty('boyfriend.animation.name') == 'idle' or getProperty('boyfriend.animation.name') == 'danceRight') and mustHit == true and stopFollow == false then
        setCamFollow(xx2, yy2)
    end

	if (getProperty('dad.animation.name') == 'singDOWN-alt' and getProperty('dad.animation.curAnim.finished') == true) then
        playDadSing = true
    end

	if getPropertyFromClass('flixel.FlxG', 'keys.justPressed.Z') then
        doFunction('doTimeTravel', false, '67000')
    end

	if cameraShake == true then
		shakeCam(0.005, 0.01)
	end

	if curStep >= 160 and getProperty('matt.x') > 0 then
		setProperty('matt.alpha', 1);
		objectPlayAnimation('matt', 'idle', true)
		setProperty('matt.x', -80);	
	end

	if movinTordbot == true then
		setCamFollow(getActorXMidpoint('tordbot', true) + 50, getActorYMidpoint('tordbot', true) - 200)
	end
end

weDidThis = false

function onSectionHit()
	if curSection == 39 then
		setProperty('iconP2.alpha', 1)
		cancelTween('FunnyZoomin')
		setProperty('tordBG.alpha', 1);
		setProperty('camGame.zoom', 1.5)
		setProperty('defaultCamZoom', 1.3)
		changeDadAuto('tord-in-bot')
		setProperty('dad.x', 100); -- tord as gf
		setProperty('dad.y', -1000); -- tord as gf
	end
end

function onStepHit()

	if curStep == 14 then
		setProperty('dad.stopIdle', true)
	end

	if (curStep == 4 or curStep == 8 or curStep == 12 or curStep == 16) and weDidThis == false then
		if curStep == 16 then
			weDidThis = true
		end
		addCamZoom(0.2)
		addHudZoom(0.6)
	end

	if curStep >= 18 and getProperty('dad.stopIdle') == true then
		setProperty('dad.stopIdle', false)
	end

	if curStep == 144 then
		objectPlayAnimation('doorOpen', 'open', true)
		setProperty('doorOpen.alpha', 1);
		runTimer('doorGoesInvis', 1, 1)
		setProperty('matt.alpha', 1);
		doTweenX('MattTweenX', 'matt', 10, 2);
	end

	if curStep == 544 then
		setProperty('dad.visible', false)
		setProperty('tordPress.visible', true)
		objectPlayAnimation('tordPress', 'press', true)
	end

	if curStep == 548 then
		setProperty('flash.alpha', 1)
	end

	if curStep == 552 then
		setProperty('flash.alpha', 0)
		setProperty('tordPress.visible', false)
		setProperty('boyfriend.visible', false)
		setProperty('eddWTF.visible', true)
		objectPlayAnimation('eddWTF', 'wtf', true)
		playSound('quack', 0.7)
		setProperty('iconP2.alpha', 0)
	end

	if curStep == 560 then
		doTweenAlpha('hudFunne', 'camHUD', 0, 1, 'linear')
		setObjectOrder('matt', getObjectOrder('fence') + 1)
		objectPlayAnimation('matt', 'reactionTord', true);
		setProperty('matt.x', -30)
		setProperty('matt.y',255)
		stopFollow = true

		setProperty('boyfriend.visible', true)
		setProperty('eddWTF.visible', false)
		doTweenY('TordbotTweenY', 'tordbot', -615, 5.1);
		movinTordbot = true

		changeBFAuto('edd-c-extras')
		playActorAnimation('boyfriend', 'shaking', true)
		setProperty('boyfriend.stopIdle', true)
		setProperty('vocals.volume', 1)
		cameraShake = true
	end

	if curStep == 572 then -- tom comnin
		setProperty('tom.alpha', 1);
		playActorAnimation('boyfriend', 'turntotord', true)
		objectPlayAnimation('tom', 'walk', true);
	end

	if curStep == 616 then
		setCamFollow(getActorXMidpoint('tordbot', true) + 50, getActorYMidpoint('tordbot', true) - 300)
		doTweenZoom('FunnyZoomin', 'camGame', 3, 0.7, 'cubeinout');
		setProperty('defaultCamZoom', 3);
	end

	if curStep == 620 then -- inside tordbot intro
		doTweenAlpha('hudFunne', 'camHUD', 1, 1, 'linear')
		setProperty('iconP2.alpha', 1)
		cancelTween('FunnyZoomin')
		setProperty('cock.alpha', 1);
		doTweenAlpha('cockTweenalfa', 'cock', 0, 0.7);
		setProperty('tordBG.alpha', 1);
		setProperty('camGame.zoom', 1.5)
		setProperty('defaultCamZoom', 1.3)
		changeDadAuto('tord-in-bot')
		setProperty('dad.x', 100); -- tord as gf
		setProperty('dad.y', -1000); -- tord as gf
	end

	if curStep == 1264 then
		snapCam(xx,yy)
	end

	if curStep == 624 then
		ofs = 5
		xx = 830;
		yy = -550;
		setCamFollow(xx, yy)

		changeBFAuto('slide-edd')
		setProperty('boyfriend.x', 1125);
		setProperty('boyfriend.y', -360);
	end

	if curStep == 632 then
		stopFollow = false
	end

	for i = 1, #sixBeepSteps do 
		if curStep == sixBeepSteps[i] or curStep == sixBeepSteps[i] + 4 or curStep == sixBeepSteps[i] + 8 or curStep == sixBeepSteps[i] + 10 or curStep == sixBeepSteps[i] + 12 or curStep == sixBeepSteps[i] + 14 then
			playSound('tordRocketBeep', 1)
		end
	end

	if curStep == 1120 or curStep == 1124 or curStep == 1126 then
		playSound('tordRocketBeep', 1)
	end
end

sixBeepSteps = {736, 736+128, 1248}
fourBeepSteps = {1120}

movinTordbot = false

function onBeatHit()
	if curBeat % 2 == 0 and curStep > 160 and curStep < 560 then
		objectPlayAnimation('matt', 'idle', true);
	end
end

function playerOneTurn()
    mustHit = true
end

function playerTwoTurn()
    mustHit = false
end

function dadNoteHit(note, isSustain, noteType)
	if mustHit == false and stopFollow == false then
        if note == 0 then
            setCamFollow(xx-ofs, yy)
        elseif note == 1 then
            setCamFollow(xx, yy+ofs)
        elseif note == 2 then
            setCamFollow(xx, yy-ofs)
        elseif note == 3 then
            setCamFollow(xx+ofs, yy)
        else
            setCamFollow(xx, yy)
        end
    end

end

function bfNoteHit(note, isSustain, noteType)
	if mustHit == true and stopFollow == false then
        if note == 0 then
            setCamFollow(xx2-ofs, yy2)
        elseif note == 1 then
            setCamFollow(xx2, yy2+ofs)
        elseif note == 2 then
            setCamFollow(xx2, yy2-ofs)
        elseif note == 3 then
            setCamFollow(xx2+ofs, yy2)
        else
            setCamFollow(xx2, yy2)
        end
    end

	if getProperty('boyfriend.curCharacter') == 'slide-edd' then

		runTimer('BfTweenX', 0.2)

		if getProperty('boyfriend.x') == 1125 then
			doTweenX('BfTweenX', 'boyfriend', 925, 0.2, 'cubeIn');
			doTweenY('BfTweenY', 'boyfriend', -560, 0.2, 'cubeIn');
			entering = true
		elseif entering == false then
			doTweenX('BfTweenX', 'boyfriend', 925, 0.1, 'cubeIn');
			doTweenY('BfTweenY', 'boyfriend', -560, 0.1, 'cubeIn');
		end

	end
end

entering = false

function onTimerCompleted(tag)
	if tag == 'doorGoesInvis' then
		setProperty('doorOpen.alpha', 0);
	end

	if tag == 'BfTweenX' then
		runTimer('slideBf', 0.2, 1)
	end

	if tag == 'slideBf' then

		if curStep < 1264 then
			doTweenX('BfTweenX', 'boyfriend', 1125, 1, 'cubeIn');
			doTweenY('BfTweenY', 'boyfriend', -360, 1, 'cubeIn');
			entering = false
		end
	end
end

function onTweenCompleted(tag)

	if tag == 'MattTweenX' then
		objectPlayAnimation('matt', 'idle', true)
		setProperty('matt.x', -80); -- offset
	end

	if tag == 'TordbotTweenY' then
		movinTordbot = false
		cameraShake = false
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
