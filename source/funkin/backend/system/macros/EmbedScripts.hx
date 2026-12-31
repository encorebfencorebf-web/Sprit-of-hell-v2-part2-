package funkin.backend.system.macros;

#if macro
import haxe.macro.Context;
import sys.FileSystem;
import sys.io.File;

/**
 * Menanam semua script di source/soh_scripts/ ke dalam hasil compile.
 */
class EmbedScripts {
	public static function add() {
		var found = false;
		for (classPath in Context.getClassPath()) {
			var chars = (classPath == "" ? "./" : classPath) + "soh_chars";
			if (FileSystem.exists(chars) && FileSystem.isDirectory(chars))
				addCharacters(chars);

			var root = (classPath == "" ? "./" : classPath) + "soh_scripts";
			if (FileSystem.exists(root) && FileSystem.isDirectory(root)) {
				found = true;
				addFolder(root, "");
			}
		}
		if (!found)
			Context.warning("Folder source/soh_scripts tidak ditemukan!", Context.currentPos());
	}

	static function addCharacters(folder:String) {
		for (name in FileSystem.readDirectory(folder))
			if (StringTools.endsWith(name, ".xml"))
				Context.addResource("sohchar:" + name.substr(0, name.length - 4), File.getBytes(folder + "/" + name));
	}

	static function addFolder(root:String, relative:String) {
		var folder = relative == "" ? root : root + "/" + relative;
		for (name in FileSystem.readDirectory(folder)) {
			var rel = relative == "" ? name : relative + "/" + name;
			if (FileSystem.isDirectory(root + "/" + rel))
				addFolder(root, rel);
			else if (StringTools.endsWith(name, ".hx"))
				Context.addResource("soh:" + rel.substr(0, rel.length - 3), File.getBytes(root + "/" + rel));
		}
	}
}
#end
