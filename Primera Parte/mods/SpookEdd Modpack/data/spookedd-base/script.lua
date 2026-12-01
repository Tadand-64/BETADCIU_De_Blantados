-- IT TOOK ME 2 YEARS TO RELEASE THIS SO I MIGHT AS WELL FIX UP THIS SCRIPT!... wow this script is so inefficient

local utils = dofile(tostring("mods/" .. currentModDirectory .. "/data/" .. string.lower(songName) .."/utils.lua"))

function onCreate()
	setProperty("skipCountdown", true)		
end

function onCreatePost()
	--removeShit("image", "characters/SlideEduardo_NoBg")
	setupShit()
end

characterPositions = {}
songSec = ""

function onEvent(n, v1, v2)
    switch(n, {
        ["Snap Moving Camera To Target Post"] = function()
       
        end,

		["Change Character"] = function()
			switch(v1, {
				["dad"] = function()
					if songSec == "eduardo" then
						local ofs = 0

						if (getProperty("dad1.frameHeight") < 600) then
							ofs = 50
						end
					
						changeIcon("iconP2", getProperty("dad1.healthIcon"))
						setHealthBarColors(rgbToHex(getProperty("dad1.healthColorArray")), rgbToHex(getProperty("boyfriend.healthColorArray")));
						
						setProperty("dad1.x", getProperty("dad1.x") - 1240)
						setProperty("dad1.y", getProperty("dad1.y") - 50 - ofs)
						setObjectOrder("dad1", getObjectOrder("jon") + 1)	
					end

					switch(v2, {
						["tord-in-bot"] = function()
							if songSec == "tord" then
								setProperty("dad.x", 70) -- tord as gf
								setProperty("dad.y", -1000) -- tord as gf
							end
						end,
						
						["tord-in-bot-angry"] = function()
							if songSec == "tord" then
								setProperty("dad.x", 70) -- tord as gf
								setProperty("dad.y", -1000) -- tord as gf
							end
						end
					})
                end,

				["boyfriend"] = function()
					if songSec == "tord" then
						adjustTordCharPositions(v1)
					end

					if songSec == "eduardo" then
						setHealthBarColors(rgbToHex(getProperty("dad1.healthColorArray")), rgbToHex(getProperty("boyfriend.healthColorArray")));
					end

					switch(v2, {
						["edd-c-side"] = function()
						
						end
					})
                end,

				["dad1"] = function()
					if songSec == "eduardo" then
						local ofs = 0

						if (getProperty("dad1.frameHeight") < 600) then
							ofs = 50
						end
					
						changeIcon("iconP2", getProperty("dad1.healthIcon"))
						setHealthBarColors(rgbToHex(getProperty("dad1.healthColorArray")), rgbToHex(getProperty("boyfriend.healthColorArray")));
						
						setProperty("dad1.x", getProperty("dad1.x") - 1240)
						setProperty("dad1.y", getProperty("dad1.y") - 50 - ofs)
						setObjectOrder("dad1", getObjectOrder("jon") + 1)	

						setProperty("dad1.cameraPosition[0]", getProperty("dad1.cameraPosition[0]") - 200)

						triggerEvent("Change Moving Camera Pos", "", "")
					end

					switch(v2, {
						["eduardo-c"] = function()
						
						end
					})
                end,

				["boyfriend1"] = function()
					if songSec == "eduardo" then
						changeIcon("iconP3", getProperty("boyfriend1.healthIcon"))
						setProperty("boyfriend1.x", getProperty("boyfriend1.x") - 850)	
					end

					if songSec == "tord" then
						makeLuaCharacter("boyfriend1", v2, false, true) -- flips the character
						adjustTordCharPositions(v1)
					end

					switch(v2, {
						["edd-c-side"] = function()
						
						end
					})
                end
			})
        end,
		
		["Play Animation"] = function()
			switch(v1, {
				["well"] = function()
					doTweenAlpha("SkyTweenAlpha", "sky", getProperty("sky.alpha") - 0.1, 0.2);
					doTweenAlpha("CityTweenAlpha", "city", getProperty("city.alpha") - 0.1, 0.2);

					local newZoom = getProperty("defaultCamZoom") + 0.1
					doTweenZoom("wellZoom", "camGame", newZoom, (stepCrochet * 2) / 1000, "backout")
					setProperty("defaultCamZoom", newZoom)
                end,

				["hey"] = function()
					objectPlayAnimation("matt", "hey", true)
					setProperty("matt.x", 50); -- offset
					setProperty("matt.y", 235); -- offset

					runTimer("mattBackToIdle", (stepCrochet * 8) / 1000)
                end,
				
				["eduardo"] = function()
					doTweenAlpha("SkyTweenAlpha", "sky", getProperty("sky.alpha") - 0.1, 0.2);
					doTweenAlpha("CityTweenAlpha", "city", getProperty("city.alpha") - 0.1, 0.2);
					setProperty("defaultCamZoom", getProperty("defaultCamZoom") + 0.1)
                end,

				["boyfriend1"] = function()
					switch(v2, {
						["edd-c-side"] = function()
							setProperty("boyfriend1.x", getProperty("boyfriend1.x") - 850)
						end
					})
                end
			})
        end,

		["Object Play Animation"] = function()
			switch(v1, {
				["tordCutscene"] = function()
					setProperty("dad.alpha", 0)

					setObjectOrder("tordCutscene", getObjectOrder("dad")+1)
					setProperty("tordCutscene.alpha", 1)
			
					switch(v2, {
						["pissed"] = function()
						
						end
					})
                end
			})
        end,

        ["Blank Event"] = function()
            switch(v1, {
				["ending cutscene"] = function()
					switch(v2, {
						["tord hit"] = function()
							doTweenAlpha("hudFunne", "camHUD", 0, 1, "linear")
							setProperty("dad.alpha", 0)
							cameraShake("game", 0.003, ((stepCrochet*32)/1000))
							setProperty("tordharp.alpha", 1)
							setObjectOrder("tordharp", getObjectOrder("dad"))
							objectPlayAnimation("tordharp", "shot", true)
					
							setProperty("followCharsObj.visible", false)
							triggerEvent("Camera Follow Pos", 800, -550)
						end,

						["tord oh no"] = function()
							objectPlayAnimation("tordharp", "ohno", true)
							setProperty("tordharp.y", getProperty("tordharp.y")+5)
						end,

						["tordbot zoom out"] = function()
							setProperty("followCharsObj.visible", false)
							setProperty("camHUD.alpha", 0)
					
							setProperty("dad.visible", false); -- gf comin home
							setProperty("tordharp.visible", false); -- gf comin home
							setProperty("tordBG.alpha", 0)
							
							doTweenZoom("FunnyZoomin", "camGame", 0.7, (stepCrochet * 4) / 1000);
							setProperty("defaultCamZoom", 0.7);
							setProperty("cameraSpeed", getProperty("cameraSpeed") - 0.4);
							
							setProperty("cock.alpha", 1);
							doTweenAlpha("cockTweenalfa", "cock", 0, 0.3);
							triggerEvent("Screen Shake", ((stepCrochet*16)/1000)..", 0.005")
							objectPlayAnimation("tordbot", "blowidle", true)
							setProperty("tordbot.x", -220); -- animation offset
							setProperty("tordbot.y", -880); -- animation offset

							doTweenX("tordbotShakeX", "tordbot", -230, 0.1);

							setProperty("bottomleftpanel.alpha", 0)
							setProperty("bottomrightpanel.alpha", 0)	
					
							setProperty("boyfriend1.alpha", 0)
					
							setProperty("Stage.bfYOffset", 20)
							setProperty("Stage.dadYOffset", 20)
							changeDadAuto("eduardo-c")
							changeBFAuto("edd-c-extras")
							setProperty("boyfriend.stopIdle", true)
							characterPlayAnim("boyfriend", "shaking")
							setProperty("tom.alpha", 1)
							setProperty("ded.alpha", 1)
							setObjectOrder("ded", getObjectOrder("boyfriend")+1)
						end,

						["tordbot pre explode"] = function()
							runTimer("tordbotExploded", 0.7, 1)
							objectPlayAnimation("tordbot", "explode", true)
							setProperty("tom.x", 700); --offset
							--setProperty("tom.flipX", true)
							setProperty("cameraSpeed", 0.2);
						end,

						["tordbot explode"] = function()
							triggerEvent("Screen Shake", ((stepCrochet*8)/1000)..", 0.1")
							objectPlayAnimation("tom", "harpidle", true)
							objectPlayAnimation("matt", "lookidle", true)
							setProperty("matt.x", 100); --offset
							setProperty("matt.y", 275); --offset
						end,

						["tord falling"] = function()
							triggerEvent("Camera Follow Pos", 750, 460)
							setProperty("tord2.alpha", 1);
							doTweenY("tordFallinAgainTweenY", "tord2", 400, 2, "cubein");
						end,

						["save the children"] = function()
							setProperty("matt.visible", false); --offset
			
							setProperty("mattsave.alpha", 1); --offset
							setProperty("mattsave.x", 35); --offset
							setProperty("mattsave.y", 275); --offset
							objectPlayAnimation("mattsave", "save", true)
						end,

						["tom look"] = function()
							objectPlayAnimation("tom", "harplook", true)
							setProperty("tom.y", getProperty("tom.y")-2)
						end
					})
                end,

				["eduardo enter"] = function ()
					switch (v2, {
						["tord"] = function ()
							setProperty("dad.alpha", 0)

							setProperty("tordCutscene.alpha", 1)
							setObjectOrder("tordCutscene", getObjectOrder("dad")+1)
							playAnim("tordCutscene", "ohshutup")

							loadFrames("bottomleftpanel", "backgrounds/eddsworld/online/night/BottomLeftPanelEduardo")
							setProperty("bottomleftpanel.alpha", 1)
							addAnimationByPrefix("bottomleftpanel", "idle", "EduardoPannelNight", 24, true)
							updateHitbox("bottomleftpanel")
					
							doTweenX("boyfriend1TweenXEnter", "boyfriend1", characterPositions["boyfriend1"].x + 300, 0.2, "cubeout");
							doTweenY("boyfriend1TweenYEnter", "boyfriend1", characterPositions["boyfriend1"].y - 300, 0.2, "cubeout");
					
							doTweenX("blpTweenXEnter", "bottomleftpanel", 285, 0.2, "cubeout");
							doTweenY("blpTweenYEnter", "bottomleftpanel", -520, 0.2, "cubeout");	

							changeIcon("iconP3", getProperty("boyfriend1.healthIcon"))
						end,
					})
				end,

				["spookeez die"] = function()
					triggerEvent("Screen Shake", ((stepCrochet*4)/1000)..", 0.05", ((stepCrochet*4)/1000)..", 0.05")
					changeIcon("iconP3", "empty")

					changeIcon("iconP1", getProperty("boyfriend1.healthIcon"))
					setProperty("iconP1.flipX", false)
					setHealthBarColors(rgbToHex(getProperty("dad.healthColorArray")), rgbToHex(getProperty("boyfriend1.healthColorArray")));
					
					objectColorTransform("boyfriend", 255, 0, 0, 255)
					doTweenAlpha("ded", "boyfriend", 0, (stepCrochet*4)/1000)

					setPropertyFromClass("flixel.FlxG", "camera.zoom", 1.3)
					setProperty("defaultCamZoom", 1.3)
					setProperty("cameraSpeed", 0.5)
					setProperty("tordBG.alpha", 1);
					setProperty("fakeRocket.alpha", 0)

					local xx = 800;
					local yy = -550;

					instantSnapCam(xx, yy)
					triggerEvent("Change Moving Camera Pos", "800 -550", "800 -550")
				end,

				["fake rocket"] = function()
					setProperty("fakeRocket.alpha", 1)
					setProperty("fakeRocket.y", 1000)
					setProperty("fakeRocket.x", getPropertyFromGroup("strumLineNotes", 5, "x"))
					doTweenY("fakeRocket", "fakeRocket", -1000, (stepCrochet*2)/1000, "sineinout")
                end,

				["add tordbot script"] = function()
					addLuaScript("characters/tord-in-bot")
                end,

				["tord cutscene"] = function()
					switch(v2, {
						["start"] = function()
							setProperty("boyfriend1.alpha", 0)
							doTweenAlpha("hudFunne", "camHUD", 0, 1, "linear")
							setProperty("followCharsObj.visible", false)
							setProperty("cameraSpeed", 0.5)
							doTweenY("tordbotTweenY", "tordbot", -615, (stepCrochet*64)/1000);
							movinTordbot = true

							setProperty("vocals.volume", 1)
							cameraShake("game", 0.004, (stepCrochet*64)/1000)

							objectPlayAnimation("matt", "reactionTord", true);
							setProperty("matt.x", -30)
							setProperty("matt.y",255)
							setProperty("boyfriend.alpha", 0)
							setProperty("spookyshaking.alpha", 1)
							objectPlayAnimation("spookyshaking", "shaking", true)
						end,

						["tom run in"] = function()
							setProperty("tom.alpha", 1);
							--playActorAnimation("boyfriend", "turntotord", true)
							objectPlayAnimation("tom", "walk", true);
						end,

						["tordbot zoom in"] = function()
							triggerEvent("Camera Follow Pos", getActorXMidpoint("tordbot", true) + 50, getActorYMidpoint("tordbot", true) - 300)
							doTweenZoom("FunnyZoomin", "camGame", 3, 0.7, "cubeinout");
							setProperty("defaultCamZoom", 3);
						end,

						["inside tordbot"] = function()
							movinTordbot = false
			
							--doTweenAlpha("hudFunne", "camHUD", 1, 1, "linear")
							cancelTween("FunnyZoomin")
							setProperty("iconP2.alpha", 1)
						
							setProperty("cock.alpha", 1);
							doTweenAlpha("cockTweenalfa", "cock", 0, 0.7);
							
							setPropertyFromClass("flixel.FlxG", "camera.zoom", 1.5)
							setProperty("defaultCamZoom", 1.3)
					
							setProperty("tordBG.alpha", 1);
					
							local xx = 800;
							local yy = -550;
					
							snapCam(xx, yy)
							triggerEvent("Camera Follow Pos", xx, yy)
							setProperty("followCharsObj.visible", false)
							triggerEvent("Change Moving Camera Pos", "800 -550", "800 -550")
						end
					})
					
                end,
				
				["eduardo punch"] = function()
					triggerEvent("Change Character", "dad1", "eduardo-c")
					setObjectPosition("eduardopunch", getProperty("dad1.x") - 10, getProperty("dad1.y") + 10)
					setProperty("eduardopunch.alpha", 1)
					objectPlayAnimation("eduardopunch", "punch", true)
					setObjectOrder("eduardopunch", getObjectOrder("dad1") + 1)
					
					setProperty("dad1.alpha", 0)
					objectPlayAnimation("jon", "punched2", true)
                end,

				["eduardo cutscene"] = function()
					doTweenAlpha("hudFunne", "camHUD", 0, (stepCrochet * 4) / 1000, "cubeout")
					objectPlayAnimation("matt", "reaction", true);
					setProperty("matt.x", -15);
                end,

				["matt in place"] = function()
					cancelTween("mattTweenX")
					setProperty("matt.alpha", 1);

					objectPlayAnimation("matt", "idle", true)
					setProperty("matt.x", -80);	
                end,


				["matt walk"] = function()
					objectPlayAnimation("doorOpen", "open", true)
					setProperty("doorOpen.alpha", 1);
					runTimer("doorGoesInvis", 1, 1)
					setProperty("matt.alpha", 1);
					doTweenX("mattTweenX", "matt", 10, (stepCrochet * 32) / 1000);
                end,

				["back out zoom"] = function()
					local daZoom = tonumber(v2)

					doTweenZoom("camGame", "camGame", daZoom, (stepCrochet*4)/1000, "backout")
					setProperty("defaultCamZoom", daZoom)
                end,
				
				["remove intro"] = function()
					cameraFlash("camHUD", "0xFFFFFFFF", 0.5)
					setProperty("introscreen.alpha", 0)
				end,

				["set song section"] = function()
					songSec = v2
					switch(v2, {
						["tord"] = function()
							setProperty("Stage.dadYOffset", -500)
							setProperty("Stage.bfYOffset", -500)
							setProperty("bottomleftpanel.alpha", 1)
							setProperty("bottomrightpanel.alpha", 1)
						end
					})
				end,

				["start song section"] = function()
					switch(v2, {
						["eduardo"] = function()
							setProperty("dad.alpha", 0)
							setProperty("boyfriend1.alpha", 1)
			
							doTweenAlpha("SkyTweenAlpha", "sky", 1, 0.2);
							doTweenAlpha("CityTweenAlpha", "city", 1, 0.2);
							
							updateIconP3()
							setProperty("iconP3.alpha", 1)
							changeIcon("iconP2", getProperty("dad1.healthIcon"))
							setHealthBarColors(rgbToHex(getProperty("dad1.healthColorArray")), rgbToHex(getProperty("boyfriend.healthColorArray")));

							cancelTweensOf("camHUD")
							setProperty("camHUD.alpha", 1)

							cameraShake("hud", 0.05, (stepCrochet*4)/1000)
							cameraShake("game", 0.002, (stepCrochet*4)/1000)
							setProperty("followCharsObj.visible", true)
			
							cancelTween("mattBackToIdle")
							objectPlayAnimation("matt", "idol", true);
							setProperty("matt.x", -80);	
			
							triggerEvent("Change Moving Camera Focus", "dad1", "boyfriend1")
							triggerEvent("Change Moving Camera Pos", "", "")
							eduardoModchart = true
						end,

						["tord"] = function()
							cancelTweensOf("camHUD")

							removeLuaScript("characters/tord-in-bot")
							setProperty("camHUD.alpha", 1)
							cameraShake("hud", 0.05, (stepCrochet*4)/1000)
							cameraShake("game", 0.002, (stepCrochet*4)/1000)
					
							setProperty("cameraSpeed", 0.5)
							setProperty("followCharsObj.visible", true)
							setProperty("spookyshaking.alpha", 0)

							for i = 0,3 do
								setPropertyFromGroup("strumLineNotes", i, "x", ogStrumXPos[i+1] + 320)
								setPropertyFromGroup("strumLineNotes", i + 4, "x", ogStrumXPos[i + 1] - 640)
							end
						end
					})
				end,

				["stop song section"] = function()
					switch(v2, {
						["eduardo"] = function()
							eduardoModchart = false
							doTweenX("camHUDX", "camHUD", 0, (stepCrochet * 4) / 1000, "backout")
							doTweenY("camHUDY", "camHUD", 0, (stepCrochet * 4) / 1000, "backout")
						end
					})
				end,

				["cancel tweens of"] = function()
                    runHaxeCode([[ 
                        var obj = LuaUtils.getObjectDirectly("]] .. v2 .. [[");
                        if (obj != null) {
                            FlxTween.cancelTweensOf(obj);
                        }
                    ]])
                end,
				
				["new cool zoom"] = function()
                    local zoomDetails = {}

                    if v2 ~= nil then
                        for val in string.gmatch(v2, "[^%s]+") do
                            table.insert(zoomDetails, val)
                        end
                    end

                    if #zoomDetails == 3 then
                        local zoomEase = (zoomDetails[1] == "out") and "cubein" or "cubeout"
                        triggerEvent("Change Set Cam Zoom Ease", zoomEase)
                        triggerEvent("Set Cam Zoom", zoomDetails[2], zoomDetails[3])

                        if zoomDetails[1] == "in" then
                            triggerEvent("Change Moving Camera Pos", "--50 --0", "++50 ++0")
                        end
                    end
                end
            })
        end,

        ["Change Stage"] = function()
        end
    })


end

function onStepHit()
	if getProperty("Stage.curStage") == "eddhouse-c-halloween" then
		if curStep == 1872 or curStep == 1872 + 256 or curStep == 2352 or curStep == 2480 or curStep == 2736 then
			for i = 0,3 do
				noteTweenX(i.."Twen", i, ogStrumXPos[i+5], 1, "backout")
				noteTweenX((i+4).."Twen", i+4, ogStrumXPos[i+1], 1, "backout")
				noteTweenAlpha((i+4).."TwenAlpha", i+4, 1, 1, "backout")
			end
		end

		if curStep == 2000 or curStep == 2000 + 256 or curStep == 2416 or curStep == 2640 or curStep == 2900 then
			for i = 0,3 do
				noteTweenX(i.."Twen", i, ogStrumXPos[i+1], 1, "backout")
				noteTweenX((i+4).."Twen", i+4, ogStrumXPos[i+5], 1, "backout")
				noteTweenAlpha((i+4).."TwenAlpha", i+4, 1, 1, "backout")
			end
		end
	end
end

function onExitSong()
    if isFlipped == true then
        setPropertyFromClass("flixel.FlxG", "save.data.downscroll", not getPropertyFromClass("flixel.FlxG", "save.data.downscroll"))
    end
end

function onGameOverStart()
    if isFlipped == true then
        setPropertyFromClass("flixel.FlxG", "save.data.downscroll", not getPropertyFromClass("flixel.FlxG", "save.data.downscroll"))
    end
end

isDownscroll = false
isFlipped = false

hudStuff = {"iconP1", "iconP2", "healthBarBG", "scoreTxt", "healthBar", "timeBar", "timeTxt", "timeBarBG"}
daUpscrollHudYs = {577, 577, 648, 698, 652, 31.25, 19, 27.25}
daDownscrollHudYs = {-21, -21, 50, 100, 54, 688.25, 676, 674.25}

function flipDaScroll()
    isFlipped = not isFlipped
    
    isDownscroll = getPropertyFromClass("flixel.FlxG", "save.data.downscroll")

    if isDownscroll then -- make it upscroll
        setPropertyFromClass("flixel.FlxG", "save.data.downscroll", false)
		local daStrumY = 50
		for i = 0,7 do
			noteTweenY(i, i, daStrumY, 0.2, "backout")
		end
      
        for i = 1,#hudStuff do 
            setProperty(hudStuff[i]..".y", daUpscrollHudYs[i])
        end 

    else
        setPropertyFromClass("flixel.FlxG", "save.data.downscroll", true)
        local daStrumY = getPropertyFromClass("flixel.FlxG", "height") - 165

		for i = 0,7 do
			noteTweenY(i, i, daStrumY, 0.2, "backout")
		--	daStrumY = getPropertyFromClass("flixel.FlxG", "height") - 165
		end

        for i = 1,#hudStuff do 
            setProperty(hudStuff[i]..".y", daDownscrollHudYs[i])
        end       
    end
end

function onBeatHit()
    if curBeat % getProperty("gfSpeed") == 0 then
        local mattAnimation = getProperty("matt.animation.name")
        if mattAnimation == "idle" or mattAnimation == "idol" then
            objectPlayAnimation("matt", mattAnimation, true)
        end

        for _, char in ipairs({"jon", "mark"}) do
            objectPlayAnimation(char, "idle", true)
        end

        for _, char in ipairs({
            {name = "dad1", anims = {"idle"}},
            {name = "dad", anims = {"idle"}},
            {name = "boyfriend1", anims = {"idle", "idle-alt"}},
            {name = "boyfriend", anims = {"idle", "idle-alt"}}
        }) do
            for _, anim in ipairs(char.anims) do
                if getProperty(char.name .. ".animation.curAnim.name") == anim then
                    characterPlayAnim(char.name, anim, true)
                    break
                end
            end
        end
    end
end


function onUpdate(elapsed)
    local currentBeat = (songPos / 1000) * (bpm / 60)

    if eduardoModchart then
        setProperty("camHUD.x", 50 * math.sin(currentBeat / 2 + 0.32))
        setProperty("camHUD.y", 20 * math.cos((currentBeat / 2 + 0.25) * math.pi))
    end

    if movinTordbot then
        triggerEvent("Camera Follow Pos", getActorXMidpoint("tordbot", true) + 50, getActorYMidpoint("tordbot", true) - 200)
    end

    if getProperty("iconP3.alpha") > 0 then
		updateIconP3();
    end

	if getProperty("dad.curCharacter") == "tord-in-bot-angry" then
		local tordCutsceneAlpha = getProperty("tordCutscene.alpha")
	
		if getProperty("dad.animation.curAnim.name") == "idle" and tordCutsceneAlpha ~= 1 and curStep < 2848 then
			setProperty("dad.alpha", 0)
			setProperty("tordCutscene.alpha", 1)
			playAnim("tordCutscene", "pissed", true)
		end
	
		if tordCutsceneAlpha == 1 then
			local tordCutsceneY = getProperty("tordCutscene.y")
			local pissedEyesY = getProperty("tordPissedEyes.y")
		
			local tordEyesYOffset = {211, 209, 207}
			local animFrames = {2, 4, 6}  -- Starting frames for each Y offset
		
			local currentFrame = getProperty("tordCutscene.animation.curAnim.curFrame")
		
			for i, startFrame in ipairs(animFrames) do
				if currentFrame >= startFrame and currentFrame < startFrame + 2 then  -- Adjust the range as needed
					if pissedEyesY ~= tordCutsceneY + tordEyesYOffset[i] then
						setProperty("tordPissedEyes.alpha", 1)
						setProperty("tordPissedEyes.y", tordCutsceneY + tordEyesYOffset[i])
					end
					break
				end
			end
		end
	
	end
end

function opponentNoteHit(i, note, noteType, isSustain, dType)
	if getPropertyFromGroup("notes", i, "noAnimation")  or ((getProperty("dad.curCharacter") == "tord-in-bot" or getProperty("dad.curCharacter") == "tord-in-bot-angry") and getProperty("dad.animation.curAnim.name") == "singDOWN-alt") then
		return
	end

	if getProperty("dad.curCharacter") == "tord-in-bot-angry" and getProperty("tordCutscene.alpha") == 1 then
		setProperty("tordCutscene.alpha", 0)
		setProperty("tordPissedEyes.alpha", 0)
		setProperty("dad.alpha", 1)
	end
end

-- FIX 2 (parte de Tord): el turno de cada personaje jugable dura mientras le queden
-- notas proximas en la cancion, no solo mientras aciertes. Fallar no lo termina.
-- Cuando el turno de verdad termina, las flechas hacen lo del autor (se van al centro);
-- cuando entra el otro personaje, se cambian a su lado.
local function charIsOut(char)
    local p = characterPositions[char]
    return p ~= nil and getProperty(char .. ".x") ~= p.x
end

function turnStillGoing(dt)
    local now = (getSongPosition ~= nil and getSongPosition()) or songPos or 0
    local look = 600
    if crochet ~= nil and crochet > 0 then look = math.max(600, crochet * 4) end
    local nextSame, nextOther = math.huge, math.huge
    local n = getProperty("notes.length") or 0
    for i = 0, n - 1 do
        if getPropertyFromGroup("notes", i, "mustPress") and not getPropertyFromGroup("notes", i, "wasGoodHit") then
            local st = getPropertyFromGroup("notes", i, "strumTime")
            if st ~= nil and st >= now - 200 then
                local d = getPropertyFromGroup("notes", i, "dType") or 0
                if d == dt then
                    if st < nextSame then nextSame = st end
                else
                    if st < nextOther then nextOther = st end
                end
            end
        end
    end
    return nextSame < nextOther and (nextSame - now) <= look
end

local function keepTordPanel(char)
    if songSec ~= "tord" or getProperty("Stage.curStage") ~= "eddhouse-c-halloween" then return end
    if charIsOut(char) then
        runTimer(char .. "TweenX", 0.2)
    end
end

function noteMiss(i, direction, noteType, isSustain, dType)
    if dType == 1 then
        keepTordPanel("boyfriend1")
    else
        keepTordPanel("boyfriend")
    end
end

function goodNoteHit(i, note, noteType, isSustain, dType)
	if getPropertyFromGroup("notes", i, "noAnimation") then
		return
	end
	
    local char = (dType == 0) and "boyfriend" or "boyfriend1"
    local entering = (dType == 0) and bfEntering or bf1Entering
    local enterTweenActive = (dType == 0) and bfEnterTweenActive or bf1EnterTweenActive
    local offsetX = (dType == 0) and -300 or 300
    local panelX = (dType == 0) and 1025 or 285
    local panelY = (dType == 0) and -570 or -520

    if songSec == "tord" and getProperty("Stage.curStage") == "eddhouse-c-halloween" then
        runTimer(char .. "TweenX", 0.2)

        local tweens = {char .. "TweenX", char .. "TweenY", (dType == 0) and "brpTweenX" or "blpTweenX", (dType == 0) and "brpTweenY" or "blpTweenY"}

        for i = 1, #tweens do
            cancelTween(tweens[i] .. "Leave")
        end

        if getProperty(char .. ".x") == characterPositions[char].x then
            doTweenX(char .. "TweenXEnter", char, characterPositions[char].x + offsetX, 0.2, "cubeout")
            doTweenY(char .. "TweenYEnter", char, characterPositions[char].y - 300, 0.2, "cubeout")

            doTweenX((dType == 0) and "brpTweenXEnter" or "blpTweenXEnter", (dType == 0) and "bottomrightpanel" or "bottomleftpanel", panelX, 0.2, "cubeout")
            doTweenY((dType == 0) and "brpTweenYEnter" or "blpTweenYEnter", (dType == 0) and "bottomrightpanel" or "bottomleftpanel", panelY, 0.2, "cubeout")
            entering = true
            enterTweenActive = true
        elseif entering == false then
            if getPropertyFromGroup("strumLineNotes", 0, "x") ~= ogStrumXPos[(dType == 0) and 1 or 5] then
                for i = 0, 3 do
                    noteTweenX(i .. "Twen", i, ogStrumXPos[i + ((dType == 0) and 1 or 5)], 1, "backout")
                    noteTweenX((i + 4) .. "Twen", i + 4, ogStrumXPos[i + ((dType == 0) and 5 or 1)], 1, "backout")
                end
            end

            doTweenX(char .. "TweenX", char, characterPositions[char].x + offsetX, 0.1, "cubeout")
            doTweenY(char .. "TweenY", char, characterPositions[char].y - 300, 0.1, "cubeout")
            doTweenX((dType == 0) and "brpTweenX" or "blpTweenX", (dType == 0) and "bottomrightpanel" or "bottomleftpanel", panelX, 0.1, "cubeout")
            doTweenY((dType == 0) and "brpTweenY" or "blpTweenY", (dType == 0) and "bottomrightpanel" or "bottomleftpanel", panelY, 0.1, "cubeout")
        end

        if getProperty("dad.curCharacter") == "tord-in-bot-angry" and getProperty("tordPissedEyes.animation.curAnim.name") ~= ((dType == 0) and "bottomright" or "bottomleft") then
            playAnim("tordPissedEyes", (dType == 0) and "bottomright" or "bottomleft")
        end
    end
end

function checkAnimFrame(obj, anim, frame, frameLim)
	if getProperty(obj..".animation.curAnim.name") == anim and getProperty(obj..".animation.curAnim.curFrame") >= frame and getProperty(obj..".animation.curAnim.curFrame") < frameLim then
		return true
	else
		return false
	end
end

function onTimerCompleted(t)
	if (t == "boyfriendTweenX" or t == "boyfriend1TweenX") and songSec == "tord" then
		if turnStillGoing((t == "boyfriend1TweenX") and 1 or 0) then
			runTimer(t, 0.2)
			return
		end
	end

	switch(t, {
		["doorGoesInvis"] = function()
			setProperty("doorOpen.alpha", 0);
		end,

		["mattBackToIdle"] = function()
			setProperty("matt.x", -80); -- offset
			setProperty("matt.y", 245); -- offset
			objectPlayAnimation("matt", "idle", true)
		end,

		["tordbotExploded"] = function()
			setProperty("tordbot.alpha", 0); --optimization
		end
	})
	-- fuck part 1

	if string.match(t, "TweenX") and not string.match(t, "Enter") then
		runTimer("slide"..t:sub(0,#t-6), 0.2, 1)
	end

	if t == "slideboyfriend1" then
		if songSec == "tord" then
			if not charIsOut("boyfriend") then -- FIX 3
				for i = 0,3 do
					noteTweenX(i.."Twen", i, ogStrumXPos[i+1] + 320, (stepCrochet*8)/1000, "backout")
					noteTweenX((i+4).."Twen", i+4, ogStrumXPos[i + (i < 2 and 1 or 5)], (stepCrochet*8)/1000, "backout")
					noteTweenAlpha((i+4).."TwenAlpha", i+4, 0.6, (stepCrochet*8)/1000, "backout")
				end
			end

			doTweenX("boyfriend1TweenXLeave", "boyfriend1", characterPositions["boyfriend1"].x, 1, "cubeIn");
			doTweenY("boyfriend1TweenYLeave", "boyfriend1", characterPositions["boyfriend1"].y, 1, "cubeIn");

			doTweenX("blpTweenXLeave", "bottomleftpanel", -15, 1, "cubeIn");
			doTweenY("blpTweenYLeave", "bottomleftpanel", -220, 1, "cubeIn");
			bf1Entering = false
		end
	end

	if t == "slideboyfriend" then
		if songSec == "tord" then
			if not charIsOut("boyfriend1") then -- FIX 3
				for i = 0,3 do
					noteTweenX(i.."Twen", i, ogStrumXPos[i+1] + 320, (stepCrochet*8)/1000, "backout")
					noteTweenX((i+4).."Twen", i+4, ogStrumXPos[i + (i < 2 and 1 or 5)], (stepCrochet*8)/1000, "backout")
					noteTweenAlpha((i+4).."TwenAlpha", i+4, 0.6, (stepCrochet*8)/1000, "backout")
				end
			end

			doTweenX("boyfriendTweenXLeave", "boyfriend", characterPositions["boyfriend"].x, 1, "cubeIn");
			doTweenY("boyfriendTweenYLeave", "boyfriend", characterPositions["boyfriend"].y, 1, "cubeIn");

			doTweenX("brpTweenXLeave", "bottomrightpanel", 1325, 1, "cubein");
			doTweenY("brpTweenYLeave", "bottomrightpanel", -270, 1, "cubein");
			bfEntering = false
		end	
	end
end

function onTweenCompleted(t)
	switch(t, {
		["mattTweenX"] = function()
			objectPlayAnimation("matt", "idle", true)
			setProperty("matt.x", -80); -- offset
		end,

		["tordbotTweenY"] = function()
			movinTordbot = false
		end,

		["tordbotShakeX"] = function()
			if curStep < 3024 then
				doTweenX("tordbotShakinX", "tordbot", -205, 0.05);
			end
		end,

		["tordbotShakinX"] = function()
			if curStep < 3024 then
				doTweenX("tordbotShakeX", "tordbot", -215, 0.05);
			end
		end,
	})

	-- -- fuck part 2
	-- if t == "dadTweenXEnter" then
	-- 	dadEnterTweenActive = false
	-- end

	-- if t == "dad1TweenXEnter" then
	-- 	dad1EnterTweenActive = false
	-- end

	-- if t == "bfTweenXEnter" then
	-- 	bfEnterTweenActive = false
	-- end

	-- if t == "bf1TweenXEnter" then
	-- 	bf1EnterTweenActive = false
	-- end
end

sDir = {"singLEFT", "singDOWN", "singUP", "singRIGHT"}



-- tweening let"s GO!!!!
dadEntering = false
dadEnterTweenActive = false

bfEntering = false
bfEnterTweenActive = false

dad1Entering = false
dad1EnterTweenActive = false

bf1Entering = false
bf1EnterTweenActive = false


function generateIndicesString(min, max)
	local string = min
	local limit = max-min

	for i = 1, limit do
		string = string..","..(min+i)
	end

	return string
end

movinTordbot = false
eduardoModchart = false

ogStrumXPos = {}
ogStrumYPos = {}
healthBarPos = {}

-- FIX 1: en el Engine Reworked las flechas todavia no existen en onStartCountdown.
-- Se guardan sus posiciones cuando ya existen (con valores por defecto si no).
local function captureStrumPositions()
    if #ogStrumXPos >= 8 then return end
    local tmpX, tmpY = {}, {}
    for i = 0,7 do
        local x = getPropertyFromGroup("strumLineNotes", i, "x")
        local y = getPropertyFromGroup("strumLineNotes", i, "y")
        if x == nil or y == nil then return end
        tmpX[i+1] = x
        tmpY[i+1] = y
    end
    ogStrumXPos = tmpX
    ogStrumYPos = tmpY
end

local function fallbackStrumPositions()
    if #ogStrumXPos >= 8 then return end
    for i = 0,7 do
        ogStrumXPos[i+1] = (i < 4) and (92 + 112*i) or (732 + 112*(i-4))
        ogStrumYPos[i+1] = downscroll and 570 or 50
    end
end

function onStartCountdown()
    captureStrumPositions()
end

function onCountdownStarted()
    captureStrumPositions()
end

function onSongStart()
    captureStrumPositions()
    fallbackStrumPositions()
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

function adjustTordCharPositions(char)
    local curCharacter = getProperty(char..".curCharacter")
    local position = {x = 0, y = 0}

    setProperty(char..".origin.x", getProperty(char..".width") / 2)
    setProperty(char..".origin.y", getProperty(char..".height"))

    if curCharacter == "spooky-perspective-flipped" then
        characterZoom(char, 0.5)
    else
        characterZoom(char, 0.7)
    end

    updateHitbox(char)
    setProperty(char..".offset.x", -0.5 * (getProperty(char..".width") - getProperty(char..".frameWidth")))
    setProperty(char..".offset.y", -0.5 * (getProperty(char..".height") - getProperty(char..".frameHeight")))

    if char == "boyfriend1" then
        position.x = 5 - 100 + (getProperty("bottomleftpanel.width") / 2) - (getProperty(char..".width") / 2)
    else
        position.x = 1275 + ((getProperty("bottomrightpanel.width") - 108 * 0.7) / 2) - (getProperty(char..".width") / 2)
    end

    if (getProperty(char..".frameHeight") < 750) and not string.match(curCharacter, "slide") then
        position.y = getProperty(char..".y") - (750 - getProperty(char..".frameHeight"))
    else
        position.y = getProperty(char..".y")
    end

    if string.match(curCharacter, "slide") then
        position.y = position.y + 20
    end

    if char == "boyfriend" and curCharacter == "spooky-perspective-flipped" then
        position.x = position.x - 50
        position.y = position.y - 100
    end

    setProperty(char..".x", position.x)
    setProperty(char..".y", position.y)

    characterPositions[char] = position

    setObjectOrder(char, getObjectOrder(char == "boyfriend1" and "bottomleftpanel" or "bottomrightpanel") + 1)
end

function addTheDamnSprites()
	makeHealthIcon("iconP3", "edd-c", true)
	setProperty("iconP3.alpha", 0)

	makeAnimatedLuaSprite("mattsave", "backgrounds/eddsworld/online/MattSaveTheChildren", 560, 245); -- matt !!
	addAnimationByPrefix("mattsave", "save", "MattSaveTheChildren", 24, false)
	setProperty("mattsave.antialiasing", true)
	setScrollFactor("mattsave", 1, 1);
	setProperty("mattsave.alpha", 0);
	scaleObject("mattsave", 1.5, 1.5);
	addLuaSprite("mattsave", false)
	setObjectOrder("mattsave", getObjectOrder("matt") + 1)

	makeAnimatedLuaSprite("tordCutscene", "backgrounds/eddsworld/online/TordCutsceneHalloween", 230, -890); -- this red mf

	local tordAnimNames = {"idle", "wait", "ohno", "ohshutup", "pissed", "press"}
	local tordAnimPrefixes = {"TordIdleAngry", "TordWait", "TordOhNo2", "TordOhShutUp", "TordPissed", "TordButtonPressAngry"}
	local tordAnimOffsets = {{x = 0, y = 0}, {x = 1, y = 6}, {x = 1, y = 5}, {x = 7, y = 59}, {x = 1, y = 6}, {x = -1, y = 20}}

	for i = 1,#tordAnimNames do
		addAnimationByPrefix("tordCutscene", tordAnimNames[i], tordAnimPrefixes[i], 24, false)
		addOffset("tordCutscene", tordAnimNames[i], tordAnimOffsets[i].x, tordAnimOffsets[i].y)
	end
	setProperty("tordCutscene.antialiasing", true)
    addLuaSprite("tordCutscene", true)
    setProperty("tordCutscene.alpha", 0)

	makeAnimatedLuaSprite("tordPissedEyes", "backgrounds/eddsworld/online/TordPissedEyes", 690, -682)
	local eyeAnimNames = {"left", "up", "right", "bottomright", "down", "bottomleft"}
	
	for i = 1,#eyeAnimNames do
		addAnimationByIndices("tordPissedEyes", eyeAnimNames[i], "TordPissedEyes", ""..i-1, 24, false)
	end

	scaleObject("tordPissedEyes", 0.8, 0.8)
	setProperty("tordPissedEyes.antialiasing", true)
    addLuaSprite("tordPissedEyes", true)
    setProperty("tordPissedEyes.alpha", 0)
	playAnim("tordPissedEyes", "bottomright")

	makeAnimatedLuaSprite("tordharp", "backgrounds/eddsworld/online/TordHarpoonEnding", 260, -900); -- this red mf
	addAnimationByPrefix("tordharp", "shot", "TordHarpoonShot", 24, false)
	addAnimationByPrefix("tordharp", "ohno", "TordOhNo", 24, false)
	scaleObject("tordharp", 0.8, 0.8)
	setProperty("tordharp.antialiasing", true)
    addLuaSprite("tordharp", true)
    setProperty("tordharp.alpha", 0)

	makeAnimatedLuaSprite("bottomleftpanel", "backgrounds/eddsworld/online/night/BottomLeftPanel")
	addAnimationByPrefix("bottomleftpanel", "idle", "EddPannelNight", 24, true)
	scaleObject("bottomleftpanel", 0.7, 0.7)
	setProperty("bottomleftpanel.alpha", 0)
	setProperty("bottomleftpanel.x", -15)
	setProperty("bottomleftpanel.y", -220)
	addLuaSprite("bottomleftpanel", true)

	makeAnimatedLuaSprite("bottomrightpanel", "backgrounds/eddsworld/online/night/BottomRightPanel")
	addAnimationByPrefix("bottomrightpanel", "idle", "BFPannelNight", 24,true)
	scaleObject("bottomrightpanel", 0.7, 0.7)
	setProperty("bottomrightpanel.alpha", 0)
	setProperty("bottomrightpanel.x", 1325)
	setProperty("bottomrightpanel.y", -270)
	addLuaSprite("bottomrightpanel", true)
	setObjectOrder("bottomrightpanel", getObjectOrder("dad")+1)

	makeAnimatedLuaSprite("eduardopunch", "backgrounds/eddsworld/online/EduardoPunch", getProperty("dad1.x") + 10, getProperty("dad1.y") - 10);
	addAnimationByPrefix("eduardopunch", "punch", "EduardoPunch", 24, false)
	addAnimationByIndices("eduardopunch", "shutup", "EduardoPunch", generateIndicesString(78, 96), 24)
	setProperty("eduardopunch.antialiasing", true)
	setProperty("eduardopunch.alpha", 0)
	setScrollFactor("eduardopunch", 1, 1);
	addLuaSprite("eduardopunch", false)
	setObjectOrder("eduardopunch", getObjectOrder("dad1") + 1)

	makeLuaSprite("blackscreen","", -1000, -1000)
	makeGraphic("blackscreen", 10, 10, "0xFF000000")
	scaleObject("blackscreen", 300, 300)
	addLuaSprite("blackscreen", true)
	setProperty("blackscreen.alpha", 0)
	setScrollFactor("blackscreen",0,0)

	makeLuaSprite("introscreen","", -1000, -1000)
	makeGraphic("introscreen", 10, 10, "0xFF0D030D")
	scaleObject("introscreen", 300, 300)
	addLuaSprite("introscreen", true)
	setObjectCamera("introscreen",  "hud")
	--setProperty("introscreen.alpha", 0)
	setScrollFactor("introscreen",0,0)

	makeAnimatedLuaSprite("intro", "backgrounds/eddsworld/EddsworldIntroHalloween", 570, -800)
	addAnimationByPrefix("intro", "EddsworldIntroHalloween", "EddsworldIntroHalloween", 24, false)
	setProperty("intro.antialiasing", true)
	screenCenter("intro")
	setObjectCamera("intro",  "hud")
	addLuaSprite("intro", true)

	makeAnimatedLuaSprite("fakeRocket", "notes/Rocket Note", 0, 0) -- lmao
	addAnimationByPrefix("fakeRocket", "rocket", "purple", 24, true)
	scaleObject("fakeRocket", 0.7, 0.7)
	setProperty("fakeRocket.alpha", 0)
	setObjectCamera("fakeRocket", "hud")
	addLuaSprite("fakeRocket", true)
	
	makeLuaSprite("ded", "backgrounds/misc/dedspookeez", 820, 650)
	setProperty("ded.alpha", 0)
	addLuaSprite("ded", true)

	makeAnimatedLuaSprite("spookyshaking", "backgrounds/eddsworld/online/spooky_shaking", getProperty("boyfriend.x")-100, getProperty("boyfriend.y"))
	setProperty("spookyshaking.flipX", true)
	setProperty("spookyshaking.antialiasing", true)
	setProperty("spookyshaking.alpha", 0)
	addAnimationByPrefix("spookyshaking", "shaking", "spooky shaking", 24, false)
	addLuaSprite("spookyshaking", true)
end

function instantSnapCam(xval,yval)
	snapCam(xval, yval)
	triggerEvent("Camera Follow Pos", xval, yval)
end

function getProperties(par, props)
	local t = {}
	for i, v in pairs(props) do
		local ind = type(i) == "string" and i or v
		t[ind] = getProperty(par .. "." .. v)
	end
	return t
end

-- Thanks Ryiuu!
_G.switch = function(param, case_table)
    local case = case_table[param]
    if case then
        return case()
    end
    local def = case_table["default"]
    return def and def() or nil
end

function setupShit()
	addTheDamnSprites()
	addLibraries()

	addLuaScript("custom_events/Set Cam Zoom")
	triggerEvent("Change Rocket Volume", 0.1)

	setProperty("gfSpeed", 2)
end

function addLibraries()
	addHaxeLibrary("ModchartState", "luafiles")
    addHaxeLibrary("LuaUtils", "luafiles")
	addHaxeLibrary("TweenFunctions", "luafiles")
	addHaxeLibrary("Std")
	addHaxeLibrary("FlxRect", "flixel.math")
	addHaxeLibrary("FlxObject", "flixel")
    addHaxeLibrary("Main", "")
	addHaxeLibrary("CoolUtil", "backend")
	addHaxeLibrary("ChartingState", "states.editors")
end

function setObjectPosition(tag, x, y)
	setProperty(tag..".x", x)
	setProperty(tag..".y", y)
end

function updateIconP3()
	local iconP1X, iconP1Y = getProperty("iconP1.x"), getProperty("iconP1.y")
	local iconP1ScaleX, iconP1ScaleY = getProperty("iconP1.scale.x"), getProperty("iconP1.scale.y")
	local iconP1Frame = getProperty("iconP1.animation.curAnim.curFrame")
	
	setProperty("iconP3.x", iconP1X + 50)
	setProperty("iconP3.y", iconP1Y - 50)
	setProperty("iconP3.scale.x", iconP1ScaleX - 0.3)
	setProperty("iconP3.scale.y", iconP1ScaleY - 0.3)
	setProperty("iconP3.animation.curAnim.curFrame", iconP1Frame)
end

-- function changeBF1Eduardo(char)
-- 	changeLuaCharacter("boyfriend1", char)
-- 	setProperty("boyfriend1.x", getProperty("boyfriend1.x") - 850)

-- 	changeIcon("iconP3", getProperty("boyfriend1.healthIcon"))
-- end

-- function changeDad1Eduardo(char)
-- 	changeLuaCharacter("dad1", char)

-- 	local ofs = 0
-- 	if (getProperty("dad1.frameHeight") < 750) then
-- 		ofs = 50
-- 	end

-- 	changeDadIcon(getProperty("dad1.healthIcon"))
-- 	setHealthBarColors(getProperty("dad1.iconColor"):sub(3), getProperty("boyfriend.iconColor"):sub(3));
	
-- 	setProperty("dad1.x", getProperty("dad1.x") - 1240)
-- 	setProperty("dad1.y", getProperty("dad1.y") - 50 - ofs)
-- 	setObjectOrder("dad1", getObjectOrder("jon") + 1)
-- end

-- function changeBF1Tord(char)
-- 	if getProperty("Stage.dadYOffset") ~= -500 then
-- 		setProperty("Stage.dadYOffset", -500)
-- 		setProperty("bottomleftpanel.alpha", 1)
-- 	end

-- 	makeLuaCharacter("boyfriend1", char, false, true)
-- 	setProperty("boyfriend1.origin.x", getProperty("boyfriend1.width")/2)
-- 	setProperty("boyfriend1.origin.y", getProperty("boyfriend1.height"))

-- 	if char == "spooky-perspective-flipped" then
-- 		characterZoom("boyfriend1", 0.5)
-- 	else
-- 		characterZoom("boyfriend1", 0.7)
-- 	end

-- 	updateHitbox("boyfriend1")
-- 	setProperty("boyfriend1.offset.x", -0.5 * (getProperty("boyfriend1.width") - getProperty("boyfriend1.frameWidth")))
-- 	setProperty("boyfriend1.offset.y", -0.5 * (getProperty("boyfriend1.height") - getProperty("boyfriend1.frameHeight")))
	
-- 	changeAddedIcon("iconP3", getProperty("boyfriend1.healthIcon"))

-- 	setProperty("boyfriend1.x", 5 - 100 + (getProperty("bottomleftpanel.width")/2) - (getProperty("boyfriend1.width")/2))

-- 	if (getProperty("boyfriend1.frameHeight") < 750) and string.match(char, "slide") == false then
-- 		setProperty("boyfriend1.y", getProperty("boyfriend1.y") - (750 - getProperty("boyfriend1.frameHeight")))
-- 	end

-- 	if string.match(char, "slide") then
-- 		setProperty("boyfriend1.y", getProperty("boyfriend1.y") + 20)
-- 	end

-- 	curBf1X = getProperty("boyfriend1.x")
-- 	curBf1Y = getProperty("boyfriend1.y")

-- 	setObjectOrder("boyfriend1", getObjectOrder("bottomleftpanel") + 1)
-- end

-- function changeBFTord(char)
-- 	if getProperty("Stage.bfYOffset") ~= -500 then
-- 		setProperty("Stage.bfYOffset", -500)
-- 		setProperty("bottomrightpanel.alpha", 1)
-- 	end

-- 	changeBFAuto(char)
-- 	setProperty("boyfriend.origin.x", getProperty("boyfriend.width")/2)
-- 	setProperty("boyfriend.origin.y", getProperty("boyfriend.height"))

-- 	if char == "spooky-perspective-flipped" then
-- 		characterZoom("boyfriend", 0.5)
-- 	else
-- 		characterZoom("boyfriend", 0.7)
-- 	end

-- 	updateHitbox("boyfriend")
-- 	setProperty("boyfriend.offset.x", -0.5 * (getProperty("boyfriend.width") - getProperty("boyfriend.frameWidth")))
-- 	setProperty("boyfriend.offset.y", -0.5 * (getProperty("boyfriend.height") - getProperty("boyfriend.frameHeight")))

-- 	setProperty("boyfriend.x", 1275 + ((getProperty("bottomrightpanel.width") - 108 * 0.7)/2) - (getProperty("boyfriend.width")/2))

-- 	if (getProperty("boyfriend.frameHeight") < 750) and string.match(char, "slide") == false then
-- 		setProperty("boyfriend.y", getProperty("boyfriend.y") - (750 - getProperty("boyfriend.frameHeight")))
-- 	end

-- 	if string.match(char, "slide") then
-- 		setProperty("boyfriend.y", getProperty("boyfriend.y") + 20)
-- 	end

-- 	if char ==  "spooky-perspective-flipped" then -- he has a really tall up
-- 		setProperty("boyfriend.x", getProperty("boyfriend.x") - 50)
-- 		setProperty("boyfriend.y", getProperty("boyfriend.y") - 100)
-- 	end

-- 	curBfX = getProperty("boyfriend.x")
-- 	curBfY = getProperty("boyfriend.y")

-- 	setObjectOrder("boyfriend", getObjectOrder("bottomrightpanel") + 1)
-- end