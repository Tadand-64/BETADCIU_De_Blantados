function onCreate()
	makeLuaSprite('bg sky', 'backgrounds/impostor/miragarden/bg sky', -30, 30);
	scaleObject('bg sky', 1, 1);
	setScrollFactor('bg sky', 1, 1);
	setProperty('bg sky.antialiasing', true);
	setObjectOrder('bg sky', 0);

	makeLuaSprite('cloud fathest', 'backgrounds/impostor/miragarden/cloud fathest', 180, 630);
	scaleObject('cloud fathest', 1, 1);
	setScrollFactor('cloud fathest', 1, 1);
	setProperty('cloud fathest.antialiasing', true);
	setObjectOrder('cloud fathest', 1);

	makeLuaSprite('cloud front', 'backgrounds/impostor/miragarden/cloud front', 140, 759.999999999999);
	scaleObject('cloud front', 1, 1);
	setScrollFactor('cloud front', 1, 1);
	setProperty('cloud front.antialiasing', true);
	setObjectOrder('cloud front', 2);

	makeLuaSprite('bigcloud', 'backgrounds/impostor/miragarden/bigcloud', 340, -649.999999999999);
	scaleObject('bigcloud', 1, 1);
	setScrollFactor('bigcloud', 1, 1);
	setProperty('bigcloud.antialiasing', false);
	setObjectOrder('bigcloud', 3);

	makeLuaSprite('cloud 1', 'backgrounds/impostor/miragarden/cloud 1', 689.999999999999, -289.999999999998);
	scaleObject('cloud 1', 1, 1);
	setScrollFactor('cloud 1', 1, 1);
	setProperty('cloud 1.antialiasing', true);
	setObjectOrder('cloud 1', 4);

	makeLuaSprite('cloud 2', 'backgrounds/impostor/miragarden/cloud 2', 79.9999999999993, -540);
	scaleObject('cloud 2', 1, 1);
	setScrollFactor('cloud 2', 1, 1);
	setProperty('cloud 2.antialiasing', true);
	setObjectOrder('cloud 2', 5);

	makeLuaSprite('cloud 3', 'backgrounds/impostor/miragarden/cloud 3', -620, -550);
	scaleObject('cloud 3', 1, 1);
	setScrollFactor('cloud 3', 1, 1);
	setProperty('cloud 3.antialiasing', true);
	setObjectOrder('cloud 3', 6);

	makeLuaSprite('cloud 4', 'backgrounds/impostor/miragarden/cloud 4', -780, -500);
	scaleObject('cloud 4', 1, 1);
	setScrollFactor('cloud 4', 1, 1);
	setProperty('cloud 4.antialiasing', true);
	setObjectOrder('cloud 4', 7);

	makeLuaSprite('glasses', 'backgrounds/impostor/miragarden/glasses', 139.999999999999, 190.000000000003);
	scaleObject('glasses', 1, 1);
	setScrollFactor('glasses', 1, 1);
	setProperty('glasses.antialiasing', true);
	setObjectOrder('glasses', 8);

	makeLuaSprite('lmao', 'backgrounds/impostor/miragarden/lmao', 502.499999999998, 874.999999999999);
	scaleObject('lmao', 1, 1);
	setScrollFactor('lmao', 1, 1);
	addLuaSprite('lmao', false)

	makeAnimatedLuaSprite('grey', 'backgrounds/impostor/miragarden/grey', 997.499999999998, 832.499999999997);
	scaleObject('grey', 1, 1);
	addAnimationByPrefix('grey', '', '', 24, true);
	setScrollFactor('grey', 1, 1);
	setProperty('grey.antialiasing', true);
	setObjectOrder('grey', 12);

	makeLuaSprite('what is this', 'backgrounds/impostor/miragarden/what is this', 1265, 190.000000000001);
	scaleObject('what is this', 1, 1);
	setScrollFactor('what is this', 1, 1);
	setProperty('what is this.antialiasing', true);
	setObjectOrder('what is this', 10);


	makeAnimatedLuaSprite('tomatomongus', 'backgrounds/impostor/miragarden/tomatomongus', 2095, 924.999999999998);
	scaleObject('tomatomongus', 1, 1);
	addAnimationByPrefix('tomatomongus', '', '', 24, true);
	setScrollFactor('tomatomongus', 1, 1);
	setProperty('tomatomongus.antialiasing', true);
	setObjectOrder('tomatomongus', 13);

	makeAnimatedLuaSprite('blackrobot', 'backgrounds/impostor/miragarden/blackrobot', 2375, 1020);
	scaleObject('blackrobot', 1, 1);
	addAnimationByPrefix('blackrobot', '', '', 24, true);
	setScrollFactor('blackrobot', 1, 1);
	setProperty('blackrobot.antialiasing', true);
	setObjectOrder('blackrobot', 18);

	makeAnimatedLuaSprite('blue', 'backgrounds/impostor/miragarden/blue', 170, 1002.499999999997);
	addAnimationByPrefix('blue', 'blue', 'blue', 24, false);
	scaleObject('blue', 1, 1);
	setScrollFactor('blue', 1, 1);
	addLuaSprite('blue', true)

	makeLuaSprite('front pot', 'backgrounds/impostor/miragarden/front pot', 34.9999999999975, 1600);
	scaleObject('front pot', 1, 1);
	setScrollFactor('front pot', 1, 1);
	addLuaSprite('front pot', true)

	makeAnimatedLuaSprite('vines', 'backgrounds/impostor/miragarden/vines', 334.999999999995, -305);
	scaleObject('vines', 1, 1);
	addAnimationByPrefix('vines', '', '', 24, true);
	setScrollFactor('vines', 1, 1);
	setProperty('vines.antialiasing', true);
	setObjectOrder('vines', 20);

end

function onBeatHit()
	playAnim('blue','blue',true)
end