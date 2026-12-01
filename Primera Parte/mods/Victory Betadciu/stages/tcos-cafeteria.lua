imagePath = "backgrounds/impostor/henry/orbitalstation/"

function onCreate()
    makeLuaBackdrop('space', imagePath..'space', 0, 0, "xy");
    scaleObject("space", 1.5, 1.5)
	setObjectPosition('space', 0, -504)
	setProperty('space.velocity.x', -100)
    addLuaSprite("space", false)

    --addSpace(imagePath..'cafeteriabg')

	makeLuaSprite('bg', imagePath..'cafeteriabg', -1100, -620)
    scaleObject('bg', 1.5, 1.5)
	addLuaSprite('bg', false)

    makeLuaSprite('tableleft', imagePath.."cafeteriatableleft", 0, 300)
    scaleObject("tableleft", 1.5, 1.5)
    addLuaSprite("tableleft", false)

    makeLuaSprite('tableright', imagePath.."cafeteriatableright", 940, 300)
    scaleObject("tableright", 1.5, 1.5)
    addLuaSprite("tableright", false)
	
    makeAnimatedLuaSprite("wilhelmbg", imagePath.."wilhelmbg", 330, 80)
    addAnimationByIndices("wilhelmbg", "danceRight", "WilhelmIdle", "30,0,1,2,3,4,5,6,7,8,9,10,11,12,13", 24)
    addAnimationByIndices("wilhelmbg", "danceLeft", "WilhelmIdle", "14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29", 24)
    scaleObject("wilhelmbg", 0.8, 0.8)
    addLuaSprite("wilhelmbg", false)

    makeLuaSprite('bgteleporter', 'backgrounds/impostor/henry/bgteleporter', 1470, 840)
	addLuaSprite('bgteleporter', true)

    makeAnimatedLuaSprite('tableleftclip', imagePath.."cafeteriatableleft", 0, 300)
    scaleObject("tableleftclip", 1.5, 1.5)
    addClipRect("tableleftclip", 0, 55, 2000, 100)
    addLuaSprite("tableleftclip", false)
end

function addSpace(daPath)
    addHaxeLibrary("FlxBackdrop", "flixel.addons.display")
    addHaxeLibrary("FlxAxes", "flixel.util")

    runHaxeCode([[
        daPath = "]]..daPath..[[";

        var game = PlayState.instance;
		var position = game.members.indexOf(game.gf)-1;

		var add = function(object){
			game.insert(position, object);
			position++;
		}

        Paths.cacheImage(daPath);
        rawPic = Paths.currentTrackedAssets.get(daPath);	

        leSprite = new FlxBackdrop(rawPic, XY);
        leSprite.scale.set(1.5, 1.5);
        leSprite.updateHitbox();
        leSprite.setPosition(0, -504);
        leSprite.velocity.x = -100;
        game.variables.set("space", leSprite);
        add(leSprite);
    ]])
end

speedMod = 1

function onBeatHit()
    if curBeat % (getProperty("gfSpeed") * speedMod) == 0 then
		danced = not danced

        if danced then
            objectPlayAnimation("wilhelmbg", "danceRight", true)
        else
            objectPlayAnimation("wilhelmbg", "danceLeft", true)
        end
	end
end

function setObjectPosition(tag, x, y)
	setProperty(tag..'.x', x)
	setProperty(tag..'.y', y)
end
