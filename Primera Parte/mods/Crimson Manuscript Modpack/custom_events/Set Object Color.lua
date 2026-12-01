opponentFocus = "dad"
playerFocus = "boyfriend"

function onEvent(name,value1,value2)
    if name == "Set Object Color" then
		local color = ''
		if not (string.match(value2, '0xFF')) then
			color = '0xFF'..value2
		end
		
		if value1 == 'healthbarOpponent' then
			setHealthBarColors(color, rgbToHex(getProperty(playerFocus..".healthColorArray")))
		elseif value1 == 'healthbarPlayer' then
			setHealthBarColors(rgbToHex(getProperty(opponentFocus..".healthColorArray")), color)
		else
			setProperty(value1..'.color', getColorFromHex(color))

			if getProperty(value1..'.curCharacter') ~= value1..'.curCharacter' then -- checks for characters
				setProperty(value1..'.curColor', getColorFromHex(color))
			end
		end
    end
end

function rgbToHex(rgb, factor)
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