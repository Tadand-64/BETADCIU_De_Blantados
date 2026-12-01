local utils

function onCreate()
     utils = dofile(tostring("mods/" .. currentModDirectory .. "/scripts/modules/misc/utils.lua"))
end

function onCreatePost()
	loadGraphic("healthBar.bg", "ui/ddlc/ddto/healthBar")

	loadGraphic("timeBar.bg", "ui/ddlc/ddto/healthBar")
	scaleObject("timeBar.bg", 400 / getProperty("timeBar.bg.width"), 1)

	setTextFont("timeTxt", "Aller_Rg.ttf")
	setProperty("timeTxt.offset.y", 2)

	setTextFont("scoreTxt", "Aller_Rg.ttf")
end

