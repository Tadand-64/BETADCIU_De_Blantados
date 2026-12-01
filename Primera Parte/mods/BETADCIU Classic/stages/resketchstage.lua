-- Escenario de Resketch: el escenario normal pero SIN cortinas ni luces
function onCreate()
	makeLuaSprite('resk_pared', 'resketch-stageback', -600, -600)
	setScrollFactor('resk_pared', 0.9, 0.9)
	addLuaSprite('resk_pared', false)

	-- piso de madera: se pone sin escalar y pegado debajo de los personajes
	makeLuaSprite('resk_piso', 'resketch-stagefront', -600, 355)
	setScrollFactor('resk_piso', 0.9, 0.9)
	addLuaSprite('resk_piso', false)
end
