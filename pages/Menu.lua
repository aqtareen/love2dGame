local love =  require("love")
local Button = require "/Assets/Button"
local Mouse = require "/Assets/Mouse"
local Page = require("/pages/Page")

local mousedisplay = Mouse()

function Menu()
        return {
        options = {
            "Continue (WIP)",
            "New Game",
            "Load Saved Game (WIP)",
            "Settings (WIP)",
            "Level Select (WIP)",
            "Quit"
        },
        Page = Page("Meow nd Woof", love.graphics.newFont(40), love.graphics.newFont(20), nil, {0.1, 0.1, 0.1}, {1, 1, 1}),
        selected_option = 0, -- 0 means no selected option, the rest mean the index of the selected option

        drawMenu = function(self)
            self.Page:drawpage()
            mousedisplay:draw()
            mousedisplay:update()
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