var oldTv = new CustomShader('vhs');
var d = new CustomShader('ntscc');
function postCreate(){


        camGame.addShader(d);
        camHUD.addShader(d);
        //camGame.addShader(oldTv);
        //camHUD.addShader(oldTv);
}
var time:Float = 0;
function update(elapsed){
    time += elapsed;
    d.iTime = time;

    
}