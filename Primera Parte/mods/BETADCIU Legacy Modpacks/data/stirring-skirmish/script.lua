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
	addTheDamnSprites()
	setupShit()

	--setProperty("playbackRate", 1.2)
end

activeModchart = 0
autoBotplay = false

function onBeatHit()
	if getProperty("gfSpeed") == 1 and curBeat % 2 == 0 then
		cancelTween("camBright")
		cancelTween("camCon")
		cancelTween("camSat")
		cancelTween("camBlur")

		setShaderFloat("camGame", "brightness", 0.15)
		setShaderFloat("camGame", "contrast", 1.25)
		setShaderFloat("camGame", "saturation", 1.5)
		setShaderFloat("camGame", "Size", 1, "GaussianBlurShader")

		doTweenShaderFloat("camBright", "camGame", "bcsShader", "brightness", 0, (stepCrochet*4)/1000, "cubeinout")
		doTweenShaderFloat("camCon", "camGame", "bcsShader", "contrast", 1, (stepCrochet*4)/1000, "cubeinout")
		doTweenShaderFloat("camSat", "camGame", "bcsShader", "saturation", 1, (stepCrochet*4)/1000, "cubeinout")
		doTweenShaderFloat("camBlur", "camGame", "GaussianBlurShader", "Size", 0, (stepCrochet*4)/1000, "cubeinout")
	end

end

function onUpdatePost()
	local currentBeat = (songPos / 1000)*(bpm/60)
	
	if activeModchart == 1 then
        setProperty("camGame.targetOffset.x", 0 + 50 * math.sin((currentBeat/2 + 1*0.32)))
        setProperty("camGame.targetOffset.y", 0 + 20 * math.sin((currentBeat/2 + 1*0.32)) * math.pi)
        setProperty("camGame.angle", 2 * math.sin((currentBeat/2 + 1*0.32)))
    end
end

function onEvent(n, v1, v2)
	if n == "Play Animation" then
		if v1 == "scare" then
			cancelTween("asfOut")
			doTweenZoom("asfIn", "camGame", getProperty("defaultCamZoom") + 0.2, stepCrochet*4/1000, "cubeOut")
			runTimer("ohShit", stepCrochet*4/1000)
			triggerEvent("Screen Shake", (stepCrochet*4/1000)..", 0.05", (stepCrochet*4/1000)..", 0.05")
		end
	end

	if n == "Change Character" then
		if v1 == "gf" then
			if not string.match("gf", "v2") then
				fixGFPosition()
			end
		end

		if v1 == "dad1" then
			setProperty("dad1.x", getProperty("dad1.x") - 300)
			setProperty("dad1.y", getProperty("dad1.y") + 40)
		end

		if v1 == "dad2" then
			setProperty("dad2.x", getProperty("dad2.x") - 500)
			setProperty("dad2.y", getProperty("dad2.y") + 80)
		end

		if v1 == "boyfriend1" then
			setProperty("boyfriend1.x", getProperty("boyfriend1.x") + 300)
			setProperty("boyfriend1.y", getProperty("boyfriend1.y") + 40)
		end

		if v1 == "boyfriend2" then
			setProperty("boyfriend2.x", getProperty("boyfriend2.x") + 500)
			setProperty("boyfriend2.y", getProperty("boyfriend2.y") + 80)
		end
	end

	if n == "Blank Event" then
		if v1 == "gt zoom" then
            setProperty("defaultCamZoom", getProperty("defaultCamZoom") + 0.1)
            triggerEvent("Add Camera Zoom", 0.2, 0.1)
			triggerEvent("Screen Shake", (stepCrochet*2/1000)..", 0.01", (stepCrochet*2/1000)..", 0.01")
        end

		if v1 == "Update HUD" then
			updateHUD()
		end

		if v1 == "update trio icons" then
			if v2 == "ved" then
				changeIcon("iconP2", "ved-guy")
				changeIcon("iconP4", "police-guy")
				changeIcon("iconP6", "mack")
			elseif v2 == "ourple" then
				changeIcon("iconP2", "ourple-guy-v-angry")
				changeIcon("iconP4", "phone-guy-v")
				changeIcon("iconP6", "matpat-o-side")
			end
		end

		if v1 == "trios" then
			cancelTween("butheyalpha")
			cancelTween("mackscream")
			setProperty("butheytext.alpha", 0)
			setProperty("gtbg.alpha", 0)

			triggerEvent("Change Character", "dad2", "mack")
			characterPlayAnim("dad2", "idle", true)
			setObjectCamera("dad2", "game")

			triggerEvent("Change Moving Camera Focus",  "dad", "boyfriend")
			triggerEvent("Blank Event", "Update HUD", "")

			for i = 3, 6 do
				setProperty("iconP"..i..".alpha", 1)
			end

			if getPropertyFromClass("flixel.FlxG", 'save.data.botplay') == false then
				autoBotplay = true
				setPropertyFromClass("flixel.FlxG", 'save.data.botplay', true)
			end
		end

		if v1 == 'disable auto botplay' then
			if autoBotplay == true then
				autoBotplay = false
				setPropertyFromClass("flixel.FlxG", 'save.data.botplay', false)
			end
		end

		if v1 == "BUT HEY TEXT" then
			cancelTween("butheyalpha")
			setProperty("butheytext.alpha", 1)
			setTextString("butheytext", v2)

			if v2 == "BUT" then
				doTweenAlpha("butheyalpha", "butheytext", 0, (stepCrochet*4/1000), "quadin")
				--cameraShake("other", 0.002, stepCrochet*4/1000)
			end

			if v2 == "HEY!" then
				setObjectCamera("dad2", "hud")
				setObjectOrder("dad2", getObjectOrder("butheytext") - 1)
				characterZoom("dad2", 1.2, 1.2)
				setObjectPosition("dad2", 475, 1000)
				doTweenY("mackscream", "dad2", 200, (stepCrochet*6/1000), "elasticout")

				setTextSize("butheytext", 294)
				screenCenter("butheytext")
			--	setProperty("butheytext.x", getProperty("butheytext.x") + 220)
				cameraShake("other", 0.004, stepCrochet*8/1000)

				doTweenAlpha("butheyalpha", "butheytext", 0, (stepCrochet*8/1000), "quadin")
			end
			
		end

		if v1 == "gt logo in" then
			local gtLogo = {"bg", "circle", "trophy"}

			for i = 1,#gtLogo do
				doTweenY("gtlogo"..gtLogo[i].."Y", "gtlogo"..gtLogo[i], getProperty("gtlogo"..gtLogo[i]..".y") + 1000, (stepCrochet*16)/1000, "cubeout")
			end

			setProperty("gtlogo".."trophy"..".angle", 180)
			doTweenAngle("gtlogo".."trophy".."Angle", "gtlogo".."trophy", 0, (stepCrochet*16)/1000, "cubeout")

			setProperty("gtlogo".."circle"..".angle", -180)
			doTweenAngle("gtlogo".."circle".."Angle", "gtlogo".."trophy", 0, (stepCrochet*16)/1000, "cubeout")

			doTweenAngle("gtlogo".."bg".."Angle", "gtlogo".."bg", 360, (stepCrochet*16)/1000, "cubeout")
		end

		if v1 == "gt logo arc glow" then
			setProperty("gtlogoarc"..v2..".alpha", 1)
			setProperty("gtlogoshine"..v2..".alpha", 1)

			local arcColors = {"00E622", "FF0000", "FFFF02", "09BEFE"}
			local shineHues = {0, 255, 305, 110}

			setProperty("gtlogoarc"..v2..".color", getColorFromHex(arcColors[tonumber(v2)]))
			playAnim("gtlogoarc"..v2, "noglow", true)
			doTweenAlpha("gtlogoarc"..v2.."Alpha", "gtlogoarc"..v2, 0, (stepCrochet*4)/1000, "quadin")


			changeHue("gtlogoshine"..v2, shineHues[tonumber(v2)])
			scaleObject("gtlogoshine"..v2, 0.01, 0.01, false)
		
			doTweenX("gtlogoshine"..v2.."scaleX", "gtlogoshine"..v2..".scale", 1, stepCrochet*0.5/1000, "linear")
			doTweenY("gtlogoshine"..v2.."scaleY", "gtlogoshine"..v2..".scale", 1, stepCrochet*0.5/1000, "linear")

			doTweenAlpha("gtlogoshine"..v2.."Alpha", "gtlogoshine"..v2, 0, (stepCrochet*4)/1000, "quadin")
		end

		if v1 == "gt logo all" then
			triggerEvent("Change Character", "gf2", "matpat-o")
			triggerEvent("Change Character", "dad2", "mack")
			triggerEvent("Change Character", "boyfriend2", "jota-v")

			setProperty("gf2.healthIcon", "matpat-o-side")
			

			setProperty("gtbg.alpha", 1)
			setObjectOrder("ratingsText",  getObjectOrder("gtbg") - 1)
			setObjectPosition("gf2", 400, 80)

			cameraFlash("hud", "0x55FFF301", (stepCrochet*8)/1000, true)

			setObjectPosition("gf", getProperty("gf.x") + 200, getProperty("gf.y"))

			local arcColors = {"00E622", "FF0000", "FFFF02", "09BEFE"}

			for i = 1,4 do
				cancelTween("gtlogoarc"..i.."Alpha")
				setProperty("gtlogoarc"..i..".alpha", 1)	
				playAnim("gtlogoarc"..i, "glow", true)
				setProperty("gtlogoarc"..i..".color", getColorFromHex(arcColors[i]))

				cancelTween("gtlogoshine"..i.."Alpha")
				setProperty("gtlogoshine"..i..".alpha", 1)	
				scaleObject("gtlogoshine"..i, 0.01, 0.01, false)
		
				doTweenX("gtlogoshine"..i.."scaleX", "gtlogoshine"..i..".scale", 1, stepCrochet*0.5/1000, "linear")
				doTweenY("gtlogoshine"..i.."scaleY", "gtlogoshine"..i..".scale", 1, stepCrochet*0.5/1000, "linear")

				doTweenAlpha("gtlogoshine"..i.."Alpha", "gtlogoshine"..i, 0, (stepCrochet*4)/1000, "quadin")
				--playAnim("gtlogoarc"..i, "glow", true)
				--setProperty("gtlogoarc"..i..".color", getColorFromHex(arcColors[i]))
			end

			playAnim("gtlogotrophy", "glow", true)

			triggerEvent("Change Moving Camera Focus",  "gf2", "boyfriend2")
			triggerEvent("Blank Event", "Update HUD", "")
		end

		if v1 == "gt logo fade" then
			local gtLogo = {"gtlogobg", "gtlogocircle", "gtlogotrophy", "gtbg"}

			for i = 1,#gtLogo do
				doTweenAlpha(gtLogo[i].."Alpha", gtLogo[i], 0, (stepCrochet*12)/1000, "cubeout")
				doTweenAlpha("gtlogoarc"..i.."Alpha", "gtlogoarc"..i, 0, (stepCrochet*12)/1000, "cubeout")
			end
		end

		if v1 == "activate modchart" then
            activeModchart = tonumber(v2)
        end

		if v1 == "cancel tween" then
			cancelTween(v2)
		end

		if v1 == "Complete Tween" then
            cancelTween(v2)
            callScript(scriptName, "onTweenCompleted", {v2, 0, 0})
        end

		if v1 == "Snap and Set" then
            setProperty("followCharsObj.visible", false)
            triggerEvent("Change Moving Camera Focus", v2, v2)
            triggerEvent("Snap Moving Camera To Target", "target", v2)

			if v2 == "boyfriend1" or v2 == "dad1" then
				triggerEvent("Snap Moving Camera To Target", getProperty("camFollow.x"), getProperty("camFollow.y") - 100)
			end
        end

		if v1 == "instant zoom" then
			setProperty("camGame.zoom", v2)
			setProperty("defaultCamZoom", v2)
		end

		if v1 == "Set on Luas" then
			local vals = {}
			local stringtobool={ ["true"]=true, ["false"]=false }

			if v2 ~= nil then
				for val in string.gmatch(v2, "[^%s]+") do
					table.insert(vals, val)	
				end
			end

			setOnLuas(vals[1], stringtobool[vals[2]])
		end

		if v1 == "phone turn" then
			triggerEvent("Change Character", "dad1", "police-guy-v-db")
			triggerEvent("Change Character", "boyfriend1", "cassette-hank-v-db")
			triggerEvent("Change Character", "gf1", "phone-guy-v-db")

			triggerEvent("Play Animation", "spawn", "dad1")
			triggerEvent("Play Animation", "ok", "boyfriend1")
			triggerEvent("Play Animation", "welcome", "gf1")

			setObjectPosition("gf1", 670, -250)

			triggerEvent("Change Moving Camera Pos", "", "800 400")
			objectPlayAnimation("window", "broken", true)

			--setProperty("followCharsObj.visible", false)
		end
	end
end

function addTheDamnSprites()
	local gtLogo = {"bg", "circle", "trophy"}

	makeLuaSprite("gtbg", "backgrounds/fnaf/gtbg", 0, 0)
	setObjectCamera("gtbg", "hud")
	setProperty("gtbg.alpha", 0)
	addLuaSprite("gtbg", true)

	--removeShit("image", "backgrounds/fnaf/gtlogo_shine")

	for i = 1, #gtLogo do
		if gtLogo[i] == "trophy" then
			makeAnimatedLuaSprite("gtlogo"..gtLogo[i], "backgrounds/fnaf/gtlogo_"..gtLogo[i], 0, 0)
			addAnimationByIndices("gtlogotrophy", "noglow", "trophy", "0", 24)
			addAnimationByIndices("gtlogotrophy", "glow", "trophy", "1", 24)
		else
			makeLuaSprite("gtlogo"..gtLogo[i], "backgrounds/fnaf/gtlogo_"..gtLogo[i], 0, 0)
		end

		scaleObject("gtlogo"..gtLogo[i], 0.7, 0.7)
		screenCenter("gtlogo"..gtLogo[i])
		setObjectPosition("gtlogo"..gtLogo[i], getProperty("gtlogo"..gtLogo[i]..".x"), getProperty("gtlogo"..gtLogo[i]..".y") - 1000)
		setObjectCamera("gtlogo"..gtLogo[i], "hud")
		addLuaSprite("gtlogo"..gtLogo[i], true)
	end

	addOffset("gtlogotrophy", "noglow", getProperty("gtlogotrophy.offset.x"), getProperty("gtlogotrophy.offset.y"))
	addOffset("gtlogotrophy", "glow", getProperty("gtlogotrophy.offset.x"), getProperty("gtlogotrophy.offset.y"))
	
	for i = 1,4 do
		makeAnimatedLuaSprite("gtlogoarc"..i, "backgrounds/fnaf/gtlogo_arc_glow", 382, 102)
		scaleObject("gtlogoarc"..i, 0.7, 0.7)
		setObjectCamera("gtlogoarc"..i, "hud")
		addAnimationByIndices("gtlogoarc"..i, "noglow", "arc", "4", 24)
		addAnimationByIndices("gtlogoarc"..i, "glow", "arc", "0,1,2,3", 24)
	
		if i > 2 then
			setProperty("gtlogoarc"..i..".flipY", true)
			setProperty("gtlogoarc"..i..".y", 313)
		end

		if i % 2 == 0 then
			setProperty("gtlogoarc"..i..".flipX", true)
			setProperty("gtlogoarc"..i..".x", 599)
		end

		setProperty("gtlogoarc"..i..".alpha", 0)
		addLuaSprite("gtlogoarc"..i, true)

		makeLuaSprite("gtlogoshine"..i, "backgrounds/fnaf/gtlogo_shine", getProperty("gtlogoarc"..i..".x") - 320, getProperty("gtlogoarc"..i..".y") - 150)

		if i % 2 == 0 then
			setProperty("gtlogoarc"..i..".flipX", true)
			setProperty("gtlogoshine"..i..".x", getProperty("gtlogoarc"..i..".x") - 310)
		end

		if i > 2 then
			setProperty("gtlogoshine"..i..".y", getProperty("gtlogoarc"..i..".y") - 100)
		end

		setObjectCamera("gtlogoshine"..i, "hud")
		setBlendMode("gtlogoshine"..i, "screen")
		setProperty("gtlogoshine"..i..".alpha", 0)
		addLuaSprite("gtlogoshine"..i, true)
	end

	makeLuaText("butheytext", "BUT",  0, 0, 0)
	setTextFont("butheytext", "Gotham Ultra.otf")
	setTextSize("butheytext", 196)
	setTextBorder("butheytext", 12, "0xFF000000")
	setProperty("butheytext.alpha", 0)
	setTextColor("butheytext", "0xFF01E520")
	screenCenter("butheytext")
	setObjectCamera("butheytext", "other")
	addLuaText("butheytext", true)
end

function fixGFPosition()
	setObjectPosition("gf", getProperty("gf.x") + 160, getProperty("gf.y") - 80)
end

function setObjectPosition(tag, x, y)
	setProperty(tag..".x", x)
	setProperty(tag..".y", y)
end

function onSectionHit()
	updateHUD()
end

function updateHUD()
	if getPropertyFromClass("flixel.FlxG", "save.data.psychUI") == true then -- kade ui	
		if charGhostActive then
			local daPlChar = getGlobalFromScript(movingCamScriptName, "playerFocus")
			local daOpChar = getGlobalFromScript(movingCamScriptName, "opponentFocus")

			if mustHitSection then
				doTweenColor("timecolor", "timeBar", getProperty(daPlChar..".iconColor"):sub(3), (stepCrochet*4)/1000, "sineinout")
			
			else
				doTweenColor("timecolor", "timeBar", getProperty(daOpChar..".iconColor"):sub(3), (stepCrochet*4)/1000, "sineinout")
			end

			changeIcon("iconP1", getProperty(daPlChar..".healthIcon"))
			changeIcon("iconP2", getProperty(daOpChar..".healthIcon"))
			setHealthBarColors(getProperty(daOpChar..".iconColor"):sub(3), getProperty(daPlChar..".iconColor"):sub(3))
		else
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

	callScript("mods/BETADCIU/data/"..string.lower(songName).."/VlooHUD", "updateHUD", {})
end

charGhostActive = false
charGhostScriptName = ""
movingCamActive = false;
movingCamScriptName = false;

function setupShit()
	setProperty("camGame.zoom", 0.95)

	fixGFPosition()

	for _, value in pairs(getRunningScripts()) do
		if (string.match(value, "charGhost")) then
			charGhostActive = true
			charGhostScriptName = value
		end
	
		if (string.match(value, "cameraFollow")) then
			movingCamActive = true
			movingCamScriptName = value
		end
	end

	setProperty("Stage.altPrefix", "intro/vloo/")

	precacheImage("icons/icon-matpat-o-side")
	precacheImage("icons/icon-phone-guy-v")

	initLuaShader("bcsShader")
	setSpriteShader('camGame', "bcsShader")

	initLuaShader("GaussianBlurShader")
	setSpriteShader('camGame', "GaussianBlurShader")

	setShaderFloat("camGame", "brightness", 0)
	setShaderFloat("camGame", "contrast", 1)
	setShaderFloat("camGame", "saturation", 1)

	setShaderFloat("camGame", "Size", 0, "GaussianBlurShader")
end

function removeShit(tag, key)
	if tag == "sound" then
		removeCurrentTrackedSound(key)
		doFunction("uncacheSound", key)
	else
		removeCurrentTrackedAsset(key)
		doFunction("uncacheImage", key)
	end
end

function doTweenShaderFloat(tag, character, shaderName, floatName, newFloat, duration, ease)
    addHaxeLibrary("ModchartState")
	addHaxeLibrary("Std")

    runHaxeCode([[
		var tag = "]]..tag..[[";
		var leShader = ModchartState.getShader("]]..character..[[", "]]..shaderName..[[");

		game.modchartTweens.set(tag, FlxTween.num(leShader.getFloat("]]..floatName..[["), ]]..newFloat..[[, ]]..duration..[[, {ease: FlxEase.]]..ease..[[,
				onComplete: function(twn:FlxTween) {
					ModchartState.callOnCompleted("tween", tag);
				}
			}, function(num){
				leShader.setFloat("]]..floatName..[[", num); 
			}
		)); 
    ]]);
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
