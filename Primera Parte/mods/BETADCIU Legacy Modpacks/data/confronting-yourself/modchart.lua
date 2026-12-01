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
-- fix Reworked: characterZoom exige número y nombres válidos ('bf' no existe, es 'boyfriend')
do
	local cz = characterZoom
	if cz and not __CZ_FIXED then
		__CZ_FIXED = true
		characterZoom = function(id, z, ...)
			if id == 'bf' then id = 'boyfriend' end
			z = tonumber(z) or 1
			local js = getProperty(id .. '.jsonScale')
			if type(js) == 'number' and js >= 3 then -- personajes pixel (senpai, etc.): evitar tamaño gigante
				local k = 1.1
				local fw, fh = getProperty(id .. '.frameWidth'), getProperty(id .. '.frameHeight')
				if type(fw) == 'number' and type(fh) == 'number' then
					local ox, oy = fw * js * z * (1 - k), fh * js * z * (1 - k)
					setProperty(id .. '.x', getProperty(id .. '.x') + ox / 2 + 130)
					setProperty(id .. '.y', getProperty(id .. '.y') + oy + 250)
				end
				z = z * k
			end
			return cz(id, z, ...)
		end
	end
end


invisStuff = {'exe', 'sonic', 'boyfriend1', 'dad1', 'dadJump', 'shaya'}

function start (song)

    makeLuaCharacter('dad1', 'senpai', false, false)
	setProperty('dad1.x', getProperty('dad1.x') + 200)
    setObjectOrder('dad1', getObjectOrder('dad') - 1)

    makeLuaCharacter('boyfriend1', 'senpai', true, false)
	setProperty('boyfriend1.x', getProperty('boyfriend1.x') + 200)
    setObjectOrder('boyfriend1', getObjectOrder('boyfriend') - 1)

    addTheDamnSprites()

    for i = 1, #invisStuff do
        setProperty(invisStuff[i]..'.alpha', 0)
    end
 
    setProperty('disableSenTanIcons', true)
    snapCam(xx + 200, yy - 50)
    setProperty('camFollow.x', xx)
    setProperty('camFollow.y', yy)
    stopFollow = false
end

tops = {'top1', 'top2', 'top3', 'top4', 'topSonic'}
chars = {'dad', 'boyfriend', 'dad1', 'boyfriend1', 'sonic'}

function addTheDamnSprites()
    makeAnimatedLuaSprite('shaya', 'characters/b3_gf_phase_3', -530, 80)
    scaleObject('shaya', 0.85, 0.85)
	addAnimationByPrefix('shaya', 'idle', 'GF_Idle', 24, true)
	objectPlayAnimation('shaya', 'idle',false)
    setProperty('shaya.x', -345)
    setProperty('shaya.y', -18)
    addLuaSprite('shaya', true)

    makeAnimatedLuaSprite('exe', 'characters/exe-cys', -530, 80)
    scaleObject('exe', 0.9, 0.9)
	addAnimationByPrefix('exe', 'idle', 'exe Idle', 24, true)
	objectPlayAnimation('exe', 'idle',false)
    addLuaSprite('exe', true)

    makeAnimatedLuaSprite('sonic', 'characters/sonic-cys', 400, 220)
    scaleObject('sonic', 0.9, 0.9)
	addAnimationByPrefix('sonic', 'idle', 'sonic Idle', 24, true)
    addAnimationByPrefix('sonic', 'idle-alt', 'sonic alt', 24, true)
	objectPlayAnimation('sonic', 'idle',false)
    addLuaSprite('sonic', true)

    for i = 1, #tops do
        if i == 5 then
            makeAnimatedLuaSprite(tops[i], 'backgrounds/sonic/exe/cys/tops', 1650, 860)
        else
            makeAnimatedLuaSprite(tops[i], 'backgrounds/sonic/exe/cys/tops', -1000, 600)
        end

        addAnimationByPrefix(tops[i], 'spin', 'spin', 30, true)
        scaleObject(tops[i], 8, 8)
        addLuaSprite(tops[i], false)
        setObjectOrder(tops[i], getObjectOrder(chars[i]) + 1)
        setProperty(tops[i]..'.antialiasing', false)
        setProperty(tops[i]..'.offset.x', 10)
        setProperty(tops[i]..'.offset.y', -5)
    end

    makeLuaSprite('dadJump', 'backgrounds/sonic/exe/JUMPSCARES/dad', 0, 0)
    setObjectCamera('dadJump', 'camOther')
    addLuaSprite('dadJump', true)

end

local defaultHudX = 0
local defaultHudY = 0

xx = 250;
yy = 400;
xx2 = 490;
yy2 = 420;
ofs = 50;
local mustHit = false

local dadY = 0
local name = ''
local doLaugh = false
cameraShake = false

function update (elapsed)
    if cameraShake == true then
        shakeCam(0.005, 0.1)
    end

    -- los Sonic/Exe de fondo solo aparecen en la intro; despues de los cambios de personaje se ocultan
    if curStep >= 256 or getProperty('dad.curCharacter') == 'exe-cys' then
        setProperty('exe.alpha', 0)
    else
        setProperty('exe.alpha', 1)
    end

    if curStep >= 256 or getProperty('boyfriend.curCharacter') == 'sonic-cys' then
        setProperty('sonic.alpha', 0)
    else
        setProperty('sonic.alpha', 1)
    end

    if getProperty('iconP1.animation.name') == 'question' then
        setProperty('iconP1.flipX',  true)
    else
        setProperty('iconP1.flipX',  false)
    end

    if (getProperty('dad.animation.name') == 'idle' or getProperty('dad.animation.name') == 'danceRight') and (getProperty('dad1.animation.name') == 'idle' or getProperty('dad1.animation.name') == 'danceRight') and mustHit == false and stopFollow == false then
        setCamFollow(xx, yy)
    end

    if (getProperty('boyfriend.animation.name') == 'idle' or getProperty('boyfriend.animation.name') == 'danceRight') and (getProperty('boyfriend1.animation.name') == 'idle' or getProperty('boyfriend1.animation.name') == 'danceRight') and mustHit == true and stopFollow == false then
        setCamFollow(xx2, yy2)
    end
end

function beatHit (beat)

end

function stepHit (step)

    if curStep == 1 then -- for testing
      
    end

    if curStep == 64 then
        changeDadCharacter('demoman-running', -2500, 100)
        changeDadIcon('exe-cys')
        updateHealthbar('FF280073', '')

        if getPropertyFromClass('flixel.FlxG', 'save.data.poltatoPC') then
            setProperty('dad.x', getProperty('dad.x') + 100)
            setProperty('dad.y', getProperty('dad.y') + 170)
        end
        setProperty('exe.alpha', 1)
    end

    if curStep == 96 then
        doTweenX('dadTwen', 'dad', -400, 1.7)
        doTweenX('exeTwen', 'exe', -730, 2)
    end

    if curStep == 128 then
        setProperty('sonic.alpha', 1)
        changeDadIcon('demoman2')    
        changeBoyfriendCharacter('bf-running', -2000, 400)
        updateHealthbar('', 'FF6464FF')
        changeBFIcon('sonic-cys')     

        if getPropertyFromClass('flixel.FlxG', 'save.data.poltatoPC') then
            setProperty('boyfriend.x', getProperty('boyfriend.x') + 100)
            setProperty('boyfriend.y', getProperty('boyfriend.y') + 170)
        end
    end

    if curStep == 160 then
        playBGAnimation('sonic', 'idle-alt', true, false)
        doTweenX('sonicTwen', 'sonic', 600, 2)
        doTweenX('bfTwen', 'boyfriend', 500, 2)
    end

    if curStep == 192 then
        playBGAnimation('sonic', 'idle', true, false)
        changeBFIcon('bf')
        updateHealthbar('', '')
    end

    if curStep == 208 then
        stopFollow = true
        setCamFollow(xx-150, yy-50)
        setProperty('defaultCamZoom', 1.2)
    end

    if curStep == 224 or curStep == 992 then
        flashCam(255, 0, 0, 2, true)
        cameraShake = true
        playDadSing = false
        doLaugh = true
    end

    if curStep == 256 then --part 1
        setProperty('defaultCamZoom', 0.75)
        cameraShake = false
        playDadSing = true
        stopFollow = false
        doLaugh = false
        doTweenX('bfTwen', 'boyfriend', 2300, 0.4)
        doTweenX('dadTwen', 'dad', 1500, 0.4)
        playActorAnimation('boyfriend', 'idle', true, false)
    end

    if curStep == 256 then -- part 2
        setupCharacterAuto('dad1', 'mordecai-pibby', -1250, -100)
        fireTops(11)
        setupCharacterAuto('boyfriend1', 'benson', -1250, -120)
        fireTops(12)
        setProperty('dad1.alpha', 1)
        setProperty('boyfriend1.alpha', 1)
        changeBFIcon('benson')
        changeDadIcon('mordecai-pibby')
        updateHealthbar(getProperty('dad1.iconColor'), getProperty('boyfriend1.iconColor'))
    end

    if curStep == 312 then
        moveTops(11)
        moveTops(12)
    end

    if curStep == 320 then
        setupCharacterAuto('dad', 'dust-sans', -1470, -120)
        setupCharacterAuto('bf', 'chara', -1200, 150)
        fireTops(1)
        fireTops(2)
    end

    if curStep == 376 or curStep == 440 or curStep == 760 or curStep == 896 or curStep == 1528 or curStep == 1784 then
        moveTops(1)
        moveTops(2)
    end

    if curStep == 384 then
        setupCharacterAuto('dad', 'spongebob-pibby', -1250, -50)
        fireTops(1)
        setupCharacterAuto('bf', 'spong', -1300, 50)
        fireTops(2)
    end

    if curStep == 448 then
        setupCharacterAuto('dad', 'gold-side', -1100, 0)
        characterZoom('dad', 0.9)
        doTweenX('dadTwen', 'dad', getProperty('dad.x') + 950, 0.4, 'elasticinout')
        setupCharacterAuto('bf', 'bf-gold', -1150, 170)
        fireTops(2)
    end

    if curStep == 504 then
        moveTops(2)
        doTweenX('dadTwen', 'dad', getProperty('dad.x') + 1800, 0.4, 'quadinout')
    end

    if curStep == 512 then
        setupCharacterAuto('dad', 'bf-sticky', -1050, 200)
        fireTops(13)
        setupQuestionMark('bf')
    end

    if curStep == 632 then
        moveTops(13)
    end

    if curStep == 640 then
        setupCharacterAuto('dad', 'dorkly-sonic', -1200, 100)
        fireTops(1)
        setupCharacterAuto('bf', 'dorkly-tails', -1150, 200)
        fireTops(2)
    end

    if curStep == 768 then
        setupCharacterAuto('dad', 'dad', -1150, -120)
        fireTops(1)
        setupCharacterAuto('bf', 'senpai-angry', -1180, -70)
        fireTops(2)
        setProperty('dadJump.alpha', 1)
        doTweenAlpha('dadJumpTwen', 'dadJump', 0, 1.5)
    end

    if curStep == 912 then
        setupCharacterAuto('dad', 'fleetway', -1350, -100)
        setupCharacterAuto('bf', 'lunatic', -1480, -230)
        doTweenX('dadTwen', 'dad', getProperty('dad.x') + 1050, 0.4, 'elasticinout')
        doTweenX('boyfriendTwen', 'boyfriend', getProperty('boyfriend.x') + 1700, 0.4, 'elasticinout')
    end

    if curStep == 976 then
        stopFollow = true
        setCamFollow(xx-100, yy-100)
        setProperty('defaultCamZoom', 1.2)
    end

    if curStep == 1024 then -- part 1
        playDadSing = true
        cameraShake = false
        stopFollow = false
        doLaugh = false
        flashCam(255, 255, 255, 0.4, true)
        setProperty('defaultCamZoom', 0.75)
        playSound('spin', 1)
        playActorAnimation('boyfriend', 'singRIGHT', true, false)
        setProperty('boyfriend.flipX', true)
        doTweenX('dadTwen', 'dad', getProperty('dad.x') + 1800, 0.4, 'quadinout')
        doTweenX('bfTwen', 'boyfriend', getProperty('boyfriend.x') + 1800, 0.4, 'quadinout')
    end

    if curStep == 1024 then --part 2
        setupCharacterAuto('dad1', 'TDoll', -1250, 200)
        doTweenX('dad1Twen', 'dad1', getProperty('dad1.x') + 950, 0.4, 'elasticinout')
        setupCharacterAuto('boyfriend1', 'ron-3d', -1350, -200)
        doTweenX('bf1Twen', 'boyfriend1', getProperty('boyfriend1.x') + 1700, 0.4, 'elasticinout')
        changeBFIcon('ron-3d')
        changeDadIcon('tdoll')
        updateHealthbar(getProperty('dad1.iconColor'), getProperty('boyfriend1.iconColor'))
        setProperty('exe.x', -730)
        doTweenX('exeTwen', 'exe', -50, 8)
        setProperty('sonic.x', 600)
    end

    if curStep == 1056 then
        changeDadCharacter('TDoll', getProperty('dad1.x'), getProperty('dad1.y'))
        changeBoyfriendCharacter('ron-3d', getProperty('boyfriend1.x'), getProperty('boyfriend1.y'))
        characterZoom('dad', 0.8)
        characterZoom('boyfriend', 0.8)
        setProperty('dad1.alpha', 0)
        setProperty('boyfriend1.alpha', 0)
    end

    if curStep == 1152 then
        playBGAnimation('sonic', 'idle-alt', true, false)
    end

    if curStep == 1272 then
        doTweenX('dadTwen', 'dad', getProperty('dad.x') + 1800, 0.4, 'quadinout')
        doTweenX('bfTwen', 'boyfriend', getProperty('boyfriend.x') + 1800, 0.4, 'quadinout')
    end

    if curStep == 1280 then
        setupCharacterAuto('boyfriend', 'ski', -1150, 160)
        characterZoom('boyfriend', 0.7)
        fireTops(2)
        setupQuestionMark('dad')
        doTweenX('exeTwen', 'exe', -730, 8)
    end

    if curStep == 1376 then
        setupCharacterAuto('dad', 'sky-mad', -1230, 10)
        fireTops(1)
    end

    if curStep == 1408 then
        playBGAnimation('sonic', 'idle', true, false)
    end

    if curStep == 1536 then
        setupCharacterAuto('dad', 'pico', -1230, 150)
        fireTops(1)
        setupCharacterAuto('boyfriend', 'nene2', -1200, 160)
        fireTops(2)
        doTweenAngle('camAngol', 'camGame', -3, 5)
        doTweenX('sonicTwen', 'sonic', -50, 16, 'linear')
    end

    if curStep == 1792 then
        setupCharacterAuto('dad', 'shaya-vampire', -1400, -70)
        characterZoom('dad', 0.85)
        doTweenX('Twen', 'dad', getProperty('dad.x') + 950, 0.4, 'elasticinout')
        setupCharacterAuto('boyfriend', 'bf-gf-lullaby', -1180, 110)
        fireTops(2)
        doTweenX('sonicTwen', 'sonic', 620, 13, 'linear')
        playBGAnimation('sonic', 'idle-alt', true, false)
    end

    if curStep == 1996 then
        doTweenX('topSonicTwen', 'topSonic', 930, 0.1, 'linear')
    end

    if curStep == 2000 then
        doTweenY('floorTwen', 'floor', 700, 5, 'quadOut')
        doTweenY('mountainsTwen', 'mountains', 600, 5, 'quadOut')
        doTweenY('bgTwen', 'bg', -100, 5, 'quadOut')
        doTweenY('sonicTwen', 'sonic', 160, 5, 'quadOut')
        doTweenY('topSonicTwen', 'topSonic', 800, 5, 'quadOut')
        stopFollow = true
        setCamFollow(xx-50, yy-100)
        tweenCamZoom(1.2, 3, setProperty('defaultCamZoom', 1.2))     
    end

    if curStep == 2016 then
        flashCam(255, 0, 0, 2, true)
        cameraShake = true     
    end

    if curStep == 2040 then
        playDadSingReal = false
        playDadSing = false
        playBFSingReal = false
        setProperty('dad.specialAnim', true)
        setProperty('dad.x', getProperty('dad.x') + 200)
        playActorAnimation('dad', 'bite', true, false)
    end

    if curStep == 2048 then -- part 1. only one more part 1 after this for the rushia laugh.
        playDadSingReal = true
        playBFSingReal = true
        cameraShake = false
        stopFollow = false
        doLaugh = false -- in case I was skipping
        setProperty('defaultCamZoom', 0.75)
        setProperty('shaya.alpha', 1)
        doTweenX('shayaTwen', 'shaya', -345 + 1800, 0.4, 'quadinout')
        moveTops(2)
    end

    if curStep == 2048 then -- part 2
        setupCharacterAuto('dad', 'blantad-wire', -1100, 30)
        doTweenX('dadTwen', 'dad', getProperty('dad.x') + 650, 0.4, 'elasticinout')
        setupCharacterAuto('dad1', 'taeyai-fly', -1200, -50)
        doTweenX('dad1Twen', 'dad1', getProperty('dad1.x') + 950, 0.4, 'elasticinout')
        setupQuestionMark('bf')
        changeDadIcon('blantad-taeyai-evil')
    end

    if curStep == 2112 then
        setupCharacterAuto('boyfriend1', 'neonight', -1300, -30)
        setupCharacterAuto('boyfriend', 'lylace', -1200, -50)
        fireTops(4)
        fireTops(6)
        changeBFIcon('neonight-lylace')
    end

    if curStep == 2168 then
        doTweenX('dadTwen', 'dad', getProperty('dad.x') + 1800, 0.4, 'quadinout')
        doTweenX('dad1Twen', 'dad1', getProperty('dad1.x') + 1800, 0.4, 'quadinout')
        moveTops(4)
        moveTops(6)
    end

    if curStep == 2176 then
        setupCharacterAuto('dad1', 'bf-nene-scream', -1170, 90)
        setupCharacterAuto('dad', 'tankman', -1190, 40)
        fireTops(3)
        fireTops(5)
        setupCharacterAuto('boyfriend1', 'impostor', -1350, 190)
        setupCharacterAuto('boyfriend', 'cheeky-gun', -1070, 250)
        fireTops(4)
        fireTops(6)
        changeDadIcon('tankman-nenechi')
        changeBFIcon('cheeky-impostor')
    end

    if curStep == 2416 then
        moveTops(3)
        moveTops(5)
        setupQuestionMark('dad')
    end

    if curStep == 2424 then
        setupCharacterAuto('dad1', 'rushia', -1270, 70)
        setupCharacterAuto('dad', 'sunday', -1130, 90)
        changeDadIcon('sunday-rushia')
        fireTops(3)
        fireTops(5)
        moveTops(4)
        moveTops(6)
    end

    if curStep == 2432 then
        setupCharacterAuto('boyfriend1', 'sasha', -1320, -100)
        setupCharacterAuto('boyfriend', 'tom-c', -1200, -60)
        changeBFIcon('tom-sasha')
        fireTops(4)
        fireTops(6)
    end

    if curStep == 2560 then
        stopFollow = true
        cameraShake = true    
        setCamFollow(xx-150, yy-50)
        tweenCamZoom(1.3, 0.5, setProperty('defaultCamZoom', 1.3))
        flashCam(255, 255, 255, 0.4, true)
    end

    if curStep == 2584 then
        stopFollow = false
        cameraShake = false
        setProperty('defaultCamZoom', 0.75)
        moveTops(3)
        moveTops(5)
        moveTops(4)
        moveTops(6)
    end

    if curStep == 2592 then
        setupCharacterAuto('dad', 'darle', -1150, 10)
        fireTops(1)
        setupCharacterAuto('bf', 'arle', -1190, 10)
        fireTops(2)
    end

    if curStep == 2648 or curStep == 2776 then
        moveTops(1)
        moveTops(2)
    end

    if curStep == 2656 then
        setupCharacterAuto('dad', 'mad-sit', -1220, 130)
        fireTops(14)
        setupCharacterAuto('bf', 'bf-sharv', -1340, 150)
        characterZoom('bf', 0.7)
        fireTops(2)
    end

    if curStep == 2712 then
        moveTops(14)
        moveTops(2)
    end

    if curStep == 2720 then
        setupCharacterAuto('dad', 'selever', -1220, -140)
        characterZoom('dad', 0.7)
        fireTops(1)
        setupCharacterAuto('bf', 'selene', -1220, -90)
        characterZoom('boyfriend', 0.7)
        fireTops(2)
    end

    if curStep == 2784 then
        setupCharacterAuto('dad', 'jack', -1060, 60)
        fireTops(1)
        setupCharacterAuto('bf', 'henry-angry', -1060, 100)
        characterZoom('boyfriend', 0.9)
        fireTops(2)
    end

end

function moveTops(top)

    if top == 1 then
        doTweenX('topTwen1', 'top1', 1750, 0.4, 'quadinout')
        doTweenX('dadTwen', 'dad', getProperty('dad.x') + 1800, 0.4, 'quadinout')
    end

    if top == 2 then
        doTweenX('topTwen2', 'top2', 2500, 0.4, 'quadinout')
        doTweenX('bfTwen', 'boyfriend', getProperty('boyfriend.x') + 1800, 0.4, 'quadinout')
    end

    if top == 3 then
        doTweenX('topTwen3', 'top3', 1750, 0.4, 'quadinout')
        doTweenX('dad1Twen', 'dad1', getProperty('dad1.x') + 1800, 0.4, 'quadinout')
    end

    if top == 4 then
        doTweenX('topTwen4', 'top4', 2350, 0.4, 'quadinout')
        doTweenX('bf1Twen', 'boyfriend1', getProperty('boyfriend1.x') + 1800, 0.4, 'quadinout')
    end

    -- the double turn tops
    if top == 5 then
        doTweenX('topTwen1', 'top1', 1500, 0.4, 'quadinout')
        doTweenX('dadTwen', 'dad', getProperty('dad.x') + 1800, 0.4, 'quadinout')
    end

    if top == 6 then
        doTweenX('topTwen2', 'top2', 2600, 0.4, 'quadinout')
        doTweenX('bfTwen', 'boyfriend', getProperty('boyfriend.x') + 1800, 0.4, 'quadinout')
    end

    --those special tops for when i use dad1 instead of dad or bf1 instead of bf
    if top == 11 then
        doTweenX('topTwen1', 'top1', 1750, 0.4, 'quadinout')
        doTweenX('dad1Twen', 'dad1', getProperty('dad1.x') + 1800, 0.4, 'quadinout')
    end

    if top == 12 then
        doTweenX('topTwen2', 'top2', 2500, 0.4, 'quadinout')
        doTweenX('bf1Twen', 'boyfriend1', getProperty('boyfriend1.x') + 1800, 0.4, 'quadinout')
    end

    --sticky's solo top
    if top == 13 then
        doTweenY('top1TwenY', 'top1', -500, 0.4, 'quadinout')
        doTweenY('dadTwenY', 'dad', getProperty('dad.y') - 1100, 0.4, 'quadinout')
    end

    -- mad-sit top
    if top == 14 then
        doTweenX('topTwen3', 'top3', 1750, 0.4, 'quadinout')
        doTweenX('dadTwen', 'dad', getProperty('dad.x') + 1800, 0.4, 'quadinout')
    end
end

function fireTops(top)
   
    if top == 1 then
        setProperty('top1.x', -1000)
        setProperty('top1.y', 600)
        doTweenX('topTwen1', 'top1', -50, 0.4, 'elasticinout')
        doTweenY('topTwen1Y', 'top1', 600, 0.00000001, 'elasticinout')
        doTweenX('dadTwen', 'dad', getProperty('dad.x') + 950, 0.4, 'elasticinout')
    end

    if top == 2 then
        setProperty('top2.x', -1000)
        setProperty('top2.y', 600)
        doTweenX('topTwen2', 'top2', 700, 0.4, 'elasticinout')
        doTweenX('bfTwen', 'boyfriend', getProperty('boyfriend.x') + 1700, 0.4, 'elasticinout')
    end

    if top == 3 then
        setProperty('top3.x', -1000)
        setProperty('top3.y', 570)
        doTweenX('topTwen3', 'top3', -50, 0.4, 'elasticinout')
        doTweenY('topTwen3Y', 'top3', 570, 0.00000001, 'elasticinout')
        doTweenX('dad1Twen', 'dad1', getProperty('dad1.x') + 950, 0.4, 'elasticinout')
    end

    if top == 4 then
        setProperty('top4.x', -1000)
        setProperty('top4.y', 570)
        doTweenX('topTwen4', 'top4', 550, 0.4, 'elasticinout')
        doTweenX('bf1Twen', 'boyfriend1', getProperty('boyfriend1.x') + 1550, 0.4, 'elasticinout')
    end

    -- move a little less on the double turns
    if top == 5 then
        setProperty('top1.x', -1000)
        setProperty('top1.y', 600)
        doTweenX('topTwen1', 'top1', -300, 0.4, 'elasticinout')
        doTweenY('topTwen1Y', 'top1', 600, 0.00000001, 'elasticinout')
        doTweenX('dadTwen', 'dad', getProperty('dad.x') + 700, 0.4, 'elasticinout')
    end

    if top == 6 then
        setProperty('top2.x', -1000)
        setProperty('top2.y', 600)
        doTweenX('topTwen2', 'top2', 800, 0.4, 'elasticinout')
        doTweenX('bfTwen', 'boyfriend', getProperty('boyfriend.x') + 1800, 0.4, 'elasticinout')
    end


    if top == 11 then
        setProperty('top1.x', -1000)
        setProperty('top1.y', 600)
        doTweenX('topTwen1', 'top1', -50, 0.4, 'elasticinout')
        doTweenX('dad1Twen', 'dad1', getProperty('dad1.x') + 950, 0.4, 'elasticinout')
    end

    if top == 12 then
        setProperty('top2.x', -1000)
        setProperty('top2.y', 600)
        doTweenX('topTwen2', 'top2', 700, 0.4, 'elasticinout')
        doTweenX('bf1Twen', 'boyfriend1', getProperty('boyfriend1.x') + 1700, 0.4, 'elasticinout')
    end

    --sticky's solo top
    if top == 13 then
        setProperty('top1.x', -1000)
        setProperty('top1.y', 600)
        doTweenX('topTwen1', 'top1', 250, 0.4, 'elasticinout')
        doTweenX('dadTwen', 'dad', getProperty('dad.x') + 1250, 0.4, 'elasticinout')
    end

    -- mad-sit top
    if top == 14 then
        setProperty('top1.x', -1000)
        setProperty('top1.y', 600)
        doTweenX('topTwen3', 'top3', -50, 0.4, 'elasticinout')
        doTweenY('topTwen3Y', 'top3', 600, 0.00000001, 'elasticinout')
        doTweenX('dadTwen', 'dad', getProperty('dad.x') + 950, 0.4, 'elasticinout')
    end

end

daName = ''

-- cambio de personaje "lua" tolerante: si el motor falla al reemplazar el anterior (Null Object Reference), lo borra y lo crea de cero
function safeChangeLua(tag, character, isPlayer)
    pcall(playActorAnimation, tag, 'idle', true, false)
    local ok = pcall(changeLuaCharacter, tag, character)
    if not ok then
        pcall(runHaxeCode, "var c = game.modchartCharacters.get('" .. tag .. "'); if (c != null) { c.kill(); c.destroy(); game.modchartCharacters.remove('" .. tag .. "'); }")
        makeLuaCharacter(tag, character, isPlayer)
    end
end

function setupCharacterAuto(name, character, x, y)

    daName = name

    if name == 'dad' then
        changeDadCharacter(character, x, y)
        characterZoom('dad', '0.8')

        if getPropertyFromClass('flixel.FlxG', 'save.data.poltatoPC') then
            setProperty('dad.x', getProperty('dad.x') + 100)
            setProperty('dad.y', getProperty('dad.y') + 170)
        end
    end

    if name == 'bf' or name == 'boyfriend' then
        changeBoyfriendCharacter(character, x, y)
        characterZoom('bf', '0.8')
        daName = 'boyfriend'
    end

    if name == 'dad1' then
        safeChangeLua('dad1', character, false)
        setObjectOrder('dad1', getObjectOrder('top3') - 1)
        setProperty('dad1.x', x)
        setProperty('dad1.y', y)
        characterZoom('dad1', '0.8')
    end

    if name == 'bf1' or name == 'boyfriend1' then
        safeChangeLua('boyfriend1', character, true)
        setObjectOrder('boyfriend1', getObjectOrder('top4') - 1)
        setProperty('boyfriend1.x', x)
        setProperty('boyfriend1.y', y)
        characterZoom('boyfriend1', '0.8')
        daName = 'boyfriend1'
    end

    poltatoPC(daName)
end

function poltatoPC(name)
    if getPropertyFromClass('flixel.FlxG', 'save.data.poltatoPC') then
        setProperty(name..'.x', getProperty(name..'.x') + 100)
        setProperty(name..'.y', getProperty(name..'.y') + 170)

        if getProperty(name..'.height') <= 500 then
            setProperty(name..'.y', getProperty(name..'.y') - 50)
        end
    end
end

function setupQuestionMark(character)

    if character == 'bf' or character == 'boyfriend' then
        updateHealthbar('', 'FFFFFFFF')
        changeBFIcon('question')
    end

    if character == 'dad' then
        updateHealthbar('FFFFFFFF', '')
        changeDadIcon('question')
    end

end

function playerOneTurn()
    mustHit = true
end

function playerTwoTurn()
    mustHit = false
end

playDadSingReal = true
playBFSingReal = true
if playBFSing == nil then playBFSing = true end 

function dadNoteHit(note, isSustain, noteType, dType) --idk i just like it looking cleaner

    if dType == 0 and playDadSingReal == true then
        if playDadSing == false then
			playActorAnimation('dad', sDir[note + 1], true, false)
            setProperty('dad.holdTimer', 0)
		end

		playDadSing = true
    end

	if dType == 1 then
		playDadSing = false
		playActorAnimation('dad1', sDir[note + 1], true, false)
		setProperty('dad1.holdTimer', 0)
    end

    if dType == 2 then
		playActorAnimation('dad', sDir[note + 1], true, false)
		setProperty('dad.holdTimer', 0)
		playDadSing = true
		playActorAnimation('dad1', sDir[note + 1], true, false)
		setProperty('dad1.holdTimer', 0)
    end

    if doLaugh == true then
        playActorAnimation('dad', 'laugh', true, false)
    end

end

sDir = {'singLEFT', 'singDOWN', 'singUP', 'singRIGHT'}

function bfNoteHit(note, isSustain, noteType, dType)

    if dType == 0 and playBFSingReal == true then
        if playBFSing == false then
			playActorAnimation('boyfriend', sDir[note + 1], true, false)
            setProperty('boyfriend.holdTimer', 0)
		end

		playBFSing = true
    end

	if dType == 1 then
		playBFSing = false
		playActorAnimation('boyfriend1', sDir[note + 1], true, false)
		setProperty('boyfriend1.holdTimer', 0)
    end

    if dType == 2 then
		playActorAnimation('boyfriend', sDir[note + 1], true, false)
		setProperty('boyfriend.holdTimer', 0)
		playBFSing = true
		playActorAnimation('boyfriend1', sDir[note + 1], true, false)
		setProperty('boyfriend1.holdTimer', 0)
    end
end

function playerTwoSing(note, songpos)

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

function playerOneSing(note, songpos)

    --why tf is it elseif and not else if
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


-- ==== fix Reworked: plataformas ocultas y respaldo para que los personajes siempre lleguen a su sitio ====
do
	local SLOT = {[1]={'dad',950},[2]={'boyfriend',1700},[3]={'dad1',950},[4]={'boyfriend1',1550},[5]={'dad',700},[6]={'boyfriend',1800},
		[11]={'dad1',950},[12]={'boyfriend1',1700},[13]={'dad',1250},[14]={'dad',950}}
	local MOVE = {[1]='dad',[2]='boyfriend',[3]='dad1',[4]='boyfriend1',[5]='dad',[6]='boyfriend',[11]='dad1',[12]='boyfriend1',[13]='dad',[14]='dad'}
	local targets, clock = {}, 0
	local origFire, origMove, origUpdate = fireTops, moveTops, update
	fireTops = function(top)
		local sl = SLOT[top]
		local base = sl and getProperty(sl[1] .. '.x')
		origFire(top)
		if sl and type(base) == 'number' then targets[sl[1]] = {x = base + sl[2], t = clock} end
	end
	moveTops = function(top)
		if MOVE[top] then targets[MOVE[top]] = nil end
		origMove(top)
	end
	update = function(elapsed)
		clock = clock + (elapsed or 0)
		for i = 1, 4 do setProperty('top' .. i .. '.alpha', 1) end
		-- la plataforma del Sonic de fondo sobra una vez que ese Sonic desaparece
		if curStep >= 256 then setProperty('topSonic.alpha', 0) end
		for name, tg in pairs(targets) do
			if clock - tg.t > 0.9 then
				if math.abs(getProperty(name .. '.x') - tg.x) > 8 then setProperty(name .. '.x', tg.x) end
				setProperty(name .. '.alpha', 1)
				setProperty(name .. '.visible', true)
				targets[name] = nil
			end
		end
		if origUpdate then return origUpdate(elapsed) end
	end
end


-- ==== diagnostico: muestra en pantalla (rojo) los errores de estas funciones y sigue ejecutando ====
do
	local nerr = 0
	local function showErr(name, err)
		nerr = nerr + 1
		local tag = 'lgerr' .. ((nerr - 1) % 3 + 1)
		local msg = 'ERR ' .. name .. ' (paso ' .. tostring(curStep) .. '): ' .. tostring(err)
		if nerr <= 3 then
			makeLuaText(tag, msg, 1200, 40, 80 + (nerr - 1) * 70)
			setTextSize(tag, 20)
			setTextColor(tag, 'FF3030')
			setObjectCamera(tag, 'camOther')
			addLuaText(tag)
		else
			setTextString(tag, msg)
		end
	end
	for _, nm in ipairs({'setupCharacterAuto', 'fireTops', 'moveTops', 'poltatoPC'}) do
		local orig = _G[nm]
		if type(orig) == 'function' then
			_G[nm] = function(...)
				local ok, err = pcall(orig, ...)
				if not ok then showErr(nm, err) end
			end
		end
	end
end


-- ==== fix Reworked: el segundo jugador (boyfriend1) vuelve a idle despues de cantar ====
do
	local b1t = 0
	local origHit, origUpd = bfNoteHit, update
	if origHit then
		bfNoteHit = function(note, isSustain, noteType, dType, ...)
			b1t = 0
			return origHit(note, isSustain, noteType, dType, ...)
		end
	end
	update = function(elapsed)
		elapsed = elapsed or 0
		local an = getProperty('boyfriend1.animation.name')
		if type(an) ~= 'string' then an = getProperty('boyfriend1.animation.curAnim.name') end
		if type(an) == 'string' and string.sub(an, 1, 4) == 'sing' then
			b1t = b1t + elapsed
			local hv = getProperty('boyfriend1.holdTimer')
			if type(hv) == 'number' then setProperty('boyfriend1.holdTimer', hv + elapsed) end
			local sc = getPropertyFromClass('backend.Conductor', 'stepCrochet')
			local lim = (type(sc) == 'number' and sc > 0) and (sc / 1000 * 4.4) or 0.45
			if b1t >= lim then
				b1t = 0
				setProperty('boyfriend1.holdTimer', 0)
				playActorAnimation('boyfriend1', 'idle', true, false)
			end
		else
			b1t = 0
		end
		if origUpd then return origUpd(elapsed) end
	end
end


-- ==== fix: la dificultad normal no trae dType en el chart; se deduce por step (igual que el chart Hard) ====
do
	local DT = {{0,0},{256,1},{320,0},{1024,1},{1056,0},{2048,2},{2560,1},{2592,0}}
	local function dtFor(step)
		local v = 0
		for _, r in ipairs(DT) do if step >= r[1] then v = r[2] end end
		return v
	end
	local oB, oD = bfNoteHit, dadNoteHit
	if oB then
		bfNoteHit = function(note, isSustain, noteType, dType, ...)
			return oB(note, isSustain, noteType, dtFor(curStep or 0), ...)
		end
	end
	if oD then
		dadNoteHit = function(note, isSustain, noteType, dType, ...)
			return oD(note, isSustain, noteType, dtFor(curStep or 0), ...)
		end
	end
end
