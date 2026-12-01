function onCreate()
	precacheImage("noteSkins/Rocket Note")
	precacheSound("tordRocketFire")

	makeAnimatedLuaSprite("targ", "noteSkins/Target", 957, 50); -- spawns by Rocket Alert Event
	addAnimationByPrefix("targ", "idle", "Target", 20, false)
	setScrollFactor("targ", 0, 0);
	setProperty("targ.alpha", 0);
	scaleObject("targ", 0.6, 0.6);
	addLuaSprite("targ", false)
	setObjectOrder("targ", getObjectOrder("scoreTxt") + 1)
	setObjectCamera("targ", "hud")

	makeAnimatedLuaSprite("expl", "noteSkins/Explosion", 760, -110); -- explosion after rocket note
	addAnimationByPrefix("expl", "idle", "Explosion", 20, false)
	setScrollFactor("expl", 0, 0);
	setProperty("expl.alpha", 0);
	scaleObject("expl", 1.5, 1.5);
	setObjectOrder("expl", getObjectOrder("scoreTxt") + 1)
	setObjectCamera("expl", "hud")

	if getPropertyFromClass("flixel.FlxG", "save.data.downscroll") == true then -- thanks sawbutt.
		setProperty("targ.y", getPropertyFromClass("flixel.FlxG", "height") - 165)
		setProperty("expl.y", getProperty("targ.y") - 160)
	end

	--Iterate over all notes
	for i = 0, getProperty("unspawnNotes.length")-1 do
		if getPropertyFromGroup("unspawnNotes", i, "noteType") == "Rocket Note" then --Check if the note on the chart is a Bullet Note

			--table.insert(pushedSteps, #pushedSteps+1, math.floor(math.ceil(getPropertyFromGroup("unspawnNotes", i, "strumTime")) / stepCrochet))
			--table.insert(pushedData, {getPropertyFromGroup("unspawnNotes", i, "noteData"), getPropertyFromGroup("unspawnNotes", i, "mustPress")})

			setPropertyFromGroup("unspawnNotes", i, "texture", "noteSkins/Rocket Note"); --Change texture

			if getPropertyFromClass("flixel.FlxG", "save.data.downscroll") == true then -- thanks sawbutt.
				setPropertyFromGroup("unspawnNotes", i, "flipY", true); --Change texture
			end

			--setPropertyFromGroup("unspawnNotes", i, "noteSplashTexture", "notes/Explosion"); --custom notesplash texture and its not playing animation

			if getPropertyFromGroup("unspawnNotes", i, "mustPress") then --Doesn"t let Dad/Opponent notes get ignored
				setPropertyFromGroup("unspawnNotes", i, "ignoreNote", false); --Miss has penalties
				setPropertyFromGroup("unspawnNotes", i, "noAnimation", true);
			end
		end	
	end	
end

rocketVolume = 1

function goodNoteHit(id, note, noteType, isSustainNote)
	if noteType == "Rocket Note" then
		setProperty("expl.x",  getPropertyFromGroup("strumLineNotes", note+4, "x") - 196)
		setProperty("expl.alpha", 1);
		objectPlayAnimation("expl", "idle", true)
		runTimer("boom", 0.3, 1)
		setProperty("targ.alpha", 0)

		playSound("tordRocketFire", rocketVolume)
		cameraShake("camGame", 0.01, 0.2)
    end
end

function noteMiss(id, direction, noteType, isSustainNote)
	if noteType == "Rocket Note" then
		setProperty("health", 0);
	end
end

function onTimerCompleted(tag)
	if tag == "boom" then
		setProperty("expl.alpha", 0);
	end
end

function onEvent(n, v1,v2)
	if n == "Change Rocket Volume" then
		rocketVolume = v1
	end
end