--Settings--
ratingsActive = false--Switchable with Events
ratingsBGColorBase = "dad" --MUST BE A CHARACTER!!

--Sounds--
sound = "combomilestone"--combo burst sound if you wanna customize it
soundBreak = "combobreak"--combo break sound if you wanna customize it

--Path Stuff--
imagePath = 'backgrounds/hq/hud'--backgrounds path for a hud????
soundPath = 'hq'


function onSectionHit()
    --triggerEvent("HQ Ratings")--testing
end

function onEvent(n, v1, v2)
    if n == "Blank Event" then
        if v1 == "HQ Ratings" then
            ratingsActive = not ratingsActive
            if ratingsActive then
                setProperty('ratingsAlpha', 0)
            else
                setProperty('ratingsAlpha', 1)
            end
        end
    end

    if n == "HQ Ratings" then--for "Blank Event" haters... Believe if you want, they exist.
        ratingsActive = not ratingsActive
        if ratingsActive then
            setProperty('ratingsAlpha', 0)
        else
            setProperty('ratingsAlpha', 1)
        end
    end
end

function onCreate()
    RatingsStuff();makeLuaText("comboString", "", 0, 0.0, 0.0)--don't talk to me:(
end

function RatingsStuff()
    if ratingsActive then
        setProperty('ratingsAlpha', 0)
    end

    local comboPath = imagePath..'/combos'

    local hqRatingsName = {'magical', 'divine', 'grim', 'despairful', 'miss'}
    local ratings = {'sick', 'good', 'bad', 'shit', 'miss'}

    makeAnimatedLuaSprite("ratings",comboPath.."/judgementsSparrow",24.8,275)
    for i = 1,5 do
        addAnimationByPrefix("ratings", ratings[i], hqRatingsName[i])
    end
    setObjectCamera("ratings",'hud')
    scaleObject('ratings', 0.6, 0.6)
    addLuaSprite("ratings")

    runHaxeCode([[
        var daObj = game.variables.get('ratings');
        daObj.colorTransform.redMultiplier = 1.0;
        daObj.colorTransform.greenMultiplier = 1.0;
        daObj.colorTransform.blueMultiplier = 1.0;
    ]]);

    makeLuaSprite('ratingsbg', comboPath..'/background',0,300)
    setProperty("ratingsbg.color", getColorFromHex(getProperty("dad.iconColor"):sub(3)))
    setObjectCamera("ratingsbg", 'hud')
    setBlendMode("ratingsbg", 'overlay')
    setObjectOrder("ratingsbg", getObjectOrder('ratings')-1)
    addLuaSprite("ratingsbg")

    makeLuaSprite('ratingsbgshine', comboPath..'/backgroundshine',-50,300)
    setObjectCamera("ratingsbgshine", 'hud')
    setBlendMode("ratingsbgshine", 'overlay')
    setObjectOrder("ratingsbgshine", getObjectOrder('ratingsbg')+1)
    addLuaSprite("ratingsbgshine")

    for i = 1,3 do
        makeLuaSprite('magicalsparkle'..i, comboPath..'/magicalsparkle',10, getMidpointY("ratingsbg")-18)
        setObjectCamera("magicalsparkle"..i, 'hud')
        addLuaSprite('magicalsparkle'..i)
    end

    makeLuaSprite('ratingsdivider', comboPath..'/divider',0,295)
    setObjectCamera("ratingsdivider", 'hud')
    --setObjectOrder("ratingsdivider", getObjectOrder('ratingsbg')+1)
    addLuaSprite("ratingsdivider")

    for number = 1,4 do
        makeAnimatedLuaSprite("ratingsNumber"..number,comboPath.."/numbersSparrow",24.8,342)
        if number > 1 then
            setProperty("ratingsNumber"..number..".x", getProperty("ratingsNumber"..(number-1)..".x") + getProperty("ratingsNumber"..(number-1)..".width")-5)
        end
        setObjectCamera("ratingsNumber"..number,'hud')
        scaleObject("ratingsNumber"..number, 0.6, 0.6)
        addLuaSprite("ratingsNumber"..number)    
    end
    for number = 0,9 do
        --addAnimationByIndices("ratingsNumber"..number, ''..number, ''..number, ""..number)--idk how to use this by tbh
        
        addAnimationByPrefix("ratingsNumber1", ''..number, ''..number, 24, false)
        addAnimationByPrefix("ratingsNumber2", ''..number, ''..number, 24, false)
        addAnimationByPrefix("ratingsNumber3", ''..number, ''..number, 24, false)
        addAnimationByPrefix("ratingsNumber4", ''..number, ''..number, 24, false)
    end

    makeLuaSprite('ratingsbgBurst', comboPath..'/background',0,300)
    setObjectCamera("ratingsbgBurst", 'hud')
    setBlendMode("ratingsbgBurst", 'overlay')
    addLuaSprite("ratingsbgBurst")

    updateNumbers("sick", "0", true)

    --forced hide
        local ratingsObjScale = {'ratings','ratingsNumber1','ratingsNumber2','ratingsNumber3','ratingsNumber4','ratingsdivider'}
        setProperty('ratingsbg.alpha', 0)
        setProperty('ratingsbgshine.alpha', 0)
        setProperty('ratingsbgBurst.alpha', 0)
        for obj = 1, #ratingsObjScale do
            scaleObject(ratingsObjScale[obj], 0.0, 0.0)
            setProperty(ratingsObjScale[obj]..'.alpha', 0)
        end
        for i = 1,3 do
            setProperty('magicalsparkle'..i..'.alpha', 0)
        end    
    --
end

function onUpdate(elapsed)
    if getProperty("isDead") then
        return
    end

    if getProperty("isDead") == false then
        if getProperty("ratingsbg.color") ~= getColorFromHex(getProperty(ratingsBGColorBase..".iconColor"):sub(3)) then
            setProperty("ratingsbg.color", getColorFromHex(getProperty(ratingsBGColorBase..".iconColor"):sub(3)))
        end

        onUpdateAgain()
    end
end

function onTimerCompleted(tag)
    if tag == 'hideRatings' then
        updateRatings(true)
    end

	onTimerCompletedAgain(tag)
end

function goodNoteHit(i, note, noteType, isSustain, dType)
    --debugPrint(getPropertyFromGroup('notes', i, 'rating'))

    if not isSustain and ratingsActive == true then
        cancelTimer("hideRatings")
        runTimer("hideRatings", 1)
        updateRatings(false)    
        milestoneCheck(false)

        runHaxeCode([[
            var daObj = game.variables.get('ratings');
            daObj.colorTransform.redMultiplier = 5.0;
            daObj.colorTransform.greenMultiplier = 5.0;
            daObj.colorTransform.blueMultiplier = 5.0;
        ]]);

        setProperty('ratings.alpha', 1)
        scaleObject('ratings', 0.65, 0.625)
        doTweenX("ratingsScaleX", "ratings.scale", 0.6, 0.4, "quadOut")
        doTweenY("ratingsScaleY", "ratings.scale", 0.6, 0.4, "quadOut")
        objectPlayAnimation("ratings", getPropertyFromGroup("notes", i, 'rating'), true)

        setProperty('ratings.angle', getRandomInt(-2, 2, 0))--yeah, i noticed that whoever coded the hud.
        doTweenAngle("ratingsAngle", "ratings", 0, 0.3, "circOut")
        runHaxeCode([[
            var tween:FlxTween;
            if(tween != null) tween.cancel();
            tween = FlxTween.tween(game.variables.get('ratings').colorTransform, {blueMultiplier: 1.0, redMultiplier: 1.0, greenMultiplier: 1.0}, 0.1, {ease: FlxEase.sineOut});
        ]]);

        for number = 1,4 do
            setProperty("ratingsNumber"..number..'.alpha', 1)
            scaleObject("ratingsNumber"..number, 0.7, 0.7)
            doTweenX("ratingsNumber"..number.."ScaleX", "ratingsNumber"..number..".scale", 0.6, 0.4, "quadOut")
            doTweenY("ratingsNumber"..number.."ScaleY", "ratingsNumber"..number..".scale", 0.6, 0.4, "quadOut")
        end    

        --don't talk to me :(
            setTextString("comboString",getProperty("combo"))
        --

        if getProperty("comboString.text.length") < 4 then
            updateNumbers(getPropertyFromGroup("notes", i, 'rating'), tostring(getProperty("combo")), true)
        elseif getProperty("comboString.text.length") >= 4 then
            updateNumbers(getPropertyFromGroup("notes", i, 'rating'), tostring(getProperty("combo")), false)
        end
    end
end

function updateNumbers(rating, comboStr, belowThousand, missed)
    local comboFormatted = string.format("%03d", tonumber(comboStr) or 0)
    local comboSplit = {string.sub(comboFormatted, 1, 1), string.sub(comboFormatted, 2, 2), string.sub(comboFormatted, 3, 3)}
    local comboValue = tonumber(comboStr) or 0

    for i = 1, #comboSplit do
        local comboNum = tonumber(comboSplit[i])

        if belowThousand then
            objectPlayAnimation("ratingsNumber1", "0", true)
        end--i didn't made a system for +1 thousand combo bc i don't think anyone will use this for that

        objectPlayAnimation("ratingsNumber2", ''..comboSplit[1], true)
        objectPlayAnimation("ratingsNumber3", ''..comboSplit[2], true)
        objectPlayAnimation("ratingsNumber4", ''..comboSplit[3], true)


        if getProperty("comboString.text.length") == 1 then
            for number = 1,4 do
                changeHSB('ratingsNumber'..number, 360, 0, -50)
                if number == 4 then
                    changeHSB('ratingsNumber'..number, 360, 0, 0)
                end
            end
        elseif getProperty("comboString.text.length") == 2 then
            for number = 1,4 do
                changeHSB('ratingsNumber'..number, 360, 0, -50)
                if number == 3 or number == 4 then
                    changeHSB('ratingsNumber'..number, 360, 0, 0)
                end
            end
        elseif getProperty("comboString.text.length") == 3 then
            for number = 1,4 do
                changeHSB('ratingsNumber'..number, 360, 0, -50)
                if number == 2 or number == 3 or number == 4 then
                    changeHSB('ratingsNumber'..number, 360, 0, 0)
                end
            end
        elseif missed == true then
            for number = 1,4 do
                changeHSB('ratingsNumber'..number, 360, 0, -50)
            end
        else
            --do absolutely nothing.   
        end
    end
end

ratingsHidden = true

function updateRatings(hide)
    local ratingsObjs = {'ratings','ratingsbg','ratingsNumber1','ratingsNumber2','ratingsNumber3','ratingsNumber4','ratingsdivider'}
    local ratingsObjScale = {'ratings','ratingsNumber1','ratingsNumber2','ratingsNumber3','ratingsNumber4','ratingsdivider'}
    local time = ((stepCrochet*1)/1000)

    if hide == false then
        if ratingsHidden ~= false then
            for obj = 1, #ratingsObjs do
                cancelTween(ratingsObjs[obj])
                cancelTween(ratingsObjs[obj]..'alpha')
                doTweenAlpha(ratingsObjs[obj].."alpha", ratingsObjs[obj], 1, time, "sineIn")
            end

            scaleObject("ratings", 0.6, 0.6)
            scaleObject("ratingsdivider", 1, 1)
            setProperty("ratingsbg.x", 0)
            for number = 1,4 do
                scaleObject("ratingsNumber"..number, 0.6, 0.6)
            end

            ratingsHidden = false
        end
    elseif hide == true then
        if ratingsHidden ~= true then
            for obj = 1, #ratingsObjs do
                cancelTween(ratingsObjs[obj])
                cancelTween(ratingsObjs[obj]..'alpha')
                doTweenAlpha(ratingsObjs[obj].."alpha", ratingsObjs[obj], 0, time, "sineIn")
            end

            doTweenX("ratingsbg", "ratingsbg", getProperty('ratingsbg.x')-getProperty('ratingsbg.width'), time, "sineOut")
            for obj = 1, #ratingsObjScale do
                doTweenY(ratingsObjScale[obj], ratingsObjScale[obj]..".scale", 0, time, "sineOut")
            end
            ratingsHidden = true
        end
    end
end

function noteMiss(i, note, noteType, isSustain, dType)
    if not isSustain and ratingsActive == true then
        cancelTimer("hideRatings")
        runTimer("hideRatings", 1)
        updateRatings(false)
        milestoneCheck(true)

        scaleObject('ratings', 0.6, 0.6)
        objectPlayAnimation("ratings", "miss", true)
        setProperty('ratings.angle', getRandomInt(-2, 2, 0))
        doTweenAngle("ratingsAngle", "ratings", 0, 0.3, "circOut")

        cancelTimer("shakeratings")
        onTimerCompleted("shakeratings")
        shakeObject('ratings', 5, 0.1)--pro tip: above 0.1 the shake stays forever idk why

        --don't talk to me :(
            setTextString("comboString",getProperty("combo"))
        --            

        if getProperty("comboString.text.length") < 4 then
            updateNumbers(getPropertyFromGroup("notes", i, 'rating'), tostring(getProperty("combo")), true, false)
        elseif getProperty("comboString.text.length") >= 4 then
            updateNumbers(getPropertyFromGroup("notes", i, 'rating'), tostring(getProperty("combo")), false, true)
        end
    end
end

comboMilestone = 50
passedFirstMilestone = false
function milestoneCheck(broke)
    if broke == false then
        if getProperty("combo") == 50 and comboMilestone == 50 then
            passedFirstMilestone = true
            comboMilestone = 100
            playSound(soundPath.."/"..sound, 1)
            playSound(soundPath.."/"..sound, 1)
            playSound(soundPath.."/"..sound, 1)

            cancelTween("ratingsbgshine")
            setProperty("ratingsbgshine.alpha", 1)
            setProperty("ratingsbgshine.x", -50)
            doTweenX("ratingsbgshineX", "ratingsbgshine", getProperty('ratingsbgshine.x')+200, 1, "quadOut")
            doTweenAlpha("ratingsbgshineAlpha", "ratingsbgshine", 0, 1.5, "quadOut")

            cancelTween("ratingsbgBurstAlpha")
            setProperty("ratingsbgBurst.alpha", 1)
            doTweenAlpha("ratingsbgBurstAlpha", "ratingsbgBurst", 0, 0.5, "quadOut")

            for i = 1,3 do
                local daY = getRandomInt((getMidpointY("ratingsbg")-18) + 40, (getMidpointY("ratingsbg")-18) - 40, (getMidpointY("ratingsbg")-18))
                setProperty("magicalsparkle"..i..".y",  daY)

                cancelTween("magicalsparkle"..i)
                setProperty("magicalsparkle"..i..".x", 10)
                doTweenX("magicalsparkle"..i, "magicalsparkle"..i, getProperty("magicalsparkle"..i..".x")+270, 2.3, "circOut")

                cancelTween("magicalsparkleAlpha"..i)
                setProperty("magicalsparkle"..i..".alpha", 1)
                doTweenAlpha("magicalsparkleAlpha"..i, "magicalsparkle"..i, 0, 2, "quadOut")
            end
        elseif getProperty("combo") == comboMilestone then
            comboMilestone = 100 + 100
            playSound(soundPath.."/"..sound, 1)
            playSound(soundPath.."/"..sound, 1)
            playSound(soundPath.."/"..sound, 1)

            cancelTween("ratingsbgshine")
            setProperty("ratingsbgshine.alpha", 1)
            setProperty("ratingsbgshine.x", -50)
            doTweenX("ratingsbgshineX", "ratingsbgshine", getProperty('ratingsbgshine.x')+200, 1, "quadOut")
            doTweenAlpha("ratingsbgshineAlpha", "ratingsbgshine", 0, 1.5, "quadOut")

            cancelTween("ratingsbgBurstAlpha")
            setProperty("ratingsbgBurst.alpha", 1)
            doTweenAlpha("ratingsbgBurstAlpha", "ratingsbgBurst", 0, 0.5, "quadOut")

            for i = 1,3 do
                local daY = getRandomInt((getMidpointY("ratingsbg")-18) + 40, (getMidpointY("ratingsbg")-18) - 40, (getMidpointY("ratingsbg")-18))
                setProperty("magicalsparkle"..i..".y",  daY)

                cancelTween("magicalsparkle"..i)
                setProperty("magicalsparkle"..i..".x", 10)
                doTweenX("magicalsparkle"..i, "magicalsparkle"..i, getProperty("magicalsparkle"..i..".x")+270, 2.3, "circOut")

                cancelTween("magicalsparkleAlpha"..i)
                setProperty("magicalsparkle"..i..".alpha", 1)
                doTweenAlpha("magicalsparkleAlpha"..i, "magicalsparkle"..i, 0, 2, "quadOut")
            end
        end
    elseif broke == true then
        if passedFirstMilestone == true then
            passedFirstMilestone = false
            comboMilestone = 50
            playSound(soundPath.."/"..soundBreak, 1)
            playSound(soundPath.."/"..soundBreak, 1)
            playSound(soundPath.."/"..soundBreak, 1)
        end
    end
end

function onGameOver()--i love this game.
    print('Closing '..fileName().."...")
    closeLuaScript("data/"..songPath.."/"..fileName(), false)
end

function fileName()
    local str = debug.getinfo(2, "S").source:sub(2)
    return str:match("^.*/(.*).lua$") or str
end

--below here there's a script that i stol- borrowed from "EG" on gamebanana(https://gamebanana.com/members/1958066) bc for some reason the hardcoded shakeObject was not working
object = {}
objectX = {}
objectY = {}
intens = {}
runThis = {}
debugInfo = false
function shakeObject(obj, int, dur)
	if debugInfo then debugPrint(obj, int, dur) end
	if obj ~= '' or obj ~= nil then
		if debugInfo then debugPrint('running') end
		if int == nil then
			int = 10
		end
		if dur == nil then
			dur = 1
		end
		for i = 1, #object do
			if object[i] == obj then
				cancelTimer('shake'..i)
			end
		end
		object[#object + 1] = obj
		runThis[#object] = true
		intens[#intens + 1] = int
		objectX[#objectX + 1] = getProperty(obj..'.x')
		objectY[#objectY + 1] = getProperty(obj..'.y')
		runTimer('shake'..#object, dur)
		if debugInfo then debugPrint(object[#object]..' '..intens[#intens]..' '..objectX[#objectX]..' '..objectY[#objectY], runThis[#runThis]) end 
	end

end
function onUpdateAgain()
	for i = 1, #object do
		if runThis[i] == true then
			if debugInfo then debugPrint('running shake for '..object[i]..'!') end
			setProperty(object[i]..'.x', objectX[i] + getRandomInt(-intens[i], intens[i]))
			if debugInfo then debugPrint('Cur pos is '..getProperty(object[i]..'.x')..' '..getProperty(object[i]..'.y')) end
			setProperty(object[i]..'.y', objectY[i] + getRandomInt(-intens[i], intens[i]))
		end
	end
end
function onTimerCompletedAgain(t)
	for i = 1, #object do
		if t == 'shake'..i then
			runThis[i] = false
			setProperty(object[i]..'.x', objectX[i])
			setProperty(object[i]..'.y', objectY[i])
			if debugInfo then debugPrint('object '..object[i]..' is done with shake! Cur pos is '..getProperty(object[i]..'.x')..' '..getProperty(object[i]..'.y')) end
		end
	end
end