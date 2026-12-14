local widget = require 'libs.coneui.components.widget'
local utils = require "libs.coneui.utils"

local text = widget:extend("Text")

text.color = {0, 0, 0}
text.text_size = 25
text.text = "Hello World!"
text.x_align = "left"
text.y_align = "center"

function text:draw(x, y, w, h)
   do
        utils.draw_text(
            x, y, w, h,
            self.text,
            self.text_size,
            self.color,
            self.x_align,
            self.y_align
        )
   end

    self.super.draw(self, x, y, w, h)
end

return text