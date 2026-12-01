-- the definitive version this time... is what I would say but I'm probably gonna find something wrong and update it again
xx = 650
yy = 500
xx2 = 1000
yy2 = 550

ofs = 20
initOfs = 20
followChars = true
bfIdle = false
dadIdle = false
ofsCam = "camGame"

oppCamOfs = {}
plyCamOfs = {}
oppStgOfs = {}
plyStgOfs = {}

widthOfs = 1280
heightOfs = 720

function onCreate()
	setVar("followChars", followChars)
	loadCamOffsets()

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
		if mustHitSection == true then
			triggerEvent('Camera Follow Pos', xx2, yy2)
		else
			triggerEvent('Camera Follow Pos', xx, yy)
		end	
	end
end

autoCamera = false
autoY = false

function onEvent(n, v1, v2)
	if n == 'Print Moving Camera Pos' then
		debugPrint('xx: '..xx..' yy: '..yy)
		debugPrint('xx2: '..xx2..' yy2: '..yy2)
	end

	if n == 'Change Moving Camera Ofs' then
		ofs = v1
		initOfs = v1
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
		
		else
			instantSnapCam(v1, v2)
		end
	end

	if n == 'Change Moving Camera Pos' then
		autoCamera = false
		autoY = false

		local opTable = {}
		local plTable = {}

		loadCamOffsets()

		if v1 ~= nil then
			for val in string.gmatch(v1, "[^%s]+") do
				table.insert(opTable, val)	
			end
		end

		if v2 ~= nil then
			for val in string.gmatch(v2, "[^%s]+") do
				table.insert(plTable, val)	
			end
		end

		if #opTable == 2 then
			if string.match(opTable[1], "%+") or string.match(opTable[1], "%-") then
				opTable[1] = xx + tonumber(opTable[1])
			end

			if string.match(opTable[2], "%+") or string.match(opTable[2], "%-") then
				opTable[2] = yy + tonumber(opTable[2])
			end
		end

		if #plTable == 2 then
			if string.match(plTable[1], "%+") or string.match(plTable[1], "%-") then
				plTable[1] = xx2 + tonumber(plTable[1])
			end

			if string.match(plTable[2], "%+") or string.match(plTable[2], "%-") then
				plTable[2] = yy2 + tonumber(plTable[2])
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

		if v1 == 'auto Y' then
			opTable = {xx, yy}
			plTable = {xx2, yy2}
			autoCamera = false
			autoY = true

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

	if n == 'Change Ofs Camera' then
		if v1 ~= "" then
			ofsCam = v1
		else
			ofsCam = 'camGame'
		end
	end
end

opponentFocus = 'dad'
playerFocus = 'boyfriend'

function onUpdate()
	if getProperty("isDead") then
        return
    end
	
	if getProperty("isDead") == false then
		ofs = initOfs * (0.9/getProperty(ofsCam..'.zoom'))

		followChars = getProperty('followChars')

		-- normally using getPropertyFromGroup wouldn't work for cameraPosition but I changed the getPropertyFromGroup function so now it does.
		currentX = xx
		currentX2 = xx2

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

		if autoY == true then
			local oppCamOfs = getProperty(opponentFocus..'.cameraPosition')
			local plyCamOfs = getProperty(playerFocus..'.cameraPosition')

			yy = getMidpointY(opponentFocus..'') - 100 + oppCamOfs[2] + oppStgOfs[2]
			yy2 = getMidpointY(playerFocus..'') - 100 + plyCamOfs[2] + plyStgOfs[2]
		end

		if camTarget == 'opponent' and checkIdle(opponentFocus..'') == true and followChars == true then--just to ignore the musthit.
			dadIdle = true
			bfIdle = false
		
			if getProperty(opponentFocus..'.animation.curAnim.curFrame') < 4 then
				triggerEvent('Camera Follow Pos', xx, yy + 10)
			end

			if getProperty(opponentFocus..'.animation.curAnim.curFrame') >= 4 then
				triggerEvent('Camera Follow Pos', xx, yy)
			end
		elseif checkIdle(opponentFocus..'') == true and mustHitSection == false and followChars == true and camTarget == '' then
			dadIdle = true
			bfIdle = false
		
			if getProperty(opponentFocus..'.animation.curAnim.curFrame') < 4 then
				triggerEvent('Camera Follow Pos', xx, yy + 10)
			end

			if getProperty(opponentFocus..'.animation.curAnim.curFrame') >= 4 then
				triggerEvent('Camera Follow Pos', xx, yy)
			end
		end

		if camTarget == 'player' and checkIdle(playerFocus..'') == true and followChars == true then--just to ignore the musthit.
			bfIdle = true
			dadIdle = false

			if getProperty(playerFocus..'.animation.curAnim.curFrame')< 4 then
				triggerEvent('Camera Follow Pos', xx2, yy2 + 10)
			end

			if getProperty(playerFocus..'.animation.curAnim.curFrame') >= 4 then
				triggerEvent('Camera Follow Pos', xx2, yy2)
			end
		elseif checkIdle(playerFocus..'') == true and mustHitSection == true and followChars == true and camTarget == '' then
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
end

function checkIdle(char)
	if getProperty(char..'.animation.curAnim.name') == 'idle' or getProperty(char..'.animation.curAnim.name') == 'danceRight' then
		return true
	end
end

shiftOnNotePress = true
camTarget = ''

function opponentNoteHit(id, note, noteType, isSustain)
	
	if camTarget == 'opponent' and followChars == true and shiftOnNotePress == true then
		local noteval = note
		if note == 4 then
			noteval = 2
		elseif note >= 5 then
			noteval = noteval - 5 
		end

		if noteval == 0 then
            triggerEvent('Camera Follow Pos', xx-ofs, yy)
        elseif noteval == 1 then
            triggerEvent('Camera Follow Pos', xx, yy+ofs)
        elseif noteval == 2 then
            triggerEvent('Camera Follow Pos', xx, yy-ofs)
        elseif noteval == 3 then
            triggerEvent('Camera Follow Pos', xx+ofs, yy)
        else
            triggerEvent('Camera Follow Pos', xx, yy)
        end
	elseif camTarget ~= 'opponent' and camTarget ~= 'player' and mustHitSection == false and followChars == true and shiftOnNotePress == true then
		local noteval = note
		if note == 4 then
			noteval = 2
		elseif note >= 5 then
			noteval = noteval - 5 
		end

        if noteval == 0 then
            triggerEvent('Camera Follow Pos', xx-ofs, yy)
        elseif noteval == 1 then
            triggerEvent('Camera Follow Pos', xx, yy+ofs)
        elseif noteval == 2 then
            triggerEvent('Camera Follow Pos', xx, yy-ofs)
        elseif noteval == 3 then
            triggerEvent('Camera Follow Pos', xx+ofs, yy)
        else
            triggerEvent('Camera Follow Pos', xx, yy)
        end
    end

	dadIdle = false
	bfIdle = false
end

function luaStrumNoteHit(i, note, noteType, isSustain, dType)
	if camTarget == 'opponent' and followChars == true and shiftOnNotePress == true then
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
	elseif camTarget ~= 'opponent' and camTarget ~= 'player' and mustHitSection == false and followChars == true and shiftOnNotePress == true then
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
	if camTarget == 'player' and followChars == true and shiftOnNotePress == true then
		local noteval = note
		if note == 4 then
			noteval = 2
		elseif note >= 5 then
			noteval = noteval - 5 
		end

		if noteval == 0 then
            triggerEvent('Camera Follow Pos', xx2-ofs, yy2)
        elseif noteval == 1 then
            triggerEvent('Camera Follow Pos', xx2, yy2+ofs)
        elseif noteval == 2 then
            triggerEvent('Camera Follow Pos', xx2, yy2-ofs)
        elseif noteval == 3 then
            triggerEvent('Camera Follow Pos', xx2+ofs, yy2)
        else
            triggerEvent('Camera Follow Pos', xx2, yy2)
        end
	elseif camTarget ~= 'player' and camTarget ~= 'opponent' and mustHitSection and followChars == true and shiftOnNotePress == true then
		local noteval = note
		if note == 4 then
			noteval = 2
		elseif note >= 5 then
			noteval = noteval - 5 
		end

        if noteval == 0 then
            triggerEvent('Camera Follow Pos', xx2-ofs, yy2)
        elseif noteval == 1 then
            triggerEvent('Camera Follow Pos', xx2, yy2+ofs)
        elseif noteval == 2 then
            triggerEvent('Camera Follow Pos', xx2, yy2-ofs)
        elseif noteval == 3 then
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
	if isPsych or getProperty("cameraSystem") == "psych" then
		setProperty("camFollowPos.x", x)
		setProperty("camFollowPos.y", y)
	else
		snapCam(x,y)
	end
end

function instantSnapCam(x, y)
	daSnapCam(x, y)
	triggerEvent("Camera Follow Pos", x, y)
end

function onGameOver()--i love this game.
    print('Closing '..fileName().."...")
    closeLuaScript("data/"..songPath.."/"..fileName(), false)
end

function fileName()
    local str = debug.getinfo(2, "S").source:sub(2)
    return str:match("^.*/(.*).lua$") or str
end