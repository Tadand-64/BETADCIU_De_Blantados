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
	makeLuaCharacter('dad1', 'kaguya-b-angry', false, false)
	setObjectOrder('dad1', getObjectOrder('dad') - 1)
	setProperty('dad1.x', getProperty('dad1.x') + 200)
	setObjectOrder('dad1', getObjectOrder('dad') - 1)

	changeIcon('dad', 'kaguya-b-angry')
	makeHealthIcon('iconP4', 'bendy-da', false)
    setObjectOrder('iconP4', getObjectOrder('iconP2') + 1)

	setProperty('iconP2.y', getProperty('iconP2.y') + 30)  
	setProperty('opponentIconScale', 1.05)
	setProperty('iconP4.scale.x', 0.85)
	setProperty('iconP4.scale.y', 0.85)

	setProperty('iconP4.animation.curAnim.curFrame', getProperty('iconP2.animation.curAnim.curFrame'))
	setProperty('iconP4.x', 538.5 - 60)
	setProperty('iconP4.y', getProperty('iconP2.y') - 50)

	setProperty('defaultCamZoom', 1.3)
	setPropertyFromClass('flixel.FlxG', 'camera.zoom', 1.3)

	makeLuaSprite('flash', '', 0, 900);
	makeGraphic('flash',10,10,'0xFF000000')
	setProperty('flash.scale.x', 3000)
	setProperty('flash.scale.y', 3000)
	addLuaSprite('flash', false);
	setProperty('flash.alpha', 0)
	setObjectOrder('flash', getObjectOrder('dad1') - 1)

--	close(true); --For performance reasons, close this script once the stage is fully loaded, as this script won't be used anymore after loading the stage
end

local mustHit = false
xx = 450;
yy = 1200;
xx2 = 850;
yy2 = 1170;
xx3 = 550;
yy3 = 1170;
ofs = 20;
stopFollow = false

function onStartCountdown()
	snapCam(xx + 50, yy - 50)
    setProperty('camFollow.x', xx)
    setProperty('camFollow.y', yy)
end

useDoubleDadIcons = true
playDadSingReal = true

function onUpdate(elapsed) 
	
	if (getProperty('dad.animation.name') == 'idle' or getProperty('dad.animation.name') == 'danceRight') and (getProperty('dad1.animation.name') == 'idle' or getProperty('dad1.animation.name') == 'danceRight') and (getProperty('dad2.animation.name') == 'idle' or getProperty('dad2.animation.name') == 'danceRight') and mustHit == false and stopFollow == false then
        triggerEvent("Camera Follow Pos", xx, yy)
    end

    if (getProperty('boyfriend.animation.name') == 'idle' or getProperty('boyfriend.animation.name') == 'danceRight') and (getProperty('boyfriend1.animation.name') == 'idle' or getProperty('boyfriend1.animation.name') == 'danceRight') and (getProperty('boyfriend2.animation.name') == 'idle' or getProperty('boyfriend2.animation.name') == 'danceRight') and mustHit == true and stopFollow == false then
        triggerEvent("Camera Follow Pos", xx2, yy2)
    end

	if useDoubleDadIcons then
        setProperty('opponentIconScale', 1.05)
        setProperty('iconP4.scale.x', getProperty('iconP2.scale.x'))
        setProperty('iconP4.scale.y', getProperty('iconP2.scale.y'))
       -- setProperty('iconP4.animation.curAnim.curFrame', getProperty('iconP2.animation.curAnim.curFrame'))
        setProperty('iconP4.x', getProperty('iconP2.x') - 60)
        setProperty('iconP4.y', getProperty('iconP2.y') - 50)
        setProperty('iconP4.alpha', 1)
    end

	if getProperty('healthBar.percent') > 80 then
		setProperty('iconP4.animation.curAnim.curFrame', 1)
	else
		setProperty('iconP4.animation.curAnim.curFrame', 0)
	end
	
	playDadSing = false

end

function onBeatHit(beat)
	if curBeat % 2 == 0 and not (curStep >= 1056 and curStep < 1152) then
		setProperty('dad1.stopIdle', false)
		setProperty('boyfriend.stopIdle', false)

		if string.match(getProperty('dad.animation.curAnim.name'), 'idle'..dadAlt) or string.match(getProperty('dad.animation.curAnim.name'), 'danceRight')then
			playActorAnimation('dad', 'idle'..dadAlt, true, false)
		end

		if string.match(getProperty('boyfriend.animation.curAnim.name'), 'idle') or string.match(getProperty('boyfriend.animation.curAnim.name'), 'danceRight')then
			playActorAnimation('boyfriend', 'idle', true, false)
		end

		if string.match(getProperty('dad1.animation.curAnim.name'), 'idle') or string.match(getProperty('dad.animation.curAnim.name'), 'danceRight')then
			playActorAnimation('dad1', 'idle', true, false)
			playDadSingReal = true
		end
	end

	if curBeat % 4 == 0 and (curStep >= 1056 and curStep < 1152) then
		setProperty('boyfriend.stopIdle', true)

		if string.match(getProperty('dad.animation.curAnim.name'), 'idle') or string.match(getProperty('dad.animation.curAnim.name'), 'danceRight')then
			playActorAnimation('dad', 'idle', true, false)
		end

		if string.match(getProperty('boyfriend.animation.curAnim.name'), 'idle') or string.match(getProperty('boyfriend.animation.curAnim.name'), 'danceRight')then
			playActorAnimation('boyfriend', 'idle', true, false)
		end

		playActorAnimation('dad1', 'idle-alt', true, false)
		playDadSingReal = true
	end
end

function onStepHit()
	if curStep == 32 or curStep == 552 or curStep == 928 or curStep == 1152 or curStep == 1552 or curStep == 1952 then
		setProperty('defaultCamZoom', 0.9)
		doTweenAlpha('twen', 'flash', 0, 0.2, 'linear')
	end

	if curStep == 272 or curStep == 800 then
		setProperty('defaultCamZoom', 1.1)
	end

	if curStep == 288 or curStep == 1312 then
		setProperty('defaultCamZoom', 1)
	end

	if curStep == 544 or curStep == 2448 then
		setProperty('defaultCamZoom', 1.2)
	end

	if curStep == 1040 then
		setProperty('defaultCamZoom', 1.2)
		setProperty('dad.stopIdle', true)
		playActorAnimation('dad', 'transform')
		dadAlt = "-alt"
		setProperty('dad.altAnim', true)
		doTweenAlpha('twen', 'flash', 0.6, 0.7, 'linear')
		tweenColor('iconP4', 0.7, RGBColor(255,255,255,255), RGBColor(0, 0, 0, 255))
	end

	if curStep >= 1056 and curStep < 1152 and curStep % 16 == 0 then
		addCamZoom(0.3)
		addHudZoom(0.1)
	end

	if curStep == 1052 then
		tweenColor('dad', 1, RGBColor(0, 0, 0, 255), RGBColor(255,255,255,255))
		tweenColor('iconP4', 1, RGBColor(0, 0, 0, 255), RGBColor(255,255,255,255))
		changeAddedIcon('iconP4', 'bendy-da-alt')
	end

	if curStep == 1056 then
		playActorAnimation('dad1', 'idle-alt', true, false)
		setProperty('dad.stopIdle', false)
		setProperty('dad.doMissThing', false)
		setProperty('dad1.stopIdle', true)	
		
		setGlobalFromScript("stages/CN_CITY.lua", "bopSpeed", 4)
	end

	if curStep == 1152 then
		setGlobalFromScript("stages/CN_CITY.lua", "bopSpeed", 2)
	end

	if curStep == 1936 then
		tweenColor('dad', 0.5, RGBColor(255,255,255,255), RGBColor(0, 0, 0, 255))
		tweenColor('iconP4', 0.5, RGBColor(255,255,255,255), RGBColor(0, 0, 0, 255))
	end

	if curStep == 1952 then
		dadAlt = ""
		tweenColor('dad', 1, RGBColor(0, 0, 0, 255), RGBColor(255,255,255,255))
		tweenColor('iconP4', 1, RGBColor(0, 0, 0, 255), RGBColor(255,255,255,255))
		setProperty('dad.altAnim', false)
		changeAddedIcon('iconP4', 'bendy-da')
	end

	if curStep == 1568 or curStep == 1632 or curStep == 1696 or curStep == 1760 then
		setProperty('defaultCamZoom', 0.65)
	end

	if curStep >= 1568 and curStep < 1824 and curStep % 16 == 0 then
		setProperty('defaultCamZoom', getProperty('defaultCamZoom') + 0.15)
	end

	if curStep == 2464 then
		setProperty('defaultCamZoom', 0.8)
	end
end

function playerOneTurn()
    mustHit = true
end

function playerTwoTurn()
    mustHit = false
end

local sDir = {'singLEFT','singDOWN', 'singUP','singRIGHT'};
dadAlt = ""

function dadNoteHit(note, isSustain, noteType, dType) --idk i just like it looking cleaner

	--testing multiple characters without hardcoding
	if dType == 0 then
		playDadSingReal = true
		if getProperty('dad.curCharacter') == 'bendy-da' then

			if isSustain == false then
				playActorAnimation('dad', sDir[note + 1].. dadAlt, true, false)
			end
		else
			playActorAnimation('dad', sDir[note + 1], true, false)
		end
	
		setProperty('dad.holdTimer', 0)
	elseif dType == 1 then
		playDadSingReal = false
		playActorAnimation('dad1', sDir[note + 1], true, false)
		setProperty('dad1.holdTimer', 0)
	elseif dType == 2 then
		playDadSingReal = true

		if getProperty('dad.curCharacter') == 'bendy-da' then

			if isSustain == false then
				playActorAnimation('dad', sDir[note + 1]..dadAlt, true, false)
			end
		else
			playActorAnimation('dad', sDir[note + 1], true, false)
		end
		setProperty('dad.holdTimer', 0)

		playActorAnimation('dad1', sDir[note + 1], true, false)
		setProperty('dad1.holdTimer', 0)
	end

	if dadAlt == "-alt" then
		setProperty("health", getProperty("health") - 0.03)
        if getProperty("health") < 0.2 then
            setProperty("health", 0.2)
        end
	end

	if mustHit == false and stopFollow == false then
		if dType == 1 then
			if note == 0 then
				triggerEvent("Camera Follow Pos", xx3-ofs, yy3)
			elseif note == 1 then
				triggerEvent("Camera Follow Pos", xx3, yy3+ofs)
			elseif note == 2 then
				triggerEvent("Camera Follow Pos", xx3, yy3-ofs)
			elseif note == 3 then
				triggerEvent("Camera Follow Pos", xx3+ofs, yy3)
			else
				triggerEvent("Camera Follow Pos", xx3, yy3)
			end
		elseif dType == 2 then
			if note == 0 then
				triggerEvent("Camera Follow Pos", xx-ofs, yy3)
			elseif note == 1 then
				triggerEvent("Camera Follow Pos", xx, yy3+ofs)
			elseif note == 2 then
				triggerEvent("Camera Follow Pos", xx, yy3-ofs)
			elseif note == 3 then
				triggerEvent("Camera Follow Pos", xx+ofs, yy3)
			else
				triggerEvent("Camera Follow Pos", xx, yy3)
			end
		else
			if note == 0 then
				triggerEvent("Camera Follow Pos", xx-ofs, yy)
			elseif note == 1 then
				triggerEvent("Camera Follow Pos", xx, yy+ofs)
			elseif note == 2 then
				triggerEvent("Camera Follow Pos", xx, yy-ofs)
			elseif note == 3 then
				triggerEvent("Camera Follow Pos", xx+ofs, yy)
			else
				triggerEvent("Camera Follow Pos", xx, yy)
			end
		end
    end
end

function bfNoteHit(note, isSustain, noteType, dType)

    if noteType == 3 then
        stopIdle('boyfriend', true)
        playActorAnimation('boyfriend', 'dodge', true, false)
    end
end

function playerOneSing(note, songpos)

    --why tf is it elseif and not else if
    if mustHit == true and stopFollow == false then
        if note == 0 then
            triggerEvent("Camera Follow Pos", xx2-ofs, yy2)
        elseif note == 1 then
            triggerEvent("Camera Follow Pos", xx2, yy2+ofs)
        elseif note == 2 then
            triggerEvent("Camera Follow Pos", xx2, yy2-ofs)
        elseif note == 3 then
            triggerEvent("Camera Follow Pos", xx2+ofs, yy2)
        else
            triggerEvent("Camera Follow Pos", xx2, yy2)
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
