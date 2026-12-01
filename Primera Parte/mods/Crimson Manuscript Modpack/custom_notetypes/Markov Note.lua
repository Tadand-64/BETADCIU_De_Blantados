function onCreate()
	for i = 0, getProperty('unspawnNotes.length') - 1 do
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Markov Note' then
			setPropertyFromGroup('unspawnNotes', i, 'texture', 'ddlc/ddto/markov');
			setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true);
			setPropertyFromGroup('unspawnNotes', i, 'lateHitMult', 0.3);
			setPropertyFromGroup('unspawnNotes', i, 'earlyHitMult', 0.2);

			if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then
				setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', true);
			end
		end
	end
end

function goodNoteHit(i, note, noteType, isSustain, dType)
	if noteType == "Markov Note" then
		setProperty('health', -1)
	end
end