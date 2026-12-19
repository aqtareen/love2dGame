local love =  require("love")
local Cat = require("Cat")
math.randomseed(os.time())

local game = {
    state = {
        menu = true,
        paused = false,
        running = false,
        ended = false,
    }
}

local mousedisplay = {
    x = 0,
    y = 0,
    sprite = love.graphics.newImage("sprite/cursor/cursor-pointer-8.png")
}

local cat = Cat()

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
if love.keyboard.isDown("return") then
        game.state.menu = false
    end
    mousedisplay.x, mousedisplay.y = love.mouse.getPosition()
    if love.keyboard.isDown("s") then
        cat.animation.idle = false
        cat.y = cat.y + cat.speed
    elseif love.keyboard.isDown("a") then
        cat.animation.idle = false
        cat.x = cat.x - cat.speed
        cat.animation.direction = "left"
    elseif love.keyboard.isDown("d") then
        cat.animation.idle = false
        cat.x = cat.x + cat.speed
        cat.animation.direction = "right"
    elseif love.keyboard.isDown("w") then
        cat.animation.idle = false
        cat.y = cat.y - cat.speed
    else
        cat.animation.idle = true
        cat.animation.frame = 1
    end
    if not cat.animation.idle then
            cat.animation.timer = cat.animation.timer + dt

            if cat.animation.timer > 0.2 then
                cat.animation.timer = 0.1

                cat.animation.frame = cat.animation.frame +1

              if cat.animation.frame > cat.animation.max_frames then
                cat.animation.frame = 1  
              end
            end
        end
end

function love.draw() --draws
    love.graphics.printf("FPS: "..tostring(love.timer.getFPS()), love.graphics.newFont(16), 10, love.graphics.getHeight() - 20, love.graphics.getWidth(), "left")
    love.graphics.draw(mousedisplay.sprite, mousedisplay.x, mousedisplay.y)

if not game.state.menu then       
    love.graphics.scale(0.3)
    if cat.animation.direction == "right" then
        love.graphics.draw(cat.sprite, quads[cat.animation.frame], cat.x, cat.y)
    else
        love.graphics.draw(cat.sprite, quads[cat.animation.frame], cat.x, cat.y, 0 , -1 , 1, QUAD_WIDTH, 0)
    end
else
    love.graphics.printf("Press Enter to Start", love.graphics.newFont(32), 0, love.graphics.getHeight()/2, love.graphics.getWidth(), "center")
end





end