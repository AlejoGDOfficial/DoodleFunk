import flixel.addons.display.FlxGridOverlay;
import flixel.addons.display.FlxBackdrop;

import funkin.visuals.shaders.FXShader;

final stretch:FXShader = new FXShader('stretch');
stretch.setFloat('intensity', 0.4);

final logo:FlxSprite;

function postCreate()
{
    camGame.setShaders([stretch]);

    logo = add(new FlxSprite(50, 0, Paths.image('menus/title/logo')));
    logo.scale.x = logo.scale.y = 0.75;
    logo.updateHitbox();
    logo.y = -logo.height;
    logo.angle = -1;
    logo.camera = camHUD;

    Tween.tween(logo, {y: FlxG.height / 2 - logo.height / 2}, 2, {ease: FlxEase.cubeOut});
    Tween.tween(logo, {angle: -logo.angle}, 2, {ease: FlxEase.cubeInOut, type: FlxTweenType.PINGPONG});
}

final bg:FlxSprite = add(new FlxBackdrop(FlxGridOverlay.createGrid(40, 40, FlxG.width, FlxG.height, true, 0xFFaaaaff, 0xff00007f)));
bg.scale.x = bg.scale.y = 1.25;
bg.velocity.set(100, 100);

function postBeatHit(curBeat:Int)
{
    FlxTween.cancelTweensOf(logo.scale);

    logo.scale.x = logo.scale.y = 0.8;

    FlxTween.tween(logo.scale, {x: 0.75, y: 0.75}, Conductor.secCrochet, {ease: FlxEase.backOut});
}