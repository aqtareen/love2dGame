local love =  require("love")
local loadgame = require ("pages/Loadgame")
local settings = require ("pages/Settings")
local levelselect = require ("pages/Levelselect")


local load = loadgame()
local setting = settings()
local levelselect = levelselect()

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
    end,
    settingpage = function(game)
        setting.define(game)
        setting.draw(setting)
    end,
    levelselectpage = function(game)
        levelselect.define(game)
        levelselect.draw(levelselect)
    end
    } --object end
    end


return Menufunction