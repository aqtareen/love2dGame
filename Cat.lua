local love = require("love")


function Cat()
    return {
        x = 0,
        y = 0,
        sprite = love.graphics.newImage("sprite/walk.png"),
        speed = 5,
        animation = {
            direction = "right",
            idle = true,
            frame = 1,
            max_frames =10,
            timer = 0.1
        },
        reset = function(self)
            self.x = 0
            self.y = 0
            self.animation.direction = "right"
            self.animation.idle = true
            self.animation.frame = 1
            self.animation.timer = 0.1
        end,
        move = function(self, dt)
            if love.keyboard.isDown("s") then
        self.animation.idle = false
        self.y = self.y + self.speed
    elseif love.keyboard.isDown("a") then
        self.animation.idle = false
        self.x = self.x - self.speed
        self.animation.direction = "left"
    elseif love.keyboard.isDown("d") then
        self.animation.idle = false
        self.x = self.x + self.speed
        self.animation.direction = "right"
    elseif love.keyboard.isDown("w") then
        self.animation.idle = false
        self.y = self.y - self.speed
    else
        self.animation.idle = true
        self.animation.frame = 1
    end
    if not self.animation.idle then
            self.animation.timer = self.animation.timer + dt

            if self.animation.timer > 0.2 then
                self.animation.timer = 0.1

                self.animation.frame = self.animation.frame +1

              if self.animation.frame > self.animation.max_frames then
                self.animation.frame = 1  
              end
            end
        end
        end,
        animate = function (self)
             love.graphics.scale(0.3)
    if self.animation.direction == "right" then
        love.graphics.draw(self.sprite, quads[self.animation.frame], self.x, self.y)
    else
        love.graphics.draw(self.sprite, quads[self.animation.frame], self.x, self.y, 0 , -1 , 1, QUAD_WIDTH, 0)
    end
        end
    }
end


return Cat