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
	addLuaScript('custom_events/Cinematics')
	addLuaScript('custom_events/Lyrics Bf Side')

	setProperty('ratingsAlpha', 0)
end

function onCreate()
	--removeCurrentTrackedAsset('characters/running_sonic_sheet_forward')
	--doFunction('uncacheImage', 'characters/running_sonic_sheet_forward')
	setProperty('gf.visible', false)

	changeBFAuto('sonic-fm', true)
	changeBFIcon('sonic-prey')	
	characterZoom('boyfriend', 0.5)
	setProperty('boyfriend.y', 800)

	changeDadAuto('eggman-back-pixel', true)
	setProperty('dad.y', 800)
	setProperty('dad.x', 1500)
	characterZoom('dad', 0.5)

	makeLuaCharacter('furnace', 'furnace', true, false)
	setProperty('furnace.x', 2500)
	setProperty('furnace.y', 670)
	characterZoom('furnace', 0.5)
	setObjectOrder('furnace', getObjectOrder('floor1')-1)

	addTheDamnSprites()

	playDadSing = false

	iconY = getProperty('iconP2.y')
	healthBarPos[1] = getProperty('healthBar.x')
	healthBarPos[2] = getProperty('healthBar.y')
	healthBarPos[3] = getProperty('healthBarBG.x')
	healthBarPos[4] = getProperty('healthBarBG.y')

	doSonicIntro('GameOver')
end

iconY = 0

ogStrumPos = {}
healthBarPos = {}
function onStartCountdown()
	for i = 0,7 do
		table.insert(ogStrumPos, getPropertyFromGroup('strumLineNotes', i, 'x'))
	end

    for i = 0,3 do
        setPropertyFromGroup('strumLineNotes', i, 'x', ogStrumPos[i+5])
        setPropertyFromGroup('strumLineNotes', i+4, 'x', ogStrumPos[i+1])
    end
end

function doSonicIntro(suf)
    setProperty("Stage.altSuffix", '-silent')

    makeLuaSprite('blackScreen', '', -600, -200);
    makeGraphic('blackScreen', 10, 10, '0xFF000000')
    scaleObject('blackScreen', 300, 300)
    setObjectCamera('blackScreen', 'camOther')
    addLuaSprite('blackScreen', true);

    makeLuaSprite('startCircle', 'backgrounds/sonic/exe/StartScreens/Circle'..suf, 900, 0);
    setObjectCamera('startCircle', 'camOther')
    addLuaSprite('startCircle', true);

    makeLuaSprite('startText', 'backgrounds/sonic/exe/StartScreens/text'..suf, -1200, 0);
    setObjectCamera('startText', 'camOther')
    addLuaSprite('startText', true);

    runTimer('introAppear', 0)
    runTimer('introLeave', 1.3)
end

function onStepHit (step)

	if curStep == 1 then

	end

	if curStep == 494 then
		setProperty('dad.doMissThing', false)
		doTweenColor('dad', 'dad', '000000', (stepCrochet*8)/1000, 'expoin')
		triggerEvent('Screen Shake', '1.7, 0.022', '1.7, 0.022')
    end

	if curStep == 496 then
		triggerEvent('Screen Shake', '1.7, 0.022', '1.7, 0.022')
    end

	if curStep == 512 then
		changeDadAuto('eggman-red-back-pixel', true)
		setProperty('dad.y', 800)
	    setProperty('dad.x', 1500)
		characterZoom('dad', 0.5)
		cameraFlash('hud', '0xFFFFFFFF', 1, true)
    end

	if curStep == 736 then
		setProperty('defaultCamZoom', getProperty('defaultCamZoom') + 0.3)
	end

	if curStep == 752 then
		setProperty('stardustSpeedObj.x', 2500)
		setProperty('defaultCamZoom', 5.0)
        setPropertyFromClass('flixel.FlxG', 'camera.zoom', getProperty('defaultCamZoom'))
		cameraFlash('hud', '0xFFFFFFFF', 1, true)
		instantSnapCam(400,420)
		
        changeDadAuto('starved-pixel', true)
		characterZoom('dad', 0.5)
		setProperty('dad.x', 380)
		setProperty('dad.y', 550)
		setProperty('dad.stopIdle', true)
		playActorAnimation('dad', 'dialogue', true,false, 320)

		changeBFAuto('sonic-prey-running-forward', true)
		characterZoom('boyfriend', 0.5)
    end

	if curStep == 756 then
		playActorAnimation('dad', 'dialogue', true,false, 350)
    end

	if curStep == 760 or curStep == 764 then
		playActorAnimation('dad', 'singUP', true)
    end

	if curStep == 768 then
		setProperty('dad.stopIdle', false)
		setProperty('defaultCamZoom', 0.6)
		setCamFollow(900,750)
		
		for i = 0,3 do
			noteTweenX((i+4)..'Twen', (i+4), ogStrumPos[i+5], 0.2, 'backout')
			noteTweenX(i..'Twen', i, ogStrumPos[i+1], 0.2, 'backout') 	
		end
	end

	if curStep == 1252 then
		triggerEvent('Cinematics', '1', '')
		doTweenX('furnace', 'furnace', getProperty('furnace.x') - 1000, (stepCrochet*8)/1000, 'backout')
	end

	if curStep == 1256 then
		triggerEvent('Lyrics Bf Side', 'TARGET SPOTTED', (stepCrochet*16)/1000)
		setTextColor('yappin', 'FC9000')
		setTextSize('yappin', 32);
		setTextFont('yappin', 'PressStart2P.ttf');
	end

	if curStep == 1272 then
		changeBFAuto('sonic-prey-running', true)
		characterZoom('boyfriend', 0.5)
		setProperty('boyfriend.stopIdle', true)
		playActorAnimation('boyfriend', 'singRIGHT', true)

		triggerEvent('Lyrics Bf Side', 'Huh?', (stepCrochet*8)/1000)
		setTextFont('yappin', 'PressStart2P.ttf');
		setTextColor('yappin', 'FFFFFF')
		setTextSize('yappin', 32)
	end

	if curStep == 1280 then
		setProperty('boyfriend.stopIdle', true)
		playActorAnimation('boyfriend', 'first dialogue', true, false, 482)
		setProperty('stardustSpeedObj.x', 3500)
	end

	if curStep == 1276 then
		triggerEvent('Cinematics', '', '2')
	end

	if curStep == 1289 then
		setProperty('boyfriend.stopIdle', false)
		changeBFAuto('sonic-prey-peelout', true)
		characterZoom('boyfriend', 0.5)
		setProperty('boyfriend.x', 830)
		setProperty('boyfriend.y', 860)
		
		updateHealthbar(getProperty('furnace.iconColor'), '')
	end

	if curStep == 1400 then
		setProperty('dad.stopIdle', true)
		playActorAnimation('dad', 'singUP', true)
    end

	if curStep == 1404 then
		playActorAnimation('dad', 'singUP', true)
		setProperty('dad.stopIdle', false)
    end

	if curStep == 1528 then
		setProperty('blackScreen.alpha', 1)
	end

	if curStep == 1535 then
		setProperty('blackScreen.alpha', 0)
		setProperty('furnace.alpha', 0)

		changeStage('starved-base')
		changeBFAuto('tails-fof')
		changeDadAuto('starved')
		instantSnapCam(540,200)

		triggerEvent('Change Moving Camera Pos', 'dad', '540 200')
		triggerEvent('Change Moving Camera Pos', 'boyfriend', '540 250')

		setPropertyFromClass('flixel.FlxG', 'camera.zoom', getProperty('defaultCamZoom'))

		local healthBars = {'healthBar', 'healthBarBG'}

		for i = 1, #healthBars do
			setProperty(healthBars[i]..'.angle', 90)
		end

		setProperty('healthBar'..'.x', 879)
		setProperty('healthBarBG'..'.x', 875)

		setProperty('healthBar'..'.y', 355)
		setProperty('healthBarBG'..'.y', 350)

		setProperty('sonicisfuckingdead'..'.alpha', 0)
	
		bfy = getProperty('boyfriend.y')
		bfx = getProperty('boyfriend.x') - 20

		for i = 0,3 do
			setPropertyFromGroup('strumLineNotes', i, 'x', getPropertyFromGroup('strumLineNotes', i+4, 'x') + 640)
	
			setPropertyFromGroup('strumLineNotes', i+4, 'x', getPropertyFromGroup('strumLineNotes', i+4, 'x') - 320)
			setPropertyFromGroup('strumLineNotes', i+4, 'texture', 'normal')
		end

		for i = 20,70 do
            setPropertyFromGroup('notes', i, 'texture', 'normal')
        end
	end

	if curStep % 24 == 0 and getProperty('Stage.curStage') == 'starved-base' then
		for i = 0,70 do
            setPropertyFromGroup('notes', i, 'texture', 'normal')
        end
	end

	if curStep == 2032 then
		playSound('warpsound')
		tweenColor('white', 0.2, RGBColor(255,0,0), RGBColor(255,216,0))
		runTimer('colorTween', 0.2)

		setProperty('white.alpha', 0.4)
	end

	if curStep == 2048 then
		doTweenAlpha('whatever', 'white', 0, 0.7)
		tweenColor('white', 0.2, RGBColor(255,255,255), RGBColor(255,216,0))
		runTimer('reverseColorTween', 0.2)

		changeStage('stardust-speedway-starved')
		setProperty('stardustSpeedObj.x', 3500)
		setProperty('furnace.alpha', 1)

		instantSnapCam(900,750)
		setCamFollow(900,750)

		triggerEvent('Change Moving Camera Pos', 'dad', '850 750')
		triggerEvent('Change Moving Camera Pos', 'boyfriend', '850 750')

		changeDadAuto('starved-pixel', true)
		characterZoom('dad', 0.5)
		setProperty('dad.x', 380)
		setProperty('dad.y', 550)

		changeBFAuto('sonic-prey-peelout', true)
		characterZoom('boyfriend', 0.5)
		setProperty('boyfriend.x', 830)
		setProperty('boyfriend.y', 860)		
		
		for i = 0,3 do
			setPropertyFromGroup('strumLineNotes', i, 'x', ogStrumPos[i+5])
			setPropertyFromGroup('strumLineNotes', i+4, 'x', ogStrumPos[i+1])
			setPropertyFromGroup('strumLineNotes', i+4, 'texture', 'prey-pixel')	
		end

		for i = 0,70 do
            setPropertyFromGroup('notes', i, 'texture', 'prey-pixel')
        end

		setProperty('iconP1.y', iconY)
		setProperty('iconP2.y', iconY)

		for i = 1,2 do
			local obj = 'healthBar'
			local ofs = 0

			if i == 2 then
				obj = 'healthBarBG'
				ofs = 2
			end

			setProperty(obj..'.x', healthBarPos[1+ofs])
			setProperty(obj..'.y', healthBarPos[2+ofs])
			setProperty(obj..'.angle', 0)
		end
	end

	if curStep == 2112 then
		doTweenX('furnacedies', 'furnace', 2500, 2.5, 'smootherStepInOut')
		doTweenY('furnacediesDOWN', 'furnace', 1070, 12.5, 'smootherStepInOut')
		doTweenAngle('furnacediesSPIN', 'furnace', 90, 5, 'smootherStepInOut')
	end	

	if curStep == 2176 then
		cancelTween('furnacediesDOWN')
		doTweenX('HelloSonic', 'furnace', -1300, (stepCrochet*128)/1000, 'smootherStepInOut')
		setProperty('furnace.y', 1270)
		doTweenAngle('furnacediesSPIN', 'furnace', 0, 0.00000001, 'smootherStepInOut')
	end

	if curStep == 2332 then
		triggerEvent('Cinematics', '1', '')
		for i = 0,7 do
			noteTweenAlpha(i..'Twen', i, 0, 0.25)
		end
	end

	if curStep == 2336 then
		setProperty('boyfriend.stopIdle', true)
		playActorAnimation('boyfriend', 'dialogue peel', true)
		doTweenX('furnacedies', 'dad', 2500, 2.5, 'smootherStepInOut')
		triggerEvent('Lyrics Bf Side', "Man, you really like scrambling your own plans don't'cha-", (stepCrochet*36)/1000)


		setTextSize('yappin', 24);
		setTextFont('yappin', 'PressStart2P.ttf');
	end

	if curStep >= 2272 and curStep < 2320 and curStep % 16 == 0 then
		setProperty('defaultCamZoom', getProperty('defaultCamZoom') + 0.25)
	end

	if curStep == 2320 then
		setProperty('defaultCamZoom', getProperty('Stage.camZoom'))
	end

	if curStep == 2368 then
		doTweenX('furnace', 'furnacegotcha', 400, (stepCrochet*4)/1000, 'smootherStepInOut')
	end

	if curStep == 2372 then
		cameraFlash('other', '0xFFFF0000', 1)
		setProperty('blackScreen.alpha', 1)
	end
end

sDir = {'singLEFT', 'singDOWN', 'singUP', 'singRIGHT'}

function onUpdatePost(elapsed)
	if getProperty('Stage.curStage') == 'starved-base' then
	
		local P1Mult = getProperty('healthBar.y') - ((getProperty('healthBar.width') * getProperty('healthBar.percent') * getProperty('healthBar.scale.y') * 0.01) + (150 * getProperty ('iconP1.scale.x') - 150)) + 270

		local P2Mult = getProperty('healthBar.y') - ((getProperty('healthBar.width') * getProperty('healthBar.percent') * getProperty('healthBar.scale.y') * 0.01) - (150 * getProperty ('iconP2.scale.x')))

		setProperty('iconP1.x', getProperty('healthBar.x') + 215)
		setProperty('iconP1.origin.y', -100) -- stops weird icon bop
		setProperty('iconP1.y', P1Mult - 20)

		setProperty('iconP2.x', getProperty('healthBar.x') + 215)
		setProperty('iconP2.origin.y',200)
		setProperty('iconP2.y', P2Mult + 20)

		if getProperty('healthBar.percent') > 80 then
			setProperty('iconP2.animation.curAnim.curFrame', 1)
		end

		if getProperty('healthBar.percent') < 20 then
			setProperty('iconP1.animation.curAnim.curFrame', 1)
		end
	end
end

function onUpdate()
	if getPropertyFromClass('flixel.FlxG', 'keys.justPressed.M') then
		doFunction('doTimeTravel',  false, '162000')
	end

	if getPropertyFromClass('flixel.FlxG', 'keys.justPressed.B') then
		doFunction('doTimeTravel', false, '39000')
	end

	if getPropertyFromClass('flixel.FlxG', 'keys.justPressed.N') then
		doFunction('doTimeTravel', false, '101000')
	end

	if getPropertyFromClass('flixel.FlxG', 'keys.justPressed.L') then
		doFunction('doTimeTravel', false, '121000')
	end

	if getProperty('Stage.curStage') == 'starved-base' then
		if mustHitSection == false then
			setProperty('defaultCamZoom', 1)
		else
			setProperty('defaultCamZoom', 0.85)
		end

		if bfx ~= 0 then
			local zoomshit = (getProperty('camGame.zoom')/0.75);
			setProperty('boyfriend.x',bfx*zoomshit)
			setProperty('boyfriend.y',bfy*zoomshit)
			setProperty('boyfriend.scale.x',zoomshit)
			setProperty('boyfriend.scale.y',zoomshit)
		end
	end
end

bfx = 0
bfy = 0

singingChar = ''
prevSingingChar = ''

function opponentNoteHit(id, note, noteType, isSustain, dType)
	

	if getProperty('dad.curCharacter') == 'genesys' then
		triggerEvent('Screen Shake', '0.3, 0.002', '0.3, 0.001');
	end

	if string.match(getProperty('iconP2.animation.name'), 'starved') then
		setProperty("health", getProperty("health") - 0.03)
		if getProperty("health") < 0.2 then
			setProperty("health", 0.2)
		end
	end

	local char = 'dad'

	if dType == 1 then
		char = 'furnace'
	end

	prevSingingChar = singingChar
	singingChar = char

	if prevSingingChar ~= singingChar and curStep >= 1252 then
		if singingChar == 'furnace' then
			for i = 0,3 do
				noteTweenX(i..'Twen', i, ogStrumPos[i+5], 0.2, 'backout')
				noteTweenX((i+4)..'Tween', (i+4), ogStrumPos[i+1], 0.2, 'backout')
			end
		else
			for i = 0,3 do
				noteTweenX((i+4)..'Twen', (i+4), ogStrumPos[i+5], 0.2, 'backout')
				noteTweenX(i..'Twen', i, ogStrumPos[i+1], 0.2, 'backout')
			end
		end
	end

	if singingChar == 'furnace' then
		changeDadIcon(getProperty('furnace.healthIcon'))
		updateHealthbar(getProperty('furnace.iconColor'), '')
	else
		changeDadIcon(getProperty('dad.healthIcon'))
		updateHealthbar(getProperty('dad.iconColor'), '')
	end

	if dType == 2 then
		local char2 = 'furnace'
		playActorAnimation(char2, sDir[note+1], true)
		setProperty(char2..'.holdTimer', 0)
	end

	playActorAnimation(char, sDir[note+1], true)
	setProperty(char..'.holdTimer', 0)
end

function instantSnapCam(x, y)
    snapCam(x, y)
    setCamFollow(x, y)
end

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'colorTween' then
		tweenColor('white', 0.2, RGBColor(255,216,0), RGBColor(255,255,255))
	end

	if tag == 'reverseColorTween' then
		tweenColor('white', 0.2, RGBColor(255,216,0), RGBColor(255,0,0))
	end

	if tag == 'introAppear' then
        doTweenX('appearCircle', 'startCircle', 0, 0.5)
        doTweenX('appearText', 'startText', 0, 0.5)
    end

    if tag == 'introLeave' then
        doTweenAlpha('leaveScreen', 'blackScreen', 0, 1)
        doTweenAlpha('leaveCircle', 'startCircle', 0, 1)
        doTweenAlpha('leaveText', 'startText', 0, 1)
    end
end

function addTheDamnSprites()
	makeLuaSprite('white', '', 0, 0)
	makeGraphic('white', 10, 10, 'FFFFFF')
	scaleObject('white', 300, 300)
	setProperty('white.alpha', 0)
	setObjectOrder('white', getObjectOrder('strumLine') - 1)
	setProperty('white.color', RGBColor(255,0,0))
	setObjectCamera('white', 'other')
	addLuaSprite('white')
	setBlendMode('white', 'screen')

	makeLuaSprite('furnacegotcha', 'backgrounds/sonic/exe/starved/furnace_gotcha', -1000, 650)
	setProperty('furnacegotcha.antialiasing', false)
	scaleObject('furnacegotcha',5.5,5.5)
	setObjectOrder('furnacegotcha', getObjectOrder('floor1')-1)
	addLuaSprite('furnacegotcha', true)
	
	makeLuaSprite('flash', '', 0, 900);
	makeGraphic('flash',10,10,'0xFF000000')
	setProperty('flash.scale.x', 3000)
	setProperty('flash.scale.y', 3000)
	addLuaSprite('flash', false);
	setObjectCamera('flash', 'hud')
	setProperty('flash.alpha', 0)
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
