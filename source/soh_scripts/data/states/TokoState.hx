import flixel.text.FlxTextBorderStyle;

var lagu;
var keluar:Bool = false;

// ===== mini game "Jangan Bangunin!" =====
var tetes = [];
var main:Bool = false;
var skor = 0;
var nyawa = 3;
var jeda = 0.0;
var info;
var toko;

// ===== bahasa =====
// urutan isi: ajakan, rekor, skor, nyawa, kalah, ulang, tombol bahasa, menang
var teks = [
    ["Tekan A: Jangan Bangunin!", "Rekor", "Skor", "Nyawa", "Yah, kebangun!", "A: ulang", "Bahasa: Indonesia", "Menang! Tidurnya nyenyak."],
    ["Press A: Don't Wake Me!", "Best", "Score", "Lives", "Oh no, awake!", "A: retry", "Language: English", "You win! Sleeping soundly."],
    ["Aperte A: Não me acorde!", "Recorde", "Pontos", "Vidas", "Ah não, acordou!", "A: de novo", "Idioma: Português (Brasil)", "Você venceu! Dormindo tranquilo."],
    ["Prime A: Não me acordes!", "Recorde", "Pontuação", "Vidas", "Oh não, acordou!", "A: repetir", "Idioma: Português (Portugal)", "Ganhaste! A dormir descansado."]
];
var bahasa = 0;
var tombolBahasa;
var hasil = 0; // 0 = belum main, 1 = kalah, 2 = menang
var TARGET = 20;

function create() {
    // musik menu dijeda dulu supaya tidak tumpang tindih
    if (FlxG.sound.music != null) FlxG.sound.music.pause();
    lagu = FlxG.sound.play(Paths.music('sohcredit'), 0, true);
    lagu.fadeIn(2, 0, 0.8);

    toko = new FlxSprite(0, 0);
    toko.frames = Paths.getSparrowAtlas('states/bfexe_toko');
    toko.animation.addByPrefix('idle', 'idle', 3, true);
    toko.animation.play('idle');
    toko.setGraphicSize(FlxG.width, FlxG.height);
    toko.updateHitbox();
    toko.antialiasing = true;
    add(toko);

    var nama = new FlxText(0, FlxG.height - 85, FlxG.width * 0.95, "BF.EXE_OPT", 40);
    nama.setFormat(Paths.font("HUD.ttf"), 40, FlxColor.WHITE, "center", FlxTextBorderStyle.OUTLINE, 0xFF000000);
    nama.borderSize = 2;
    nama.borderQuality = 0;
    add(nama);

    info = new FlxText(0, 75, FlxG.width, "", 30);
    info.setFormat(Paths.font("HUD.ttf"), 30, FlxColor.WHITE, "center", FlxTextBorderStyle.OUTLINE, 0xFF000000);
    info.borderSize = 2;
    info.borderQuality = 0;
    add(info);

    if (FlxG.save.data.tokoBahasa != null) bahasa = FlxG.save.data.tokoBahasa;
    tombolBahasa = new FlxText(20, 20, 0, "", 28);
    tombolBahasa.setFormat(Paths.font("HUD.ttf"), 28, FlxColor.YELLOW, "left", FlxTextBorderStyle.OUTLINE, 0xFF000000);
    tombolBahasa.borderSize = 2;
    tombolBahasa.borderQuality = 0;
    add(tombolBahasa);
    tulisMenu();

    FlxG.camera.fade(FlxColor.BLACK, 1, true);

    addButton("A_B");
    addButtonCamera();
}

function update(elapsed:Float) {
    if (controls.BACK && !keluar) {
        keluar = true;
        lagu.stop();
        if (FlxG.sound.music != null) FlxG.sound.music.resume();
        FlxG.switchState(new MainMenuState());
        return;
    }

    if (!main) {
        // sentuh tulisan bahasa untuk ganti
        if (FlxG.mouse.justPressed && FlxG.mouse.screenX < 520 && FlxG.mouse.screenY < 70) {
            bahasa = (bahasa + 1) % teks.length;
            FlxG.save.data.tokoBahasa = bahasa;
            FlxG.save.flush();
            tulisMenu();
        }
        if (controls.ACCEPT && !keluar) mulai();
        return;
    }

    // munculkan tetesan baru, makin lama makin sering
    jeda -= elapsed;
    if (jeda <= 0) {
        jeda = Math.max(0.45, 1.3 - skor * 0.025);
        var t = new FlxSprite(FlxG.random.float(FlxG.width * 0.28, FlxG.width * 0.58), -50);
        t.makeSolid(22, 38, 0xFF9FD3FF);
        add(t);
        tetes.push(t);
    }

    var cepat = Math.min(430, 170 + skor * 7);
    var kena = false;
    var i = tetes.length - 1;
    while (i >= 0) {
        var t = tetes[i];
        t.y += cepat * elapsed;

        // satu sentuhan hanya mengambil satu tetesan
        if (!kena && FlxG.mouse.justPressed && Math.abs(FlxG.mouse.screenX - (t.x + 11)) < 70 && Math.abs(FlxG.mouse.screenY - (t.y + 19)) < 80) {
            kena = true;
            skor += 1;
            buang(i);
        } else if (t.y > FlxG.height * 0.4) {
            nyawa -= 1;
            FlxG.camera.shake(0.008, 0.2);
            buang(i);
        }
        i--;
    }

    info.text = teks[bahasa][2] + ": " + skor + " / " + TARGET + "   " + teks[bahasa][3] + ": " + nyawa;
    if (skor >= TARGET) selesai(true);
    else if (nyawa <= 0) selesai(false);
}

function tulisMenu() {
    tombolBahasa.text = "[ " + teks[bahasa][6] + " ]";
    var judul = teks[bahasa][4];
    if (hasil == 2) judul = teks[bahasa][7];
    if (hasil > 0) info.text = judul + " " + teks[bahasa][2] + ": " + skor + "   " + teks[bahasa][1] + ": " + rekor() + "   (" + teks[bahasa][5] + ")";
    else info.text = teks[bahasa][0] + "   " + teks[bahasa][1] + ": " + rekor();
}

function rekor() {
    if (FlxG.save.data.tokoRekor == null) return 0;
    return FlxG.save.data.tokoRekor;
}

function buang(i) {
    var t = tetes[i];
    tetes.splice(i, 1);
    remove(t, true);
    t.destroy();
}

function mulai() {
    main = true;
    hasil = 0;
    tombolBahasa.visible = false;
    skor = 0;
    nyawa = 3;
    jeda = 0.5;
}

function selesai(menang:Bool) {
    main = false;
    while (tetes.length > 0) buang(tetes.length - 1);
    if (skor > rekor()) {
        FlxG.save.data.tokoRekor = skor;
        FlxG.save.flush();
    }
    if (menang) {
        hasil = 2;
        FlxG.sound.play(Paths.sound('titlepress'));
        FlxG.camera.flash(FlxColor.WHITE, 0.6);
    } else hasil = 1;

    // kembali ke pemandangan biasa, tekan A untuk main lagi
    tombolBahasa.visible = true;
    tulisMenu();
}
