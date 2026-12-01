-- Created by RamenDominoes (Feel free to credit or not I don"t really care)
--Not bad for my first event created... I think

hudStuff = {"healthBar", "scoreTxt", "iconP1", "iconP2", "timeBar", "timeTxt"}
cinematicsTweenEase = "cubeout"

local barHeight = 400
local visibleBarHeight = 104

function onCreate()
	if getPropertyFromClass("flixel.FlxG", "save.data.psychUI") == false then -- kade ui
		hudStuff = {"healthBarBG", "healthBar", "scoreTxt", "iconP1", "iconP2"}
	end

	--THE TOP BAR
	makeLuaSprite("UpperBar", "", 0, -400)
	makeGraphic("UpperBar", 1500, 400, "0xFF000000")
	setObjectCamera("UpperBar", "hud")
	addLuaSprite("UpperBar", false)

	--THE BOTTOM BAR
	makeLuaSprite("LowerBar", "", 0, 720)
	makeGraphic("LowerBar", 1500, 400, "000000")
	setObjectCamera("LowerBar", "hud")
	addLuaSprite("LowerBar", false)
end

function onEvent(n, v1, v2, v3)
	if n == "Add To Cinematics HUD Array" or n == "Add to Cinematics HUD Array" then
		local function addToHud(item)
			local exists = false
			for _, value in ipairs(hudStuff) do
				if value == item then
					exists = true
					break
				end
			end
			if not exists then
				table.insert(hudStuff, item)
			end
		end

		if type(v1) == "table" then
			for _, item in ipairs(v1) do
				addToHud(item)
			end
		else
			addToHud(v1)
		end

		setVar("cinematicsHUDArray", hudStuff)
	end


	if n == "Change Cinematics Tween Ease" then
		cinematicsTweenEase = v1
	end

	if n == "Cinematics" then
		cancelTween("Cinematics1")
		cancelTween("Cinematics2")

		for i = 1, #hudStuff do
			cancelTween("AlphaTween"..i)
		end

		local start = tonumber(v1)
		local time = 0.2
		
		if v2 == "2" or start == 2 then
			time =  0.5
		end

		if v2 ~= "2" and v2 ~= "" then
			time = tonumber(v2)	
		end

		if start == 1 then
			local easeToUse = v3 ~= nil and #v3 > 1 and v3 or cinematicsTweenEase

			local upperTargetY = -barHeight + visibleBarHeight -- -280
			local lowerTargetY = screenHeight - visibleBarHeight -- 600

			if time <= 0 then
				setProperty("UpperBar.y", upperTargetY)
				setProperty("LowerBar.y", lowerTargetY)
				for i = 1, #hudStuff do
					setProperty(hudStuff[i]..".alpha", 0)
				end
			else
				doTweenY("Cinematics1", "UpperBar", upperTargetY, time, easeToUse)
				doTweenY("Cinematics2", "LowerBar", lowerTargetY, time, easeToUse)
				for i = 1, #hudStuff do
					doTweenAlpha("AlphaTween"..i, hudStuff[i], 0, time+0.05)
				end
			end
		end

		if start == 2 or v2 == "2" then
			if time <= 0 then
				setProperty("UpperBar.y", -barHeight)
				setProperty("LowerBar.y", screenHeight)
				for i = 1, #hudStuff do
					setProperty(hudStuff[i]..".alpha", 1)
				end
			else
				doTweenY("Cinematics1", "UpperBar", -barHeight, time, cinematicsTweenEase)
				doTweenY("Cinematics2", "LowerBar", screenHeight, time, cinematicsTweenEase)
				for i = 1, #hudStuff do
					doTweenAlpha("AlphaTween"..i, hudStuff[i], 1, time+0.05)
				end
			end
		end
	end
end
