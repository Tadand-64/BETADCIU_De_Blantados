-- Fading Senpai: icono del rival + Senpai se desvanece mientras canta su ultima nota
-- (la ultima nota larga del rival empieza en 33600 ms y dura 4650 ms)
local desvanecido = false

function onCreate()
	desvanecido = false
end

function onCreatePost()
	if type(changeIcon) == 'function' then
		pcall(changeIcon, 'iconP2', 'hd-senpai-b3')
	end
	pcall(setProperty, 'iconP2.visible', true)
end

function onUpdate(elapsed)
	if not desvanecido and getSongPosition() >= 33600 then
		desvanecido = true
		doTweenAlpha('senpaiFade', 'dad', 0, 4.65, 'linear')
	end
end
