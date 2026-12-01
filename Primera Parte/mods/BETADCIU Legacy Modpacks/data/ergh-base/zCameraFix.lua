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

--[[
	It's basically my (raltyro) modchart template that does cool cameras stuff
	but only the cameras
	
	doesnt support shake different axes, sorry, linc_luajit doesnt support haxe enums
	
	IM SORRY BUT IT HAD TO BE AN CUSTOM EVENT SCRIPT
	BECAUSE CUSTOM EVENT SCRIPT COMES LAST TO UPDATE
	xoxo raltyro uwu
--]]

-- if you want to setting the camera stuff like shake. you can do it here
local config = {
	betterShake = false,
	betterShakeHardness = .5, -- from 0 to 1
	betterShakeFadeTime = 0.008,
	useScrollForShake = false
}


------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------
----------------------------------------- NO TOUCH :< ------------------------------------------
------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------
local clock = 0

-- LUA 5.3 FUNCTIONS
function table.find(table,v)
	for i,v2 in next,table do
		if v2 == v then
			return i
		end
	end
end

function table.clear(t)
	while #t ~= 0 do rawset(t, #t, nil) end
end

function math.clamp(x,min,max)return math.max(min,math.min(x,max))end

-- INITIAL FUNCTIONS
local tableCopy
function tableCopy(t,st,copyMeta,x)
	if (copyMeta == nil) then copyMeta = true end
	x = x or 0
	getfenv().things = getfenv().things or {}
	local things = getfenv().things
	if (things[t] ~= nil) then return things[t] end

	st = st or {}
	
	things[t] = st
	
	for i,v in pairs(t) do
		st[i] = type(v) == "table" and tableCopy(v,{},copyMeta,x + 1) or v
	end
	if (x <= 0) then getfenv().things = {} end
	
	if (copyMeta) then
		local meta = getmetatable(t)
		if (type(meta) == "table") then
			setmetatable(st, meta)
		end
	end
	
	return st
end

local function strthing(s,i)
	local str = ""
	for i = 1,i do
		str = str .. s
	end
	return str
end

function mathlerp(from,to,i)return from+(to-from)*i end

local isDead = false
function dead()
	return isDead or getProperty("isDead")
end

-- POINT FUNCTIONS
if (type(point) ~= "table" or point.userdata ~= "point") then
	point = {userdata = "point"}
	point.__index = point

	function point.new(x, y)
		return point.set(setmetatable({}, point), x, y)
	end

	function point.set(p, x, y)
		p.x = x or 0
		p.y = y or 0
		
		return p
	end
	
	function point.add(p, x, y)
		p.x = p.x + (x or 0)
		p.y = p.y + (y or 0)
		
		return p
	end
end

-- MATRIX FUNCTIONS
if (type(matrix) ~= "table" or matrix.userdata ~= "matrix") then
	matrix = {userdata = "matrix"}
	matrix.__index = matrix

	function matrix.new(a, b, c, d, tx, ty)
		return matrix.setTo(setmetatable({}, matrix), a, b, c, d, tx, ty)
	end
	
	function matrix.setTo(mat, a, b, c, d, tx, ty)
		mat.a = a or 1
		mat.b = b or 0
		mat.c = c or 0
		mat.d = d or 1
		mat.tx = tx or 0
		mat.ty = ty or 0
		
		return mat
	end

	function matrix.identity(mat)
		return matrix.setTo(mat)
	end

	function matrix.translate(mat, x, y)
		mat.tx, mat.ty = mat.tx + (x or 0), mat.ty + (y or 0)
		return mat
	end

	function matrix.scale(mat, sx, sy)
		sx = sx or 0
		sy = sy or 0
		
		mat.a = mat.a * sx
		mat.b = mat.b * sy
		mat.c = mat.c * sx
		mat.d = mat.d * sy
		mat.tx = mat.tx * sx
		mat.ty = mat.ty * sy
		
		return mat
	end

	function matrix.concat(mat, a, b, c, d, tx, ty)
		if (type(a) == "table") then
			return matrix.concat(mat, a.a, a.b, a.c, a.d, a.tx, a.ty)
		end
		
		local a1 = mat.a * a + mat.b * c
		mat.b = mat.a * b + mat.b * d
		mat.a = a1

		local c1 = mat.c * a + mat.d * c
		mat.d = mat.c * b + mat.d * d
		mat.c = c1

		local tx1 = mat.tx * a + mat.ty * c + tx
		mat.ty = mat.tx * b + mat.ty * d + ty
		mat.tx = tx1
		
		return mat
	end

	function matrix.rotate(mat, theta)
		local rad = math.rad(theta or 0)
		local rotCos, rotSin = math.cos(rad), math.sin(rad)
		
		local a1 = mat.a * rotCos - mat.b * rotSin
		mat.b = mat.a * rotSin + mat.b * rotCos
		mat.a = a1
		
		local c1 = mat.c * rotCos - mat.d * rotSin
		mat.d = mat.c * rotSin + mat.d * rotCos
		mat.c = c1
		
		local tx1 = mat.tx * rotCos - mat.ty * rotSin
		mat.ty = mat.tx * rotSin + mat.ty * rotCos
		mat.tx = tx1
		
		return mat
	end

	function matrix.skew(mat, x, y)
		local skb, skc = math.tan(math.rad(y or 0)), math.tan(math.rad(x or 0))
		
		mat.b = mat.a * skb + mat.b
		mat.c = mat.c + mat.d * skc
		
		mat.ty = mat.tx * skb + mat.ty
		mat.tx = mat.tx + mat.ty * skc
		
		return mat
	end
end

---------------------------------

local templateCam = {
	zoom = 1,
	
	visible = true,
	
	width = 1280,
	height = 720,
	
	scale = point.new(1, 1),
	
	spriteScale = point.new(1, 1),
	
	x = 0,
	y = 0,
	
	anchorPoint = point.new(.5, .5),
	offset = point.new(),
	
	-- Just incase if you want to mess around
	skew = point.new(),
	clipSkew = point.new(),
	
	transform = matrix.new(),
	_matrix = matrix.new(),
	
	viewOffset = point.new(),
	
	angle = 0,
	
	scrollOffset = point.new(),
	_lastScrollOffset = point.new(),
	
	ignoreScaleMode = false,
	
	fxShakeIntensity = 0,
	fxShakeDuration = -1000,
	fxShakeI = -999999
}

local defaultCams

local cams = {
	isReady = false,
	
	hud = tableCopy(templateCam),
	other = tableCopy(templateCam),
	game = tableCopy(templateCam)
}

function initializeCams()
	local function cam(t, cam, class)
		t.getProperty = type(class) == "string" and function(v)return getPropertyFromClass(class, cam .. "." .. v)end or
			function(v)return getProperty(cam .. "." .. v)end
		t.setProperty = type(class) == "string" and function(v, x)return setPropertyFromClass(class, cam .. "." .. v, x)end or
			function(v, x)return setProperty(cam .. "." .. v, x)end
		local getProperty = t.getProperty
		
		t.class = class
		t.cam = cam
	end
	
	cam(cams.hud, "camHUD")
	cam(cams.other, "camOther")
	cam(cams.game, "camera", "flixel.FlxG")
	
	cams.isReady = true
	
	defaultCams = tableCopy(cams)
end

function updateCam(t, dt)
	if (not cams.isReady) then return end
	
	local scaleModeX = t.ignoreScaleMode and 1 or getPropertyFromClass("flixel.FlxG", "scaleMode.scale.x")
	local scaleModeY = t.ignoreScaleMode and 1 or getPropertyFromClass("flixel.FlxG", "scaleMode.scale.y")
	local initialZoom = t.getProperty("initialZoom")
	
	local x = t.getProperty("x")
	local y = t.getProperty("y")
	
	t.zoom = t.getProperty("zoom")
	t.angle = t.getProperty("angle")
	t.width = t.getProperty("width")
	t.height = t.getProperty("height")
	
	local cool = (config.betterShake and -config.betterShakeFadeTime or 0)
	
	t.fxShakeDuration = t.fxShakeDuration > cool and t.fxShakeDuration - dt or cool
	
	local _fxShakeIntensity = t.getProperty("_fxShakeIntensity")
	local _fxShakeDuration = t.getProperty("_fxShakeDuration")
	if (_fxShakeIntensity > 0 and _fxShakeDuration > 0) then
		t.fxShakeIntensity = _fxShakeIntensity
		t.fxShakeDuration = _fxShakeDuration
		
		t.setProperty("_fxShakeIntensity", 0)
	end
	
	t.scale.x = t.getProperty("scaleX")
	t.scale.y = t.getProperty("scaleY")
	
	t.viewOffset.x = x
	t.viewOffset.y = y
	
	t.skew:set(0, 0)
	
	if (t.fxShakeDuration > cool) then
		local sX = t.fxShakeIntensity * t.width -- uwu~
		local sY = t.fxShakeIntensity * t.height
		
		local rX, rY, rAngle, rSkewX, rSkewY = 0, 0, 0, 0, 0
		if (config.betterShake) then
			local w = (t.fxShakeDuration / -cool) + 1
			local ww = math.clamp(w, 0, 1) * (-config.betterShakeHardness + 1)
			local www = math.clamp(w, 0, 1) * config.betterShakeHardness
			
			t.fxShakeI = t.fxShakeI + (math.clamp((t.fxShakeIntensity * 7) + .75, 0, 10) * dt * math.clamp(w, 0, 1.5))
			rX = math.cos(t.fxShakeI * 97) * sX * ww
			rY = math.sin(t.fxShakeI * 86) * sY * ww
			rAngle = math.sin(t.fxShakeI * 62) * math.clamp(t.fxShakeIntensity * 66, -60, 60) * ww
			rSkewX = math.cos(t.fxShakeI * 54) * math.clamp(t.fxShakeIntensity * 12, -4, 4) * ww
			rSkewY = math.sin(t.fxShakeI * 51) * math.clamp(t.fxShakeIntensity * 12, -1.5, 1.5) * ww
			
			if (config.betterShakeHardness > 0) then
				rX = rX + (math.cos(t.fxShakeI * 165) * sX * www)
				rY = rY + (math.cos(t.fxShakeI * 132) * sY * www)
				rAngle = rAngle + (math.sin(t.fxShakeI * 111) * math.clamp(t.fxShakeIntensity * 66, -60, 60) * www)
				rSkewX = rSkewX + (math.sin(t.fxShakeI * 123) * math.clamp(t.fxShakeIntensity * 12, -4, 4) * www)
				rSkewY = rSkewY + (math.cos(t.fxShakeI * 101) * math.clamp(t.fxShakeIntensity * 12, -1.5, 1.5) * www)
			end
		else
			rX = getRandomFloat(-sX, sX)
			rY = getRandomFloat(-sY, sY)
		end
		
		if (config.useScrollForShake and t == cams.game) then
			t.scrollOffset:set(
				rX,
				rY
			)
		else
			t.viewOffset:add(
				rX * t.zoom,
				rY * t.zoom
			)
		end
		t.angle = t.angle + rAngle
		t.skew:add(rSkewX, rSkewY)
	else
		t.scrollOffset:set(0, 0)
	end
	
	local scaleX = t.scale.x
	local scaleY = t.scale.y
	
	if (type(t.getProperty("canvas.x")) == "number") then
		local width = (t.width * t.spriteScale.x)
		local height = (t.height * t.spriteScale.y)
		
		local ratio = t.width / width
		
		local aW, aH = width*t.anchorPoint.x, height*t.anchorPoint.y
		
		-- TY https://community.openfl.org/t/rotation-around-center/8751/4
		
		-- Setup Matrix
		local mat = t._matrix
		mat:identity()
		
		mat:translate(-aW, -aH) -- AnchorPoint In
		
		mat:scale(scaleX, scaleY) -- Scaling
		
		mat:rotate(t.angle) -- Angle
		
		mat:skew(t.skew.x, t.skew.y)
		
		mat:translate(aW, aH) -- AnchorPoint Out
		
		mat:translate(t.viewOffset.x, t.viewOffset.y) -- Offset
		
		mat:scale(scaleModeX * t.spriteScale.x, scaleModeY * t.spriteScale.y) -- ScaleMode
		
		-- Finals
		t.setProperty("canvas.__transform.a", mat.a)
		t.setProperty("canvas.__transform.b", mat.b)
		t.setProperty("canvas.__transform.c", mat.c)
		t.setProperty("canvas.__transform.d", mat.d)
		t.setProperty("canvas.__transform.tx", mat.tx)
		t.setProperty("canvas.__transform.ty", mat.ty)
	end
	
	t.setProperty("flashSprite.rotation", 0)
	t.setProperty("flashSprite.x", 0)
	t.setProperty("flashSprite.y", 0)
	t.setProperty("_flashOffset.x", (t.width * .5) * scaleModeX * initialZoom - (x * scaleModeX))
	t.setProperty("_flashOffset.y", (t.height * .5) * scaleModeY * initialZoom - (y * scaleModeY))
	
	local x = getProperty("camFollowPos.x")
	if (t == cams.game and type(x) == "number") then
		setProperty("camFollowPos.x", x + t.scrollOffset.x)
		setProperty("camFollowPos.y", getProperty("camFollowPos.y") + t.scrollOffset.x)
	else
		t.setProperty("scroll.x", t.getProperty("scroll.x") + t.scrollOffset.x)
		t.setProperty("scroll.y", t.getProperty("scroll.y") + t.scrollOffset.y)
	end
	t._lastScrollOffset:set(t.scrollOffset.x, t.scrollOffset.y)
end

function updateCamEarly(t, dt)
	if (t == cams.game) then
		setProperty("camFollow.x", getProperty("camFollow.x") - t._lastScrollOffset.x)
		setProperty("camFollow.y", getProperty("camFollow.y") - t._lastScrollOffset.y)
	else
		t.setProperty("scroll.x", t.getProperty("scroll.x") - t._lastScrollOffset.x)
		t.setProperty("scroll.y", t.getProperty("scroll.y") - t._lastScrollOffset.y)
	end
end

function updateCamsEarly(dt)
	if (not dead()) then
		updateCamEarly(cams.hud, dt)
		updateCamEarly(cams.other, dt)
	end
	updateCamEarly(cams.game, dt)
end

function updateCams(dt)
	if (not dead()) then
		updateCam(cams.hud, dt)
		updateCam(cams.other, dt)
	end
	updateCam(cams.game, dt)
end

function onGameOverStart()
	isDead = true
end

function onCreate()
	clock = getRandomFloat(-2^12, 0)
	
	initializeCams()
end

function onUpdate(dt)
	clock = clock + dt
	
	updateCamsEarly(dt)
end

function onUpdatePost(dt)
	updateCams(dt)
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
