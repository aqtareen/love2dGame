local love =  require("love")
local Cat = require "Cat"
local Menu = require "/pages/Menu"
local Gamestate = require "/Gameflow/Gamestate"
local Pause = require "/pages/Pause"

math.randomseed(os.time())


local game = Gamestate()


local cat = Cat()
local menu = Menu(game)
local pause = Pause(game)
game = menu.game

function love.load() --loads initial variables
love.mouse.setVisible(false)

end

function love.update(dt) --dt is delta time, does gameplay
    if (game.state.reset == true) then
        cat.reset(cat)
        game.state.reset = false
    end

    

    if not game.state.mainmenu and game.state.running then
        --temporary menu keyboard input
            if love.keyboard.isDown("escape") then
            game.state.paused = true
            game.state.running = false
            pause.inPause = true
            end 
        cat.move(cat, dt)
    end
end

function love.draw() --draws
    love.graphics.printf("FPS: "..tostring(love.timer.getFPS()), love.graphics.newFont(16), 10, love.graphics.getHeight() - 20, love.graphics.getWidth(), "left")
if not game.state.mainmenu and game.state.running then       
   cat.animate(cat)
elseif game.state.mainmenu then
    menu:drawMenu()
elseif game.state.paused then
    pause:drawPause()
end




end