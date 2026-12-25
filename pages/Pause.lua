local love = require("love")
local Mouse = require "/Assets/Mouse"
local Page = require("/pages/Page")
local mousedisplay = Mouse()



function Pause(game)
    return{
        game = game,
        options = {
            "Resume",
            "Settings",
            "Exit to Menu",
            "Exit to Desktop"
        },
        Page = Page("Paws",love.graphics.newFont(40),nil),
        selected_option = 0,
        inPause = true,
        drawPause = function(self)
            if self.inPause then
                self.Page:drawpage()
                y = 100
                for i, option in ipairs(self.options) do 
                    y = y + 80
                    if mousedisplay.x > 20 and mousedisplay.x < 220 and mousedisplay.y > y and mousedisplay.y < y + 40 then
                        self.selected_option = i
                    end
                    local _, word_count = option:gsub("%S+", "")
                    local colour = {1, 1, 1, 1}
                    if i==self.selected_option then
                        colour = {1, 0, 0, 1}
                    end
                     if (word_count > 2) then
                    Button(20, y, 200, 80, option, love.graphics.newFont(32), 0, colour, false):draw()
                        y =y+40
                else
                    Button(20, y, 200, 40, option, love.graphics.newFont(32), 0, colour, false):draw()
                end

                 if love.mouse.isDown(1) and self.selected_option ~= 0 then
                self.inPause = false
                self:selectPage()
                 end
                    end
                    if self.inPause then
                self.selected_option = 0
                    end
            mousedisplay:draw()
            mousedisplay:update() 
        else
            self.selectPage()
        end
            end, --draw function ends
            selectPage = function(self)
            end --select page ends
            
    }
end --object ends

return Pause