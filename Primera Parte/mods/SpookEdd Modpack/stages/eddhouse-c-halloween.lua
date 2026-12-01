
addBGShit = false

function onCreate()
--	setProperty("cameraSpeed", 4)

	-- background shit
	makeLuaSprite("sky", "backgrounds/eddsworld/online/night/SkyBox", -1790, -800);
	setScrollFactor("sky", 0.1, 0.5);
	
	makeLuaSprite("cloud", "backgrounds/eddsworld/online/night/Clouds", -2590, -500);
	setScrollFactor("cloud", 0.1, 0.3);
	setProperty("cloud.velocity.x", math.random(5, 15));
	
	makeLuaSprite("houses", "backgrounds/eddsworld/online/night/HousesAndFloor", -1790, -600);
	setScrollFactor("houses", 1, 1);

	makeLuaSprite("pumpkin", "backgrounds/eddsworld/online/night/pumpkin", 1230, 550);
	setScrollFactor("pumpkin", 1, 1);

	makeAnimatedLuaSprite("doorOpen", "backgrounds/eddsworld/online/night/DoorOpen", 597, 315); -- from that door on Hard comes up Matt with Tom
	addAnimationByPrefix("doorOpen", "open", "Door Opening", 12, false)
	setScrollFactor("doorOpen", 1, 1);
	setProperty("doorOpen.alpha", 0);
	scaleObject("doorOpen", 1.5, 1.5);
	
	makeAnimatedLuaSprite("matt", "backgrounds/eddsworld/online/Matt", 560, 245); -- matt !!

	local mattAnimNames = {"walk", "idle", "reaction", "idol", "turntoeduardo", "backtosnap", "reactionTord", "reactionTordwithMic", "lookin", "lookidle", "hey"}
	local mattAnimPrefixes = {"MattWalking", "MattSnappingFinger", "MattReaction0", "MattPISSED", "MattTurnToEduardo", "MattBackToSnap", "MattReactionTord0", "MattReactionTordWithMic", "MattHarpoonBit", "MattHarpoonIdle", "MattHey"}

	for i = 1,#mattAnimNames do
		if mattAnimNames[i] == "walk" or mattAnimNames[i] == "lookidle" then
			addAnimationByPrefix("matt", mattAnimNames[i], mattAnimPrefixes[i], 24, true)
		else
			addAnimationByPrefix("matt", mattAnimNames[i], mattAnimPrefixes[i], 24, false)
		end
	end

	setProperty("matt.antialiasing", true)
	setScrollFactor("matt", 1, 1);
	setProperty("matt.alpha", 0);
	scaleObject("matt", 1.5, 1.5);
	
	makeAnimatedLuaSprite("tom2", "backgrounds/eddsworld/online/Tom", 610, 245); -- tom2 !!
	addAnimationByPrefix("tom2", "walk", "TomWalkingBy", 24, true)
	addAnimationByPrefix("tom2", "trans", "TomTransition", 24, false)
	addAnimationByPrefix("tom2", "idle", "TomIdle", 24, false)
	addAnimationByPrefix("tom2", "lookin", "Tom2Looking", 24, false)
	addAnimationByPrefix("tom2", "idol", "TomIdol", 24, false)
	addAnimationByPrefix("tom2", "reaction", "TomReaction", 24, false)
	setScrollFactor("tom2", 1, 1);
	setProperty("tom2.alpha", 0);
	scaleObject("tom2", 1.5, 1.5);

	makeAnimatedLuaSprite("tom", "backgrounds/eddsworld/online/TomEND", 1210, 299); -- tom !!
	addAnimationByPrefix("tom", "walk", "TomRunningIn", 24, false)
	addAnimationByPrefix("tom", "harp", "TomHarpoonLine0", 24, false)
	addAnimationByPrefix("tom", "harp2", "TomHarpoonLine2", 24, false)
	addAnimationByPrefix("tom", "harpidle", "TomHarpoonIdle", 24, true)
	addAnimationByPrefix("tom", "harplook", "TomHarpoonLook", 24, false)
	setProperty("tom.antialiasing", true)
	setScrollFactor("tom", 1, 1);
	setProperty("tom.alpha", 0);
	scaleObject("tom", 1.7, 1.7);

	makeAnimatedLuaSprite("tordbot", "backgrounds/eddsworld/online/TordBot", 340, -50); -- this red mf
	addAnimationByPrefix("tordbot", "idle", "TordBot0", 24, false)
	addAnimationByPrefix("tordbot", "explode", "TordBotBlowingUp", 24, false)
	addAnimationByIndices("tordbot", "blowidle", "TordBotBlowingUp", "1, 2", 24)

	objectPlayAnimation("tordbot", "idle", true)
	setScrollFactor("tordbot", 0.9, 0.9);
	scaleObject("tordbot", 1.3, 1.3);

	makeLuaSprite("tordBG", "backgrounds/eddsworld/online/TordBG", 20, -1100);
	scaleObject("tordBG", 0.5, 0.5);
	setProperty("tordBG.alpha", 0);

	makeAnimatedLuaSprite("tord2", "backgrounds/eddsworld/online/TordFallin", 600, -845); -- this red mf fallin
	addAnimationByPrefix("tord2", "idle", "TordFlailing", 24, true)
	setScrollFactor("tord2", 0.9, 0.9);
	setProperty("tord2.alpha", 0);
	scaleObject("tord2", 1.3, 1.3);

	makeLuaSprite("cock", "backgrounds/eddsworld/online/CockPitUpClose", -20, -40);
	setScrollFactor("cock", 0, 0);
	scaleObject("cock", 0.6, 0.6);
	setProperty("cock.alpha", 0);

	makeAnimatedLuaSprite("jon", "backgrounds/eddsworld/online/Jon", -815, 235); -- john
	addAnimationByPrefix("jon", "idle", "JonIdle", 24, false)
	addAnimationByPrefix("jon", "punched", "JonPunched0", 24, false)
	addAnimationByPrefix("jon", "punched2", "JonPunched2", 24, false)
	setScrollFactor("jon", 1, 1);
	--setProperty("john.alpha", 0);
	scaleObject("jon", 0.9, 0.9);
	
	makeAnimatedLuaSprite("mark", "backgrounds/eddsworld/online/Mark", -660, 275); -- mark
	addAnimationByPrefix("mark", "idle", "MarkIdle", 24, false)
	addAnimationByIndices("mark", "still", "MarkIdle", "8,9,10,11", 24, true)
	setScrollFactor("mark", 1, 1);
	--setProperty("mark.alpha", 0);
	scaleObject("mark", 0.8, 0.8);

	makeLuaSprite("city", "backgrounds/eddsworld/online/night/SecondParalax", -1390, -500);
	setScrollFactor("city", 0.65, 0.65);
	scaleObject("city", 0.9, 0.8); 

	makeLuaSprite("car", "backgrounds/eddsworld/online/night/Car", -1790, -600);
	setScrollFactor("car", 1.15, 1.15);
	
	makeLuaSprite("fence", "backgrounds/eddsworld/online/night/Fence", -1790, -600);
	setScrollFactor("fence", 1, 1);

	addLuaSprite("sky", false); --bg
	addLuaSprite("cloud", false);
	addLuaSprite("city", false);

	addLuaSprite("tord2", false);
	addLuaSprite("tordbot", false);

	addLuaSprite("houses", false);
	addLuaSprite("doorOpen", false);
	addLuaSprite("pumpkin", false);

	addLuaSprite("mark", false); --dumbasses
	addLuaSprite("jon", false);
	addLuaSprite("fence", false); --fence lol
	
	addLuaSprite("matt", false); -- matt
	addLuaSprite("tom2", false)
	addLuaSprite("tom", true); --tom
	addLuaSprite("gff", false); --gf
	
	addLuaSprite("car", true);
	addLuaSprite("tordBG", false);
	addLuaSprite("cock", true);
end

function onStartCountdown()
	setScrollFactor("gf", 1, 1)	
end