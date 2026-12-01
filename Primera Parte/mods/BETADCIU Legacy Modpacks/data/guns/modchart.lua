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

function start (song)
    makeLuaSprite('picoEnter', 'backgrounds/misc/picoEnter', -250, -500)
    setObjectOrder('picoEnter', getObjectOrder('gf') + 1)
    addLuaSprite('picoEnter', true)
    setProperty('picoEnter.alpha', 0)

    makeLuaCharacter('dad1', 'pico-speaker', false, false)
	setObjectOrder('dad1', getObjectOrder('picoEnter') + 1)
	setProperty('dad1.x', 410)
    setProperty('dad1.y', -10)
    setProperty('dad1.alpha', 0)

    makeAnimatedLuaSprite('picoleaves', 'backgrounds/misc/picoLeaves', 310, -110)
    scaleObject('picoleaves', 0.9, 0.9)
    addAnimationByPrefix('picoleaves', 'anim', 'PicoLeaves', 24, false)
    addLuaSprite('picoleaves', true)
    setObjectOrder('picoleaves', getObjectOrder('dad1') + 1)
    setProperty('picoleaves.alpha', 0)

    makeLuaCharacter('dadlol', 'dad', false, false)
    setProperty('dadlol.alpha', 0)

    makeAnimatedLuaSprite('dadzip', 'backgrounds/misc/dadzip', -20, 70)
    addAnimationByPrefix('dadzip', 'zip', 'Zip', 12, false)
    addLuaSprite('dadzip', true)
    setProperty('dadzip.alpha', 0)

    --removeCurrentTrackedAsset('backgrounds/misc/tankmendespawn')
    --doFunction('uncacheImage', 'backgrounds/misc/tankmendespawn')

    makeAnimatedLuaSprite('oofgf', 'characters/gf_dead', 600, 250)
    addAnimationByPrefix('oofgf', 'fall', 'GF Fucking Dies', 24, false)
    addAnimationByIndices('oofgf', 'danceLeft', 'GF Dead Bop', '30,0,1,2,3,4,5,6,7,8,9,10,11,12,13,14', 24)
    addAnimationByIndices('oofgf', 'danceRight', 'GF Dead Bop', '15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29', 24)
    addLuaSprite('oofgf', true)
    setObjectOrder('oofgf', getObjectOrder('dad1') + 1)
    setProperty('oofgf.alpha', 0)

    makeAnimatedLuaSprite('steve', 'backgrounds/misc/stevedead', -450, -270)
    addAnimationByPrefix('steve', 'anim', 'PICO ARRIVES PART 1', 24, false)
    addLuaSprite('steve', true)
    setObjectOrder('steve', getObjectOrder('gf') - 1)

    makeAnimatedLuaSprite('steve2', 'backgrounds/misc/stevedead2', -420, 360)
    addAnimationByPrefix('steve2', 'anim', 'PICO ARRIVES PART 1', 24, false)
    addLuaSprite('steve2', true)
    setObjectOrder('steve2', getObjectOrder('gf') - 1)

    makeAnimatedLuaSprite('john', 'backgrounds/misc/johndead', 650, 20)
    addAnimationByPrefix('john', 'anim', 'PICO ARRIVES PART 1', 24, false)
    addLuaSprite('john', true)
    setObjectOrder('john', getObjectOrder('gf') - 1)

    --cuz I don't wanna load gf's spritesheet
    makeLuaCharacter('justgf', 'gf-nospeaker-advanced', false)
    setProperty('justgf.x', 500)
    setProperty('justgf.y', 130)
    setObjectOrder('justgf', getObjectOrder('gf') + 1)
    setProperty('justgf.alpha', 0)
   
    setProperty('steve.alpha', 0)
    setProperty('steve2.alpha', 0)
    setProperty('john.alpha', 0)

  
    addLuaScript('characters/tricky')
    setPropertyFromGroup('luaDebugGroup', 0, 'visible', false)
end

local defaultHudX = 0
local defaultHudY = 0

local defaultWindowX = 0
local defaultWindowY = 0

local lastStep = 0


oofgfdancing = false
danced = false
animFinished = false

function update (elapsed)
    local currentBeat = (songPos / 1000)*(bpm/60)

    if getProperty('steve.animation.curAnim.finished') == true and animFinished == false and getProperty('steve.alpha') == 1 then
        animFinished = true
        setProperty('steve.alpha', 0)
        setProperty('steve2.alpha', 1)
        objectPlayAnimation('steve2', 'anim', true)
    end

    if getProperty('dadzip.animation.curAnim.finished') == true and dadAnimFinished == false and getProperty('dadzip.alpha') == 1 then
        dadAnimFinished = true
        setProperty('dadzip.alpha', 0)
        setProperty('dadlol.alpha', 1)
        playActorAnimation('dadlol', 'idle', true)
    end

end

dadAnimFinished = false

function onBeatHit (beat)

    if oofgfdancing == true then
        if danced == true then
            objectPlayAnimation('oofgf', 'danceRight', true)
            danced = false
        elseif danced == false then
            objectPlayAnimation('oofgf', 'danceLeft', true)
            danced = true
        end
    end
end

function onEvent(n,v1,v2)
    if n == 'Change Character' then
        if v2 == '2vplus-senpai-angry' then
            setProperty('dad1.alpha', 1)
            setProperty('dad.alpha', 0)
    
            runTimer('despawnJohn', 0.02) 
            runTimer('despawnSteve', 0.04 + (stepCrochet*4)/1000)
        end

        if v2 == 'garcello' then
            setProperty('dadlol.alpha', 0)
        end

        if v2 == 'sarvente' then
            setProperty('dad1.alpha', 0)
            doTweenZoom('cam', 'camGame', 1.1, 10, 'linear')
            setProperty('defaultCamZoom', 1.1)
            doTweenX('oofgfX', 'oofgf', 250, 20, 'linear')
            doTweenY('oofgfY', 'oofgf', -150, 20, 'linear')
            setProperty('oofgf.alpha', 1)
        end

        if v2 == 'ruv' then
            setProperty('defaultCamZoom', 0.9)
            cancelTween('oofgfX')
            cancelTween('oofgfY')
            setProperty('oofgf.alpha', 0)

            setProperty('gfs-hair.alpha', 1)
        end
    end
end

function onSectionHit()
    if curSection == 24 then
        changeGFAuto('nogf')
        setProperty('picoEnter.alpha', 0)
        changeDadAuto('pico-breakdance')
      
        setProperty('dad.x', 222)
        setProperty('dad.y', -55)
        setProperty('oofgf.alpha', 1)
        objectPlayAnimation('oofgf', 'fall', true)

        setProperty('steve.alpha', 1)
        setProperty('john.alpha', 1)
        objectPlayAnimation('steve', 'anim', true)
        objectPlayAnimation('john', 'anim', true)

        characterZoom('dad', 0.9)
    end

    if curSection == 25 then
        setProperty('oofgf.x', 627)
        setProperty('oofgf.y', 575)
        oofgfdancing = true
        objectPlayAnimation('oofgf', 'danceRight', true)
    end
end

function onStepHit (step)

    if curStep == 383 then
        runTimer('pTween1', 0.000001)
    end

    if curStep == 384 or curStep == 396 or curStep == 404 or curStep == 410 then
        setProperty('dadlol.alpha', 0)
        setProperty('dadzip.alpha', 1)
        objectPlayAnimation('dadzip', 'zip', true)
        dadAnimFinished = false
    end

    if curStep == 223 * 4 then
        picoJump()
    end
end

singAnims = {'singLEFT', 'singDOWN', 'singUP', 'singRIGHT'}

function opponentNoteHit(i, note, noteType, isSustain, dType)
    if dType == 1 then
        playActorAnimation('dad1', singAnims[note+1], true, false)
        setProperty('dad1.holdTimer', 0)
    end
end

function goodNoteHit(i, note, noteType, isSustain, dType)
    if getProperty('boyfriend.altAnim') == '-alt' and getProperty('boyfriend.curCharacter') == 'bf-sky' and getProperty('iconP1.animation.name') ~= 'sky-annoyed' then
        changeIcon('iconP1', 'sky-annoyed')
    end
end

function picoJump()
    setProperty('dad1.alpha', 0)
    setProperty('picoleaves.alpha', 1)
    objectPlayAnimation('picoleaves', 'anim', true)
    doTweenScaleX('picoX', 'picoleaves', 0.8, 0.4, 'expoinout')
    doTweenScaleY('picoY', 'picoleaves', 0.8, 0.4, 'expoinout')
    doTweenY('pico', 'picoleaves', -300, 0.4, 'expoinout')
end

function onTweenCompleted(tag)
    if tag == 'pico' then
        setObjectOrder('picoleaves', getObjectOrder('gf') - 10)
        doTweenY('pico2', 'picoleaves', 500, 0.7, 'quadinout')
    end
end

johnLoops = 20
steveLoops = 20
function onTimerCompleted(tag, loops, loopsleft)
    if tag == 'pTween1' then
        setProperty('picoEnter.alpha', 1)
        setProperty('picoEnter.x', 0)
        setProperty('picoEnter.y', -250)
        runTimer('pTween2', 0.024)
    end

    if tag == 'despawnSteve' then
        if getProperty('steve2.alpha') == 1 then
            setProperty('steve2.alpha', 0)
        else
            setProperty('steve2.alpha', 1)
        end

        if steveLoops > 0 then
            steveLoops = steveLoops - 1
            runTimer('despawnSteve', getRandomFloat(0.01, 0.05))
        end

        if steveLoops == 0 then
            setProperty('steve2.alpha', 0)
        end
    end

    if tag == 'despawnJohn' then
        if getProperty('john.alpha') == 1 then
            setProperty('john.alpha', 0)
        else
            setProperty('john.alpha', 1)
        end

        if johnLoops > 0 then
            johnLoops = johnLoops - 1
            runTimer('despawnJohn', getRandomFloat(0.01, 0.05))
        end

        if johnLoops == 0 then
            setProperty('steve2.alpha', 0)
        end
    end

    if tag == 'pTween1' then
        setProperty('picoEnter.alpha', 1)
        setProperty('picoEnter.x', 0)
        setProperty('picoEnter.y', -250)
        runTimer('pTween2', 0.024)
    end

    if tag == 'pTween2' then
        setProperty('picoEnter.x', 150)
        setProperty('picoEnter.y', -100)
        runTimer('pTween3', 0.024)
    end

    if tag == 'pTween3' then
        setProperty('picoEnter.x', 250)
        setProperty('picoEnter.y', 0)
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

-- Parche 23: dad1 (pico-speaker) es un personaje Lua; el motor no lo regresa a idle solo
do
  local picoT, picoSinging = 0, false
  picoBusy = false
  local oD, oU = opponentNoteHit, update
  opponentNoteHit = function(i, note, nt, sus, dType, ...)
    if oD then oD(i, note, nt, sus, dType, ...) end
    if dType == 1 then picoT = 0 picoSinging = true picoBusy = true end
  end
  update = function(elapsed, ...)
    if oU then oU(elapsed, ...) end
    if picoSinging then
      picoT = picoT + (elapsed or 0)
      if picoT >= 0.35 then
        picoSinging = false picoBusy = false
        playActorAnimation('dad1', 'idle', true, false)
      end
    end
  end
end

-- Parche 24: Pico (dad1) hace su baile idle en cada beat cuando no canta
do
  local oB = onBeatHit
  onBeatHit = function(...)
    if oB then oB(...) end
    if not picoBusy and getProperty('dad1.alpha') > 0.5 then
      local a = getProperty('dad1.animation.curAnim.name')
      if a == nil or a == 'idle' or string.sub(a, 1, 4) ~= 'sing' then
        playActorAnimation('dad1', 'idle', true, false)
      end
    end
  end
end

-- Parche 27: cuando canta Ruv (sea oponente o jugador) la camara tiembla y GF se asusta
do
  local scareT, scared = 0, false
  local prevJ, prevG = 0, 1
  local oD, oG, oU, oC = opponentNoteHit, goodNoteHit, update, onCreatePost
  local function nm(o) return string.lower(tostring(getProperty(o .. '.curCharacter') or '')) .. '|' .. string.lower(tostring(getProperty(o .. '.imageFile') or '')) end
  local function endScare()
    scared = false
    setProperty('gfscare.alpha', 0)
    setProperty('justgf.alpha', prevJ)
    setProperty('gf.alpha', prevG)
    setProperty('justgf.specialAnim', false)
    setProperty('justgf.skipDance', false)
  end
  local function ruvSang()
    local ic0 = string.lower(tostring(getProperty('iconP1.animation.curAnim.name') or getProperty('iconP1.animation.name') or ''))
    local bn0 = string.lower(tostring(getProperty('boyfriend.curCharacter') or ''))
    if string.find(ic0, 'sky', 1, true) or string.find(bn0, 'sky', 1, true) then return end
    cameraShake('game', 0.006, 0.12)
    cameraShake('hud', 0.002, 0.12)
    if not scared then
      scared = true
      prevJ = getProperty('justgf.alpha') or 0
      prevG = getProperty('gf.alpha') or 1
      setProperty('justgf.alpha', 0)
      setProperty('gf.alpha', 0)
      setProperty('gfscare.x', (getProperty('gf.x') or 0) + 98)
      setProperty('gfscare.y', (getProperty('gf.y') or 0) - 38)
      setProperty('gfscare.alpha', 1)
      setProperty('gfscare.specialAnim', true)
      setProperty('gfscare.skipDance', true)
      playActorAnimation('gfscare', 'scared', true, false)
      playAnim('gfscare', 'scared', true)
    end
    scareT = 0
  end
  onCreatePost = function(...)
    if oC then oC(...) end
    makeLuaCharacter('gfscare', 'gf', false)
    setObjectOrder('gfscare', getObjectOrder('justgf') + 1)
    setProperty('gfscare.alpha', 0)
  end
  opponentNoteHit = function(i, note, nt, sus, dType, ...)
    if oD then oD(i, note, nt, sus, dType, ...) end
    local dn = nm('dad')
    if dType ~= 1 and string.find(dn, 'ruv', 1, true) then ruvSang() end
  end
  goodNoteHit = function(i, note, nt, sus, dType, ...)
    if oG then oG(i, note, nt, sus, dType, ...) end
    local bn = string.lower(tostring(getProperty('boyfriend.curCharacter') or ''))
    local ic = string.lower(tostring(getProperty('iconP1.animation.curAnim.name') or getProperty('iconP1.animation.name') or ''))
    if (ic == '' or string.find(ic, 'ruv', 1, true)) and dType ~= 1 and string.find(bn, 'ruv', 1, true) and not string.find(bn, 'sky', 1, true) and (getProperty('boyfriend.alpha') or 1) > 0.5 and getProperty('boyfriend.visible') ~= false then ruvSang() end
    if scared and not (string.find(bn, 'ruv', 1, true) and (ic == '' or string.find(ic, 'ruv', 1, true))) then endScare() end
  end
  update = function(elapsed, ...)
    if oU then oU(elapsed, ...) end
    if scared then
      local ic = string.lower(tostring(getProperty('iconP1.animation.curAnim.name') or getProperty('iconP1.animation.name') or ''))
      local bn = string.lower(tostring(getProperty('boyfriend.curCharacter') or ''))
      if string.find(ic, 'sky', 1, true) or string.find(bn, 'sky', 1, true) then endScare() return end
      scareT = scareT + (elapsed or 0)
      if scareT >= 0.35 then endScare() end
    end
  end
end
