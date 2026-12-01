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
    --removeShit('sound', 'mods/BETADCIU/songs/unwell/Voices.ogg')

    addEffect('dad', 'grayscale')

    makeHealthIcon('iconP4', 'tord', false)
    setObjectOrder('iconP4', getObjectOrder('iconP2') - 1)
    setProperty('iconP4.alpha', 0)

    makeHealthIcon('iconP3', 'tord2', true)
    setObjectOrder('iconP3', getObjectOrder('iconP1') - 1)
    setProperty('iconP3.alpha', 0)
    
    --loads potato versions since the filesize for these are really big
    setPropertyFromClass('flixel.FlxG', 'save.data.poltatoPC', true)
    changeDadAuto('legacy-annie-big')
    changeBFAuto('dad-drowning')
    setPropertyFromClass('flixel.FlxG', 'save.data.poltatoPC', false)

    --removeCurrentTrackedAsset('characters/tankman_mad')
    --doFunction('uncacheImage', 'characters/tankman_mad')

    changeDadAuto2('eduardo', false, false)
    changeBFAuto('philunwell')

    addTheDamnSprites()

    --just need to make sure that they ARE running since they do some weird tween thing if they aren't
    addCharacterToList('edd-zanta', 'dad')
    addCharacterToList('zanta', 'boyfriend')
   
    for i = 0,2 do
        setPropertyFromGroup('luaDebugGroup', i, 'x', -2000) --moves the lua text away
    end
end


function onStartCountdown()
	setObjectOrder('dad2', getObjectOrder('dad1') + 1)
    characterZoom('dad2', 0.3)
    setProperty('dad2.alpha', 0)
    addEffect('dad2', 'grayscale')

	setObjectOrder('boyfriend2', getObjectOrder('boyfriend1') + 1)
    characterZoom('boyfriend2', 0.3)
    setProperty('boyfriend2.alpha', 0)
    addEffect('boyfriend2', 'grayscale')
end

useDoubleDadIcons = false
useDoubleBFIcons = false
cameraShakeDX = false
cameraShakeLite = false

function update (elapsed)
        
    if cameraShake == true then
		shakeCam(0.005, 0.01)
	end

    if cameraShakeDX == true then
		shakeCam(0.004, 0.01)
        shakeHUD(0.002, 0.01)
	end

    if cameraShakeLite == true then
		shakeCam(0.002, 0.01)
        shakeHUD(0.001, 0.01)
	end

    if useDoubleDadIcons == true then
        setProperty('opponentIconScale', 1.05)
        setProperty('iconP4.scale.x', getProperty('iconP2.scale.x'))
        setProperty('iconP4.scale.y', getProperty('iconP2.scale.y'))
        setProperty('iconP4.animation.curAnim.curFrame', getProperty('iconP2.animation.curAnim.curFrame'))
        setProperty('iconP4.x', getProperty('iconP2.x') - 60)
        setProperty('iconP4.y', getProperty('iconP2.y') - 50)
        setProperty('iconP4.alpha', 1)
    end

    if useDoubleBFIcons == true then
        setProperty('playerIconScale', 1.05)
        setProperty('iconP3.scale.x', getProperty('iconP1.scale.x'))
        setProperty('iconP3.scale.y', getProperty('iconP1.scale.y'))
        setProperty('iconP3.animation.curAnim.curFrame', getProperty('iconP1.animation.curAnim.curFrame'))
        setProperty('iconP3.x', getProperty('iconP1.x') + 40)
        setProperty('iconP3.y', getProperty('iconP1.y') - 50)
        setProperty('iconP3.alpha', 1)
    end
end

function onSectionHit()
    if curSection == 34 then
        cameraShakeLite = false

        callScript("data/unwell/cameraFollow.lua", "setShit", {1, 355, 755})
        callScript("data/unwell/cameraFollow.lua", "setShit", {2, 855, 755})
        callScript("data/unwell/cameraFollow.lua", "setShit", {3, 55, 755})
        callScript("data/unwell/cameraFollow.lua", "setShit", {"ofs", 10, ""})
        
        alphaOneStuff = {'gf'}
        alphaZeroStuff = {'blantscream', 'dad1', 'dad2', 'boyfriend1', 'boyfriend2', 'tordbot', 'under', 'underrocks'}
        changeObjectAlphas()

        setProperty('defaultCamZoom', 1)
        setProperty('Stage.gfXOffset', -100)
        cameraFlash('game', '0xFFFFFFFF', 0.7)
        changeDadAuto2('tord', false, false)
        changeBFAuto2('tord2', false, false)
        setObjectOrder('dad1', getObjectOrder('dad') + 1)
    end
end

oChars = {'matt-c', 'spooky-perspective-flipped', 'yuri-crazy', 'bendy-da', 'skeleton', 'licorice', 'coco', 'suyen'}
oChangeSteps = {190, 496, 1022, 1104, 1232, 1312, 1352, 1488}
pChars = {'edd-c-side', 'slide-tom-unwell', 'dad-drowning', 'bf-perspective-flipped', 'natsuki', 'tioda', 'lord-x', 'mia',  'bf-sticky', 'botan', 'tankman-giddy'}
pChangeSteps = {126, 284, 416, 480, 960, 1104, 1232, 1296, 1328, 1424, 1488}

alphaOneStuff = {}
alphaZeroStuff = {}

function onStepHit (step)	

    for i = 1, #oChangeSteps do
        if curStep == oChangeSteps[i] then

            if i >= #oChangeSteps - 1 then
                changeDadAuto2(oChars[i], false, false)
            else
                changeDadAuto2(oChars[i])
            end
        end

        if i ~= #oChangeSteps and i < #oChangeSteps - 1 then
            if curStep == oChangeSteps[i+1] - 8 then
                exitChar('dad')

                if curStep == 488 then
                    cancelTween('dadTwenY')
                end
            end
        end
    end

    for i = 1, #pChangeSteps do
        if curStep == pChangeSteps[i] then
            if i >= #pChangeSteps - 1 then
                changeBFAuto2(pChars[i], false, false)
            else
                changeBFAuto2(pChars[i])
            end
        end

        if i ~= #pChangeSteps and i < #pChangeSteps - 2 then
            if curStep == pChangeSteps[i+1] - 8 then
                exitChar('bf')
            end
        end
    end

    if curStep == 118 then
        exitChar('bf')
    end

    if curStep == 182 then
        exitChar('dad')
    end

    if curStep == 256 then
		doTweenAlpha('hudFunne', 'camHUD', 0, 0.3, 'linear')
        setGlobalFromScript("data/unwell/cameraFollow.lua", "stopFollow", true)

        alphaOneStuff = {'tordbot', 'mattreaction'}
        alphaZeroStuff = {'dad'}
        changeObjectAlphas()

        objectPlayAnimation('mattreaction', 'idle')
		changeBFAuto2('edd-c-extras', false, false)
		playActorAnimation('boyfriend', 'shaking', true)
		setProperty('boyfriend.stopIdle', true)
		setProperty('vocals.volume', 1)

        setProperty('tordbot.y', 900)
        doTweenX('tordbotX', 'tordbot.scale', 1.3, 0.7, 'cubeinout')
        doTweenY('tordbotY', 'tordbot.scale', 1.3, 0.7, 'cubeinout')
        doTweenY('tordbot', 'tordbot', 680, 0.7, 'cubeinout')

		cameraShake = true
        runTimer('cameraShakeDisable', (stepCrochet*4)/1000)
	end

    if curStep == 272 then
        triggerEvent("Camera Follow Pos", 581.5, 582.5)
		doTweenZoom('FunnyZoomin', 'camGame', 3, 0.6, 'cubeinout');
		setProperty('defaultCamZoom', 3);
    end

    if curStep == 276 then
        doTweenAlpha('hudFunne', 'camHUD', 1, 1, 'linear')
        doTweenAlpha('cockalfa', 'cock', 0, 0.7, 'linear');
		cancelTween('FunnyZoomin')

        alphaOneStuff = {'cock', 'tordBG'}
        alphaZeroStuff = {'boyfriend', 'mattreaction'}
        changeObjectAlphas()

		setPropertyFromClass('flixel.FlxG', 'camera.zoom', 1.5)
		setProperty('defaultCamZoom', 1.3)
		changeDadAuto2('tord-in-bot', false, false)
		setProperty('dad.x', -120); -- tord as gf
		setProperty('dad.y', 120); -- tord as gf
      
        callScript("data/unwell/cameraFollow.lua", "setShit", {"", 610, 570})
        callScript("data/unwell/cameraFollow.lua", "setShit", {2, 610, 570})

        instantSnapCam(610, 570)
    end

    if curStep == 288 then  
        setGlobalFromScript("data/unwell/cameraFollow.lua", "stopFollow", false)
    end

    if curStep == 412 then
        alphaOneStuff = {'tordwait', 'under', 'underrocks'}
        alphaZeroStuff = {'dad', 'gf'}
        changeObjectAlphas()

        objectPlayAnimation('tordwait', 'idle')
        doTweenAlpha('cockalfa2', 'cock', 1, 0.3, 'linear');
        doTweenZoom('FunnyZoomin2', 'camGame', 1, 0.3, 'cubeinout');
        setProperty('defaultCamZoom', 1)
    end

    if curStep == 496 then
        setProperty('dad2.alpha', 1)
        setProperty('dad2.x', -1000)
        setProperty('dad2.y', 1120)
        doTweenX('x1', 'dad2', 250, 0.8, 'cubeinout')
        doTweenY('y1', 'dad2', 420, 0.8, 'cubeinout')

        setProperty('boyfriend2.alpha', 1)
        setProperty('boyfriend2.x', 1950)
        setProperty('boyfriend2.y', 1050)
        doTweenX('x2', 'boyfriend2', 400, 0.8, 'cubeinout')
        doTweenY('y2', 'boyfriend2', 350, 0.8, 'cubeinout')
    end

    if curStep == 506 then
        changeLuaCharacter('boyfriend2', 'fleetway-extras')
        characterZoom('boyfriend2', 0.3)
        addEffect('boyfriend2', 'grayscale')
        setProperty('boyfriend2.x', 320)
        setProperty('boyfriend2.y', 330)
        setProperty('boyfriend2.stopIdle', true)
        playActorAnimation('boyfriend2', 'stepitup', true, false)
    end

    if curStep == 512 then
        setProperty('defaultCamZoom', 2.6)
        doTweenAlpha('dad', 'dad', 0, 0.5, 'cubeinout')
        doTweenAlpha('bf', 'boyfriend', 0, 0.5, 'cubeinout')
        setProperty('Stage.gfXOffset', getProperty('Stage.gfXOffset') + 1000)
        callScript("data/unwell/cameraFollow.lua", "setShit", {"ofs", 7, ""})

        changeLuaCharacter('boyfriend2', 'fleetway')
        characterZoom('boyfriend2', 0.3)
        addEffect('boyfriend2', 'grayscale')
        setProperty('boyfriend2.x', 400)
        setProperty('boyfriend2.y', 350)

        changeIcon('opponent', 'blantad-scream2')
        changeBFIcon('fleetway')
    end

    if curStep == 528 then
        setProperty('dad2.alpha', 0)
        setProperty('blantscream.alpha', 1)
        setProperty('defaultCamZoom', 4.2)
        callScript("data/unwell/cameraFollow.lua", "setShit", {1, 530, 680})
        callScript("data/unwell/cameraFollow.lua", "setShit", {3, 530, 680})
        cameraShakeLite = true
    end 

    if curStep == 600 then
        changeDad1Auto2('tord')
        setProperty('dad1.x', getProperty('dad.x'))
        setProperty('dad1.y', getProperty('dad.y'))
        doTweenX('dad1X', 'dad1', getProperty('dad1.x') - 300, 0.3, 'cubeinout')

        changeDadAuto2('edd-zanta', false, false)
        doTweenAngle('angol1', 'dad', 90, 0.000001)
        setProperty('dad.x', getProperty('dad.x') + 250)
        setProperty('dad.y', getProperty('dad.y') + 550)

        doTweenX('x1', 'dad', getProperty('dad.x') - 250, 0.3, 'cubeinout')
        doTweenY('y1', 'dad', getProperty('dad.y') - 550, 0.3, 'cubeinout')
        doTweenAngle('angol1', 'dad', 0, 0.3, 'cubeinout')
        changeDadIcon('tord')
        updateHealthbar(getProperty('dad1.iconColor'), '')
    end

    if curStep == 608 then
        useDoubleDadIcons = true
        setProperty('iconP2.y', getProperty('iconP2.y') + 30)  
        changeDadIcon('edd-zanta')
        updateHealthbar('', '')
    end

    if curStep == 632 then
        changeBF1Auto2('tord2')
        setProperty('boyfriend1.x', getProperty('boyfriend.x'))
        setProperty('boyfriend1.y', getProperty('boyfriend.y'))
        doTweenX('bf1X', 'boyfriend1', getProperty('boyfriend1.x') + 300, 0.3, 'cubeinout')

        changeBFAuto2('zanta', false, false)
        doTweenAngle('angol1', 'boyfriend', 90, 0.000001)
        setProperty('boyfriend.x', getProperty('boyfriend.x') - 250)
        setProperty('boyfriend.y', getProperty('boyfriend.y') + 550)

        doTweenX('x1', 'boyfriend', getProperty('boyfriend.x') + 250, 0.3, 'cubeinout')
        doTweenY('y1', 'boyfriend', getProperty('boyfriend.y') - 550, 0.3, 'cubeinout')
        doTweenAngle('angol1', 'boyfriend', 0, 0.3, 'cubeinout')
        changeBFIcon('tord2')
        updateHealthbar('', getProperty('boyfriend1.iconColor'))
    end

    if curStep == 640 then
        useDoubleBFIcons = true
        changeBFIcon('zanta')
        setProperty('iconP1.y', getProperty('iconP1.y') + 30)  
        updateHealthbar('', '')
    end

    if curStep == 696 then
        changeDadAuto2('jimunwell', false, false)
        changeDadIcon('jimunwellis')
        changeDad1Auto2('unwellis')

        setProperty('dad.stopIdle', true)
        playActorAnimation('dad', 'popin', true, false)

        setProperty('dad1.stopIdle', true)
        playActorAnimation('dad1', 'dropdown', true, false)

        setProperty('dad1.x', getProperty('gf.x'))
        setProperty('dad1.y', getProperty('gf.y'))
        setProperty('gf.alpha', 0)

        setObjectOrder('dad1', getObjectOrder('dad') - 1)

        changeBFAuto2('finn-roasting')
        changeBF1Auto2('mordecai-roasting')

        enterChar('bf1')

        setProperty('iconP2.y', getProperty('iconP2.y') - 30)  
        setProperty('iconP4.alpha', 0)
        useDoubleDadIcons = false
        setProperty('opponentIconScale', 1.2)

        callScript("data/unwell/cameraFollow.lua", "setShit", {3, 655, 655})
        callScript("data/unwell/cameraFollow.lua", "setShit", {4, 1055, 755})
    end

    if curStep == 700 then
        setProperty('dad.stopIdle', false)
        setProperty('dad1.stopIdle', false)
    end

    if curStep == 1014 then
        setProperty('dad1.stopIdle', true)
        playActorAnimation('dad1', 'dropdown', true, true)
    end

    if curStep == 688 or curStep == 600 or curStep == 632 or curStep == 504 or curStep == 704 then
        cancelTween('dadTwenY')
        cancelTween('bfTwenY')
    end

    if curStep == 688 then
        doTweenX('x1', 'dad', getProperty('dad.x') + 300, 0.3, 'cubeinout')
        doTweenX('x2', 'boyfriend', getProperty('boyfriend.x') - 300, 0.3, 'cubeinout')

        doTweenY('y1', 'dad', getProperty('dad.y') + 550, 0.3, 'cubeinout')
        doTweenY('y2', 'boyfriend', getProperty('boyfriend.y') + 550, 0.3, 'cubeinout')

        doTweenAngle('angol1', 'dad', 90, 0.3, 'cubeinout')
        doTweenAngle('angol2', 'boyfriend', -90, 0.3, 'cubeinout')
        
        exitChar('bf1')
        exitChar('dad1')
    end

    if curStep == 1022 then
        callScript("data/unwell/cameraFollow.lua", "setShit", {3, 55, 755})
        setProperty('gf.alpha', 1)
        setObjectOrder('dad1', getObjectOrder('dad') + 1)
    end

    if curStep == 1030 then
        setProperty('iconP1.y', getProperty('iconP1.y') - 30)  
        setProperty('iconP3.alpha', 0)
        useDoubleBFIcons = false
        setProperty('playerIconScale', 1.2)
        
        setProperty('defaultCamZoom', 1)
        changeDadAuto2('yuri', false, false)
        setProperty('dad.stopIdle', true)
        playActorAnimation('dad', 'breath', true, false, 4)
    end

    if curStep == 1032 then
        playActorAnimation('dad', 'breath', true, false, 28)
    end

    if curStep == 1036 then
        setProperty('dad.stopIdle', false)
        doTweenZoom('FunnyZoomin', 'camGame', 0.8, 6, 'cubeinout');
    end

    if curStep == 1088 then
        cancelTween('FunnyZoomin')
		setProperty('defaultCamZoom', 1.3);
    end

    if curStep == 1096 then
        setProperty('defaultCamZoom', 1);
    end

    if curStep == 1168 then
        changeDad1Auto2('kaguya-b-angry')
        changeBF1Auto2('chika')

        enterChar('dad1')
        enterChar('bf1')
        
        useDoubleDadIcons = true
        setProperty('iconP2.y', getProperty('iconP2.y') + 30)  
        useDoubleBFIcons = true
        setProperty('iconP1.y', getProperty('iconP1.y') + 30)  
    end

    if curStep == 1224 then
        exitChar('dad1')
        exitChar('bf1')
    end

    if curStep == 1232 then
        changeDad1Auto2('jellybean-e')
        changeBF1Auto2('mx')

        enterChar('dad1')
        enterChar('bf1')
    end

    if curStep == 1296 or curStep == 1088 then
        setProperty('boyfriend1.alpha', 0)

        if curStep == 1296 then
            setProperty('iconP1.y', getProperty('iconP1.y') - 30)  
            setProperty('iconP3.alpha', 0)
            useDoubleBFIcons = false
            setProperty('playerIconScale', 1.2)
        end
    end

    if curStep == 1312 or curStep == 1022 then
        setProperty('dad1.alpha', 0)
        setProperty('defaultCamZoom', 1.2);

        if curStep == 1312 then
            setProperty('iconP2.y', getProperty('iconP2.y') - 30)  
            setProperty('iconP4.alpha', 0)
            useDoubleDadIcons = false
            setProperty('opponentIconScale', 1.2)
        end
    end

    if curStep == 1328 then
        callScript("data/unwell/cameraFollow.lua", "setShit", {2, 855, 955})
        doTweenZoom('daFunny', 'camGame', 1.5, 1, 'cubeinout');
    end

    if curStep == 1352 then
        changeDadAuto2('coco', false, false)
        setGlobalFromScript("data/unwell/cameraFollow.lua", "stopFollow", true)
        instantSnapCam(355, 755)
    end

    if curStep == 1356 then
        setGlobalFromScript("data/unwell/cameraFollow.lua", "stopFollow", false)
        doTweenZoom('daFunny', 'camGame', 0.5, 0.5, 'cubeinout');
        setProperty('platform.alpha', 1)
        cameraShakeDX = true

        snapCam(355 + 150, 755 + 150)

        doTweenAlpha('thingTwen', 'thing', 1, 0.4)

        for i = 1,4 do
            callScript("data/unwell/cameraFollow.lua", "setShit", {i, 655, 955})
        end
     
        callScript("data/unwell/cameraFollow.lua", "setShit", {"ofs", 30, ""})
    end

    if curStep == 1488 then
        changeDad1Auto2('nagatoro')
        setObjectOrder('dad1', getObjectOrder('gf') - 1)
        setProperty('dad1.y', getProperty('dad1.y') + 1250)
        doTweenY('dad1twen', 'dad1', getProperty('dad1.y') - 1250, 4.7, 'linear')
        doTweenY('rocktween', 'rock', 1200, 4.7, 'linear')

        changeBF1Auto2('2vplus-senpai-giddy')
        setObjectOrder('boyfriend1', getObjectOrder('gf') - 1)
        setProperty('boyfriend1.y', getProperty('boyfriend1.y') + 1250)
        doTweenY('bf1twen', 'boyfriend1', getProperty('boyfriend1.y') - 1250, 4.7, 'linear')
        doTweenY('rock2tween', 'rock2', 1200, 4.7, 'linear')
    end

    if curStep == 1552 then
        setObjectOrder('dad1', getObjectOrder('dad') + 1)
        setObjectOrder('boyfriend1', getObjectOrder('boyfriend') + 1)
        useDoubleDadIcons = true
        setProperty('iconP2.y', getProperty('iconP2.y') + 30)  
        useDoubleBFIcons = true
        setProperty('iconP1.y', getProperty('iconP1.y') + 30)  

        doTweenY('rocktween', 'rock', 2400, 4.7, 'linear')
        doTweenY('rock2tween', 'rock2', 2400, 4.7, 'linear')
    end
    
    if curStep == 1632 then
        setProperty('dad1.stopIdle', true)
        setProperty('inCutscene', true)
        triggerEvent("Camera Follow Pos", 655, 855)
        setProperty('defaultCamZoom', 0.6)
        doTweenAlpha('hudFunne', 'camHUD', 0, 0.3, 'linear')
        playActorAnimation('dad1', 'hey', true, false)

        doTweenX('dadTwen', 'dad', getProperty('dad.x') - 75, 0.1, 'cubeinout')
        doTweenX('dad1Twen', 'dad1', getProperty('dad1.x') - 75, 0.1, 'cubeinout')
        doTweenX('bfTwen', 'boyfriend', getProperty('boyfriend.x') + 75, 0.1, 'cubeinout')
        doTweenX('bf1Twen', 'boyfriend1', getProperty('boyfriend1.x') + 75, 0.1, 'cubeinout')

        setProperty('boyfriend.stopIdle', true)
        playActorAnimation('boyfriend', 'huh', true, false)
    end

    if curStep == 1636 then
        playActorAnimation('boyfriend', 'good', true, false)
    end

    if curStep == 1648 then
        playActorAnimation('boyfriend', 'idle', true, false)
        setProperty('boyfriend.stopIdle', false)
        playActorAnimation('dad1', 'idle', true, false)
        setProperty('dad1.stopIdle', false)

        for i  = 1, #tweenDaStuff do
            doTweenY('twen'..i, tweenDaStuff[i], getProperty(tweenDaStuff[i]..'.y') - 2500, 1, 'quadin')
        end
    end

    if curStep == 1664 then
        cameraFade('camGame', '0xFF000000', 2)
    end
end

tweenDaStuff = {'dad', 'dad1', 'gf', 'boyfriend', 'boyfriend1', 'platform'}

daFakeYY = 955
function opponentNoteHit(i, note, noteType, isSustain, dType)

    --testing multiple characters without hardcoding

    if curStep >= 1616 and dType == 1 then
        daFakeYY = daFakeYY - 100
        
        callScript("data/unwell/cameraFollow.lua", "setShit", {1, 655, daFakeYY})
        callScript("data/unwell/cameraFollow.lua", "setShit", {3, 655, daFakeYY})

        setProperty('defaultCamZoom', getProperty('defaultCamZoom') + 0.25)

        doTweenX('dadTwen', 'dad', getProperty('dad.x') + 75, 0.1, 'cubeinout')
        doTweenX('dad1Twen', 'dad1', getProperty('dad1.x') + 75, 0.1, 'cubeinout')
        doTweenX('bfTwen', 'boyfriend', getProperty('boyfriend.x') - 75, 0.1, 'cubeinout')
        doTweenX('bf1Twen', 'boyfriend1', getProperty('boyfriend1.x') - 75, 0.1, 'cubeinout')
    end

    if curStep < 544 then
        objectPlayAnimation('blantscream', 'scream', true,  false)
    end
end

function changeDadAuto2(char, flipped, enter)

    if char == 'legacy-annie-big' then
        setPropertyFromClass('flixel.FlxG', 'save.data.poltatoPC', true)
    end

    changeDadAuto(char)

    if char == 'legacy-annie-big' then
        setPropertyFromClass('flixel.FlxG', 'save.data.poltatoPC', false)
    end

    if enter ~= false then
        enterChar('dad')
    end

    addEffect('dad', 'grayscale')
    addEffect('iconP2', 'grayscale')
    addEffect('healthBar', 'grayscale')
end

function changeBFAuto2(char, flipped, enter)
    if char == 'dad-drowning' then
        setPropertyFromClass('flixel.FlxG', 'save.data.poltatoPC', true)
    end

    changeBFAuto(char)

    if char == 'dad-drowning' then
        setPropertyFromClass('flixel.FlxG', 'save.data.poltatoPC', false)
        setProperty('boyfriend.x', getProperty('boyfriend.x') + 150)
    end

    addEffect('boyfriend', 'grayscale')
    addEffect('iconP1', 'grayscale')
    addEffect('healthBar', 'grayscale')

    if enter ~= false then
        enterChar('bf')
    end
end

function changeDad1Auto2(char, flipped)

    if char == 'legacy-annie-big' then
        setPropertyFromClass('flixel.FlxG', 'save.data.poltatoPC', true)
    end

    changeLuaCharacter('dad1', char)

    if char == 'legacy-annie-big' then
        setPropertyFromClass('flixel.FlxG', 'save.data.poltatoPC', false)
    end

    setObjectOrder('dad1', getObjectOrder('dad') + 1)
	setProperty('dad1.x', getProperty('dad1.x') - 300)
    addEffect('dad1', 'grayscale')
    changeAddedIcon('iconP4', getProperty('dad1.healthIcon'))
    addEffect('iconP4', 'grayscale')
end

function changeBF1Auto2(char, flipped)
    changeLuaCharacter('boyfriend1', char)
    setObjectOrder('boyfriend1', getObjectOrder('boyfriend') + 1)
	setProperty('boyfriend1.x', getProperty('boyfriend1.x') + 300)
    addEffect('boyfriend1', 'grayscale')
    changeAddedIcon('iconP3', getProperty('boyfriend1.healthIcon'))
    addEffect('iconP3', 'grayscale')
end

function enterChar(char)
    if char == 'dad' then
        setProperty('dad.y', getProperty('dad.y') + 600)
        doTweenY('dadTwenY', 'dad', getProperty('dad.y') - 600, 0.5, 'elasticinout')
        doTweenAngle('dadTwenAngle', 'dad', 0, 0.5, 'circinout')
    end

    if char == 'bf' then
        setProperty('boyfriend.y', getProperty('boyfriend.y') + 600)
        doTweenY('bfTwenY', 'boyfriend', getProperty('boyfriend.y') - 600, 0.5, 'elasticinout')
    end

    if char == 'dad1' then
        setProperty('dad1.y', getProperty('dad1.y') + 600)
        doTweenY('dad1TwenY', 'dad1', getProperty('dad1.y') - 600, 0.5, 'elasticinout')
    end

    if char == 'bf1' then
        setProperty('boyfriend1.y', getProperty('boyfriend1.y') + 600)
        doTweenY('bf1TwenY', 'boyfriend1', getProperty('boyfriend1.y') - 600, 0.5, 'elasticinout')
    end
end

function exitChar(char)
    if char == 'dad' then
        if curStep >= 264 and curStep < 544 then
            doTweenY('dadTwenY', 'dad', getProperty('dad.y') + 600, 0.5, 'elasticinout')
        else
            doTweenX('dadTwenX', 'dad', getProperty('dad.x') - 600, 0.5, 'quadinout')
            doTweenY('dadTwenY', 'dad', getProperty('dad.y') + 600, 0.5, 'expoinout')
            doTweenAngle('dadTwenAngle', 'dad', -90, 0.5, 'circinout')
        end
    end

    if char == 'bf' then

        if curStep >= 264 and curStep < 544 then
            doTweenY('bfTwenY', 'boyfriend', getProperty('boyfriend.y') + 600, 0.5, 'elasticinout')
        else 
            doTweenX('bfTwenX', 'boyfriend', getProperty('boyfriend.x') + 600, 0.5, 'quadinout')
            doTweenY('bfTwenY', 'boyfriend', getProperty('boyfriend.y') + 600, 0.5, 'expoinout')
            doTweenAngle('bfTwenAngle', 'boyfriend', 90, 0.5, 'circinout')
        end

    end

    if char == 'dad1' then
        if curStep >= 264 and curStep < 544 then
            doTweenY('dad1TwenY', 'dad1', getProperty('dad1.y') + 600, 0.5, 'elasticinout')
        else
            doTweenX('dad1TwenX', 'dad1', getProperty('dad1.x') - 600, 0.5, 'quadinout')
            doTweenY('dad1TwenY', 'dad1', getProperty('dad1.y') + 600, 0.5, 'expoinout')
            doTweenAngle('dad1TwenAngle', 'dad1', -90, 0.5, 'circinout')
        end      
    end

    if char == 'bf1' then
        if curStep >= 264 and curStep < 544 then
            doTweenY('bf1TwenY', 'boyfriend1', getProperty('boyfriend1.y') + 600, 0.5, 'elasticinout')
        else 
            doTweenX('bf1TwenX', 'boyfriend1', getProperty('boyfriend1.x') + 600, 0.5, 'quadinout')
            doTweenY('bf1TwenY', 'boyfriend1', getProperty('boyfriend1.y') + 600, 0.5, 'expoinout')
            doTweenAngle('bf1TwenAngle', 'boyfriend1', 90, 0.5, 'circinout')
        end

    end
end

function onTimerCompleted(t)
    if t == 'cameraShakeDisable' then
        cameraShake = false
    end
end

function onTweenCompleted(t)
    if t == 'daFunny' then
        setProperty('defaultCamZoom', getProperty('camGame.zoom'))
    end

    if t == 'FunnyZoomin2' then
        alphaOneStuff = {}
        alphaZeroStuff = {'cock', 'tordwait', 'tordBG'}
        changeObjectAlphas()
     
        changeDad1Auto2('legacy-annie-big')
        changeIcon('opponent', 'legacy-annie-big')
        setProperty('dad1.x', getProperty('dad1.x') + 880)
        setProperty('dad1.y', getProperty('dad1.y') + 100)

        setObjectOrder('dad1', getObjectOrder('gf') - 1)
        setPropertyFromClass('flixel.FlxG', 'camera.zoom', 3)
        doTweenZoom('daFunny', 'camGame', 0.9, 0.6, 'cubeinout');
        setObjectOrder('dad2', getObjectOrder('dad1') + 1)
        setObjectOrder('boyfriend2', getObjectOrder('dad1') + 1)

        for i = 1,4 do
            callScript("data/unwell/cameraFollow.lua", "setShit", {i, 610, 735})
        end
       
        callScript("data/unwell/cameraFollow.lua", "setShit", {"ofs", 10, ""})
    end
end

function addTheDamnSprites()

    makeAnimatedLuaSprite('mattreaction', 'backgrounds/eddsworld/MattReactionWithMic', -50, 600); -- this red mf
    addAnimationByPrefix('mattreaction', 'idle', 'MattReaction', 24, false)
    addLuaSprite('mattreaction', true)
    
    local anne = {'under', 'underrocks'}
    for i = 1,#anne do
        makeLuaSprite(anne[i]..'', 'backgrounds/hazy river/'..anne[i], -230, 230);
        scaleObject(anne[i]..'', 0.7, 0.7);
        addLuaSprite(anne[i]..'', false);
    end

    makeAnimatedLuaSprite('tordbot', 'backgrounds/eddsworld/TordBot', 150, 1050); -- this red mf
    addAnimationByPrefix('tordbot', 'idle', 'TordBot0', 24, true)
    addAnimationByPrefix('tordbot', 'explode', 'TordBotBlowingUp', 24, true)
    addAnimationByIndices('tordbot', 'blowidle', 'TordBotBlowingUp', '1, 2', 24)
    setScrollFactor('tordbot', 0.9, 0.9);
    scaleObject('tordbot', 1.3, 0.6);
    addLuaSprite('tordbot', false)

    makeLuaSprite('tordBG', 'backgrounds/eddsworld/TordBG', -150, 0);
    scaleObject('tordBG', 0.5, 0.5);

    makeAnimatedLuaSprite('tordwait', 'backgrounds/eddsworld/TordWait', 50, 230); -- this red mf
    addAnimationByPrefix('tordwait', 'idle', 'TordWait0', 24, false)
    scaleObject('tordwait', 0.8, 0.8);
    addLuaSprite('tordwait', true)

    makeLuaSprite('cock', 'backgrounds/eddsworld/CockPitUpClose', -80, 200);
    scaleObject('cock', 0.6, 0.6);

    makeAnimatedLuaSprite('thing', 'backgrounds/jimmy/unwell/thing', -670, 170);
    addAnimationByPrefix('thing', 'idle', 'Thing', 36, true)
    setProperty('thing.antialiasing', false)
    scaleObject('thing', 2.3, 2.3);
    addLuaSprite('thing', false)

    makeLuaSprite('rock', 'backgrounds/jimmy/unwell/rock', -500, 2520);
    setProperty('rock.antialiasing', false)
    scaleObject('rock', 2, 2);
    addLuaSprite('rock', true)

    makeLuaSprite('rock2', 'backgrounds/jimmy/unwell/rock', 1000, 2520);
    setProperty('rock2.antialiasing', false)
    scaleObject('rock2', 2, 2);
    setProperty('rock2.flipX', true)
    addLuaSprite('rock2', true)

    makeLuaSprite('platform', 'backgrounds/jimmy/unwell/platform', -500, 1170);
    setProperty('platform.antialiasing', false)
    scaleObject('platform', 3, 2);
    addLuaSprite('platform', true)
    
    addLuaSprite('tordBG', false);
    addLuaSprite('cock', true);

    makeAnimatedLuaSprite('blantscream', 'backgrounds/holofunk/russia/Blantad_Scream', 380, 500, 'sparrow')
    addAnimationByPrefix('blantscream', 'scream', 'scream', 24, false)
    addEffect('blantscream', 'grayscale')
    scaleObject('blantscream', 0.3, 0.3)
    addLuaSprite('blantscream', true);

    alphaZeroStuff = {'blantscream', 'platform', 'thing', 'cock', 'tordwait', 'tordBG', 'tordbot', 'underrocks', 'under', 'mattreaction'}

    for i = 1, #alphaZeroStuff do
        addEffect(alphaZeroStuff[i], 'grayscale')
    end
    changeObjectAlphas()
end

function instantSnapCam(x, y)
	snapCam(x, y)
	triggerEvent("Camera Follow Pos", x, y)
end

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

function removeShit(tag, key)
	if tag == 'sound' then
		removeCurrentTrackedSound(key)
		doFunction('uncacheSound', key)
	else
		removeCurrentTrackedAsset(key)
		doFunction('uncacheImage', key)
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
