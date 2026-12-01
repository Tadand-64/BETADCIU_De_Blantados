-- Escenario de Fading Senpai: fondo y suelo de Garcello (version "Rise" de Fading)
function onCreate()
	makeLuaSprite('bg', 'garcello/garStagebgRise', -600, -200)
	setScrollFactor('bg', 0.9, 0.9)
	addLuaSprite('bg', false)

	makeLuaSprite('suelo', 'garcello/garStageRise', -600, -200)
	setScrollFactor('suelo', 1, 1)
	addLuaSprite('suelo', false)
end
