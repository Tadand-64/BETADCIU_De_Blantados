function onCreate()
	-- background shit
	makeLuaSprite('evilSpace', 'backgrounds/ddlc/ddto/big_monika/Sky', 0, 0);
	setScrollFactor('evilSpace', 0.1, 0.1);
	scaleObject('evilSpace', 1.0, 1.0);
	setProperty('evilSpace.velocity.x', -10)
    setProperty('evilSpace.velocity.y', 0)
	addLuaSprite('evilSpace', false);
	
	makeLuaSprite('bg', 'backgrounds/ddlc/ddto/big_monika/BG', -265, 0);
	setScrollFactor('bg', 1, 1);
	scaleObject('bg', 1.0, 1.0);

	makeLuaSprite('bgCloset', 'backgrounds/ddlc/ddto/bad_ending/ClosetBG', -265, 0);
	setScrollFactor('bgCloset', 1, 1);
	scaleObject('bgCloset', 1.0, 1.0);

	addLuaSprite('bg', false);
	addLuaSprite('bgCloset', false);
end