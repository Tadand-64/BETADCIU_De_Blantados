tweenEase = "sineInOut"

function onEvent(name,value1,value2, value3)

    if name == "Set Cam Zoom" then
		cancelTween("camz")
		onTweenCompleted("camz")

		if value1 ~= "" then
			if value2 == '' or tonumber(value2) == 0 then
				setProperty("defaultCamZoom", value1)

				if tonumber(value2) == 0 then
					setProperty("camGame.zoom", value1)
				end
			else
				doTweenZoom('camz','camGame',tonumber(value1),tonumber(value2), (value3 ~= nil and #value3 > 1 and value3 or tweenEase))
			end
		end
    end

	if name == "Change Set Cam Zoom Ease" then
		tweenEase = value1;
	end

	-- Blank Event Support
	if name == "Blank Event" then
		if value1 == "Change Set Cam Zoom Ease" or value1 == "change scz ease" then
			tweenEase = value2;
		end
	end
end

function onTweenCompleted(name)
	if name == 'camz' then
      	 setProperty("defaultCamZoom",getProperty('camGame.zoom')) 
	end
end