package funkin.backend.scripting;

import funkin.backend.assets.ModsFolder;

/**
 * Memakai script yang sudah tertanam di APK (states dan HUD Spirit of Hell).
 * Kalau script diminta dan ada versi tertanamnya, file di folder mod diabaikan.
 */
class SohScripts {
	static inline var MOD:String = "spiritofhellv2";

	public static function create(path:String):Script {
		if (path == null || ModsFolder.currentModFolder != MOD) return null;

		var key = keyFor(path);
		if (key == null) return null;

		var resource = find(key);
		if (resource == null) return null;

		var code = haxe.Resource.getString(resource);
		var script = new HScript('assets/$key.hx');
		script.code = code; // supaya tetap ada setelah reload
		script.loadFromString(code);
		return script;
	}

	// "assets/data/states/TitleState/LIB_mod.hx" -> "data/states/TitleState"
	static function keyFor(path:String):String {
		if (!StringTools.startsWith(path, "assets/")) return null;
		var rel = path.substr("assets/".length);

		var lib = rel.indexOf("/LIB_");
		if (lib >= 0) {
			var name = rel.substr(lib + "/LIB_".length);
			var dot = name.indexOf(".");
			if (dot >= 0) name = name.substr(0, dot);
			if (name != MOD) return null;
			rel = rel.substr(0, lib);
		} else {
			for (ext in Script.scriptExtensions) {
				if (StringTools.endsWith(rel, "." + ext)) {
					rel = rel.substr(0, rel.length - ext.length - 1);
					break;
				}
			}
		}

		if (!StringTools.startsWith(rel, "data/states/") && !StringTools.startsWith(rel, "data/scripts/")) return null;
		return rel;
	}

	// spasi dan garis bawah dianggap sama ("hud int" == "hud_int")
	static function find(key:String):String {
		var wanted = "soh:" + StringTools.replace(key, " ", "_");
		for (name in haxe.Resource.listNames())
			if (StringTools.replace(name, " ", "_") == wanted)
				return name;
		return null;
	}
}
