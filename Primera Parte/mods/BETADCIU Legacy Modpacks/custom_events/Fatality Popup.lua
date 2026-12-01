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

local FB = {'error_popups'}
local FPS = {24, 12, 12}

local Boxhit = {'hitBox'}
local Bxpos = {363, 364, 1025}
local Bypos = {460, 360, 608}

local xpos = 0
local ypos = 0
local ransize = 0

local i = 1
local Boxy = 0
local ugh = 11

function onCreate()
    setPropertyFromClass('flixel.FlxG', 'mouse.visible', false);
    makeLuaSprite('mouse', 'backgrounds/sonic/fatal/fatal_mouse_cursor', getMouseX('other'), getMouseY('other'));   
    setProperty('mouse.antialiasing', false);
    scaleObject('mouse', 1.5, 1.5)
    addLuaSprite('mouse', true);
    setObjectCamera('mouse', 'other')	
    for i = 1,10 do
        makeAnimatedLuaSprite('error_popups'..i, 'backgrounds/sonic/fatal/error_popups', getRandomInt(0, 700), getRandomInt(0, 300))
        addAnimationByPrefix('error_popups'..i, 'idle', 'idle', 24, false);
        addAnimationByPrefix('error_popups'..i, 'end', 'end', 36, false);
        scaleObject('error_popups'..i, ransize1, ransize1)
        setProperty('error_popups'..i..'.antialiasing', false);
        addLuaSprite('error_popups'..i, false)
        setObjectCamera('error_popups'..i, 'other')
        objectPlayAnimation('error_popups', 'idle') 
        makeLuaSprite('hitBox'..i, 'hitBox', getProperty('error_popups'..i..'.x') + xpos, getProperty('error_popups'..i..'.y') + ypos)
        setObjectCamera('hitBox'..i, 'other')
        scaleObject('hitBox'..i, SOX, SOY)
        addLuaSprite('hitBox'..i, true)
        setProperty('hitBox'..i..'.alpha', 0.0)
    end
end


function onEvent(name, value1, value2)
    if value1 == '' then
        value1 = 1
    end
    if value2 == '' then
        value2 = 1
    end
    if value2 == 'a' then
        value2 = 1
    end
    if value2 == 'b' then
        value2 = 2
    end
    if value2 == 'c' then
        value2 = 3
    end
    if name == 'Fatality Popup' then 
        if value2 == 1 then   
            for j = 1,value1 do
                if i == 11 then
                    i = 1
                end
                ransize = getRandomInt(1, 5)
                if ransize == 1 then
                    ransize1 = 1.6
                end
                if ransize == 2 then
                    ransize1 = 1.7
                end
                if ransize == 3 then
                    ransize1 = 1.8
                end 
                if ransize == 4 then
                    ransize1 = 1.9
                end 
                if ransize == 5 then
                    ransize1 = 2
                end
                makeAnimatedLuaSprite('error_popups'..i, 'backgrounds/sonic/fatal/error_popups', getRandomInt(0, 700), getRandomInt(0, 300))
                addAnimationByPrefix('error_popups'..i, 'idle', 'idle', 24, false);
                addAnimationByPrefix('error_popups'..i, 'end', 'end', 36, false);
                scaleObject('error_popups'..i, ransize1, ransize1)
                setProperty('error_popups'..i..'.antialiasing', false);
                addLuaSprite('error_popups'..i, false)
                setObjectCamera('error_popups'..i, 'other')
                objectPlayAnimation('error_popups', 'idle') 
                if ransize == 1 then
                    xpos = 193
                    ypos = 192
                    SOX = 0.55
                    SOY = 0.3
                end
                if ransize == 2 then
                    xpos = 205
                    ypos = 204
                    SOX = 0.6
                    SOY = 0.31
                end
                if ransize == 3 then
                    xpos = 217
                    ypos = 216
                    SOX = 0.63
                    SOY = 0.32
                end 
                if ransize == 4 then
                    xpos = 230
                    ypos = 228
                    SOX = 0.66
                    SOY = 0.34
                end 
                if ransize == 5 then
                    xpos = 242
                    ypos = 240
                    SOX = 0.69
                    SOY = 0.36
                end
                makeLuaSprite('hitBox'..i, 'hitBox', getProperty('error_popups'..i..'.x') + xpos, getProperty('error_popups'..i..'.y') + ypos)
                setObjectCamera('hitBox'..i, 'other')
                scaleObject('hitBox'..i, SOX, SOY)
                addLuaSprite('hitBox'..i, true)
                setProperty('hitBox'..i..'.alpha', 0.0)
                i = i + 1
            end
        elseif value2 == 2 then
            for j = 1,value1 do
                if ugh == 101 then 
                    ugh = 11
                end
                ransize1 = 2.5
                makeAnimatedLuaSprite('error_popups'..ugh, 'backgrounds/sonic/fatal/error_popups', getRandomInt(0, 600), getRandomInt(0, 300))
                addAnimationByPrefix('error_popups'..ugh, 'idle', 'idle', 24, false);
                addAnimationByPrefix('error_popups'..ugh, 'end', 'end', 36, false);
                scaleObject('error_popups'..ugh, ransize1, ransize1)
                setProperty('error_popups'..ugh..'.antialiasing', false);
                addLuaSprite('error_popups'..ugh, false)
                setObjectCamera('error_popups'..ugh, 'other')
                makeLuaSprite('hitBox'..ugh, 'hitBox', getProperty('error_popups'..ugh..'.x') + 302, getProperty('error_popups'..ugh..'.y') + 300)
                setObjectCamera('hitBox'..ugh, 'other')
                scaleObject('hitBox'..ugh, 0.86, 0.45)
                addLuaSprite('hitBox'..ugh, true)
                setProperty('hitBox'..ugh..'.alpha', 0.0)
                ugh = ugh + 1
            end
        elseif value2 == 3 then
            for j = 1,value1 do
                if ugh == 101 then 
                    ugh = 11
                end
                ransize1 = 4.7
                makeAnimatedLuaSprite('error_popups'..ugh, 'backgrounds/fatal/error_popups', -40, -65)
                addAnimationByPrefix('error_popups'..ugh, 'idle', 'idle', 24, false);
                addAnimationByPrefix('error_popups'..ugh, 'end', 'end', 36, false);
                scaleObject('error_popups'..ugh, ransize1, ransize1)
                setProperty('error_popups'..ugh..'.antialiasing', false);
                addLuaSprite('error_popups'..ugh, false)
                setObjectCamera('error_popups'..ugh, 'other')
                makeLuaSprite('hitBox'..ugh, 'hitBox', getProperty('error_popups'..ugh..'.x') + 568, getProperty('error_popups'..ugh..'.y') + 564)
                setObjectCamera('hitBox'..ugh, 'other')
                scaleObject('hitBox'..ugh, 1.6, 0.85)
                addLuaSprite('hitBox'..ugh, true)
                setProperty('hitBox'..ugh..'.alpha', 0.0)
                ugh = ugh + 1
            end
        end
    end
end

function onUpdate(elapsed)
    setProperty('mouse.x', getMouseX('other'))
    setProperty('mouse.y', getMouseY('other'))
    if mouseReleased() then
        for i = 1, 100 do 
            if getMouseX('other') > getProperty('hitBox'..i..'.x') and getMouseY('other') > getProperty('hitBox'..i..'.y') and getMouseX('other') < getProperty('hitBox'..i..'.x') + getProperty('hitBox'..i..'.width') and getMouseY('other') < getProperty('hitBox'..i..'.y') + getProperty('hitBox'..i..'.height') and mouseReleased() then
                objectPlayAnimation('error_popups'..i, 'end') 
                runTimer('endd'..i, .1)
            end
        end
    end
    
end

function onTimerCompleted(tag, loops, loopsLeft)
    for i = 1, 100 do     
        if tag == 'endd'..i then
            setProperty('error_popups'..i..'.visible', false);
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
