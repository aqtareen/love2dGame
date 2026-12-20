local love = require("love")

function Page(title, titlefont, font, bg_image, bg_colour,font_colour)
    return {
        title = title,
        titlefont = titlefont,
        font = font,
        bg_image = bg_image,
        bg_colour = bg_colour,
        font_colour = font_colour,
        drawpage = function(self)
            love.graphics.setColor(self.bg_colour)
            love.graphics.rectangle("fill", 0, 0, love.graphics.getWidth(), love.graphics.getHeight())
            if self.bg_colour then
                love.graphics.setColor(self.bg_colour)
            end
            if self.bg_image then
                love.graphics.draw(self.bg_image, 0, 0)
            end
            love.graphics.setColor(self.font_colour)
            love.graphics.setFont(self.titlefont)
            love.graphics.printf(self.title, 0, 50, love.graphics.getWidth(), "center")
        end

    }
end


    return Page