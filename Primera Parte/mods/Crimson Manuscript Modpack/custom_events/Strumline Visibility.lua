function onEvent(n, v1, v2, v3)
    if n == 'Strumline Visibility' then
        local val2 = tonumber(v2) or 1
        local val3 = tonumber(v3) or 0.01

        if val2 == 0 then
            val2 = 0.0001
        end

        local strum = ""

        if v1 == 'dad' or v1 == 'opponent' then
            strum = "opponentStrums"
        else
            strum = "playerStrums"
        end

        if val3 == 0 then
            for i = 0, 3 do
                local daStrum = strum..".members["..i.."]"
                cancelTweensOf(daStrum)
                setPropertyFromGroup(strum, i, "alpha", val2)
            end
        else
            for i = 0, 3 do
                local daStrum = strum..".members["..i.."]"
                cancelTweensOf(daStrum)
                doTweenAlpha(strum.."VisibilityTween"..i, daStrum, val2, val3, "circOut")
            end
        end
    end
end