function onCreate()
	-- background shit
	makeLuaSprite('bgspec', '', -600, -600);
	makeGraphic('bgspec', 10, 10, '0xFF7A5FC2')
	scaleObject('bgspec', 384, 216)
	addLuaSprite('bgspec', false)
	setScrollFactor('bgspec', 0.63, 1);

	makeLuaSprite("tv-bg", "backgrounds/d-sides/lore/tv_bg", -288.1, -22)
	setProperty('tv-bg.antialiasing', false)
	scaleObject("tv-bg", 0.8, 0.8)
	addLuaSprite("tv-bg", false)
	
	makeLuaSprite('bg', 'backgrounds/d-sides/lore/lore_bg', -650, -230);
	setProperty('bg.antialiasing', false)
	scaleObject("bg", 0.8, 0.8)
	addLuaSprite('bg', false)

	makeAnimatedLuaSprite("window", "backgrounds/d-sides/lore/window", 521.1, -63.6)
	setProperty('window.antialiasing', false)
	addAnimationByIndices("window", "window", "window", "1", 24, false)
	addAnimationByIndices("window", "window_broken", "window", "2", 24, false)
	scaleObject("window", 0.8, 0.8)
	addLuaSprite("window", false)
end
