--[[
	CREDITS: 
		- BombasticTom: Did most of the code
		- Ryiuu: adapted the code to work on the betadciu engine + dtypes

	OG CREDITS:
		- ShadowMario: made a multi-character script (from which I took animation offset)
		- Superpowers04: Helped with optimizing some code
		- MorenoTheCappuccinoChugger: Helped with note syncing (previous version on my youtube channel was off-sync)
--]]

animationsList = {}

texture = 'mm'

local defaultstrumy
local noteoffset
local isStrummin = false

function makeAnimationList()
	animationsList[0] = 'keyArrow' -- idle
	animationsList[1] = 'keyConfirm' -- key confirmed
	animationsList[2] = 'keyPressed' -- key miss
end

offsets = {};

function makeOffsets(object)
	offsets[0] = {x=36, y=36}
	offsets[1] = {x=53, y=59}
	offsets[2] = {x=15, y=17}
end

daStrumX = {150, 245, 340, 435} 
function onCreatePost()
	safeZoneOffset = getPropertyFromClass('Conductor', 'safeZoneOffset') / 10

	defaultstrumy = 570
	noteoffset = -550
	-- for i = 0,7 do
    -- setPropertyFromGroup('strumLineNotes', i, 'scale.x', 0.6)
	-- setPropertyFromGroup('strumLineNotes', i, 'scale.y', 0.6)
	-- end
	-- for i = 0,3 do
	-- 	setPropertyFromGroup('strumLineNotes', i, 'x', 150 + (95 * (i % 4)))
	-- end
	-- for i = 4,7 do
	-- 	setPropertyFromGroup('strumLineNotes', i, 'x', 720 + (95 * (i % 4)))
	-- end
	if not downscroll then
		defaultstrumy = 45
		noteoffset = 0
	end

	directions = {'left', 'down', 'up', 'right'}
	makeAnimationList()
	makeOffsets()

	for i=1, #directions do
		makeAnimatedLuaSprite('strum'..directions[i], 'notes/'..texture, 440 + (95 * (i-1 % 4)), defaultstrumy - 100)
		--table.insert(daStrumX, getProperty('strum'..directions[i]..'.x'))
		if not downscroll then
			setProperty('strum'..directions[i]..'.y', defaultstrumy+100)
		end		

		addAnimationByPrefix('strum'..directions[i], 'keyConfirm', directions[i]..' confirm', 24, false)
		addAnimationByPrefix('strum'..directions[i], 'keyPressed', directions[i]..' press', 24, false)
		addAnimationByPrefix('strum'..directions[i], 'keyArrow', 'arrow'..directions[i]:upper(), 24, false)

		setObjectCamera('strum'..directions[i], 'camHUD')
		scaleObject('strum'..directions[i], 0.7, 0.7)
		
		setProperty('strum'..directions[i]..'.alpha', 0)
		--setProperty('strum'..directions[i]..'.x', getProperty('strum'..directions[i]..'.x')-150)
		
		addLuaSprite('strum'..directions[i])

		playAnimation('strum'..directions[i], 0, true)
	end
end

function playAnimation(character, animId, forced) -- thank you shadowmario :evil:
	-- 0 = keyArrow
	-- 1 = keyConfirm
	-- 2 = keyPressed
	animName = animationsList[animId]

	objectPlayAnimation(character, animName, forced); -- this part is easily broke if you use objectPlayAnim (I have no idea why its like this)
	
	setProperty(character..'.offset.x', offsets[animId].x);
	setProperty(character..'.offset.y', offsets[animId].y);
	
	if animId == 1 then
		runTimer('stopanim'..character, 0.1)
	end
end

function onTimerCompleted(tag)
	if(string.sub(tag,1,8) == "stopanim") then
        playAnimation(string.sub(tag,9), 0, true)
    end
end

local direcnote = {'singLEFT', 'singDOWN', 'singUP', 'singRIGHT'}
function onUpdatePost()
    songPosition = getSongPosition()

	for i=0, getProperty('notes.length')-1 do
		if getPropertyFromGroup('notes', i, 'noteType') == 'D Type 6 Note' then
			if not isStrummin then
				return
			end

			noteX = getPropertyFromGroup('notes', i, 'x');
			noteY = getPropertyFromGroup('notes', i, 'y');

			setPropertyFromGroup('notes', i, 'ignoreNote', true)	

			hitbox = 25;
			isSustainNote = getPropertyFromGroup('notes', i, 'isSustainNote');
			dType = 6
			
			noteData = getPropertyFromGroup('notes', i, 'noteData');
			
			strumY = getProperty('strum'..directions[noteData + 1]..'.y')	

			local noteStrumTime = getPropertyFromGroup('notes', i, 'strumTime')
			local canBeHit = getPropertyFromGroup('notes', i, 'canBeHit')
			if canBeHit == true then
				setPropertyFromGroup('notes', i, 'canBeHit', false)--method to avoid the anti mashing system
			end

			noteX = getProperty('strum'..directions[noteData + 1]..'.x')
			if downscroll then
				noteY = (noteY - strumY - noteoffset - offsets[0].x)
			else
				noteY = (noteY + noteoffset + offsets[0].x)
			end

			if isSustainNote then
				noteX = noteX + 35;
				--noteY = noteY
			end
			
			setPropertyFromGroup('notes', i, 'x', noteX+5)
			setPropertyFromGroup('notes', i, 'y', noteY)
			
			-- if noteData == 0 then
			-- 	setPropertyFromGroup('notes', i, 'alpha', getProperty('strumleft.alpha'))
			-- elseif noteData == 1 then
			-- 	setPropertyFromGroup('notes', i, 'alpha', getProperty('strumdown.alpha'))
			-- elseif noteData == 2 then
			-- 	setPropertyFromGroup('notes', i, 'alpha', getProperty('strumup.alpha'))
			-- elseif noteData == 3 then
			-- 	setPropertyFromGroup('notes', i, 'alpha', getProperty('strumright.alpha'))
			-- end

			local hitMult = 1
			if isSustainNote then
				hitMult = 0.5
			end

			--setPropertyFromGroup('notes', i, 'scale.x', 0.55)
			--setPropertyFromGroup('notes', i, 'scale.y', 0.55)

			-- setPropertyFromGroup('notes', i, 'alpha', getProperty('strum'..directions[noteData + 1]..'.alpha'))	
			
            if (noteStrumTime > songPosition - safeZoneOffset and noteStrumTime < songPosition + (safeZoneOffset * hitMult)) then
                callOnLuas('opponentNoteHit',{i, noteData, "D Type 6 Note", isSustainNote, dType}, true)
				playAnimation('strum'..directions[noteData+1], 1, false)
				removeFromGroup('notes', i)
			end
			
		end
	end
end

function tobool(val)
	if val=='true' then
		return true
	else
		return false
	end
end

function onEvent(n, v1, v2)
	if n == '3rdstrum' then
		isStrummin = tobool(v1)
		if tobool(v1) then
			for i = 0,3 do
				noteTweenX('lessgoe'..i, i, daStrumX[i+1]-150, 1, "circInOut")
			end
			for i = 4,7 do
				noteTweenX('lessgoa'..i, i, 870 + (95 * (i % 4)), 1, "circInOut")
			end
			for strum = 1, #directions do
				doTweenX('strumTweening'..strum,'strum'..directions[strum],daStrumX[strum],1,"circInOut")

				doTweenY('strumTweening'..strum, 'strum'..directions[strum], defaultstrumy, 0.35 + 0.1*strum, 'quadInOut')
				doTweenAlpha('strumAlphaTweening'..strum, 'strum'..directions[strum], 1, 0.35 + 0.05*strum, 'easeInOut')
			end
		else
			for strum = 1, #directions do
				doTweenX('strumTweening'..strum, 'strum'..directions[strum],getProperty('strum'..directions[strum]..'.x')-420,1,"circOut")
				doTweenY('strumTweening'..strum, 'strum'..directions[strum], defaultstrumy, 0.35 + 0.1*strum, 'quadInOut')
				doTweenAlpha('strumAlphaTweening'..strum, 'strum'..directions[strum], 1, 0.35 + 0.05*strum, 'easeInOut')
			end
		end
	end
end