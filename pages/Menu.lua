local love =  require("love")
local Button = require "/Assets/Button"
local Mouse = require "/Assets/Mouse"
local Page = require("/pages/Page")
local Menufunctions = require("/pages/Functions/Menufunctions")
local mousedisplay = Mouse()

local menufunc = Menufunctions()

function Menu(game)
        return {
            game = game,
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
        inMenu = true,
        drawMenu = function(self)
            if self.inMenu then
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
                    y=y+40
                else
                    Button(20, y, 200, 40, option, love.graphics.newFont(32), 0, colour, false):draw()
                end

            if love.mouse.isDown(1) and self.selected_option ~= 0 then
                self.inMenu = false
                self:selectPage()

            end  
        end
        if self.inMenu then
            self.selected_option = 0
        end
            mousedisplay:draw()
            mousedisplay:update()  -- mouse being updated
else
    self:selectPage()
end --ends whole if
        end, --ends drawmenu function
        selectPage = function(self)
            if self.selected_option == 1 then
                menufunc.continuegame(game)
            elseif self.selected_option == 2 then
                menufunc.newgame(game)
            elseif self.selected_option == 3 then
                menufunc.loadgame(game)
            elseif self.selected_option == 4 then
                Page("Settings", love.graphics.newFont(40), nil, {0.1, 0.1, 0.1}, {1, 1, 1}):drawpage()
            elseif self.selected_option == 5 then
                Page("Level Select", love.graphics.newFont(40), nil, {0.1, 0.1, 0.1}, {1, 1, 1}):drawpage()
            elseif self.selected_option == 6 then
                love.event.quit()
            end
        end
        

    


}
end

return Menu