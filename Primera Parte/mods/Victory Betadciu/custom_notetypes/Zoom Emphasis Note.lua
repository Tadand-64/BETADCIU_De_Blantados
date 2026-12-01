timer = 0.3
inZoom = 1.3
outZoom = 0.9
timerDelay = 0

function onCreate()
	timer = stepCrochet * 3.9 / 1000
end

function onSectionHit()
	outZoom = getProperty("defaultCamZoom")
	inZoom = getProperty("defaultCamZoom") + 0.2
end

function opponentNoteHit(i, note, noteType, isSustain, dType)
	if isSustain == false and mustHitSection == false and noteType == 'Zoom Emphasis Note' then
		cancelTween("asfOut")
		doTweenZoom('asfIn', 'camGame', inZoom, timer, 'cubeOut')
		runTimer('ohShit', 0.3)
	end
end

function goodNoteHit(i, note, noteType, isSustain, dType)
	if isSustain == false and mustHitSection == true and noteType == 'Zoom Emphasis Note' then
		cancelTween("asfOut")
		doTweenZoom('asfIn', 'camGame', inZoom, timer, 'cubeOut')
		runTimer('ohShit', 0.3)
	end
end

function onTimerCompleted(tag)
	if tag == 'ohShit' then
		cancelTween("asfIn")
		setProperty('defaultCamZoom', inZoom)
		doTweenZoom('asfOut', 'camGame', outZoom, timer, 'cubeOut')
		setProperty('defaultCamZoom', outZoom)
	end
end