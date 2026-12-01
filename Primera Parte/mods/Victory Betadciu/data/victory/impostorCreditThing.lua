text = "Victory\nComposer: punkett\nCover by: Ryiuu"

fontSize = 24
size = 0

yPos = 200
-- i just looked at the source code and translated it into lua

function onCreate()
	--debugPrint(text)

	makeLuaText('creditText', text, 0, 0, yPos)
	setObjectCamera('creditText', 'camOther')
	setTextSize('creditText', 24)
	setTextAlignment("creditText", 'left')
	addLuaText('creditText')
	setTextFont('creditText', 'arial.ttf')
	--setObjectOrder("creditText", getObjectOrder("camOther")-1)

	size = getProperty('creditText.fieldWidth')

	makeLuaSprite('creditbg', "", fontSize/-2, fontSize/-2 + yPos)
	makeGraphic("creditbg", math.floor(size + fontSize), getProperty('creditText.height') + 15, '0x2FFFFFFF')
	setObjectCamera('creditbg', 'camOther')
	addLuaSprite('creditbg', true)
	setObjectOrder("creditbg", getObjectOrder('creditText') - 1)

	for i = 1,#objects do
		setProperty(objects[i]..'.x', getProperty(objects[i]..'.x') - size)
		setProperty(objects[i]..'.alpha', 0)
	end
end

function onSongStart()
	taskStart('yes')
end

objects = {'creditbg', 'creditText'}

-- because start is an actual function
function taskStart()
	for i = 1,#objects do
		setProperty(objects[i]..'.alpha', 1)
		doTweenX(objects[i]..'In', objects[i], getProperty(objects[i]..'.x') + size + (fontSize/2), 1, 'quintinout')
	end

	runTimer('taskOut', 3)
end

function onTimerCompleted(t, l, ll)
	if t == 'taskOut' then
		for i = 1,#objects do
			doTweenX(objects[i]..'Out', objects[i], getProperty(objects[i]..'.x') - size - 50, 1, 'quintinout')
		end
	end
	
end

function onTweenCompleted(t, l, ll)
	if t == 'creditbgOut' then
		for i = 1,#objects do
			setProperty(objects[i]..'.alpha', 0)
		end
	end
end