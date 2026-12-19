local love =  require("love")
local Button = require "/Assets/Button"
local Mouse = require "/Assets/Mouse"


local mousedisplay = Mouse()

function Menu()
        return {
        title = "Meow nd Woof",
        options = {
            "Continue (WIP)",
            "New Game",
            "Load Saved Game (WIP)",
            "Settings (WIP)",
            "Level Select (WIP)",
            "Quit"
        },
        selected_option = 0, -- 0 means no selected option, the rest mean the index of the selected option
        font = love.graphics.newFont(20),
        titlefont = love.graphics.newFont(40),

        drawMenu = function(self)
            love.graphics.setColor(0.1, 0.1, 0.1)
            love.graphics.rectangle("fill", 0, 0, love.graphics.getWidth(), love.graphics.getHeight())
            love.graphics.setColor(1, 1, 1)
            mousedisplay:draw()
            mousedisplay:update()
            love.graphics.setFont(self.titlefont)
            love.graphics.printf(self.title, 0, 50, love.graphics.getWidth(), "left")
            love.graphics.setFont(self.font)
            y = 150
            for i, option in ipairs(self.options) do
                y = y + 50
                if i == self.selected_option then
                    love.graphics.setColor(1, 0, 0)
                else
                    love.graphics.setColor(1, 1, 1)
                end

                Button(20, y, 200, 40, option, 0, {1, 1, 1, 1}, false):draw()

        end
    end

    }

end

return Menu