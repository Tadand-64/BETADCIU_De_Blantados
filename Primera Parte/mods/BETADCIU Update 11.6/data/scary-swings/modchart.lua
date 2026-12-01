-- ==== [Shim Update 11.6 -> Reworked 1.2.0] funciones del motor Kade antiguo ====
do
	local function def(n, f) if _G[n] == nil then _G[n] = f end end
	local function id(o) if o == 'bf' then return 'boyfriend' end return o end
	local function sp(k, v) pcall(setProperty, k, v) end
	local function gp(k) local ok, r = pcall(getProperty, k); if ok then return r end return nil end
	local seq = 0
	local function tg(p) seq = seq + 1; return '__u116_' .. p .. seq end
	local function nop() end
	def('setActorX', function(x, o) sp(id(o) .. '.x', x) end)
	def('setActorY', function(y, o) sp(id(o) .. '.y', y) end)
	def('setActorAlpha', function(a, o) sp(id(o) .. '.alpha', a) end)
	def('setActorAngle', function(a, o) sp(id(o) .. '.angle', a) end)
	def('setActorFlipX', function(f, o) sp(id(o) .. '.flipX', f) end)
	def('setActorVelocityX', function(v, o) sp(id(o) .. '.velocity.x', v) end)
	def('getActorX', function(o) return gp(id(o) .. '.x') or 0 end)
	def('getActorY', function(o) return gp(id(o) .. '.y') or 0 end)
	def('getActorAngle', function(o) return gp(id(o) .. '.angle') or 0 end)
	def('setCamPosition', function(x, y) sp('camFollow.x', x); sp('camFollow.y', y); sp('isCameraOnForcedPos', true) end)
	def('setCamZoom', function(z) sp('camGame.zoom', z) end)
	def('setCameraZoom', function(z) sp('camGame.zoom', z) end)
	def('setHudZoom', function(z) sp('camHUD.zoom', z) end)
	def('setDefaultCamZoom', function(z) sp('defaultCamZoom', z) end)
	def('getHudX', function() return gp('camHUD.x') or 0 end)
	def('getHudY', function() return gp('camHUD.y') or 0 end)
	def('setHudPosition', function(x, y) sp('camHUD.x', x or 0); sp('camHUD.y', y or 0) end)
	def('getPlayerStrumsY', function(i) return gp('playerStrums.members[' .. tostring((i or 0) % 4) .. '].y') or 50 end)
	def('changeGFCharacter', function(name, x, y)
		if type(changeGFAuto) == 'function' then pcall(changeGFAuto, name) end
		if x then sp('gf.x', x) end
		if y then sp('gf.y', y) end
	end)
	def('changeBoyfriendCharacterBetter', function(x, y, name) changeBoyfriendCharacter(name, x, y) end)
	def('changeDadCharacterBetter', function(x, y, name) changeDadCharacter(name, x, y) end)
	def('changeDad1Character', function(name, x, y)
		if type(changeLuaCharacter) == 'function' then pcall(changeLuaCharacter, 'dad1', name) end
		if x then sp('dad1.x', x) end
		if y then sp('dad1.y', y) end
	end)
	def('changeBoyfriend1Character', function(name, x, y)
		if type(changeLuaCharacter) == 'function' then pcall(changeLuaCharacter, 'boyfriend1', name) end
		if x then sp('boyfriend1.x', x) end
		if y then sp('boyfriend1.y', y) end
	end)
	def('minusHealth', function(n) if getHealth and setHealth then setHealth(getHealth() - (n or 0)) end end)
	def('tweenXPsych', function(o, x, t, e) doTweenX(tg('x'), id(o), x, t or 1, e or 'linear') end)
	def('tweenYPsych', function(o, y, t, e) doTweenY(tg('y'), id(o), y, t or 1, e or 'linear') end)
	def('tweenAnglePsych', function(o, a, t, e) doTweenAngle(tg('an'), id(o), a, t or 1, e or 'linear') end)
	local function fade(o, a, t) doTweenAlpha(tg('f'), id(o), a, math.max(t or 0.01, 0.001), 'linear') end
	def('tweenFadeIn', fade)
	def('tweenFadeOut', fade)
	def('tweenFadeOutOneShot', fade)
	def('tweenFadeInBG', fade)
	def('tweenFadeOutBG', fade)
	def('tweenFadeInAndOut', function(o, a, b, c) fade(o, 1, a) end)
	def('tweenPosQuad', function(o, x, y, t) doTweenX(tg('px'), id(o), x, t or 1, 'quadInOut'); doTweenY(tg('py'), id(o), y, t or 1, 'quadInOut') end)
	def('tweenPosXAngle', nop)
	def('tweenPosYAngle', nop)
	for _, n in ipairs({'setupNoteSplash', 'pixelStrums', 'changeStaticNotes', 'setBFStaticNotes', 'isPixel', 'fixTrail', 'resetTrail', 'setDownscroll', 'stopGFDance',
		'setGFAltAnim', 'inAndOutCam', 'resetCamEffects', 'exeStatic', 'doStaticSign', 'startWriting', 'sundayFilter', 'moveHoloDancers', 'zoomingFunctionThing'}) do
		def(n, nop)
	end
end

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
	print("Song: " .. song .. " @ " .. bpm .. " downscroll: " .. downscroll)
    followDadYOffset = 50
    followBFYOffset = 70
    followBFXOffset = -30
end

local defaultHudX = 0
local defaultHudY = 0

local defaultWindowX = 0
local defaultWindowY = 0

local lastStep = 0


function update (elapsed)
    local currentBeat = (songPos / 1000)*(bpm/60)

end

function beatHit (beat)


end

function stepHit (step)

    if curStep == 1 then
        
    end

    if curStep == 176 then
        followDadXOffset = 20
        followDadYOffset = 0
        changeDadCharacter('monster', 220, 200)
    end

    if curStep == 240 then
        followDadXOffset = 0
        followBFXOffset = 100
        followBFYOffset = 100
        changeDadCharacter('senpaighosty', 240, 130)
        changeBoyfriendCharacter('monika-real', 860, 130)
        characterZoom('dad', 0.9)
        characterZoom('boyfriend', 0.8)
    end

    if curStep == 304 then
        changeDadCharacter('exe', 350, 260)
    end

    if curStep == 368 then
        followBFXOffset = 0
        followBFYOffset = 50
        changeBoyfriendCharacter('sunky', 720, 210)
    end

    if curStep == 432 then
        followDadXOffset = -50
        followDadYOffset = 50
        changeDadCharacter('happymouse', 180, 185)
        characterZoom('dad', 0.9)
    end

    if curStep == 492 then
        changeDadCharacter('happymouse2', 180, 185)
        characterZoom('dad', 0.9)
    end

    if curStep == 496 then
        changeBoyfriendCharacter('mokey', 930, 100)
    end

    if curStep == 560 then
        followDadXOffset = -50
        followDadYOffset = 100
        followBFXOffset = 50
        followBFYOffset = 0
        changeDadCharacter('freddy', 320, 130)
        characterZoom('dad', 0.9)
        changeBoyfriendCharacter('geese-minus', 900, 180)
        characterZoom('boyfriend', 0.9)
    end

    if curStep == 688 then
        followDadXOffset = -230
        followDadYOffset = 50
        changeDadCharacter('herobrine', 350, 200)
    end

    if curStep == 752 then
        followBFXOffset = 0
        followBFYOffset = 50
        changeBoyfriendCharacter('steve', 980, 250)
        characterZoom('boyfriend', 0.9)
    end

    if curStep == 816 then
        followDadXOffset = 0
        followDadYOffset = 50
        changeDadCharacter('zardy', 50, 110)
        characterZoom('dad', 0.9)
    end

    if curStep == 875 then
        tweenFadeOutOneShot('dad', 0, 0.2)
    end

    if curStep == 880 then
        changeDadCharacter('cablecrow', 35, -15)
        characterZoom('dad', 0.9)
        setActorAlpha(0, 'dad')
        tweenFadeIn('dad', 1, 0.2)
    end

    if curStep == 944 then
        followBFXOffset = -50
        changeDadCharacter('haachama', 260, 200)
        changeBoyfriendCharacter('bf-nene', 970, 380)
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
