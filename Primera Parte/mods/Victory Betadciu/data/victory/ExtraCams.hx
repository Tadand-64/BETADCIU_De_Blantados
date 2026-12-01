import flixel.math.FlxRect;
import flixel.math.FlxMath;
import flixel.FlxCamera;
import flixel.FlxObject;
import psychlua.FunkinLua;
import backend.CoolUtil;
import backend.ClientPrefs;
import Main;

var defaultCamZoom2:Float = 0.6;
var camFollow2:FlxObject;
var camGame2:FlxCamera;
var camGame3:FlxCamera;
var camGame4:FlxCamera;
var camHUDnoZoom:FlxCamera;
var camAboveHUD:FlxCamera;
var canFollow:Bool = true;//Event Stuff

function onCreate() {
    setupCamShit();
}

function onSongStart() {
    //quick fix for the stupid fast speed when you're playing by the first time
    camGame2.follow(camFollow2, null, (game.cameraSpeed*0.04) * game.playbackRate);	
    camGame3.follow(camFollow2, null, (game.cameraSpeed*0.04) * game.playbackRate);	
    camGame4.follow(camFollow2, null, (game.cameraSpeed*0.04) * game.playbackRate);	
}

function onEvent(name, val1, val2, val3) {
    if(name == "Camera Follow Pos" && canFollow){
        camFollow2.x = val1;
        camFollow2.y = val2;
    }

    if(name == "Blank Event"){
        if(val1 == "Trigger Cam2 Auto Follow")
            canFollow = !canFollow;
    }
}

function onBeatHit() {
    if (ClientPrefs.data.camZooms)//finally beat zooms on extraCams!
	{
		if (game.camZooming && game.autoCamZoom && FlxG.camera.zoom < 1.35 && curBeat % 4 == 0 && !game.inCutscene)
		{
			camGame2.zoom += 0.015 * game.camZoomingMult;
			camGame3.zoom += 0.015 * game.camZoomingMult;
			camGame4.zoom += 0.015 * game.camZoomingMult;
		}
	}
}

function onUpdatePost(el) {
    if(game.isDead == false){
        var daElapsed = el;

        if (game.camZooming)
        {
            var zoomValue:Float = CoolUtil.boundTo(1 - (daElapsed * 3.125 * game.camZoomingDecay * game.playbackRate * (game.psychCamZooming ? 1 : 2)), 0, 1); // the * 2 makes it closer to kade's 0.95

            camGame2.zoom = FlxMath.lerp(game.variables.get("defaultCamZoom2"), camGame2.zoom, zoomValue);
            camGame3.zoom = FlxMath.lerp(game.variables.get("defaultCamZoom2"), camGame3.zoom, zoomValue);
            camGame4.zoom = FlxMath.lerp(game.variables.get("defaultCamZoom2"), camGame4.zoom, zoomValue);
        }
    }
}

function setupCamShit() {
    game.camGame.bgColor = 0x00000000;//transparent camera.

    camFollow2 = new FlxObject(0, 0, 1, 1);
    camFollow2.setPosition(550, 400);

    camGame2 = new FlxCamera(0, 0, 1280, 720);
    camGame2.bgColor = 0x00000000;
    camGame2.follow(camFollow2, null, (game.cameraSpeed*0.04) * game.playbackRate);	
    camGame2.focusOn(camFollow2.getPosition());

    camGame3 = new FlxCamera(0, 0, 1280, 720);
    camGame3.bgColor = 0x00000000;
    camGame3.follow(camFollow2, null, (game.cameraSpeed*0.04) * game.playbackRate);	
    camGame3.focusOn(camFollow2.getPosition());

    camGame4 = new FlxCamera(0, 0, 1280, 720);
    camGame4.bgColor = 0x00000000;
    camGame4.follow(camFollow2, null, (game.cameraSpeed*0.04) * game.playbackRate);	
    camGame4.focusOn(camFollow2.getPosition());

    camHUDnoZoom = new FlxCamera(0, 0, 1280, 720);
    camHUDnoZoom.bgColor = 0x00000000;

    camAboveHUD = new FlxCamera(0, 0, 1280, 720);
    camAboveHUD.bgColor = 0x00000000;

    FlxG.cameras.remove(game.camGame, false);
    FlxG.cameras.remove(game.camHUD, false);
    FlxG.cameras.remove(game.camOther, false);

    FlxG.cameras.add(camGame3, false);
    FlxG.cameras.add(game.camGame);
    FlxG.cameras.add(camGame2, false);
    FlxG.cameras.add(camHUDnoZoom, false);
    FlxG.cameras.add(camGame4, false);
    FlxG.cameras.add(game.camHUD, false);
    FlxG.cameras.add(camAboveHUD, false);
    FlxG.cameras.add(game.camOther, false);

    game.variables.set("camGame2", camGame2);
    game.variables.set("camGame3", camGame3);
    game.variables.set("camGame4", camGame4);
    game.variables.set("camAboveHUD", camAboveHUD);
    game.variables.set("camHUDnoZoom", camHUDnoZoom);
    game.variables.set("camFollow2", camFollow2);
    game.variables.set("defaultCamZoom2", defaultCamZoom2);

    camGame2.alpha = 0;
    camGame2.zoom = 0.6;
}