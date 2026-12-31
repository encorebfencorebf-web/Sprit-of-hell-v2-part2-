package mobile.backend;

#if mobile
import haxe.io.Bytes;
import haxe.io.Path;
import lime.app.Application;
import openfl.Assets;
import openfl.Lib;
import openfl.display.Sprite;
import openfl.events.Event;
import openfl.text.TextField;
import openfl.text.TextFormat;
import openfl.text.TextFormatAlign;
import sys.FileSystem;
import sys.io.File;

/** Layar ekstrak assets + mods saat pertama kali game dibuka. */
class ExtractScreen extends Sprite
{
	static inline var MOD_NAME:String = "spiritofhellv2";

	var label:TextField;
	var files:Array<String> = [];
	var index:Int = 0;
	var failed:Array<String> = [];
	var freshAssets:Bool;
	var freshMods:Bool;
	var waitFrames:Int = 2; // biar teks sempat tampil dulu
	var done:Bool = false;

	static function assetMarker():String
		return MobileUtil.getAssetDirectory() + ".assets_" + Application.current.meta.get('version');

	static function modsMarker():String
		return MobileUtil.getDirectory() + "mods/.extracted_" + Application.current.meta.get('version');

	static function modExists():Bool
		return FileSystem.exists(MobileUtil.getDirectory() + "mods/" + MOD_NAME);

	public static function needsExtract():Bool
		return !FileSystem.exists(assetMarker()) || !FileSystem.exists(modsMarker()) || !modExists();

	/** Kalau izin file belum aktif: tampilkan pesan, lalu keluar. */
	public static function checkPermission():Bool
	{
		#if android
		if (AndroidVersion.SDK_INT >= AndroidVersionCode.R && !AndroidEnvironment.isExternalStorageManager())
		{
			Application.current.window.alert(
				"Allow \"All files access\", then open the game again.\n\n"
				+ "Aktifkan izin \"Akses semua file\", lalu masuk lagi ke game.",
				"Permission / Izin");
			lime.system.System.exit(0);
			return false;
		}
		#end
		return true;
	}

	public function new()
	{
		super();

		freshAssets = !FileSystem.exists(assetMarker());
		freshMods = !FileSystem.exists(modsMarker()) || !modExists();

		for (key in Assets.list())
		{
			var path = cleanPath(key);
			if (StringTools.startsWith(path, "assets/") || StringTools.startsWith(path, "mods/"))
				files.push(key);
		}

		label = new TextField();
		label.defaultTextFormat = new TextFormat("_sans", 32, 0xFFFFFF, null, null, null, null, null, TextFormatAlign.CENTER);
		label.selectable = false;
		label.multiline = true;
		label.wordWrap = true;
		addChild(label);
		showProgress();

		addEventListener(Event.ENTER_FRAME, update);
	}

	static function cleanPath(key:String):String
		return key.substring(key.indexOf(":") + 1);

	function showProgress():Void
	{
		var percent = files.length == 0 ? 100 : Std.int(index * 100 / files.length);
		label.text = "Extracting files... / Mengekstrak file...\n\n"
			+ percent + "%  (" + index + "/" + files.length + ")\n\n"
			+ "Please don't close the game.\nJangan tutup game.";
		label.width = Lib.current.stage.stageWidth;
		label.height = 300;
		label.y = (Lib.current.stage.stageHeight - label.height) / 2;
	}

	function update(_:Event):Void
	{
		if (done) return;
		if (waitFrames > 0)
		{
			waitFrames--;
			return;
		}

		// salin beberapa file per frame supaya layar tetap bergerak
		var start = Lib.getTimer();
		while (index < files.length && Lib.getTimer() - start < 30)
			copyFile(files[index++]);

		showProgress();
		if (index >= files.length) finish();
	}

	function copyFile(key:String):Void
	{
		try
		{
			var path = cleanPath(key);
			var isMod = StringTools.startsWith(path, "mods/");
			var root = isMod ? MobileUtil.getDirectory() : MobileUtil.getAssetDirectory();
			var target = Path.join([root, path]);

			if (FileSystem.exists(target) && !(isMod ? freshMods : freshAssets)) return;

			var dir = Path.directory(target);
			if (!FileSystem.exists(dir)) FileSystem.createDirectory(dir);

			var bytes:Bytes = null;
			try bytes = Assets.getBytes(key) catch (e:Dynamic) {}
			if (bytes == null)
			{
				var text:String = Assets.getText(key);
				if (text != null) bytes = Bytes.ofString(text);
			}

			if (bytes != null) File.saveBytes(target, bytes);
			else failed.push(cleanPath(key));
		}
		catch (e:Dynamic)
		{
			failed.push(cleanPath(key));
			trace('Gagal extract $key: $e');
		}
	}

	function finish():Void
	{
		done = true;
		removeEventListener(Event.ENTER_FRAME, update);

		// beberapa file gagal tidak memblokir game, asalkan mod-nya ada
		var success = modExists();
		if (success)
		{
			try
			{
				File.saveContent(assetMarker(), "ok");
				File.saveContent(modsMarker(), "ok");
				File.saveContent(MobileUtil.getAssetDirectory() + "failed_files.txt", failed.join("\n"));
			}
			catch (e:Dynamic)
				success = false;
		}

		var info = "";
		if (failed.length > 0)
			info = "\n\nSkipped files / File dilewati (" + failed.length + "):\n" + failed.slice(0, 5).join("\n");

		if (success)
			Application.current.window.alert(
				"Extraction complete! Press OK, then open the game again.\n\n"
				+ "Ekstrak selesai! Tekan OK, lalu masuk lagi ke game." + info,
				"Done / Selesai");
		else
			Application.current.window.alert(
				"Extraction failed. / Ekstrak gagal." + info
				+ "\nMod " + MOD_NAME + ": " + (modExists() ? "OK" : "not found / tidak ada"),
				"Error");

		lime.system.System.exit(0);
	}
}
#end
