import flixel.util.FlxGradient;

final date = Date.now().getHours();

final mDate = date % 12;

final am:FlxColor = 0xFF63bbff;
final m:FlxColor = 0xFFe39773;
final pm:FlxColor = 0xFF000048;

final color:FlxColor = FlxColor.interpolate(date < 12 ? am : m, date < 12 ? m : pm, mDate == 0 ? 0 : ((mDate % 12) / 12));

final gradient:FlxSprite = add(FlxGradient.createGradientFlxSprite(FlxG.width, FlxG.height, [FlxColor.interpolate(color, FlxColor.BLUE, 0.25), color]));
gradient.scrollFactor.set();
gradient.alpha = 0.25;

final buildings:Array<FlxSprite> = [];

for (i in 0...6)
{
    final spr = add(new FlxSprite(i * 100, 0, Paths.image('menus/intro/' + (i % 3))));
    spr.scale.x = spr.scale.y = 0.75;
    spr.updateHitbox();
    spr.y = FlxG.height - spr.height + FlxG.random.float(0, 500);
    spr.velocity.x = (i + 5) / 2 * 100;
    spr.color = FlxColor.interpolate(FlxColor.BLACK, color, (6 - i) / 6);
    spr.alpha = 0;
    spr.scrollFactor.y = 0.25;

    buildings.push(spr);
}

function postUpdate(elapsed:Float)
    for (build in buildings)
        if (build.x > FlxG.width)
            build.x = -build.width;

final text:FlxText = add(new FlxText(0, 180, FlxG.width, 'Supported by:', 60));
text.font = Paths.font('jersey15.ttf');
text.scrollFactor.y = 0.75;
text.antialiasing = false;
text.alignment = 'center';
text.alpha = 0.5;

final logo:FlxSprite = add(new FlxSprite(0, 0, Paths.image('menus/intro/logo')));
logo.scale.x = 0.25;
logo.scale.y = 0.25;
logo.screenCenter();
logo.alpha = 0.25;
logo.y += 50;

final mask:FlxSprite = add(new FlxSprite().makeGraphic(FlxG.width, FlxG.height));
mask.alpha = 0;

final bars:Array<FlxSprite> = [];

for (i in 0...2)
{
    final spr = add(new FlxSprite().makeGraphic(FlxG.width, 75, FlxColor.BLACK));
    spr.y = i == 0 ? -spr.height : FlxG.height;
    spr.scrollFactor.set();

    bars.push(spr);
}

CoolUtil.playSound('jingle');

FlxTween.tween(logo.scale, {x: 0.5, y: 0.5}, 0.4, {ease: FlxEase.cubeIn});

FlxTimer.wait(0.4, () -> {
    for (build in buildings)
        build.alpha = 1;

    for (i => bar in bars)
    {
        Tween.tween(bar, {y: i == 0 ? 0 : FlxG.height - bar.height}, 0.5, {ease: FlxEase.cubeOut});

        bar.camera = camHUD;
    }

    gradient.alpha = 1;

    text.angle = FlxG.random.bool() ? -5 : 5;

    Tween.tween(text, {angle: 0, alpha: 1, y: 150, scale: {x: 1.25, y: 1.25}}, 0.5, FlxEase.backOut);

    FlxTween.cancelTweensOf(logo.scale);

    logo.scale.set(0.75, 0.25);
    logo.alpha = 1;

    FlxTween.tween(logo.scale, {x: 0.5, y: 0.5}, 0.5, {ease: FlxEase.backOut});

    mask.alpha = 0.25;

    FlxTween.tween(mask, {alpha: 0});

    camGame.zoom = 1.25;

    FlxTween.tween(camGame, {zoom: 1}, 2, {ease: FlxEase.cubeOut});

    FlxTimer.wait(2, () -> Tween.tween(camGame, {alpha: 0, scroll: {y: FlxG.height}}, 1.5, {
        ease: FlxEase.circIn,
        onComplete: _ -> CoolUtil.switchState('TitleState', true, true)
    }));
});