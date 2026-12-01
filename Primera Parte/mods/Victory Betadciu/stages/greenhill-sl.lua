function onCreate()
	addBGElement("greenHillSky", "Sky", 2, {0.01, 0.01}, "none", {-485, -600}, false, 1);
    addBGElement("greenHillClouds", "Clouds", 2, {0.05, 0.05}, "none", {-607, -335}, false, 1);
    addBGElement("greenHillMountains", "Mountains", 1.75, {0.1, 0.1}, "none", {-50, 0}, false, 1);
    --addBGElement("greenHillWater", "Water", 2, {0.2, 0.2}, "none", {-633, 235}, false, 1, 12);
    addAnimatedBGElement("greenHillWater", "waterAnimated", 1, {0.2, 0.2}, "none", {-633, 235}, false, 1, 12);
    addBGElement("greenhillLand", "Ground", 1.75, {1, 1}, "none", {-1048, -200}, false, 1);
    addAnimatedBGElement("greenhillRings", "Rings", 0.875, {1, 1}, "none", {-575, 280}, false, 1, 12);
	addBGElement('greenHillRocks', "Foreground", 2.5, {1, 1}, "none", {-1029, 225}, true, 1);
end

function addBGElement(objName, objPath, objScale, objSF, sc, objOffsets, isForeground, phase, fps)
	local pathName = "backgrounds/sonic/sl/stages/"..objPath

	if phase == 1 then
		pathName = "backgrounds/sonic/sl/stages/greenhill/"..objPath
	end

	makeLuaSprite(objName, pathName, 0, 0)
	setupBGElement(objName, objScale, objSF, sc, objOffsets, isForeground)
end

function addAnimatedBGElement(objName, objPath, objScale, objSF, sc, objOffsets, isForeground, phase, fps)
	local pathName = "backgrounds/sonic/sl/stages/"..objPath

	if phase == 1 then
		pathName = "backgrounds/sonic/sl/stages/greenhill/"..objPath
	end

	makeAnimatedLuaSprite(objName, pathName, 0, 0)
	addAnimationByPrefix(objName, "i", objName, fps, true)
	setupBGElement(objName, objScale, objSF, sc, objOffsets, isForeground)
end

function setupBGElement(objName, objScale, objSF, sc, objOffsets, isForeground)
	scaleObject(objName, objScale, objScale)
	setScrollFactor(objName, objSF[1], objSF[2])

	if sc == "none" then
		setProperty(objName..".x", 0)
		setProperty(objName..".y", 0)
	else
		screenCenter(objName, sc);
	end
	
	setProperty(objName..".x", getProperty(objName..".x") + objOffsets[1])
	setProperty(objName..".y", getProperty(objName..".y") + objOffsets[2])
	addLuaSprite(objName, isForeground)
end