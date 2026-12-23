local love =  require("love")
local Button = require "/Assets/Button"
local Mouse = require "/Assets/Mouse"
local Page = require("/pages/Page")
local mousedisplay = Mouse()

function Loadgame()
    return{
        game = nil,
        backtoMenu = false,
        define = function(self,game)
            self.game = game
        end,
        draw = function()
        Page("Load Saved Game", love.graphics.newFont(40), nil, {0.1, 0.1, 0.1}, {1, 1, 1}):drawpage()
        mousedisplay:draw()
            mousedisplay:update()
        end --ends draw function


    }
end


return Loadgame