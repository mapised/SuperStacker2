local widget = require 'libs.coneui.components.widget'
local utils  = require 'libs.coneui.utils'

local image = widget:extend("Image")

image.color = {1, 1, 1}

function image:draw(x, y, w, h)
    if self.image then 
        utils.draw_image(
            x, y, w, h,
            self.image,
            self.color
        )
    end

    self.super.draw(self, x, y, w, h)
end

return image