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

-- the definitive version this time... is what I would say but I'm probably gonna find something wrong and update it again

xx = 600
yy = 400
xx2 = 1000
yy2 = 400
xx3 = 800
yy3 = 400

ofs = 10
followChars = true
bfIdle = false
dadIdle = false

oppCamOfs = {}
plyCamOfs = {}
oppStgOfs = {}
plyStgOfs = {}

widthOfs = 1280
heightOfs = 720

function onCreate()
	-- adding this so I can toggle the followChars in other modcharts. will set followChars based on visibility so use setProperty('followCharsObj.')
	makeLuaSprite('followCharsObj', '', -10000, -10000)
	makeGraphic('followCharsObj', 1, 1, '000000')
	addLuaSprite('followCharsObj', true)

	loadCamOffsets()

	if followChars == true then
		if mustHitSection == true then
			snapCam(getMidpointX(playerFocus..'') - 100 - plyCamOfs[1] + plyStgOfs[1] - 50, getMidpointY(playerFocus..'') - 100 + plyCamOfs[2] + plyStgOfs[2] - 50)
		else
			snapCam(getMidpointX(opponentFocus..'') + 150 + oppCamOfs[1] + oppStgOfs[1] + 50, getMidpointY(opponentFocus..'') - 100 + oppCamOfs[2] + oppStgOfs[2] - 50)
		end	
	end
end

function onSectionHit()
	if followChars == true then
		if mustHitSection == true then
			triggerEvent('Camera Follow Pos', xx2, yy2)
		elseif gfSection == true then
			triggerEvent('Camera Follow Pos', xx3, yy3)
		else
			triggerEvent('Camera Follow Pos', xx, yy)
		end	
	end
end

autoCamera = false

function onEvent(n, v1, v2)
	if n == 'Print Moving Camera Pos' then
		debugPrint('xx: '..xx..' yy: '..yy)
		debugPrint('xx2: '..xx2..' yy2: '..yy)
	end

	if n == 'Snap Moving Camera To Target' then
		if v1 == 'opponent' or v1 == 'dad' then
			instantSnapCam(getMidpointX(opponentFocus..'') + 150 + oppCamOfs[1] + oppStgOfs[1], getMidpointY(opponentFocus..'') - 100 + oppCamOfs[2] + oppStgOfs[2])
		elseif v1 == 'player' or v1 == 'bf' or v1 == 'boyfriend' then
			instantSnapCam(getMidpointX(playerFocus..'') - 100 - plyCamOfs[1] + plyStgOfs[1], getMidpointY(playerFocus..'') - 100 + plyCamOfs[2] + plyStgOfs[2])
		elseif v1 == "middle" then
			local middleX = (getMidpointX(opponentFocus..'') + 150 + oppCamOfs[1] + oppStgOfs[1] + getMidpointX(playerFocus..'') - 100 - plyCamOfs[1] + plyStgOfs[1])/2
			local middleY = (getMidpointY(opponentFocus..'') - 100 + oppCamOfs[2] + oppStgOfs[2] + getMidpointY(playerFocus..'') - 100 + plyCamOfs[2] + plyStgOfs[2])/2

			instantSnapCam(middleX, middleY)
		elseif v1 == "target" then
			if getProperty(v2..".isPlayer") then
				instantSnapCam(getMidpointX(v2..'') - 100 - plyCamOfs[1] + plyStgOfs[1], getMidpointY(v2..'') - 100 + plyCamOfs[2] + plyStgOfs[2])
			elseif getProperty(v2..".isPlayer") == false then
				instantSnapCam(getMidpointX(v2..'') + 150 + oppCamOfs[1] + oppStgOfs[1], getMidpointY(v2..'') - 100 + oppCamOfs[2] + oppStgOfs[2])
			else
				instantSnapCam(getMidpointX(v2..""), getMidpointY(v2..""))
			end
		
		else
			instantSnapCam(v1, v2)
		end
	end

	if n == 'Change Moving Camera Pos' then
		autoCamera = false

		local opTable = {}
		local plTable = {}

		loadCamOffsets()

		if v1 ~= nil then
			for val in string.gmatch(v1, "[^%s]+") do
				table.insert(opTable, val)	
			end
		end

		if v2 ~= nil then
			for val in string.gmatch(v2, "[^%s]+") do
				table.insert(plTable, val)	
			end
		end

		if #opTable == 2 then
			if string.match(opTable[1], "%+") or string.match(opTable[1], "%-") then
				opTable[1] = xx + tonumber(opTable[1])
			end

			if string.match(opTable[2], "%+") or string.match(opTable[2], "%-") then
				opTable[2] = yy + tonumber(opTable[2])
			end
		end

		if #plTable == 2 then
			if string.match(plTable[1], "%+") or string.match(plTable[1], "%-") then
				plTable[1] = xx2 + tonumber(plTable[1])
			end

			if string.match(plTable[2], "%+") or string.match(plTable[2], "%-") then
				plTable[2] = yy2 + tonumber(plTable[2])
			end
		end
		
		local bothEmpty = false

		if #opTable ~= 2 and #plTable ~= 2 then
			bothEmpty = true
		end

		if #opTable ~= 2 or v1 == 'auto both' then
			opTable[1] = getMidpointX(opponentFocus..'') + 150 + oppCamOfs[1] + oppStgOfs[1]
			opTable[2] = getMidpointY(opponentFocus..'') - 100 + oppCamOfs[2] + oppStgOfs[2]
		end

		if #plTable ~= 2 or v1 == 'auto both' then
			plTable[1] = getMidpointX(playerFocus..'') - 100 - plyCamOfs[1] + plyStgOfs[1]
			plTable[2] = getMidpointY(playerFocus..'') - 100 + plyCamOfs[2] + plyStgOfs[2]
		end

		if v1 == 'middle' then
			local middleX = (getMidpointX(opponentFocus..'') + 150 + oppCamOfs[1] + oppStgOfs[1] + getMidpointX(playerFocus..'') - 100 - plyCamOfs[1] + plyStgOfs[1])/2
			local middleY = (getMidpointY(opponentFocus..'') - 100 + oppCamOfs[2] + oppStgOfs[2] + getMidpointY(playerFocus..'') - 100 + plyCamOfs[2] + plyStgOfs[2])/2
			opTable = {middleX, middleY}
			plTable = {middleX, middleY}

			bothEmpty = false
		end

		xx = opTable[1]
		yy = opTable[2]
		xx2 = plTable[1]
		yy2 = plTable[2]

		if bothEmpty == true then
			autoCamera = true
		end

		--debugPrint(xx..' '..yy)
		--debugPrint(xx2..' '..yy2)
	end

	if n == 'Change Moving Camera Focus' then
		if v1 ~= '' then
			opponentFocus = v1
		end

		if v2 ~= ''  then
			playerFocus = v2
		end

		loadCamOffsets()
	end
end

opponentFocus = 'dad'
playerFocus = 'boyfriend'

function onUpdate()
	if getProperty("isDead") then
        return
    end
	
	ofs = 20 * (0.9/getProperty('camGame.zoom'))

	followChars = getProperty('followCharsObj.visible')

	-- normally using getPropertyFromGroup wouldn't work for cameraPosition but I changed the getPropertyFromGroup function so now it does.

	if autoCamera == true then
		local oppCamOfs = getProperty(opponentFocus..'.cameraPosition')
		local plyCamOfs = getProperty(playerFocus..'.cameraPosition')

		local daXOfs = {150, -100}
		local daYOfs = {-100, -100}

		if getProperty(opponentFocus..'.flipMode') == true then
			daXOfs[1] = -100
			oppCamOfs[1] = - 1*oppCamOfs[1]
		end

		if getProperty(playerFocus..'.flipMode') == true then
			daXOfs[2] = 150
			plyCamOfs[1] = - 1*plyCamOfs[1]
		end

		if playerFocus == "gf" then
			daXOfs[2] = -50
			--daYOfs[2] = 0
			plyCamOfs[1] = - 1*plyCamOfs[1]
		end

		xx = getMidpointX(opponentFocus..'') + daXOfs[1] + oppCamOfs[1] + oppStgOfs[1]
		yy = getMidpointY(opponentFocus..'') + daYOfs[1] + oppCamOfs[2] + oppStgOfs[2]
		xx2 = getMidpointX(playerFocus..'') + daXOfs[2] - plyCamOfs[1] + plyStgOfs[1]
		yy2 = getMidpointY(playerFocus..'') + daYOfs[2] + plyCamOfs[2] + plyStgOfs[2]
	end

	if checkIdle(opponentFocus..'') == true and mustHitSection == false and followChars == true then
		dadIdle = true
		bfIdle = false
	
		if getProperty(opponentFocus..'.animation.curAnim.curFrame') < 4 then
			triggerEvent('Camera Follow Pos', xx, yy + 10)
		end

		if getProperty(opponentFocus..'.animation.curAnim.curFrame') >= 4 then
			triggerEvent('Camera Follow Pos', xx, yy)
		end
    end

    if checkIdle(playerFocus..'') == true and mustHitSection == true and followChars == true then
		bfIdle = true
		dadIdle = false

		if getProperty(playerFocus..'.animation.curAnim.curFrame')< 4 then
			triggerEvent('Camera Follow Pos', xx2, yy2 + 10)
		end

		if getProperty(playerFocus..'.animation.curAnim.curFrame') >= 4 then
			triggerEvent('Camera Follow Pos', xx2, yy2)
		end
    end	
end

function checkIdle(char)
	if getProperty(char..'.animation.curAnim.name') == 'idle' or getProperty(char..'.animation.curAnim.name') == 'danceRight' then
		return true
	end
end

shiftOnNotePress = true

function opponentNoteHit(id, note, noteType, isSustain)
	
	local takeXX = xx
	local takeYY = yy

	if gfSection then
		takeXX = xx3
		takeYY = yy3
	end

	if mustHitSection == false and followChars == true and shiftOnNotePress == true then
        if note == 0 then
            triggerEvent('Camera Follow Pos', takeXX-ofs, takeYY)
        elseif note == 1 then
            triggerEvent('Camera Follow Pos', takeXX, takeYY+ofs)
        elseif note == 2 then
            triggerEvent('Camera Follow Pos', takeXX, takeYY-ofs)
        elseif note == 3 then
            triggerEvent('Camera Follow Pos', takeXX+ofs, takeYY)
        else
            triggerEvent('Camera Follow Pos', takeXX, takeYY)
        end
    end

	dadIdle = false
	bfIdle = false
end

function goodNoteHit(id, note, noteType, isSustain)
	local takeXX = xx2
	local takeYY = yy2

	if gfSection then
		takeXX = xx3
		takeYY = yy3
	end

	if mustHitSection and followChars == true and shiftOnNotePress == true then
		if note == 0 then
            triggerEvent('Camera Follow Pos', takeXX-ofs, takeYY)
        elseif note == 1 then
            triggerEvent('Camera Follow Pos', takeXX, takeYY+ofs)
        elseif note == 2 then
            triggerEvent('Camera Follow Pos', takeXX, takeYY-ofs)
        elseif note == 3 then
            triggerEvent('Camera Follow Pos', takeXX+ofs, takeYY)
        else
            triggerEvent('Camera Follow Pos', takeXX, takeYY)
        end
    end

	dadIdle = false
	bfIdle = false
end

function loadCamOffsets()
	oppCamOfs = getProperty(opponentFocus..'.cameraPosition')
	plyCamOfs = getProperty(playerFocus..'.cameraPosition')
	oppStgOfs = getProperty('opponentCameraOffset')
	plyStgOfs = getProperty('boyfriendCameraOffset')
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
