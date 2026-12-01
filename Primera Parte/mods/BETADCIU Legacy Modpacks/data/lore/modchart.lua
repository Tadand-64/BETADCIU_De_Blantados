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

phoneStuff = {'boyfriend1', 'hungrybg', 'bandubg'}

function onCreate()

    addTheDamnSprites()
   -- removeShit("sound", 'mods/BETADCIU/songs/lore/Inst.ogg')

    fadeCam('other', '0xff000000', 1, true, true)

    makeLuaCharacter('boyfriend1', 'julian-hungry', true, false)
	setProperty('boyfriend1.x', getProperty('boyfriend1.x') + 200)

    for i = 1,3 do
        setProperty(phoneStuff[i]..'.alpha', 0)
    end

    if getPropertyFromClass('PlayState', 'showCutscene') == true then
        setProperty('stopCountdown', true)
        startVideo('shiftcomplete')

        addTheCustomNightMenu()
    end 
end

triggeredCutscene = false

function onVideoCompleted(tag)

    if tag == 'shiftcomplete' then
        setProperty('stopCountdown', false)
        startCountdown('var');
    end
end

function onStartCountdown()

    if getPropertyFromClass('PlayState', 'showCutscene') == true then
        cameraFade('other', '0xff000000', 1, true, true)
        --snapCam(650, 300)
    end
end

local defaultHudX = 0
local defaultHudY = 0

local defaultWindowX = 0
local defaultWindowY = 0

local lastStep = 0
local mustHit = false
daID = 'hungrybg'
multiplier = 1
notFreddy = true

camZoomBuff = 0

zooms2 = {274, 278, 290, 291, 304, 306, 308, 312, 314, 316, 338, 342, 354, 355, 368, 370, 372, 376, 378, 380, 402, 406, 1298, 1302, 1314, 1315, 1328, 1330, 1332, 1336, 1338, 1340, 1362, 1366, 1378, 1379, 1392, 1394, 1396, 1400, 1402, 1404}
zooms22 =  {1426, 1430, 1938, 1942, 1954, 1955, 1968, 1970, 1972, 1976, 1980, 1982, 2002, 2006, 2018, 2019, 2032, 2034, 2036, 2040, 2042, 2044, 2066, 2070}
zooms4 = {272, 276, 336, 340, 400, 404, 1296, 1300, 1360, 1364, 1424, 1428, 1936, 1940, 2000, 2004, 2064, 2068}

--idk if this works but it's worth a shot. EDIT: It worked lol
switchSteps = {256, 384, 512, 768, 896, 1024, 1280, 1408, 1664, 1920, 2180, 2600} 
dadSwitch = {'daidem', 'spooky', 'kou', '2vplus-senpai-angry', 'hatkid', 'soul-eggman', 'nene2', 'pinkie-p', 'natsuki', 'zardy', 'coco', 'coco'}
bfSwitch = {'psychic', 'lila', 'void', 'mom', 'robo', 'beast-sonic', 'uberkid', 'twilight-p', 'yuri-crazy','starecrown', 'bf-aloe', 'bf-aloe'}
xxSwitch = {600, 600, 600, 550, 600, 600, 600, 600, 600, 600, 600, 600, 600}
yySwitch = {350, 500, 500, 370, 500, 350, 500, 500, 420, 350, 350, 350, 350}
xx2Switch = {850, 850, 850, 850, 850, 850, 850, 850, 850, 850, 850, 850, 850}
yy2Switch = {340, 390, 390, 340, 490, 340, 490, 490, 390, 340, 450, 490, 340}

function table.contains(table, element)
    for _, value in pairs(table) do
      if value == element then
        return true
      end
    end
    return false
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

function onStepHit (step)

    if curStep >= 240 and curStep < 256 and curStep % 4 == 0 then
        addCamZoom(0.02 + camZoomBuff)
        addHudZoom(0.03)
        if camZoomBuff == 0.06 then
            camZoomBuff = 0
        else
            camZoomBuff = camZoomBuff + 0.02
        end
    end

    if table.contains(zooms4, curStep) then
        addCamZoom(0.04)
        addCamZoom(0.03)
    end

    if table.contains(zooms2, curStep) or table.contains(zooms22, curStep) then
        addCamZoom(0.02)
        addCamZoom(0.03)
    end

    if curStep == 912 or curStep == 914 or curStep == 916 then
        addCamZoom(0.02)
        addCamZoom(0.03)
    end

    if curStep == 1536 or curStep == 1600 or curStep == 1664 or curStep == 1728 then
        shakeCam(0.005, 2.15)
        shakeHUD(0.01, 2.15)
    end

    if curStep == 1536 then
        changeBFAuto('twilight-p-sad')
        changeBF1Character('freddy-beatbox', 1070, 370)
        setObjectOrder('boyfriend1', getObjectOrder('boyfriend') - 1)
        setProperty('boyfriend1.alpha', 0)
        doTweenAlpha('bf1TwenAlpha', 'boyfriend1', 0.5, 0.5, 'linear')
        notFreddy = false

    end

    if curStep == 1664 then
        setProperty('boyfriend1.alpha', 0)
        notFreddy = true
        setObjectOrder('boyfriend1', getObjectOrder('bandubg') + 1)
    end

    if curStep == 1672 then
        playBFSing = true
    end

    if curStep == 1784 or curStep == 1786 or curStep == 1788 or curStep == 1789 or curStep == 1790 or curStep == 1791 then
        playActorAnimation('boyfriend1', 'singUP', true, false)
        addCamZoom(0.015)
        addCamZoom(0.03)
    end

    if curStep == 1784 then
        setProperty('boyfriend1.alpha', 1)
        changeBF1Character('phoneguy', 1100, 280)
        playActorAnimation('boyfriend1', 'call in', true, false)
    end

    if curStep == 1928 then
        playActorAnimation('boyfriend1', 'call out', true, false)
        stopIdle('boyfriend1', true)
        runTimer('invisible', 0.3)
    end

    if curStep == 2040 or curStep == 2360 then
        openPhone()
    end

    if curStep == 2044 then
        doTweenAlpha('bye', 'dad', 0, 0.2, 'linear')
        setProperty('ronald.alpha', 1)
        doTweenX('ronald', 'ronald', 120, 0.5, 'quadinout')
    end

    if curStep == 2048 then
        setProperty('ronald.alpha', 0)
        changeDadAuto('ronald')
        updateHealthbar('', getProperty('boyfriend1.iconColor'))
    end

    if curStep == 2184 then
        closePhone()
    end

    if curStep == 2432 then
        updateHealthbar('', '')
        changeBFIcon('aloe-bandu')
    end

    if curStep == 2448 then
        cameraFade('hud', '0xff000000', 1, true, false)
    end

    -- oop we turned it into a betadciu lol

    for i = 1,#switchSteps do
        if curStep == switchSteps[i] then      
            changeDadAuto(dadSwitch[i])
            changeBFAuto(bfSwitch[i])

            callScript("data/lore/cameraFollow.lua", "setShit", {1, xxSwitch[i], yySwitch[i]})
            callScript("data/lore/cameraFollow.lua", "setShit", {2, xx2Switch[i], yy2Switch[i]})
        end

        if curStep >= switchSteps[i] and curStep < switchSteps[i + 1] then
            if getProperty('dad.curCharacter') == dadSwitch[i] or getProperty('dad.curCharacter') == 'ronald' then

            else
                changeDadAuto(dadSwitch[i])
                changeBFAuto(bfSwitch[i])

                callScript("data/lore/cameraFollow.lua", "setShit", {1, xxSwitch[i], yySwitch[i]})
                callScript("data/lore/cameraFollow.lua", "setShit", {2, xx2Switch[i], yy2Switch[i]})
            end
        end

        if curStep == switchSteps[i] - 16 then
            fadeThing()
        end
    end
end

function opponentNoteHit(i, note, noteType, isSustain, dType)

    if getProperty('health') > 0.1 and not isSustain then -- making this health drain more fair    
        setProperty('health',  getProperty('health') - 0.03);
    end

    if getProperty('dad.curCharacter') == 'daidem' then
        shakeCam(0.005, 0.1)
    end

end

daStage = 'hungrybg'

function openPhone()
   
    if curStep >= 2040 and curStep < 2184 then
        changeBF1Character('julian-hungry', 1500, 100)     
    else
        changeBF1Character('bandu', 1150, 280)   
    end

    updateHealthbar('', getProperty('boyfriend1.iconColor'))

    for i = 1,2 do
        setProperty(phoneStuff[i]..'.alpha', 0)
        setProperty(phoneStuff[i]..'.scale.x', 0.1)
        setProperty(phoneStuff[i]..'.scale.y', 0.1)
    end

    if getProperty('boyfriend1.curCharacter') == 'julian-hungry' then
        daStage = 'hungrybg'
        setProperty('boyfriend1.y', 830)
    else
        daStage = 'bandubg'
        setProperty('boyfriend1.y', 230)
    end
    
    setProperty(daStage..'.y', 430)
   
    runTimer('showup', 0.1)
    doTweenY('daStage', daStage, 325, 0.5, 'linear')
    doTweenX('tweendaStageScale', daStage..'.scale', 0.8, 0.5, 'elasticinout')
    doTweenY('tweendaStageScaleY', daStage..'.scale', 0.8, 0.5, 'elasticinout')

    if getProperty('boyfriend1.curCharacter') == 'julian-hungry' then
        doTweenY('bf1Twen', 'boyfriend1', 880, 0.5, 'linear')
        doTweenX('tweenbf1Scale','boyfriend1'..'.scale', 1, 0.5, 'elasticinout')
        doTweenY('tweenbf1ScaleY','boyfriend1'..'.scale', 1, 0.5, 'elasticinout')
    else
        doTweenY('bf1Twen', 'boyfriend1', 280, 0.5, 'linear')
        doTweenX('tweenbf1Scale','boyfriend1'..'.scale', 0.7, 0.5, 'elasticinout')
        doTweenY('tweenbf1ScaleY','boyfriend1'..'.scale', 0.7, 0.5, 'elasticinout')
    end
end 

function closePhone()
    runTimer('invisible', 0.3)
    doTweenY('hungrybg', 'hungrybg', 350, 0.5, 'linear')
    doTweenY('bf1Twen', 'boyfriend1', 830, 0.5, 'linear')
    doTweenX('tweendaStageScale', 'hungrybg'..'.scale', 0.1, 0.5, 'elasticinout')
    doTweenY('tweendaStageScaleY', 'hungrybg'..'.scale', 0.1, 0.5, 'elasticinout')
    doTweenX('tweenbf1Scale','boyfriend1'..'.scale', 0.1, 0.5, 'elasticinout')
    doTweenY('tweenbf1ScaleY','boyfriend1'..'.scale', 0.1, 0.5, 'elasticinout')
end

function onEndSong()

    if getPropertyFromClass('PlayState', 'showCutscene') == true then
        doCustomNightMenu()
        return Function_Stop
    end
end

function doCustomNightMenu()
    setProperty('camZooming', false)
    setProperty('menu.alpha', 1)
    fadeCamPsych('hud', '0xFF000000', 1, true, true)
    playSound('custom_menu', 1, 'custommenu')
    pauseSound('custommenu')
    soundFadeIn('custommenu', 1, 1)
    runTimer('nope', 2)
end

function onTimerCompleted(tag, loops, loopsLeft)
    if tag == 'nope' then
        setProperty('blue.alpha', 1)
        setProperty('nah.alpha', 1)

        runTimer('nope2', 1.5)
    end

    if tag == 'nope2' then
        fadeCamPsych('hud', '0xFF000000', 1, false, true)
        runTimer('nope3', 0.5)
    end

    if tag == 'nope3' then
        stopSound('custommenu')
        endSong('potato')
    end

    if tag == 'invisible' then    
        for i = 1,2 do
            setProperty(phoneStuff[i]..'.alpha', 0)
        end
        setProperty('boyfriend1.stopIdle', false)
        playBFSing = true

        if getProperty('boyfriend1.curCharacter') == 'julian-hungry' then
            phoneStuff = {'boyfriend1', 'bandubg'}
        end
    end

    if tag == 'showup' then
        for i = 1,2 do
            setProperty(phoneStuff[i]..'.alpha', 1)
        end

        if curStep >= 2040 and curStep < 2184 then
            changeBFIcon('julian')  
        else
            changeBFIcon('bandu')     
        end

    end

    if tag == 'fadeTimer' then
        cameraFade('hud', '0xff000000', 1, true, true)
    end
end

function fadeThing()
    cameraFade('hud', '0xff000000', 1.2, true, false)
    runTimer('fadeTimer', 1.2)
end

function changeBF1Character(char, x, y)
    changeLuaCharacter('boyfriend1', char)
    setProperty('boyfriend1.x', x)
    setProperty('boyfriend1.y', y)
    changeBFIcon(getProperty('boyfriend1.healthIcon'))
    updateHealthbar('', getProperty('boyfriend1.iconColor'))
end

function addTheDamnSprites()
    makeLuaSprite('hungrybg', 'backgrounds/FNAF/ourple/hungrybg', 1100, 325);
    scaleObject('hungrybg', 0.9, 0.9, false)
    addLuaSprite('hungrybg', true)

    makeLuaSprite('bandubg', 'backgrounds/FNAF/ourple/bandubg', 1100, 325);
    scaleObject('bandubg', 0.9, 0.9, false)
    addLuaSprite('bandubg', true)

    makeLuaSprite('ronald', 'backgrounds/FNAF/ourple/ronald', -680, 215);
    scaleObject('ronald', 1.2, 1.2, false)
    addLuaSprite('ronald', true)
    setProperty('ronald.alpha', 0)
end

function addTheCustomNightMenu()
    makeLuaSprite('menu', 'backgrounds/FNAF/ourple/customnightmenu', 0, 0);
    setObjectCamera('menu', 'hud')
    addLuaSprite('menu', true)
    setProperty('menu.alpha', 0)

    makeLuaSprite('blue', '', 0, 0);
    makeGraphic('blue', 720, 240, '0xFF0000AF')
    setActorScreenCenter('blue')
    setObjectCamera('blue', 'hud')
    addLuaSprite('blue', true)
    setProperty('blue.alpha', 0)

    makeLuaText('nah', "Yeah this isn't a real menu.", 0, 0, 0)
    setTextSize('nah', 32)
    setProperty('nah.font', 'Pixel Arial 11 Bold')
    setProperty('nah.borderSize', 0)
    screenCenter('nah')
    addLuaText('nah')
    setProperty('nah.alpha', 0)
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
