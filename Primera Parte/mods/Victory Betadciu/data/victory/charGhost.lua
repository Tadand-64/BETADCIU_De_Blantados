hudStuff = {"iconP2", "iconP1", "healthBar", "healthBarBG", "scoreTxt", "timeBar", "timeBarBG", "timeTxt"}

sDir = {"singLEFT","singDOWN", "singUP","singRIGHT","singUP","singLEFT","singDOWN", "singUP","singRIGHT"};

playDadSingReal = true
playBFSingReal = true
doGhost = true
defaultCam = 'camGame'

pauseAnims = true -- when i added this i didn't knew that i was going to backport the new fnf anims in the process too lmao
slowBPM = false

function onCreate()
	--setProperty("playbackRate", 0.75)
	playDadSing = false
	playBFSing = false

	makeLuaCharacter("gf1", gfName, false)
	setProperty("gf1.x", getProperty("gf.x"))
	setProperty("gf1.y", getProperty("gf.y"))
	setObjectOrder("gf1", getObjectOrder("gf") + 1)
	setProperty("gf1.alpha", 0)

	makeLuaCharacter("dad1", "jamiroquai", true)
	setProperty("dad1.alpha", 0)

	makeLuaCharacter("dad2", dadName, false)
	setObjectOrder("dad2", getObjectOrder("dad") + 1)
	setProperty("dad2.alpha", 0)

	makeLuaCharacter("boyfriend1", boyfriendName, true, true)
	setProperty("boyfriend1.alpha", 0)
	setObjectOrder("boyfriend1", getObjectOrder("boyfriend") + 1) 
 
	makeLuaCharacter("boyfriend2", boyfriendName, true)
	setProperty("boyfriend2.alpha", 0)

	savedGFOffset = {getProperty("Stage.gfXOffset"), getProperty("Stage.gfYOffset")}
	runningScripts = getRunningScripts("yay")

	if curBpm < 180 then
		slowBPM = true
	end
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
	luaHealth()
	customChar()
end

runningScripts = {}

function checkMovingCamActive()
	for _, value in pairs(runningScripts) do
		if (string.match(value, "cameraFollow")) then
			movingCamActive = true
		end
	end
end

function luaHealth()
	for _, value in pairs(getRunningScripts()) do
		if (string.match(value, "luaHealthBar")) then
			luaHealth = true
		end
	end
end

canCustomChar = false
function customChar()
	for _, value in pairs(getRunningScripts()) do
		if (string.match(value, "Custom Char Note")) then
			canCustomChar = true
		end
	end
end

lastPlDir = -1
lastPlStrumTime = -1
lastPlNoteType = "	"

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

	if n == "Blank Event" then
		if v1 == "Spawn Ghost" then
			createGhost(v2, getProperty(v2..'.animation.curAnim.name'))
		end
	end
end

savedGFOffset = {}

function onTimerCompleted(t, l, ll)
	if t:sub(1,7) == "unpause" then
		setProperty(t:sub(8, #t)..".animation.curAnim.paused", false)
	end
end

function opponentNoteHit(i, note, noteType, isSustain, dType)
	if playDadSingReal == true then
		if getPropertyFromGroup("notes", i, "noAnimation") then
			return
		end

		local char = "dad"
		local char2 = ""
		local char3 = ""
		local char4 = ""
		local customChar = ""

		if dType == 1 then
			char = "dad1"
		elseif dType == 2 then
			char2 = "dad1"
			char3 = "dad2"
		elseif dType == 3 then
			char = "dad2"
		elseif dType == 6 then
			char = "dad2"
		end

		if getPropertyFromGroup("notes", i, "gfNote") then
			char = "gf"
		end

		opponentFocus = char

		if getPropertyFromGroup("notes", i, "noteType") == "And GF Note" then
			if dType == 2 then
				char3 = "gf"
				opponentFocus = "gf"
			elseif dType ~= 2 then
				char2 = "gf"
				opponentFocus = "gf"
			end
		end

		if canCustomChar == true and getPropertyFromGroup("notes", i, "noteType") == "Custom Char Note" then
			customChar = getGlobalFromScript("custom_notetypes/Custom Char Note.lua", "opponentChar")
		end

		local curOpStrumTime = getPropertyFromGroup("notes", i, "strumTime")
		local animSuffix = getPropertyFromGroup("notes", i, "animSuffix")
		local noSustain = table.contains(noSustainChars, getProperty(char..".curCharacter")) or slowBPM
		local noSustain2 = false
		local noSustain3 = false
		local noSustainCustom = false

		if char2 ~= "" then
			noSustain2 = table.contains(noSustainChars, getProperty(char2..".curCharacter")) or slowBPM
		end

		if char3 ~= "" then
			noSustain3 = table.contains(noSustainChars, getProperty(char3..".curCharacter")) or slowBPM
		end

		if customChar ~= "" then
			noSustainCustom = table.contains(noSustainChars, getProperty(customChar..".curCharacter")) or slowBPM
		end

		if math.floor(curOpStrumTime) == math.floor(lastOpStrumTime) and doGhost and (noteType == lastOpNoteType) then	
			if (noSustain) then
				if not isSustain then
					
					createGhost(char, sDir[lastOpDir+1]..animSuffix)
					charSing(char, sDir[note+1]..animSuffix)
					if pauseAnims then
						setProperty(char..'.animation.curAnim.paused', stringEndsWith(getProperty('notes.members['..i..'].animation.curAnim.name'), 'hold'))
					end
				end
			else
				createGhost(char, sDir[lastOpDir+1]..animSuffix)
				charSing(char, sDir[note+1]..animSuffix)
				if pauseAnims then
					setProperty(char..'.animation.curAnim.paused', stringEndsWith(getProperty('notes.members['..i..'].animation.curAnim.name'), 'hold'))
				end
			end
	
			if char2 ~= "" then
				if not noSustain2 or (noSustain2 and not isSustain) then
					createGhost(char2, sDir[lastOpDir+1]..animSuffix)
					charSing(char2, sDir[note+1]..animSuffix)
					if pauseAnims then
						setProperty(char2..'.animation.curAnim.paused', stringEndsWith(getProperty('notes.members['..i..'].animation.curAnim.name'), 'hold'))
					end
				end
			end
		
			if char3 ~= "" then
				if not noSustain3 or (noSustain3 and not isSustain) then
					createGhost(char3, sDir[lastOpDir+1]..animSuffix)
					charSing(char3, sDir[note+1]..animSuffix)
					if pauseAnims then
						setProperty(char3..'.animation.curAnim.paused', stringEndsWith(getProperty('notes.members['..i..'].animation.curAnim.name'), 'hold'))
					end
				end
			end

			if char4 ~= "" then
				if not noSustain2 or (noSustain2 and not isSustain) then
					createGhost(char4, sDir[lastOpDir+1]..animSuffix)
					charSing(char4, sDir[note+1]..animSuffix)
					if pauseAnims then
						setProperty(char4..'.animation.curAnim.paused', stringEndsWith(getProperty('notes.members['..i..'].animation.curAnim.name'), 'hold'))
					end
				end
			end

			if customChar ~= "" then
				if not noSustain2 or (noSustainCustom and not isSustain) then
					createGhost(customChar, sDir[lastOpDir+1]..animSuffix)
					charSing(customChar, sDir[note+1]..animSuffix)
					if pauseAnims then
						setProperty(customChar..'.animation.curAnim.paused', stringEndsWith(getProperty('notes.members['..i..'].animation.curAnim.name'), 'hold'))
					end
				end
			end
		else
			if (noSustain) then
				if not isSustain then
					charSing(char, sDir[note+1]..animSuffix)
					if pauseAnims then
						setProperty(char..'.animation.curAnim.paused', stringEndsWith(getProperty('notes.members['..i..'].animation.curAnim.name'), 'hold'))
					end
				end
			else
				charSing(char, sDir[note+1]..animSuffix)
				if pauseAnims then
					setProperty(char..'.animation.curAnim.paused', stringEndsWith(getProperty('notes.members['..i..'].animation.curAnim.name'), 'hold'))
				end
			end
		
			if char2 ~= "" then
				if not noSustain2 or (noSustain2 and not isSustain) then
					charSing(char2, sDir[note + 1]..animSuffix)
					if pauseAnims then
						setProperty(char2..'.animation.curAnim.paused', stringEndsWith(getProperty('notes.members['..i..'].animation.curAnim.name'), 'hold'))
					end
				end
			end

			if char3 ~= "" then
				if not noSustain3 or (noSustain3 and not isSustain) then
					charSing(char3, sDir[note + 1]..animSuffix)
					if pauseAnims then
						setProperty(char3..'.animation.curAnim.paused', stringEndsWith(getProperty('notes.members['..i..'].animation.curAnim.name'), 'hold'))
					end
				end
			end
			if char4 ~= "" then
				if not noSustain2 or (noSustain2 and not isSustain) then
					charSing(char4, sDir[note + 1]..animSuffix)
					if pauseAnims then
						setProperty(char4..'.animation.curAnim.paused', stringEndsWith(getProperty('notes.members['..i..'].animation.curAnim.name'), 'hold'))
					end
				end
			end
			if customChar ~= "" then
				if not noSustainCustom or (noSustainCustom and not isSustain) then
					charSing(customChar, sDir[note + 1]..animSuffix)
					if pauseAnims then
						setProperty(customChar..'.animation.curAnim.paused', stringEndsWith(getProperty('notes.members['..i..'].animation.curAnim.name'), 'hold'))
					end
				end
			end
		end

		local daSus = math.floor(getPropertyFromGroup("notes", i, "sustainLength") / stepCrochet)

		if slowBPM and (daSus > 0) and pauseAnims then
			cancelTimer("unpause"..char)
			setProperty(char..".animation.paused", true)
			runTimer("unpause"..char, (stepCrochet * (daSus + 1) / 1000) + 0.04)

			if char2 ~= "" then
				cancelTimer("unpause"..char2)
				setProperty(char2..".animation.paused", true)
				runTimer("unpause"..char2, (stepCrochet * (daSus + 1) / 1000) + 0.01)
			end

			if char3 ~= "" then
				cancelTimer("unpause"..char3)
				setProperty(char3..".animation.paused", true)
				runTimer("unpause"..char3, (stepCrochet * (daSus + 1) / 1000) + 0.01)
			end

			if customChar ~= "" then
				cancelTimer("unpause"..customChar)
				setProperty(customChar..".animation.paused", true)
				runTimer("unpause"..customChar, (stepCrochet * (daSus + 1) / 1000) + 0.01)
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

		if noSustainCustom then
			setProperty(noSustainCustom..".holdTimer", 0)
		end

		if customChar ~= '' then
			triggerEvent("Change Moving Camera Focus", customChar, "")
		else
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
		local customChar = ""

		if dType == 1 then
			char = "boyfriend1"
		elseif dType == 2 then
			char2 = "boyfriend1"
			char3 = "boyfriend2"
		elseif dType == 3 then
			char = "boyfriend2"
		else
			char = "boyfriend"
		end

		if getPropertyFromGroup("notes", i, "gfNote") then
			char = "gf"
		end

		playerFocus = char

		if getPropertyFromGroup("notes", i, "noteType") == "And GF Note" then
			if dType == 2 then
				char3 = "gf"
				opponentFocus = "gf"
			elseif dType ~= 2 then
				char2 = "gf"
				opponentFocus = "gf"
			end
		end

		if canCustomChar == true and getPropertyFromGroup("notes", i, "noteType") == "Custom Char Note" then
			customChar = getGlobalFromScript("custom_notetypes/Custom Char Note.lua", "playerChar")
		end

		local curPlStrumTime = getPropertyFromGroup("notes", i, "strumTime")
		local animSuffix = getPropertyFromGroup("notes", i, "animSuffix")
		local noSustain = table.contains(noSustainChars, getProperty(char..".curCharacter")) or slowBPM
		local noSustain2 = false
		local noSustain3 = false
		local noSustainCustom = false

		if char2 ~= "" then
			noSustain2 = table.contains(noSustainChars, getProperty(char2..".curCharacter")) or slowBPM
		end

		if char3 ~= "" then
			noSustain3 = table.contains(noSustainChars, getProperty(char3..".curCharacter")) or slowBPM
		end

		if customChar ~= "" then
			noSustainCustom = table.contains(noSustainChars, getProperty(customChar..".curCharacter")) or slowBPM
		end

		if math.floor(curPlStrumTime) == math.floor(lastPlStrumTime) and doGhost and (noteType == lastPlNoteType) then	
			if (noSustain) then
				if not isSustain then
					createGhost(char, sDir[lastPlDir+1]..animSuffix)
					charSing(char, sDir[note+1]..animSuffix)
				end
			else
				createGhost(char, sDir[lastPlDir+1]..animSuffix)
				charSing(char, sDir[note+1]..animSuffix)
			end
	
			if char2 ~= "" then
				if noSustain2 then
					if not isSustain then
						createGhost(char, sDir[lastPlDir+1]..animSuffix)
						charSing(char, sDir[note+1]..animSuffix)
					end
				else
					createGhost(char, sDir[lastPlDir+1]..animSuffix)
					charSing(char, sDir[note+1]..animSuffix)
				end
			end

			if char3 ~= "" then
				if noSustain3 then
					if not isSustain then
						createGhost(char, sDir[lastPlDir+1]..animSuffix)
						charSing(char, sDir[note+1]..animSuffix)
					end
				else
					createGhost(char, sDir[lastPlDir+1]..animSuffix)
					charSing(char, sDir[note+1]..animSuffix)
				end
			end

			if customChar ~= "" then
				if noSustainCustom then
					if not isSustain then
						createGhost(customChar, sDir[lastPlDir+1]..animSuffix)
						charSing(customChar, sDir[note+1]..animSuffix)
					end
				else
					createGhost(customChar, sDir[lastPlDir+1]..animSuffix)
					charSing(customChar, sDir[note+1]..animSuffix)
				end
			end
		else
			if (noSustain) then
				if not isSustain then
					charSing(char, sDir[note+1]..animSuffix)
				end
			else
				charSing(char, sDir[note+1]..animSuffix)
			end
		
			if char2 ~= "" then
				if (noSustain2) then
					if not isSustain then
						charSing(char2, sDir[note+1]..animSuffix)
					end
				else
					charSing(char2, sDir[note+1]..animSuffix)
				end
			end

			if char3 ~= "" then
				if (noSustain3) then
					if not isSustain then
						charSing(char3, sDir[note+1]..animSuffix)
					end
				else
					charSing(char3, sDir[note+1]..animSuffix)
				end
			end

			if customChar ~= "" then
				if (noSustainCustom) then
					if not isSustain then
						charSing(customChar, sDir[note+1]..animSuffix)
					end
				else
					charSing(customChar, sDir[note+1]..animSuffix)
				end
			end
		end

		local daSus = math.floor(getPropertyFromGroup("notes", i, "sustainLength") / stepCrochet)

		if slowBPM and (daSus > 0) and pauseAnims then
			cancelTimer("unpause"..char)
			setProperty(char..".animation.paused", true)
			runTimer("unpause"..char, (stepCrochet * (daSus + 1) / 1000) + 0.04)

			if char2 ~= "" then
				cancelTimer("unpause"..char2)
				setProperty(char2..".animation.paused", true)
				runTimer("unpause"..char2, (stepCrochet * (daSus + 1) / 1000) + 0.01)
			end

			if char3 ~= "" then
				cancelTimer("unpause"..char3)
				setProperty(char3..".animation.paused", true)
				runTimer("unpause"..char3, (stepCrochet * (daSus + 1) / 1000) + 0.01)
			end

			if customChar ~= "" then
				cancelTimer("unpause"..customChar)
				setProperty(customChar..".animation.paused", true)
				runTimer("unpause"..customChar, (stepCrochet * (daSus + 1) / 1000) + 0.01)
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

		if noSustainCustom then
			setProperty(customChar..".holdTimer", 0)
		end

		if movingCamActive and isSustain == false then
			if customChar ~= '' then
				triggerEvent("Change Moving Camera Focus", "", customChar)
			else
				triggerEvent("Change Moving Camera Focus", "", char)
			end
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

	
	if getProperty("isDead") ~= true then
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

		--[[if slowBPM then
			if getProperty(opponentFocus..".animation.curAnim.paused") and getProperty(opponentFocus..".holdTimer") > elapsed then
				setProperty(opponentFocus..".animation.curAnim.paused", false)
			end

			if getProperty(playerFocus..".animation.curAnim.paused") and getProperty(playerFocus..".holdTimer") > elapsed then
				setProperty(playerFocus..".animation.curAnim.paused", false)
			end
		end]]--
	end
end

opponentFocus = "dad"
playerFocus = "bf"

function noteMiss(i, note, noteType, isSustain, dType)
	if playBFSingReal == true then
		local char = "boyfriend"
		local char2 = ""

		if dType == 1 then
			char = "boyfriend1"
		elseif dType == 2 then
			char2 = "boyfriend1"
		end

		if getPropertyFromGroup("notes", i, "gfNote") then
			char = "gf"
		end

		charSing(char, sDir[note + 1].."miss")

		if char2 ~= "" then
			charSing(char2, sDir[note + 1].."miss")
		end

		lastPlStrumTime = getPropertyFromGroup("notes", i, "strumTime")
		lastPlDir = note
	end
end

function noteMissPress(note, dType)
	if playBFSingReal == true then
		local char = "boyfriend"
		local char2 = ""

		if dType == 1 then
			char = "boyfriend1"
		elseif dType == 2 then
			char2 = "boyfriend1"
		end

		if gfSection then
			char = "gf"
		end

		charSing(char, sDir[note + 1].."miss")

		if char2 ~= "" then
			charSing(char2, sDir[note + 1].."miss")
		end
	end
end

shadowTag = "ghost"
shadowCount = 0

function createGhost(char, anim)
	local isAtlasChar = false
	if stringEndsWith(char, "-atlas") then
		char = char..'.atlasChar' -- done.
		isAtlasChar = true
	end

	if (shadowCount > 999) then shadowCount = 0 end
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
	
	local shadowAlpha = getProperty(char..".alpha") * 0.6

    if shadowAlpha <= 0 then
        shadowAlpha = 0
    end

	makeAnimatedLuaSprite(tag, props.image, props.x, props.y, isAtlasChar and 'packer' or 'sparrow')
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
	setObjectCamera(tag, defaultCam)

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

function onGameOver()--i love this game.
    print('Closing '..fileName().."...")
    closeLuaScript("data/"..songPath.."/"..fileName(), false)
end

function fileName()
    local str = debug.getinfo(2, "S").source:sub(2)
    return str:match("^.*/(.*).lua$") or str
end