function onCreate()
    speakers = {}
    checkAllChars()
end

function onCreatePost()
    firstCheck()
end

function onUpdatePost()
    checkAllChars()
end

function onDestroy()
    local characters = charCheck()
    for _, char in ipairs(characters) do
        local curCharacter = getProperty(char .. ".curCharacter")
        local speakerName = char .. "Speaker"
        setProperty(speakerName .. ".visible", false)
    end
    objects = {}
end

function onEvent(n, v1, v2)
    if n == "Change Character" and v2 == "blant-speaker" then
        if not speakers[v1] then
            createSpeakerForCharacter(v1)
        else
            triggerEvent("Change Character", v1 .. "Speaker", "blant-speaker-speaker")
        end
        adjustSpeakerOrder(v1)
    end
end

function firstCheck()
    local characters = charCheck()
    for _, char in ipairs(characters) do
        local curCharacter = getProperty(char .. ".curCharacter")
        local speakerName = char .. "Speaker"
        if curCharacter == "blant-speaker" then
            adjustSpeakerOrder(char)
        end
    end
end

function checkAllChars()
    local characters = charCheck()
    for _, char in ipairs(characters) do
        local curCharacter = getProperty(char .. ".curCharacter")
        local speakerName = char .. "Speaker"
        if curCharacter == "blant-speaker" then
            if not speakers[char] then
                createSpeakerForCharacter(char)
            end
            setProperty(speakerName .. ".alpha", getProperty(char .. ".alpha"))
            setProperty(speakerName .. ".visible", getProperty(char .. ".visible"))
            setProperty(speakerName .. ".color", getProperty(char .. ".color"))
            adjustSpeakerPropertiesForCharacter(char)
        elseif speakers[char] then
            setProperty(speakerName .. ".visible", false)
        end
    end
end

function charCheck()
    runHaxeCode([[
        setVar("daModchartCharacters", game.modchartCharacters.keys());
    ]])
    local allCharacters = {'boyfriend', 'gf', 'dad'}
    local daModchartCharacters = getProperty("daModchartCharacters")
    if #daModchartCharacters >= 1 then
        for i = 1, #daModchartCharacters do
            table.insert(allCharacters, daModchartCharacters[i])
        end
    end
    return allCharacters
end

function createSpeakerForCharacter(char)
    local speakerName = char .. "Speaker"
    speakers[char] = true
    makeLuaCharacter(speakerName, "blant-speaker-speaker", getProperty(char .. ".isPlayer"), getProperty(char .. ".flippedMode"))
    setScrollFactor(speakerName, 1, 1)
    setObjectOrder(speakerName, getObjectOrder(char))
    setObjectOrder(char, getObjectOrder(char) - 1)
end

function adjustSpeakerPropertiesForCharacter(char)
    local speakerName = char .. "Speaker"
    if not speakers[char] then return end
    local charPos = {getProperty(char .. ".x"), getProperty(char .. ".y")}
    local charScale = {getProperty(char .. ".scale.x"), getProperty(char .. ".scale.y")}
    local baseXOffset = 345
    local baseYOffset = 10
    local scaleX = charScale[1]
    local scaleY = charScale[2]
    local adjustedX = charPos[1] - baseXOffset * scaleX
    local adjustedY = charPos[2] + baseYOffset * scaleY
    setObjectPosition(speakerName, adjustedX, adjustedY)
    scaleObject(speakerName, charScale[1], charScale[2])
end

function setObjectPosition(obj, x, y)
    setProperty(obj .. ".x", x)
    setProperty(obj .. ".y", y)
end

function adjustSpeakerOrder(char)
    local speakerName = char .. "Speaker"
    setObjectOrder(speakerName, getObjectOrder(char))
    setObjectOrder(char, getObjectOrder(char) - 1)
end
