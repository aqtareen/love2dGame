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
        }
    }
end


return Cat