local love =  require("love")
local Button = require "/Assets/Button"
local Mouse = require "/Assets/Mouse"
local Page = require("/pages/Page")

local mousedisplay = Mouse()

function Menu()
        return {
        options = {
            "Continue",
            "New Game",
            "Load Saved Game",
            "Settings",
            "Level Select",
            "Quit"
        },
        Page = Page("Meow nd Woof",love.graphics.newFont(40), nil, {0.1, 0.1, 0.1}, {1, 1, 1}),
        selected_option = 0, -- 0 means no selected option, the rest mean the index of the selected option

        drawMenu = function(self)
            self.Page:drawpage()
            y = 100
            for i, option in ipairs(self.options) do
                y = y + 80
                if i == self.selected_option then
                    love.graphics.setColor(1, 0, 0)
                else
                    love.graphics.setColor(1, 1, 1)
                end
                local _, word_count = option:gsub("%S+", "")
                if (word_count > 2) then
                    Button(20, y, 200, 80, option, love.graphics.newFont(32), 0, {1, 1, 1, 1}, false):draw()
                    y=y+40
                else
                    Button(20, y, 200, 40, option, love.graphics.newFont(32), 0, {1, 1, 1, 1}, false):draw()
                end
               
            mousedisplay:draw()
            mousedisplay:update()  -- mouse being updated
        end
    end

    }

end

return Menu