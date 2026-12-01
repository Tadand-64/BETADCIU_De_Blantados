function onCreate()
	-- background shit

	makeLuaSprite('SS_sky', 'backgrounds/mm/starman/SS_sky', -1100, -600);
	setScrollFactor('SS_sky', 0.1, 0.1)
    addLuaSprite('SS_sky',false)

	makeLuaSprite('SS_castle', 'backgrounds/mm/starman/SS_castle', -1125, -600);
	setScrollFactor('SS_castle', 0.2, 0.2)
    addLuaSprite('SS_castle',false)

    makeAnimatedLuaSprite('Starman_BG_Fire_Assets','backgrounds/mm/starman/Starman_BG_Fire_Assets', -1400, -850)
	addAnimationByPrefix('Starman_BG_Fire_Assets','idle','fire anim effect',24,true);
	setScrollFactor('Starman_BG_Fire_Assets', 0.4, 0.4)
    addLuaSprite('Starman_BG_Fire_Assets',false)

    makeAnimatedLuaSprite('Starman_BG_Fire_Assets2','backgrounds/mm/starman/Starman_BG_Fire_Assets', 700, -850)
	addAnimationByPrefix('Starman_BG_Fire_Assets2','idle','fire anim effect',24,true);
	setScrollFactor('Starman_BG_Fire_Assets2', 0.4, 0.4)
    addLuaSprite('Starman_BG_Fire_Assets2',false)
    setProperty('Starman_BG_Fire_Assets2.flipX', true)

	makeLuaSprite('SS_farplatforms', 'backgrounds/mm/starman/SS_farplatforms', 650, 600);
	setScrollFactor('SS_farplatforms', 0.55, 0.55)
    addLuaSprite('SS_farplatforms',false)

	makeLuaSprite('SS_farplatforms-2', 'backgrounds/mm/starman/SS_farplatforms-2', 1100, 100);
	setScrollFactor('SS_farplatforms-2', 0.55, 0.55)
    addLuaSprite('SS_farplatforms-2',false)

	makeLuaSprite('SS_powblock', 'backgrounds/mm/starman/SS_POWblock', 835, 610);
	setScrollFactor('SS_powblock', 0.55, 0.55)
    addLuaSprite('SS_powblock',false)

	makeLuaSprite('SS_midplatforms', 'backgrounds/mm/starman/SS_midplatforms', -50, -300);
	setScrollFactor('SS_midplatforms', 0.65, 0.65)
    addLuaSprite('SS_midplatforms',false)

	makeLuaSprite('oppo-pad', 'backgrounds/mm/starman/pads-oppo', -400, 675);
	setScrollFactor('oppo-pad', 1, 1)
    addLuaSprite('oppo-pad',false)

	makeLuaSprite('other-plat', 'backgrounds/mm/starman/SS_floor-platform', 2400, 825);
	setScrollFactor('other-plat', 1, 1)
    addLuaSprite('other-plat',false)

	makeLuaSprite('player-pad', 'backgrounds/mm/starman/pads-play', 1500, 675);
	setScrollFactor('player-pad', 1, 1)
    addLuaSprite('player-pad',false)

	makeLuaSprite('SS_foreground', 'backgrounds/mm/starman/SS_foreground', -1050, 700);
	scaleObject('SS_foreground', 0.9, 1);
	setScrollFactor('SS_foreground', 1.2, 1)
    addLuaSprite('SS_foreground',true)

    makeAnimatedLuaSprite('SS_GF_scared_Assets','characters/SS_GF_scared_Assets',1900,400)
	addAnimationByIndices('SS_GF_scared_Assets','danceLeft','GF Dancing Beat','0,1,2,3,4,5,6,7,8,9,10,11,12,13',24);
	addAnimationByIndices('SS_GF_scared_Assets','danceRight','GF Dancing Beat','14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29',24);
    addLuaSprite('SS_GF_scared_Assets',false)
end

function onBeatHit()
	if curBeat % (getProperty('gfSpeed') * 2) == 0 then
		playAnim('SS_GF_scared_Assets', 'danceLeft', true)
	else
		playAnim('SS_GF_scared_Assets', 'danceRight', true)
	end
end