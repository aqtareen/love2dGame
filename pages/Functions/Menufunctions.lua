local love =  require("love")
local loadgame = require ("pages/loadgame")

local load = loadgame()
function Menufunction()
    return{
    continuegame = function(game)
        game.state.mainmenu = false
        game.state.running = true
    end,
    newgame = function(game)
        game.state.mainmenu = false
        game.state.running = true
        game.level.current = 1
        game.state.reset = true
    end,
    loadgame = function(game)
        load.define(game)
        load.draw(load)
    end

    } --object end
    end


return Menufunction