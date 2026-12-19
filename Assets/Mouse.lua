local love =  require("love")



function Mouse()
    return {
        x = 0,
        y = 0,
        sprite = love.graphics.newImage("sprite/cursor/cursor-pointer-8.png"),
        update = function(self)
            self.x, self.y = love.mouse.getPosition()
        end,
        draw = function(self)
            love.graphics.draw(self.sprite, self.x, self.y)
        end
    }
end


return Mouse