function onCreate()
    checkAllChars()
end

local charName = 'caine-d'


function onUpdatePost()
    checkAllChars()
end

function onUpdate(elapsed)
	local currentBeat = (songPos / 1000)*(bpm/60)

	if getProperty(daChar..'.curCharacter') == charName then
		setProperty(daChar..'.y', ogY + 60 * math.cos((currentBeat/8 + 1*0.25) * math.pi))
	end
end

ogY = 0

function onEvent(n, v1, v2)
    if n == "Change Character" then
        -- If a character changes to "blantad-speaker", create a new speaker
        if v2 == charName then
			ogY = getProperty(daChar..'dad.y')
		end
    end
end

function checkAllChars()
    local characters = charCheck()

    for _, char in ipairs(characters) do
        local curCharacter = getProperty(char .. ".curCharacter")
        if curCharacter == charName then
			daChar = char
		end
    end
end

function charCheck()
    daModchartCharacters = getMapKeys('modchartCharacters')
    local allCharacters = {'boyfriend', 'gf', 'dad'}

    if #daModchartCharacters >= 1 then
        for i = 1, #daModchartCharacters do
            table.insert(allCharacters, daModchartCharacters[i])
        end
    end

    return allCharacters
end
