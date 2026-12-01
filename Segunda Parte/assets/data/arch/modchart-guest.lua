function start (song)
    newIcons = true
end

local defaultHudX = 0
local defaultHudY = 0

local defaultWindowX = 0
local defaultWindowY = 0

local lastStep = 0


function update (elapsed)
    local currentBeat = (songPos / 1000)*(bpm/60)
    hudX = getHudX()
    hudY = getHudY()
	
end

function beatHit (beat)

end

--this auto system is f%$king amazing
function stepHit (step)

    --for tests and stuff
    if curStep == 1 then  
       
    end

    if curStep == 256 then
        changeDadAuto('playerchan')
    end

    if curStep == 288 then
        changeBFAuto('bf-lexi2')   
    end

    if curStep == 320 then
        changeDadAuto('sarvente')
    end

    if curStep == 352 then
        changeBFAuto('bf-sky')
    end

    if curStep == 384 then
        changeDadAuto('kuni')
        changeBFAuto('amy')
    end

    if curStep == 512 then
        changeDadAuto('hd-spirit-drip')
    end

    if curStep == 576 then
        changeBFAuto('bf-tc')  
    end

    if curStep == 640 then
        changeDadAuto('amor-ex')
    end

    if curStep == 704 then
        changeBFAuto('bf-sticky') 
    end

    if curStep == 768 then
        changeDadAuto('geese')
    end

    if curStep == 832 then
        changeBFAuto('bf-demoncesar') 
    end

    if curStep == 896 then
        changeDadAuto('cass')
    end

    if curStep == 960 then
        changeBFAuto('pico') 
    end

    if curStep == 1024 then
        changeDadAuto('twinsone')
    end

    if curStep == 1056 then
        changeBFAuto('ghostbros')
    end

    if curStep == 1152 then
        changeDadAuto('scy')
        changeBFAuto('bf-aj')
    end
end
