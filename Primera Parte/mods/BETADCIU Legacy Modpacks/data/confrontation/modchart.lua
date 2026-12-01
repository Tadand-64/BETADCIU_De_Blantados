-- ==== [Compat BETADCIU Legacy 1.8.1 -> Reworked 1.2.0] (agregado automaticamente) ====
__LGCOMPAT = __LGCOMPAT or {tw = {}, n = 0, fake = {cameraSystem = 'betadciu', totalDamageTaken = 0, bfStrumStyle = ''}}
do
	local L = __LGCOMPAT
	local A = {}
	for _, n in ipairs({'changeIcon', 'cameraShake', 'cameraFlash', 'cameraFade', 'playAnim', 'setGraphicSize', 'screenCenter', 'changeDadAuto', 'changeBFAuto', 'doTweenAlpha', 'doTweenZoom', 'doTweenX', 'doTweenY', 'noteTweenY', 'getRandomFloat', 'getRandomInt', 'removeLuaScript', 'callMethod', 'setPropertyFromGroup', 'initLuaShader', 'setCameraShader', 'setSpriteShader', 'setShaderFloat', 'removeCameraShader'}) do A[n] = _G[n] end
	L.A = L.A or A; A = L.A
	local function def(n, f) if _G[n] == nil then _G[n] = f end end
	local function hex(r, g, b) return string.format('%02X%02X%02X', math.floor(r or 255), math.floor(g or 255), math.floor(b or 255)) end
	local CAMS = {game = 'camGame', camgame = 'camGame', hud = 'camHUD', camhud = 'camHUD', other = 'camOther', camother = 'camOther'}
	local function cam(c) if c == nil or c == '' then return 'camGame' end return CAMS[string.lower(c)] or c end
	local function shortCam(c) local k = cam(c); if k == 'camHUD' then return 'hud' elseif k == 'camOther' then return 'other' end return 'game' end
	local function tag(prefix, cb, arg)
		L.n = L.n + 1
		local t = '__lg_' .. prefix .. L.n
		if cb ~= nil and cb ~= '' then L.tw[t] = {cb, arg} end
		return t
	end

	-- Propiedades que el motor Reworked ya no tiene
	local ALIAS = {healthBarBG = 'healthBar.bg', timeBarBG = 'timeBar.bg', camFollowPos = 'camFollow'}
	local FAKE = {cameraSystem = true, totalDamageTaken = true, bfStrumStyle = true, disableSenTanIcons = true,
		['Stage.stopBGDancing'] = true, ['Stage.pixelShitPart1'] = true, ['Stage.pixelShitPart2'] = true}
	local STAGEOK = {['Stage.curStage'] = 1, ['Stage.gfXOffset'] = 1, ['Stage.gfYOffset'] = 1, ['Stage.bfXOffset'] = 1, ['Stage.bfYOffset'] = 1,
		['Stage.dadXOffset'] = 1, ['Stage.dadYOffset'] = 1, ['Stage.hideGirlfriend'] = 1, ['Stage.camZoom'] = 1, ['Stage.altPrefix'] = 1, ['Stage.altSuffix'] = 1}
	local function fix(v)
		if type(v) ~= 'string' then return v end
		local root, rest = string.match(v, '^([%w_]+)(.*)$')
		if root and ALIAS[root] then return ALIAS[root] .. rest end
		if root == 'Stage' and not STAGEOK[v] and string.sub(rest, 1, 1) == '.' then return string.sub(rest, 2) end
		return v
	end
	L.fix = fix
	if not L.wrapped then
		L.wrapped = true
		local gp, sp = getProperty, setProperty
		if gp then getProperty = function(v, ...) if FAKE[v] then return L.fake[v] end return gp(fix(v), ...) end end
		local gpc = getPropertyFromClass
		if gpc then getPropertyFromClass = function(c, v, ...)
			if c == 'flixel.FlxG' and v == 'save.data.botplay' then return gp('cpuControlled') end
			if c == 'flixel.FlxG' and v == 'save.data.downscroll' then return downscroll end
			if c == 'flixel.FlxG' and v == 'save.data.poltatoPC' then return false end
			return gpc(c, v, ...)
		end end
		if sp then setProperty = function(v, val, ...) if FAKE[v] then L.fake[v] = val; return val end return sp(fix(v), val, ...) end end
	end

	-- Scripts de escenario: recordar sus sprites para ocultarlos cuando el escenario cambia
	if type(scriptName) == 'string' and string.find(string.lower(scriptName), '/stages/', 1, true) and not L.stageWrapped then
		L.stageWrapped = true
		L.stageTags = {}
		for _, fn in ipairs({'makeLuaSprite', 'makeAnimatedLuaSprite', 'makeLuaText', 'makeLuaBackdrop'}) do
			local orig = _G[fn]
			if type(orig) == 'function' then
				_G[fn] = function(t, ...) if type(t) == 'string' then L.stageTags[t] = true end return orig(t, ...) end
			end
		end
	end
	def('RGBColor', function(r, g, b, a)
		local v = math.floor(a or 255) * 16777216 + math.floor(r or 0) * 65536 + math.floor(g or 0) * 256 + math.floor(b or 0)
		if v >= 2147483648 then v = v - 4294967296 end
		return v
	end)
	def('addCamZoom', function(z) setProperty('camGame.zoom', getProperty('camGame.zoom') + (z or 0)) end)
	def('addHudZoom', function(z) setProperty('camHUD.zoom', getProperty('camHUD.zoom') + (z or 0)) end)
	def('changeBFIcon', function(id) A.changeIcon('iconP1', id) end)
	def('changeDadIcon', function(id) A.changeIcon('iconP2', id) end)
	def('changeBFIconNew', function(id) A.changeIcon('iconP1', id) end)
	def('changeDadIconNew', function(id) A.changeIcon('iconP2', id) end)
	def('stopIdle', function(id, b) setProperty(id .. '.stopIdle', b == true) end)
	def('shakeCam', function(i, d) A.cameraShake('game', i, d) end)
	def('shakeHUD', function(i, d) A.cameraShake('hud', i, d) end)
	def('flashCam', function(r, g, b, d, f, c) A.cameraFlash(shortCam(c), hex(r, g, b), d or 1, f == true) end)
	def('flashCamHUD', function(r, g, b, d, f) A.cameraFlash('hud', hex(r, g, b), d or 1, f == true) end)
	def('fadeCam', function(r, g, b, d, f, c) A.cameraFade(shortCam(c), hex(r, g, b), d or 1, true, f ~= true) end)
	def('fadeCamPsych', function(c, color, d, fadeOut, forced) A.cameraFade(shortCam(c), color, d or 1, forced == true, fadeOut == true) end)
	def('flashCamPsych', function(c, color, d, forced) A.cameraFlash(shortCam(c), color, d or 1, forced == true) end)
	def('getCameraX', function() return getProperty('camGame.x') end)
	def('getCameraY', function() return getProperty('camGame.y') end)
	def('removeCurrentTrackedAsset', function() end)
	def('removeCurrentTrackedSound', function() end)
	def('playBGAnimation', function(id, anim, force, rev) A.playAnim(id, anim, force == true, rev == true) end)
	def('playBGAnimation2', function(id, anim, force, rev) A.playAnim(id, anim, force == true, rev == true) end)
	def('setActorScale', function(s, id)
		local w = getProperty(id .. '.width')
		if w then A.setGraphicSize(id, math.floor(w * s), 0, true) end
	end)
	def('setActorScreenCenter', function(id, pos) A.screenCenter(id, pos or 'xy') end)
	def('changeDadCharacter', function(id, x, y)
		A.changeDadAuto(id)
		if x then setProperty('dad.x', x) end
		if y then setProperty('dad.y', y) end
	end)
	def('changeBoyfriendCharacter', function(id, x, y)
		A.changeBFAuto(id)
		if x then setProperty('boyfriend.x', x) end
		if y then setProperty('boyfriend.y', y) end
	end)
	def('tweenAlpha', function(obj, value, time, ease) A.doTweenAlpha(tag('a'), obj, value, time or 1, ease or 'linear') end)
	def('tweenCameraZoomIn', function(z, t, ease, cb) A.doTweenZoom(tag('z', cb, 'camera'), 'camGame', z, t or 1, ease or 'cubeIn') end)
	def('tweenCameraZoomOut', function(z, t, ease, cb) A.doTweenZoom(tag('z', cb, 'camera'), 'camGame', z, t or 1, ease or 'cubeOut') end)
	def('tweenCameraZoom', function(z, t, cb) A.doTweenZoom(tag('z', cb, 'camera'), 'camGame', z, t or 1, 'linear') end)
	def('tweenHudZoom', function(z, t, cb) A.doTweenZoom(tag('z', cb, 'camera'), 'camHUD', z, t or 1, 'linear') end)
	def('doTweenScaleX', function(t, obj, v, d, e) A.doTweenX(t, obj .. '.scale', v, d or 1, e or 'linear') end)
	def('doTweenScaleY', function(t, obj, v, d, e) A.doTweenY(t, obj .. '.scale', v, d or 1, e or 'linear') end)
	def('tweenY', function(n, y, t, e) A.noteTweenY(tag('ny'), n, y, t or 1, e or 'linear') end)
	def('tweenCamZoom', function(z, t) A.doTweenZoom(tag('z'), 'camGame', z, t or 1, 'linear') end)
	def('generateRandomInt', function(a, b) return A.getRandomInt(a, b) end)
	def('offCamFollow', function() setProperty('isCameraOnForcedPos', false) end)
	def('generateNumberFromRange', function(a, b) return A.getRandomFloat(a, b) end)
	def('closeLuaScript', function(f) A.removeLuaScript(f) end)
	def('playStrumAnim', function(isDad, id, time)
		local grp = isDad and 'opponentStrums' or 'playerStrums'
		pcall(function()
			A.callMethod(grp .. '.members[' .. math.floor(id or 0) .. '].playAnim', {'confirm', true})
			A.setPropertyFromGroup(grp, math.floor(id or 0), 'resetAnim', time or 0.15)
		end)
	end)

	local SH = {grayscale = 'grayscale', greyscale = 'grayscale', ca = 'chromaticabberation', chromaticabberation = 'chromaticabberation',
		invert = 'invert', invertcolor = 'invert', bloom = 'bloom', glitch = 'glitch', sketch = 'sketch', desaturation = 'desaturation', fisheye = 'fisheye', distortion = 'distortbg'}
	def('addEffect', function(obj, effect, v1)
		local sh = SH[string.lower(effect or 'grayscale')] or 'grayscale'
		A.initLuaShader(sh)
		local c = CAMS[string.lower(obj or '')]
		if c then A.setCameraShader(c, sh) else A.setSpriteShader(obj, sh) end
		if sh == 'chromaticabberation' and v1 then A.setShaderFloat(c or obj, 'offset', v1, sh) end
	end)
	def('clearEffects', function(c) A.removeCameraShader(cam(c)) end)
end
-- ==== [fin compat] ====

	
function start(song) 	
	--removeCurrentTrackedAsset('backgrounds/sonic/exe/sonicJUMPSCARE')
	--doFunction('uncacheImage', 'backgrounds/sonic/exe/sonicJUMPSCARE')

	addTheDamnSprites()

	makeQTStage() -- the transition needs me to make the stage in the lua itself.

	makeLuaCharacter('boyfriend1', 'agoti', true, false)
	setProperty('boyfriend1.x', 760)
	setProperty('boyfriend1.y', 100)
	setObjectOrder('boyfriend1', getObjectOrder('tv') + 1)
	setProperty('boyfriend1.alpha', 0)

	addToPaths('dad')
	addToPaths('bf')
end

local mustHit = false
xx = 920;
yy = 750;
xx2 = 1320;
yy2 = 800;
xx3 = 0;
yy3 = 0;
ofs = 30;
tweenNo = 0;
loadChars = false;

function onStartCountdown()	
	stopFollow = false
	snapCam(xx + 50, yy - 50)
    setProperty('camFollow.x', xx)
    setProperty('camFollow.y', yy)
end

function update(elapsed) 
	local currentBeat = (songPos / 1000)*(bpm/60)

	if (getProperty('dad.animation.name') == 'idle' or getProperty('dad.animation.name') == 'danceRight') and mustHit == false and stopFollow == false and (getProperty('dad1.animation.name') == 'idle' or getProperty('dad1.animation.name') == 'danceRight') then
        setCamFollow(xx, yy)
    end

    if (getProperty('boyfriend.animation.name') == 'idle' or getProperty('boyfriend.animation.name') == 'danceRight') and mustHit == true and stopFollow == false and (getProperty('boyfriend1.animation.name') == 'idle' or getProperty('boyfriend1.animation.name') == 'danceRight') then
        setCamFollow(xx2, yy2)
    end

	if cameraShake == true then
        shakeCam(0.004, 0.01)
		shakeHUD(0.004, 0.01)
    end

	if cameraShakeDeluxe == true then
        shakeCam(0.009, 0.01)
		shakeHUD(0.009, 0.01)
    end

	if cameraShakeLite == true then
        shakeCam(0.002, 0.01)
		shakeHUD(0.002, 0.01)
    end

	for i = 0,3 do
        setPropertyFromGroup('strumLineNotes', i, 'alpha', getProperty('strumTweenObject.alpha'))
    end

	for i = 4,7 do
        setPropertyFromGroup('strumLineNotes', i, 'alpha', getProperty('strumTweenObject2.alpha'))
    end
end

daFrame = 0
cameraShake = false
cameraShakeLite = false
cameraShakeDeluxe = false
ogCamY = 0
path = ""
charPaths = {}



function beatHit(beat) 

end

function stepHit(step) 

	if curStep == 1 then
	
	end

	if curStep == 16 then
	
	end

	if curStep == 192 then
		changeDadAuto2('piracy-sonic')
		yy = 700
	end

	if curStep == 256 then
		changeBFAuto2('piracy-tails')
	end
	
	if curStep == 320 then
		changeDadAuto2('haachama')
		yy = 750
	end

	if curStep == 384 then
		changeBFAuto2('bf-aloe')
	end

	if curStep == 432 or curStep == 688 or curStep == 752 then
		stopFollow = true
		setCamFollow(xx - 150, yy - 50)
		tweenCameraZoomIn(1.4, 0.5, "cubeinout")
		setProperty('defaultCamZoom', 1.4)  
	end

	if curStep == 440 or curStep == 2136 then	
		cameraShake = true
	end

	if curStep == 760 then	
		cameraShakeLite = true
	end

	if curStep == 448 or curStep == 704 or curStep == 768 then
		stopFollow = false
		cameraShake = false
		doLaughZooms = false
		setProperty('defaultCamZoom', 1)  
	end

	if curStep == 448 then
		changeDadAuto2('spy')
		yy = 700
		yy2 = 700
	end

	if curStep == 512 then
		changeBFAuto2('scout')
	end

	if curStep == 576 then
		changeDadAuto2('tord-c')
	end

	if curStep == 640 then
		changeBFAuto2('tom-c')
	end

	if curStep == 696 then
		doLaugh = true
		playDadSing = false
		stopIdle('dad', true)
		cameraShake = true
	end

	if curStep == 688 then
		runTimer('flashText', 0.0001)
	end

	if curStep == 696 then
		for i = 0,3 do 
            noteTweenX('daTimer'..i, i, getPropertyFromGroup('strumLineNotes', i, 'x') + 300, 0.2, 'quadinout')
        end
		for i = 4,7 do 
            noteTweenX('daTimer'..i, i, getPropertyFromGroup('strumLineNotes', i, 'x') - 340, 0.2, 'quadinout')
        end
		doTweenAlpha('strumTween2', 'strumTweenObject2', 0, 0.5, 'cubein')
	end

	if curStep == 704 then
		stopFollow = true
		setProperty('camGame.zoom', 1.5)
		setProperty('defaultCamZoom', 1.5)
	end

	if curStep == 704 then
		doLaugh = false
		playDadSing = true
		changeDadAuto2('blantad')
		cancelTimer('flashText')
		cancelTimer('flashText2')
		setProperty('followText.alpha', 0)
		xx2 = 1270
		yy = 700
		yy2 = 800
		snapMode = true;
	end

	if curStep == 708 then
		changeBFAuto2('serk')
	end

	if curStep == 720 then
		changeDadAuto2('peasus')
		yy = 650
	end

	if curStep == 724 then
		changeBFAuto2('bf-demoncesar')
		yy2 = 900
	end

	if curStep == 736 then
		changeDadAuto2('monika-real')
		yy = 700
	end

	if curStep == 740 then
		changeBFAuto2('2vplus-senpai-giddy')
		yy2 = 700
	end

	if curStep == 752 then
		playActorAnimation('dad', 'singUP', true, false, 3)
		stopIdle('dad', true)
		snapMode = false;
		for i = 4,7 do 
            noteTweenX('daTimer'..i, i, getPropertyFromGroup('strumLineNotes', i, 'x') + 340, 0.2, 'quadinout')
        end
		for i = 0,3 do 
            noteTweenX('daTimer'..i, i, getPropertyFromGroup('strumLineNotes', i, 'x') - 300, 0.2, 'quadinout')
        end
		doTweenAlpha('strumTween2', 'strumTweenObject2', 1, 0.5, 'cubein')
	end

	if curStep == 768 then
		xx2 = 1320
		changeDadAuto2('mom')
		changeBFAuto2('2vplus-senpai-angry')
		cameraShakeLite = false
	end

	if curStep == 772 then
		changeBFAuto2('peri')
	end
	
	if curStep == 784 then
		changeDadAuto2('meri-evil')
	end

	if curStep == 788 then
		yy2 = 800
		changeBFAuto2('ron-injured')
	end

	if curStep == 800 then
		changeDadAuto2('ski-manifest')
	end

	if curStep == 804 then
		changeBFAuto2('sky-ski-manifest')
	end

	if curStep == 704 or curStep == 712 or curStep == 720 or curStep == 728 or curStep == 736 or curStep == 744 or curStep == 752 or curStep == 760 then
		snapCam(xx - 200, yy - 100)
		setProperty('camFollow.x', xx - 200)
		setProperty('camFollow.y', yy - 100)
	end

	if curStep == 704+4 or curStep == 712+4 or curStep == 720+4 or curStep == 728+4 or curStep == 740 or curStep == 748 or curStep == 756 then
		snapCam(xx2 + 200, yy2 - 100)
		setProperty('camFollow.x', xx2 + 200)
		setProperty('camFollow.y', yy2 - 100)
	end

	if curStep == 812 then
		stopFollow = true
		yy2 = 700
		setCamFollow(xx2 + 200, yy2 - 50)
		tweenCameraZoomIn(1.4, 0.5, "quadin")
		setProperty('defaultCamZoom', 1.4)  
		doTweenAlpha('camTwen', 'camHUD', 0, 0.5, 'quadin')
	end

	if curStep == 816 then
		stopIdle('boyfriend', true)
		playBFSing = false
		playActorAnimation('boyfriend', 'scream', true, false)
		cameraShakeDeluxe = true
	end

	if curStep >= 832 and curStep < 1216 and getPropertyFromClass('PlayState', 'curStage') ~= 'knucklesplace' then
		setProperty('screen.alpha', 1)
		doTweenAlpha('screenfade', 'screen', 0, 4)
		setProperty('camHUD.alpha', 1)
		changeStage('knucklesplace')
		changeDadAuto2('knuckles-m')
		changeBFAuto2('soul-knuckles')
		xx = 920;
		yy = 750;
		xx2 = 1320;
		yy2 = 800;
		snapCam(xx + 50, yy - 50)
		setProperty('camFollow.x', xx)
		setProperty('camFollow.y', yy)
	end

	if curStep == 832 then
		stopFollow = false
		playBFSing = true
		cameraShakeDeluxe = false
	end

	if curStep == 960 then
		changeDadAuto2('matpat-o')
		xx = 920;
		yy = 700;
		xx2 = 1320;
		yy2 = 700;
	end

	if curStep == 1024 then
		changeBFAuto2('matpat-jat')
	end

	if curStep == 1088 then
		changeDadAuto2('mami-vm-holy')
	end

	if curStep == 1152 then
		changeBFAuto2('sayaka-embed')
	end

	if curStep >= 1216 and curStep < 1368 and getPropertyFromClass('PlayState', 'curStage') ~= 'tailsplace' then
		setProperty('screen.alpha', 1)
		doTweenAlpha('screenfade', 'screen', 0, 4)
		changeStage('tailsplace')
		changeDadAuto('sonic-exe-animations', false, true)
		
		doGetYaAnim()
		changeBFAuto('soul-tails')
		setProperty('defaultCamZoom', 1.4)  
		setProperty('camHUD.alpha', 0)
		stopFollow = true
		xx = 920;
		yy = 750;
		xx2 = 1320;
		yy2 = 800;
		snapCam(xx - 150, yy - 50)
		setProperty('camFollow.x', xx - 100)
  		setProperty('camFollow.y', yy)
	end

	if curStep == 1338 then
		setProperty('screen.alpha', 1)
		playSound('exeappear')
		stopFollow = false
	end

	if curStep == 1342 then
		for i = 1, #charPaths do
			removeCurrentTrackedAsset(charPaths[i])
			doFunction('uncacheImage', charPaths[i])
		end
	end

	if curStep >= 1368 and curStep < 1600 and getPropertyFromClass('PlayState', 'curStage') ~= 'exestage' then
		setProperty('camHUD.alpha', 1)
		cameraShakeLite = false
		setProperty('screen.alpha', 0)
		changeStage('exestage')
		changeGFAuto('nogf')
		changeDadAuto('sonic-exe-animations', false, true)
		changeBFAuto('soul-tails')
		xx = 640
		yy = 520
		xx2 = 900
		yy2 = 530
		snapCam(xx + 50, yy - 50)
		setProperty('camFollow.x', xx)
  		setProperty('camFollow.y', yy)
	end

	if curStep == 1470 then
		setProperty('daJumpscare.alpha', 1)
		objectPlayAnimation('daJumpscare', 'jump', true)
		playSound('jumpscare')
		playSound('datOneSound')
	end

	if curStep == 1368 then	
		setProperty('red.alpha', 1)
		doTweenAlpha('redfade', 'red', 0, 1)
		setProperty('camGame.zoom', 2)
		setProperty('camHUD.zoom', 2)
		tweenCameraZoomIn(1, 1, "cubeinout")
		tweenHudZoom(1, 0.7, "cubeinout")
        setProperty('defaultCamZoom', 1)  
		doLaugh = true
		cameraShake = true
	end

	if getProperty('dad.animation.curAnim.name') == 'iamgod' and getProperty('dad.animation.curAnim.curFrame') >= 45 and getProperty('dad.animation.curAnim.curFrame') < 49 then
		cameraShakeLite = false
		shakeCam(0.008, 1)
		runTimer('onShakeLite', 1)
	end

	if curStep == 1376 then
		doLaugh = false
		cameraShake = false
		playDadSing = true
	end

	if curStep  == 1616 then
		stopFollow = true
		doTweenY('camTween', 'camFollow', getProperty('camFollow.y') + 2000, 2, 'cubeinout')
		doTweenAlpha('iconTween1', 'iconP1', 0, 1)
		doTweenAlpha('iconTween2', 'iconP2', 0, 1)
		doTweenAlpha('strumTween', 'strumTweenObject', 0.5, 2, 'cubeinout')
		doTweenAlpha('strumTween2', 'strumTweenObject2', 0.5, 2, 'cubeinout')
		runTimer('changeToDepths', 1.5)
	end

	if curStep == 1744 then
		stopFollow = true
		doTweenY('camTween', 'camGame', getProperty('camGame.y') + 2000, 2, 'cubeinout')
		doTweenAlpha('iconTween1', 'iconP1', 0, 1)
		doTweenAlpha('iconTween2', 'iconP2', 0, 1)
		doTweenAlpha('strumTween', 'strumTweenObject', 1, 2, 'cubeinout')
		doTweenAlpha('strumTween2', 'strumTweenObject2', 1, 2, 'cubeinout')
		runTimer('changeToNeo', 1.3)
	end

	if curStep == 1792 then
		cameraFlash('hud', '0xFF57D629', 0.5)
		changeStage('lava')
		changeDadAuto2('wbshaggy')
		playSound('shagFly')
		changeBFAuto2('bf')
		changeGFAuto('nogf')
		setObjectOrder('dad1', getObjectOrder('gf') + 1)
		setProperty('dad1.alpha', 1)
		xx = 400
		yy = 220
		xx2 = 900
		yy2 = 530	
	end

	if curStep == 1820 then
		playSound('change', 0.7)
	end

	if curStep == 1824 then
		doTweenZoom('camGame', 'camGame', 1.3, (stepCrochet * 4 / 1000), "elasticinout")
		setProperty('defaultCamZoom', 1.3)
		xx3 = 800
		yy3 = 300
		xx2 = 1000
		yy2 = 550	
		changeDadIcon('pico')
		updateHealthbar(getProperty('dad1.iconColor'), '')
	end

	if curStep == 1856 then
		changeStage('arcade2')
		setObjectOrder('screenshot', 0)
		setProperty('screenshot.alpha', 1)
		setProperty('camGame.zoom', 5)
		snapCam(843, 350)
		setProperty('dad1.alpha', 0)
		changeGFAuto('gf-kapi-boombox')
		setProperty('gf.x', 460)
		setProperty('gf.y', 550)
		changeDadAuto2('kapi2')
		changeBFAuto2('natsuki')
		xx = 520;
		yy = 540;
		xx2 = 820;
		yy2 = 540;
	end

	if curStep == 1880 then
		doTweenX('nyeh', 'grabby', 0, 0.3, 'cubeinout')
	end

	if curStep == 1888 then
		doTweenX('nyeh2', 'grabby', -1500, 0.3, 'cubeinout')
		setProperty('Stage.dadXOffset', 0)
		setProperty('Stage.dadYOffset', 80)
		xx3 = 520;
		yy3 = 540;
		xx4 = 820;
		yy4 = 500;
		changeLuaCharacter('dad1', 'kb')
		setProperty('dad1.x', getProperty('dad1.x') + 2500)
		setProperty('boyfriend1.x', getProperty('boyfriend1.x') + 2500)

		changeDadIcon(getProperty('dad1.healthIcon'))
		changeBFIcon(getProperty('boyfriend1.healthIcon'))

		updateHealthbar(getProperty('dad1.iconColor'), getProperty('boyfriend1.iconColor'))
		
		doTweenX('dad1tween', 'dad1', getProperty('dad1'..'.x') - 2500, 0.3, 'cubeinout')
		doTweenX('bfd1tween', 'boyfriend1', getProperty('boyfriend1'..'.x') - 2500, 0.3, 'cubeinout')
		setProperty('dad1.alpha', 1)
		setProperty('boyfriend1.alpha', 1)

		for i = 1,#daStuff do

			if i == 1 then
			
			else
				setObjectOrder(daStuff[i], getObjectOrder(daStuff[i]) + 1)
			end
			doTweenX(daStuff[i]..'tween', daStuff[i], getProperty(daStuff[i]..'.x') - 2500, 0.3, 'cubeinout')
			setProperty(daStuff[i]..'.alpha', 	1)
		end

		setObjectOrder('streetBG', getObjectOrder('boyfriend') + 1)
		setObjectOrder('streetFront', getObjectOrder('streetBG') + 1)
		setObjectOrder('tv', getObjectOrder('streetFront') + 1)

		setObjectOrder('dad1', getObjectOrder('tv')+1)
		setObjectOrder('boyfriend1', getObjectOrder('dad1') + 1)
	end

	if curStep == 2016 then
		for i = 1,#daStuff do
			setProperty(daStuff[i]..'.alpha', 	0)
		end
		setProperty('screenshot.alpha', 0)
		setProperty('dad1.alpha', 0)
		setProperty('boyfriend1.alpha', 0)
		playSound('takijumpscare', 0.8, 'takisound')
		setProperty('takijump.alpha', 1)
		--objectPlayAnimation('takijump', 'jump')
		runTimer('takifade', 0.2)
		changeStage('takiStage')
		xx = 880;
		yy = 550;
		xx2 = 1250;
		yy2 = 600;
		changeGFAuto('nogf')
		changeDadAuto('taki')
		changeBFAuto('tankman')
		setObjectOrder('moreDark', getObjectOrder('scoreTxt') + 1)
	end

	if curStep == 2128 then
		stopFollow = true
		setCamFollow(xx - 150, yy - 50)
		tweenCameraZoomIn(1.4, 0.5, "cubeinout")
		setProperty('defaultCamZoom', 1.4)  
	end

	if curStep == 2144 then
		cameraShake = false
		stopFollow = false
		xx = 500;
		yy = 375;
		xx2 = 1100;
		yy2 = 375;
		changeStage('nevada')
		changeGFAuto('nogf')
		changeDadAuto('tricky-small')
		changeBFAuto('hank')
		callScript('characters/tricky-small.lua', 'createSpookyText', {'STAGE CHANGE', false})
	end

	if curStep == 2264 then
		playSound('warpsound')
		tweenColor('white', 0.2, RGBColor(255,0,0), RGBColor(255,216,0))
		runTimer('colorTween', 0.2)
		--doTweenColor('white', 'white', '0XFFFFD800', 0.2)

		setProperty('white.alpha', 0.4)
	end

	if curStep == 2272 then
		doTweenAlpha('whatever', 'white', 0, 0.7)
		tweenColor('white', 0.2, RGBColor(255,255,255), RGBColor(255,216,0))
		runTimer('reverseColorTween', 0.2)
		--doTweenColor('white', 'white', '0XFFFFD800', 0.2)
		
		changeStage('DorklyHill')
		setProperty('defaultCamZoom', 0.7)
		setProperty('gf.alpha', 0)
		changeDadAuto('dorkly-sonic')
		changeBFAuto('tails-fm')

		xx = 500;
		yy = 475;
		xx2 = 800;
		yy2 = 475;
	end

	if curStep == 2391 then
		playBGAnimation('intro', 'enter', true, true)
	end

	if curStep == 2392 then
		playSound('cupheadenter')
		setProperty('intro.alpha', 1)
	end

	if curStep == 2400 then
		xx = 550;
		yy = -405;
		xx2 = 2000;
		yy2 = 0;
		ofs = ofs / 0.6	
		changeStage('devilroom')
		changeDadAuto('devil-big')
		changeBFAuto('cuphead')
		playBGAnimation('intro', 'enter', true, false)
	end

	if curStep == 2528  then
		ofs = 30
		xx = 500;
		yy = 475;
		xx2 = 950;
		yy2 = 475;
		changeStage('roomnonsense')
		changeGFAuto('nogf')
		setProperty('gf.alpha', 1)
		changeDadAuto('nonsense')
		changeBFAuto('taeyai')
		playSound('nonsenseboom')
		setProperty('boom.alpha', 1)
		playBGAnimation('boom', 'boom', true, false)
		snapCam(xx + 50, yy - 50)
		setProperty('camFollow.x', xx)
		setProperty('camFollow.y', yy)
	end

	if curStep == 2640 then
		setObjectOrder('screentransition', getObjectOrder('gf') + 1)
		setProperty('screentransition.alpha', 1)
		doTweenScaleX('screenX', 'screentransition', 1, 0.5, 'cubeout')
		doTweenScaleY('screenY', 'screentransition', 1, 0.5, 'cubeout')
	end

	if curStep == 2648 then
		stopFollow = true
		doTweenZoom('camGame', 'camGame', 4, 0.8, "smoothstepin")
		setProperty('defaultCamZoom', 4)  
		setCamFollow(757, 225)
	end

	if curStep == 2656 then
		stopFollow = false
		changeStage('cgstage')
		xx = 363
		yy = 606.5
		xx2 = 893
		yy2 = 606.5
		setProperty('Stage.c1.alpha', 1)
		changeGFAuto('nogf')
		changeDadAuto('cassette-girl')
		changeBFAuto('sans-ic')

		snapCam(xx + 100, yy - 100)
		setProperty('camFollow.x', xx)
		setProperty('camFollow.y', yy)

		setProperty('camGame.zoom', 1.2)
		setProperty('screentransition.x', -270)
		setProperty('screentransition.y', 60)
		setActorScale(4, 'screentransition')
		setObjectOrder('screentransition', getObjectOrder('boyfriend') + 1)
		doTweenAlpha('scrn', 'screentransition', 0, 0.5, 'linear')
	end

	if curStep == 2704 then
		playBFSing = false
		stopIdle('boyfriend', true)
		stopFollow = true
		setCamFollow(xx2 + 50, yy2)
		doTweenZoom('camGame', 'camGame', 1.4, 0.5, "cubeinout")
		setProperty('defaultCamZoom', 1.4)  
	end

	if curStep == 2705 then
		playActorAnimation('boyfriend', 'eyeglow', true, false)
	end

	if curStep == 2708 then
		playSound('sanstransition')
	end

	if curStep == 2712 then
		setProperty('camOther.alpha', 0)
		setProperty('screen2.alpha', 1)
		setProperty('soul.alpha', 1)
	end

	if curStep == 2713 or curStep == 2715 then
		setProperty('soul.alpha', 0)
	end

	if curStep == 2714 then
		setProperty('soul.alpha', 1)
	end

	if curStep == 2716 then
		doTweenX('nyeh3', 'soul', 420, 0.3, 'linear')
		tweenColor('soul', 0.2, RGBColor(255,0,0), RGBColor(0,60,255))
	end

	if curStep == 2720 then
		stopFollow = false
		doTweenAlpha('screen2', 'screen2', 0, 0.5, 'linear')
		doTweenAlpha('soul', 'soul', 0, 0.5, 'linear')
		changeStage('sonicFUNSTAGE')
		setProperty('camOther.alpha', 1)
		xx = 500;
		yy = 700;
		xx2 = 950;
		yy2 = 700;
		snapCam(xx + 50, yy - 50)
		setProperty('camFollow.x', xx)
		setProperty('camFollow.y', yy)
		setProperty('gf.alpha', 0)
		changeDadAuto('majin-new')
		changeBFAuto('miku')
		setProperty('boyfriend.doMissThing', false)
		setProperty('boyfriend.color', RGBColor(141,104,255,255))
	end

	if curStep == 2768 then
		setProperty('defaultCamZoom', 1.3)
	end

	if curStep == 2784 then
		setProperty('defaultCamZoom', 0.85)
	end
end

doLaugh = false
doLaughZooms = false
cameraShakeLite = false
snapMode = false;

sDir = {'singLEFT','singDOWN', 'singUP','singRIGHT'};

function addToPaths(char)

	if char == 'dad' then
		path = getProperty('dad.charPath'):gsub("%.", "")
		path = path:gsub("png", "")
		table.insert(charPaths, path)
	elseif char == 'gf' then
		path = getProperty('gf.charPath'):gsub("%.", "")
		path = path:gsub("png", "")
		table.insert(charPaths, path)
	else
		path = getProperty('boyfriend.charPath'):gsub("%.", "")
		path = path:gsub("png", "")
		table.insert(charPaths, path)
	end

end

function playerOneTurn()
    mustHit = true
end

function playerTwoTurn()
    mustHit = false
end

function dadPreNoteHit(note, isSustain, noteType, dType)
	if getProperty('dad.curCharacter') ~= 'sonic-exe-animations' then
		if dType == 1 then
			playDadSing = false
		else
			playDadSing = true
		end
	end
end

function bfPreNoteHit(note, isSustain, noteType, dType)

	if getProperty('boyfriend.curCharacter') ~= 'sky-ski-manifest' and getProperty('boyfriend.curCharacter') ~= 'sans-ic' then
		if dType == 1 then
			playBFSing = false
		else
			playBFSing = true
		end
	end
end

function doGetYaAnim()
	playDadSing = false
	cameraShakeLite = true
	stopIdle('dad', true)
	playActorAnimation('dad', 'getya', true, false)
	runTimer('getya', 3.1)
end

function opponentNoteHit(i, note, noteType, isSustain, dType) --idk i just like it looking cleaner

    if doLaugh == true then
        playActorAnimation('dad', 'laugh', true, false)
    end

	if doLaughZooms == true then
		--addCamZoom(0.1)
    end

	if mustHit == false and stopFollow == false then
		if dType == 0 then
			if note == 0 then
				setCamFollow(xx-ofs, yy)
			elseif note == 1 then
				setCamFollow(xx, yy+ofs)
			elseif note == 2 then
				setCamFollow(xx, yy-ofs)
			elseif note == 3 then
				setCamFollow(xx+ofs, yy)
			else
				setCamFollow(xx, yy)
			end
		elseif dType == 1 then
			if note == 0 then
				setCamFollow(xx3-ofs, yy3)
			elseif note == 1 then
				setCamFollow(xx3, yy3+ofs)
			elseif note == 2 then
				setCamFollow(xx3, yy3-ofs)
			elseif note == 3 then
				setCamFollow(xx3+ofs, yy3)
			else
				setCamFollow(xx3, yy3)
			end
		end		
    end

	if dType == 1 then
		if string.match(getProperty('dad.animation.curAnim.name'), 'sing') then
			characterDance('dad')
		end

		playActorAnimation('dad1', sDir[note + 1], true, false)
		setProperty('dad1.holdTimer', 0)
	end

end

function goodNoteHit(i, note, noteType, isSustain, dType)

    if noteType == 3 then
        stopIdle('boyfriend', true)
        playActorAnimation('boyfriend', 'dodge', true, false)
    end

	if snapMode == true then
		playStrumAnim(true, note, 0.15)
	end

	if mustHit == true and stopFollow == false then
		if dType == 0 then
			if note == 0 then
				setCamFollow(xx2-ofs, yy2)
			elseif note == 1 then
				setCamFollow(xx2, yy2+ofs)
			elseif note == 2 then
				setCamFollow(xx2, yy2-ofs)
			elseif note == 3 then
				setCamFollow(xx2+ofs, yy2)
			else
				setCamFollow(xx2, yy2)
			end
		elseif dType == 1 then
			if note == 0 then
				setCamFollow(xx4-ofs, yy4)
			elseif note == 1 then
				setCamFollow(xx4, yy4+ofs)
			elseif note == 2 then
				setCamFollow(xx4, yy4-ofs)
			elseif note == 3 then
				setCamFollow(xx4+ofs, yy4)
			else
				setCamFollow(xx4, yy4)
			end
		end
    end

	if dType == 1 then
		if string.match(getProperty('boyfriend.animation.curAnim.name'), 'sing') then
			characterDance('boyfriend')
		end
		playActorAnimation('boyfriend1', sDir[note + 1], true, false)
		setProperty('boyfriend1.holdTimer', 0)
	end
end

function onTweenCompleted(tag,loops,loopsleft)
	if tag == 'nyeh' then
	--	debugPrint('pens')
		playBGAnimation('grabby', 'close', true, false)
	end
end

hudStuff = {'healthBar', 'healthBarBG', 'scoreTxt'}

function onTimerCompleted(tag, loops, loopsLeft)
	if getProperty("Stage.curStage") == 'tailsplace' then
		if tag == 'getya' then
			playActorAnimation('dad', 'iamgod', true, false)
			runTimer('iamgod', 5)
		end

		if tag == 'iamgod' then
			playActorAnimation('dad', 'getyalaugh', true, false)
			runTimer('getyalaugh', 0.8)
		end

		if tag == 'getyalaugh' then
			playActorAnimation('dad', 'getyalaugh2', true, false)
			runTimer('getyalaugh2', 0.6)
		end

		if tag == 'getyalaugh2' then
			playActorAnimation('dad', 'getyalaugh3', true, false)
			runTimer('getyalaugh3', 0.6)
		end

		if tag == 'getyalaugh3' then
			playActorAnimation('dad', 'getyalaugh4', true, false)
			runTimer('getyalaugh4', 0.7)
		end

		if tag == 'getyalaugh4' then
			playActorAnimation('dad', 'getyalaugh3', true, false)
		end
	end

	if tag == 'onShakeLite' then	
		cameraShakeLite = true
	end

	if tag == 'changeToDepths' then
		changeStage('depths-fxless')
		setProperty('gf.alpha', 0)
		runTimer('tweenCrap', 0.00001)
		xx2 = 1030
		yy2 = 580
		xx = 1030
		yy = 580
		changeDadAuto2('sonic-ghoul')
		changeBFAuto2('sonic-sink')

		setProperty('iconP2.alpha', 0)
		setProperty('iconP1.alpha', 0)
		doTweenAlpha('iconTween3', 'iconP1', 0.7, 1)
		doTweenAlpha('waveTween', 'waves', 0.04, 1)
		doTweenAlpha('vignette', 'vignette', 0.8, 1)

		setProperty('dad.alpha', 0.6)
		setProperty('coolFadeThing.alpha', 1)
		setObjectOrder('coolFadeThing', getObjectOrder('ceiling') + 1)
		setProperty('coolFadeThing.alpha', 1)
		setProperty('dad.x', getProperty('dad.x') + 50)
		cancelTween('camTween')
		setProperty('camGame.y', 1000)
		doTweenY('camTween2', 'camGame', 0, 2, 'cubeinout')
		stopFollow = false
	end

	if tag == 'changeToNeo' then
		changeStage('philly-neo')
		tweenNo = 0
		runTimer('tweenCrap2', 0.00001)
		setProperty('ratingsAlpha', 1)
		setProperty('gf.alpha', 1)
		changeGFAuto('nogf')

		doTweenAlpha('iconTween4', 'iconP2', 1, 1)
		doTweenAlpha('iconTween3', 'iconP1', 1, 1)

		for i = 1,#hudStuff do
			doTweenAlpha(hudStuff[i]..'Tween', hudStuff[i], 1, 1)
		end

		doTweenAlpha('waveTween', 'waves', 0, 1)
		doTweenAlpha('vignette', 'vignette', 0, 1)
		xx = 600
		yy = 480
		xx2 = 900
		yy2 = 480
		changeDadAuto2('neonight')
		changeBFAuto2('lylace')
		setProperty('coolFadeThing.alpha', 0)
		cancelTween('camTween')
		setProperty('camGame.y', -1000)
		doTweenY('camTween2', 'camGame', 0, 2, 'cubeinout')
		stopFollow = false
	end

	if tag == 'tweenCrap' then
		tweenNo = tweenNo + 0.01
		updateHealthbar(inBetweenColor('0058B7', '308A68', tweenNo, true), inBetweenColor('666666', '308A68', tweenNo, true))
		if tweenNo < 1 then
			runTimer('tweenCrap', 0.01)
		end
	end

	if tag == 'tweenCrap2' then
		tweenNo = tweenNo + 0.01
		updateHealthbar(inBetweenColor('308A68', 'CC3399', tweenNo, true), inBetweenColor('308A68', 'E98309', tweenNo, true))
		if tweenNo < 1 then
			runTimer('tweenCrap2', 0.01)
		end
	end

	if tag == 'flashText' then
		setProperty('followText.alpha', 0)
		runTimer('flashText2', 0.2)
	end

	if tag == 'flashText2' then
		setProperty('followText.alpha', 1)
		runTimer('flashText', 0.2)
	end

	if tag == 'takifade' then
		setProperty('takijump.alpha', 0)
		soundFadeOut('takisound', 1, 0)
	end

	if tag == 'colorTween' then
		--doTweenColor('white', 'white', '0XFFFFFFFF', 0.2)
		tweenColor('white', 0.2, RGBColor(255,216,0), RGBColor(255,255,255))
	end

	if tag == 'reverseColorTween' then
		--doTweenColor('white', 'white', '0XFFFF0000', 0.2)
		tweenColor('white', 0.2, RGBColor(255,216,0), RGBColor(255,0,0))
	end
end

function changeDadAuto2(char)
	changeDadAuto(char)
	addToPaths('dad')
end

function changeBFAuto2(char)
	changeBFAuto(char)
	addToPaths('bf')
end

function addTheDamnSprites()
	makeLuaSprite('screenshot', 'backgrounds/kapi/v2/picoScreenshot', 735, 290);
	setScrollFactor('screenshot', 0.9, 0.9)
	setProperty('screenshot.alpha', false)
	addLuaSprite('screenshot', false);

	makeLuaSprite('screen', '', 0, 0)
	makeGraphic('screen', 10, 10, '000000')
	setActorScale(3000, 'screen')
	setObjectOrder('screen', getObjectOrder('scoreTxt') + 1)
	setObjectCamera('screen', 'other')
	addLuaSprite('screen')
	setProperty('screen.alpha', 0)

	makeLuaSprite('screen2', '', 0, 0)
	makeGraphic('screen2', 10, 10, '000000')
	setActorScale(3000, 'screen2')
	setObjectOrder('screen2', getObjectOrder('strumLine') - 1)
	setObjectCamera('screen2', 'hud')
	addLuaSprite('screen2')
	setProperty('screen2.alpha', 0)

	makeLuaSprite('red', '', 0, 0)
	makeGraphic('red', 10, 10, 'FF0000')
	setActorScale(3000, 'red')
	setObjectOrder('red', getObjectOrder('screen') + 1)
	setObjectCamera('red', 'other')
	addLuaSprite('red')
	setProperty('red.alpha', 0)

	makeLuaSprite('strumTweenObject', '', -10000, -10000)
	makeGraphic('strumTweenObject', 1, 1, '000000')
	addLuaSprite('strumTweenObject', false)

	makeLuaSprite('strumTweenObject2', '', -10000, -10000)
	makeGraphic('strumTweenObject2', 1, 1, '000000')
	addLuaSprite('strumTweenObject2', false)

	makeLuaSprite('coolFadeThing', 'backgrounds/misc/coolfadething', 400, 700)
	setProperty('coolFadeThing.scale.x', 1920/1280)
	setProperty('coolFadeThing.scale.y', 1080/720)
	setProperty('coolFadeThing.flipY', true)
	addLuaSprite('coolFadeThing', true)
	--setProperty('coolFadeThing.alpha', 1)

	makeLuaSprite('vignette', 'backgrounds/sonic/sink/vignette', 0, 0)
	setObjectCamera('vignette', 'hud')
	addLuaSprite('vignette', true)
	setProperty('vignette.alpha', 0)

	makeAnimatedLuaSprite('waves', 'backgrounds/sonic/sink/waves', 400, 0)
	addAnimationByPrefix('waves', 'idle', 'idle', 13, true)
	setProperty('waves.alpha', 0.04)
	setProperty('waves.scale.x', 1280/512)
	setProperty('waves.scale.y', 820/512)
	addLuaSprite('waves', true)
	setBlendMode('waves', 'subtract')
	setObjectCamera('waves', 'hud')
	setProperty('waves.alpha', 0)

	makeAnimatedLuaSprite('takijump', 'backgrounds/fever/jumpscare', 0, 0)
	addAnimationByPrefix('takijump', 'jump', 'jumpscare', 24, false)
	setProperty('takijump.alpha', 0)
	addLuaSprite('takijump', true)
	setObjectCamera('takijump', 'hud')

	makeLuaSprite('white', '', 0, 0)
	makeGraphic('white', 10, 10, 'FFFFFF')
	setActorScale(3000, 'white')
	setProperty('white.alpha', 0)
	setObjectOrder('white', getObjectOrder('strumLine') - 1)
	setProperty('white.color', RGBColor(255,0,0))
	setObjectCamera('white', 'hud')
	addLuaSprite('white')
	setBlendMode('white', 'screen')

	makeAnimatedLuaSprite('intro', 'backgrounds/cuphead/indiecross/the_thing2.0', 0, 0)
	addAnimationByPrefix('intro', 'enter', 'BOO', 24, false)
	setProperty('intro.scale.x', 1280/1200)
	setProperty('intro.scale.y', 1280/1200)
	setObjectCamera('intro', 'hud')
	addLuaSprite('intro', true)
	setProperty('intro.alpha', 0)

	makeAnimatedLuaSprite('boom', 'backgrounds/nonsense/boom', -100, -80)
	addAnimationByPrefix('boom', 'boom', 'Explosion', 24, false)
	setProperty('boom.scale.x', 2)
	setProperty('boom.scale.y', 2)
	setObjectCamera('boom', 'hud')
	addLuaSprite('boom', true)
	setProperty('boom.alpha', 0)

	makeLuaSprite('soul', 'backgrounds/undertale/soul', 120, 420, false)
	setObjectCamera('soul', 'hud')
	setActorScale(2, 'soul')
	setProperty('soul.color', RGBColor(255,0,0,255))
	addLuaSprite('soul', true)
	setProperty('soul.alpha', 0)

	makeLuaSprite('screentransition', 'backgrounds/taeyai/cgsansscreen', 540, 150)
	setProperty('screentransition.scale.y', 0.01)
	addLuaSprite('screentransition', false)
	setProperty('screentransition.alpha', 0)

	makeAnimatedLuaSprite('daJumpscare', 'backgrounds/sonic/exe/sonicJUMPSCARE', 0, 0)
	addAnimationByPrefix('daJumpscare', 'jump', 'sonicSPOOK', 24, false)
	scaleObject('daJumpscare', 1.1, 1.1)
	screenCenter('daJumpscare')
	setProperty('daJumpscare.y', getProperty('daJumpscare.y') + 400)
	setObjectCamera('daJumpscare', 'hud')
	addLuaSprite('daJumpscare', true)
	setProperty('daJumpscare.alpha', 0)

	makeLuaText('followText', "FOLLOW THE OPPONENT'S NOTES!!!", getPropertyFromClass('flixel.FlxG', 'width') + 800, -400, 500)
	setTextFont('followText', 'vcr.ttf')
	setTextSize('followText', 40)
	addLuaText('followText')
	setProperty('followText.alpha', 0)

	makeLuaCharacter('dad1', 'pico-speaker', false, false)
	setProperty('dad1.x', 520)
	setProperty('dad1.y', 70)
	setProperty('dad1.scrollFactor.x', getProperty('gf.scrollFactor.x'))
	setProperty('dad1.scrollFactor.y', getProperty('gf.scrollFactor.y'))
	setProperty('dad1.alpha', 0)
end

daStuff = {'streetBG', 'streetFront', 'tv'}

function makeQTStage()
	makeLuaSprite('streetBG', 'backgrounds/qt/streetBack', -730, -145)
	setScrollFactor('streetBG', 0.9, 0.9)
	addLuaSprite('streetBG', true)

	makeLuaSprite('streetFront', 'backgrounds/qt/streetFront', -800, 710)
	setActorScale(1.15, 'streetFront')
	setScrollFactor('streetFront', 0.9, 0.9)
	addLuaSprite('streetFront', true)

	makeAnimatedLuaSprite('tv', 'backgrounds/qt/TV_ATTENTION', -42, 540)
	addAnimationByPrefix('tv', 'idle', 'TV_Attention', 24, true)
	setActorScale(1.2, 'tv')
	setScrollFactor('tv', 0.89, 0.89)
	addLuaSprite('tv', true)

	for i = 1,#daStuff do
		setProperty(daStuff[i]..'.x', 	getProperty(daStuff[i]..'.x') + 2500)
		setProperty(daStuff[i]..'.alpha', 	0)
	end

	makeAnimatedLuaSprite('grabby', 'backgrounds/qt/longpincer', -1500, 200)
	addAnimationByPrefix('grabby', 'open', 'Open', 1, false)
	addAnimationByPrefix('grabby', 'close', 'Close', 1, false)
	setObjectCamera('grabby', 'hud')
	setProperty('grabby.scale.x', 1.2)
	addLuaSprite('grabby', true)
end

-- ==== [Compat BETADCIU Legacy: puente de callbacks antiguos -> Reworked] ====
do
	local L = __LGCOMPAT
	local function chain(name, extra)
		local prev = _G[name]
		_G[name] = function(...)
			local r
			if type(prev) == 'function' then r = prev(...) end
			extra(...)
			return r
		end
	end
	local function pos() if getSongPosition then return getSongPosition() end return 0 end
	if type(start) == 'function' then chain('onCreatePost', function() start(songName) end) end
	if type(update) == 'function' then chain('onUpdate', function(e) update(e) end) end
	if type(beatHit) == 'function' then chain('onBeatHit', function() beatHit(curBeat) end) end
	if type(stepHit) == 'function' then chain('onStepHit', function() stepHit(curStep) end) end
	if type(playerOneSing) == 'function' or type(bfNoteHit) == 'function' then
		chain('goodNoteHit', function(i, d, t, s, dt)
			if type(playerOneSing) == 'function' then playerOneSing(d, pos()) end
			if type(bfNoteHit) == 'function' then bfNoteHit(d, s, t, dt) end
		end)
	end
	if type(playerTwoSing) == 'function' or type(dadNoteHit) == 'function' then
		chain('opponentNoteHit', function(i, d, t, s, dt)
			if type(dadNoteHit) == 'function' then dadNoteHit(d, s, t, dt) end
			if type(playerTwoSing) == 'function' then playerTwoSing(d, pos()) end
		end)
	end
	if type(bfPreNoteHit) == 'function' then chain('goodNoteHitPre', function(i, d, t, s, dt) bfPreNoteHit(d, s, t, dt) end) end
	if type(dadPreNoteHit) == 'function' then chain('opponentNoteHitPre', function(i, d, t, s, dt) dadPreNoteHit(d, s, t, dt) end) end
	if type(playerOneMiss) == 'function' then chain('noteMiss', function(i, d, t, s, dt) playerOneMiss(d, pos(), dt) end) end
	if type(playerOneTurn) == 'function' or type(playerTwoTurn) == 'function' then
		chain('onMoveCamera', function(focus)
			local one = (focus == 'boyfriend') or (focus == 'gf' and mustHitSection == true)
			if one then
				if type(playerOneTurn) == 'function' then playerOneTurn() end
			elseif type(playerTwoTurn) == 'function' then playerTwoTurn() end
		end)
	end
	-- En el Legacy, onStartCountdown se llamaba DESPUES de crear las flechas; en el Reworked se llama antes.
	-- Se mueve al inicio de onCountdownStarted (ya con flechas) y se recrean defaultStrumNX/Y.
	do
		local legacyOSC = onStartCountdown
		local prevOCS = onCountdownStarted
		local done = false
		if type(legacyOSC) == 'function' then
			onStartCountdown = function() end
		end
		onCountdownStarted = function(...)
			if not done then
				done = true
				for i = 0, 7 do
					local ok, x = pcall(getPropertyFromGroup, 'strumLineNotes', i, 'x')
					if ok and x ~= nil then
						_G['defaultStrum' .. i .. 'X'] = math.floor(x)
						_G['defaultStrum' .. i .. 'Y'] = math.floor(getPropertyFromGroup('strumLineNotes', i, 'y') or 0)
						_G['defaultStrum' .. i .. 'Angle'] = math.floor(getPropertyFromGroup('strumLineNotes', i, 'angle') or 0)
						_G['defaultStrum' .. i .. 'Alpha'] = math.floor(getPropertyFromGroup('strumLineNotes', i, 'alpha') or 1)
					end
				end
				if type(legacyOSC) == 'function' then legacyOSC() end
			end
			if type(prevOCS) == 'function' then return prevOCS(...) end
		end
	end
	if L.stageTags then
		chain('onDestroy', function()
			for t in pairs(L.stageTags) do
				pcall(function() if luaSpriteExists == nil or luaSpriteExists(t) then setProperty(t .. '.visible', false) end end)
			end
		end)
	end
	chain('onTweenCompleted', function(t)
		local cb = L.tw[t]
		if cb then
			L.tw[t] = nil
			if type(_G[cb[1]]) == 'function' then _G[cb[1]](cb[2]) end
		end
	end)
end
