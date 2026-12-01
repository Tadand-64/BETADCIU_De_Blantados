-- Escenario de Beathoven (Kapi): mismas medidas y posicion que el escenario de Kapi de Legacy
function onCreate()
	makeLuaSprite('bg', 'kapistageback', -600, -200)
	setScrollFactor('bg', 0.9, 0.9)
	addLuaSprite('bg', false)

	-- plataforma donde se paran los personajes (va detras de ellos)
	makeLuaSprite('plataforma', 'kapistagefront', -420, 650)
	setScrollFactor('plataforma', 1, 1)
	addLuaSprite('plataforma', false)
end
