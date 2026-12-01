hudStuff = {"iconP2", "iconP1", "healthBar", "healthBarBG", "scoreTxt", "timeBar", "timeBarBG", "timeTxt"}

sDir = {"singLEFT","singDOWN", "singUP","singRIGHT"};

playDadSingReal = true
playBFSingReal = true
doGhost = true

slowBPM = false
sameSing = false

plCamChar = ""
opCamChar = ""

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
		playAnim(char, anim, true, false)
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

		local camChar = ""

		if dType == 1 then
			char = "dad1"
		elseif dType == 2 then
			char = "dad2"
		elseif dType == 3 then
			char2 = "dad1"
			camChar = "dad1"
		elseif dType == 4 then
			char2 = "dad2"
		elseif dType == 5 then
			char = "dad1"
			char2 = "dad2"
		elseif dType == 6 or dType == 7 or dType == 8 then
			char2 = "dad1"
			char3 = "dad2"

			if dType == 7 then
				camChar = "dad1"
			elseif dType == 8 then
				camChar = "dad2"
			end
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

		if opCamChar ~= "" then
			camChar = opCamChar
		end

		if camChar == "" then
			camChar = char
		end
		
		opponentFocus = char

		if getPropertyFromGroup("notes", i, "noteType") == "And GF Note" then
			char2 = "gf"
			opponentFocus = "gf"
		end

		local curOpStrumTime = getPropertyFromGroup("notes", i, "strumTime")
		local animSuffix = getPropertyFromGroup("notes", i, "animSuffix")
		local noSustain = table.contains(noSustainChars, getProperty(char..".curCharacter")) or slowBPM
		local noSustain2 = false
		local noSustain3 = false

		if char2 ~= "" then
			noSustain2 = table.contains(noSustainChars, getProperty(char2..".curCharacter")) or slowBPM
		end

		if char3 ~= "" then
			noSustain3 = table.contains(noSustainChars, getProperty(char3..".curCharacter")) or slowBPM
		end

		if math.floor(curOpStrumTime) == math.floor(lastOpStrumTime) and doGhost and (noteType == lastOpNoteType) then	
			if not noSustain or (noSustain and not isSustain) then
				if not isSustain then
					createGhost(char, sDir[note+1]..animSuffix)
				end

				charSing(char, sDir[lastOpDir+1]..animSuffix)
			end
	
			if char2 ~= "" then
				if not sameSing then
					note = note + 1;
				end

				if note > getProperty("strumLineNotes.length") / 2 - 1 then
					note = note % (getProperty("strumLineNotes.length") / 2);
				end

				if not noSustain2 or (noSustain2 and not isSustain) then
					if not isSustain then
						createGhost(char2, sDir[note + 1]..animSuffix)
					end

					charSing(char2, sDir[lastOpDir + 1]..animSuffix)
				end
			end

			if char3 ~= "" then
				if not sameSing then
					note = note + 2;
				end

				if note > getProperty("strumLineNotes.length") / 2 - 1 then
					note = note % (getProperty("strumLineNotes.length") / 2);
				end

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
					if not sameSing then
						note = note + 1;
					end
	
					if note > getProperty("strumLineNotes.length") / 2 - 1 then
						note = note % (getProperty("strumLineNotes.length") / 2);
					end
					
					charSing(char2, sDir[note + 1]..animSuffix)
				end
			end

			if char3 ~= "" then
				if not noSustain3 or (noSustain3 and not isSustain) then
					if not sameSing then
						note = note + 2;
					end
	
					if note > getProperty("strumLineNotes.length") / 2 - 1 then
						note = note % (getProperty("strumLineNotes.length") / 2);
					end

					charSing(char3, sDir[note + 1]..animSuffix)
				end
			end
		end

		local daSus = math.floor(getPropertyFromGroup("notes", i, "sustainLength") / stepCrochet)

		if slowBPM and (daSus > 0) then
			local chars = {char, char2, char3}

			for i = 1, #chars do
				cancelTimer("unpause"..chars[i])
				setProperty(chars[i]..".animation.paused", true)
				runTimer("unpause"..chars[i], (stepCrochet * (daSus + 1) / 1000) + 0.04)
			end
		end

		if noSustain then
			setProperty(char..".holdTimer", 0)
		end

		
		if noSustain2 then
			setProperty(char2..".holdTimer", 0)
		end

		if movingCamActive and isSustain == false and getGlobalFromScript(movingCamScriptName, "opponentFocus") ~= camChar then
			triggerEvent("Change Moving Camera Focus", camChar, "")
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

		local camChar = ""

		if dType == 1 then
			char = "boyfriend1"
		elseif dType == 2 then
			char = "boyfriend2"
		elseif dType == 3 then
			char2 = "boyfriend1"
			camChar = "boyfriend1"
		elseif dType == 4 then
			char2 = "boyfriend2"
			camChar = "boyfriend2"
		elseif dType == 5 then
			char = "boyfriend1"
			char2 = "boyfriend2"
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

		if plCamChar ~= "" then
			camChar = plCamChar
		end

		if camChar == "" then
			camChar = char
		end

		playerFocus = char

		if getPropertyFromGroup("notes", i, "noteType") == "And GF Note" then
			char2 = "gf"
			playerFocus = "gf"
		end

		local curPlStrumTime = getPropertyFromGroup("notes", i, "strumTime")
		local animSuffix = getPropertyFromGroup("notes", i, "animSuffix")
		local noSustain = table.contains(noSustainChars, getProperty(char..".curCharacter")) or slowBPM
		local noSustain2 = false
		local noSustain3 = false

		if char2 ~= "" then
			noSustain2 = table.contains(noSustainChars, getProperty(char2..".curCharacter")) or slowBPM
		end

		if char3 ~= "" then
			noSustain3 = table.contains(noSustainChars, getProperty(char3..".curCharacter")) or slowBPM
		end

		if math.floor(curPlStrumTime) == math.floor(lastPlStrumTime) and doGhost and (noteType == lastPlNoteType) then	
			if not noSustain or (noSustain and not isSustain) then

				if not isSustain then
					createGhost(char, sDir[note+1]..animSuffix)
				end

				charSing(char, sDir[lastPlDir+1]..animSuffix)
			end
	
			if char2 ~= "" then
				if not sameSing then
					note = note + 1;
				end

				if note > getProperty("strumLineNotes.length") / 2 - 1 then
					note = note % (getProperty("strumLineNotes.length") / 2);
				end

				if not noSustain2 or (noSustain2 and not isSustain) then
					if not isSustain then
						createGhost(char2, sDir[note+1]..animSuffix)
					end
				
					charSing(char2, sDir[lastPlDir+1]..animSuffix)
				end
			end

			if char3 ~= "" then
				if not sameSing then
					note = note + 2;
				end

				if note > getProperty("strumLineNotes.length") / 2 - 1 then
					note = note % (getProperty("strumLineNotes.length") / 2);
				end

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
				if not sameSing then
					note = note + 1;
				end

				if note > getProperty("strumLineNotes.length") / 2 - 1 then
					note = note % (getProperty("strumLineNotes.length") / 2);
				end

				if not noSustain2 or (noSustain2 and not isSustain) then
					charSing(char2, sDir[note + 1]..animSuffix)
				end
			end

			if char3 ~= "" then
				if not sameSing then
					note = note + 2;
				end

				if note > getProperty("strumLineNotes.length") / 2 - 1 then
					note = note % (getProperty("strumLineNotes.length") / 2);
				end

				if not noSustain3 or (noSustain3 and not isSustain) then
					charSing(char3, sDir[note + 1]..animSuffix)
				end
			end
		end

		local daSus = math.floor(getPropertyFromGroup("notes", i, "sustainLength") / stepCrochet)

		if slowBPM and (daSus > 0) then
			local chars = {char, char2, char3}

			for i = 1, #chars do
				cancelTimer("unpause"..chars[i])
				setProperty(chars[i]..".animation.paused", true)
				runTimer("unpause"..chars[i], (stepCrochet * (daSus + 1) / 1000) + 0.04)
			end
		end
		
		if noSustain then
			setProperty(char..".holdTimer", 0)
		end

		if noSustain2 then
			setProperty(char2..".holdTimer", 0)
		end

		if noSustain3 then
			setProperty(char3..".holdTimer", 0)
		end

		if movingCamActive and isSustain == false and getGlobalFromScript(movingCamScriptName, "playerFocus") ~= camChar then
			triggerEvent("Change Moving Camera Focus", "", camChar)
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