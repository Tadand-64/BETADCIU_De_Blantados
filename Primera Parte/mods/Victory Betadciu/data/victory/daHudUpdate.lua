function onCreate()--better.
    updateHUD()
end

function onSectionHit()
	updateHUD()

	if getPropertyFromClass("flixel.FlxG", "save.data.psychUI") == true then -- XDXDXDDXDXDXDDXDXDX
		if currentAlphaScore == 0 then
			cancelTween("scorecolor")
			setProperty("scoreTxt.alpha", 0) 
		end
		if currentAlphaTime == 0 then
			cancelTween("timecolor")
			setProperty("timeTxt.alpha", 0)
		end
	end
end

currentAlphaScore = 1
currentAlphaTime = 1

function updateHUD()
	if getPropertyFromClass("flixel.FlxG", "save.data.psychUI") == true then -- kade ui
		currentAlphaScore = getProperty("scoreTxt.alpha")
		currentAlphaTime = getProperty("timeTxt.alpha")

		local movingCamActive = false
		local movingCamScriptName = ""

		for _, value in pairs(getRunningScripts()) do
			if (string.match(value, "cameraFollow")) then
				movingCamActive = true
				movingCamScriptName = value
			end
		end
		
		if movingCamActive then
			if mustHitSection then
				doTweenColor("scorecolor", "scoreTxt", getProperty(getGlobalFromScript(movingCamScriptName, "playerFocus")..".iconColor"):sub(3), (stepCrochet*4)/1000, "sineinout")
				doTweenColor("timecolor", "timeBar", getProperty(getGlobalFromScript(movingCamScriptName, "playerFocus")..".iconColor"):sub(3), (stepCrochet*4)/1000, "sineinout")
			else
				doTweenColor("timecolor", "timeBar", getProperty(getGlobalFromScript(movingCamScriptName, "opponentFocus")..".iconColor"):sub(3), (stepCrochet*4)/1000, "sineinout")
				doTweenColor("scorecolor", "scoreTxt", getProperty(getGlobalFromScript(movingCamScriptName, "opponentFocus")..".iconColor"):sub(3), (stepCrochet*4)/1000, "sineinout")

			end
		else

		end
	end
end

function rgbToHex(color)
	local r = color[1]
	local g = color[2]
	local b = color[3]

    local rgb = (r * 0x10000) + (g * 0x100) + b
    return string.upper(string.format("%x", rgb))
end

function copyProperties(rec, don, daProperties)
    local properties = daProperties

    -- visible used to be included but I need to hide the original bar.
    for i = 1,#properties do
        setProperty(rec.."."..properties[i], getProperty(don.."."..properties[i]))
    end
end
