local love = require("love")

function Gamestate()
    return{
        state  = {
            mainmenu = true,
            paused = false,
            running = false,
            reset = false, -- press new game
            ended = false, --used for level ends
        },
        level = {
            current = 1,
            max = 5,
        }

}
end


return Gamestate