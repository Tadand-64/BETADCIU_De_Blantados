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
	setProperty('dad.color', getColorFromHex('0xFF000000'))
	setProperty('dad.curColor', getColorFromHex('0xFF000000'))
	setProperty('iconP2.color', getColorFromHex('0xFF000000'))
	updateHealthbar('FF000000', '')

	setProperty('camGame.zoom', 1.4)
	setProperty('defaultCamZoom', 1.4)

	setPropertyFromGroup('boyfriend.cameraPosition', 0, 0, getPropertyFromGroup('boyfriend.cameraPosition', 0, 0) - 200)

	local screens = {'whiteScreen'}

	for i = 1,#screens do
		makeLuaSprite(screens[i]..'', '', -200, -200);
		makeGraphic(screens[i]..'', 2000, 2000, 'DCFEEE')
		setObjectCamera(screens[i]..'', 'camHUD')
		addLuaSprite(screens[i]..'', true);
		setProperty(screens[i]..'.alpha', 0)
	end

	makeAnimatedLuaSprite('signpost', 'backgrounds/sonic/exe/starved/timesigns', -1400, 330)

	local signAnims = {'future', 'spin', 'flippedfuture', 'past', 'flippedpast'}
	for i = 1, #signAnims do
		addAnimationByPrefix('signpost', signAnims[i], signAnims[i], 24, true)
	end
	
	setProperty('signpost.antialiasing', false)
	scaleObject('signpost', 10, 10)
	addLuaSprite('signpost', true)

	setProperty('stopCountdown', true)

	runTimer('startCount', 0.6)
	setProperty("Stage.altSuffix", '-silent')
end

function start() -- start happens before onCreate	
	makeLuaSprite('newpoint', 'notes/noStrums', 40, 0)
	makeLuaSprite('newal', 'notes/noStrums', 0.01, getProperty('camFollow.y'))

	--preload but more reliable. you don't get the loading screen though
	addCharacterToList('sonic-gbb-peelout-angry')
	addCharacterToList('sonic-rotw-running-angry')
end

stageStuff = {'stageFront', 'stageCrowd', 'bg', 'stageLight', 'stageLight2'}

function removeShit(tag, key)
	if tag == 'sound' then
		removeCurrentTrackedSound(key)
		doFunction('uncacheSound', key)
	else
		removeCurrentTrackedAsset(key)
		doFunction('uncacheImage', key)
	end
end

function lerp(a,b,t) 
	return a * (1-t) + b * t 
end

-- 626362
function onStepHit()
	if stepHitFuncs[curStep] then 
		stepHitFuncs[curStep]() -- Executes function at curStep in stepHitFuncs
	end

	if curStep >= 1040 and curStep < 1174 and curStep % 8 == 0 then
		triggerEvent('Add Camera Zoom', 0, 0.03)

		if curStep >= 1071 then
			fakeCamBooming = true

			if curStep % 16 == 0 then
				triggerEvent('Add Camera Zoom', 0, 0.03)
			end

		end
	end

	if curStep == 496 or curStep == 624 or curStep == 1304 then
		camBoomSpeed = 8
	end

	if curStep == 784 then
		camBoomSpeed = 16
	end

	if curStep == 560 or curStep == 704 or curStep == 844 or curStep == 1368 or curStep == 1440 or curStep == 1724 then
		camBoomSpeed = 4
	end

	if curStep == 752 or curStep == 1408 or curStep == 1360 or curStep == 1696 or curStep == 1984 then
		camBoomSpeed = 0
	end

	if curStep == 752 or curStep == 758 or curStep == 764 then
		triggerEvent('Add Camera Zoom', 0.015, 0.03)
	end

	if curStep >= 120 and getPropertyFromGroup('boyfriend.cameraPosition', 0, 0) ~= -100 and getProperty('boyfriend.curCharacter') == 'sonic-gbb-angry' then
		setPropertyFromGroup('boyfriend.cameraPosition', 0, 0, -100)
	end
	
	if curStep >= 1072 and curStep < 1174 and not lowQuality then
		createShadow('dad', curStep > 1168 and true)
		createImageShadow('sonicrabackleg', curStep > 1168 and true)
		createImageShadow('sonicrafrontleg', curStep > 1168 and true)
	end
	-- DEBUGGING, DO IGNORE.
	--debugPrint('X: ', getProperty('camFollow.x'))
	--debugPrint(getProperty('camFollow.y'))
	--debugPrint('X :', getProperty('newpoint.x'))
	--debugPrint(getProperty('newpoint.y'))
end

camBoomSpeed = 4

function onUpdatePost()
	shadowAlpha = getProperty('newal.x')

	if getProperty('dad.animation.curAnim.name') == 'singDOWN-alt' and getProperty('dad.animation.curAnim.finished') and curStep < 1184 then
		setProperty('dad.animation.paused', true)
	end

	if lockcam == true then
		setProperty('followCharsObj.visible', false)
		setProperty('camZooming', false)
		setProperty('camFollow.x', getProperty('newpoint.x'))
		setProperty('camFollow.y', getProperty('newpoint.y'))
	end
	
	if lockcam == false and getProperty('followCharsObj.visible') == false then
		setProperty('followCharsObj.visible', true)
		setProperty('camZooming', true)
	end

	if fakeCamBooming == true then
		setProperty('camHUD.zoom', lerp(1, getProperty('camHUD.zoom'), 0.95))
	end

	if getProperty('boyfriend.curCharacter') == 'sonic-gbb-angry-dialogue' and getProperty('boyfriend.animation.curAnim.name') == 'oh no' and getProperty('boyfriend.animation.curAnim.curFrame') == 23 then
		triggerEvent('Screen Shake', '0.35, 0.01', '0.35, 0.005');
	end

	if getProperty('Stage.curStage') == 'stardust-speedway-starved-gf' or getProperty('Stage.curStage') == 'stardust-speedway-starved-bf' then
        P1Mult = getProperty('healthBar.x') + ((getProperty('healthBar.width') * getProperty('healthBar.percent') * 0.01) + (150 * getProperty('iconP1.scale.x') - 150) / 2 - 26)
        P2Mult = getProperty('healthBar.x') + ((getProperty('healthBar.width') * getProperty('healthBar.percent') * 0.01) - (150 * getProperty('iconP2.scale.x')) / 2 - 26 * 2)
        setProperty('iconP1.x',P1Mult - 100)
        setProperty('iconP1.origin.x',240)
        setProperty('iconP1.flipX',true)
        setProperty('iconP2.x',P2Mult + 100)
        setProperty('iconP2.origin.x',0)
        setProperty('iconP2.flipX',true)
        setProperty('healthBar.flipX',true)
	end

	--setPropertyFromClass('openfl.Lib', 'application.window.x', 0 + getProperty('camGame.scroll.x'))
	--setPropertyFromClass('openfl.Lib', 'application.window.y', 0 + getProperty('camGame.scroll.y'))
end

tweenNo = 0

function onTimerCompleted(t, loops, loopsleft)
	if t == 'startCount' then
		setProperty('stopCountdown', false)
		startCountdown('e')
	end

	if t == 'tweenCrap' then
		tweenNo = tweenNo + 0.01

		local dadColor = getProperty('dad.iconColor')

		updateHealthbar(inBetweenColor('0xFF000000', dadColor:sub(3), tweenNo, true), '')
		if tweenNo < 1 then
			runTimer('tweenCrap', 0.01)
		end
	end

	if t == 'warpgbb' or t == 'warprotw' then
		local daX = getProperty('dad.x')

		if t == 'warpgbb' then
			daX = getProperty('boyfriend.x') 
		end

		makeAnimatedLuaSprite(t..loopsleft, 'backgrounds/sonic/exe/starved/warpeffect', daX, 450)
		addAnimationByPrefix(t..loopsleft, 'idle', 'warpeffect', 24, true)
		setProperty(t..loopsleft..'.antialiasing', false)
		scaleObject(t..loopsleft, 10, 10)
		addLuaSprite(t..loopsleft, true)
		setProperty(t..loopsleft..'.velocity.x', 8000)
		setObjectOrder(t..loopsleft, getObjectOrder('dad') - 1)
		doTweenAlpha(t..loopsleft, t..loopsleft, 0, (stepCrochet*4)/1000)
	end

	if t == 'noyoudont teehee' or t == 'jerk >:' then
		setProperty('camZooming', true)
		doTweenZoom('backup', 'camGame', 0.7, 0.3, 'quadOut')
	end

	if t == 'rescale' then
		scaleObject('dad', 1.1, 0.9)
		setProperty('dad.offset.x', getProperty('dad.offset.x') * 1.1)
		setProperty('dad.offset.y', getProperty('dad.offset.y') * 0.9)
		runTimer('rescale2', stepCrochet/1000)
	end

	if t == 'rescale2' then
		scaleObject('dad', 1, 1)
	end
end

function onTweenCompleted(t)
	if (t:sub(4, 3 + #shadowTag) == shadowTag) then
		local spr = t:sub(4, #t)
		removeLuaSprite(spr, true)
	end

	if t == 'jump' then
		setProperty('dad.x', getProperty('dad.x') - 50)
		setProperty('dad.y', getProperty('dad.y') - 300)

		setProperty('dad.origin.x', getProperty('dad.frameWidth')/2)
		setProperty('dad.origin.y', getProperty('dad.frameHeight'))
		scaleObject('dad', 0.8, 1.2)
		setProperty('dad.offset.x', getProperty('dad.offset.x') * 0.8)
		setProperty('dad.offset.y', getProperty('dad.offset.y') * 1.2)
		runTimer('rescale', stepCrochet/1000)
	end

	if t == 'redmenace' then
		--doTweenAlpha('glow', 'redmenace', getRandomFloat(0.7, 1), 0.4, 'linear')
	elseif t == 'glow'  then
		if curStep < 1152 then
			if getProperty('redmenace.alpha') < 1 then 
				doTweenAlpha('glow', 'redmenace', 1, 0.6, 'linear') else doTweenAlpha('glow', 'redmenace', getRandomFloat(0.4, 0.7), 0.6, 'linear') 
			end
		else 
			cancelTween('glow') 
		end
	elseif t == 'byemenace' then
		--removeLuaSprite('redmenace', true)
	end
end

function onEvent(n, v1, v2)
	if n == 'Change Character' then
		if v2 == 'solid-mad' then
			setPropertyFromClass('GameOverSubstate', 'characterName', 'solid-mad-dead'); --Character json file for the death animation
			setPropertyFromClass('GameOverSubstate', 'deathSoundName', 'fnf_loss_sfx_mad'); --put in mods/sounds/
		elseif v2 == 'solid-guitar' then
			setPropertyFromClass('GameOverSubstate', 'characterName', 'solid-guitar-dead'); --Character json file for the death animation
			setPropertyFromClass('GameOverSubstate', 'deathSoundName', 'fnf_loss_sfx_guitar'); --put in mods/sounds/
		elseif v2 == 'liquid' then
			setProperty('dad.color', getProperty('gf.color'))
		elseif v2 == 'liquid-guitar' then
			triggerEvent('Play Animation', 'hey', 'Dad')
		elseif v2 == 'sonic-rotw-running-angry' then
			changeDadAuto(v2, true)
			setProperty('dad.x',  getProperty('dad.x') + 1200)
			doTweenX('runin', 'dad', getProperty('dad.x') - 1200, (stepCrochet/1000) * 16, 'sineOut')
			setProperty('sonicraboost.visible', true)
			setProperty('sonicraboost.alpha', 1)
			doTweenAlpha('bost', 'sonicraboost', 0, (stepCrochet/1000) * 32, 'sineOut')
		elseif v2 == 'sonic-gbb-peelout-angry' then
			changeBFAuto(v2, true)
		end
	elseif n == 'Play Animation' then
		if v1 == 'oh no' then
			setProperty('newpoint.x', 667.5)
			setProperty('newpoint.y', getProperty('camFollow.y'))
			lockcam = true
		
			--[[makeLuaSprite('newpoint', nil, getProperty('camFollow.x'), 545)
			makeLuaSprite('newal', nil, 0.01, getProperty('camFollow.y'))
			makeLuaSprite('newcl', nil, 1, 1)
			doTweenX('newpoint', 'newpoint', getProperty('newpoint.x') + 150, (stepCrochet / 1000) * 16, 'quadOut')
			setProperty('camZooming', false)
			doTweenZoom('noyoudont teehee', 'camGame', 1.4, (stepCrochet / 1000) * 16, 'quadIn')]]--
		elseif v1 == 'transition' then
			triggerEvent('Add Camera Zoom')
			lockcam = false
			setProperty('camZooming', true)
			playAnim('micthrow', 'hit', false)
		elseif v1 == 'jump' then

			if curStep < 1696 then
				lockcam = true

				setProperty('newpoint.x', 267.5)
				setProperty('newpoint.y', getProperty('camFollow.y') - 100)

				doTweenZoom('camGame', 'camGame', 1, (stepCrochet*4)/1000, 'cubeinout')
				setProperty('defaultCamZoom', 1)
			else
				doTweenX('eh', 'dad', getProperty('dad.x') + 50, 0.3, 'sineinout')
			end
		elseif v1 == 'jump-loop' then
			doTweenY('jump', 'dad', getProperty('dad.y') + 300, (stepCrochet*4)/1000 - 0.01, 'quadin')
		elseif v1 == 'boost' and v2 == 'dad' then
			--doTweenZoom('camGame', 'camGame', 1.4, (stepCrochet*4)/1000, 'elasticout')
			triggerEvent('Add Camera Zoom', 0.8)
			setProperty('camZooming', true)
			setProperty('defaultCamZoom', 1.4)

			lockcam = false
			triggerEvent('Change Moving Camera Pos', getProperty('camFollow.x')..' '..getProperty('camFollow.y'), getProperty('camFollow.x')..' '..getProperty('camFollow.y'))
		end
	elseif n == 'Change Stage' then
		if v1 == 'stardust-speedway-starved-gf' or v1 == 'stardust-speedway-starved-bf' then
			triggerEvent('Change Moving Camera Pos', '820 650', '820 650')

			if v1 == 'stardust-speedway-starved-bf' then
				snapCam(420, 650)
				triggerEvent('Change Moving Camera Pos', '1320 650', '420 650')
				setProperty('defaultCamZoom', 0.85)
			end

			local bfOffsets = {getProperty('Stage.bfXOffset'), getProperty('Stage.bfYOffset')}
			setProperty('Stage.bfXOffset', getProperty('Stage.dadXOffset') - 670)
			setProperty('Stage.bfYOffset', getProperty('Stage.dadYOffset'))
			setProperty('Stage.dadXOffset', bfOffsets[1] + 670)
			setProperty('Stage.dadYOffset', bfOffsets[2])

			triggerEvent('Change Character', 'dad', 'sonic-rotw-running-angry')
			triggerEvent('Change Character', 'boyfriend', 'sonic-gbb-peelout-angry')
			triggerEvent('Change Character', 'gf', 'emptygf')

			for i = 0,3 do
				noteTweenX(i..'Twen', i, ogStrumPos[i+5], 0.2, 'backout')
				noteTweenX((i+4)..'Tween', (i+4), ogStrumPos[i+1], 0.2, 'backout')
			end

			lockcam = false
			setObjectOrder('signpost', getObjectOrder('dad') - 1)
		end
	end
end

ogStrumPos = {}
healthBarPos = {}
jumping = false
function onStartCountdown()
	for i = 0,7 do
		table.insert(ogStrumPos, getPropertyFromGroup('strumLineNotes', i, 'x'))
	end
end

function onCountdownTick(tick)
	local assets = {'countdownOnYourMarks', 'countdownReady', 'countdownSet', 'countdownGo'}

	for i = 1, #assets do
		if i == tick + 1 then
			setProperty(assets[i]..'.visible', 0)
		end
	end
end

function opponentNoteHit(id, note, noteType, isSustain, dType)
	if noteType == 'Alt Animation' and note == 1 then
		cancelTween('glow')
		cancelTween('glow')
		lockcam = false
		setProperty('camZooming', true)
		setProperty('cameraSpeed', 1)
		setProperty('defaultCamZoom', 0.5)
		--doTweenZoom('sighs sexily', 
	end

	health = getProperty('health')
    if getProperty('health') > 0.05 then
        setProperty('health', health- 0.025);
    end

	if isSustain and (curStep >= 1160 and curStep < 1167 or curStep >= 1377 and curStep < 1390) then
		setProperty('dad.animation.curAnim.curFrame', getProperty('dad.animation.curAnim.curFrame') + 1)
	end
end

sDir = {'singLEFT', 'singDOWN', 'singRIGHT', 'singUP'}

function goodNoteHit(id, note, noteType, isSustain, dType)
	setProperty('camZooming', true)
end

fakeCamBooming = false

stepHitFuncs = {
	[119] = function()
		doTweenColor('sonic', 'dad', '0xFFFFFFFF', (stepCrochet*6)/1000, 'linear')
		doTweenColor('iconP2', 'iconP2', '0xFFFFFFFF', (stepCrochet*6)/1000, 'linear')
		runTimer('tweenCrap', 0.01)

		setPropertyFromGroup('boyfriend.cameraPosition', 0, 0, getPropertyFromGroup('boyfriend.cameraPosition', 0, 0) + 150)
		doTweenZoom('camGame', 'camGame', 0.85, (stepCrochet*18)/1000, 'cubeinout')
		setProperty('defaultCamZoom', 0.85)
	end,

	[125] = function()
		setProperty('dad.curColor', getColorFromHex('0xFFFFFFFF'))
	end,

	[783] = function()
		setProperty('camZooming', true)
		lockcam = false;
	end,
	
	[871] = function()
		setProperty('newpoint.x', getProperty('camFollow.x'))
		setProperty('newpoint.y', getProperty('camFollow.y'))
		lockcam = true
		doTweenX('newpoint', 'newpoint', getProperty('newpoint.x') + 300, (stepCrochet / 1000) * 24, 'sineOut')
		doTweenY('newpointY', 'newpoint', getProperty('newpoint.y') - 50, (stepCrochet / 1000) * 24, 'sineIn')
		doTweenZoom('backup', 'camGame', getProperty("Stage.camZoom") - 0.15, (stepCrochet / 1000) * 20, 'quintIn')
	end,
	
	[880] = function()
		setProperty('newpoint.x', getProperty('camFollow.x'))
		setProperty('newpoint.y', getProperty('camFollow.y'))
		--doTweenX('newpoint', 'newpoint', getProperty('newpoint.x') + 150, (stepCrochet / 1000) * 15, 'sineOut')
		--doTweenY('newpointY', 'newpoint', getProperty('newpoint.y') + 100, (stepCrochet / 1000) * 15, 'sineIn')
		--doTweenY('newpoint', 'newpoint', 545, (stepCrochet / 1000) * 15, 'quadOut')
		doTweenZoom('backup', 'camGame', getProperty("Stage.camZoom") - 0.15, (stepCrochet / 1000) * 15, 'quadIn')
	end,

	[900] = function()
		doTweenX('spin', 'boyfriend', getProperty('boyfriend.x') - 1800, (stepCrochet / 1000) * 2, 'sineOut')
		triggerEvent('Add Camera Zoom', 0.2)
		doTweenZoom('backup2', 'camGame', getProperty("camGame.zoom") - 0.2, (stepCrochet / 1000) * 2, 'sineOut')
		lockcam = true
		doTweenX('newpoint', 'newpoint', getProperty('newpoint.x') - 400, (stepCrochet / 1000) * 2, 'sineOut')

		changeDadAuto('sonic-rotw-angry', true)
		triggerEvent('Play Animation', 'shocked', 'dad')	

		for i = 0,3 do
			noteTweenX(i..'Twen', i, ogStrumPos[i+5], 0.2, 'backout')
			noteTweenX((i+4)..'Tween', (i+4), ogStrumPos[i+1], 0.2, 'backout')
		end
	end,

	[903] = function()
		triggerEvent('Play Animation', 'jump', 'dad')
	end,

	[908] = function()
		triggerEvent('Play Animation', 'boost', 'dad')
		doTweenX('boost', 'dad', getProperty('dad.x') - 2000, (stepCrochet / 1000) * 4, 'sineOut')
		doTweenY('boost2', 'dad', getProperty('dad.y') + 200, (stepCrochet / 1000) * 12, 'sineOut')
		triggerEvent('Screen Shake', '0.1, 0.007', '0.1, 0.004');
		cameraFlash('game', '0xABFFFFFF', 0.5)
		addEffect('game', 'ca', 0.003)
	end,
	
	[1056] = function()
		doTweenX('sonic', 'boyfriend', getProperty('dad.x'), ((stepCrochet / 1000) * 128), 'cubein')
	end,
	
	[1072] = function()
		lockcam = true
		setProperty('newpoint.x', getProperty('camFollow.x'))
		setProperty('newpoint.y', getProperty('camFollow.y'))
		doTweenZoom('popoff', 'camGame', 1.4, ((stepCrochet / 1000) * 16) * 6, 'quadIn')
		doTweenX('newpoint', 'newpoint', getProperty('newpoint.x') + 550, ((stepCrochet / 1000) * 16) * 6, 'quadOut')
		doTweenX('newal', 'newal', getRandomFloat(0.8, 1), ((stepCrochet / 1000) * 16) * 6, 'linear')
		stageStuff = getMapKeys('Stage.swagBacks')
		for i = 1, #stageStuff do
			doTweenColor(stageStuff[i], stageStuff[i], '626362', ((stepCrochet / 1000) * 16) * 6, 'linear')
		end
		setProperty('camZooming', false)
	end,
	
	[1150] = function()
		cancelTween('sonic')
		cancelTween('newpoint')
		setProperty('newpoint.x', 167.5 + 150)
		setProperty('newpoint.y', 650)
		setProperty('cameraSpeed', 2)
		doTweenX('sonic', 'boyfriend', 190, ((stepCrochet / 1000) * 8), 'backout')
	end,
	
	[1156] = function()
		setProperty('newpoint.x', 1067.5+150)
		setProperty('newpoint.y', 650)
	end,
	
	[1168] = function()
		for i = 1, #stageStuff do
			doTweenColor(stageStuff[i], stageStuff[i], 'FFFFFF', 0.6, 'quadOut')
		end
	end,
	
	[1172] = function()
		setProperty('dad.animation.paused', true)
		setProperty('dad.specialAnim', true)
	end,
	
	[1174] = function()
		fakeCamBooming = false
		setProperty('newpoint.x', getProperty('camFollow.x'))
		setProperty('newpoint.y', getProperty('camFollow.y'))
		setProperty('defaultCamZoom', getProperty("Stage.camZoom"))
	end,

	[1184] = function()
		setProperty('dad.animation.curAnim.paused', false)
		setProperty('camZooming', true)
		--removeLuaSprite('evenmoresparkles', true)
	end,

	[1406] = function()
		setProperty('signpost.velocity.x', 6000)
	end,

	[1409] = function()
		objectPlayAnimation('signpost', 'spin', true)
		runTimer('warpgbb', 0.15, 15)
	end,

	[1412] = function()
		runTimer('warprotw', 0.15, 15)
	end,

	[1416] = function()
		doTweenX('stardust', 'stardustGFSpeedObj', 8000, (stepCrochet*8)/1000, 'cubeinout')
	end,

	[1424] = function()
		setProperty('stardustGFSpeedObj.x', 10000)
		triggerEvent('Add Camera Zoom', 0.2, 0,1)
		doTweenX('sonic', 'boyfriend', getProperty('boyfriend.x') - 2000, (stepCrochet*2)/1000, 'linear')
	end,

	[1432] = function()
		doTweenX('sonic2', 'dad', getProperty('dad.x') - 4000, (stepCrochet*2)/1000, 'linear')
		setProperty('sonicraboost.alpha', 1)
		setProperty('sonicraboost.visible', true)
		triggerEvent('Add Camera Zoom', 0.2, 0.1)
		doTweenAlpha('white', 'whiteScreen', 1, (stepCrochet*4)/1000, 'linear')
		addEffect('game', 'ca', 0.003)
	end,

	[1440] = function()
		doTweenAlpha('white', 'whiteScreen', 0, (stepCrochet*4)/1000, 'linear')
	end,

	[1688] = function()
		doTweenZoom('camGam', 'camGame', 0.5, 1, 'backinout')
		setProperty('defaultCamZoom', 0.5)
		triggerEvent('Change Moving Camera Pos', '820 650', '820 650')
	end,

	[1696] = function()
		doTweenX('stardust', 'stardustBFSpeedObj', 0, (stepCrochet*16)/1000, 'cubeinout')
	end,
	
	[1710] = function()
		setProperty('newpoint.x', getProperty('camFollow.x'))
		setProperty('newpoint.y', getProperty('camFollow.y'))
		lockcam = true
		doTweenX('newpoint', 'newpoint', getProperty('newpoint.x') - 600, (stepCrochet / 1000) * (16 - 2), 'quadInOut')
		doTweenZoom('jerk >:', 'camGame', 1.5, (stepCrochet / 1000) * (16 - 2), 'quadIn')
	end,
	
	[1724] = function()
		setProperty('newpoint.x', 867.5)
		setProperty('newpoint.y', 545)
		cancelTween('jerk >:')
		setProperty('defaultCamZoom', getProperty("Stage.camZoom") + 0.1)
		doTweenZoom('camGam', 'camGame', getProperty('defaultCamZoom'), 1, 'cubeinout')
	
		lockcam = false
	end,

	[1760] = function()
		setProperty('defaultCamZoom', 0.85)
		triggerEvent('Change Moving Camera Pos', '1320 650', '420 650')
	end,

	[1840] = function()
		doTweenZoom('camGam', 'camGame', 0.7, (stepCrochet*7.5)/1000, 'backinout')
		triggerEvent('Change Moving Camera Pos', '820 650', '820 650')
		setProperty('defaultCamZoom', 0.7)
	end,

	[1856] = function()
		cameraFlash('hud', '0xFFFFFFFF', 1)
		setProperty('camGame.zoom', 1.4)
		doTweenZoom('done', 'camGame', 0.7, (stepCrochet / 1000) * (16), 'backout')
		setProperty('defaultCamZoom', 0.7)
	end,

	[1918] = function()
		setProperty('defaultCamZoom', 0.85)
		triggerEvent('Change Moving Camera Pos', '1320 650', '1320 650')
	end,

	[1920] = function()
		triggerEvent('Change Moving Camera Pos', '1320 650', '420 650')
	end,

	[1984] = function()
		triggerEvent('Change Moving Camera Pos', '820 650', '820 650')
		setProperty('defaultCamZoom', 0.6)
	end,
}

shadowTag = 'shadow'
shadowCount = 0
shadowAlpha = 0.1

function createShadow(char, strong)
	char = getCharacter(char)
	
	if (shadowCount > 999) then shadowCount = 0 end
	local tag = shadowTag .. char .. shadowCount
	
	local props = getProperties(char, {
		image = 'imageFile',
		frame = 'animation.frameName',
		x = 'x',
		y = 'y',
		scaleX = 'scale.x',
		scaleY = 'scale.y',
		offsetX = 'offset.x',
		offsetY = 'offset.y',
		flipX = 'flipX'
	})
	
	--local Ctable = {'000000', 'FFFFFF', '696969', '626362', '9E9E9E'}
	local wackyCtable = {'E0CE5D', 'E0B05D', 'E0835D', 'CFE05D', '9E9E9E'}
	
	makeAnimatedLuaSprite(tag, props.image, props.x, props.y)
	addAnimationByPrefix(tag, 'stuff', props.frame, 0, false)
	scaleObject(tag, props.scaleX, props.scaleY, false)
	setProperty(tag .. '.flipX', props.flipX)
	offsetObject(tag, props.offsetX, props.offsetY)
	setProperty(tag .. '.alpha', shadowAlpha)
	setBlendMode(tag, 'add')
	setProperty(tag .. '.color', getColorFromHex(wackyCtable[math.random(1, 5)]))
	
	addLuaSprite(tag, false)
	setObjectOrder(tag, getObjectOrder(char) - 1)
	
	if strong == true then
		doTweenY('YAx' .. tag, tag, props.y - 500, 1.5, 'quadOut')
		doTweenAlpha('Ang' .. tag, tag, 0, 1, 'quadIn')
		doTweenColor('COL' .. tag, tag, 'FFFFFF', 1.3, 'linear')
	else
		doTweenY('YAx' .. tag, tag, props.y - 300, 0.85, 'quadIn')
		doTweenAlpha('Ang' .. tag, tag, 0, 0.8, 'quadOut')
	end
	
	shadowCount = shadowCount + 1
end


shadowLegCount = 0
function createImageShadow(img, strong)
	char = img

	if (shadowLegCount > 999) then shadowLegCount = 0 end
	local tag = shadowTag .. char .. shadowLegCount
	
	local props = getProperties(char, {
		image = 'graphic.key',
		frame = 'animation.frameName',
		x = 'x',
		y = 'y',
		scaleX = 'scale.x',
		scaleY = 'scale.y',
		offsetX = 'offset.x',
		offsetY = 'offset.y',
		flipX = 'flipX'
	})
	
	--local Ctable = {'000000', 'FFFFFF', '696969', '626362', '9E9E9E'}
	local wackyCtable = {'E0CE5D', 'E0B05D', 'E0835D', 'CFE05D', '9E9E9E'}
	
	makeAnimatedLuaSprite(tag, props.image, props.x, props.y)
	addAnimationByPrefix(tag, 'stuff', props.frame, 0, false)
	scaleObject(tag, props.scaleX, props.scaleY, false)
	setProperty(tag .. '.flipX', props.flipX)
	offsetObject(tag, props.offsetX, props.offsetY)
	setProperty(tag .. '.alpha', shadowAlpha)
	setBlendMode(tag, 'add')
	setProperty(tag .. '.color', getColorFromHex(wackyCtable[math.random(1, 5)]))
	
	addLuaSprite(tag, false)
	setObjectOrder(tag, getObjectOrder(char) - 1)
	
	if strong == true then
		doTweenY('YAx' .. tag, tag, props.y - 500, 1.5, 'quadOut')
		doTweenAlpha('Ang' .. tag, tag, 0, 1, 'quadIn')
		doTweenColor('COL' .. tag, tag, 'FFFFFF', 1.3, 'linear')
	else
		doTweenY('YAx' .. tag, tag, props.y - 300, 0.85, 'quadIn')
		doTweenAlpha('Ang' .. tag, tag, 0, 0.8, 'quadOut')
	end
	
	shadowLegCount = shadowLegCount + 1
end

function offsetObject(obj, x, y)
	setProperty(obj .. '.offset.x', x)
	setProperty(obj .. '.offset.y', y)
end

function getProperties(par, props)
	local t = {}
	for i, v in pairs(props) do
		local ind = type(i) == 'string' and i or v
		t[ind] = getProperty(par .. '.' .. v)
	end
	return t
end

function getCharacter(char)
	if (type(char) ~= 'string') then return 'dad' end; char = char:lower()
	if (char:sub(1, 2) == 'bf' or char:sub(1, 3) == 'boy') then return 'boyfriend'
	elseif (char:sub(1, 2) == 'gf' or char:sub(1, 4) == 'girl') then return 'gf' end
	return 'dad'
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
