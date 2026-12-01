-- the definitive version this time... is what I would say but I'm probably gonna find something wrong and update it again

xx = 600
yy = 450
xx2 = 600
yy2 = 450

ofs = 10
followChars = true
bfIdle = false
dadIdle = false
autoCamera = false

oppCamOfs = {}
plyCamOfs = {}
oppStgOfs = {}
plyStgOfs = {}

widthOfs = 1280
heightOfs = 720
instantSwitch = false
smoothCamSwitch = false

function onCreate()
	-- adding this so I can toggle the followChars in other modcharts. will set followChars based on visibility so use setProperty('followCharsObj.')
	makeLuaSprite('followCharsObj', '', -10000, -10000)
	makeGraphic('followCharsObj', 1, 1, '000000')
	addLuaSprite('followCharsObj', true)

	loadCamOffsets()
end

function onCreatePost()
	if followChars == true then
		if mustHitSection == true then
			snapCam(getMidpointX(playerFocus..'') - 100 - plyCamOfs[1] + plyStgOfs[1] - 50, getMidpointY(playerFocus..'') - 100 + plyCamOfs[2] + plyStgOfs[2] - 50)
		else
			snapCam(getMidpointX(opponentFocus..'') + 150 + oppCamOfs[1] + oppStgOfs[1] + 50, getMidpointY(opponentFocus..'') - 100 + oppCamOfs[2] + oppStgOfs[2] - 50)
		end	
	end
end

function onSectionHit()
	if followChars == true then
		if instantSwitch then
			if mustHitSection == true then
				triggerEvent('Snap Moving Camera To Target', xx2, yy2)
			else
				triggerEvent('Snap Moving Camera To Target', xx, yy)
			end	
		else
			if mustHitSection == true then
				triggerEvent('Camera Follow Pos', xx2, yy2)
			else
				triggerEvent('Camera Follow Pos', xx, yy)
			end	
		end		
	end
end

-- Hello again step hit
function onStepHit()
	if followChars and smoothCamSwitch and curStep % 16 == 12 then
		local opp = "dad"
		local pl = "boyfriend"
		local nextIndex = curSection + 1
		local nextMustHitSection = getPropertyFromClass("states.PlayState", "SONG.notes[" .. nextIndex .. "].mustHitSection")

		if mustHitSection ~= nextMustHitSection then
			local targetChar = nextMustHitSection and pl or opp
			triggerEvent("Move Camera to Character", targetChar, stepCrochet * 4 / 1000)
		end
	end
end

function onTweenCompleted(t, l, ll)
	if t == "camFollowAdvancedY" then
		setProperty("followCharsObj.visible", true)
	end
end

function tobool(string)
	if string == "false" then
		return false
	elseif string == "true" then
		return true
	end
end

function onEvent(n, v1, v2)
	if n == "Set Moving Camera Offset" then
		initOfs = tonumber(v1)
	end

	if n == "Toggle Follow Chars" then
		setProperty("followCharsObj.visible", tobool(v1))
	end

	if n == "Toggle Instant Camera Switch" then
		instantSwitch = tobool(v1)
	end
	
	if n == "Move Camera to Character" then
		setProperty("followCharsObj.visible", false)

		local charCamOfs = getProperty(v1..'.cameraPosition')
		if getProperty(v1..".isPlayer") then
			doTweenX("camFollowAdvancedX", "camFollow", getMidpointX(v1..'') - 100 - charCamOfs[1] + plyStgOfs[1], tonumber(v2), "cubeout")
			doTweenY("camFollowAdvancedY", "camFollow", getMidpointY(v1..'') - 100 + charCamOfs[2] + plyStgOfs[2], tonumber(v2), "cubeout")
		else
			doTweenX("camFollowAdvancedX", "camFollow", getMidpointX(v1..'') + 150 + charCamOfs[1] + oppStgOfs[1], tonumber(v2), "cubeout")
			doTweenY("camFollowAdvancedY", "camFollow", getMidpointY(v1..'') - 100 + charCamOfs[2] + oppStgOfs[2] , tonumber(v2), "cubeout")
		end
	end

	if n == 'Print Moving Camera Pos' then
		debugPrint('xx: '..xx..' yy: '..yy)
		debugPrint('xx2: '..xx2..' yy2: '..yy)
	end

	if n == 'Snap Moving Camera To Target' then
		if v1 == 'opponent' or v1 == 'dad' then
			instantSnapCam(getMidpointX(opponentFocus..'') + 150 + oppCamOfs[1] + oppStgOfs[1], getMidpointY(opponentFocus..'') - 100 + oppCamOfs[2] + oppStgOfs[2])
		elseif v1 == 'player' or v1 == 'bf' or v1 == 'boyfriend' then
			instantSnapCam(getMidpointX(playerFocus..'') - 100 - plyCamOfs[1] + plyStgOfs[1], getMidpointY(playerFocus..'') - 100 + plyCamOfs[2] + plyStgOfs[2])
		elseif v1 == "middle" then
			local middleX = (getMidpointX(opponentFocus..'') + 150 + oppCamOfs[1] + oppStgOfs[1] + getMidpointX(playerFocus..'') - 100 - plyCamOfs[1] + plyStgOfs[1])/2
			local middleY = (getMidpointY(opponentFocus..'') - 100 + oppCamOfs[2] + oppStgOfs[2] + getMidpointY(playerFocus..'') - 100 + plyCamOfs[2] + plyStgOfs[2])/2

			instantSnapCam(middleX, middleY)
		elseif v1 == "target" then
			if getProperty(v2..".isPlayer") then
				instantSnapCam(getMidpointX(v2..'') - 100 - plyCamOfs[1] + plyStgOfs[1], getMidpointY(v2..'') - 100 + plyCamOfs[2] + plyStgOfs[2])
			elseif getProperty(v2..".isPlayer") == false then
				instantSnapCam(getMidpointX(v2..'') + 150 + oppCamOfs[1] + oppStgOfs[1], getMidpointY(v2..'') - 100 + oppCamOfs[2] + oppStgOfs[2])
			else
				instantSnapCam(getMidpointX(v2..""), getMidpointY(v2..""))
			end
		elseif v1 == "xx" and v2 == "yy" then
			instantSnapCam(xx, yy)
		elseif v1 == "xx2" and v2 == "yy2" then
			instantSnapCam(xx2, yy2)
		else
			instantSnapCam(v1, v2)
		end

		triggerEvent("Snap Moving Camera To Target Post", "", "")
	end

	if n == 'Change Moving Camera Pos' then
		autoCamera = false

		local opTable = {}
		local plTable = {}

		loadCamOffsets()

		if v1 ~= nil then
			for val in string.gmatch(v1, "[^%s]+") do
				table.insert(opTable, tostring(val))	
			end
		end

		if v2 ~= nil then
			for val in string.gmatch(v2, "[^%s]+") do
				table.insert(plTable, tostring(val))	
			end
		end


		if #opTable == 2 then
			local opTableSub1 = string.sub(opTable[1], 1, 2)
			local opTableSub2 = string.sub(opTable[2], 1, 2)

			if opTableSub1 == "++" or opTableSub1 == "--" then
				opTable[1] = processValue(opTable[1], xx)
			end

			if opTableSub2 == "++" or opTableSub2 == "--" then
				opTable[2] = processValue(opTable[2], yy)
			end
		end

		if #plTable == 2 then
			local plTableSub1 = string.sub(plTable[1], 1, 2)
			local plTableSub2 = string.sub(plTable[2], 1, 2)

			if plTableSub1 == "++" or plTableSub1 == "--" then
				plTable[1] = processValue(plTable[1], xx2)
			end

			if plTableSub2 == "++" or plTableSub2 == "--" then
				plTable[2] = processValue(plTable[2], yy2)
			end
		end
		
		local bothEmpty = false

		if #opTable ~= 2 and #plTable ~= 2 then
			bothEmpty = true
		end

		if #opTable ~= 2 or v1 == 'auto both' then
			opTable[1] = getMidpointX(opponentFocus..'') + 150 + oppCamOfs[1] + oppStgOfs[1]
			opTable[2] = getMidpointY(opponentFocus..'') - 100 + oppCamOfs[2] + oppStgOfs[2]
		end

		if #plTable ~= 2 or v1 == 'auto both' then
			plTable[1] = getMidpointX(playerFocus..'') - 100 - plyCamOfs[1] + plyStgOfs[1]
			plTable[2] = getMidpointY(playerFocus..'') - 100 + plyCamOfs[2] + plyStgOfs[2]
		end

		if v1 == "current" then
			opTable = {xx, yy}
			bothEmpty = false
		end

		if v2 == "current" then
			plTable = {xx2, yy2}
			bothEmpty = false
		end

		if v1 == 'middle' then
			local middleX = (getMidpointX(opponentFocus..'') + 150 + oppCamOfs[1] + oppStgOfs[1] + getMidpointX(playerFocus..'') - 100 - plyCamOfs[1] + plyStgOfs[1])/2
			local middleY = (getMidpointY(opponentFocus..'') - 100 + oppCamOfs[2] + oppStgOfs[2] + getMidpointY(playerFocus..'') - 100 + plyCamOfs[2] + plyStgOfs[2])/2
			opTable = {middleX, middleY}
			plTable = {middleX, middleY}

			bothEmpty = false
		end

		xx = opTable[1]
		yy = opTable[2]
		xx2 = plTable[1]
		yy2 = plTable[2]

		if bothEmpty == true then
			autoCamera = true
		end

		--debugPrint(xx..' '..yy)
		--debugPrint(xx2..' '..yy2)
	end

	if n == 'Change Moving Camera Focus' then
		if v1 ~= '' then
			opponentFocus = v1
		end

		if v2 ~= ''  then
			playerFocus = v2
		end

		loadCamOffsets()
	end
end

function processValue(value, base)
	-- Remove "++" or "--" and get the numeric part
    local strippedValue = value:gsub("^%s*(.-)%s*$", "%1") -- Trim whitespace
    local numValue = strippedValue:gsub("^[%+%-]*", "") -- Remove leading ++ or --
    local number = tonumber(numValue)

    if not number then
        error("Could not convert value to number: " .. value)
    end

    if string.find(value, "++") then
        return base + number
    elseif string.find(value, "--") then
        return base - number
    else
        return number -- return the value as a number if no operators found
    end
end


opponentFocus = 'dad'
playerFocus = 'boyfriend'
ofsCam = "camGame"
initOfs = 15

function onUpdate()
	if getProperty("isDead") then
        return
    end
	
	ofs = initOfs * (0.9/getProperty(ofsCam..'.zoom'))

	followChars = getProperty('followCharsObj.visible')

	-- normally using getPropertyFromGroup wouldn't work for cameraPosition but I changed the getPropertyFromGroup function so now it does.

	if autoCamera == true then
		local oppCamOfs = getProperty(opponentFocus..'.cameraPosition')
		local plyCamOfs = getProperty(playerFocus..'.cameraPosition')

		local daXOfs = {150, -100}
		local daYOfs = {-100, -100}

		if getProperty(opponentFocus..'.flipMode') == true then
			daXOfs[1] = -100
			oppCamOfs[1] = - 1*oppCamOfs[1]
		end

		if getProperty(playerFocus..'.flipMode') == true then
			daXOfs[2] = 150
			plyCamOfs[1] = - 1*plyCamOfs[1]
		end

		if playerFocus == "gf" then
			daXOfs[2] = -50
			--daYOfs[2] = 0
			plyCamOfs[1] = - 1*plyCamOfs[1]
		end

		xx = getMidpointX(opponentFocus..'') + daXOfs[1] + oppCamOfs[1] + oppStgOfs[1]
		yy = getMidpointY(opponentFocus..'') + daYOfs[1] + oppCamOfs[2] + oppStgOfs[2]
		xx2 = getMidpointX(playerFocus..'') + daXOfs[2] - plyCamOfs[1] + plyStgOfs[1]
		yy2 = getMidpointY(playerFocus..'') + daYOfs[2] + plyCamOfs[2] + plyStgOfs[2]
	end

	if checkIdle(opponentFocus..'') == true and mustHitSection == false and followChars == true then
		dadIdle = true
		bfIdle = false
	
		if getProperty(opponentFocus..'.animation.curAnim.curFrame') < 4 then
			triggerEvent('Camera Follow Pos', xx, yy + 10)
		end

		if getProperty(opponentFocus..'.animation.curAnim.curFrame') >= 4 then
			triggerEvent('Camera Follow Pos', xx, yy)
		end
    end

    if checkIdle(playerFocus..'') == true and mustHitSection == true and followChars == true then
		bfIdle = true
		dadIdle = false

		if getProperty(playerFocus..'.animation.curAnim.curFrame')< 4 then
			triggerEvent('Camera Follow Pos', xx2, yy2 + 10)
		end

		if getProperty(playerFocus..'.animation.curAnim.curFrame') >= 4 then
			triggerEvent('Camera Follow Pos', xx2, yy2)
		end
    end	
end

function checkIdle(char)
	if getProperty(char..'.animation.curAnim.name') == 'idle' or getProperty(char..'.animation.curAnim.name') == 'danceRight' then
		return true
	end
end

shiftOnNotePress = true

function opponentNoteHit(id, note, noteType, isSustain)
	
	if mustHitSection == false and followChars == true and shiftOnNotePress == true then
        if note == 0 then
            triggerEvent('Camera Follow Pos', xx-ofs, yy)
        elseif note == 1 then
            triggerEvent('Camera Follow Pos', xx, yy+ofs)
        elseif note == 2 then
            triggerEvent('Camera Follow Pos', xx, yy-ofs)
        elseif note == 3 then
            triggerEvent('Camera Follow Pos', xx+ofs, yy)
        else
            triggerEvent('Camera Follow Pos', xx, yy)
        end
    end

	dadIdle = false
	bfIdle = false
end

function goodNoteHit(id, note, noteType, isSustain)
	if mustHitSection and followChars == true and shiftOnNotePress == true then
        if note == 0 then
            triggerEvent('Camera Follow Pos', xx2-ofs, yy2)
        elseif note == 1 then
            triggerEvent('Camera Follow Pos', xx2, yy2+ofs)
        elseif note == 2 then
            triggerEvent('Camera Follow Pos', xx2, yy2-ofs)
        elseif note == 3 then
            triggerEvent('Camera Follow Pos', xx2+ofs, yy2)
        else
            triggerEvent('Camera Follow Pos', xx2, yy2)
        end
    end

	dadIdle = false
	bfIdle = false
end

function loadCamOffsets()
	oppCamOfs = getProperty(opponentFocus..'.cameraPosition')
	plyCamOfs = getProperty(playerFocus..'.cameraPosition')
	oppStgOfs = getProperty('opponentCameraOffset')
	plyStgOfs = getProperty('boyfriendCameraOffset')
end

function daSnapCam(x, y)
	-- if isPsych or getProperty("cameraSystem") == "psych" then
	-- 	setProperty("camFollowPos.x", x)
	-- 	setProperty("camFollowPos.y", y)
	-- else
	-- 	snapCam(x,y)
	-- end

	cameraSnap("camGame", x, y)
end

function instantSnapCam(x, y)
	daSnapCam(x, y)
	triggerEvent("Camera Follow Pos", x, y)
end