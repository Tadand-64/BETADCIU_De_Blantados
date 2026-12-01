-- Lore: vida al acertar y al cantar el enemigo.
-- Si el enemigo y tu tocan una flecha al mismo tiempo, el enemigo no te quita vida.
local VIDA_TAP, VIDA_LARGA = 0.05, 0.02     -- lo que ganas tu
local QUITA_TAP, QUITA_LARGA = 0.05, 0.02   -- lo que te quita el enemigo
local VENTANA = 130                          -- ms para considerar "al mismo tiempo"

local pendientes = {}   -- golpes del enemigo esperando a ver si tu tambien cantas
local tusNotas = {}     -- strumTime de las notas que tu acertaste (recientes)

local function sumar(v)
	local h = getProperty('health') + v
	if h > 2 then h = 2 end
	if h < 0.1 and v < 0 then h = math.max(0.1, getProperty('health')) end
	setProperty('health', h)
end

local function tiempoNota(id)
	local ok, t = pcall(getPropertyFromGroup, 'notes', id, 'strumTime')
	if ok and type(t) == 'number' then return t end
	return getSongPosition()
end

local function tuCantaste(t)
	for _, tt in ipairs(tusNotas) do
		if math.abs(tt - t) <= VENTANA then return true end
	end
	return false
end

function goodNoteHit(id, direction, noteType, isSustainNote)
	table.insert(tusNotas, tiempoNota(id))
	if #tusNotas > 40 then table.remove(tusNotas, 1) end
	sumar(isSustainNote and VIDA_LARGA or VIDA_TAP)
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
	table.insert(pendientes, {t = tiempoNota(id), v = isSustainNote and QUITA_LARGA or QUITA_TAP})
end

function onUpdate(elapsed)
	local pos = getSongPosition()
	local i = 1
	while i <= #pendientes do
		local p = pendientes[i]
		if tuCantaste(p.t) then
			table.remove(pendientes, i)          -- igualado: no quita vida
		elseif pos > p.t + VENTANA + 30 then
			sumar(-p.v)                          -- tu no cantaste a tiempo: quita vida
			table.remove(pendientes, i)
		else
			i = i + 1
		end
	end
end
