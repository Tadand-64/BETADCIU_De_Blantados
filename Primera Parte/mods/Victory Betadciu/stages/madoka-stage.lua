function onCreate()
	makeLuaSprite('bg', 'backgrounds/hq/madoka/background', -430, 210)
	addLuaSprite('bg', false)
	scaleObject('bg', 1.3, 1.3)
	
	makeLuaSprite('candy', 'backgrounds/hq/madoka/objects1', -110, 160)
	addLuaSprite('candy', false)
	
	makeLuaSprite('candles', 'backgrounds/hq/madoka/objects2', -230, 50)
	addLuaSprite('candles', false)
	setScrollFactor('candles', 0.8, 0.7)
	
	makeLuaSprite('floor', 'backgrounds/hq/madoka/floor', -320, 80)
	addLuaSprite('floor', false)
	scaleObject('floor', 1.1, 1.1)
	
	makeAnimatedLuaSprite('mami', 'backgrounds/hq/madoka/vibe_mami', 1250, 533)
	addAnimationByPrefix('mami', 'idle', 'mami cheer', 24, true)
	addLuaSprite('mami', false)
	scaleObject('mami', 0.7, 0.7)
	
	makeAnimatedLuaSprite('sayaka', 'backgrounds/hq/madoka/vibe_sayaka', 60, 613)
	addAnimationByPrefix('sayaka', 'idle', 'sayaka cheer', 24, true)
	addLuaSprite('sayaka', false)
	scaleObject('sayaka', 0.8, 0.8)

	--gf stuff
	makeAnimatedLuaSprite('speaker', 'characters/hq-speakersmain', 530, 825);
	addAnimationByIndices('speaker', 'danceRight', "speaker dancing beat", "15,16,17,18,19,20,21,22,23,24,25,26,27,28,29", 24)
	addAnimationByIndices('speaker', 'danceLeft', "speaker dancing beat", "30,0,1,2,3,4,5,6,7,8,9,10,11,12,13,14", 24)
	addLuaSprite('speaker', false)

end

danced = false

function onBeatHit()
	if curBeat % getProperty('gfSpeed') == 0 then	
		playAnim('mami','idle',true)
		playAnim('sayaka','idle',true)

		if not danced then
			playAnim("speaker", "danceLeft", true)
			danced = not danced
		else
			playAnim("speaker", "danceRight", true)
			danced = not danced
		end
	end
end