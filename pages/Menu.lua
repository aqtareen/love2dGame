local love =  require("love")
local Button = require "/Assets/Button"
local Mouse = require "/Assets/Mouse"
local Page = require("/pages/Page")
local Gamestate = require "/Gameflow/Gamestate"
local mousedisplay = Mouse()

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

        drawMenu = function(self)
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
                self:selectPage()
            end  
        end
            self.selected_option = 0
            mousedisplay:draw()
            mousedisplay:update()  -- mouse being updated
        end, --ends drawmenu function
        selectPage = function(self)
            if self.selected_option == 1 then
                -- Continue
                self.game.state.mainmenu = false
                self.game.state.running = true
            elseif self.selected_option == 2 then
                -- New Game
                self.game.state.mainmenu = false
                self.game.state.running = true
                self.game.level.current = 1
                self.game.state.reset = true
            elseif self.selected_option == 3 then
                -- Load Saved Game
                Page("Load Saved Game", love.graphics.newFont(40), nil, {0.1, 0.1, 0.1}, {1, 1, 1}):drawpage()
            elseif self.selected_option == 4 then
                -- Settings
                Page("Settings", love.graphics.newFont(40), nil, {0.1, 0.1, 0.1}, {1, 1, 1}):drawpage()
            elseif self.selected_option == 5 then
                -- Level Select
                Page("Level Select", love.graphics.newFont(40), nil, {0.1, 0.1, 0.1}, {1, 1, 1}):drawpage()
            elseif self.selected_option == 6 then
                -- Quit
                love.event.quit()
            end
        end
        

    


}
end

return Menu