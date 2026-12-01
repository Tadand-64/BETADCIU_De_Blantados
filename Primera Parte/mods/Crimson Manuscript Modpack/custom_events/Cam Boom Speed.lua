boomSpeed = 0
boomMult = 0
songEnded = false

function onCreate()
	setVar("hudBoom", true)
	setVar("gameBoom", true)
end

function onEvent(n,v1,v2)
	if n == "Cam Boom Speed" then
		boomSpeed = tonumber(v1)
		boomMult = tonumber(v2)
	end
end

function onBeatHit()
	if not songEnded and boomSpeed > 0 and boomMult > 0 then
		if curBeat % boomSpeed == 0 then
			if getVar("gameBoom") then
				setProperty("camGame.zoom", getProperty("camGame.zoom") + 0.015 * boomMult)
			end
	
			if getVar("hudBoom") then
				setProperty("camHUD.zoom",getProperty("camHUD.zoom") +0.03 * boomMult);
			end
		end	
	end
end

function onEndSong()
	songEnded = true
	return Function_Continue;
end