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
	precacheShit()

	addTheDamnSprites()

	changeGFAuto("eduardo-c", true)
	fixGFPosition()
	setProperty("gf.alpha", 0)
	
	iconY = getProperty('iconP2.y')

	setProperty("dad.idleSuffix", "-confused")
	characterDance("dad")

	setProperty("gfSpeed", 2)

	if getPropertyFromClass('flixel.FlxG', 'save.data.psychUI') == true then -- kade ui
		setProperty('timeBar.color', getColorFromHex(getProperty(timeBarCharacter..".iconColor"):sub(3)))
	end
	
	doHenryIntro()
	--removeShit("sound", "mods/BETADCIU/songs/"..string.lower(songName).."/Voices.ogg")

	--setProperty("playbackRate", 1.2)
end

function doHenryIntro()
	setProperty("stopCountdown", true)
	addHaxeLibrary("ModchartState")

	local daCamZoom = getProperty("defaultCamZoom")
	local dumbCrochet = crochet

	function onCreatePost()
		setupVignette()

		setProperty("camGame.zoom", daCamZoom + 0.2)
		setProperty("camHUD.alpha", 0)
		triggerEvent("Snap Moving Camera To Target", "middle")

		if bpm > 150 then
			dumbCrochet = (60 / (bpm/2)) * 1000
		end

		runTimer("start henry countdown", dumbCrochet/ 1000 / getProperty("playbackRate"), 6)
	end


	function henryStartCountdown(swag)
		if getPropertyFromClass("PlayState", "startOnTime") > 0 then
			cancelTimer("start henry countdown")

			setProperty('stopCountdown', false)
			setProperty('skipCountdown', true)
			startCountdown('yep')	
			return;
		end

		if swag < 4 then
			cancelTween("introvignette")
			setShaderFloat(shaderName, "amount", 15)

			characterDance("gf")
			characterDance("boyfriend")
			characterDance("dad")
		end

		if swag == 0 then
			triggerEvent("Snap Moving Camera To Target", "middle")
		elseif swag == 1 then
			setProperty("camGame.zoom", daCamZoom + 0.2)
			triggerEvent("Snap Moving Camera To Target", "dad")
		elseif swag == 2 then
			setProperty("camGame.zoom", daCamZoom + 0.2)
			triggerEvent("Snap Moving Camera To Target", "bf")
		elseif swag == 3 then
			setProperty("camGame.zoom", daCamZoom)
			triggerEvent("Snap Moving Camera To Target", "middle")
			playSound("henry/ctm/introsound/finaldun")
			playSound("introGo", 0.5)
			doTweenShaderFloat("introvignette", shaderName, "amount", 0, (dumbCrochet / 1000 / getProperty("playbackRate")) * 1.5, "quadout")
		elseif swag == 5 then
			setProperty('stopCountdown', false)
			setProperty('skipCountdown', true)
			startCountdown('yep')	
		end

		if swag < 3 then
			playSound("henry/ctm/introsound/dun")
			playSound("intro"..(3-swag), 0.5)
			doTweenShaderFloat("introvignette", shaderName, "amount", 0, dumbCrochet / 1000 / getProperty("playbackRate"), "quadout")
		end
	end

	function onTimerCompleted(t, l, ll)
		if t == "start henry countdown" then
			henryStartCountdown(5 - ll)
		end

		if t == 'die' then
			addHaxeLibrary("FlxFlicker", "flixel.effects")
			runHaxeCode([[
				FlxFlicker.flicker(game.boyfriend, Conductor.stepCrochet * 8 /1000, 0.02);
			]])
		end
	end
	
	function onSongStart()
		setProperty("camGame._filters", nil)
		setProperty("camHUD.alpha", 1)
		cameraFlash("hud", "FFFFFF", 1, true)
	end

	function setupVignette()
		makeLuaSprite(shaderName)

		runHaxeCode([[
			var shaderName = "]] .. shaderName .. [[";
			
			game.initLuaShader(shaderName);
			
			var shader0 = game.createRuntimeShader(shaderName);
	
			var filters = [];

			if (game.camGame._filters != null){
				filters = game.camGame._filters;
			}

			filters.push(new ShaderFilter(shader0));
      		game.camGame.setFilters(filters);
			game.getLuaObject(shaderName).shader = shader0; // setting it into temporary sprite so luas can set its shader uniforms/properties

			//game.camHUD.setFilters([new ShaderFilter(game.getLuaObject(shaderName).shader)]);
			return;
		]])

		setShaderFloat(shaderName, "amount", 0)
	end
end

shaderName = "vignette"

function onSectionHit()
	if getPropertyFromClass('flixel.FlxG', 'save.data.psychUI') == true then -- kade ui
		if gfSection then
			doTweenColor("timecolor", "timeBar", getProperty("gf.iconColor"):sub(3), (stepCrochet*4)/1000, "sineinout")
		else
			if mustHitSection then
				doTweenColor("timecolor", "timeBar", getProperty("boyfriend.iconColor"):sub(3), (stepCrochet*4)/1000, "sineinout")
			else
				doTweenColor("timecolor", "timeBar", getProperty("dad.iconColor"):sub(3), (stepCrochet*4)/1000, "sineinout")
			end
		end
	end
end

function onEvent(n, v1, v2)
	-- YOU CAN'T TELL ME WHAT TO DO!!!
	if n == "Dad Dead End Laser" then
		setObjectPosition("dadlaser", getProperty("dad.x") + 400, getProperty("dad.y") + -220)
		scaleObject("dadlaser", 1.5, 1.5, false)
		setProperty("dadlaser.angle", -15)
	end

	if n == "Set Property" then
		if v1 == "defaultCamZoom" then
			cancelTween("camz")
		end
	end

	if n == "Play Animation" then
		if v1 == "well" and v2 == "gf" then
			local daCamZoom = getProperty("defaultCamZoom")

			triggerEvent("Set Cam Zoom Elastic", daCamZoom + 0.2, 3)
		end
	end

	if n == "Blank Event" then
		if v1 == "cancel tween" then
			cancelTween(v2)
		end

		if v1 == "ship fly" then
			setProperty("spaceshipbg.angle", 30)
			setProperty("spaceshipfire.angle", 30)
			doTweenX("shipx", "spaceshipbg", 500, (stepCrochet*32)/1000, "sinein")
			doTweenY("shipy", "spaceshipbg", -400, (stepCrochet*32)/1000, "sinein")
		end

		if v1 == "rhm lock finish" then	
			setProperty("followCharsObj.visible", true)

			setProperty("camGame.zoom", 0.7)
			setProperty("defaultCamZoom", 0.9)
			changeDadAuto("eduardo-c-angry")

			changeGFAuto("rhm-i", true)
			fixGFPosition()

			changeIcon("iconP1", "iino-png-winless")
			changeIcon("iconP3", getProperty("gf.healthIcon"))

			triggerEvent("Snap Moving Camera To Target", "dad")
			setProperty("dad.idleSuffix", "")
			setProperty("boyfriend.idleSuffix", "")

			doTweenColor("timecolor", "timeBar", getProperty("dad.iconColor"):sub(3), (stepCrochet*4)/1000, "sineinout")
		end

		if v1 == "snap cam to char" then
			triggerEvent("Snap Moving Camera To Target", v2)
			
			if v2 == "dad" and getProperty("dad.curCharacter") == "eduardo-c-angry" then
				triggerEvent("Snap Moving Camera To Target", getProperty("camFollow.x") - 50, getProperty("camFollow.y") - 80)
			end

			if (v2 == "boyfriend" or v2 == "bf" or v2 == "boyfriend-forced") and getProperty("dad.curCharacter") == "eduardo-c-angry" then
				setProperty("camGame.zoom", getProperty("camGame.zoom") + 0.2)
				setProperty("defaultCamZoom", getProperty("camGame.zoom"))
			end
		end

		if v1 == "rhm lock" then
			changeGFAuto("eduardo-c-angry", true)
			fixGFPosition()
			setProperty("gf.x", getProperty("gf.x") - 135)
			playAnim("gf", "pissed", true)
			setProperty("gf.specialAnim", true)

			triggerEvent("Set Cam Zoom Elastic", "1.3", 4)
			setProperty("followCharsObj.visible", false)

			triggerEvent("Snap Moving Camera To Target", getProperty("camFollow.x") - 450, getProperty("camFollow.y"))
		end

		if v1 == "rhm lock 2" then
			changeGFAuto("eduardo-c-angry")
			fixGFPosition()

			setProperty("gf.x", getProperty("gf.x") - 120)
			playAnim("gf", "pissed", true)
			setProperty("gf.specialAnim", true)

			triggerEvent("Snap Moving Camera To Target", getProperty("camFollow.x") + 600, getProperty("camFollow.y"))
			doTweenColor("timecolor", "timeBar", getProperty("boyfriend.iconColor"):sub(3), (stepCrochet*4)/1000, "sineinout")
		end

		if v1 == "rhm lock old" then
			triggerEvent("Set Cam Zoom Elastic", "1.1", 4)
			
			triggerEvent("Snap Moving Camera To Target", "dad")
			setProperty("followCharsObj.visible", false)

			triggerEvent("Snap Moving Camera To Target", getProperty("camFollow.x") - 220, getProperty("camFollow.x") - 100)
		end

		if v1 == "rhm lock finish old" then	
			setProperty("followCharsObj.visible", true)

			setProperty("camGame.zoom", 0.7)
			setProperty("defaultCamZoom", 0.9)

			triggerEvent("Snap Moving Camera To Target", "dad")
			setProperty("dad.idleSuffix", "")
			setProperty("boyfriend.idleSuffix", "")
		end

		if v1 == "epicness in" then
			setObjectOrder('epicness', getObjectOrder('dad') - 1)
			doTweenAlpha('epicAlpha', 'epicness', 0.7, 4.6, 'sineinout')
		end

		if v1 == "epicness finish" then
			cancelTween("epicAlpha")
			setProperty("epicness.alpha", 0.7)
		end

		if v1 == "instant zoom" then
			setProperty("camGame.zoom", v2)
			setProperty("defaultCamZoom", v2)
		end

		if v1 == "lock to gf" then
			triggerEvent("Change Moving Camera Pos", "", "870 350")
		end

		if v1 == "beam in" then
			setProperty("beamblur.alpha", 1)
			objectPlayAnimation("beamblur", "blurreverse", true)

			setProperty("beam.alpha", 0.8)
			setProperty("beam.scale.x", 0.01)
			doTweenX("beamscale", "beam.scale", 2, 0.2, "elasticout")
			setProperty("gf.color", getColorFromHex("000000"))
			playSound("henry/ctm/beamopen", 0.4)
		end

		if v1 == "beam out" then
			setProperty("gf.alpha", 1)
			setProperty("beam.alpha", 0.8)
			cancelTween("beamscale")
			setProperty("beam.scale.x", 2)
			doTweenX("beamscale", "beam.scale", 0, 0.2, "elasticout")
			setProperty("gf.color", getColorFromHex("FFFFFF"))
			playSound("henry/ctm/beamclose", 0.4)
		end

		if v1 == "eduardo is here" then
			setProperty("defaultCamZoom", 0.9)
			triggerEvent("Change Moving Camera Pos", "", "")
			setProperty("iconP3.alpha", 1)
			setProperty("boyfriend.idleSuffix", "-alt")
			changeIcon("iconP1", "iino-png-angry")
		end

		if v1 == "final note" then
			triggerEvent("Change Moving Camera Focus", "dad", "boyfriend")
			triggerEvent("Snap Moving Camera To Target", 700, 420)
			setProperty("followCharsObj.visible", false)
			setProperty("gfSpeed", 2)
		end
	end
end

function addTheDamnSprites()
	makeAnimatedLuaSprite("spaceshipfire", "backgrounds/impostor/henry/orbitalstation/governmentspaceship", 1760, 5)
	addAnimationByIndicesLoop("spaceshipfire", "boost", "shipboost", "2,3,4",24)
	scaleObject("spaceshipfire", 0.2, 0.2)
	addLuaSprite("spaceshipfire", false)
	setObjectOrder("spaceshipfire", getObjectOrder("space") + 1)

	makeAnimatedLuaSprite("spaceshipbg", "backgrounds/impostor/henry/orbitalstation/governmentspaceship", 2000, 1200)
	scaleObject("spaceshipbg", 0.2, 0.2)
	addLuaSprite("spaceshipbg", false)
	setObjectOrder("spaceshipbg", getObjectOrder("spaceshipfire") + 1)

	makeAnimatedLuaSprite("beamblur", "backgrounds/impostor/henry/orbitalstation/beam", 640, -200)
    addAnimationByPrefix("beamblur", "blur", "blur", 24, false)
    addAnimationByIndices("beamblur", "blurreverse", "blur", "2,1,0",24)
	addAnimationByIndices("beamblur", "blurcomplete", "blur", "2", 1)
    scaleObject("beamblur", 2, 2)
	setProperty("beamblur.alpha", 0)
    addLuaSprite("beamblur", false)

	makeAnimatedLuaSprite("beam", "backgrounds/impostor/henry/orbitalstation/beam", 560, -400)
    addAnimationByPrefix("beam", "beam", "beam", 24, true)
    scaleObject("beam", 2, 2)
	setProperty("beam.alpha", 0)
    addLuaSprite("beam", false)

	setObjectOrder("beamblur", getObjectOrder("dad") - 1)
	setObjectOrder("beam", getObjectOrder("dad") - 1)

	makeLuaSprite('epicness', '', 800, 800);
	makeGraphic('epicness',10,10,'0xFF000000')
	setProperty('epicness.scale.x', 300)
	setProperty('epicness.scale.y', 300)
	addLuaSprite('epicness', false);
	setProperty('epicness.alpha', 0)

	makeHealthIcon('iconP3', getProperty("gf.healthIcon"), true)
	setProperty('iconP3.alpha', 0)
end

iconY = 0

function onUpdatePost()
	if checkAnimFinished("beamblur", "blurreverse") == true then
		objectPlayAnimation("beamblur", "blurcomplete", true)
		setProperty("beamblur.alpha", 0)
		setProperty("gf.alpha", 1)
	end

	if getProperty('iconP3.alpha') ~= 0 and getProperty('iconP1.y') ~= iconY - 10 then
		setProperty('iconP1.y', iconY - 10)
		setProperty('iconP3.y', iconY + 10)

		setProperty('playerIconScale', 0.96)
	end

	if getProperty('iconP3.alpha') ~= 0 then
		setProperty('iconP3.flipX', getProperty('iconP1.flipX'))

		if getProperty('iconP3.flipX') then
			setProperty('iconP3.x', getProperty('iconP1.x') - 12)
		else
			setProperty('iconP3.x', getProperty('iconP1.x') + 22)
		end

		setProperty('iconP3.scale.x', getProperty('iconP1.scale.x'))
		setProperty('iconP3.scale.y', getProperty('iconP1.scale.y'))
		setProperty('iconP3.animation.curAnim.curFrame', getProperty('iconP1.animation.curAnim.curFrame'))
	end

	if getProperty("spaceshipbg.alpha") == 1 then
		adjustSpaceship()
	end
end

function adjustSpaceship()
	setProperty("spaceshipfire.x", (getProperty("spaceshipbg.x") + 100))
	setProperty("spaceshipfire.y", (getProperty("spaceshipbg.y") + 65))
end

function opponentNoteHit(i, note, noteType, isSustain)
	if not isSustain then
		local mult = 1

		if getProperty("dad.curCharacter") == "eduardo-c-angry" then
			mult = 2
		end

		setProperty("health", getProperty("health") - 0.02 * mult)
		if getProperty("health") < 0.2 then
			setProperty("health", 0.2)
		end
	end
end

function checkAnimFinished(obj, anim)
	if getProperty(obj..'.animation.curAnim.name') == anim and getProperty(obj..'.animation.curAnim.finished') then
		return true
	else
		return false
	end
end

function fixGFPosition()
	setObjectPosition("gf", getProperty("gf.x") + 160, getProperty("gf.y") - 80)
end

function editGFPosition(ed)

	if ed == "fix" then
		setProperty("Stage.gfXOffset", getProperty("Stage.gfXOffset") + 160)
		setProperty("Stage.gfYOffset", getProperty("Stage.gfYOffset") - 80)
		triggerEvent("Change Character", "gf", gfName)
	elseif ed == "reset" then
		setProperty("Stage.gfXOffset", getProperty("Stage.gfXOffset") - 160)
		setProperty("Stage.gfYOffset", getProperty("Stage.gfYOffset") + 80)
	end
end

function doTweenShaderFloat(tag, character, floatName, newFloat, duration, ease)
    runHaxeCode([[
		var tag = "]]..tag..[[";
		var leObj = ModchartState.getObjectDirectly("]]..character..[[");

		game.modchartTweens.set(tag, FlxTween.num(leObj.shader.getFloat(']]..floatName..[['), ]]..newFloat..[[, ]]..duration..[[, {ease: FlxEase.]]..ease..[[,
				onComplete: function(twn:FlxTween) {
					ModchartState.callOnCompleted("tween", tag);
				}
			}, function(num){
				leObj.shader.setFloat(']]..floatName..[[', num); 
			}
		)); 
    ]]);
end

function setObjectPosition(tag, x, y)
	setProperty(tag..'.x', x)
	setProperty(tag..'.y', y)
end

isPsych = false

function daSnapCam(x, y)
	if isPsych then
		setProperty("camFollowPos.x", x)
		setProperty("camFollowPos.y", y)
	else
		snapCam(x,y)
	end
end

function instantSnapCam(x, y)
	daSnapCam(x, y)
	triggerEvent("Camera Follow Pos", x, y)
end

timeBarCharacter = "dad"

function removeShit(tag, key)
	if tag == 'sound' then
		removeCurrentTrackedSound(key)
		doFunction('uncacheSound', key)
	else
		removeCurrentTrackedAsset(key)
		doFunction('uncacheImage', key)
	end
end

function onTweenCompleted(t, l, ll)
	if t == "shipx" then
		setProperty("spaceshipbg.alpha", 0)
	end
end

function precacheShit()
	for i = 1,3 do
		precacheSound("intro"..i)
	end

	precacheSound("introGo")
	precacheSound("henry/ctm/introsound/finaldun")
	precacheSound("henry/ctm/introsound/dun")
	precacheSound("henry/ctm/beamopen")
	precacheSound("henry/ctm/beamclose")

	precacheImage("icons/icon-iino-png-winless")
	precacheImage("icons/icon-iino-png-angry")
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
