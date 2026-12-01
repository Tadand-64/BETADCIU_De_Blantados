function onCreate()
	makeLuaSprite('darkOverlay', '', -screenWidth * getProperty("camGame.zoom"), -screenHeight * getProperty("camGame.zoom"))
	makeGraphic('darkOverlay', screenWidth * 3, screenHeight * 3, "000000")
	setProperty('darkOverlay.alpha', 0)
	setScrollFactor('darkOverlay', 0, 0)
	addLuaSprite('darkOverlay', false)
end

function onEvent(n, v1, v2, v3)
    if n == 'Screen in Darkness' then
        local val1 = tonumber(v1) or 0
        local val2 = tonumber(v2) or 0

        if val1 >= 1 then
            val1 = 1
        end

        cancelTweensOf("darkOverlay")

        if val2 == 0 then
            setProperty("darkOverlay.alpha", val1)
        else
            doTweenAlpha("darkOverlayAlpha", "darkOverlay", val1, val2, "linear")
        end
        
        setObjectCamera("darkOverlay", (v3 and #v3 > 0) and v3 or "hud")
    end
end
