import flixel.FlxG;
import flixel.input.keyboard.FlxKey;
import flixel.input.keyboard.FlxKeyboard;
import flixel.input.keyboard.FlxKeyboard;
import funkin.editors.ui.UIState;
import funkin.editors.ui.UITextBox;

import funkin.editors.ui.UIButton;

var time:Float = 0;

function create(){
   softLock = true;

    propName = new UITextBox(350, 575, null, 430,88, false);
	add(propName);
    propName.color =FlxColor.RED;
    propName.label.size = 35;
    propName.label.color = FlxColor.RED;
    propName.caretSpr.scale.set(1, 35);

    bg2 = new FlxSprite(-180,-90).loadGraphic(Paths.image("test"));
    add(bg2);
    bg2.screenCenter();
    addButton("B");
    addDPadCamera();
    addButtonCamera();
}

function postCreate(){
    FlxG.mouse.visible = true;

    var menu = new UIButton(0, 0, "back", function() {
        softLock = false;
		FlxG.switchState(new MainMenuState());
	}, 75);
	add(menu);
}

function update(elapsed){
    if (controls.BACK && propName.label.text == "") FlxG.switchState(new MainMenuState());
}
