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

ogStrumXPos = {}
ogStrumYPos = {}

function start()
	--removeShit('image', 'characters/yupod_dside')
end

function onCreate()
	--removeShit('image', 'backgrounds/singstar/zoomedinscreenshot')
	--removeShit('sound', 'mods/BETADCIU/songs/lore-d-side/Voices.ogg')

	addTheDamnSprites()
	iconY = getProperty('iconP2.y')

	precacheImage("notes/noteSplashes-holofunk")
	precacheImage("notes/noteSplashes-doki")
	precacheImage("notes/noteSplashes")

    setTextFont('scoreTxt', 'vcr-ourple.ttf')
	--setProperty('playbackRate', 4)
end

iconY = 0

function onStartCountdown()
	for i = 0,7 do
		table.insert(ogStrumXPos, getPropertyFromGroup('strumLineNotes', i, 'x'))
		table.insert(ogStrumYPos, getPropertyFromGroup('strumLineNotes', i, 'y'))
	end

	for i = 0,7 do
		setPropertyFromGroup('strumLineNotes', i, 'texture', 'ourple')
	end

	makeLuaSprite('auxcall', 'backgrounds/metalgear/auxcall', 0, ogStrumYPos[1])
	setObjectCamera('auxcall', 'hud')
	screenCenter('auxcall', 'x')
	addLuaSprite('auxcall', true)
	setProperty('auxcall.alpha', 0)
end

function onSectionHit()
	if curSection == 40 then
		if getProperty("Stage.curStage") == 'dokiclubroom-evil' then
			setProperty('sunkypopup.alpha', 1)
			playAnim('sunkypopup', 'open', true)
		end
	end

	if curSection == 42 or curSection == 43 or curSection == 44 or curSection == 45 then
		if getProperty("Stage.curStage") == 'dokiclubroom-evil' then
			setProperty('loadingbar.alpha', 1)
			setProperty('loadingbar.origin.x', 0)
			scaleObject('loadingbar', 1 + (curSection - 42), 1)
		end
	end

	if curSection == 46 then
		playAnim('sunkypopup', 'blank', true)
		setProperty('loadingbar.alpha', 0)
	end

	if curSection == 47 then
		if getProperty("Stage.curStage") == 'dokiclubroom-evil' then
			setProperty('followCharsObj.visible', false)
			setProperty('cameraSpeed', 10)
			doTweenZoom('camGame', 'camGame', 2.35, (stepCrochet*12)/1000, 'cubein')
			doTweenX('camFoloow', 'camFollow', 580, (stepCrochet*12)/1000, 'cubein')
			doTweenY('camFolow', 'camFollow', 450, (stepCrochet*12)/1000, 'cubein')
			doTweenAlpha('camHUDTwen', 'camHUD', 0, (stepCrochet*12)/1000, 'cubein')

			doTweenX('funny1', 'funnyAspectLeft2', -60, (stepCrochet*12)/1000, 'backout')
			doTweenX('funny2', 'funnyAspectRight2', 1118, (stepCrochet*12)/1000, 'backout')

			for i = 0,7 do
				if i < 4 then
					noteTweenX('note'..i, i, ogStrumXPos[i+1]+82, (stepCrochet*12)/1000, 'backout' )
				else
					noteTweenX('note'..i, i, ogStrumXPos[i+1]-82, (stepCrochet*12)/1000, 'backout' )
				end
			end
		end
	end

	if curSection == 118 then
		if getProperty("Stage.curStage") == 'stage-singstar-sonic' then
			setProperty('followCharsObj.visible', false)

			doTweenX('camFollow', 'camFollow', getProperty('camFollow.x') - 230, (stepCrochet / 1000) * 24, 'sineOut')
			doTweenY('camFollowY', 'camFollow', getProperty('camFollow.y') - 50, (stepCrochet / 1000) * 24, 'sineIn')
			doTweenZoom('backup', 'camGame', getProperty("Stage.camZoom") - 0.25, (stepCrochet / 1000) * 20, 'quintIn')
		end
	end

	if curSection == 119 then
		if getProperty("Stage.curStage") == 'stage-singstar-sonic' then
			setObjectOrder('miko', getObjectOrder("stageCrowd") + 1)
			setProperty('miko.alpha', 1)
			setProperty('miko.y', getProperty('miko.y') + 500)
			doTweenY('mikoY', 'miko', getProperty('miko.y') - 500, (stepCrochet*4)/1000, 'backout')
		end
	end
end

gumber = 0

function onEvent(n, v1, v2)
	if n == 'Play Animation' then
		if v1 == 'kick' then
			runTimer('kick', (stepCrochet*3)/1000)
		end

		if v1 == 'stop' then
			doTweenX('liquidscale', 'liquidnoise.scale', 0, (stepCrochet*2)/1000, 'cubeout')
		end

		if v1 == 'break' then
			setProperty('defaultCamZoom', getProperty('defaultCamZoom') + 0.2)
			triggerEvent("Change Moving Camera Pos", "550 300", "550 300")
			triggerEvent("Change Moving Camera Focus", "dad", "boyfriend1")
		end

		if v1 == 'hey' and getProperty('boyfriend1.curCharacter') == 'sonic-rotw-angry' then
			cancelTween('spinY')
			setProperty('boyfriend1.x', 450)
			setProperty('boyfriend1.y', -170)

			setProperty('boyfriend1.origin.x', getProperty('boyfriend1.frameWidth')/2)
			setProperty('boyfriend1.origin.y', getProperty('boyfriend1.frameHeight'))

			setupCharacterScaling('boyfriend1', 1.15*0.8, 0.75*0.8)

			runTimer('rotwrescale', stepCrochet/1000)
		end
	end

	if n == "Codec Text" then
		if v1 == 'Christian' then
			setProperty('liquidnoise.alpha', 1)
			scaleObject('liquidnoise', 0.7, 0.3, false)
			runTimer('liquidnoiserescale', stepCrochet/1000)
		end
	end

	if n == "Play Sound" then
		if v1 == 'splurge' then
			gumber = gumber + 1

			setProperty('gum'..gumber..'.alpha', 1)
			triggerEvent('Screen Shake', '0.25, 0.01', '0.25, 0.01');

			if gumber == 3 then
				runTimer('fadegum', (stepCrochet*4)/1000)
			end
		end

		if v1 == 'codecPickup' then
			callScript("data/lore-d-side/mgsCodec.lua", "codecStart")
		end

		if v1 == 'codecOpen' then
			callScript("data/lore-d-side/mgsCodec.lua", "codecOpen")
			setObjectOrder('liquidnoise', getObjectOrder('codecportraitbg2') + 1)

			triggerEvent("Change Character", 'dad1', 'solid-codec')
			triggerEvent("Change Character", 'boyfriend1', 'liquid-codec')
		end

		if v1 == 'codecOver' then
			callScript("data/lore-d-side/mgsCodec.lua", "codecClose")
		end

		if v1 == 'codecCall1' or v1 == 'codecCall2' then
			setProperty('auxcall.alpha', 1)
			runTimer('invisaux', (stepCrochet*4)/1000)
		end
	end

	if n == 'Flash Camera' then
		if v2 == 'FFFFFA' and getProperty("Stage.curStage") == "RT-flipped" then
			setObjectOrder('manifesthole', getObjectOrder("giant") - 1)
			setProperty('minion.visible', true)
			setProperty('audience.visible', true)
			setProperty('audience2.visible', true)
			setProperty('giant.visible', true)
		
			setProperty('iconP3.alpha', 1)
			changeAddedIcon('iconP3', getProperty('boyfriend1.healthIcon'))

			setProperty('defaultCamZoom', 0.75)
		end
	end

	if n == 'Set Property' then
		if v1 == 'defaultCamZoom' and v2 == '1.25' then
			doTweenX('boyfriend', 'boyfriend', getProperty('dad.x') + 150, (stepCrochet*2)/1000, 'sineinout')
			setProperty('followCharsObj.visible', false)
			instantSnapCam(509, 692)
			triggerEvent("Play Animation", "what", 'dad')
			setProperty('dad.stopIdle', true)
		end

		if v1 == 'starveddies.alpha' then
			setProperty('starveddies.origin.x', getProperty('starveddies.frameWidth')/2)
			setProperty('starveddies.origin.y', getProperty('starveddies.frameHeight'))
			setupCharacterScaling('starveddies', 1.5, 1.1)
			runTimer('starvedrescale', stepCrochet/1000)
		end
	end

	if n == 'Change Stage' then
		if v1 == 'mackstage' then
			changeNotesAndTextures('ourple')

			triggerEvent("Change Moving Camera Pos", "", "")
		end

		if v1 == 'gotoubunstage' then
			changeNotesAndTextures('normal')
			setProperty('defaultCamZoom', 1.3)
			setProperty('camGame.zoom', getProperty('defaultCamZoom'))
			instantSnapCam(1152, 342.5)

			callScript("data/lore-d-side/quintessentialTransition.lua", "transitionOut")

			--setProperty('camHUD.alpha', 0)
			--setGlobalFromScript("data/lore-d-side/multiChar.lua", "playBFSingReal", false)
			--setProperty('ratingsAlpha', 0)
		end

		if v1 == 'dokiclubroom-evil' then
			setProperty('yupodkicked.alpha', 1)
			scaleObject('yupodkicked', 0.7, 0.7)
			setObjectPosition('yupodkicked', 2000, 100)
			setObjectOrder('yupodkicked', getObjectOrder('dad')-1)
			doTweenX('yupodkicked', 'yupodkicked', -1000, (stepCrochet*8)/1000, 'sineinout')

			triggerEvent("Change Moving Camera Pos", "575 270", "575 270")
			instantSnapCam(575, 270)
			changeNotesAndTextures('doki')
			setProperty('followCharsObj.visible', true)
		end

		if v1 == 'sunkStage' then
			alphaOneStuff = {'blackScreen2', 'startCircle', 'camHUD'}
			alphaZeroStuff = {'funnyAspectLeft2', 'funnyAspectRight2', 'sunkypopup', 'smallSC'}
			
			cancelTween('camHUDTwen')
			changeObjectAlphas()

			alphaOneStuff = {}

			setProperty('sunkypopup.alpha', 0) -- just in case

			runTimer('introLeave', (stepCrochet*4)/1000)
			setProperty('followCharsObj.visible', true)
			setProperty('cameraSpeed', 1)

			changeNotesAndTextures('normal')
			triggerEvent("Change Moving Camera Pos", "", "")

			for i = 0,7 do
				if i < 4 then
					setPropertyFromGroup('strumLineNotes', i, 'x', ogStrumXPos[i+1]+82)
				else
					setPropertyFromGroup('strumLineNotes', i, 'x', ogStrumXPos[i+1]-82)
				end
			end
		end

		if v1 == 'haachamakitchen' or v1 == 'holostage' then
			changeNotesAndTextures('holofunk')

			for i = 0,7 do
				setPropertyFromGroup('strumLineNotes', i, 'x', ogStrumXPos[i+1])
			end

			if v1 == 'haachamakitchen' then
				setProperty('blackScreen2.alpha', 0)
				setProperty('dad1.alpha', 0)
				triggerEvent("Snap Camera", 650, 150)
				setProperty('camGame.zoom', 1.5)
				doTweenZoom('chamazoom', 'camGame', getProperty('defaultCamZoom'), (stepCrochet)*16/1000, 'quadout')
			end
		end

		if v1 == 'stardust-speedway-starved' then
			setProperty('stardustSpeedObj.x', tonumber(v2))

			setProperty('camGame.zoom', 0.6)

			changeGFAuto('emptygf')
			changeBFAuto('sonic-prey-peelout', false)
			characterZoom('boyfriend', 0.5)
			setObjectPosition('boyfriend', 830, 860)

			changeDadAuto('furnace', false)
			characterZoom('dad', 0.5)
			setObjectPosition('dad', 0, 810)

			doTweenX('dad', 'dad', getProperty('boyfriend.x') - 300, (stepCrochet*128)/1000, 'cubein')
			doTweenZoom('game', 'camGame', 1, (stepCrochet*128)/1000, 'cubein')

			changeLuaCharacter('dad1', 'starved-pixel')
			characterZoom('dad1', 0.5)
            setObjectOrder('dad1', getObjectOrder('dad') - 1)
			setObjectPosition('dad1', 1200, 600)

			changeNotesAndTextures('prey-pixel')
		end

		if v1 == 'starved-base' then
			setProperty('dad1.alpha', 0)
			cancelTween('dad')
			cancelTween('game')

			changeBFAuto('tails-fof')
			changeDadAuto('starved')
			setProperty('ratingsAlpha', 1)

			setGlobalFromScript("data/lore-d-side/fof stuff.lua", "FOFEnabled", true)
			setProperty('followCharsObj.visible', false)
			doTweenX('camFollow', 'camFollow', 600, 0.2, 'cubeinout')

			setObjectOrder('starveddies', getObjectOrder('dad') - 1)
		end

		if v1 == 'stage-singstar-sonic' then
			alphaZeroStuff = {'boyfriend', 'boyfriend1', 'starvedhole', 'gbbbounce', 'starveddies'}
			changeObjectAlphas()

			setGlobalFromScript("data/lore-d-side/fof stuff.lua", "FOFEnabled", false)

			setProperty('camGame.zoom', 0.85)
			setProperty('defaultCamZoom', 0.85)
			setProperty('cameraSpeed', 10)

			if getPropertyFromGroup('strumLineNotes', 1, 'texture') ~= "normal" then
				for i = 0,7 do
					setPropertyFromGroup('strumLineNotes', i, 'texture', "normal")
				end
			end	

			cancelTween('camTween')
			triggerEvent("Snap Camera", -1400, 461)

			setProperty('blackScreen.x', -3000)
			setProperty('blackScreen.alpha', 1)
			setObjectOrder('blackScreen', getObjectOrder('stageCrowd') + 1)
		
			doTweenX('camTween', 'camFollow', getProperty('camFollow.x') + 1800, (stepCrochet*4)/1000, 'cubeout')
		end

		if v1 == 'RT-flipped' then
			cancelTween('fastIn')
			cancelTween('camTweenFast')
			setProperty('iconP3.alpha', 0)

			triggerEvent("Change Moving Camera Pos", "250 300", "900 200")
			triggerEvent("Change Moving Camera Focus", "dad", "boyfriend")

			callScript("data/lore-d-side/mgsCodec.lua", "makeCodecSpritesInvis", {})
			setProperty('cameraSpeed', 1)

			setProperty('camGame.zoom', 2)
			instantSnapCam(1200, 200)
			setProperty('followCharsObj.visible', true)

			setupFakeStageShit()

			alphaZeroStuff = {'boyfriend1', 'gf', 'blackScreen', 'gbbbounce', 'miko'}
			changeObjectAlphas()
		end

		if v1 == 'halloween-gg' then
			setProperty('iconP3.alpha', 0)
			for i = 0,7 do
				setPropertyFromGroup('strumLineNotes', i, 'alpha', 1)
			end

			setGlobalFromScript("stages/halloween-gg.lua", "lightningStrikeBeat", 572)

			objectPlayAnimation('bg', 'lighting');

			alphaZeroStuff = {'manifesthole', 'skidchristmas', 'pumpchristmas', 'singstarscreenshot', 'fakeFront', 'fakegf', 'fakeCrowd'}
			changeObjectAlphas()

			triggerEvent("Change Moving Camera Pos", "", "")
			triggerEvent("Change Moving Camera Focus", "dad", "boyfriend")
		end
	end

	if n == 'Change Character' then
		if v1 == 'dad' then
			if v2 == 'yupod-d-side' then
				triggerEvent("Snap Moving Camera To Target", 'opponent', "")
			end

			if v2 == 'sonic-gbb-angry' then
				setupSingstarTransition()
			--	triggerEvent("Change Moving Camera Pos", "", "")
			end
		end

		if v1 == 'dad1' then
			if v2 == 'haachama-christmas' then
				setObjectOrder('dad1', getObjectOrder('gf') - 1)
				addClipRect('dad1', 0, 0, 1000, 400)
				
				setProperty('dad1.x', getProperty('gf.x') + 150)
				setProperty('dad1.y', getProperty('gf.y') + 150)

				doTweenY('dd1', 'dad1', getProperty('dad1.y') - 200, crochet/1000, 'backout')
			end

			if v2 == 'pump-sinister' then
				setObjectOrder('dad1', getObjectOrder('dad')-1)
				setObjectPosition('dad1', getProperty('dad1.x') + 300, getProperty('dad1.y') - 70)
			end

			if v2 == 'solid-codec' then
				callScript("data/lore-d-side/mgsCodec.lua", "setupCodecCharacter", {'dad1', 'solid-codec', 'left'})
			end
		end

		if v1 == 'boyfriend' or v1 == 'bf' then
			if v2 == 'miko-brt' and getProperty("Stage.curStage") == 'RT-flipped' then
				setObjectOrder('boyfriend', getObjectOrder('bg') - 1)
			end

			if v2 == 'miku-fefn' then
				setProperty('boyfriend.animation.curAnim.curFrame', getProperty('mikutransition.animation.curAnim.curFrame'))
			end

			if v2 == 'sonic-rotw-angry' then
				setProperty('boyfriend.alpha', 0)
			end

			if v2 == 'sonic-rotw' then
				triggerEvent("Play Animation", 'jump-loop', 'bf')
				setProperty('boyfriend.x', getProperty('boyfriend.x') + 600)
				setProperty('gbbbounce.alpha', 0)

				runTimer('sonicjumpin', stepCrochet*4/1000)
			end
		end

		if v1 == 'boyfriend1' then
			if v2 == 'liquid' then
				setProperty('codeccenter.alpha', 0)
				--setProperty('camHUD.alpha', 0)
				--setProperty('ratingsAlpha', 0)

				triggerEvent("Change Moving Camera Pos", "300 330", "")
				triggerEvent("Change Moving Camera Focus", "dad", "boyfriend1")

				setObjectOrder('boyfriend1', getObjectOrder('stageCurtains')-1)
				setProperty('boyfriend1.x', getProperty('boyfriend1.x') + 1500)
				doTweenX('bf1X', 'boyfriend1', getProperty('boyfriend1.x') - 1200, (stepCrochet*4)/1000, 'backout')		
				triggerEvent("Play Animation", 'spin', 'boyfriend1')
				doTweenZoom('camGameIn', 'camGame', 0.75, 0.2, 'circinout')
			end

			if v2 == 'liquid-codec' then
				callScript("data/lore-d-side/mgsCodec.lua", "setupCodecCharacter", {'boyfriend1', 'liquid-codec', 'right'})
				setProperty('boyfriend1.x', 690)
				setProperty('boyfriend1.y', 80)
			end

			if v2 == 'police-guy' then
				setObjectOrder('boyfriend1', getObjectOrder('dad') - 1)
				setProperty('boyfriend1.x', 250) 
				setProperty('manifesthole.alpha', 1)
				scaleObject('manifesthole', 0.8, 0.8)
				addClipRect('manifesthole', 0, 0, 880, 3000)
				runTimer('holerescale', stepCrochet/1000)

				triggerEvent("Play Animation", 'break', 'boyfriend1')
				triggerEvent('Screen Shake', '0.35, 0.05', '0.35, 0.05');
			end

			if v2 == 'nikku-sinister' then
				setObjectOrder('boyfriend1', getObjectOrder('boyfriend')-1)
				setProperty('boyfriend1.x', getProperty('boyfriend1.x') + 300)
			end

			if v2 == 'sonic-rotw-angry' then
				setObjectOrder('boyfriend1', getObjectOrder('boyfriend')+ 1)
				triggerEvent("Play Animation", 'jump-center-loop', 'boyfriend1')

				setObjectPosition('boyfriend1', 500, 600)

				doTweenX('spinTweenX', 'boyfriend1', 700, (stepCrochet*2)/1000, 'sineout')
				doTweenY('spinTweenY', 'boyfriend1', 0, (stepCrochet*2)/1000, 'sinein')

				doTweenScaleX('spinScaleX', 'boyfriend1', 0.8, (stepCrochet*2)/1000, 'sineout')
				doTweenScaleY('spinScaleY', 'boyfriend1', 0.8, (stepCrochet*2)/1000, 'sinein')
			--	doTweenY('bf1Y', get)
			end
		end
	end
end

moveYupod = true

alphaOneStuff = {}
alphaZeroStuff = {}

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

function onUpdate()
	local currentBeat = (getPropertyFromClass("Conductor", "songPosition") / 1000)*(bpm/60)

	if moveYupod == true then
		setProperty('yupodkicked.y', 100 - 400 * math.cos((currentBeat * 0.25) * math.pi))
	end

	if getPropertyFromClass('flixel.FlxG', 'keys.justPressed.E') then
		setProperty('camZooming', true)
	--	setProperty('playbackRate', 0.5)
	end

	if getProperty("Stage.curStage") == 'stage-singstar-sonic' and getProperty('dad.curCharacter') == 'sonic-gbb-angry' and getProperty("rotwhit.x") >= getProperty('dad.x') and getProperty('rotwhit.animation.name') ~= 'hit' then
		objectPlayAnimation('rotwhit', 'hit', true)

		setProperty('gbbbounce.alpha', 1)
		objectPlayAnimation('gbbbounce', 'bounceoff', true)
		setObjectOrder('gbbbounce', getObjectOrder('dad') + 1)
	end

	if doTheFunni and canFunni then
        playActorAnimation('dad', sDir[math.floor(generateNumberFromRange(1, 5))], true, false)
        canFunni = false
        runTimer('canFunni', 0.03)
    end

	if getProperty('timeBar.color') ~= getColorFromHex(getProperty("dad.iconColor"):sub(3)) then
		setProperty('timeBar.color', getColorFromHex(getProperty("dad.iconColor"):sub(3)))
	end
end

doTheFunni = false
canFunni = true

sDir = {'singLEFT', 'singDOWN', 'singUP', 'singRIGHT'}

function onUpdatePost(elapsed)

    -- ourple text

    local modifiedText = getProperty('scoreTxt.text')
    modifiedText = modifiedText:gsub("Score", "How Ved You Are")
 
    setProperty('scoreTxt.text', modifiedText)

	if getProperty('iconP3.alpha') ~= 0 then
		setProperty('iconP3.x', getProperty('iconP1.x') + 50)
		setProperty('iconP3.y', getProperty('iconP1.y') - 50)
		setProperty('iconP3.scale.x', getProperty('iconP1.scale.x') - 0.3)
		setProperty('iconP3.scale.y', getProperty('iconP1.scale.y') - 0.3)
		setProperty('iconP3.animation.curAnim.curFrame', getProperty('iconP1.animation.curAnim.curFrame'))
	end

	if getProperty('iconP3.alpha') == 0 and getProperty('iconP2.y') ~= iconY and getProperty('Stage.curStage') ~= 'starved-base' then
		setProperty('iconP1.y', iconY)
	end
end


function onStepHit()
	if curStep == 120 then
		if getProperty("Stage.curStage") == 'mackstage' then
			callScript("data/lore-d-side/quintessentialTransition.lua", "transitionIn")
		end
	end

	if curStep == 742 then
		playSound('flatbonk', 1)
		setProperty('smallSC.alpha',1)
		setProperty('smallSC.scale.x', 0)
		doTweenScaleX('smallSC', 'smallSC', 0.45, 0.2, 'elasticout')
	end

	if curStep == 1268 then
		setProperty('gbbbounce.alpha', 1)
		objectPlayAnimation('gbbbounce', 'spin', true)

		setObjectPosition('gbbbounce', -600, -100)
		scaleObject('gbbbounce', 0.8, 0.8)

		doTweenX('gbbtransition', 'gbbbounce', 500, (stepCrochet*4)/1000, 'cubein')
		setObjectOrder('gbbbounce', getObjectOrder('boyfriend1') + 1)
	end

	if curStep == 1270 then
		setProperty('starvedhole.alpha', 1)
	end

	if curStep == 1272 then
		setProperty('followCharsObj.visible', false)
		setProperty('blackScreen.alpha', 1)
		setProperty('blackScreen.x', 1470)
		doTweenX('camTween', 'camFollow', getProperty('camFollow.x') + 3000, (stepCrochet*4)/1000, 'backout')
	end

	if curStep == 1916 then
		doTweenZoom('fastIn', 'camGame', 2, (stepCrochet*4)/1000, 'cubeout')
		setProperty('cameraSpeed', 20)
		doTweenY('camTweenFast', 'camFollow', 740, (stepCrochet*4)/1000, 'cubeout')
	end

	if curStep == 2152 then
		objectPlayAnimation('pumpchristmas', 'christmas', true)
		setProperty('pumpchristmas.alpha', 1)
		doTweenY('pumpchristmas', 'pumpchristmas', -50, (stepCrochet*2)/1000, 'circout')

		objectPlayAnimation('skidchristmas', 'christmas', true)
		setProperty('skidchristmas.alpha', 1)
		doTweenY('skidchristmas', 'skidchristmas', -20, (stepCrochet*2)/1000, 'circout')

		for i = 0,7 do
            noteTweenAlpha(i, i, 0.5, (stepCrochet*8)/1000, 'cubeout')
        end
	end

	if curStep == 1736 then
		setProperty('boyfriend1.flipX', false)
		doTweenX('liquidleaves', 'boyfriend1', getProperty('boyfriend1.x') + 500, (stepCrochet*10)/1000, 'sineinout')
	end
end

function opponentNoteHit(id, note, noteType, isSustain, dType)
	if string.match(getProperty('iconP2.animation.name'), 'starved') then
		setProperty("health", getProperty("health") - 0.03)
		if getProperty("health") < 0.2 then
			setProperty("health", 0.2)
		end
	end
end

function opponentNoteHit(i, note, noteType, isSustain, dType)
	if getProperty('dad.curCharacter') == 'sonic-gbb-angry' and getProperty('dad.alpha') ~= 1 then
		setProperty('gbbbounce.alpha', 0)
		setProperty('dad.alpha', 1)

		setProperty('dad.origin.x', getProperty('dad.frameWidth')/2)
		setProperty('dad.origin.y', getProperty('dad.frameHeight'))

		setupCharacterScaling('dad', 1.4, 0.6)
		runTimer('dadrescale', stepCrochet/1000)
	end
end

function goodNoteHit(i, note, noteType, isSustain, dType)
	-- do nothing

	if getProperty('boyfriend.curCharacter') == 'miku-fefn' and getProperty("Stage.curStage") == 'gotoubunstage' then
		setProperty('defaultCamZoom', 1)
	end
end

function onTweenCompleted(t)
	if t == 'backup' or t == 'camTweenFast' then
		setProperty('defaultCamZoom', getProperty('camGame.zoom'))
	end
	
	if t == 'codecportraitbg1scaleYOut' then
		setProperty('iconP3'..'.alpha', 0)
		doTweenAlpha("iconP3", "iconP3", 1, (stepCrochet*8)/1000, 'cubeout')
	end

	if t == 'rotwhity' then
		setProperty('rotwhit.alpha', 0)
	end

	if t == 'gbbtransition' then
		if getProperty('Stage.curStage') == 'starved-base' then
			setProperty('gbbbounce.alpha', 0)

			scaleObject('rotwhit', 0.95 * 0.8, 0.95*0.8)
			setProperty('rotwhit.alpha', 1)
			setProperty('boyfriend1.alpha', 0)

			setProperty('rotwhit.x', 500)
			doTweenX('rotwhitfinish', 'rotwhit', 1800, (stepCrochet*4)/1000, 'cubeout')

			triggerEvent('Screen Shake', '0.25, 0.03', '0.25, 0.03');
		end
	end

	if t == 'yupodkicked' then
		moveYupod = false
		setProperty('yupodkicked.alpha', 0)
	end

	if getProperty("Stage.curStage") == 'starved-base' then
		if t == 'spinTweenX' then
			setObjectOrder('boyfriend1', getObjectOrder('boyfriend')-1)
			doTweenX('spinTweenX2', 'boyfriend1', 300, (stepCrochet*2)/1000, 'sinein')
			doTweenY('spinTweenY2', 'boyfriend1', -300, (stepCrochet*2)/1000, 'sineout')

			doTweenScaleX('spinScaleX2', 'boyfriend1', 0.6, (stepCrochet*2)/1000, 'sinein')
			doTweenScaleY('spinScaleY2', 'boyfriend1', 0.6, (stepCrochet*2)/1000, 'sineout')
		end

		if t == 'spinTweenX2' then
			doTweenX('spinX', 'boyfriend1', 400, (stepCrochet*4)/1000, 'backout')
			doTweenY('spinY', 'boyfriend1', -400, (stepCrochet*4)/1000, 'backout')
		end

		if t == 'spinX' then
			doTweenY('spinY', 'boyfriend1', 50, (stepCrochet*4)/1000, 'cubein')
			runTimer('scaleTheSpin', (stepCrochet*4)/1000 - 0.04)
		end
	end
end

function onTimerCompleted(t)
	if t == 'fadegum' then
		for i = 1,3 do
			doTweenAlpha('byegum'..i, 'gum'..i, 0, 1)
		end
	end

	if t == 'introLeave' then
        doTweenAlpha('leaveScreen', 'blackScreen2', 0, 1)
        doTweenAlpha('leaveCircle', 'startCircle', 0, 1)
    end

	if t == 'invisaux' then
		setProperty('auxcall.alpha', 0)
	end

	if t == 'liquidnoiserescale' then
		setupCharacterScaling('liquidnoise', 0.4, 0.6)
		runTimer('liquidnoiserescale2', stepCrochet/1000)
	end

	if t == 'liquidnoiserescale2' then
		setupCharacterScaling('liquidnoise', 0.5, 0.5)
	end

	if t == 'dadrescale' then
		setupCharacterScaling('dad', 0.9, 1.1)
		runTimer('dadrescale2', stepCrochet/1000)
	end

	if t == 'dadrescale2' then
		setProperty('dad.origin.y', 1)
		scaleObject('dad', 1, 1, false)
	end

	if t == 'starvedrescale' then
		setupCharacterScaling('starveddies', 1.2, 1.4)
		runTimer('starvedrescale2', stepCrochet/1000)
	end

	if t == 'starvedrescale2' then
		scaleObject('starveddies', 1.3, 1.3, false)
	end

	if t == 'canFunni' then
        canFunni = true
    end

	if t == 'kick' then
		if getProperty('boyfriend.curCharacter') == 'vargy-d-side' then
			setProperty('boyfriend.animation.paused', true)
		end
	end

	if t == 'scaleTheSpin' then
		setProperty('boyfriend1.origin.x', getProperty('boyfriend1.frameWidth')/2)
		setProperty('boyfriend1.origin.y', getProperty('boyfriend1.frameHeight')/2 + 10)

		setupCharacterScaling('boyfriend1', 1.15*0.8, 0.75*0.8)
	end

	if t == 'holerescale' then
		scaleObject('manifesthole', 0.65, 0.65)
		addClipRect('manifesthole', 0, 0, 1083, 3000)
		runTimer('holerescale2', stepCrochet/1000)
	end

	if t == 'holerescale2' then
		scaleObject('manifesthole', 0.7, 0.7)
		addClipRect('manifesthole', 0, 0, 1005, 3000)
	end

	if getProperty('boyfriend.curCharacter') == 'sonic-rotw' then
		if t == 'sonicjumpin' then
			doTweenX('bfX', 'boyfriend', getProperty('boyfriend.x') - 400, (stepCrochet*4)/1000, 'cubeinout')		
			doTweenY('bfY', 'boyfriend', getProperty('boyfriend.y') + 300, (stepCrochet*4)/1000, 'cubeinout')
			runTimer('sonicjumpscale', (stepCrochet*2)/1000)	
		end
	
		if t == 'sonicjumpscale' then
			setProperty('boyfriend.origin.x', getProperty('boyfriend.frameWidth')/2)
			setProperty('boyfriend.origin.y', getProperty('boyfriend.frameHeight'))
			scaleObject('boyfriend', 1.15, 0.75, false)

			runTimer('sonicjumpscale2', (stepCrochet*2)/1000)
		end	

		if t == 'sonicjumpscale2' then
			cancelTween('bfX')
			cancelTween('bfY')
			
			setObjectPosition('boyfriend', getProperty('boyfriend.x')- 200, 200)

			triggerEvent("Play Animation", 'idle', 'boyfriend')
			setupCharacterScaling('boyfriend', 1.15, 0.75)
			runTimer('sonicrescale', stepCrochet/1000)
		end

		if t == 'sonicrescale' then
			setupCharacterScaling('boyfriend', 0.85, 1.05)
			runTimer('sonicrescale2', stepCrochet/1000)
		end
	
		if t == 'sonicrescale2' then
			scaleObject('boyfriend', 0.95, 0.95, false)
			setProperty('boyfriend.origin.y', 239)
		end
	end

	if getProperty('boyfriend1.curCharacter') == 'sonic-rotw-angry' then
		if t == 'rotwrescale' then
			setupCharacterScaling('boyfriend1', 0.85*0.8, 1.05*0.8, false)
			runTimer('rotwrescale2', stepCrochet/1000)
		end
	
		if t == 'rotwrescale2' then
			characterZoom('boyfriend1', 0.8)
		--	setProperty('boyfriend1.origin.y', 239)
		end
	end
end

function onBeatHit()
	if curBeat % (getProperty('gfSpeed') * 2) == 0 then
		objectPlayAnimation('manifesthole', 'idle', true)
		objectPlayAnimation('fakeCrowd', 'bop', true)
	end
end

function addTheDamnSprites()
	
	--removeShit('image', 'backgrounds/singstar/GBBBounceOff')
	makeAnimatedLuaSprite('gbbbounce', 'backgrounds/singstar/GBBBounceOff', 0, 200)
	setProperty('gbbbounce.flipX', true)
	addAnimationByPrefix('gbbbounce', 'bounceoff', 'SonicBounceOffAttack', 36, false)
	addAnimationByIndicesLoop('gbbbounce', 'spin', 'SonicBounceOffAttack', "0,1", 24)
	addLuaSprite('gbbbounce', true)

	makeAnimatedLuaSprite('rotwhit', 'backgrounds/singstar/ROTWHitSprites', 0, 0)
	setProperty('rotwhit.flipX', true)
	addAnimationByPrefix('rotwhit', 'gettinghit', 'Sonic Getting Hit', 24, true)
	addAnimationByPrefix('rotwhit', 'hit', 'Sonic Hit', 24, true)
	addLuaSprite('rotwhit', true)

	makeLuaSprite('blackScreen', '', -3000, -500)
    makeGraphic('blackScreen', 2500, 2500, '000000')
    addLuaSprite('blackScreen', true)

	makeLuaSprite('blackScreen2', '', 0, 0)
    makeGraphic('blackScreen2', 1920, 1080, '000000')
	setObjectCamera('blackScreen2', 'other')
    addLuaSprite('blackScreen2', false)

	makeAnimatedLuaSprite('dust', 'backgrounds/momi/dust', 0,400)
	addAnimationByPrefix('dust', 'dust', 'dust', 0, true)
	addLuaSprite('dust', true)

	makeLuaSprite('yupodkicked', 'backgrounds/d-sides/misc/yupod_kicked', 300, 500)
    addLuaSprite('yupodkicked', true)

	makeAnimatedLuaSprite('manifesthole', 'backgrounds/sky/manifesthole', 100, 100) -- never thought I'd use this again
	addAnimationByPrefix('manifesthole', 'idle', 'manifest hole', 24, false)
	addClipRect('manifesthole', 0, 0, 1077, 3000)
	scaleObject('manifesthole', 0.7, 0.7)
	addLuaSprite('manifesthole', true)

	makeLuaSprite('starvedhole', 'backgrounds/sonic/exe/starved/'..'holeinthewall', -280, 75);
	scaleObject('starvedhole', 1.5, 1.5)
	addLuaSprite('starvedhole', false);

	makeAnimatedLuaSprite('skidchristmas', 'backgrounds/graffitigroovin/halloween/SkidBeforeChristmas', -50, 450)
	addAnimationByPrefix('skidchristmas', 'christmas', 'SkidSpookyBeforeChristmas', 24, false)
	scaleObject('skidchristmas', 2, 2)
	setObjectCamera('skidchristmas', 'hud')
	addLuaSprite('skidchristmas', false)

	makeAnimatedLuaSprite('pumpchristmas', 'backgrounds/graffitigroovin/halloween/PumpBeforeChristmas', 650, 450)
	addAnimationByPrefix('pumpchristmas', 'christmas', 'PumpSpookyBeforeChristmas', 24, false)
	scaleObject('pumpchristmas', 2, 2)
	setObjectCamera('pumpchristmas', 'hud')
	addLuaSprite('pumpchristmas', false)

	-- sunky stuff
		makeAnimatedLuaSprite('sunkypopup', 'backgrounds/doki/bigmonika/sunky_window', 355, 250)
		addAnimationByPrefix('sunkypopup', 'open', 'SunkWindowOpen', 24, false)
		addAnimationByPrefix('sunkypopup', 'blank', 'SunkWindowBlank', 24, false)
		addAnimationByPrefix('sunkypopup', 'loading', 'SunkWindowLoading', 24, false)

		addOffset('sunkypopup', 'open', 90, 19)
		playAnim('sunkypopup', 'open', true)
		addLuaSprite('sunkypopup', true)

		makeLuaSprite('loadingbar', '', getProperty('sunkypopup.x') + 107, getProperty('sunkypopup.y')+200)
		makeGraphic('loadingbar', 58, 23, '0xFFFFFFFF')
		addLuaSprite('loadingbar', true)

		makeLuaSprite('smallSC', 'backgrounds/sonic/exe/StartScreens/Sunky',  getProperty('sunkypopup.x') + 20, getProperty('sunkypopup.y') + 20);
		scaleObject('smallSC', 0.45, 0.45)
		addLuaSprite('smallSC', true);

		makeLuaSprite('startCircle', 'backgrounds/sonic/exe/StartScreens/Sunky', 190, 0);
		setObjectCamera('startCircle', 'other')
		addLuaSprite('startCircle', false);

		makeLuaSprite('funnyAspectLeft2', '', -222, 0)
		makeGraphic('funnyAspectLeft2', 222, 720, '000000')
		setObjectCamera('funnyAspectLeft2', 'other')
		addLuaSprite('funnyAspectLeft2')

		makeLuaSprite('funnyAspectRight2', '', 1280, 0)
		makeGraphic('funnyAspectRight2', 222, 720, '000000')
		setObjectCamera('funnyAspectRight2', 'other')
		addLuaSprite('funnyAspectRight2')
	-- end

	-- fake stage shit
		makeLuaSprite('fakeFront', 'backgrounds/singstar/stagefront', -990, 70);
		scaleObject('fakeFront', 1.8, 1.8)
		addLuaSprite('fakeFront', false);

		makeLuaCharacter('fakegf', 'nogf', false);
		setObjectPosition('fakegf', 750, -590)
		scaleObject('fakegf', 1.5, 1.5)
		addLuaSprite('fakegf', false);

		makeAnimatedLuaSprite('fakeCrowd', 'backgrounds/singstar/stageCrowd_sonic', -850, -180);
		addAnimationByPrefix('fakeCrowd', 'bop', 'stage trolls', 24, false)
		scaleObject('fakeCrowd', 1.2, 1.2)
		addLuaSprite('fakeCrowd', false)
	-- end

	makeLuaSprite('starveddies', 'backgrounds/sonic/exe/starved/starveddeathpose', 230, 200);
	setProperty('starveddies.alpha', 0)
	scaleObject('starveddies', 1.3, 1.3)
	addLuaSprite('starveddies', false);

	makeAnimatedLuaSprite('liquidnoise', 'backgrounds/singstar/noisething', 920, 125)
	addAnimationByPrefix('liquidnoise', 'noise', 'noise thing', 24, true)
	setObjectCamera('liquidnoise', 'hud')
	setProperty('liquidnoise.origin.x', getProperty('liquidnoise.frameWidth'))
	setProperty('liquidnoise.origin.y', getProperty('liquidnoise.frameHeight')/2)
	setupCharacterScaling('liquidnoise', 0.5, 0.5)
	setProperty('liquidnoise.alpha', 0)
	setProperty('liquidnoise.color', getColorFromHex('82FFB8'))
	addLuaSprite('liquidnoise')

	makeHealthIcon('iconP3', 'liquid', true)
	setObjectOrder('iconP3', getObjectOrder('iconP1') + 1)
	setProperty('iconP3.alpha', 0)

	makeLuaCharacter('miko', 'miko-brt', true)
	screenCenter('miko')
	setProperty('miko.y', getProperty('miko.y') + 500)	

	for i = 1,3 do
		makeLuaSprite('gum'..i, 'backgrounds/d-sides/milk/gum'..i, 0, 0)
		setProperty('gum'..i..'.alpha', 0)
		setObjectCamera('gum'..i, 'hud')
		addLuaSprite('gum'..i, true)

		if i > 1 then
			setObjectOrder('gum'..i, getObjectOrder('gum'..(i-1)) - 1)
		end
	end

	alphaZeroStuff = {'fakeFront', 'fakegf', 'fakeCrowd', 'miko', 'gbbbounce', 'rotwhit', 'blackScreen', 'blackScreen2', 'dust', 'yupodkicked', 'manifesthole', 'starvedhole', 'skidchristmas', 'pumpchristmas', 'sunkypopup', 'loadingbar', 'smallSC', 'startCircle'}
	changeObjectAlphas()
end


function setupSingstarTransition()
	setProperty('cameraSpeed', 1)
	setProperty('dad.alpha', 0)

	scaleObject('gbbbounce', 1, 1)
	setObjectPosition('gbbbounce', 0, 200)
	setObjectOrder('gbbbounce', getObjectOrder('dad') + 1)

	setProperty('rotwhit.alpha', 1)
	scaleObject('rotwhit', 1, 1)
	
	setObjectPosition('rotwhit', -1100, 200)
	setObjectOrder('rotwhit', getObjectOrder('stageCurtains') - 1)

	doTweenX('rotwhit', 'rotwhit', 1200, (stepCrochet*4)/1000, 'cubeout')
	doTweenY('rotwhity', 'rotwhit', 290, 1, 'cubeout')

	setObjectOrder('dust', getObjectOrder('boyfriend') + 1)
	setProperty('dust.alpha', 1)
	doTweenAlpha('dustalf', 'dust', 0, 4, 'sineinout')
	doTweenX('dust', 'dust', 600, 4, 'sineinout')

	triggerEvent('Screen Shake', '0.35, 0.05', '0.35, 0.05');
end

function setupCharacterScaling(char, x, y)
	scaleObject(char, x, y, false)	
	setProperty(char..'.offset.x', getProperty(char..'.offset.x') * x)
	setProperty(char..'.offset.y', getProperty(char..'.offset.y') * y)
end

function setObjectPosition(obj, x, y)
	setProperty(obj..'.x', x)
	setProperty(obj..'.y', y)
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

function checkAnimFinished(obj, anim)
	if getProperty(obj..'.animation.curAnim.name') == anim and getProperty(obj..'.animation.curAnim.finished') then
		return true
	else
		return false
	end
end

function checkAnimFrame(obj, anim, frame, frameLim)
	if getProperty(obj..'.animation.curAnim.name') == anim and getProperty(obj..'.animation.curAnim.curFrame') >= frame and getProperty(obj..'.animation.curAnim.curFrame') < frameLim then
		return true
	else
		return false
	end
end

function changeNotesAndTextures(skin)
	for i = 0,7 do
		setPropertyFromGroup('strumLineNotes', i, 'texture', skin)
	end

	local daSection = curSection

	if daSection % 2 == 1 then -- in case the event moves back 1
		daSection = curSection + 1
	end

	for i = 0,70 do
		if getPropertyFromGroup('notes', i, 'noteSection') == daSection then
			setPropertyFromGroup('notes', i, 'texture', skin)
		end
	end
end

function setupFakeStageShit()
	local fakeStage = {'fakeFront', 'fakegf', 'fakeCrowd'}
	
	for i = 1,#fakeStage do
		setProperty(fakeStage[i]..'.alpha', 1)

		if i == 1 then
			setObjectOrder(fakeStage[i], getObjectOrder('the') + 1)
		else
			setObjectOrder(fakeStage[i], getObjectOrder(fakeStage[i-1]) + 1)
		end
	end
end

function instantSnapCam(x, y)
	snapCam(x, y)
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

-- [Fix Reworked] quitar las barras negras 4:3 del escenario de Sunky cuando ya no es ese escenario
do
	local prevEv = onEvent
	onEvent = function(n, v1, v2, ...)
		local r
		if type(prevEv) == 'function' then r = prevEv(n, v1, v2, ...) end
		if n == 'Change Stage' and v1 ~= 'sunkStage' then
			for _, t in ipairs({'funnyAspectLeft', 'funnyAspectRight'}) do
				if luaSpriteExists(t) then setProperty(t .. '.visible', false) end
			end
		end
		return r
	end
end
