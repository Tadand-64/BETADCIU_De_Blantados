local utils
local bloodStrums = {}
local swaySpeed = 2  
local swayAmount = 50
local markovBlood = false

function onCreate()
	local utils_path = tostring("mods/" .. currentModDirectory .. "/scripts/modules/misc/utils.lua")
    utils = dofile(utils_path)
end

function onCreatePost()
	addLibraries()
	setupCameras()
	addTheDamnSprites()
	setupShit()
end

function onUpdatePost(elapsed)
	if getVar("swayCamGame") then
		local sway = math.sin(getSongPosition() / 1000 * swaySpeed) * swayAmount
		setProperty("camGame.x", sway)
	end
end

function onCountdownTick(tick)
	local assets = {"countdownOnYourMarks", "countdownReady", "countdownSet", "countdownGo"}

	if tick == 0 then
		doTitleCard()
	end

	for i = 1, #assets do
		if i == tick + 1 then
			setProperty(assets[i]..".alpha", 0)
		end
	end
end

function opponentNoteHit(i, note, noteType, isSustain, dType)
    if markovBlood and noteType == "Markov Note" and not isSustain and getProperty(bloodStrums[note + 1]..".alpha") ~= 1 then
	
        local strumX = getPropertyFromGroup("opponentStrums", note, "x")
        local strumY = getPropertyFromGroup("opponentStrums", note, "y")

		setProperty(bloodStrums[note + 1]..".alpha", 1)
        setProperty(bloodStrums[note + 1]..".x", strumX - 270)
        setProperty(bloodStrums[note + 1]..".y", strumY - 25)

		playSound("ddlc/ddto/bad_ending/stab", 0.4)

        playAnim(bloodStrums[note + 1], "drip", true)
    end

	if getVar("addedCA") and not isSustain then
		setShaderFloat('camGame', 'offset', 0.03, "chromatic_abberation")	
		doTweenShaderFloat("tweenOffset", "camGame", "chromatic_abberation", "offset", 0, (stepCrochet * 1) / 1000, "circout")
	end

	if getVar("opponentCamShake") then
		triggerEvent('Screen Shake', '0.3, 0.005', '0.3, 0.002');

		setProperty("health", getProperty("health") - 0.001)

		if getProperty("health") < 0.2 then
			setProperty("health", 0.2)
		end
	end
end
function onEvent(n, v1, v2, v3)
	if n == "Set Property" then
		if v1 == "swayCamGame" then
			if tobool(v2) == false then
				doTweenX("gameSwayToNormal", "camGame", 0, (stepCrochet * 8) / 1000, "circout")
			end
		end
	end

    if n == "Change Stage" then
		multiSwitch(v1, {
			{
				keys = {"emptystage"},
				action = function()
					triggerEvent("Change Moving Camera Pos", "600 385", "600 385")
                    triggerEvent("Snap Moving Camera To Target", 600, 385)
                    setProperty("camGame.zoom", getProperty("defaultCamZoom") + 0.2)

					setProperty("DAD_X", 400)
					setProperty("GF_X", 720)
					setProperty("GF_Y", 160)

			
					changeNotesAndTextures("ddlc/ddto/shadow")
					setProperty("stageData.ratingSkin", {"ui/ddlc/ddto/bad_ending/", ""})

					setObjectOrder("flashScreen", getObjectOrder("gf"))
				end
			},
			{
				keys = {"doki-clubroom-ddto-evil-be"},
				action = function()
					triggerEvent("Change Moving Camera Pos", "", "")
				end
			},
            {
				keys = {"doki-clubroom-ddto-evil-closet"},
				action = function()
					triggerEvent("Change Moving Camera Pos", "600 470", "600 470")
                    triggerEvent("Snap Moving Camera To Target", 600, 470)
                    setProperty("camGame.zoom", getProperty("defaultCamZoom") + 0.2)
				end
			},
		})
	end

    if n == "Change Character" then
		multiSwitch(v1, {
			{
				keys = {"dad"},
				action = function()
					multiSwitch(v2, {
						{
							keys = {"yuri-ddto-closeup-crazy", "yuri-ddto-closeup-gore"},
							action = function()
								setProperty("dad.singDuration", 9)

								if getVar("dadInnerShadow") then
									setProperty("dad.color", getColorFromHex("808080"))
									setSpriteShader("dad", "inner_shadow")
									setShaderFloat('dad', 'lightAngle', 90)
									setShaderFloat('dad', 'lightStrength', 0.3)
									setShaderFloatArray('dad', 'lightColor', {0.65, 0.01, 0.01})
									setShaderFloat('dad', 'lightSoftness', 1.0)  
								end
							end
						},
						{
							keys = {"yuri-ddto-closet-old"},
							action = function()
								-- I didn't want to overlay with another dad.
								setSpriteShader("dad", "replace_color")
								setShaderFloat("dad", "threshold", 0.5)
								setShaderFloat("dad", "softness", 0.3)
								setShaderFloatArray("dad", "targetColor", {0.345, 0.0039, 0.0039})
								setShaderFloatArray("dad", "replaceColor", {0, 0, 0})
							end
						},
						{
							keys = {"yuri-ddto-crazy"},
							action = function()
							end
						},
					})
				end
			},
		})
	end

	if n == "Spawn Red Eyes" then
		if v1 ~= "fadeout" then
			setObjectCamera("flashScreen", "hud")
			setObjectOrder("flashScreen", getObjectOrder("darkOverlay") + 1)

			triggerEvent("Blank Event", "flash screen", "A80404", 0.5)
		end	
	end

	if n == "Blank Event" then
		multiSwitch(v1, {
			{
				keys = {"Markov Note Spawns Blood"},
				action = function()
					markovBlood = tobool(v2)
				end,	
			},
			{
				keys = {"tween replace color"},
				action = function()
					if shadersEnabled then
						doTweenShaderFloatArray("removeReplaceColor", "dad", "replace_color", "targetColor", {0, 1, 0}, (stepCrochet * 16) / 1000, "circout")
					end
				end,	
			},
			{
				keys = {"final stage"},
				action = function()
					setProperty("defaultCamZoom", 1)
					setProperty("camGame.zoom", 1)
					
					loadGraphic("bgCloset", "backgrounds/ddlc/ddto/bad_ending/markovend")

					setProperty("screenPulseDDTO.alpha", 1)

					setObjectCamera("funnyEyes", "camGame")
					setProperty("funnyEyes.alpha", 1)
					scaleObject("funnyEyes", 1.3, 1.3)
					screenCenter("funnyEyes")
					setObjectOrder("funnyEyes", getObjectOrder("dad"))

					setProperty("bgBlood.alpha", 1)

					setObjectOrder("bgBlood", getObjectOrder("gf"))
					playAnim("bgBlood", "bgBlood")
				end,	
			},
			{
				keys = {"closet transition"},
				action = function()
					multiSwitch(v2, {
						{
							keys = {"out"},
							action = function()
								doTweenZoom("closetOut", "camGame", 0.4, (stepCrochet*8)/1000, "cubein")
								doTweenAlpha("dad", "dad", 0, (stepCrochet*8)/1000, "cubein")
								doTweenAlpha("bf", "boyfriend", 0, (stepCrochet*8)/1000, "cubein")

									doTweenAlpha("funnyEyesAlpha", "funnyEyes", 0, (stepCrochet * 12) / 1000, "circout")
								-- for i = 1, #hudStuff do
								-- 	doTweenAlpha(hudStuff[i], hudStuff[i], 1, (stepCrochet*16)/1000, "cubein")
								-- end

								-- doTweenAlpha("iconP3", "iconP3", 1, (stepCrochet*16)/1000, "cubein")
							end,	
						},
						{
							keys = {"in"},
							action = function()
								doTweenX("dadX", "dad", getProperty("dad.x") - 200, (stepCrochet*8)/1000, "sineinout")
								doTweenAlpha("dad", "dad", 0, (stepCrochet*12)/1000, "sineinout")
								doTweenZoom("camGame", "camGame", 2.5, (stepCrochet*16)/1000, "backinout")
							end,	
						},

					})
				end,	
			},
			{
				keys = {"closet transition finish"},
				action = function()
					multiSwitch(v2, {
						{
							keys = {"out"},
							action = function()
								cancelTweensOf("camGame")
								setProperty("camGame.zoom", 3)
								changeNotesAndTextures("ddlc/ddto")

								cancelTweensOf("funnyEyes")
								setProperty("funnyEyes.alpha", 0)
								setObjectCamera("funnyEyes", "hud")
								scaleObject("funnyEyes", 1, 1)
								screenCenter("funnyEyes")
								setObjectOrder("funnyEyes", getObjectOrder("darkOverlay"))
							end,	
						},
						{
							keys = {"in"},
							action = function()
								doTweenX("dadX", "dad", getProperty("dad.x") - 200, (stepCrochet*8)/1000, "sineinout")
								doTweenAlpha("dad", "dad", 0, (stepCrochet*12)/1000, "sineinout")
								doTweenZoom("camGame", "camGame", 2.5, (stepCrochet*16)/1000, "backinout")
							end,	
						},

					})
				end,	
			},
			{
				keys = {"remove darkScreen"},
				action = function()
					local args = {}
					for val in string.gmatch(v2 or "", "([^,%s]+)") do
						table.insert(args, val)
					end

					local val1 = tonumber(args[1]) or 0.0001 -- target alpha
					local val2 = tonumber(args[2]) or 0 -- duration
				
					if getProperty("darkScreen.alpha") ~= nil then
						if val2 == 0 then
							setProperty("darkScreen.alpha", val1)
						else
							doTweenAlpha("removeDarkScreen", "darkScreen", val1, val2, "linear")
						end
					end
				end,
			},
			{
				keys = {"eyes at the back"},
				action = function()
					cancelTween("removeReplaceColor")
					onTweenCompleted("removeReplaceColor")

					setObjectCamera("funnyEyes", "camGame")
					setProperty("funnyEyes.alpha", 0)
					doTweenAlpha("funnyEyesAlpha", "funnyEyes", 1, (stepCrochet * 8) / 1000, "circout")
					scaleObject("funnyEyes", 1.3, 1.3)
					screenCenter("funnyEyes")

					setObjectOrder("funnyEyes", getObjectOrder("dad"))
					setObjectOrder("flashScreen", getObjectOrder("dad") - 1)
				end,
			},
			{
				keys = {"flash screen"},
				action = function()
					if tonumber(v3) == nil then
						v3 = 1
					end

					cancelTweensOf("flashScreen")
					setProperty("flashScreen.color", getColorFromHex(v2))
					setProperty("flashScreen.alpha", 1)

					doTweenAlpha("flashScreenFlash", "flashScreen", 0, tonumber(v3), "linear")
				end,
			},
			{
				keys = {"inner shadow"},
				action = function()
					if shadersEnabled then		
						setProperty("dad.color", getColorFromHex("808080"))
						setSpriteShader("dad", "inner_shadow")
						setShaderFloat('dad', 'lightAngle', tonumber(v2) == 2 and 90 or 180)
						setShaderFloat('dad', 'lightStrength', 0.3)
						setShaderFloatArray('dad', 'lightColor', {0.65, 0.01, 0.01})
						setShaderFloat('dad', 'lightSoftness', 1.0)  
						
						setProperty("boyfriend.color", getColorFromHex("808080"))
						setSpriteShader("boyfriend", "inner_shadow")
		
						setShaderFloat('boyfriend', 'lightAngle', 90)
						setShaderFloat('boyfriend', 'lightStrength', 0.3)
						setShaderFloatArray('boyfriend', 'lightColor', {0.65, 0.01, 0.01})
						setShaderFloat('boyfriend', 'lightSoftness', 1.0)  

						setProperty("gf.color", getColorFromHex("808080"))

						makeLuaShader("GFInnerShadow", "inner_shadow")
						setSpriteShader("gf", "GFInnerShadow")
						setSpriteShader("gfSpeaker", "GFInnerShadow")
		
						setShaderFloat('gf', 'lightAngle', 90) 
						setShaderFloat('gf', 'lightStrength', 0.3)
						setShaderFloatArray('gf', 'lightColor', {0.65, 0.01, 0.01})
						setShaderFloat('gf', 'lightSoftness', 1.0)  

						if tonumber(v2) == 2 then
							setVar("dadInnerShadow", true)
						end
					end
				end,
			},
			{
				keys = {"debugPrint"},
				action = function()
					debugPrint(getProperty("GF_X"))
				end,
			},
			{
				keys = {"cancel tweens of"},
				action = function()
					cancelTweensOf(v2)
				end,
			},
			{
				keys = {"reset mirror zoom"},
				action = function()
					cancelTweensOf("mirrorZoom")
					setProperty("mirrorZoom.x", 1)
				end,
			},
			{
				keys = {"Toggle Instant Camera Switch"},
				action = function()
					triggerEvent("Toggle Instant Camera Switch", v2, "")
				end,
			},
			{
				keys = {"cool zoom"},
				action = function()
					cancelTweensOf("camGame")

					if v2 == "out" then
						zoom = tonumber(#v3 > 0 and v3 or 0.8) --converts Zoom to number
						time = (stepCrochet * 8)/1000
			
						doTweenZoom("coolZoomOut", "camGame", zoom, time, "cubeOut")
					end
			
					if v2 == "in" or v2 == "in2" then
						zoom = tonumber(#v3 > 0 and v3 or 1.2) --converts Zoom to number
						time = (stepCrochet * 8)/1000
			
						doTweenZoom("coolZoomIn", "camGame", zoom, time, "cubeIn")
					end

					if v2 == "in-special" then
						zoom = tonumber(#v3 > 0 and v3 or 1.2) --converts Zoom to number
						time = (stepCrochet * 4)/1000
			
						doTweenZoom("coolZoomIn", "camGame", zoom, time, "quartIn")
					end

					if v2 == "out-special" then
						zoom = tonumber(#v3 > 0 and v3 or 0.5) --converts Zoom to number
						time = (stepCrochet * 4)/1000
			
						doTweenZoom("coolZoomIn", "camGame", zoom, time, "quartOut")
					end

					if v2 == "in-intense" then
						zoom = tonumber(1.2) --converts Zoom to number
						time = (stepCrochet * 24)/1000
			
						doTweenZoom("coolZoomIn", "camGame", zoom, time, "bounceIn")
					end
				end,
			},
			{
				keys = {"mirror zoom"},
				action = function()
					if v2 == "out" then
						zoom = tonumber(1.25) --converts Zoom to number
						time = (stepCrochet * 4)/1000

						--tweenstuffs
						varNum = getProperty("mirrorZoom.x")
						if zoom == varNum then
							return
						else
							doTweenX("mirrorZoom", "mirrorZoom", zoom, time, "cubeOut")
						end
					end

					if v2 == "out-special" then
						zoom = tonumber(#v3 > 0 and v3 or 1.5) --converts Zoom to number
						time = (stepCrochet * 4)/1000

						--tweenstuffs
						varNum = getProperty("mirrorZoom.x")
						if zoom == varNum then
							return
						else
							doTweenX("mirrorZoom", "mirrorZoom", zoom, time, "cubeOut")
						end
					end

					if v2 == "out-instant" then
						zoom = tonumber(#v3 > 0 and v3 or 1.5) --converts Zoom to number
						time = (stepCrochet * 4)/1000

						--tweenstuffs
						varNum = getProperty("mirrorZoom.x")
						if zoom == varNum then
							return
						else
							setProperty("mirrorZoom.x", zoom)
						end
					end


					if v2 == "in" or v2 == "in2" then
						setProperty("mirror.angle", 0)
						zoom = tonumber(0.3) --converts Zoom to number
						time = (stepCrochet * 4)/1000

						--tweenstuffs
						varNum = getProperty("mirrorZoom.x")
						if zoom == varNum then
							return
						else
							doTweenX("mirrorZoom", "mirrorZoom", zoom, time, "cubeIn")
							callScript(tostring("mods/"..currentModDirectory.."/data/"..string.lower(songName).."/mirror_repeat"), "updateShader", {})
						end

						if v2 == "in2" then
							doTweenAngle("mirrorAngle", "mirror", 360, (stepCrochet*10)/1000, "cubeInOut")
						end
					end

					if string.find(v2, "in-special", 1, true)  then
						zoom = tonumber(v3) or 0.8
						time = (stepCrochet * extractNumberOrFallback(v2, 4))/1000
			
						doTweenX("mirrorZoom", "mirrorZoom", zoom, time, "quartIn")
					end

					if v2 == "in-intense" then
						zoom = tonumber(#v3 > 0 and v3 or 0.8) --converts Zoom to number
						time = (stepCrochet * 4)/1000
			
						doTweenX("mirrorZoom", "mirrorZoom", zoom, time, "bounceIn")
					end
				end,
			},
			{
				keys = {"tween home static"},
				action = function()
					doTweenAlpha("homeStaticAlphaIn", "homeStatic", 0.5, (stepCrochet * tonumber(v2)) / 1000, "linear")
				end,
			},
			{
				keys = {"remove home static"},
				action = function()
					cancelTweensOf("homeStatic")
					setProperty("homeStatic.alpha", 0)
				end,
			},
			{
				keys = {"add chromatic abberation"},
				action = function()
					setCameraShader("camGame", "chromatic_abberation")

					setVar("addedCA", true)
				end,
			},
			{
				keys = {"transparent window"},
				action = function()
					triggerEvent("Transparent Window")
				end,	
			},
			{
				keys = {"remove blood"},
				action = function()
					for i = 1, #bloodStrums do
						setProperty(bloodStrums[i]..".alpha", 0)
					end
				end,
			},
		})
	end
end

function onTweenCompleted(t)
    if t == "titleCardAlphaIn" then
        runTimer("titleCardFadeOut", 1)
    elseif t == "titleCardAlphaOut" then
        removeLuaSprite("titleCard", true)
	elseif t == "removeReplaceColor" then
		removeSpriteShader("dad")
    end
end

function onTimerCompleted(t)
    if t == "titleCardFadeOut" then
        doTweenAlpha("titleCardAlphaOut", "titleCard", 0, 2, "cubeOut")
    end
end

function addTheDamnSprites()
	makeLuaSprite("flashScreen", "", 0, 0)
    makeGraphic("flashScreen", screenWidth * 2, screenHeight * 2, "FFFFFF")
	setProperty("flashScreen.alpha", 0)
    addLuaSprite("flashScreen", false)

	makeAnimatedLuaSprite("bgBlood", "backgrounds/ddlc/ddto/bad_ending/bgBloodSmall", -220, 0)
	addAnimationByPrefix("bgBlood", "bgBlood", "bgBlood", 12, false)
	scaleObject("bgBlood", 2.6, 2.6)
	screenCenter("bgBlood")
	setProperty("bgBlood" .. ".alpha", 0)
	addLuaSprite("bgBlood", false)

	-- Don"t forget. I"m... TITLE CARD
    makeLuaSprite("darkScreen", "", 0, 0)
    makeGraphic("darkScreen", screenWidth * 2, screenHeight * 2, "000000")
    setObjectCamera("darkScreen", "hud")
	-- setProperty("darkScreen.alpha", 0)
    addLuaSprite("darkScreen", true)

    makeAnimatedLuaSprite("titleCard", "backgrounds/ddlc/ddto/bad_ending/title_cards/" .. "crimson_manuscript", 0, 0)
    addAnimationByPrefix("titleCard", "idle", "card", 24, true)
    playAnim("titleCard", "idle", true)
    setObjectCamera("titleCard", "other")
    setProperty("titleCard.alpha", 0.001)
    scaleObject("titleCard", 0.8, 0.8)
	screenCenter("titleCard")
    addLuaSprite("titleCard", true)

	makeAnimatedLuaSprite("homeStatic", "backgrounds/ddlc/ddto/bad_ending/ruined_club/".."HomeStatic", 0, -140)
	addAnimationByPrefix("homeStatic", "HomeStatic", "HomeStatic", 24, true)
	scaleObject("homeStatic", 1.2, 1.2)
	setProperty("homeStatic.alpha", 0)
	setBlendMode("homeStatic", "ADD")
	screenCenter("homeStatic")
	addLuaSprite("homeStatic", false)

	for i = 1, 4 do
		local blood = makeAnimatedLuaSprite("blood"..i, "backgrounds/ddlc/ddto/bad_ending/blooddrip", 0, 0)
		addAnimationByPrefix("blood"..i, "idle", "gone", 24, false)
		addAnimationByPrefix("blood"..i, "drip", "blood", 24, false)
		addLuaSprite("blood"..i)

		scaleObject("blood"..i, 1.3, 1.3)
		playAnim("blood"..i, "idle", true)
		setObjectCamera("blood"..i, "hud")
		setProperty("blood"..i..".alpha", 0)

		bloodStrums[i] = "blood"..i
	end

	precacheImage("backgrounds/ddlc/ddto/bad_ending/markovend")
end

function setupShit()
	-- -- So I can do cool HUD things without messing with these
	-- setObjectCamera("vignetteDDTO", "camEffects")
	-- setObjectCamera("funnyEyes", "camEffects")
	-- setObjectCamera("screenPulseDDTO", "camEffects")

	if shadersEnabled then
		initShaders()
	end

	for i = 0, getProperty("unspawnNotes.length") - 1 do
		if getPropertyFromGroup("unspawnNotes", i, "noteType") == "Markov Note" then
			-- They can be hit here
			if not getPropertyFromGroup("unspawnNotes", i, "mustPress") then
				setPropertyFromGroup("unspawnNotes", i, "noAnimation", false);
			end
		end
	end
	
    setProperty("gf.alpha", 0)
    setProperty("boyfriend.alpha", 0)
    setProperty("dad.alpha", 0)

	setProperty("introSoundsPrefix", "intro/silent/")

    if string.find(getProperty("dad.curCharacter"), "yuri-ddto-closeup") then
        setProperty("dad.holdTimer", 9)
    end

	triggerEvent("Change Set Cam Zoom Ease", "cubeout")

	setVar("swayCamGame", false)
	setVar("dadInnerShadow", false)
	setVar("opponentCamShake", false)

	scaleObject("vignetteDDTO", 1.1, 1.1)
	screenCenter("vignetteDDTO")
end

function doTitleCard()
	doTweenAlpha("titleCardAlphaIn", "titleCard", 1, 3, "cubeOut")
    doTweenX("titleCardScaleXIn", "titleCard.scale", 1, 3, "cubeOut")
    doTweenY("titleCardScaleYIn", "titleCard.scale", 1, 3, "cubeOut")
end

function setupCameras()
    makeLuaCamera("camEffects", 0, 0)
    addLuaCamera("camEffects", false)
    setProperty("camEffects.visible", true)

    reorderCameras({
		"camGame", 
		"camEffects", 
		"camHUD", 
		"camOther"
	})
end

function initShaders()
	initLuaShader("replace_color")
	initLuaShader("inner_shadow")
	initLuaShader("chromatic_abberation")
end