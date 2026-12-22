local love = require("love")

function Gamestate()
    return{
        state  = {
            mainmenu = true,
            paused = false,
            running = false,
            ended = false,
        }
}
end


return Gamestate