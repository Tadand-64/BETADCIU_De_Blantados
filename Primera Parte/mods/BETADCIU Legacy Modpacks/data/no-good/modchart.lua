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

function onCreate (song)
    stopFollow = false
    snapCam(xx + 50, yy - 50)
    setProperty('camFollow.x', xx)
    setProperty('camFollow.y', yy)
	triggerEvent("Camera Follow Pos", xx, yy)

    setProperty('boyfriend.alpha', 0)
    characterZoom('dad', 1.1)
    screenCenter('dad')
    setProperty('Stage.gfXOffset', -600)

    setProperty('dad.y', getProperty('dad.y') + 30)

    --setPropertyFromClass('flixel.FlxG', 'save.data.downscroll', false)
    if downscroll then
        mult = -1
    else
        mult = 1
    end

    setProperty('dad.noteSkin', 'noStrums')
end

mult = 1

function onStartCountdown()
    for i = 0,7 do
        table.insert(ogStrumXPos, getPropertyFromGroup('strumLineNotes', i, 'x'))
        table.insert(ogStrumYPos, getPropertyFromGroup('strumLineNotes', i, 'y'))
    end
    
    for i = 0,3 do
        setPropertyFromGroup('strumLineNotes', i, 'x', ogStrumXPos[i+1] - 640)
    end
end

xx = 630
yy = 350
xx2 = 630
yy2 = 350
ofs = 20;
leftHalfDownscroll = false
allDownscroll = false
ogStrumXPos = {}
ogStrumYPos = {}

function onUpdate (elapsed)
    if getProperty('dad.animation.curAnim.name') == 'idle' and getProperty('boyfriend.animation.curAnim.name') == 'idle' then
        if getProperty('dad.animation.curAnim.curFrame') == 0 then
            triggerEvent("Camera Follow Pos", xx, yy+ofs)
        end

        if getProperty('dad.animation.curAnim.curFrame') == 4 then
            triggerEvent("Camera Follow Pos", xx, yy)
        end
    end
end

function onBeatHit()
    if curBeat % 2 == 0 then
        if leftHalfDownscroll or allDownscroll or rightHalfDownscroll then
            for i = 0, 150 do
                local noteData = tonumber(getPropertyFromGroup('notes', i, 'noteData'))
    
                if noteData == nil then
                    return;
                end

                if leftHalfDownscroll then
                    if noteData < 2 then
                        setPropertyFromGroup('notes', i, 'flipScroll', true)
                    else
                        setPropertyFromGroup('notes', i, 'flipScroll', false)
                    end
                elseif rightHalfDownscroll then
                    if noteData >= 2 then
                        setPropertyFromGroup('notes', i, 'flipScroll', true)
                    else
                        setPropertyFromGroup('notes', i, 'flipScroll', false)
                    end
                else
                    setPropertyFromGroup('notes', i, 'flipScroll', true)
                end
                 
            end 
        end
    end    
end

function onSectionHit()
    if curSection == 27 then
        leftHalfDownscroll = true
        for i = 4,5 do
            noteTweenY('daFirstYTimer'..i, i, getPropertyFromGroup('playerStrums', i-4, 'y') + (250 * mult), 0.2, 'quadinout')
        end

        runTimer('lefthalf', (stepCrochet*4)/1000, 2)

        flipNotes("noteData < 2", true)
    end

    if curSection == 40 then
        leftHalfDownscroll = false
        cameraFlash('hud', '0xFFFFFFFF', 0.5)
        for i = 4,7 do
            setPropertyFromGroup('strumLineNotes', i, 'x', ogStrumXPos[i-3])
            setPropertyFromGroup('strumLineNotes', i, 'y', ogStrumYPos[i-3])
        end
        
        flipNotes("noteData < 2", false)
    end

    if curSection == 64 then
        for i = 4,7 do 
            noteTweenX('daTimer'..i, i, ogStrumXPos[i+1], 0.2, 'quadinout')
        end
    end

    if curSection == 65 then
        for i = 0,150 do
            setPropertyFromGroup('notes', i, 'flipScroll', true)
        end 

        for i = 4,7 do 
            noteTweenY('daTimer'..i, i, ogStrumYPos[i+1] + (500 * mult), 0.2, 'quadinout')
        end
    end

    if curSection == 66 then
        for i = 0, 150 do
            setPropertyFromGroup('notes', i, 'flipScroll', true)
        end 

        for i = 4,7 do 
            noteTweenX('daTimer'..i, i, ogStrumXPos[i-3], 0.2, 'quadinout')
        end
    end

    if curSection == 67 then
        allDownscroll = true

        for i = 4,7 do
            noteTweenX('daCoolXTimer'..i, i, 175 + (300 * (i - 4)), 0.2, 'quadinout')

            if i == 4 or i == 7 then
                noteTweenY('daCoolYTimer'..i, i, 225, 0.2, 'quadinout')
            end
        end
    end

    if curSection == 68 then
        for i = 4,7 do
            noteTweenY('daWeirdYTimer'..i, i, 500 - (150 * (i - 4)), 0.2, 'quadinout')
        end 
    end

    if curSection == 69 then
        for i = 4,7 do
            noteTweenY('daWeirdYTimer'..i, i, 50 + (150 * (i - 4)), 0.2, 'quadinout')
        end
    end

    if curSection == 70 then
        for i = 4,7 do
            if mult == -1 then
                noteTweenY('daWeirdYTimer'..i, i, 50, 0.2, 'quadinout')
            else
                noteTweenY('daWeirdYTimer'..i, i, 550, 0.2, 'quadinout')
            end
        end
    end

    if curSection == 71 then
        for i = 4,7 do
            noteTweenX('daWeirdXTimer'..i, i, ogStrumXPos[i+1], 0.2, 'quadinout')
        end
    end

    if curSection == 79 then
        allDownscroll = false
        rightHalfDownscroll = true

        for i = 4,5 do
            noteTweenY('daFirstYTimer'..i, i, getPropertyFromGroup('playerStrums', i-4, 'y') - (250 * mult), 0.2, 'quadinout')
        end

        runTimer('righthalf', (stepCrochet*4)/1000, 2)

        flipNotes("noteData < 2", false)
        --flipNotes("noteData >= 2", true)
    end

    if curSection == 97 then
        rightHalfDownscroll = false
    end
end

function onTimerCompleted(t, l, ll)
    if t == 'lefthalf' and curSection < 31 then
        if ll == 1 then
            for i = 4,5 do
                noteTweenX('daFirstXTimer'..i, i, ogStrumXPos[i-3], 0.2, 'quadinout')
            end
        else
            for i = 4,5 do
                noteTweenY('daSecondYTimer'..i, i, getPropertyFromGroup('playerStrums', i-4, 'y') + (250 * mult), 0.2, 'quadinout')
            end
        end
    end
    
    if t == 'righthalf' and curSection < 83 then
        if ll == 1 then
            for i = 4,5 do
                noteTweenX('daFirstXTimer'..i, i, ogStrumXPos[i-3], 0.2, 'quadinout')
            end
        else
            for i = 4,5 do
                noteTweenY('daSecondYTimer'..i, i, getPropertyFromGroup('playerStrums', i-4, 'y') - (250 * mult), 0.2, 'quadinout')
            end
        end
    end
end

function opponentNoteHit(i, note, noteType, isSustain, dType)

    if mustHitSection == false and stopFollow == false then
        if note == 0 then
            triggerEvent("Camera Follow Pos", xx-ofs, yy)
        elseif note == 1 then
            triggerEvent("Camera Follow Pos", xx, yy+ofs)
        elseif note == 2 then
            triggerEvent("Camera Follow Pos", xx, yy-ofs)
        elseif note == 3 then
            triggerEvent("Camera Follow Pos", xx+ofs, yy)
        end
    end
end

function goodNoteHit(i, note, noteType, isSustain, dType)

    --why tf is it elseif and not else if
    if mustHitSection == true and stopFollow == false then
        if note == 0 then
            triggerEvent("Camera Follow Pos", xx2-ofs, yy2)
        elseif note == 1 then
            triggerEvent("Camera Follow Pos", xx2, yy2+ofs)
        elseif note == 2 then
            triggerEvent("Camera Follow Pos", xx2, yy2-ofs)
        elseif note == 3 then
            triggerEvent("Camera Follow Pos", xx2+ofs, yy2)
        end
    end
end

function flipNotes(condition, bool)
    for i = 0, 150 do
        local noteData = tonumber(getPropertyFromGroup('notes', i, 'noteData'))

        if noteData == nil then
            return;
        end

        daCondition = true

        if condition == "noteData < 2" then
            daCondition = noteData < 2
        elseif condition == "noteData >= 2" then
            daCondition = noteData >= 2
        end

        if daCondition then
            setPropertyFromGroup('notes', i, 'flipScroll', bool)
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
