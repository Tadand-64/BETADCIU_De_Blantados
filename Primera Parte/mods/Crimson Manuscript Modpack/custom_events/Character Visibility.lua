function onEvent(n, v1, v2, v3)
    if n == 'Character Visibility' then
        local charType = 0
        local val2 = tonumber(v2)
        local val3 = tonumber(v3)

        if v2 == 'true' then
            val2 = 1
        elseif v2 == 'false' then
            val2 = 0.0001
        elseif not val2 then
            val2 = 1
        elseif val2 == 0 then
            val2 = 0.0001
        end

        if v1 == 'gf' or v1 == 'girlfriend' then
            charType = 2
        elseif v1 == 'dad' or v1 == 'opponent' then
            charType = 1
        else
            charType = tonumber(v1) or 0
        end

        local target = (charType == 0 and 'boyfriend') or
                       (charType == 1 and 'dad') or
                       (charType == 2 and 'gf')

        cancelTween(target .. "Visibility")
        if val3 == nil or val3 == 0 then
            setProperty(target .. '.alpha', val2)
        else
            doTweenAlpha(target .. 'Visibility', target, val2, val3, 'circOut')
        end
    end
end
