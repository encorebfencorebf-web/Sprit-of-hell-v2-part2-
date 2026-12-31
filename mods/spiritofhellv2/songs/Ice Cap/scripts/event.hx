var hud = importScript("data/scripts/hud");

var d = new CustomShader('hi');

function postCreate() {

        if (Options.gameplayShaders) {
            camGame.addShader(d);
            camHUD.addShader(d);
        }
}