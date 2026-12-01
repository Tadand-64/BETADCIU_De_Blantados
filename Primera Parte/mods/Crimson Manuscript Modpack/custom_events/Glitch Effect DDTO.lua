
local staticActive = false
local shaderTime = 0

function onCreate()
	if shadersEnabled then
		initLuaShader("StaticShaderDDTO")

		addHaxeLibrary("FunkinLua", "psychlua")
		addHaxeLibrary("LuaUtils", "psychlua")
		addHaxeLibrary("MusicBeatState", "backend")
	end
end

function onUpdatePost(el)
	if staticActive then
		shaderTime = shaderTime + el
    	setShaderFloat("camGame", "iTime", shaderTime, "StaticShaderDDTO")
	end
end

function onEvent(n, v1, v2)
	  if n == "Glitch Effect DDTO" then
		onTimerCompleted("removeStaticDDTO")
		
        local val1 = tonumber(v1)

		if val1 == nil or val1 ~= val1 then
			val1 = 0.5
		end

		funnyGlitch(val1, v2)
    end
end

function funnyGlitch(duration, sound)
	if sound ~= nil and #sound > 0 then
		playSound(sound)
	end

	-- Don't do anything if the user decided to be funny
	if (not shadersEnabled or duration <= 0) then
		return;
	end
		
	setCameraShader("camGame", "StaticShaderDDTO", true)
	staticActive = true

	setShaderFloat("camGame", "staticAlpha", 0, "StaticShaderDDTO")
	doTweenShaderFloat("staticAlphaTweenDDTO", "camGame", "StaticShaderDDTO", "staticAlpha", 1, duration, "circout");

	runTimer("removeStaticDDTO", duration);
end

function onTimerCompleted(t)
	if t == "removeStaticDDTO" then
		removeCameraShader("camGame", "StaticShaderDDTO")
		staticActive = false
	end
end

function doTweenShaderFloat(tag, var, shaderName, floatName, newFloat, duration, ease)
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