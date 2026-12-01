function onCreate()
	makeLuaBackdrop('bg', 'backgrounds/funkelion/manga/manga_scroll', 0, 0)
	setProperty("bg.velocity.x", -100)
	setProperty("bg.velocity.y", -100)
	addLuaSprite("bg")

	makeLuaBackdrop('overlay', 'backgrounds/funkelion/manga/manga_overlay', 0, 0)
	setObjectCamera("overlay", "hud")
	addLuaSprite("overlay")
end