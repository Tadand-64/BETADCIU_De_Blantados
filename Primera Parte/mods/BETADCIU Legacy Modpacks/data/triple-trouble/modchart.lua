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
    setProperty('Stage.gfXOffset', -300)
    doSonicIntro('TripleTrouble')
    
    for i = 1, #chars do
        makeP3Jump(chars[i])
    end

    makeAnimatedLuaSprite('balling', 'backgrounds/sonic/exe/daStat', 0, 0)
    addAnimationByPrefix('balling', 'static', 'staticFLASH', 24, false)
    setGraphicSize('balling', getPropertyFromClass('flixel.FlxG', 'width'),  getPropertyFromClass('flixel.FlxG', 'height'))
    screenCenter('balling')
    setObjectCamera('balling', 'camOther')
    setProperty('balling.alpha', 0)
    addLuaSprite('balling', true)

    snapCam(xx, yy - 50)
    setCamFollow(xx, yy)
    setProperty('cameraSpeed', 3)

    xx =  getActorXMidpoint('dad') + getPropertyFromGroup('dad.cameraPosition', 0, 0) + 150
    yy = getActorYMidpoint('dad') + getPropertyFromGroup('dad.cameraPosition', 1, 1) - 100
    xx2 = getActorXMidpoint('boyfriend') +  getPropertyFromGroup('boyfriend.cameraPosition', 0, 0) - 100
    yy2 = getActorYMidpoint('boyfriend') + getPropertyFromGroup('boyfriend.cameraPosition', 1, 1) - 100
end

local defaultHudX = 0
local defaultHudY = 0

local defaultWindowX = 0
local defaultWindowY = 0

local lastStep = 0

local dadX = 0
local dadY = 0
local boyfriendX = 0
local boyfriendY = 0

xx = 120
yy = 420
xx2 = 570
yy2 = 420
ofs = 15
stopFollow = false

function onUpdate (elapsed)
    if getProperty('P3Static.animation.curAnim.finished') == true then
        setProperty('P3Static.alpha', 0) 
    end

    if getProperty('balling.animation.curAnim.finished') == true then
        setProperty('balling.alpha', 0) 
    end

    if (getProperty('dad.animation.name') == 'idle' or getProperty('dad.animation.name') == 'danceRight') and mustHitSection == false and stopFollow == false then
        setCamFollow(xx, yy)
    end

    if (getProperty('boyfriend.animation.name') == 'idle' or getProperty('boyfriend.animation.name') == 'danceRight') and mustHitSection == true and stopFollow == false then
        setCamFollow(xx2, yy2)
    end
end

chars = {'sunky', 'majin', 'lord-x'}

function doP3Static()
    setProperty('P3Static.alpha', 0.5)
    objectPlayAnimation('P3Static', 'P3Static', true)
end

function doP3Jump(character)
	triggerEvent('Screen Shake', '0.0025, 0.50');
    setProperty(character..'Jump.alpha', 1)
    playSound('P3Jumps/'..character..'ScreamLOL', 0.1)
    runTimer(character..'Jump', 0.2)

    setProperty('balling.alpha', getRandomFloat(0.1, 0.5))
    objectPlayAnimation('balling', 'static', true)
    playSound('staticBUZZ')
end

function makeP3Jump(character)
    makeLuaSprite(character..'Jump', 'backgrounds/sonic/exe/JUMPSCARES/'..character)
    setGraphicSize(character..'Jump', getPropertyFromClass('flixel.FlxG', 'width'),  getPropertyFromClass('flixel.FlxG', 'height'))
    setObjectCamera(character..'Jump', 'other')
    setProperty(character..'Jump.alpha', 0)
    addLuaSprite(character..'Jump', true)
end

ogStrumXPos = {}

function onSongStart()
    for i = 0,9 do
        table.insert(ogStrumXPos, getProperty('strumLineNotes', i, 'x'))
    end
end

function stepHit (step)

    if curStep == 1 or curStep == 1024 or curStep == 1088 or curStep == 1216 or curStep == 1280 or curStep == 2305 or curStep == 2810 or curStep == 3199 or curStep == 4096 or curStep == 3456 then
        doP3Static()
    end

    if curStep == 1040 or curStep == 4111 then
        xx = 320
        yy = 320
    end

    if curStep == 1296 then
        xx = 1420
        xx2 = 970
    end
    
    if curStep == 1040 or curStep == 2320  or curStep == 4111 then
        setProperty('p3staticbg.visible', true)
    end

    if curStep == 1296 or curStep == 2823 then
        setProperty('p3staticbg.visible', false)
    end

    if curStep == 1296 then
        setProperty('Stage.gfXOffset', 350)
    end

    if curStep == 2320 then
        setProperty('Stage.gfXOffset', 250)
    end

    if curStep == 2823 then
        setProperty('Stage.gfXOffset', -250)
    end

    if curStep == 1 then
        doTweenZoom('camGame', 'camGame', 1, 2, "cubeout")
        setProperty('defaultCamZoom', 1)
    end

    if curStep == 1296 then
        for i = 0,4 do
            noteTweenX(i..'twen', i, getPropertyFromGroup('strumLineNotes', i, 'x') + 650, 0.1, 'quartout')
            noteTweenX(i..'twen2', i+5, getPropertyFromGroup('strumLineNotes', i+5, 'x') - 570, 0.1, 'quartout')
        end
    end

    if curStep == 2823 then
        for i = 0,9 do
            setProperty('strumLineNotes', i, 'x', ogStrumXPos[i+1])
        end
    end

    if curStep == 144 then
        doP3Jump('sunky')
    end

    if curStep == 1040 or curStep == 4111  then
        setProperty('defaultCamZoom', 0.9)
        changeDadCharacter('beast-sonic', -180, 5.25)
        changeBoyfriendCharacter('bf-sonic', 566, 435)

        xx =  getActorXMidpoint('dad', true) + getPropertyFromGroup('dad.cameraPosition', 0, 0) + 200
        yy = getActorYMidpoint('dad', true) + getPropertyFromGroup('dad.cameraPosition', 1, 1) - 150
        xx2 = getActorXMidpoint('boyfriend', true) +  getPropertyFromGroup('boyfriend.cameraPosition', 0, 0) - 200
        yy2 = getActorYMidpoint('boyfriend') + getPropertyFromGroup('boyfriend.cameraPosition', 1, 1) - 100
    end

    if curStep == 1296 then
        setProperty('defaultCamZoom', 1.1)
        doP3Jump('majin')
        changeDadAuto('majin-new', true)
        setProperty('dad.x', 1255)
        setProperty('dad.y', 225)
        changeBFAuto('bf-sonic', true)
        setProperty('boyfriend.x', 466)
        setProperty('boyfriend.y', 385)

        xx =  getActorXMidpoint('dad', true) + getPropertyFromGroup('dad.cameraPosition', 0, 0) - 100
        yy = getActorYMidpoint('dad') + getPropertyFromGroup('dad.cameraPosition', 1, 1) - 100
        xx2 = getActorXMidpoint('boyfriend', true) +  getPropertyFromGroup('boyfriend.cameraPosition', 0, 0)
        yy2 = getActorYMidpoint('boyfriend') + getPropertyFromGroup('boyfriend.cameraPosition', 1, 1) - 100
    end

    if curStep == 2320 then
        setProperty('defaultCamZoom', 0.9)
        changeDadAuto('beast-sonic', true)
        setProperty('dad.x', 1050)
        setProperty('dad.y', 5.25)
        changeBFAuto('bf-sonic', true)
        setProperty('boyfriend.x', 66)
        setProperty('boyfriend.y', 435)

        xx =  getActorXMidpoint('dad', true) + getPropertyFromGroup('dad.cameraPosition', 0, 0) - 200
        yy = getActorYMidpoint('dad', true) + getPropertyFromGroup('dad.cameraPosition', 1, 1) - 150
        xx2 = getActorXMidpoint('boyfriend', true) +  getPropertyFromGroup('boyfriend.cameraPosition', 0, 0)
        yy2 = getActorYMidpoint('boyfriend') + getPropertyFromGroup('boyfriend.cameraPosition', 1, 1) - 100
        setCamFollow(xx, yy)
    end

    if curStep == 2823 then
        doP3Jump('lord-x')
        setProperty('defaultCamZoom', 1)
        changeDadCharacter('lord-x', -180, 100)
        changeBoyfriendCharacter('bf-sonic', 666, 435)

        xx =  getActorXMidpoint('dad', true) + getPropertyFromGroup('dad.cameraPosition', 0, 0) + 150
        yy = getActorYMidpoint('dad', true) + getPropertyFromGroup('dad.cameraPosition', 1, 1) - 100
        xx2 = getActorXMidpoint('boyfriend', true) +  getPropertyFromGroup('boyfriend.cameraPosition', 0, 0) - 200
        yy2 = getActorYMidpoint('boyfriend') + getPropertyFromGroup('boyfriend.cameraPosition', 1, 1) - 100
    end

end

function doSonicIntro(suf)
    setProperty("Stage.altSuffix", '-silent')
    makeLuaSprite('blackScreen', '', -600, -200);
    makeGraphic('blackScreen', 10, 10, '0xFF000000')
    scaleObject('blackScreen', 300, 300)
    setObjectCamera('blackScreen', 'camOther')
    addLuaSprite('blackScreen', true);

    makeLuaSprite('startCircle', 'backgrounds/sonic/exe/StartScreens/Circle'..suf, 777, 0);
    setObjectCamera('startCircle', 'camOther')
    addLuaSprite('startCircle', true);

    makeLuaSprite('startText', 'backgrounds/sonic/exe/StartScreens/text'..suf, -1200, 0);
    setObjectCamera('startText', 'camOther')
    addLuaSprite('startText', true);

    runTimer('introAppear', 0)
    runTimer('introLeave', 1.3)
end

function onTimerCompleted(tag, loopsleft, loops)
    if tag == 'introAppear' then
        doTweenX('appearCircle', 'startCircle', 0, 0.5)
        doTweenX('appearText', 'startText', 0, 0.5)
    end

    if tag == 'introLeave' then
        doTweenAlpha('leaveScreen', 'blackScreen', 0, 1)
        doTweenAlpha('leaveCircle', 'startCircle', 0, 1)
        doTweenAlpha('leaveText', 'startText', 0, 1)
    end

    for i = 1,#chars do
        if tag == chars[i]..'Jump' then
            setProperty(chars[i]..'Jump.alpha', 0)
        end
    end
end

function dadNoteHit(note, isSustain, noteType)
	if mustHitSection == false and stopFollow == false then
        if note == 0 then
            setCamFollow(xx-ofs, yy)
        elseif note == 1 then
            setCamFollow(xx, yy+ofs)
        elseif note == 2 then
            setCamFollow(xx, yy)
        elseif note == 3 then
            setCamFollow(xx, yy-ofs)
        elseif note == 4 then
            setCamFollow(xx+ofs, yy)
        else
            setCamFollow(xx, yy)
        end
    end

end

function bfNoteHit(note, isSustain, noteType)
	if mustHitSection == true and stopFollow == false then
        if note == 0 then
            setCamFollow(xx2-ofs, yy2)
        elseif note == 1 then
            setCamFollow(xx2, yy2+ofs)
        elseif note == 2 then
            setCamFollow(xx2, yy2)
        elseif note == 3 then
            setCamFollow(xx2, yy2-ofs)
        elseif note == 4 then
            setCamFollow(xx2+ofs, yy2)
        else
            setCamFollow(xx2, yy2)
        end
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
