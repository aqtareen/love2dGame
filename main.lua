local love =  require("love")
local Cat = require "Cat"
local Menu = require "/pages/Menu"
local Mouse = require "/Assets/Mouse"
local Gamestate = require "/Gameflow/Gamestate"
math.randomseed(os.time())


local game = Gamestate()


local cat = Cat()
local menu = Menu(game)
game = menu.game
local mousedisplay = Mouse()

function love.load() --loads initial variables
love.mouse.setVisible(false)

end

function love.update(dt) --dt is delta time, does gameplay
    mousedisplay:update() 
    if (game.state.reset == true) then
        cat.reset(cat)
        game.state.reset = false
    end

    

    if not game.state.mainmenu and game.state.running then
        --temporary menu keyboard input
            if love.keyboard.isDown("escape") then
            game.state.mainmenu = true
            game.state.running = false
            menu.inMenu = true
            end 
        cat.move(cat, dt)
    end
end

function love.draw() --draws
    love.graphics.printf("FPS: "..tostring(love.timer.getFPS()), love.graphics.newFont(16), 10, love.graphics.getHeight() - 20, love.graphics.getWidth(), "left")
    mousedisplay:draw()
if not game.state.mainmenu and game.state.running then       
   cat.animate(cat)
elseif game.state.mainmenu then
    menu:drawMenu()
end




end