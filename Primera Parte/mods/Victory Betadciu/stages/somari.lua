function onCreate()
	-- backgrounds shit
	for i=1,3 do
		makeAnimatedLuaSprite('stars' .. i, 'backgrounds/mm/Somari/bgstars', 256 * i, 150)
		addAnimationByPrefix('stars' .. i, 'idle', 'bgstars flash', 5, true)
		scaleObject('stars' .. i, 4, 4)
		setProperty('stars'  .. i .. '.antialiasing', false)
		addLuaSprite('stars' .. i)
	end

	makeAnimatedLuaSprite('building', 'backgrounds/mm/Somari/buildings_papu', 506, 352)
	addAnimationByPrefix('building', 'idle', 'buildings papu color', 0, true)
	scaleObject('building', 4, 4)
	setProperty('building.antialiasing', false)
	addLuaSprite('building')
	playAnim('building', 'idle', true)

	makeLuaSprite('bg', 'backgrounds/mm/Somari/somari_stag1', 256, 222)
	scaleObject('bg', 4, 4)
	setProperty('bg.antialiasing', false)
	addLuaSprite('bg')

	makeLuaSprite('platform', 'backgrounds/mm/Somari/platform', 780, 493.5)
	setScrollFactor('platform', 1, 1)
	scaleObject('platform', 4, 4)
	setProperty('platform.antialiasing', false)
	addLuaSprite('platform')
end

function onBeatHit()
	if curBeat % 2 == 0 then
		if getProperty('building.animation.curAnim.curFrame') == 3 then
			setProperty('building.animation.curAnim.curFrame', 0)
		else
			setProperty('building.animation.curAnim.curFrame', getProperty('building.animation.curAnim.curFrame') + 1)
		end
	end
end

function onUpdate(e)
	for i=1,3 do
		setProperty('stars' .. i .. '.x', getProperty('stars' .. i .. '.x') - 0.25)

		if getProperty('stars' .. i .. '.x') < (-getProperty('stars' .. i .. '.width') + 128) then
			setProperty('stars' .. i .. '.x', 512)
		end
	end
end