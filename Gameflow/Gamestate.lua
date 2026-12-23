local love = require("love")

function Gamestate()
    return{
        state  = {
            mainmenu = true,
            paused = false,
            running = false,
            reset = false,
            ended = false,
        },
        level = {
            current = 1,
            max = 5,
        }

}
end


return Gamestate