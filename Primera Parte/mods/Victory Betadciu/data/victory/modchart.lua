-- Victory: oculta las flechas del rival y centra las del jugador (versión Psych)
function onCountdownStarted()
    for i = 0, 3 do
        noteTweenAlpha('vOpA'..i, i, 0, 0.6, 'linear')
        noteTweenX('vOpX'..i, i, getPropertyFromGroup('opponentStrums', i, 'x') - 1000, 0.6, 'linear')
    end
    for i = 4, 7 do
        noteTweenX('vPlX'..i, i, getPropertyFromGroup('playerStrums', i - 4, 'x') - 275, 0.6, 'linear')
    end
end
