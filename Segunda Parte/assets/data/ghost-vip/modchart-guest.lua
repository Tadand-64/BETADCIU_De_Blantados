function start (song)
    print("Song: " .. song .. " @ " .. bpm .. " downscroll: " .. downscroll)
    characterZoom('dad', 0.85)
    setActorAlpha(0, 'gardead', true)
    setActorAlpha(0, 'undertale', true)
    setActorAlpha(0, 'blackScreen', true)
end

local defaultHudX = 0
local defaultHudY = 0

local defaultWindowX = 0
local defaultWindowY = 0

local lastStep = 0

--default positions
-- changeBoyfriendCharacter('bf', 1120, 530)
-- changeDadCharacter(doesn't matter. it's all camellia)

local dadY = 0

function update (elapsed)
    local currentBeat = (songPos / 1000)*(bpm/60)
end

function beatHit (beat)

end

function stepHit (step)

    if curStep == 1 then --for testing
        setupNoteSplash('-normal')
    end

    if curStep == 496 then
        changeBoyfriendCharacter('coco2', 1220, 520)
        characterZoom('boyfriend', 1.2)
    end

    if curStep == 624 then
        changeBoyfriendCharacter('agoti', 1120, 80)
    end

    if curStep == 752 then
        changeBoyfriendCharacter('ruv', 1130, 90)
    end

    if curStep == 848 then
        changeBoyfriendCharacter('sky-mad', 990, 360)
    end

    if curStep == 944 then 
    	changeBoyfriendCharacter('king', 1120, 470)
    end

    if curStep == 1008 then
        changeGFCharacter('nogf', 400, 130)
    	changeBoyfriendCharacter('gf-standing-halloween', 1150, 470)
    end

    if curStep == 1072 then
        changeGFCharacter('gfHalloween', 400, 130)
        changeBoyfriendCharacter('matt', 1170, 500)
    end

    if curStep == 1136 then 
    	changeBoyfriendCharacter('zardy', 900, 170)
    end

    if curStep == 1264 then
    	changeBoyfriendCharacter('bf-carol', 1080, 520)
    end

    if curStep == 1328 then
    	changeBoyfriendCharacter('whitty', 1070, 180)
    end

    if curStep == 1392 then
    	changeBoyfriendCharacter('amor', 1100, 160)
    end

    if curStep == 1456 then 
    	changeBoyfriendCharacter('bf-sans-new', 1050, 420)
        setActorAlpha(1, 'undertale', true)
        setActorAlpha(1, 'blackScreen', true)
        playBGAnimation('undertale', 'idle', true, false)
    end

    if curStep == 1468 then
        setActorAlpha(0, 'undertale', true)
        setActorAlpha(0, 'blackScreen', true)
    end

    if curStep == 1520 then
    	changeBoyfriendCharacter('monokuma', 1150, 180)
    end

    if curStep == 1584 then
	    changeBoyfriendCharacter('sketch', 1180, 180)
    end

    if curStep == 1648 then
    	changeBoyfriendCharacter('gold-side', 1170, 230)
        characterZoom(1.2, 'boyfriend')
    end

    if curStep == 1712 then
    	changeBoyfriendCharacter('garcello', 870, 170)
    end

    if curStep == 1768 then
        setActorAlpha(0, 'boyfriend')
        setActorAlpha(1, 'gardead', true)
    end

    if curStep == 1904 then
        setActorX(1300, 'gardead', true)
        setActorY(620, 'gardead', true)
    	changeBoyfriendCharacter('sarvente', 1120, 160)
    end

    if curStep == 2032 then
    	changeBoyfriendCharacter('scott', 1080, 250)
    end

    if curStep == 2544 then
        changeBoyfriendCharacter('hypno', 970, 180)
    end

    if curStep == 2672 then
        changeBoyfriendCharacter('sunday', 1170, 440)
    end

    if curStep == 2800 then
        changeBoyfriendCharacter('spooky', 1120, 380)
    end

    if curStep == 2864 then 
        changeBoyfriendCharacter('dad', 1070, 180)
    end

    if curStep == 2928 then
        changeBoyfriendCharacter('mom', 1100, 160)
    end

    if curStep == 2992 then
        changeBoyfriendCharacter('spirit', 1070, 280)
        pixelStrums('bf', true)
    end

    if curStep == 3058 or curStep == 3186 then
        changeBoyfriendCharacter('pico', 1120, 480)
        pixelStrums('bf', false)
    end

    if curStep == 3120 then
        changeBoyfriendCharacter('hank-antipathy', 1020, 330)  
    end

    if curStep == 3248 then
        changeBoyfriendCharacter('tricky', 970, 260)
    end

    if curStep == 3312 then
        changeBoyfriendCharacter('tankman', 1120, 380)
    end

    if curStep == 3368 then
        playBFSing = false -- disables the animations so he can ugh
        playActorAnimation('boyfriend', 'singUP-alt', true, true)
    end

    if curStep == 3376 then
        playBFSing = true
        changeBoyfriendCharacter('botan', 1160, 430)
        setupNoteSplash('-holofunk')
    end

    if curStep == 3440 then
        changeBoyfriendCharacter('shaggy', 1150, 180)
        setupNoteSplash('-normal')
    end

    if curStep == 3504 then 
	    changeBoyfriendCharacter('bf-jabibi', 1120, 530)
    end

    if curStep == 3568 then
	    changeBoyfriendCharacter('maijin', 950, 320)
        setupNoteSplash('-maijin')
    end

    if curStep == 3632 then
	    changeBoyfriendCharacter('tabi', 1100, 160)
        setupNoteSplash('-normal')
    end

    if curStep == 3696 then
	    changeBoyfriendCharacter('woopermellia', 900, 120)
        characterZoom('boyfriend', 0.85)
    end

    if curStep == 3760 then
        changeBoyfriendCharacter('yuri-crazy', 1120, 280)
    end

    if curStep == 3824 then
    	changeBoyfriendCharacter('bf-sticky', 1090, 540)
    end

    if curStep == 3888 then
	    changeBoyfriendCharacter('taeyai', 1120, 180)
        characterZoom('boyfriend', 0.9)
    end

    if curStep == 3952 then
    	changeBoyfriendCharacter('little-man', 1280, 800)
        setupNoteSplash('-white')
    end

    if curStep == 4080 then 
    	changeBoyfriendCharacter('bob', 940, 470)
    end

    if curStep == 4144 then
    	changeBoyfriendCharacter('ron', 1170, 440)
        setupNoteSplash('-ron')
    end

    if curStep == 4208 then
    	changeBoyfriendCharacter('coco', 1130, 140)
        setupNoteSplash('-holofunk')
    end

    if curStep == 4272 then
    	changeBoyfriendCharacter('impostor', 950, 580)
        setupNoteSplash('-normal')
    end

    if curStep == 4336 then
	    changeBoyfriendCharacter('richard1', 820, 150)
    end

    if curStep == 4400 then
	    changeBoyfriendCharacter('bf-demoncesar', 1110, 480)
        setupNoteSplash('-fever')
    end

    if curStep == 4464 then
	    changeBoyfriendCharacter('miku', 1120, 180)
        setupNoteSplash('-normal')
    end

    if curStep == 4528 then
	    changeBoyfriendCharacter('taki', 920, 80)
        setupNoteSplash('-fever')
    end

    --da zooms. they work here for some reason so yeah
    if curStep == 364 or curStep == 814 or curStep == 888 or curStep == 1198 or curStep == 2542 or curStep == 3576 or curStep == 4014 then
        zoomingFunctionThing(1, 1.15)
    end

    if curStep == 622 or curStep == 864 or curStep == 1134 or curStep == 1232 or curStep == 1272 or curStep == 1510 or curStep == 1528 or curStep == 2788 or curStep == 2798 or curStep == 4068 or curStep == 4078 then
        zoomingFunctionThing(1)
    end

    if curStep == 1776 or curStep == 3728 or curStep == 3950 then
        zoomingFunctionThing(2)
    end

    if curStep == 4300 then
        zoomingFunctionThing(4)
    end

    if curStep == 4592 then
        zoomingFunctionThing(10)
    end
end

function dadNoteHit()

end
