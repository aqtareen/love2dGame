local love =  require("love")

function Button(x,y,width,height,text,font,padding,colour,box)
    return{
        button_x = x,
        button_y = y,
        button_width = width,
        button_height = height,
        text = text,
        font = font or love.graphics.getFont(),
        padding = padding, 
        colour = colour or {1,1,1,1},
        box = box or false,
        draw = function(self)
            love.graphics.setFont(self.font)
            love.graphics.setColor(self.colour)
            if self.box then
                love.graphics.rectangle("line", self.button_x, self.button_y, self.button_width, self.button_height)
            end
            love.graphics.printf(self.text, self.button_x + self.padding, self.button_y + self.padding, self.button_width - 2 * self.padding, "center")
        end
    }
end


return Button