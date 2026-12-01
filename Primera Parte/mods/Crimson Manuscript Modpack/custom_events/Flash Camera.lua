function onEvent(n,v1,v2, v3)
	if n == 'Flash Camera' then
		local cam = "camGame"
		local color = "FFFFFF"
		local time = 1

		if v1 ~= "" then
			cam = v1
		end

		if v2 ~= "" then
			color = v2
		end

		if v3 ~= nil and #v3 > 0 then
			time = tonumber(v3)
		end
		
		cameraFlash(cam, color, time, true)
	end
end