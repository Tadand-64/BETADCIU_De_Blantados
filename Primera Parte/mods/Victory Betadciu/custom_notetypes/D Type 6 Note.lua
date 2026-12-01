function onCreate()

	for i = 0, getProperty('unspawnNotes.length')-1 do
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'D Type 6 Note' then
			setPropertyFromGroup('unspawnNotes', i, 'dType', 6)
		end
	end
	
end