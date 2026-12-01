function opponentNoteHit()
	if getProperty('dad.curCharacter') == 'tord-in-bot-angry' then
		triggerEvent('Screen Shake', '0.3, 0.002', '0.3, 0.001');
		setProperty("health", getProperty("health") - 0.015) -- FIX: antes 0.03 (la mitad del dano)
		if getProperty("health") < 0.2 then
			setProperty("health", 0.2)
		end
	end
end

-- FIX: cada nota que aciertes mientras canta Tord te cura mas de lo normal (las largas tambien).
function goodNoteHit(i, note, noteType, isSustain)
	if getProperty('dad.curCharacter') == 'tord-in-bot-angry' then
		-- FIX: notas normales +0.02; cada pedazo de nota larga que mantienes +0.005
		local extra = 0.02
		if isSustain then extra = 0.005 end
		local h = getProperty("health") + extra
		if h > 2 then h = 2 end
		setProperty("health", h)
	end
end

-- FIX: fallar una nota mientras esta Tord quita la mitad de vida (se devuelve la otra mitad).
-- No aplica a las Rocket Note: esas siguen siendo mortales, como lo hizo el autor.
function noteMiss(i, direction, noteType, isSustain)
	if getProperty('dad.curCharacter') == 'tord-in-bot-angry' and noteType ~= "Rocket Note" then
		local lost = getPropertyFromGroup("notes", i, "missHealth")
		if lost == nil then lost = 0.0475 end
		local h = getProperty("health") + lost * 0.5
		if h > 2 then h = 2 end
		setProperty("health", h)
	end
end
