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
    --1626x1896
    SPRITE_WIDTH = 1626
    SPRITE_HEIGHT =1896
    QUAD_WIDTH  = 542 
    QUAD_HEIGHT  = 474
    local k = 1
    _G.quads = {}
        for i = 1, 3 do
            for j= 1,3 do
                quads[k] = love.graphics.newQuad(QUAD_WIDTH * (j-1),QUAD_HEIGHT * (i-1), QUAD_WIDTH, QUAD_HEIGHT, SPRITE_WIDTH, SPRITE_HEIGHT)
                k= k+1
            end
    end
quads[10] = love.graphics.newQuad(0,1422,QUAD_WIDTH,QUAD_HEIGHT,SPRITE_WIDTH,SPRITE_HEIGHT)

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
            end 
        cat.move(cat, dt)
    end
end

function love.draw() --draws
    love.graphics.printf("FPS: "..tostring(love.timer.getFPS()), love.graphics.newFont(16), 10, love.graphics.getHeight() - 20, love.graphics.getWidth(), "left")
    mousedisplay:draw()
if not game.state.mainmenu and game.state.running then       
   cat.animate(cat)
else
    menu:drawMenu()
end




end