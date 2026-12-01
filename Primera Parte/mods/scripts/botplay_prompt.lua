-- Menu al iniciar una cancion en Freeplay: Jugar normal o Botplay.
-- Script global (mods/scripts): corre en todas las canciones. Para quitarlo, borra este archivo.
local chosen = false
local shown = false
local sel = 1          -- 1 = jugar, 2 = botplay
local elapsedT = 0
local TAGS = {'bpOv', 'bpTitle', 'bpOpt1', 'bpOpt2', 'bpHint'}

local function refresh()
	setTextString('bpOpt1', (sel == 1 and '> JUGAR <' or 'JUGAR'))
	setTextString('bpOpt2', (sel == 2 and '> BOTPLAY <' or 'BOTPLAY'))
	setTextColor('bpOpt1', sel == 1 and 'FFFF00' or 'FFFFFF')
	setTextColor('bpOpt2', sel == 2 and 'FFFF00' or 'FFFFFF')
end

local function build()
	makeLuaSprite('bpOv', nil, 0, 0)
	makeGraphic('bpOv', 1280, 720, '000000')
	setProperty('bpOv.alpha', 0.75)
	setObjectCamera('bpOv', 'camOther')
	addLuaSprite('bpOv', true)

	local function txt(tag, text, y, size)
		makeLuaText(tag, text, 1280, 0, y)
		setTextSize(tag, size)
		setTextAlignment(tag, 'center')
		setTextColor(tag, 'FFFFFF')
		setTextBorder(tag, 2, '000000')
		setObjectCamera(tag, 'camOther')
		addLuaText(tag)
	end
	txt('bpTitle', 'COMO QUIERES JUGAR?', 200, 56)
	txt('bpOpt1', 'JUGAR', 320, 48)
	txt('bpOpt2', 'BOTPLAY', 400, 48)
	txt('bpHint', 'ARRIBA/ABAJO: mover    ENTER: aceptar    ESC: salir', 560, 26)
	refresh()
end

local function destroyUI()
	for _, t in ipairs(TAGS) do
		pcall(function() removeLuaSprite(t, true) end)
		pcall(function() removeLuaText(t, true) end)
	end
end

local function confirm()
	chosen = true
	destroyUI()
	if sel == 2 then
		setProperty('cpuControlled', true)
		makeLuaText('bpHud', 'BOTPLAY', 400, 440, 640)
		setTextSize('bpHud', 32)
		setTextAlignment('bpHud', 'center')
		setTextBorder('bpHud', 2, '000000')
		setObjectCamera('bpHud', 'camHUD')
		addLuaText('bpHud')
	end
	startCountdown()
end

function onStartCountdown()
	if chosen then return Function_Continue end
	if isStoryMode or getProperty('cpuControlled') == true then
		chosen = true
		return Function_Continue
	end
	if not shown then
		shown = true
		build()
	end
	return Function_Stop
end

function onUpdate(elapsed)
	if chosen or not shown then return end
	elapsedT = elapsedT + (elapsed or 0)
	if elapsedT < 0.3 then return end -- evita que el ENTER de Freeplay cuente aqui
	if keyboardJustPressed('UP') or keyboardJustPressed('DOWN') or keyboardJustPressed('LEFT')
		or keyboardJustPressed('RIGHT') or keyboardJustPressed('W') or keyboardJustPressed('S') then
		sel = (sel == 1) and 2 or 1
		refresh()
	end
	if keyboardJustPressed('B') then sel = 2; confirm() return end
	if keyboardJustPressed('ENTER') then confirm() return end
	if keyboardJustPressed('ESCAPE') then exitSong() end
end
