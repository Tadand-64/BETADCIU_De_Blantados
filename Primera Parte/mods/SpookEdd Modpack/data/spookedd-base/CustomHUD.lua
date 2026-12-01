hudColorState = {
	current = {1, 1, 1},  -- default white
	target = {1, 0, 0},   -- example target color
	t = 0
}

function onCreate()
	dofile(tostring("mods/" .. currentModDirectory .. "/data/" .. string.lower(songName) .."/utils.lua"))
end

function onCreatePost()
	-- triggerEvent("Add To Cinematics HUD Array", "ratingsTxt")
end

function onUpdatePost(elapsed)
	updateHUD(elapsed / 4)
end

function updateHUD(elapsed)
	if movingCamActive then
		local daPlChar = getGlobalFromScript(movingCamScriptName, "playerFocus")
		local daOpChar = getGlobalFromScript(movingCamScriptName, "opponentFocus")
		
		local state = hudColorState
		local newTarget = mustHitSection and getProperty(daPlChar..".healthColorArray") or getProperty(daOpChar..".healthColorArray")

		if not colorsAreEqual(newTarget, state.target) then
			state.target = newTarget
			state.t = 0
		end

		-- Progress t (clamp between 0 and 1)
		state.t = math.min(state.t + elapsed / 0.25, 1) -- adjust 0.25 to control speed

		-- Interpolate
		state.current = _G.interpolateColors(state.current, state.target, state.t)

		local hex = rgbToHex(state.current)
		local finalColor = getColorFromHex(hex)
		setProperty("timeBar.leftBar.color", finalColor)
		setProperty("scoreTxt.color", finalColor)
		setProperty("ratingsTxt.color", finalColor)
	else

	end
end