package funkin.game.mod;

/** XML stage mod yang ditanam di dalam game. **/
class ModStageData
{
	public static function get(stage:String):String
	{
		if (!ModHUD.available()) return null;
		return switch (stage)
		{
			case 'city': '<!DOCTYPE codename-engine-stage>
<stage zoom="0.5" name="city" folder="stages/city/">
    <girlfriend x="125" y="110" camxoffset="0" camyoffset="0"/>
    <dad x="0" y="50" camxoffset="0" camyoffset="0"/>
    <boyfriend x="860" y="25" camxoffset="0" camyoffset="0"/>
</stage>';
			case 'hills': '<!DOCTYPE codename-engine-stage>
<stage zoom="0.7" name="hills" folder="stages/hills/">
    <sprite name="background" sprite="bloodmoon_fake_bg" x="-675" y="-300" scroll="0.6"/>
    <sprite name="frontground" sprite="bloodmoon_fake_fg" x="-675" y="-300"/>
    <girlfriend x="150" y="75" camxoffset="0" camyoffset="0"/>
    <dad x="-12" y="12" camxoffset="50" camyoffset="0"/>
    <boyfriend x="855" y="40" camxoffset="-50" camyoffset="0"/>
</stage>';
			case 'holderland': '<!DOCTYPE codename-engine-stage>
<stage zoom="0.6" name="holderland" folder="stages/holderland/">
    <girlfriend x="130" y="100" camxoffset="0" camyoffset="0"/>
    <dad x="-310" y="30" camxoffset="50" camyoffset="0"/>
    <boyfriend x="860" y="25" camxoffset="-50" camyoffset="0"/>
</stage>';
			case 'mountains': '<!DOCTYPE codename-engine-stage>
<stage zoom="0.4" name="mountains" folder="stages/mountains/">
    <girlfriend x="130" y="100" camxoffset="0" camyoffset="0"/>
    <dad x="-310" y="30" camxoffset="0" camyoffset="0"/>
    <boyfriend x="860" y="25" camxoffset="0" camyoffset="0"/>
</stage>';
			case 'sunkystage': '<!DOCTYPE codename-engine-stage>
<stage zoom="0.75" name="sunkystage" folder="stages/sunkystage/">
    <girlfriend x="130" y="125" camxoffset="45" camyoffset="-15"/>
    <dad x="150" y="15" camxoffset="0" camyoffset="0"/>
    <boyfriend x="625" y="65" camxoffset="0" camyoffset="-30"/>
</stage>';
			default: null;
		}
	}
}
