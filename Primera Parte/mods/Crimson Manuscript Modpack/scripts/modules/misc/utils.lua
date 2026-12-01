-- UTILITIES. About time I made something like this

_G.hudStuff = {"healthBar", "scoreTxt", "iconP1", "iconP2", "timeBar", "timeTxt", "ratingsTxt"}
_G.ogStrumPos = {}
_G.charGhostActive = false
_G.charGhostScriptName = ""
_G.movingCamActive = false;
_G.movingCamScriptName = false;

_G.shakingObjects = {}

local __old_onTimerCompleted = onTimerCompleted

function onTimerCompleted(t, l, ll)
    -- utils logic
    if string.find(t, "ShakeTimer", 1, true) then
        local obj = string.gsub(t, "ShakeTimer", "")
        local data = _G.shakingObjects[obj]
        if data then
            if ll == 0 then
                setObjectPosition(obj, data.x, data.y)
                _G.shakingObjects[obj] = nil
            else
                local offsetX = math.random(-3 * data.intensity, 3 * data.intensity)
                local offsetY = math.random(-3 * data.intensity, 3 * data.intensity)
                setObjectPosition(obj, data.x + offsetX, data.y + offsetY)
            end
        end
    end

    -- forward to previous handler LAST
    if __old_onTimerCompleted then
        __old_onTimerCompleted(t, l, ll)
    end
end

_G.checkScripts = function()
    for _, value in pairs(getRunningScripts()) do
        if (string.match(value, "charGhost")) then
            charGhostActive = true
            charGhostScriptName = value
        end
    
        if (string.match(value, "cameraFollow")) then
            movingCamActive = true
            movingCamScriptName = value
        end

        if movingCamActive and charGhostActive then
            break
        end
    end
end

_G.initStrums = function()
    for i = 0, getProperty("strumLineNotes.length") - 1 do
        table.insert(ogStrumPos, {getPropertyFromGroup("strumLineNotes", i, "x"), getPropertyFromGroup("strumLineNotes", i, "y")})
    end
end
-- Thanks Ryiuu! Updated it to handle or statements now too
_G.multiSwitch = function(param, case_list)
    for _, case in ipairs(case_list) do
        for _, key in ipairs(case.keys) do
            if key == param then
                return case.action()
            end
        end
    end
    for _, case in ipairs(case_list) do
        if case.default then
            return case.action()
        end
    end
end

_G.addLibraries = function()
    addHaxeLibrary("BitmapData", "openfl.display")
    addHaxeLibrary("FunkinLua", "psychlua")
    addHaxeLibrary("LuaUtils", "psychlua")
	addHaxeLibrary("MusicBeatState", "backend")
    addHaxeLibrary("Paths", "backend")
end

_G.setObjectPosition = function(tag, x, y)
	setProperty(tag..".x", x)
	setProperty(tag..".y", y)
end

_G.split = function(pString, pPattern)
    local Table = {}  -- NOTE: use {n = 0} in Lua-5.0
    local fpat = "(.-)" .. pPattern
    local last_end = 1
    local s, e, cap = pString:find(fpat, 1)
    while s do
       if s ~= 1 or cap ~= "" then
      table.insert(Table,cap)
       end
       last_end = e+1
       s, e, cap = pString:find(fpat, last_end)
    end
    if last_end <= #pString then
       cap = pString:sub(last_end)
       table.insert(Table, cap)
    end
    return Table
 end
 
_G.firstToUpper = function(str)
    return (str:gsub("^%l", string.upper))
end

_G.upperCheck = function(str)
    if #str > 2 then
        return firstToUpper(str)
    end

    return string.upper(str)
end

_G.rgbToHex = function(rgb, factor)
    local hex = "#"
    if factor == "" or factor == nil then
        factor = 1
    end

    for i = 1, #rgb do
        local val = rgb[i] * factor
        hex = hex .. string.format("%02X", val)
    end

    return hex
end

_G.toHexAlpha = function(value)
	value = value * 255

    if value < 0 then value = 0 end
    if value > 255 then value = 255 end

    local hex = string.format("%02X", value)
    return hex
end

_G.interpolateColors = function(rgb1, rgb2, t)
    local r = rgb1[1] + (rgb2[1] - rgb1[1]) * t
    local g = rgb1[2] + (rgb2[2] - rgb1[2]) * t
    local b = rgb1[3] + (rgb2[3] - rgb1[3]) * t

    local interpolatedColor = { r, g, b }

    return interpolatedColor
end

_G.colorsAreEqual = function(c1, c2)
    return math.abs(c1[1] - c2[1]) < 0.01 and
           math.abs(c1[2] - c2[2]) < 0.01 and
           math.abs(c1[3] - c2[3]) < 0.01
end

_G.tablesAreEqual = function(t1, t2)
	if #t1 ~= #t2 then return false end
	for i = 1, #t1 do
		if t1[i] ~= t2[i] then
			return false
		end
	end
	return true
end

_G.hex = function(num)
    return string.format("%x", num)
end

_G.addLetterSpacing = function(original, spacing)
    local result = ""
    spacing = spacing or " " -- default to one space if none provided

    for i = 1, #original do
        result = result .. original:sub(i, i)
        if i < #original then
            result = result .. spacing
        end
    end

    return result
end

_G.tobool = function(value)
	if type(value) == "boolean" then
		return value
	elseif type(value) == "number" then
		return value ~= 0
	elseif type(value) == "string" then
		local lower = value:lower()
		return lower == "true" or lower == "1"
	end
	return false
end

-- Pretty much flipMode but softcoded
_G.switchCharacterSide = function(char)
    setProperty(char..".flipX", not getProperty(char..".flipX"))

    runHaxeCode([[
        import Reflect;
        import objects.Character.CharacterFileUtil;
        import tjson.TJSON as Json;

        var charString:String = "]]..char..[[";
        var char:Character;

        switch(charString){
            case "dad":
                char = dad;
            case "boyfriend", "bf":
                char = boyfriend;
            default:
                char = modchartCharacters.get(charString);
        }

        var characterPath:String = 'characters/' + char.curCharacter +'.json';
		var path:String = Paths.getPath(characterPath);

        final json:CharacterFile = Json.parse(File.getContent(path));

        char.flipAnims();

        for (key in char.animOffsets.keys()) {
            var offsets = char.animOffsets.get(key); // normal offsets
            var playerOffsets = char.animPlayerOffsets.get(key); // player-specific offsets

            char.addPlayerOffset(key, offsets[0], offsets[1]);
            char.addOffset(key, playerOffsets[0], playerOffsets[1]);
        }

        // Also swaps camera and position arrays
        var playerPosition:Array<Float> = CharacterFileUtil.getPlayerPosition(json);
        
        if (char.isPlayer){
            char.positionArray = json.position;
            char.playerPositionArray = playerPosition != null ? playerPosition : json.position;
           

            char.playerCameraPosition = json.player_camera_position != null ? json.player_camera_position : json.camera_position;
            char.cameraPosition = json.camera_position;
        }
        else{
            char.positionArray = playerPosition != null ? playerPosition : json.position;
            char.playerPositionArray = json.position;

            char.cameraPosition = json.player_camera_position != null ? json.player_camera_position : json.camera_position;
            char.playerCameraPosition = json.camera_position;
        }
      
        // Need to add a bit to keep it consistent with the + 150 and - 100 for the camera positions
        char.cameraPosition[0] = char.cameraPosition[0] * -1 - 250;
        char.playerCameraPosition[0] = char.playerCameraPosition[0] * -1 + 250;
    ]])
end


_G.doTweenShaderFloat = function(tag, var, shaderName, floatName, newFloat, duration, ease)
    duration = duration / playbackRate
	cancelTween(tag)

    runHaxeCode([[
		var originalTag = "]]..tag..[[";
		var tag = "tween_" + originalTag;
		var leShader = FunkinLua.getShader("]]..var..[[", "]]..shaderName..[[");
		var variables = MusicBeatState.getVariables();

		variables.set(tag, FlxTween.num(leShader.getFloat("]]..floatName..[["), ]]..newFloat..[[, ]]..duration..[[, {ease: FlxEase.]]..ease..[[,
				onComplete: function(twn:FlxTween) {
					variables.remove(tag);
					if (game != null) game.callOnLuas('onTweenCompleted', [originalTag, "]]..var..[["]);
				}
			}, function(num){
				leShader.setFloat("]]..floatName..[[", num); 
			}
		)); 
    ]]);
end

_G.doTweenShaderFloatArray = function(tag, var, shaderName, floatName, newArray, duration, ease)
    duration = duration / playbackRate
    cancelTween(tag)

    -- convert Lua table into Haxe array literal
    local arr = "["
    for i = 1, #newArray do
        arr = arr .. tostring(newArray[i])
        if i < #newArray then arr = arr .. ", " end
    end
    arr = arr .. "]"

    runHaxeCode([[
        var originalTag = "]]..tag..[[";
        var tag = "tween_" + originalTag;
        var leShader = FunkinLua.getShader("]]..var..[[", "]]..shaderName..[[");

        var variables = MusicBeatState.getVariables();

        var oldArr:Array<Float> = leShader.getFloatArray("]]..floatName..[[");
        if (oldArr == null) oldArr = [];

        var targetArr:Array<Float> = ]]..arr..[[;
        var n = targetArr.length;

        // normalize lengths
        if (oldArr.length != n) {
            var tmp:Array<Float> = [];
            for (i in 0...n) tmp.push(i < oldArr.length ? oldArr[i] : 0);
            oldArr = tmp;
        }

        variables.set(tag, FlxTween.num(0, 1, ]]..duration..[[, {ease: FlxEase.]]..ease..[[,
            onComplete: function(twn:FlxTween) {
                variables.remove(tag);
                if (game != null) game.callOnLuas('onTweenCompleted', [originalTag, "]]..var..[["]);
            }
        }, function(p:Float) {
            var now:Array<Float> = [];
            for (i in 0...n) {
                var a = oldArr[i];
                var b = targetArr[i];
                now.push(a + (b - a) * p);
            }
            leShader.setFloatArray("]]..floatName..[[", now);
        }));
    ]]);
end



_G.doTweenShaderInt = function(tag, var, shaderName, intName, newInt, duration, ease)
    duration = duration / playbackRate
	cancelTween(tag)

    runHaxeCode([[
		var originalTag = "]]..tag..[[";
		var tag = "tween_" + originalTag;
		var leShader = FunkinLua.getShader("]]..var..[[", "]]..shaderName..[[");
		var variables = MusicBeatState.getVariables();

		variables.set(tag, FlxTween.num(leShader.getInt("]]..intName..[["), ]]..newInt..[[, ]]..duration..[[, {ease: FlxEase.]]..ease..[[,
				onComplete: function(twn:FlxTween) {
					variables.remove(tag);
					if (game != null) game.callOnLuas('onTweenCompleted', [originalTag, "]]..var..[["]);
				}
			}, function(num){
				leShader.setInt("]]..intName..[[", num); 
			}
		)); 
    ]]);
end

_G.getObjectCenter = function(tag, field)
    if field == "x" then
        return getProperty(tag .. ".x") + getProperty(tag .. ".width") / 2
    elseif field == "y" then
        return getProperty(tag .. ".y") + getProperty(tag .. ".height") / 2
    end
end

_G.changeNotesAndTextures = function(skin, startNdx, endNdx)
    if startNdx == nil or startNdx == "" then
        startNdx = 0     
    end

    if endNdx == nil or endNdx == "" then
        endNdx = 7
    end

    for i = startNdx, endNdx do
        cancelTween("Strum" .. i .. "360")

        setPropertyFromGroup("strumLineNotes", i, "angle", 0)
        setPropertyFromGroup("strumLineNotes", i, "texture", skin)
        noteTweenAngle("Strum" .. i .. "360", i, 360, (stepCrochet * 4) / 1000, "cubeout")
    end

    local notesLength = getProperty("notes.length")
   

    for i = 0, notesLength - 1 do
        local extraCondition = true

        if startNdx == 0 and endNdx == 3 then
            extraCondition = not getPropertyFromGroup("notes", i, "mustPress")
        end

        if startNdx == 4 and endNdx == 7 then
            extraCondition = getPropertyFromGroup("notes", i, "mustPress")
        end

        if extraCondition then
            local currentSkin =  getPropertyFromGroup("notes", i, "texture")
            
            if currentSkin == "ourple" and (skin ~= "ourple") then
                local noteIsSustain = getPropertyFromGroup("notes", i, "isSustainNote")
                local animationName = getPropertyFromGroup("notes", i, "animation.name")
    
                if noteIsSustain and string.match(animationName, "end") then
                    local offsetX = getPropertyFromGroup("notes", i, "offsetX")
                    setPropertyFromGroup("notes", i, "offsetX", offsetX + 12)
                end
            end

            setPropertyFromGroup("notes", i, "texture", skin)
            
            if skin == "ourple" then
                local noteIsSustain = getPropertyFromGroup("notes", i, "isSustainNote")
                local animationName = getPropertyFromGroup("notes", i, "animation.name")
    
                if noteIsSustain and string.match(animationName, "end") then
                    local offsetX = getPropertyFromGroup("notes", i, "offsetX")
                    setPropertyFromGroup("notes", i, "offsetX", offsetX - 12)
                end
            end
        end

    end
end

_G.extractNumberOrFallback = function(s, fallback)
    local n = tonumber(s:match("(%d+)$"))
    return n or fallback
end

_G.shakeObject = function(obj, duration, intensity)
    _G.shakingObjects[obj] = {
        x = getProperty(obj .. ".x"),
        y = getProperty(obj .. ".y"),
        intensity = intensity
    }
    runTimer(obj .. "ShakeTimer", 0.01, math.floor(duration / 0.01))
end

