hudColorState = {
	current = {1, 1, 1},
	target = {1, 0, 0},
	t = 0
}

-- New: Tween state for health bar colors
hbColorState = {
	opponent = {
		current = {1, 1, 1},
		target = {1, 1, 1},
		t = 1
	},
	player = {
		current = {1, 1, 1},
		target = {1, 1, 1},
		t = 1
	}
}

local utils

function onCreate()
	utils = dofile(tostring("mods/" .. currentModDirectory .. "/scripts/modules/misc/utils.lua"))
	addLibraries()
end

function onCreatePost()
	checkScripts()

	-- Init current health bar colors
	hbColorState.opponent.current = getProperty("dad.healthColorArray")
	hbColorState.opponent.target = getProperty("dad.healthColorArray")

	hbColorState.player.current = getProperty("boyfriend.healthColorArray")
	hbColorState.player.target = getProperty("boyfriend.healthColorArray")
end

function onUpdatePost(elapsed)
	updateHUD(elapsed / 4)
	updateHealthBarColors(elapsed / 4)
end

function onEvent(n, v1, v2)
	if n == "Change Character" then
		if v1 == "dad" then
			hbColorState.opponent.target = table.clone(getProperty("dad.healthColorArray"))
			hbColorState.opponent.t = 0
		elseif v1 == "boyfriend" or v1 == "bf" then
			hbColorState.player.target = table.clone(getProperty("boyfriend.healthColorArray"))
			hbColorState.player.t = 0
		end
	end
end

function updateHealthBarColors(elapsed)
	-- Get currently focused characters from the camera script
	local daPlChar = getGlobalFromScript(movingCamScriptName, "playerFocus") or "boyfriend"
	local daOpChar = getGlobalFromScript(movingCamScriptName, "opponentFocus") or "dad"

	-- Target healthColorArray depends on mustHitSection
	local plTargetColor = getProperty(daPlChar .. ".healthColorArray")
	local opTargetColor = getProperty(daOpChar .. ".healthColorArray")

	-- Helper to update each side's state
	local function updateSide(state, newTarget)
		if not colorsAreEqual(newTarget, state.target) then
			state.target = newTarget
			state.t = 0
		end
		state.t = math.min(state.t + elapsed / 0.25, 1)
		state.current = interpolateColors(state.current, state.target, state.t)
	end

	updateSide(hbColorState.player, plTargetColor)
	updateSide(hbColorState.opponent, opTargetColor)

	local hbOpColor = rgbToHex(hbColorState.opponent.current)
	local hbPlColor = rgbToHex(hbColorState.player.current)

	setHealthBarColors(hbOpColor, hbPlColor)
end

-- Existing HUD color update
function updateHUD(elapsed)
	local daPlChar = getGlobalFromScript(movingCamScriptName, "playerFocus") or "boyfriend"
	local daOpChar = getGlobalFromScript(movingCamScriptName, "opponentFocus") or "dad"

	local state = hudColorState
	local newTarget = mustHitSection and getProperty(daPlChar..".healthColorArray") or getProperty(daOpChar..".healthColorArray")

	if not colorsAreEqual(newTarget, state.target) then
		state.target = newTarget
		state.t = 0
	end

	state.t = math.min(state.t + elapsed / 0.25, 1)
	state.current = interpolateColors(state.current, state.target, state.t)

	local hex = rgbToHex(state.current)
	local finalColor = getColorFromHex(hex)
	setProperty("timeBar.leftBar.color", finalColor)
	setProperty("scoreTxt.color", finalColor)
	setProperty("ratingsTxt.color", finalColor)
end