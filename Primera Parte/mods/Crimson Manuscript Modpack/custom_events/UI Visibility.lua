function onEvent(n, v1, v2)
	  if n == "UI Visibility" then
        local elements = {
            'iconP1', 'healthBar', 'healthBarBG', 'iconP2', 'scoreTxt', 
            'botplayTxt', 'timeBar', 'timeBarBG', 'timeTxt'
        }
        
        local visibility = (v1 == 'true') and 'true' or 'false'

        for _, element in ipairs(elements) do
            setProperty(element .. '.visible', visibility)
        end

        if v1 == 'true' and cpuControlled then
            setProperty('botplayTxt.visible', 'true')
        end
    end
end