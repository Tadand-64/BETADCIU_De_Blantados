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
			return cz(id, tonumber(z) or 1, ...)
		end
	end
end


function start()
	--i need to add these before the oncreate scripts
	addLuaScript('custom_events/Cinematics')
	addLuaScript('custom_events/Cam Boom Speed')

	--removeShit('image', 'characters/UnloadedNeneSpeaker')
	--removeShit('sound', 'mods/BETADCIU/songs/forces/Voices')

	addTheDamnSprites()
	makeCharacters()

	--debugPrint(getMapKeys('Stage.swagBacks'))

	for i = 1, #bigSprites do
		setProperty(bigSprites[i]..'.alpha', 0)
	end

	makeHealthIcon('iconP4', 'shadow-dean', false)
    setObjectOrder('iconP4', getObjectOrder('iconP2') + 1)
    setProperty('iconP4.alpha', 0)

    makeHealthIcon('iconP3', 'solid', true)
    setObjectOrder('iconP3', getObjectOrder('iconP1') + 1)
    setProperty('iconP3.alpha', 0)

	iconY = getProperty('iconP1.y')
end

iconY = 0

tops = {'top1', 'top2'}
bigSprites = {'sansbg', 'monikabg', 'sans', 'monika'}

function removeShit(tag, key)
	if tag == 'sound' then
		removeCurrentTrackedSound(key)
		doFunction('uncacheSound', key)
	else
		removeCurrentTrackedAsset(key)
		doFunction('uncacheImage', key)
	end
end

function onCreate()
	--preload.txt is outdated lol. still need to use the stage one tho
	for i = 1, #loadChars do
		addCharacterToList(loadChars[i])
	end
	
	--setObjectCamera('greenHill', 'hud')
end

function onUpdate()
	if getProperty('songStarted') == true then
		local currentBeat = (getPropertyFromClass("Conductor", "songPosition") / 1000)*(bpm/60)

		if getProperty('dad.curCharacter') == 'liquid-guitar' and getProperty('dad.animation.curAnim.name') == 'singDOWN-alt' and getProperty('dad.animation.curAnim.finished') then
			setProperty('dad.stopIdle', false)
			characterPlayAnim('dad', 'idle', true)
		end

		if liquidIsMoving == true then
			local clip = {'whiteScreen', 'fakegf', 'fakejim'}

			addClipRect('whiteScreen', 600+getProperty('liquidtransition.x'), 0, 3000, 3000)
			addClipRect('fakegf', 0+getProperty('liquidtransition.x'), 0, 3000, 3000)
			addClipRect('fakejim', -200+getProperty('liquidtransition.x'), 0, 3000, 3000)
		end

		if walking == true then
			setProperty(walkingChar..'.y', walkingCharY - 5 * math.cos((currentBeat* 2) * math.pi))
		end

		if curStep == 768 then
			objectPlayAnimation('screen', 'screen9', true)
		end
	
		if getProperty('iconP4.alpha') == 1 then
			setProperty('iconP4.scale.x', getProperty('iconP2.scale.x'))
			setProperty('iconP4.scale.y', getProperty('iconP2.scale.y'))
	
			setProperty('iconP4.animation.curAnim.curFrame', getProperty('iconP2.animation.curAnim.curFrame'))
		end
	
		if getProperty('iconP3.alpha') == 1 then
			setProperty('iconP3.scale.x', getProperty('iconP1.scale.x'))
			setProperty('iconP3.scale.y', getProperty('iconP1.scale.y'))
			setProperty('iconP3.animation.curAnim.curFrame', getProperty('iconP1.animation.curAnim.curFrame'))
		end

		
		if useDoubleDadIcons == true then
			setProperty('opponentIconScale', 1.05)
			setProperty('iconP4.x', getProperty('iconP2.x') - 50)
			setProperty('iconP4.alpha', 1)
		end
	
		if useDoubleBFIcons == true then
			setProperty('playerIconScale', 1.05)
			setProperty('iconP3.x', getProperty('iconP1.x') + getProperty('newpoint.x'))
			setProperty('iconP3.alpha', 1)
		end

		if useDoubleDadIcons == false and getProperty('opponentIconScale') ~= 1.2 then
			setProperty('opponentIconScale', 1.2)
		end

		if useDoubleBFIcons == false and getProperty('playerIconScale') ~= 1.2 then
			setProperty('playerIconScale', 1.2)
		end

	end
end

function onUpdatePost()
	shadowAlpha = getProperty('newal.x')

	if useDoubleBFIcons == true then
		if getProperty('iconP1.y') ~= iconY - 20 then
			setProperty('iconP1.y', iconY - 20)
			setProperty('iconP3.y', getProperty('iconP1.y') + 40)
		end

		if getProperty('iconP3.animation.name') == 'solid' and curStep >= 1056 and curStep < 1152 then
			setProperty('iconP3.scale.x', getProperty('iconP1.scale.x') + 0.15)
			setProperty('iconP3.scale.y', getProperty('iconP1.scale.y') + 0.15)
		end
	end

	if useDoubleDadIcons == true then
		if getProperty('iconP2.y') ~= iconY - 20 then
			setProperty('iconP2.y', iconY - 20)
			setProperty('iconP4.y', getProperty('iconP2.y') + 40)
		end
	end
end

function onBeatHit()

end

turnOnBotplay = false

liquidIsMoving = false
loadChars = {}

stageStuff = {'stageFront', 'stageCrowd', 'bg', 'stageLight', 'stageLight2', 'stageStuff'}

function onStepHit()

	if curStep == 500 then
		doTweenZoom('camGame', 'camGame', 0.9, (stepCrochet*12)/1000, 'sineinout')
		setProperty('defaultCamZoom', 0.9)
		triggerEvent('Cinematics', '1', "");
	end

	if curStep == 500 or curStep == 508  then
		changeStage('dorklyHill')
		changeDadAuto('dorkly-sonic')
		changeBFAuto('sonic-sss')
		triggerEvent('Screen Shake', '0.1, 1', '0.1, 1');
		setProperty('defaultCamZoom', 0.9)
	end

	if curStep == 504 then
		changeStage('greenHill-santiago')
		changeDadAuto('santiago')
		changeBFAuto('sonic-s')
		triggerEvent('Screen Shake', '0.1, 1', '0.1, 1');
		setProperty('defaultCamZoom', 0.9)
	end

	if curStep == 512 then
		setProperty('defaultCamZoom', 1.1)
		triggerEvent('Cam Boom Speed', 4, 2);
	end

	if curStep == 624 then
		triggerEvent('Cinematics', '2', "");
		triggerEvent('Cam Boom Speed', 4, 0);
	end

	if curStep == 636 then
		triggerEvent('Cam Boom Speed', 4, 3);
	end

	if curStep == 640 or curStep == 704 then
		setProperty('defaultCamZoom', 0.9)
	end

	if curStep == 686 then
		setProperty('defaultCamZoom', 1)
	end

	if curStep == 750 then
		setProperty('defaultCamZoom', 1.1)
		doTweenAlpha('camHUD', 'camHUD', 0, 0.2, 'linear')

		if getPropertyFromClass("flixel.FlxG", 'save.data.botplay') == false then
            turnOnBotplay = true
            setPropertyFromClass("flixel.FlxG", 'save.data.botplay', true)
        end
	end

	if curStep == 762 then
		setProperty('boyfriend.stopIdle', true)
		characterPlayAnim('boyfriend', 'yeah', true)
		setProperty('boyfriend.animation.curAnim.curFrame', 2)
		setProperty('defaultCamZoom', 2)
		doTweenZoom('camGame', 'camGame', 2.3, 0.2, 'elasticinout')
		setProperty('cameraSpeed', (0.5/0.04))
		setCamFollow(970, 450)
	end

	if curStep == 768 then
		if turnOnBotplay == true then
            turnOnBotplay = false
            setPropertyFromClass("flixel.FlxG", 'save.data.botplay', false)
        end

		triggerEvent('Cam Boom Speed', 2, 2);

		setProperty('cameraSpeed', 1)
		doTweenAlpha('camHUD', 'camHUD', 1, 0.1, 'linear')
		changeStage('delcapo')
		snapCam(1025, 330)
		setPropertyFromClass('flixel.FlxG', 'camera.zoom', 2.3)
		objectPlayAnimation('screen', 'screen9', true)
		changeGFAuto('nogf')
		changeDadAuto('tioda')
		changeBFAuto('kaguya-b-angry')
		setProperty('defaultCamZoom', 0.8)
	end

	if curStep == 864 then
		changeLuaCharacter('dad1', 'eduardo')
		setObjectOrder('dad1', getObjectOrder('BackCrowd')+1)
		setProperty('dad1.color', getColorFromHex('0xFFEBBFF5'))
		setProperty('dad1.curColor', getColorFromHex('0xFFEBBFF5'))
		characterZoom('dad1', 0.65)
		setProperty('dad1.x', getProperty('dad1.x') - 100)
		setProperty('dad1.y', getProperty('dad1.y') - 150)
		doTweenX('dad1', 'dad1', getProperty('dad1.x') + 400, (stepCrochet*12)/1000, 'linear')
		walking = true
		walkingChar = 'dad1'
		walkingCharY = getProperty(walkingChar..'.y')
	end

	if curStep == 878 or curStep == 882 or curStep == 886 then
		doTweenY('dad1Y', 'dad1', walkingCharY, 0.1)
		walking = false
		setProperty('dad1.stopIdle', true)
		characterPlayAnim('dad1', 'well', true)
	end

	if curStep == 890 then
		characterPlayAnim('dad1', 'uhoh', true)

		doTweenY('dad1TwenY', 'dad1', getProperty('dad1.y') + (400), 0.3, 'backinout')
	end

	if curStep == 892 then
		addClipRect('dad1', 0, 0, getProperty('dad1.width'), 200) -- so that you don't see him fall 
	end

	if curStep == 894 then
		setProperty('dad1.alpha', 0)
		changeStage('mspaintvoid')
		changeDadAuto('eduardo')
		changeGFAuto('gf-unwellis')
		changeBFAuto('jimunwell')
		instantSnapCam(355, 755)
		setPropertyFromClass('flixel.FlxG', 'camera.zoom', getProperty('defaultCamZoom'))

		addEffect('dad', 'grayscale')
		addEffect('iconP2', 'grayscale')
		addEffect('healthBar', 'grayscale')

		setProperty('dad.stopIdle', true)
		characterPlayAnim('dad', 'uhoh', true)
		setProperty('dad.angle', -90)
		setProperty('dad.x', getProperty('dad.x') - 200)
		setProperty('dad.y', getProperty('dad.y') - 600)
		doTweenY('dadcrash', 'dad', getProperty('dad.y') + 1000, (stepCrochet*2)/1000, 'backout')
		setProperty('dad.animation.curAnim.curFrame', 6)
	end

	if curStep == 900 then
		setProperty('dad.stopIdle', false)
	end

	if curStep == 978 then
		doTweenX('liquidX', 'liquidtransition', 50, (stepCrochet*4)/1000, 'backout')
		doTweenY('liquidY', 'liquidtransition', 100, (stepCrochet*4)/1000, 'backout')
		characterPlayAnim('liquidtransition', 'sigh', true)
	end

	if curStep == 991 then
		characterPlayAnim('liquidtransition', 'hurt', true)
		setProperty('liquidtransition.animation.curAnim.curFrame', 22)
	end

	if curStep == 992 then
		doTweenX('liquidX', 'liquidtransition', getProperty('liquidtransition.x') + 1500, (stepCrochet*4)/1000)
		setProperty('whiteScreen.alpha', 1)
		setObjectCamera('whiteScreen', 'game')
		changeLuaCharacter('fakejim', 'jimunwell')
		setProperty('fakegf.alpha', 1)
		setProperty('fakegf.x', getProperty('gf.x'))
		setProperty('fakegf.y', getProperty('gf.y'))

		setProperty('fakejim.y', getProperty('fakejim.y') - 255)
		setProperty('fakegf.y', getProperty('fakegf.y') - 255)

		liquidIsMoving = true
	end

	if curStep == 992 then
		changeStage('stage-singstar')
		changeDadAuto('liquid')
		setProperty('dad.x', getProperty('dad.x') - 1500)
		changeBFAuto('jimmy')
		changeGFAuto('gf-kacey')
		instantSnapCam(875, 500)
		setScrollFactor('gf', 1, 1)
		setProperty('iconP2.shader', nil)
		setProperty('healthBar.shader', nil)

		triggerEvent('Cam Boom Speed', 2, 2);

		setObjectOrder('whiteScreen', getObjectOrder('stageCrowd')+1)
		setObjectOrder('fakegf', getObjectOrder('whiteScreen') + 1)
		setObjectOrder('fakejim', getObjectOrder('fakegf') + 1)
	end

	if curStep == 996 then
		doTweenX('dadX', 'dad', getProperty('dad.x') + 1500, (stepCrochet*4)/1000, 'backout')
		setProperty('dad.stopIdle', true)
		characterPlayAnim('dad', 'hurt', true)
		setProperty('dad.animation.curAnim.curFrame', 24)
	end

	if curStep == 1000 then
		changeDadAuto('liquid-guitar')
		setProperty('dad.stopIdle', true)
		characterPlayAnim('dad', 'hey', true)
	end

	if curStep == 1004 then
		setProperty('dad.stopIdle', false)
	end

	if curStep == 1008 then
		changeLuaCharacter('boyfriend1', 'solid-guitar')
		setProperty('boyfriend1.stopIdle', true)
		setObjectOrder('boyfriend1', getObjectOrder('boyfriend') + 1)
		characterPlayAnim('boyfriend1', 'transition', true)
		setProperty('boyfriend1.animation.curAnim.curFrame', 4)
		setProperty('boyfriend1.x', getProperty('boyfriend1.x') + 1500)
		doTweenX('bf1X', 'boyfriend1', getProperty('boyfriend1.x') - 1500, (stepCrochet*4)/1000, 'backout')

		doTweenX('bfX', 'boyfriend', getProperty('boyfriend.x') - 250, (stepCrochet*4)/1000, 'quadout')

		useDoubleBFIcons = true
	end

	if curStep == 1016 then
		setProperty('boyfriend1.animation.curAnim.curFrame', 17)
	end

	if curStep == 1020 then
		setProperty('boyfriend1.stopIdle', false)
		liquidIsMoving = false

		setProperty('whiteScreen.clipRect', nil)
		setObjectCamera('whiteScreen', 'hud')
		setProperty('whiteScreen.alpha', 0)
	end

	if curStep == 1055 then
		setProperty('camZooming', false)
	end

	if curStep == 1056 then
		doTweenAlpha('redmenace', 'redmenace', 1, ((stepCrochet / 1000) * 16) * 6 / 2, 'quadIn')
		doTweenZoom('popoff', 'camGame', 1.3, ((stepCrochet / 1000) * 16) * 6, 'quadIn')
	
		doTweenX('newal', 'newal', getRandomFloat(0.8, 1), ((stepCrochet / 1000) * 16) * 6, 'linear')

		for i = 1, #stageStuff do
			doTweenColor(stageStuff[i], stageStuff[i], '626362', ((stepCrochet / 1000) * 16) * 6, 'linear')
		end
		

		setProperty('boyfriend1.alpha', 0)
		setProperty('jimmy.alpha', 1)
		setObjectOrder('jimmy', getObjectOrder('boyfriend') - 1)
		setProperty('jimmy.x', getProperty('boyfriend.x'))
		setProperty('jimmy.y', getProperty('boyfriend.y'))
		characterPlayAnim('jimmy', 'idle', true)
		
		changeBFAuto('solid-guitar')

		changeBFIcon('jimmy')
		updateHealthbar('', getProperty('jimmy.iconColor'))

		doTweenAlpha('iconP1', 'iconP1', 0, ((stepCrochet / 1000) * 16), 'quadIn')
		doTweenY('iconP3Y', 'iconP3', iconY, ((stepCrochet / 1000) * 16), 'quadIn')
		doTweenX('newpoint', 'newpoint', 0, ((stepCrochet / 1000) * 16), 'quadIn')
		runTimer('tweenCrap', 0.00001)
	end

	if curStep == 1056 then 
		setProperty('boyfriend.stopIdle', true)
		characterPlayAnim('boyfriend', 'reaction')
		--triggerEvent('Cam Boom Speed', 10000000, 0);
	end


	if curStep >= 1056 and curStep < 1160 then
		createShadow('dad', curStep > 1152 and true)
	end
	
	if curStep == 1072 then
		characterPlayAnim('boyfriend', 'reaction-loop')
	end

	if curStep == 1104 then
		characterPlayAnim('boyfriend', 'reaction')
		setProperty('boyfriend.animation.curAnim.curFrame', 13)
	end
	
	if curStep == 1120 then
		setProperty('gf.stopIdle', true)
		characterPlayAnim('gf', 'love', true)
	end

	if curStep == 1134 then
		setProperty('cameraSpeed', (0.3/0.04))
	end

	if curStep == 1136 or curStep == 1138 or curStep == 1141 or curStep == 1143	 or curStep == 1146 then
		setProperty('jimmy.stopIdle', true)
		characterPlayAnim('jimmy', 'chuckle', true)
		
	end

	if curStep == 1143 then
		changeBFAuto('solid-mad')
		setProperty('boyfriend.stopIdle', true)
		characterPlayAnim('boyfriend', 'transition')
	end

	if curStep == 1148 then
		local jimX = getProperty('jimmy.x')
		local jimY = getProperty('jimmy.y')
		makeLuaCharacter('jimmy', 'jimmy', false)
		setObjectOrder('jimmy', getObjectOrder('boyfriend') - 1)
		setProperty('jimmy.stopIdle', true)
		setProperty('jimmy.x', jimX)
		setProperty('jimmy.y', jimY)
		characterPlayAnim('jimmy', 'ohshit', true)
	end

	if curStep == 1147 then
		characterPlayAnim('gf', 'shocked', true)
		triggerEvent('Screen Shake', "0.3, 0.01", "0.2, 0.02");
	end

	if curStep == 1152 then
		setProperty('cameraSpeed', 1)
		setProperty('camZooming', true)
		triggerEvent('Cam Boom Speed', 2, 2);
		setProperty('boyfriend.stopIdle', false)
		
		setProperty('dad.stopIdle', true)
		characterPlayAnim('dad', 'singDOWN-alt', true)

	
		--setProperty('gfSpeed', 1)
		--characterPlayAnim('gf', 'danceLeft', true)

		setProperty('redmenace.alpha', 1)
		doTweenAlpha('byemenace', 'redmenace', 0, 0.7, 'quadOut')
		for i = 1, #stageStuff do
			doTweenColor(stageStuff[i], stageStuff[i], 'FFFFFF', 0.6, 'quadOut')
		end
		
		changeLuaCharacter('boyfriend1', 'lord-x')
		setProperty('boyfriend1.x', getProperty('boyfriend1.x') + 300)
		setObjectOrder('boyfriend1', getObjectOrder('jimmy') - 1)

		useDoubleBFIcons = true
		setProperty('newpoint.x', 40)
		changeAddedIcon('iconP3', getProperty('boyfriend1.healthIcon'))
	end

	if curStep == 1176 then
		characterPlayAnim('gf', 'shocked-loop', true)
		characterPlayAnim('jimmy', 'ohshit-loop', true)
	end

	if curStep == 1216 then
		changeStage('cys-new')
		changeDadAuto('exe-cys-2')
		changeBFAuto('dark-sonic-v')
		setProperty('gf.alpha', 0)
		setProperty('jimmy.alpha', 0)
		setProperty('exejump.alpha', 1)
		runTimer('exefade', 0.15)

		setProperty('top1.x', -100)
		setProperty('top1.y', 600)

		setProperty('top2.x', 700)
		setProperty('top2.y', 600)

		characterZoom('boyfriend', 0.8)
		changeLuaCharacter('dad1', 'shadow-dean')
		changeLuaCharacter('boyfriend1', 'lse')
	
		setObjectOrder('dad1', getObjectOrder('dad') - 1)
		setObjectOrder('boyfriend1', getObjectOrder('boyfriend') - 1)

		setObjectOrder('top1', getObjectOrder('dad') - 1)
		setObjectOrder('top2', getObjectOrder('boyfriend') - 1)

		local chars = {'dad', 'boyfriend'}
		for i = 1, #chars do
			characterZoom(chars[i]..'1', 0.8)
		end
		
		setProperty('boyfriend1.x', 450)
		setProperty('boyfriend1.y', 0)

		setProperty('dad1.x', -350)
		setProperty('dad1.y', -70)

		setProperty('dad.x', getProperty('dad.x') -  150)
		--setProperty('boyfriend.x', getProperty('boyfriend.x') + 100)

		setProperty('boyfriend.y', getProperty('boyfriend.y') + 100)

		useDoubleDadIcons = true
		changeAddedIcon('iconP3', getProperty('boyfriend1.healthIcon'))
	end

	if curStep == 1272 then
		setObjectOrder('sansbg', getObjectOrder('boyfriend') + 1)
		for i = 1, #bigSprites do
			setProperty(bigSprites[i]..'.alpha', 1)

			if i > 1 then
				setObjectOrder(bigSprites[i], getObjectOrder(bigSprites[i-1]) + 1)
			end

			if i % 2 == 0 then
				setProperty(bigSprites[i]..'.y', getProperty(bigSprites[i]..'.y') + 1500)
			else
				setProperty(bigSprites[i]..'.y', getProperty(bigSprites[i]..'.y') - 1500)
				doTweenY(bigSprites[i], bigSprites[i], getProperty(bigSprites[i]..'.y') + 1500, (stepCrochet*2)/1000, 'quadOut')
			end
		end

		setObjectOrder('sans', getObjectOrder('sansbg') + 1)
		setObjectOrder('pixelthing', getObjectOrder('monika') + 1)
	end

	if curStep == 1276 then
		for i = 1,#bigSprites do
			if i % 2 == 0 then
				doTweenY(bigSprites[i], bigSprites[i], getProperty(bigSprites[i]..'.y') - 1500, (stepCrochet*2)/1000, 'quadOut')
			end
		end
	end

	if curStep == 1280 then
		cameraFlash('hud', '0xFFFFFF', 1, true)
		screenCenter('pixelthing')
		setProperty('pixelthing.x', getProperty('pixelthing.x') - 30)
		changeDadIcon('sans-ic-battle')
		changeBFIcon('bigmonika')
		setProperty('dad.curCharacter', 'exe-cys-lskldakl')
		updateHealthbar(getProperty('sans.iconColor'), getProperty('monika.iconColor'))
		setProperty('iconP2.y', getProperty('iconP1.y'))
		setProperty('pixelthing.alpha', 1)

		useDoubleBFIcons = false
		useDoubleDadIcons = false
		setProperty('iconP1.y', iconY)
		setProperty('iconP2.y', iconY)
		setProperty('iconP3.alpha', 0)
		setProperty('iconP4.alpha', 0)
	end

	if curStep == 1398 then
		for i = 1,2 do
			setObjectOrder('curtain'..i, getObjectOrder('pixelthing') + 1)
			setProperty('curtain'..i..'.alpha', 1)
			objectPlayAnimation('curtain'..i, 'closing',  true)

			local moveNo = -800
			if i == 2 then
				moveNo = 800
			end

			setProperty('curtain'..i..'.x', getProperty('curtain'..i..'.x') + moveNo)
			
			doTweenX('curtain'..i..'Twen', 'curtain'..i, getProperty('curtain'..i..'.x') - moveNo, (stepCrochet*6)/1000, 'sinein')
		end
	end

	if curStep == 1408 then	
		changeStage('stage-ourple')
		changeHSB('bg', -170, 100, -55)
		changeHue('stageFront', 160)
		changeHue('stageCurtains', 160)

		for i = 1, #bigSprites do
			setProperty(bigSprites[i]..'.alpha', 0)
		end

		removeLuaSprite('top1', true)
		removeLuaSprite('top2', true)

		setProperty('pixelthing.alpha', 0)

		misc = {'ourple', 'phone'}

		changeGFAuto('gf-aloe')
		setScrollFactor('gf', 1, 1)

		for i = 1, #misc do
			setObjectOrder(misc[i], getObjectOrder('gf')-1)
			setProperty(misc[i]..'.alpha', 1)
		end
	
		setProperty('ourple.x', getPropertyFromGroup('ourple.positionArray', 0, 0) + getProperty('Stage.gfXOffset') + 860)
		setProperty('ourple.y', getPropertyFromGroup('ourple.positionArray', 1, 1) + getProperty('Stage.gfYOffset') + 10)
		setProperty('phone.x', getPropertyFromGroup('phone.positionArray', 0, 0) + getProperty('Stage.gfXOffset') + 120)
		setProperty('phone.y', getPropertyFromGroup('phone.positionArray', 1, 1) + getProperty('Stage.gfYOffset') + 80)

		changeDadAuto('matpat-o')
		changeBFAuto('haachama')
		changeLuaCharacter('dad1', 'bf-nenechi-scream')
		changeLuaCharacter('boyfriend1', 'gold-side-2')

		setProperty('dad.x', getProperty('dad.x') + 100)
		setProperty('dad1.x', getProperty('dad1.x') - 150)

		setProperty('boyfriend.x', getProperty('boyfriend.x') - 100)
		setProperty('boyfriend1.x', getProperty('boyfriend1.x') + 150)

		setObjectOrder('dad1', getObjectOrder('dad') + 1)
		setObjectOrder('boyfriend1', getObjectOrder('boyfriend') + 1)

		for i = 1,2 do
			setObjectOrder('curtain'..i, getObjectOrder('boyfriend1') + 1)
			local moveNo = -800
			if i == 2 then
				moveNo = 800
			end
			doTweenX('curtan'..i..'Twen', 'curtain'..i, getProperty('curtain'..i..'.x') + moveNo, (stepCrochet*6)/1000, 'sinein')
		end

		useDoubleDadIcons = true
		useDoubleBFIcons = true

		changeAddedIcon('iconP3', getProperty('boyfriend1.healthIcon'))
		changeAddedIcon('iconP4', getProperty('dad1.healthIcon'))

		setProperty('iconP3.flipX', true)
	end

	if curStep == 1456 then
		doTweenAlpha('twnStatIn', 'glitch', 1, (stepCrochet*8)/1000, 'sineIn')
		doTweenAlpha('twnGraphIn', 'white', 1, (stepCrochet*8)/1000+0.25, 'sineIn')
		objectPlayAnimation('glitch', 'e', true)
		runTimer('delay', (stepCrochet*16)/1000)
	end

	if curStep == 1472 then
		setProperty('ourple.alpha', 0)
		setProperty('phone.alpha', 0)

		instantSnapCam(1050, 600)
		changeStage('timeattackforest')
		changeDadAuto('mario')
		changeBFAuto('ps135')
		setProperty('gf.alpha', 0)
		changeLuaCharacter('dad1', 'asuka-elevator')
		characterZoom('dad1', 0.7)
		characterZoom('dad', 0.9)
		changeLuaCharacter('boyfriend1', 'asuka-manga')
		setProperty('boyfriend.x', getProperty('boyfriend.x') - 100)
		setProperty('boyfriend1.x', getProperty('boyfriend1.x') + 150)

		setProperty('dad.x', getProperty('dad.x') + 100)
		setProperty('dad1.x', getProperty('dad1.x') - 150)
		setProperty('dad1.y', getProperty('dad1.y') + 100)

		setPropertyFromClass('flixel.FlxG', 'camera.zoom', getProperty('defaultCamZoom'))
		setObjectOrder('bush', getObjectOrder('boyfriend1')+1)

		setProperty('bush.alpha', 1)

		changeAddedIcon('iconP3', getProperty('boyfriend1.healthIcon'))
		changeAddedIcon('iconP4', getProperty('dad1.healthIcon'))

		setProperty('iconP3.flipX', false)

		setObjectOrder('dad1', getObjectOrder('dad') + 1)
		setObjectOrder('boyfriend1', getObjectOrder('boyfriend') + 1)
	end

	if curStep == 1504 then
		doTweenAlpha('whiteScreen', 'whiteScreen', 1, (stepCrochet*16)/1000, 'expoin')
	end

	if curStep == 1520 then
		cancelTween('whiteScreen')
		setProperty('whiteScreen.alpha', 0)
		setProperty('blackScreen.alpha', 1)
	end

	if curStep == 1524 then
		setProperty('bush.alpha', 0)
		setProperty('Stage.bfXOffset', 100)
		setProperty('Stage.bfYOffset', 0)

		local yes = {'boyfriend', 'boyfriend1'}
		
		changeBFAuto('2vplus-senpai-giddy')
		changeLuaCharacter('boyfriend1', 'tankman-giddy')

		for i = 1 ,#yes do
			setObjectCamera(yes[i], 'hud')
			characterZoom(yes[i], 1.1)
			setProperty(yes[i]..'.x', getProperty(yes[i]..'.x') - 400)
			setProperty(yes[i]..'.y', getProperty(yes[i]..'.y') + 1000)
			doTweenY(yes[i]..'Y', yes[i], getProperty(yes[i]..'.y') - 1000, (stepCrochet*4)/1000, 'backout')
		end

		setObjectOrder('boyfriend', getObjectOrder('darkfilter')+1)
		setObjectOrder('boyfriend1', getObjectOrder('boyfriend')+1)

		setProperty('boyfriend.x', getProperty('boyfriend.x') - 100)
		setProperty('boyfriend1.x', getProperty('boyfriend1.x') + 150)
		
		if getPropertyFromClass("flixel.FlxG", 'save.data.botplay') == false then
            turnOnBotplay = true
            setPropertyFromClass("flixel.FlxG", 'save.data.botplay', true)
        end

		setObjectOrder('dad1', getObjectOrder('dad') + 1)
		setObjectOrder('boyfriend1', getObjectOrder('boyfriend') + 1)
	end

	if curStep == 1528 or curStep == 1530 then
		triggerEvent('Add Camera Zoom', '0', '0.2');
	end

	if curStep == 1534 then
		if turnOnBotplay == true then
            turnOnBotplay = false
            setPropertyFromClass("flixel.FlxG", 'save.data.botplay', false)
        end
	
		setProperty('blackScreen.alpha', 0)
		cameraFlash('hud', '0xFFFFFF', 1, true)
		setPropertyFromClass('flixel.FlxG', 'camera.zoom', 0.85)

		changeStage('tank')
		changeGFAuto('nogf')
		changeBFAuto('2vplus-senpai-giddy')
		changeDadAuto('tc')
		changeLuaCharacter('dad1', 'aj')
		changeLuaCharacter('boyfriend1', 'tankman-giddy')

		setProperty('dad.x', getProperty('dad.x') + 100)
		setProperty('dad1.x', getProperty('dad1.x') - 150)

		setProperty('boyfriend.x', getProperty('boyfriend.x') - 100)
		setProperty('boyfriend1.x', getProperty('boyfriend1.x') + 150)

		instantSnapCam(875, 350)
		triggerEvent('Add Camera Zoom', '1', '1');

		changeAddedIcon('iconP3', getProperty('boyfriend1.healthIcon'))
		changeAddedIcon('iconP4', getProperty('dad1.healthIcon'))

		changeLuaCharacter('nene', 'nene-speaker-u')
		changeLuaCharacter('monika', 'pico-speaker')  -- im not making more lua characters

		setObjectOrder('monika', getObjectOrder('gf') + 1)
		setScrollFactor('monika', 0.95, 0.95)
		setProperty('monika.x', 410)
		setProperty('monika.y', -10)

		setObjectOrder('nene', getObjectOrder('gf') - 1)
		setScrollFactor('nene', 0.95, 0.95)
		setProperty('nene.x', 160)
		setProperty('nene.y', 120)

		setProperty('monika.alpha', 0)
		setProperty('nene.alpha', 0)

		setObjectOrder('dad1', getObjectOrder('dad') + 1)
		setObjectOrder('boyfriend1', getObjectOrder('boyfriend') + 1)
	end

	if curStep == 1720 then
		runTimer('pTween1', 0.000001)
	end

	if curStep == 1724 then
		setProperty('defaultCamZoom', 1.2)

		changeBFIcon('pico')
		changeAddedIcon('iconP3', 'nene-u')
		updateHealthbar('', getProperty('monika.iconColor'))

		local chars = {'dad', 'dad1', 'boyfriend', 'boyfriend1'}

		for i = 1, #chars do
			local diff = -100

			if i > 2 then
				diff = 100
			end

			doTweenX(chars[i], chars[i], getProperty(chars[i]..'.x')+diff, 0.4, 'sineinout')
		end

	end

	if curStep == 1732 then
		setProperty('nene.stopIdle', false)
		setProperty('monika.stopIdle', false)
	end

	if curStep == 1784 then
		doTweenAlpha('camHUD', 'camHUD', 0, (stepCrochet*8)/1000, 'sineinout')
	end

	if curStep == 1792 then
		setProperty('defaultCamZoom', 0.9)

		if getPropertyFromClass("flixel.FlxG", 'save.data.botplay') == false then
            turnOnBotplay = true
            setPropertyFromClass("flixel.FlxG", 'save.data.botplay', true)
        end
	end

	if curStep == 1792 + 16 then
		if turnOnBotplay == true then
            turnOnBotplay = false
            setPropertyFromClass("flixel.FlxG", 'save.data.botplay', false)
        end
	end

	if curStep == 1 then
		triggerEvent('Add Camera Zoom', '0.3', '0.3');
		triggerEvent('Cam Boom Speed', 2, 3);	
	end
end

misc = {}
walkingChar = ''
walkingCharY = 0
walking = false

function onTimerCompleted(t, loops, loopsleft)

	if t == 'pTween1' then
		setObjectOrder('picoEnter', getObjectOrder('gf') + 1)
        setProperty('picoEnter.alpha', 1)
        setProperty('picoEnter.x', 0)
        setProperty('picoEnter.y', -250)

		setObjectOrder('neneEnter', getObjectOrder('gf') - 1)
        setProperty('neneEnter.alpha', 1)
        setProperty('neneEnter.x', 0)
        setProperty('neneEnter.y', -170)

        runTimer('pTween2', 0.024)
    end

    if t == 'pTween2' then
        setProperty('picoEnter.x', 150)
        setProperty('picoEnter.y', -100)

		setProperty('neneEnter.x', 150)
        setProperty('neneEnter.y', -20)

        runTimer('pTween3', 0.024)
    end

    if t == 'pTween3' then
        setProperty('picoEnter.x', 250)
        setProperty('picoEnter.y', 0)
		setProperty('picoEnter.alpha', 0)

		setProperty('neneEnter.x', 250)
        setProperty('neneEnter.y', 80)
		setProperty('neneEnter.alpha', 0)

		setProperty('monika.alpha', 1)
		setProperty('nene.alpha', 1)

		setProperty('nene.stopIdle', true)
		setProperty('monika.stopIdle', true)
		
		characterPlayAnim('nene', 'landing', true)
		characterPlayAnim('monika', 'landing', true)
    end

	if t == 'exefade' then
		doTweenAlpha('byebye', 'exejump', 0, 0.1, 'linear');
	end

	if t == 'getup' then
		doTweenX('dadTwenX', 'dad', getProperty('dad.x') + 400, 0.4, 'quadinout')
		doTweenY('dadTwenY', 'dad', getProperty('dad.y') - 400, 0.4, 'expoinout')
		doTweenAngle('dadTwenAngle', 'dad', 0, 0.4, 'circinout')
	end

	if t == 'delay' then
		setProperty('glitch.alpha', 0)
		setProperty('white.alpha', 0)
		cameraFlash('other', '0xAFFF0000', 1)
	end

	if t == 'tweenCrap' then
		tweenNo = tweenNo + 0.01

		local jimColor = getProperty('jimmy.iconColor')
		local solidColor = getProperty('boyfriend.iconColor')

		updateHealthbar('', inBetweenColor(jimColor:sub(3), solidColor:sub(3), tweenNo, true))
		if tweenNo < 1 then
			runTimer('tweenCrap', 0.01)
		end
	end
end

tweenNo = 0

function onBeatHit()
	if getProperty('boyfriend.curCharacter') == 'kaguya' and curBeat % 2 == 0 and getProperty('boyfriend.animation.curAnim.name') == 'idle' then
		characterPlayAnim('boyfriend', 'idle', true)
	end
end

function onTweenCompleted(t)
	if t == 'dadcrash' then
		triggerEvent('Screen Shake', '0.1, 0.03', '0.1, 0.03');
		setProperty('dad.x', getProperty('dad.x') - 200)
		runTimer('getup', 0.1)
	end

	if t == 'iconP1' then
		setProperty('iconP1.alpha', 1)
		useDoubleBFIcons = false
		updateHealthbar('', '')
		setProperty('playerIconScale', 1.2)
		changeBFIcon('solid')
		setProperty('iconP1.y', iconY)
		setProperty('iconP3.alpha', 0)
	end

	if string.match(t, 'curtain') then
		local spr = t:sub(0, #t-4)
		objectPlayAnimation(spr, 'closetostill', true)
		runTimer('fullyclose', 0.1)
	end

	if string.match(t, 'curtan') then
		local spr = t:sub(0, #t-4)
		for i = 1,2 do
			setProperty('curtain'..i..'.alpha', 0)
		end
	end

	if (t:sub(4, 3 + #shadowTag) == shadowTag) then
		local spr = t:sub(4, #t)
		removeLuaSprite(spr, true)
	end

	if t == 'redmenace' then
		doTweenAlpha('glow', 'redmenace', getRandomFloat(0.7, 1), 0.4, 'linear')
	elseif t == 'glow'  then
		if curStep < 1152 then
			if getProperty('redmenace.alpha') < 1 then 
				doTweenAlpha('glow', 'redmenace', 1, 0.6, 'linear') else doTweenAlpha('glow', 'redmenace', getRandomFloat(0.4, 0.7), 0.6, 'linear') 
			end
		else 
			cancelTween('glow') 
		end
	elseif t == 'byemenace' then
		removeLuaSprite('redmenace', true)
	end
end

function instantSnapCam(x, y)
	snapCam(x, y)
	setCamFollow(x, y)
end

sDir = {'singLEFT', 'singDOWN', 'singUP', 'singRIGHT'}

function opponentNoteHit(id, note, noteType, isSustain, dType)
	if curStep >= 1056 and curStep < 1152 then
		createShadow()
	end
	
	if isSustain and (curStep >= 1144 and curStep < 1151) then
		setProperty('dad.animation.curAnim.curFrame', getProperty('dad.animation.curAnim.curFrame') + 1)
	end

	if curStep >= 1152 and curStep < 2000 then
		characterPlayAnim('dad1', sDir[note+1], true)
		setProperty('dad1.holdTimer', 0)
	end

	if curStep >= 1280 and curStep < 2000 then
		characterPlayAnim('sans', sDir[note+1], true)
		setProperty('sans.holdTimer', 0)
	end
end

function returnHealth(rating) -- makes the health drain more fair because sustains add health in psych
	if rating == 'good' then
		return 0.02 / 2
	elseif rating == 'sick' then
		return 0.0475 / 2
	end
end

function goodNoteHit(id, note, noteType, isSustain, dType)
	if isSustain == true then
		setProperty('health', getProperty('health') + returnHealth(getPropertyFromGroup('notes', id, 'rating')))
	end

	characterPlayAnim('fakejim', sDir[note+1], true)
	setProperty('fakejim.holdTimer', 0)

	if curStep >= 1152 and curStep < 2000 and noteType ~= 'No Animation' then
		characterPlayAnim('boyfriend1', sDir[note+1], true)
		setProperty('boyfriend1.holdTimer', 0)
	end

	if curStep >= 1724 and curStep < 2000 then
		characterPlayAnim('nene', sDir[note+1], true)
		setProperty('nene.holdTimer', 0)
	end
	
	if (curStep >= 1280 and curStep < 1408) or curStep >= 1724 and curStep < 2000 then
		characterPlayAnim('monika', sDir[note+1], true)
		setProperty('monika.holdTimer', 0)
	end

end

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

function makeCharacters()
	makeLuaCharacter('liquidtransition', 'liquid')
	addEffect('liquidtransition', 'grayscale')
	setProperty('liquidtransition.stopIdle',  true)
	setObjectCamera('liquidtransition', 'hud')
	characterZoom('liquidtransition', 1.1)
	setProperty('liquidtransition.x', -400)
	setProperty('liquidtransition.y', 1000)
	setProperty('liquidtransition.angle', 5)
	
	makeLuaCharacter('dad1', 'eduardo')
	setProperty('dad1.alpha', 0)

	makeLuaCharacter('boyfriend1', 'solid-guitar', true)
	setProperty('boyfriend1.alpha', 0)

	makeLuaCharacter('jimmy', 'jimmy', true)
	setProperty('jimmy.alpha', 0)

	makeLuaCharacter('fakejim', 'jimunwell', true)
	setProperty('fakejim.alpha', 0)

	makeLuaCharacter('fakegf', 'gf-unwellis')
	setProperty('fakegf.alpha', 0)

	makeLuaCharacter('ourple', 'ourple-guy', false)
    setProperty('ourple.alpha', 0)

    makeLuaCharacter('phone', 'phone-guy', false)
    setProperty('phone.alpha', 0)

	makeLuaCharacter('sans', 'sans-ic-battle')
	setProperty('sans.x', getProperty('sans.x') - 150)
	setProperty('sans.y', getProperty('sans.y') + 200)
	setScrollFactor('sans', 0.1, 0.1)
	characterZoom('sans', 2)

	makeLuaCharacter('monika', 'bigmonika', false, true)
	setScrollFactor('monika', 0.1, 0.1)
	setProperty('monika.x', getProperty('monika.x') + 390)
	setProperty('monika.y', getProperty('monika.y') - 50)
	characterZoom('monika', 1.3)

	makeLuaCharacter('nene', 'nene-speaker-u', false, true) -- frick
	setProperty('nene.alpha', 0)
end

function addTheDamnSprites()
	local screens = {'blackScreen', 'whiteScreen'}

	for i = 1,#screens do
		makeLuaSprite(screens[i]..'', '', -200, -200);

		local color = '0xFF000000'
		if i == 2 then
			color = '0xFFFFFFFF'
		end

		makeGraphic(screens[i]..'', 2000, 2000, color)
		setObjectCamera(screens[i]..'', 'camHUD')
		addLuaSprite(screens[i]..'', true);
		setProperty(screens[i]..'.alpha', 0)
	end

	makeLuaSprite('newpoint', 'notes/noStrums', 40, 0)
	makeLuaSprite('newal', 'notes/noStrums', 0.01, getProperty('camFollow.y'))
	
	makeLuaSprite('sansbg', '', -360, -180)
	makeGraphic('sansbg', 640, 720, '0xFF000000')
	setScrollFactor('sansbg', 0.1, 0.1)
	scaleObject('sansbg', 1.5, 1.5)
	addLuaSprite('sansbg', true)

	makeLuaSprite('monikabg', 'backgrounds/misc/monikahalfbg', 600, -180)
	setScrollFactor('monikabg', 0.1, 0.1)
	scaleObject('monikabg', 1.5, 1.5)
	addLuaSprite('monikabg', true)

	makeLuaSprite('exejump', 'backgrounds/sonic/exe/jumpscares/exe-cys-2', 0, 0)
	setProperty('exejump.alpha', 0)
	addLuaSprite('exejump', true)
	screenCenter('exejump')
	setObjectCamera('exejump', 'hud')
	for i = 1, #tops do
        if i == 5 then
            makeAnimatedLuaSprite(tops[i], 'backgrounds/sonic/exe/cys/tops', 1650, 860)
        else
            makeAnimatedLuaSprite(tops[i], 'backgrounds/sonic/exe/cys/tops', -1000, 600)
        end

        addAnimationByPrefix(tops[i], 'spin', 'spin', 30, true)
        scaleObject(tops[i], 8, 8)
        addLuaSprite(tops[i], false)
		setProperty(tops[i]..'.antialiasing', false)
        setProperty(tops[i]..'.offset.x', 10)
        setProperty(tops[i]..'.offset.y', -5)
		setProperty(tops[i]..'.color', getColorFromHex('DDDDDD'))
    end

	makeAnimatedLuaSprite('pixelthing', 'backgrounds/misc/pixelthing', 0, 0)
	addAnimationByPrefix('pixelthing', 'idle', 'pixel', 24, true)
	setScrollFactor('pixelthing', 0.1, 0.1)
	scaleObject('pixelthing', 1.5, 1.5)
	screenCenter('pixelthing')
	addLuaSprite('pixelthing', true)
	setProperty('pixelthing.alpha', 0)

	for i = 1, 2 do
		makeAnimatedLuaSprite('curtain'..i, 'backgrounds/misc/animatedcurtain', -475, -260)
		addAnimationByIndices('curtain'..i, 'still', 'AnimatedCurtain', '6', 0)
		addAnimationByIndices('curtain'..i, 'closing', 'AnimatedCurtain', '1', 0)
		addAnimationByIndices('curtain'..i, 'closetostill', 'AnimatedCurtain', '2,3,4,5,6,7', 24)
		scaleObject('curtain'..i, 3.3,3.1)
		setProperty('curtain'..i..'.antialiasing', true)
		setScrollFactor('curtain'..i, 0.1, 0.1)
		addLuaSprite('curtain'..i, true)
	
		--setObjectOrder('curtain'..i, getObjectOrder('monika') + 1)
		
		if i == 2 then
			setProperty('curtain'..i..'.flipX', true)
			setProperty('curtain'..i..'.x', getProperty('curtain'..i..'.x') + 1020)
		end
		setProperty('curtain'..i..'.alpha', 0)

		changeHue('curtain'..i, 160)

	end

	makeLuaSprite('white', nil, 0, 0)
	makeGraphic('white', screenWidth, screenHeight, 'DBDBDB')
	addLuaSprite('white', false)
	setProperty('white.alpha', 0)
	setObjectCamera('white', 'hud')

	makeAnimatedLuaSprite('glitch', 'backgrounds/mario/mariomix/power-glitch', -20, -20)
	addAnimationByPrefix('glitch', 'e', 'SMW-Crash-Compilation-Powerup-In_', 24*(bpm/120), true)
	addLuaSprite('glitch', true)
	setObjectCamera('glitch', 'hud')
	scaleObject('glitch', 4.5, 4.5)
	setProperty('glitch.antialiasing', false)
	setProperty('glitch.alpha', 0)
	
	makeLuaSprite('bush', 'backgrounds/mario/mariomix/bush', 1100, 900)
	scaleObject('bush', 1.3, 1.3)
	addLuaSprite('bush')
	setProperty('bush.alpha', 0)

	makeLuaSprite('picoEnter', 'backgrounds/misc/picoEnter', -250, -500)
    addLuaSprite('picoEnter', true)
    setProperty('picoEnter.alpha', 0)

	makeLuaSprite('neneEnter', 'backgrounds/misc/neneEnter', -250, -500)
    addLuaSprite('neneEnter', true)
    setProperty('neneEnter.alpha', 0)
end

-- have to use playActorAnimation as it won't use the placeholder miss if I use characterPlayAnim
function noteMiss(id, note, noteType, isSustain, dType)

	playActorAnimation('fakejim', sDir[note+1]..'miss', true)
	setProperty('fakejim.holdTimer', 0)

	if curStep >= 1152 and curStep < 2000 and noteType ~= 'No Animation' then
		playActorAnimation('boyfriend1', sDir[note+1]..'miss', true)
		setProperty('boyfriend1.holdTimer', 0)
	end

	if curStep >= 1724 and curStep < 2000 then
		playActorAnimation('nene', sDir[note+1]..'miss', true)
		setProperty('nene.holdTimer', 0)
	end
	
	if (curStep >= 1280 and curStep < 1408) or curStep >= 1724 and curStep < 2000 then
		playActorAnimation('monika', sDir[note+1]..'miss', true)
		setProperty('monika.holdTimer', 0)
	end
end

function noteMissPress(note, dType)
	playActorAnimation('fakejim', sDir[note+1]..'miss', true)
	setProperty('fakejim.holdTimer', 0)

	if curStep >= 1152 and curStep < 2000 and noteType ~= 'No Animation' then
		playActorAnimation('boyfriend1', sDir[note+1]..'miss', true)
		setProperty('boyfriend1.holdTimer', 0)
	end

	if curStep >= 1724 and curStep < 2000 then
		playActorAnimation('nene', sDir[note+1]..'miss', true)
		setProperty('nene.holdTimer', 0)
	end
	
	if (curStep >= 1280 and curStep < 1408) or curStep >= 1724 and curStep < 2000 then
		playActorAnimation('monika', sDir[note+1]..'miss', true)
		setProperty('monika.holdTimer', 0)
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
