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

function start()
    --changeDadAuto('matpat-o')
    setProperty('Stage.altSuffix', '-silent')
    setScrollFactor('gf', 1, 1)
    
    -- custom countdown lol
    for i = 0,2 do
        setPropertyFromGroup('Stage.introAssets', i, i, 'notes/noStrums')
    end

   addTheDamnSprites()

    setProperty('camHUD.alpha', 0)
    setProperty('defaultCamZoom', 1)
    setPropertyFromClass('flixel.FlxG', 'camera.zoom', 1)

    addCharacterToList('bf-nenechi-confused', 0)
    addCharacterToList('gf-aloe', 1)

    setTextFont('scoreTxt', 'vcr-ourple.ttf')
end

matY = 0
matTweenActive = true

nenechiY = 0
nenechiTweenActive = true

function onUpdate()
    local currentBeat = (getPropertyFromClass("Conductor", "songPosition") / 1000)*(bpm/60)

    if checkIdle('dad') == true then
        setProperty('dad.stopIdle', true)
    end

    if checkIdle('boyfriend') == true then
        setProperty('boyfriend.stopIdle', true)
    end

    if getProperty('dad.curCharacter') == 'matpat-o' then
        if getProperty('health') > 1.9 and getProperty('health') ~= 1.9 then
            setProperty('health', 1.9)
        end
    end

    if matTweenActive == false then
        setProperty('mat.y', matY + 5 * math.cos((currentBeat * 0.25) * math.pi))
    end

    if nenechiTweenActive == false then
        setProperty('nenechi.y', nenechiY + 5 * math.cos((currentBeat * 0.25) * math.pi))
    end

end

function onUpdatePost(elapsed)

    -- ourple text

    local modifiedText = getProperty('scoreTxt.text')
    modifiedText = modifiedText:gsub("Score", "How Ourple You Are")
 
    setProperty('scoreTxt.text', modifiedText)
end

function checkIdle(char)
	if getProperty(char..'.animation.curAnim.name') == 'idle' or getProperty(char..'.animation.curAnim.name') == 'danceRight' then
		return true
	end
end

daBeat = 4
phoneStop = false

function onBeatHit()

    if curBeat % daBeat == 0 then
       	if string.match(getProperty('dad.animation.curAnim.name'), 'idle') or string.match(getProperty('dad.animation.curAnim.name'), 'danceRight')then
			playActorAnimation('dad', 'idle', true, false)
		end

		if string.match(getProperty('boyfriend.animation.curAnim.name'), 'idle') or string.match(getProperty('boyfriend.animation.curAnim.name'), 'danceRight')then
			playActorAnimation('boyfriend', 'idle', true, false)
		end    
    end

    if curBeat % getProperty('gfSpeed') == 0 and phoneStop == false then
        playActorAnimation('phone', 'idle', true, false)
    end

end

function onCountdownTick(swag)
    for i = 0,3 do
        if swag == i then
            if i < 3 then
                playSound('intro/ourple/intro'..(3-i), 0.5)

                screenCenter('ourple'..(3-i))
                setProperty('ourple'..(3-i)..'.alpha', 1)
                doTweenY('ourple'..(3-i)..'Y', 'ourple'..(3-i), getProperty('ourple'..(3-i)..'.y') + 25, crochet/1000, 'cubeinout')
                doTweenAlpha('ourple'..(3-i)..'A', 'ourple'..(3-i), 0, crochet/1000, 'cubeinout')
            else
                playSound('intro/ourple/introGo', 0.5)

                screenCenter('ourplego')
                setProperty('ourplego.alpha', 1)
                doTweenY('ourplegoY', 'ourplego', getProperty('ourplego.y') + 25, crochet/1000, 'cubeinout')
                doTweenAlpha('ourplego', 'ourplego', 0, crochet/1000, 'cubeinout')
            end
        end
    end
end

falseSwag = 0

showUpStrums = false
botplayOn = false

function onStepHit()

    if curStep == 1 then
        if string.match(getProperty('dad.animation.curAnim.name'), 'idle') or string.match(getProperty('dad.animation.curAnim.name'), 'danceRight')then
			playActorAnimation('dad', 'idle', true, false)
		end

		if string.match(getProperty('boyfriend.animation.curAnim.name'), 'idle') or string.match(getProperty('boyfriend.animation.curAnim.name'), 'danceRight')then
			playActorAnimation('boyfriend', 'idle', true, false)
		end
    end

    if curStep > 128 and showUpStrums == false then
        setProperty('camHUD.alpha', 1)
        showUpStrums = true
    end

    if curStep == 64 then
        doTweenAlpha('camHUD', 'camHUD', 1, (stepCrochet*64)/1000, 'cubeinout')
    end

    if curStep == 128 then
        setProperty('defaultCamZoom', 0.85)
        changeBFAuto('bf-nenechi-confused')

        setProperty('boyfriend.stopIdle', true)
        setProperty('boyfriend.specialAnim', true)
        playActorAnimation('boyfriend', 'huh', true, false)
    end

    if curStep == 144 then
        playActorAnimation('boyfriend', 'idle', true, false)
    end

    if curStep == 352 then
        setProperty('defaultCamZoom', 1.1)
    end

    if curStep == 384 then
        setProperty('defaultCamZoom', 0.9)
    end

    if curStep == 512 then
        setProperty('defaultCamZoom', 0.95)
    end

    if curStep == 624 then
        setProperty('defaultCamZoom', 1.1)
        changeBFAuto('bf-nenechi-scream')
    end

    if curStep == 640 then
        daBeat = 2
        setProperty('defaultCamZoom', 1)
    end

    if curStep >= 640 and curStep < 768 then
        if curStep % 32 == 24 or curStep % 32 == 28 then
            cancelTween('camTween')
            triggerEvent('Screen Shake', '0.3, 0.008', '0.3, 0.007');
            setProperty('defaultCamZoom', getProperty('defaultCamZoom') + 0.1)
        end

        if curStep % 32 == 0 then
            setProperty('defaultCamZoom', 1)
        end
    end

    if curStep == 768 or curStep == 904 then
        setProperty('defaultCamZoom', 0.85)
    end

    if curStep == 896 then
        setProperty('defaultCamZoom', 1)
    end

    if (curStep >= 912 and curStep <= 916 and curStep ~= 913) or (curStep >= 912+64 and curStep <= 916+64 and curStep ~= 913+64) then
        addCamZoom(0.05)
        addHudZoom(0.03)
    end

    if (curStep >= 928 and curStep < 932) or (curStep >= 936 and curStep <= 940 and curStep ~= 937) or (curStep >= 928+64 and curStep < 932+64) or (curStep >= 936+64 and curStep <= 940+64 and curStep ~= 937+64) then
        addCamZoom(0.05)
        addHudZoom(0.03)
    end

    if curStep == 988 or curStep == 924 then
        doTweenZoom('asfIn', 'camGame', 1.1, 0.25, 'cubeInOut')
		setProperty('defaultCamZoom', 1.1)
		runTimer('ohShit2', 0.25)
	end

    if curStep == 952 or curStep == 956 then
        doTweenZoom('asfIn', 'camGame', 1.1, 0.3, 'cubeInOut')
		setProperty('defaultCamZoom', 1.1)
		runTimer('ohShit2', 0.3)
    end

    if curStep == 1008 then
        daBeat = 4
        setProperty('defaultCamZoom', 1.1)
    end

    if curStep == 1016 or curStep == 1020 then
        triggerEvent('Screen Shake', '0.3, 0.002', '0.3, 0.001');
        setProperty('defaultCamZoom', getProperty('defaultCamZoom') + 0.1)
    end

    if curStep >= 1024 and curStep < 1152 then
        if curStep % 64 == 0 then
            setProperty('defaultCamZoom', 0.85)
            addHudZoom(0.05)
        end

        if curStep % 64 == 16 or curStep % 64 == 32 or curStep % 64 == 48 then
            setPropertyFromClass('flixel.FlxG', 'camera.zoom', getPropertyFromClass('flixel.FlxG', 'camera.zoom') + 0.2)
            setProperty('defaultCamZoom', getProperty('defaultCamZoom') + 0.1)
            addHudZoom(0.05)
        end
    end

    if curStep >= 1152 and curStep < 1280 and curStep % 16 == 0 then
        addHudZoom(0.05)

        if curStep < 1216 then
            addCamZoom(0.1)
        end
    end

    if curStep == 1216 then
        doTweenZoom('camGame', 'camGame', 0.85, (stepCrochet*48)/1000, 'cubeinout')
        setProperty('defaultCamZoom', 0.85)
    end

    if curStep == 1264 then
        setProperty('defaultCamZoom', 1.1)
    end

    if curStep == 1296 or curStep == 1302 or curStep == 1296 + 64 or curStep == 1302 + 64 or curStep == 1320 or curStep == 1328 or curStep == 1330 then
        addCamZoom(0.15)
        addHudZoom(0.02)
    end

    if curStep == 1280 then
        setProperty('defaultCamZoom', 0.85)
        
        cameraFlash('camGame', '0xFFFFFFFF', 1, true)
       -- addEffect('camGame', 'vcr', 0.1, 0.1, 0.1)
        changeGFAuto('gf-aloe')
        setScrollFactor('gf', 1, 1)
        setProperty('ourple.alpha', 1)
        setProperty('phone.alpha', 1)

        changeLoreStage()
    end

    if curStep == 1520 then
        setProperty('defaultCamZoom', 1.1)
        setProperty('gfSpeed', 2)
        doTweenAlpha('twen', 'flash', 0.4, 0.7, 'linear')
    end

    if curStep >= 1536 and curStep < 1776 then
        if curStep % 64 == 56 then
            playActorAnimation('gf', 'cheer', true, false)
            playActorAnimation('ourple', 'singUP', true, false)
            playActorAnimation('phone', 'singUP', true, false)

            if getProperty('ourple.flipX') == true then
                setProperty('ourple.flipX', false)
            end
        end

        if curStep % 64 == 0 then
            playActorAnimation('ourple', 'idle', true, false)
        end
    end

    if curStep == 1536 then
        setProperty('spotlight.visible', true)
        playSound('spotlight', 0.5)
    end

    if curStep == 1596 then
        doTweenAlpha('twen2', 'spotlight', 0, (stepCrochet*4)/1000- 0.001, 'cubeinout')
    end

    if curStep == 1600 then
        cancelTween('twen2')
        playSound('spotlight', 0.5) 
        setProperty('spotlight.alpha', 1)
        setProperty('spotlight.x', 700)
        setProperty('spotlight.visible', true)
    end

    if curStep == 1656 then
        doTweenAlpha('twen', 'flash', 0, 0.7, 'cubeinout')
        doTweenAlpha('twen2', 'spotlight', 0, 0.7, 'cubeinout')
    end

    if curStep >= 1664 and curStep < 1792 and curStep % 16 == 0 then
        
        if getProperty('defaultCamZoom') == 1.1 then
            setProperty('defaultCamZoom', 0.95)
        else
            setProperty('defaultCamZoom', 1.1)
        end
     
    end

    if curStep == 1791 then
        setProperty('gfSpeed', 10000)
        phoneStop = true
    end

    if curStep == 1792 then
        addEffect('camGame', 'desaturation', 0.65)
        addEffect('camHUD', 'desaturation', 0.65)
        --addEffect('camGame', 'vcr', 0, true, true)

        setProperty('boyfriend.stopIdle', true)
        setProperty('dad.stopIdle', true)
        setProperty('camZooming', false)
        setProperty('updateTime', false)
        setProperty('camHUD.zoom', 1)
        daBeat = 1000

        for i = 3,4 do
            setProperty('iconP'..i..'.alpha', 1)
            setProperty('iconP'..(i-2)..'.alpha', 0)

            setProperty('iconP'..i..'.x', getProperty('iconP'..(i-2)..'.x'))
            setProperty('iconP'..i..'.y', getProperty('iconP'..(i-2)..'.y'))

            setProperty('iconP'..i..'.animation.curAnim.curFrame', getProperty('iconP'..(i-2)..'.animation.curAnim.curFrame'))
        end
        
        if getPropertyFromClass('flixel.FlxG', 'save.data.botplay') == false then
            botplayOn = true
            setPropertyFromClass('flixel.FlxG', 'save.data.botplay', true)
        end

        doMatCutscene()
    end

    if curStep == 1900 then
        matTweenActive = true
        nenechiTweenActive = true
        doTweenY('y', 'mat', getProperty('mat.y') + 800, (stepCrochet*4)/1000, 'backinout')
        doTweenY('y2', 'nenechi', getProperty('nenechi.y') + 800, (stepCrochet*4)/1000, 'backinout')
    end

    if curStep == 1904 then
        clearEffects('camGame')
        clearEffects('camHUD')

        setProperty('gfSpeed', 1)
        setProperty('boyfriend.stopIdle', false)
        setProperty('dad.stopIdle', false)
        phoneStop = false
        setProperty('camZooming', true)
        setProperty('updateTime', true)
        daBeat = 4

        setObjectCamera('ourple3', 'hud')
        setObjectCamera('ourple2', 'hud')
        setObjectCamera('ourple1', 'hud')
        setObjectCamera('ourplego', 'hud')

        for i = 3,4 do
            setProperty('iconP'..i..'.alpha', 0)
            setProperty('iconP'..(i-2)..'.alpha', 1)
        end

        if botplayOn == true then
            botplayOn = false
            setPropertyFromClass('flixel.FlxG', 'save.data.botplay', false)
        end

        setProperty('mat.alpha', 0)
        setProperty('nenechi.alpha', 0)
    end

    if curStep >= 1904 and curStep < 1920 then
        if curStep % 4 == 0 then
            for i = 0,3 do
                if falseSwag == i then
                    if i < 3 then
                       -- playSound('intro/ourple/intro'..(3-i), 0.5)
        
                        screenCenter('ourple'..(3-i))
                        setProperty('ourple'..(3-i)..'.alpha', 1)
                        doTweenY('ourple'..(3-i)..'Y', 'ourple'..(3-i), getProperty('ourple'..(3-i)..'.y') + 25, crochet/1000, 'cubeinout')
                        doTweenAlpha('ourple'..(3-i)..'A', 'ourple'..(3-i), 0, crochet/1000, 'cubeinout')
                    else
                       -- playSound('intro/ourple/introGo', 0.5)
        
                        screenCenter('ourplego')
                        setProperty('ourplego.alpha', 1)
                        doTweenY('ourplegoY', 'ourplego', getProperty('ourplego.y') + 25, crochet/1000, 'cubeinout')
                        doTweenAlpha('ourplego', 'ourplego', 0, crochet/1000, 'cubeinout')
                    end
                end
            end

            falseSwag = falseSwag + 1

            --setProperty('defaultCamZoom', getProperty('defaultCamZoom') + 0.1)

            addCamZoom(0.1)
            addHudZoom(0.03)
        end
    end

    if curStep == 1920 then
        cameraFlash('camHUD', '0xFFFFFFFF', 1, true)
        changeHSB('bg', 65, 100, -10)
        changeHue('stageCurtains', 125)
        setProperty('stageFront2.alpha', 1)

        setProperty('defaultCamZoom', 0.9)

        for i = 0,7 do
            setPropertyFromGroup('strumLineNotes', i, 'texture', 'theory')
        end

        for i = 20,70 do
            setPropertyFromGroup('notes', i, 'texture', 'theory')
        end
    end

    if (curStep >= 1920 and curStep < 2144) then
      
    end

    if curStep == 2032 or curStep == 2036 or curStep == 2040 or curStep == 2042 or curStep == 2044 or curStep == 2046 then
        setPropertyFromClass('flixel.FlxG', 'camera.zoom', getPropertyFromClass('flixel.FlxG', 'camera.zoom') + 0.1)
        setProperty('defaultCamZoom', getProperty('defaultCamZoom') + 0.05)
        addHudZoom(0.05)
    end

    if curStep == 2112 or curStep == 2112-128 then
        setProperty('defaultCamZoom', 1.1)
    end

    if curStep == 2016 then
        setProperty('defaultCamZoom', 0.9)
    end

    if curStep == 2048 then
		setProperty('defaultCamZoom', 0.9)
    end

    if curStep == 2144 then
        setProperty('gfSpeed', 2)
    end

    if curStep == 2144 or curStep == 2160 then
        addCamZoom(0.1)
        addHudZoom(0.03)
    end

    if curStep == 2288 then
        setProperty('defaultCamZoom', 0.85)
    end

    if curStep >= 2304 and curStep < 2544 then
        if curStep % 16 == 0 then
            addCamZoom(0.1)
            addHudZoom(0.03)
        end

        if curStep % 16 == 8 then
            addCamZoom(0.05)
            addHudZoom(0.02)
        end

    end

    if curStep == 2528 then
        setProperty('defaultCamZoom', 1.1)
    end

    if curStep == 2560 then
        setProperty('defaultCamZoom', 0.85)
        setProperty('gfSpeed', 10000)
        daBeat = 10000
    end
end

function opponentNoteHit(i, note, noteType, isSustain, dType)
    setProperty('dad.stopIdle', false)

    if ((curStep >= 1280 and curStep < 1520) or (curStep >= 1920 and curStep < 2144)) and mustHitSection == false then

        if noteType == 'Zoom Emphasis Note' then
            return
        elseif isSustain == false and getPropertyFromClass('flixel.FlxG', 'camera.zoom') < 1.1 then 
            addCamZoom(0.03)
            addHudZoom(0.01)
        end

     
    end
end

function goodNoteHit(i, note, noteType, isSustain, dType)
    setProperty('boyfriend.stopIdle', false)

    if ((curStep >= 1280 and curStep < 1520) or (curStep >= 1920 and curStep < 2144)) and mustHitSection == true then

        if noteType == 'Zoom Emphasis Note' then
            return
        elseif isSustain == false and getPropertyFromClass('flixel.FlxG', 'camera.zoom') < 1.1 then
            addCamZoom(0.03)
            addHudZoom(0.01)
        end

    end
end

function changeLoreStage()
    changeHSB('bg', -170, 100, -55)
    changeHue('stageFront', 160)
    changeHue('stageCurtains', 160)
end

expressionsList = {'angry', 'annoyed', 'default', 'disappointed', 'looking', 'pissed', 'sad', 'smug', 'supersmug', 'lookingsmug'}

function addTheDamnSprites()

    makeLuaSprite('stageFront2', 'backgrounds/fnaf/ourple/darkfloor', -850, 600);
	scaleObject('stageFront2', 1.3, 1.3)
	addLuaSprite('stageFront2', false);
    setObjectOrder('stageFront2', getObjectOrder('stageFront') + 1)
    setProperty('stageFront2.alpha', 0)

    for i = 0,3 do
        local tag = i..''
        local assetNames = {'go', 'set', 'ready', 'onyourmarks', 'lol'}

        if i == 0 then
            tag = 'go'
        end

        makeLuaSprite('ourple'..tag, 'ui/ourple/'..assetNames[i+1], 0, 0)
        setScrollFactor('ourple'..tag, 0, 0)
        setProperty('ourple'..tag..'.alpha', 0)
        addLuaSprite('ourple'..tag, true)
    end

    makeHealthIcon('iconP3', 'nenechi', true)
    makeHealthIcon('iconP4', 'matpat-o', false)

    for i = 3,4 do
        setProperty('iconP'..i..'.alpha', 0)
        scaleObject('iconP'..i, 1, 1)
        setObjectOrder('iconP'..i, getObjectOrder('iconP'..(i-2)) + 1)
    end

    --removeCurrentTrackedAsset('backgrounds/holofunk/nenechiports')
    --doFunction('uncacheImage', 'backgrounds/holofunk/nenechiports')

    makeAnimatedLuaSprite('nenechi', 'backgrounds/holofunk/nenechiports', 0, 0)
    addAnimationByPrefix('nenechi', 'determined', 'NeneDefault Determined', 0, false)
    addAnimationByPrefix('nenechi', 'hyped', 'NeneForward Hyped', 0, false)
    setProperty('nenechi.flipX', true)
    setObjectCamera('nenechi', 'other')
    screenCenter('nenechi')
    setProperty('nenechi.y', getProperty('nenechi.y') + 70)
    addLuaSprite('nenechi', true)
    setProperty('nenechi.antialiasing', true)
    
    makeAnimatedLuaSprite('mat', 'backgrounds/fnaf/matpatexpressions', 0, 0)

    for i = 1, #expressionsList do
        addAnimationByPrefix('mat', expressionsList[i], expressionsList[i], 0, false)
    end


    setObjectCamera('mat', 'other')
    screenCenter('mat')
    setProperty('mat.y', getProperty('mat.y') + 100)
    addLuaSprite('mat', true)
    setProperty('mat.antialiasing', true)

    setProperty('mat.alpha', 0)
    setProperty('nenechi.alpha', 0)

    makeLuaCharacter('ourple', 'ourple-guy', false)
    setObjectOrder('ourple', getObjectOrder('gf')-1)
    setProperty('ourple.x', getPropertyFromGroup('ourple.positionArray', 0, 0) + getProperty('Stage.gfXOffset') + 860)
    setProperty('ourple.y', getPropertyFromGroup('ourple.positionArray', 1, 1) + getProperty('Stage.gfYOffset') + 10)
    setProperty('ourple.alpha', 0)

    makeLuaCharacter('phone', 'phone-guy', false)
    setObjectOrder('phone', getObjectOrder('gf')-1)
    setProperty('phone.x', getPropertyFromGroup('phone.positionArray', 0, 0) + getProperty('Stage.gfXOffset') + 120)
    setProperty('phone.y', getPropertyFromGroup('phone.positionArray', 1, 1) + getProperty('Stage.gfYOffset') + 80)
    setProperty('phone.alpha', 0)
    setProperty('phone.stopIdle', true)

    makeLuaSprite('flash', '', 0, 900);
	makeGraphic('flash',10,10,'0xFF000000')
	setProperty('flash.scale.x', 3000)
	setProperty('flash.scale.y', 3000)
	addLuaSprite('flash', true);
	setProperty('flash.alpha', 0)

    makeLuaSprite('spotlight', 'backgrounds/whitty/whitelight', -180, -60)
    setBlendMode('spotlight', 'add')
    setProperty('spotlight.antialiasing', true)
    setProperty('spotlight.alpha', 0.7)
    scaleObject('spotlight', 1.5, 1.5)
    setProperty('spotlight.visible', false)
    addLuaSprite('spotlight', true)
end

function doMatCutscene()
    --yeah this is a bunch of timer stuff
    matTweenActive = true

    setProperty('vocals.volume', 1)
    setProperty('mat.alpha', 1)
    setProperty('mat.y', getProperty('mat.y') + 800)
    doTweenY('matY', 'mat', getProperty('mat.y') - 800, 0.2, 'backinout')
    objectPlayAnimation('mat', 'pissed', true)

    runTimer('matup0', 0.52)
end

function onTimerCompleted(tag, loops, loopsleft)
    if tag == 'ohShit2' then
		doTweenZoom('asfOut', 'camGame', 0.9, 0.2, 'cubeInOut')
		setProperty('defaultCamZoom', 0.9)
	end

    if tag == 'zoom' then
        doTweenZoom('asfIn', 'camGame', 1.1, (stepCrochet*23)/1000, 'cubeInOut')
		setProperty('defaultCamZoom', 1.1)
    end

    if tag == 'matup0' or tag == 'matup1' or tag == 'matup2' then
        doTweenY('matY', 'mat', getProperty('mat.y') - 20, 0.02, 'smoothstepinout')
        runTimer('matdown', 0.02)
      
        if tag == 'matup0' then
            runTimer('matup1', 0.38)
        elseif tag == 'matup1' then
            runTimer('matangry', 0.45)
        else
            --do absolutely nothing
        end
    end

    if tag == 'matdown' then
        doTweenY('matY', 'mat', getProperty('mat.y') + 20, 0.1, 'smoothstepinout')
    end

    if tag == 'matangry' then
        runTimer('matup2', 0.0001)
        objectPlayAnimation('mat', 'angry', true)

        runTimer('matannoyedscale', 1.19)
        runTimer('matannoyed', 1.20)
    end

    if tag == 'matannoyedscale' then
        doTweenScaleX('matScale', 'mat', 1.3, 0.3, 'backinout')
        doTweenScaleY('matScaleY', 'mat', 1.3, 0.3, 'backinout')
    end


    if tag == 'matannoyed' then
        objectPlayAnimation('mat', 'annoyed', true)

        runTimer('matsupersmug', 0.95)
    end

    if tag == 'matsupersmug' then
        objectPlayAnimation('mat', 'supersmug', true)
        doTweenY('matYsuper', 'mat', getProperty('mat.y') - 26, 0.02, 'smoothstepinout')

        runTimer('nenechiappears', 1.35)
    end

    if tag == 'nenechiappears' then
        objectPlayAnimation('mat', 'lookingsmug', true)
        
        doTweenX('matX', 'mat', getProperty('mat.x') - 360, 0.2, 'cubeinout')

        doTweenScaleX('matScale', 'mat', 1, 0.3, 'backout')
        doTweenScaleY('matScaleY', 'mat', 1, 0.3, 'backout')
        doTweenAngle('matTwenAngle', 'mat', -3, 0.2, 'circinout')

        setProperty('nenechi.alpha', 1)
        setProperty('nenechi.x', getProperty('nenechi.x') + 900)
        setProperty('nenechi.y', getProperty('nenechi.y') + 600)

        doTweenAngle('twenAnglerq', 'nenechi', 60, 0.000001, 'circinout')

        doTweenX('nenechiTwenX', 'nenechi', getProperty('nenechi.x') - 640, 0.2, 'cubeinout')
        doTweenY('nenechiTwenY', 'nenechi', getProperty('nenechi.y') - 600, 0.2, 'expoinout')
        doTweenAngle('nenechiTwenAngle', 'nenechi', -3, 0.2, 'circinout')

        runTimer('alilearly', 2.6)
        runTimer('itstime', 2.7)
    end

    if tag == 'alilearly' then
        doTweenAngle('nenechiTweenAnglelol', 'nenechi', -10, 0.2, 'circin')
        doTweenX('nenechiTwenX', 'nenechi', getProperty('nenechi.x') - 40, 0.2, 'cubein')
    end

    if tag == 'itstime' then
        objectPlayAnimation('mat', 'looking', true)
        objectPlayAnimation('nenechi', 'hyped', true)
      
        setProperty('nenechi.x', getProperty('nenechi.x') + 40)
        setProperty('nenechi.angle', -3)
        cancelTween('nenechiTwenX')

        doTweenX('nenechiTwenX', 'nenechi', getProperty('nenechi.x') - 40, 0.2, 'cubeout')
        doTweenAngle('nenechiTweenAngle', 'nenechi', -10, 0.2, 'circout')

        setProperty('nenechi.offset.x', 100)
        setProperty('nenechi.offset.y', -40)

    end
end

function onTweenCompleted(tag)
    if tag == 'nenechiTwenAngle' then
        doTweenX('nenechiTwenX', 'nenechi', getProperty('nenechi.x') + 100, 0.2, 'backout')
        doTweenAngle('nenechiTwenAngle2', 'nenechi', 2, 0.2, 'circinout')
    end

    if tag == 'nenechiTwenAngle2' then
        doTweenX('nenechiTwenX', 'nenechi', getProperty('nenechi.x') - 20, 0.2, 'backout')
        doTweenAngle('nenechiTwenAngle3', 'nenechi', -1, 0.2, 'circinkout')

        nenechiY = getProperty('nenechi.y')
        nenechiTweenActive = false
    end

    if tag == 'nenechiTweenAngle' then
        doTweenX('nenechiTwenX', 'nenechi', getProperty('nenechi.x') + 60, 0.2, 'backout')
        doTweenAngle('nenechiTweenAngle2', 'nenechi', 2, 0.2, 'circinout')
    end

    if tag == 'nenechiTweenAngle2' then
        doTweenX('nenechiTwenX', 'nenechi', getProperty('nenechi.x') - 10, 0.2, 'backout')
        doTweenAngle('nenechiTweenAngle3', 'nenechi', -1, 0.2, 'circinkout')

        nenechiY = getProperty('nenechi.y')
        nenechiTweenActive = false
    end


    if tag == 'matTwenAngle' then
        doTweenX('matTwenX', 'mat', getProperty('mat.x') + 100, 0.2, 'backout')
        doTweenAngle('matTwenAngle2', 'mat', 2, 0.2, 'circinout')
    end

    if tag == 'matTwenAngle2' then
        doTweenX('matTwenX', 'mat', getProperty('mat.x') - 20, 0.2, 'backout')
        doTweenAngle('matTwenAngle3', 'mat', 1, 0.2, 'circinout')

        matY = getProperty('mat.y')
        matTweenActive = false
    end

    if tag == 'matYsuper' then
        doTweenY('matY', 'mat', getProperty('mat.y') + 26, 0.1, 'smoothstepinout')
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
