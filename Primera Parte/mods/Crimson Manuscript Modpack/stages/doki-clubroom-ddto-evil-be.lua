local dokiPath = "backgrounds/ddlc/ddto/bad_ending/big_monika/"

function onCreate()
	if not lowQuality then
		makeLuaBackdrop('evilSpace', dokiPath .. 'Sky', 0, -600)
		setProperty('evilSpace.velocity.x', -10)
		setScrollFactor('evilSpace', 0.1, 0.1)
		addLuaSprite('evilSpace', false)

		makeLuaBackdrop('clouds', dokiPath .. 'Clouds', 0, 200)
		setProperty('clouds.velocity.x', -13)
		setScrollFactor('clouds', 0.1, 0.1)
		scaleObject('clouds', 0.7, 0.7)
		addLuaSprite('clouds', false)

		makeLuaBackdrop('fancyclouds', dokiPath .. 'mask', 0, 200)
		setProperty('fancyclouds.velocity.x', -13)
		setScrollFactor('fancyclouds', 0.1, 0.1)
		scaleObject('fancyclouds', 0.7, 0.7)
		setProperty('fancyclouds.alpha', 1)
		addLuaSprite('fancyclouds', false)
	end

	makeLuaSprite("evilClubBG", dokiPath .. "BG", -620, -250)
	scaleObject("evilClubBG", 1.3, 1.3)
	addLuaSprite("evilClubBG", false)

	if not lowQuality then
		makeLuaSprite("clubroomdark", dokiPath .. "shadow", -620, -250)
		scaleObject("clubroomdark", 1.3, 1.3)
		addLuaSprite("clubroomdark", true)

		makeLuaSprite("windowlight", dokiPath .. "WindowLight", -620, -250)
		scaleObject("windowlight", 1.3, 1.3)
		addLuaSprite("windowlight", false)
	end

	-- makeAnimatedLuaSprite("evilClubBGScribbly", dokiPath .. "BGsketch", -620, -250)
	-- addAnimationByPrefix("evilClubBGScribbly", "idle", "BGSketch", 24, true)
	-- scaleObject("evilClubBGScribbly", 1.3, 1.3)
	-- setProperty("evilClubBGScribbly.alpha", 0)
	-- addLuaSprite("evilClubBGScribbly", false)
end

local floatshit = 0

function onUpdatePost(elapsed)
    if not lowQuality and getProperty("fancyclouds") ~= nil and getProperty("fancyclouds.visible") then
        local timeMult = (1 / 60) / elapsed -- assuming baseFramerate = 60 like Funkin'

        floatshit = floatshit + (0.007 / timeMult)

        setProperty("fancyclouds.alpha", getProperty("fancyclouds.alpha") + (math.sin(floatshit) / timeMult / 5))
        setProperty("clubroomdark.alpha", getProperty("clubroomdark.alpha") - (math.sin(floatshit) / timeMult / 5))
        setProperty("windowlight.alpha", getProperty("windowlight.alpha") + (math.sin(floatshit) / timeMult / 5))
    end
end