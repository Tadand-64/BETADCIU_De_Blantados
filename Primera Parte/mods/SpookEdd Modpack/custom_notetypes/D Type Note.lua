function onCreate()

	for i = 0, getProperty('unspawnNotes.length')-1 do
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'D Type Note' then
			setPropertyFromGroup('unspawnNotes', i, 'dType', getPropertyFromGroup('unspawnNotes', i, 'dType') + 1)
		end
	end
	
end