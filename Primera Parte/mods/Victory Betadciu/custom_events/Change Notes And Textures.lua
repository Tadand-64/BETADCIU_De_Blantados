--simple event to change da notes, script made by ryiuu

function onEvent(eventName, value1, value2)
    if eventName == "Change Notes And Textures" then
        changeNotesAndTextures(value1,value2)
    end
end

function changeNotesAndTextures(skin,whotochange)
    local noteskinshit = "NOTE_assets"
    
    if skin ~= nil or skin ~= "" then noteskinshit = skin end

    --note receptor
    if whotochange == '' or whotochange == nil then
        for i = 0,7 do            
            cancelTween("notetweenAngle"..i)
            setPropertyFromGroup('strumLineNotes', i, 'texture', noteskinshit)
            cancelTween(i.."Angle")
            setProperty(i..".angle", 0)
            noteTweenAngle(i.."Angle", i, 360, (stepCrochet*4/1000), "quintout")
        end
    elseif whotochange == "opponent" then
        for i = 0,3 do
            cancelTween("notetweenAngle"..i)
            setPropertyFromGroup('strumLineNotes', i, 'texture', noteskinshit)
            cancelTween(i.."Angle")
            setProperty(i..".angle", 0)
            noteTweenAngle(i.."Angle", i, 360, (stepCrochet*4/1000), "quintout")
        end
    elseif whotochange == "player" then
        for i = 4,7 do
            cancelTween("notetweenAngle"..i)
            setPropertyFromGroup('strumLineNotes', i, 'texture', noteskinshit)
            cancelTween(i.."Angle")
            setProperty(i..".angle", 0)
            noteTweenAngle(i.."Angle", i, 360, (stepCrochet*4/1000), "quintout")
        end
    end

	local daSection = curSection

	if daSection % 2 == 1 then -- in case the event moves back 1
		daSection = curSection + 1
	end


	for i = 0,70 do
		if getPropertyFromGroup('notes', i, 'noteSection') == daSection then
			setPropertyFromGroup('notes', i, 'texture', noteskinshit)
		end
	end
end
