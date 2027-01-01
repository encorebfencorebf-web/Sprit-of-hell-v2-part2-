var d = new CustomShader('ntscc');
function postCreate(){


        camGame.addShader(d);
        camHUD.addShader(d);
}
var time:Float = 0;
function update(elapsed){
    time += elapsed;
    d.iTime = time;

    
}