local widget = require 'libs.coneui.components.widget'
local utils = require "libs.coneui.utils"

local frame = widget:extend("Frame")

frame.color = {0, 0, 0}

function frame:draw(x, y, w, h)
    do
        utils.draw_frame(
            x, y, w, h,
            self.color,
            self.round,
            self.border,
            self.border_color
        )
    end

    self.super.draw(self, x, y, w, h)
end

return frame