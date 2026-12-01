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

hudStuff = {"iconP2", "iconP1", "healthBar", "healthBarBG", "scoreTxt", "timeBar", "timeBarBG", "timeTxt"}

sDir = {"singLEFT","singDOWN", "singUP","singRIGHT"};

playDadSingReal = true
playBFSingReal = true
doGhost = true

slowBPM = false

function onCreate()
	--setProperty("playbackRate", 0.75)
	playDadSing = false
	playBFSing = false

	makeLuaCharacter("dad1", dadName, false)
	setProperty("dad1.x", getProperty("dad1.x") - 290)
	setProperty("dad1.y", getProperty("dad1.y") + 20)
	setObjectOrder("dad1", getObjectOrder("dad") + 1)
	setProperty("dad1.alpha", 0)

	makeLuaCharacter("boyfriend1", boyfriendName, true)
	setProperty("boyfriend1.x", getProperty("boyfriend1.x") + 290)
	setProperty("boyfriend1.y", getProperty("boyfriend1.y") + 20)
	setObjectOrder("boyfriend1", getObjectOrder("boyfriend") + 1)
	setProperty("boyfriend1.alpha", 0)

	makeLuaCharacter("gf1", gfName, false)
	setProperty("gf1.x", getProperty("gf1.x") - 290)
	setProperty("gf1.y", getProperty("gf1.y") + 20)
	setObjectOrder("gf1", getObjectOrder("gf") + 1)
	setProperty("gf1.alpha", 0)

	makeLuaCharacter("dad2", dadName, false)
	setProperty("dad2.x", getProperty("dad2.x") - 290)
	setProperty("dad2.y", getProperty("dad2.y") + 20)
	setObjectOrder("dad2", getObjectOrder("dad") + 2)
	setProperty("dad2.alpha", 0)

	makeLuaCharacter("boyfriend2", boyfriendName, true)
	setProperty("boyfriend2.x", getProperty("boyfriend2.x") + 290)
	setProperty("boyfriend2.y", getProperty("boyfriend2.y") + 20)
	setObjectOrder("boyfriend2", getObjectOrder("boyfriend") + 2)
	setProperty("boyfriend2.alpha", 0)

	makeLuaCharacter("gf2", gfName, false)
	setProperty("gf2.x", getProperty("gf2.x") - 290)
	setProperty("gf2.y", getProperty("gf2.y") + 20)
	setObjectOrder("gf2", getObjectOrder("gf") + 2)
	setProperty("gf2.alpha", 0)

	savedGFOffset = {getProperty("Stage.gfXOffset"), getProperty("Stage.gfYOffset")}
	runningScripts = getRunningScripts("yay")

	if curBpm < 180 then
		slowBPM = true
	end

	makeLuaSprite('charGhostObj', '', -10000, -10000)
	setProperty("charGhostObj.alpha", 0)
	makeGraphic('charGhostObj', 1, 1, '000000')
end

function charSing(char, anim)
	if getProperty(char..".specialAnim") == false then
		playActorAnimation(char, anim, true, false)
		setProperty(char..".holdTimer", 0)

		setProperty(char..".skipDance", false)
	end
end

function onStartCountdown()
	checkMovingCamActive()
end

runningScripts = {}

function checkMovingCamActive()
	for _, value in pairs(runningScripts) do
		if (string.match(value, "cameraFollow")) then
			movingCamActive = true
			movingCamScriptName = value
		end
	end
end

lastPlDir = -1
lastPlStrumTime = -1

lastOpDir = -1
lastOpStrumTime = -1
lastOpNoteType = "	"

noSustainChars = {}

function table.contains(table, element)
	for _, value in pairs(table) do
	  if value == element then
		return true
	  end
	end
	return false
end

function onEvent(n, v1, v2)
	if n == "Add No Sustain Char" then
		table.insert(noSustainChars, v1)
	end

	if n == "Change Stage" then
		savedGFOffset = {getProperty("Stage.gfXOffset"), getProperty("Stage.gfYOffset")}
	end
end

savedGFOffset = {}

function opponentNoteHit(i, note, noteType, isSustain, dType)
	if playDadSingReal == true then
		if getPropertyFromGroup("notes", i, "noAnimation") then
			return
		end

		local char = "dad"
		local char2 = ""
		local char3 = ""

		if dType == 1 then
			char = "dad1"
		elseif dType == 2 then
			char = "dad2"
		elseif dType == 6 then
			char2 = "dad1"
			char3 = "dad2"
		end

		if getPropertyFromGroup("notes", i, "gfNote") then
			char = "gf"

			if dType == 1 then
				char = "gf1"
			elseif dType == 2 then
				char = "gf2"
			elseif dType == 6 then
				char2 = "gf1"
				char3 = "gf2"
			end
		end

		opponentFocus = char

		if getPropertyFromGroup("notes", i, "noteType") == "And GF Note" then
			char2 = "gf"
			opponentFocus = "gf"
		end

		local curOpStrumTime = getPropertyFromGroup("notes", i, "strumTime")
		local animSuffix = getPropertyFromGroup("notes", i, "animSuffix")
		local noSustain = table.contains(noSustainChars, getProperty(char..".curCharacter"))
		local noSustain2 = false
		local noSustain3 = false

		if char2 ~= "" then
			noSustain2 = table.contains(noSustainChars, getProperty(char2..".curCharacter"))
		end

		if char3 ~= "" then
			noSustain3 = table.contains(noSustainChars, getProperty(char3..".curCharacter"))
		end

		if not noSustain or (noSustain and not isSustain) then
			if math.floor(curOpStrumTime) == math.floor(lastOpStrumTime) and doGhost and (noteType == lastOpNoteType) then	
				if not noSustain or (noSustain and not isSustain) then
					if not isSustain then
						createGhost(char, sDir[note+1]..animSuffix)
					end

					charSing(char, sDir[lastOpDir+1]..animSuffix)
				end
		
				if char2 ~= "" then
					if not noSustain2 or (noSustain2 and not isSustain) then
						if not isSustain then
							createGhost(char2, sDir[note+1]..animSuffix)
						end

						charSing(char2, sDir[lastOpDir+1]..animSuffix)
					end
				end

				if char3 ~= "" then
					if not noSustain3 or (noSustain3 and not isSustain) then
						if not isSustain then
							createGhost(char3, sDir[note+1]..animSuffix)
						end

						charSing(char3, sDir[lastOpDir+1]..animSuffix)
					end
				end
			else
				if not noSustain or (noSustain and not isSustain) then
					charSing(char, sDir[note+1]..animSuffix)
				end
			
				if char2 ~= "" then
					if not noSustain2 or (noSustain2 and not isSustain) then
						charSing(char2, sDir[note + 1]..animSuffix)
					end
				end

				if char3 ~= "" then
					if not noSustain3 or (noSustain3 and not isSustain) then
						charSing(char3, sDir[note + 1]..animSuffix)
					end
				end
			end
		end

		if slowBPM then
			setProperty(char..".animation.paused", true)
		end

		if noSustain then
			setProperty(char..".holdTimer", 0)
		end

		
		if noSustain2 then
			setProperty(char2..".holdTimer", 0)
		end

		if movingCamActive and isSustain == false and getGlobalFromScript(movingCamScriptName, "opponentFocus") ~= char then
			triggerEvent("Change Moving Camera Focus", char, "")
		end

		lastOpStrumTime = getPropertyFromGroup("notes", i, "strumTime")
		lastOpDir = note
		lastOpNoteType = noteType
	end
end

function goodNoteHit(i, note, noteType, isSustain, dType)
	if playBFSingReal == true then
		if getPropertyFromGroup("notes", i, "noAnimation") then
			return
		end

		local char = "boyfriend"
		local char2 = ""
		local char3 = ""

		if dType == 1 then
			char = "boyfriend1"
		elseif dType == 2 then
			char = "boyfriend2"
		elseif dType == 6 then
			char2 = "boyfriend1"
			char3 = "boyfriend2"
		end

		if getPropertyFromGroup("notes", i, "gfNote") then
			char = "gf"

			if dType == 1 then
				char = "gf1"
			elseif dType == 2 then
				char = "gf2"
			elseif dType == 6 then
				char2 = "gf1"
				char3 = "gf2"
			end
		end

		playerFocus = char

		if getPropertyFromGroup("notes", i, "noteType") == "And GF Note" then
			char2 = "gf"
			playerFocus = "gf"
		end

		local curPlStrumTime = getPropertyFromGroup("notes", i, "strumTime")
		local animSuffix = getPropertyFromGroup("notes", i, "animSuffix")
		local noSustain = table.contains(noSustainChars, getProperty(char..".curCharacter"))
		local noSustain2 = false
		local noSustain3 = false

		if char2 ~= "" then
			noSustain2 = table.contains(noSustainChars, getProperty(char2..".curCharacter"))
		end

		if char3 ~= "" then
			noSustain3 = table.contains(noSustainChars, getProperty(char3..".curCharacter"))
		end

		if math.floor(curPlStrumTime) == math.floor(lastPlStrumTime) and doGhost and (noteType == lastPlNoteType) then	
			if not noSustain or (noSustain and not isSustain) then

				if not isSustain then
					createGhost(char, sDir[note+1]..animSuffix)
				end

				charSing(char, sDir[lastPlDir+1]..animSuffix)
			end
	
			if char2 ~= "" then
				if not noSustain2 or (noSustain2 and not isSustain) then
					if not isSustain then
						createGhost(char2, sDir[note+1]..animSuffix)
					end
				
					charSing(char2, sDir[lastPlDir+1]..animSuffix)
				end
			end

			if char3 ~= "" then
				if not noSustain3 or (noSustain3 and not isSustain) then
					if not isSustain then
						createGhost(char3, sDir[note+1]..animSuffix)
					end

					charSing(char3, sDir[lastOpDir+1]..animSuffix)
				end
			end
		else
			if not noSustain or (noSustain and not isSustain) then
				charSing(char, sDir[note+1]..animSuffix)
			end
		
			if char2 ~= "" then
				if not noSustain2 or (noSustain2 and not isSustain) then
					charSing(char2, sDir[note + 1]..animSuffix)
				end
			end

			if char3 ~= "" then
				if not noSustain3 or (noSustain3 and not isSustain) then
					charSing(char3, sDir[note + 1]..animSuffix)
				end
			end
		end

		if slowBPM then
			setProperty(char..".animation.paused", true)
		end
		
		if noSustain then
			setProperty(char..".holdTimer", 0)
		end

		if noSustain2 then
			setProperty(char2..".holdTimer", 0)
		end

		if movingCamActive and isSustain == false and getGlobalFromScript(movingCamScriptName, "playerFocus") ~= char then
			triggerEvent("Change Moving Camera Focus", "", char)
		end

		lastPlStrumTime = getPropertyFromGroup("notes", i, "strumTime")
		lastPlDir = note
		lastPlNoteType = noteType
	end
end

function onUpdate(elapsed)
	if getProperty("isDead") then
        return
    end
	
	doGhost = getProperty('charGhostObj.visible')
	
	if playerFocus == "gf" then
		if getProperty("Stage.gfXOffset") ~= savedGFOffset[1] + 1200 then
			setProperty("Stage.gfXOffset", savedGFOffset[1] + 1200) 
		end
		
 		if getPropertyFromClass("flixel.FlxG", "save.data.botplay") == false then
			local holdArray = {keyPressed("left"), keyPressed("down"), keyPressed("up"), keyPressed("right")}

			if table.contains(holdArray, true) and getProperty(playerFocus..".holdTimer") > (stepCrochet * 4 * 0.001) - 0.1 then
				setProperty("gf.holdTimer", (stepCrochet * 4 * 0.001) - 0.1)
			end
		end
	else
		if getProperty("Stage.gfXOffset") ~= savedGFOffset[1] then
			setProperty("Stage.gfXOffset", savedGFOffset[1])
		end
	end

	if slowBPM then
		if getProperty(opponentFocus..".animation.curAnim.paused") and getProperty(opponentFocus..".holdTimer") > elapsed then
			setProperty(opponentFocus..".animation.curAnim.paused", false)
		end

		if getProperty(playerFocus..".animation.curAnim.paused") and getProperty(playerFocus..".holdTimer") > elapsed then
			setProperty(playerFocus..".animation.curAnim.paused", false)
		end
	end
end

opponentFocus = "dad"
playerFocus = "bf"

function noteMiss(i, note, noteType, isSustain, dType)
	if playBFSingReal == true then
		local char = "boyfriend"
		local char2 = ""
		local char3 = ""

		if dType == 1 then
			char = "boyfriend1"
		elseif dType == 2 then
			char = "boyfriend2"
		elseif dType == 6 then
			char2 = "boyfriend1"
			char3 = "boyfriend2"
		end

		if getPropertyFromGroup("notes", i, "gfNote") then
			char = "gf"

			if dType == 1 then
				char = "gf1"
			elseif dType == 2 then
				char = "gf2"
			elseif dType == 6 then
				char2 = "gf1"
				char3 = "gf2"
			end
		end

		playerFocus = char

		if getPropertyFromGroup("notes", i, "noteType") == "And GF Note" then
			char2 = "gf"
			playerFocus = "gf"
		end

		charSing(char, sDir[note + 1].."miss")

		if char2 ~= "" then
			charSing(char2, sDir[note + 1].."miss")
		end

		if char3 ~= "" then
			charSing(char3, sDir[note + 1].."miss")
		end

		lastPlStrumTime = getPropertyFromGroup("notes", i, "strumTime")
		lastPlDir = note
	end
end

function noteMissPress(note, dType)
	if playBFSingReal == true then
		local char = "boyfriend"
		local char2 = ""
		local char3 = ""

		if dType == 1 then
			char = "boyfriend1"
		elseif dType == 2 then
			char = "boyfriend2"
		elseif dType == 6 then
			char2 = "boyfriend1"
			char3 = "boyfriend2"
		end

		if gfSection then
			char = "gf"

			if dType == 1 then
				char = "gf1"
			elseif dType == 2 then
				char = "gf2"
			elseif dType == 6 then
				char2 = "gf1"
				char3 = "gf2"
			end
		end

		charSing(char, sDir[note + 1].."miss")

		if char2 ~= "" then
			charSing(char2, sDir[note + 1].."miss")
		end

		if char3 ~= "" then
			charSing(char3, sDir[note + 1].."miss")
		end
	end
end

shadowTag = "ghost"
shadowCount = 0

function createGhost(char, anim)
	if (shadowCount > 15) then shadowCount = 0 end
	local tag = char.."ghost"..shadowCount

	if getProperty(char..".specialAnim") == true then
		return
	end
	
	characterPlayAnim(char, anim, true)

	local props = getProperties(char, {
		image = "imageFile",
		frame = "animation.frameName",
		x = "x",
		y = "y",
		scaleX = "scale.x",
		scaleY = "scale.y",
		offsetX = "offset.x",
		offsetY = "offset.y",
		antialiasing = "antialiasing",
		flipX = "flipX"
	})
	
	local shadowAlpha = getProperty(char..".alpha") - 0.2

    if shadowAlpha <= 0 then
        shadowAlpha = 0
    end

	makeAnimatedLuaSprite(tag, props.image, props.x, props.y)
	addAnimationByPrefix(tag, "stuff", props.frame, 0, false)
	scaleObject(tag, props.scaleX, props.scaleY, false)
	setProperty(tag .. ".flipX", props.flipX)
	offsetObject(tag, props.offsetX, props.offsetY)
	setProperty(tag .. ".alpha", shadowAlpha)
	setProperty(tag .. ".antialiasing", props.antialiasing)
	setBlendMode(tag, "hardlight")
	
	setProperty(tag .. ".color", getColorFromHex(getProperty(char..".iconColor"):sub(3)))
	
	addLuaSprite(tag, true)
	setObjectOrder(tag, getObjectOrder(char) - 1)
	doTweenAlpha("Ang" .. tag, tag, 0, 0.75, "linear")
	

	if string.match("singRIGHT", anim) then
		doTweenX(tag.."X", tag, getProperty(tag..".x")+15, 0.75, "sineOut")
	elseif string.match("singLEFT", anim) then
		doTweenX(tag.."X", tag, getProperty(tag..".x")-15, 0.75, "sineOut")
	elseif string.match("singUP", anim) then
		doTweenY(tag.."Y", tag, getProperty(tag..".y")-15, 0.75, "sineOut")
	elseif string.match("singDOWN", anim) then
		doTweenY(tag.."Y", tag, getProperty(tag..".y")+15, 0.75, "sineOut")
	end

	shadowCount = shadowCount + 1
end

function offsetObject(obj, x, y)
	setProperty(obj .. ".offset.x", x)
	setProperty(obj .. ".offset.y", y)
end

function getProperties(par, props)
	local t = {}
	for i, v in pairs(props) do
		local ind = type(i) == "string" and i or v
		t[ind] = getProperty(par .. "." .. v)
	end
	return t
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
