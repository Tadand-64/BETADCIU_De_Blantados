local SING_DIRECTIONS = {"singLEFT","singDOWN", "singUP","singRIGHT"};
local NO_SUSTAIN_CHARS = {}

playDadSingReal = true
playBFSingReal = true
doGhost = true

slowBPM = false
sameSing = false

plCamChar = ""
opCamChar = ""

opCharList = {}
plCharList = {}

local utils

local lastNoteData = {
    opponent = { note = -1, strumTime = -1, noteType = "" },
    player   = { note = -1, strumTime = -1, noteType = "" }
}

function onCreate()
	utils = dofile(tostring("mods/" .. currentModDirectory .. "/scripts/modules/misc/utils.lua"))

	 for i = 1, 2 do
        local xShift = (i == 1) and 290 or -290  -- shift 1st clone right, 2nd left
        spawnClone("dad", i, -290, 20, i)
        spawnClone("boyfriend", i, 290, 20, i)
        spawnClone("gf", i, -290, 20, i)
    end

	if curBpm < 180 then
		slowBPM = true
	end

	setVar("doGhost", doGhost)
	addHaxeLibrary("LuaUtils", "psychlua")

	slowBPM = false

	playDadSing = false
	playBFSing = false
end

function onStartCountdown()
	checkScripts()
end

function onEvent(n, v1, v2)
	if n == "Add No Sustain Char" then
		table.insert(NO_SUSTAIN_CHARS, v1)
	end

	if n == "Change Stage" then
		-- savedGFOffset = {getProperty("GF_X"), getProperty("GF_Y")}
	end
end

function opponentNoteHit(i, note, noteType, isSustain, dType)
	if not playDadSingReal or getPropertyFromGroup("notes", i, "noAnimation") then return end

	local charList = {}
	local base = "dad"
	local focusChar = ""
	if getPropertyFromGroup("notes", i, "gfNote") then base = "gf" end

	if dType == 0 then
		table.insert(charList, base)
	elseif dType == 1 then
		table.insert(charList, base.."1")
	elseif dType == 2 then
		table.insert(charList, base.."2")
	elseif dType == 3 then
		table.insert(charList, base)
		table.insert(charList, base.."1")
	elseif dType == 4 then
		table.insert(charList, base)
		table.insert(charList, base.."2")
	elseif dType == 5 then
		table.insert(charList, base.."1")
		table.insert(charList, base.."2")
	elseif dType == 6 or dType == 7 or dType == 8 then
		table.insert(charList, base)
		table.insert(charList, base.."1")
		table.insert(charList, base.."2")

		if dType == 6 then
			focusChar = base
		elseif dType == 7 then
			focusChar = base.."1"
		elseif dType == 8 then
			focusChar = base.."2"
		end
	end

	if getPropertyFromGroup("notes", i, "noteType") == "And GF Note" then
		charList[2] = "gf"
		focusChar = "gf"
	end

	if focusChar == "" then
		focusChar = charList[#charList]
	end

	opponentFocus = focusChar

	animateMultiChar(charList, "opponent", i, note, noteType, isSustain, dType)	
	maybeUpdateCamFocus("opponent", opCamChar, focusChar, isSustain)

	-- Just so I can check this in other scripts
	if not tablesAreEqual(opCharList or {}, charList) then
		opCharList = charList
	end
end

function goodNoteHit(i, note, noteType, isSustain, dType)
	if not playBFSingReal or getPropertyFromGroup("notes", i, "noAnimation") then return end

	local charList = {}
	local base = "boyfriend"
	local focusChar = ""
	if getPropertyFromGroup("notes", i, "gfNote") then base = "gf" end

	if dType == 0 then
		table.insert(charList, base)
	elseif dType == 1 then
		table.insert(charList, base.."1")
	elseif dType == 2 then
		table.insert(charList, base.."2")
	elseif dType == 3 then
		table.insert(charList, base)
		table.insert(charList, base.."1")
	elseif dType == 4 then
		table.insert(charList, base)
		table.insert(charList, base.."2")
	elseif dType == 5 then
		table.insert(charList, base.."1")
		table.insert(charList, base.."2")
	elseif dType == 6 or dType == 7 or dType == 8 then
		table.insert(charList, base)
		table.insert(charList, base.."1")
		table.insert(charList, base.."2")

		if dType == 6 then
			focusChar = base
		elseif dType == 7 then
			focusChar = base.."1"
		elseif dType == 8 then
			focusChar = base.."2"
		end
	end

	if getPropertyFromGroup("notes", i, "noteType") == "And GF Note" then
		charList[2] = "gf"
		focusChar = "gf"
	end

	if focusChar == "" then
		focusChar = charList[#charList]
	end

	playerFocus = focusChar

	animateMultiChar(charList, "player", i, note, noteType, isSustain, dType)	
	maybeUpdateCamFocus("player", plCamChar, focusChar, isSustain)

	if not tablesAreEqual(plCharList or {}, charList) then
		plCharList = charList
	end
end

function onUpdate(elapsed)
	if inGameOver then
        return
    end
	
	if playerFocus == "gf" then		
 		if not getProperty("cpuControlled") then
			local holdArray = {keyPressed("left"), keyPressed("down"), keyPressed("up"), keyPressed("right")}

			if table.contains(holdArray, true) and getProperty(playerFocus..".holdTimer") > (stepCrochet * 4 * 0.001) - 0.1 then
				setProperty("gf.holdTimer", (stepCrochet * 4 * 0.001) - 0.1)
			end
		end
	else

	end
end

opponentFocus = "dad"
playerFocus = "bf"

function noteMiss(i, note, noteType, isSustain, dType)
	if not playBFSingReal or getPropertyFromGroup("notes", i, "noAnimation") then return end

	local charList = {}
	local base = "boyfriend"
	local focusChar = ""
	if getPropertyFromGroup("notes", i, "gfNote") then base = "gf" end

	if dType == 0 then
		table.insert(charList, base)
	elseif dType == 1 then
		table.insert(charList, base.."1")
	elseif dType == 2 then
		table.insert(charList, base.."2")
	elseif dType == 3 then
		table.insert(charList, base)
		table.insert(charList, base.."1")
	elseif dType == 4 then
		table.insert(charList, base)
		table.insert(charList, base.."2")
	elseif dType == 5 then
		table.insert(charList, base.."1")
		table.insert(charList, base.."2")
	elseif dType == 6 or dType == 7 or dType == 8 then
		table.insert(charList, base)
		table.insert(charList, base.."1")
		table.insert(charList, base.."2")

		if dType == 7 then
			focusChar = base.."1"
		elseif dType == 8 then
			focusChar = base.."2"
		end
	end

	if getPropertyFromGroup("notes", i, "noteType") == "And GF Note" then
		charList[2] = "gf"
		focusChar = "gf"
	end

	if focusChar == "" then
		focusChar = charList[1]
	end

	playerFocus = focusChar

	animateMultiChar(charList, "player", i, note, noteType, isSustain, dType, "miss")	
	maybeUpdateCamFocus("player", plCamChar, focusChar, isSustain)

	if not tablesAreEqual(plCharList or {}, charList) then
		plCharList = charList
	end
end

function noteMissPress(note, dType)
	if playBFSingReal then
		local charList = {}
		local base = "boyfriend"
		local focusChar = ""
		if getPropertyFromGroup("notes", i, "gfNote") then base = "gf" end

		if dType == 0 then
			table.insert(charList, base)
		elseif dType == 1 then
			table.insert(charList, base.."1")
		elseif dType == 2 then
			table.insert(charList, base.."2")
		elseif dType == 3 then
			table.insert(charList, base)
			table.insert(charList, base.."1")
		elseif dType == 4 then
			table.insert(charList, base)
			table.insert(charList, base.."2")
		elseif dType == 5 then
			table.insert(charList, base.."1")
			table.insert(charList, base.."2")
		elseif dType == 6 or dType == 7 or dType == 8 then
			table.insert(charList, base)
			table.insert(charList, base.."1")
			table.insert(charList, base.."2")

			if dType == 7 then
				focusChar = base.."1"
			elseif dType == 8 then
				focusChar = base.."2"
			end
		end

		if getPropertyFromGroup("notes", i, "noteType") == "And GF Note" then
			charList[2] = "gf"
			focusChar = "gf"
		end

		if focusChar == "" then
			focusChar = charList[1]
		end

		playerFocus = focusChar

		animateMultiChar(charList, "player", nil, note, nil, nil, dType, "miss")
		maybeUpdateCamFocus("player", plCamChar, focusChar, true)

		if not tablesAreEqual(plCharList or {}, charList) then
			plCharList = charList
		end
	end
end

function animateMultiChar(chars, who, i, note, noteType, isSustain, dType, extraSuffix)
	extraSuffix = extraSuffix or ""

	local curStrumTime = 0
	local animSuffix = ""
	local sustainLengths = 0
	local useGhost = false

	if i ~= nil then
		curStrumTime = getPropertyFromGroup("notes", i, "strumTime") or 0
		animSuffix = getPropertyFromGroup("notes", i, "animSuffix") or ""
		noteType = noteType or getPropertyFromGroup("notes", i, "noteType")
		isSustain = isSustain or getPropertyFromGroup("notes", i, "isSustain")

		useGhost = getVar("doGhost")
			and lastNoteData[who] ~= nil
			and math.floor(curStrumTime) == math.floor(lastNoteData[who].strumTime)
			and noteType == lastNoteData[who].noteType

		sustainLengths = math.floor((getPropertyFromGroup("notes", i, "sustainLength") or 0) / stepCrochet)
	end

	for index, char in ipairs(chars) do
		local offsetNote = (sameSing and note) or getNoteIndex(note or 0, index - 1)
		local noSustain = table.contains(NO_SUSTAIN_CHARS, getProperty(char..".curCharacter")) or slowBPM

		if not noSustain or (noSustain and not isSustain) then
			if useGhost and not isSustain then
				createGhost(char, SING_DIRECTIONS[(lastNoteData[who].note + 1)] .. animSuffix .. extraSuffix)
			end

			charSing(char, SING_DIRECTIONS[(offsetNote + 1)] .. animSuffix .. extraSuffix)
		end

		if noSustain then
			setProperty(char..".holdTimer", 0)
		end

		if slowBPM and sustainLengths > 0 then
			cancelTimer("unpause" .. char)
			setProperty(char..".animation.paused", true)
			runTimer("unpause" .. char, (stepCrochet * (sustainLengths + 1) / 1000) + 0.04)
		end
	end

	if i ~= nil then
		setLastNoteData(who, note or 0, curStrumTime, noteType)
	end
end


function onTimerCompleted(t, l, ll)
	if t:sub(1,7) == "unpause" then
		setProperty(t:sub(8, #t)..".animation.curAnim.paused", false)
	end
end

function maybeUpdateCamFocus(who, camOverride, focusChar, isSustain)
	if not movingCamActive or isSustain then return end

	local focusVar = who == "player" and "playerFocus" or "opponentFocus"
	local override = camOverride ~= "" and camOverride or focusChar

	if getGlobalFromScript(movingCamScriptName, focusVar) ~= override then
		local arg1 = who == "player" and "" or override
		local arg2 = who == "player" and override or ""
		triggerEvent("Change Moving Camera Focus", arg1, arg2)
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
	setObjectOrder(tag, getObjectOrder(char))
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

	runHaxeCode([[
		final tag = "]].. tag ..[[";
		final char = "]].. char ..[[";

		LuaUtils.getObjectDirectly(tag).camera = LuaUtils.getObjectDirectly(char).camera;
	]])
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

function spawnClone(charType, index, xShift, yShift, orderOffset)
    local tag = charType .. index
    local name = _G[charType .. "Name"]
    local isBF = (charType == "boyfriend")

    makeLuaCharacter(tag, name, isBF)
    setProperty(tag .. ".x", getProperty(tag .. ".x") + xShift)
    setProperty(tag .. ".y", getProperty(tag .. ".y") + yShift)
    setObjectOrder(tag, getObjectOrder(charType) + orderOffset)
    setProperty(tag .. ".alpha", 0)
end

function table.contains(table, element)
	for _, value in pairs(table) do
	  if value == element then
		return true
	  end
	end
	return false
end

function setLastNoteData(who, note, strumTime, noteType)
    lastNoteData[who].note = note
    lastNoteData[who].strumTime = strumTime
    lastNoteData[who].noteType = noteType
end

function charSing(char, anim)
	if getProperty(char..".specialAnim") == false then
		playAnim(char, anim, true, false)
		setProperty(char..".holdTimer", 0)
	end
end

function getNoteIndex(baseNote, offset)
    local newNote = baseNote + offset
    local maxNotes = getProperty("strumLineNotes.length") / 2
    return newNote % maxNotes
end