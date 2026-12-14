local utils = require "libs.coneui.utils"
local styles = require "libs.coneui.styles"
local button = require "libs.coneui.components.button"
local widget = require "libs.coneui.components.widget"
local resources = require "src.resources"

local checkbox = widget:extend("Checkbox")
checkbox:implement(button)

checkbox.border = 3
checkbox.style = "default"
checkbox.state = "normal"
checkbox.text_size = 25
checkbox.text = "Hello World!"

function checkbox:init(...)
    self.super.init(self, ...)

    do
        self.toggled = self.toggled or false
    end
end

function checkbox:draw(x, y, w, h)
    self:update_state(x, y, w, h)
    
    do
        local style = styles[self.style]
        local pallete = style[self.state]

        utils.draw_frame(
            x, y, h, h,
            pallete.background,
            self.round,
            self.border,
            pallete.border
        )

        utils.draw_text(
            x+(h*1.2), y, w-h, h,
            self.text,
            self.text_size,
            pallete.text,
            "left",
            "center"
        )

        if self.toggled then
            utils.draw_image(
                x, y, h, h,
                resources.sprites.checkbox,
                pallete.text
            )
        end
    end

    self.super.draw(self, x, y, w, h)
end

function checkbox:mousepressed()
    if self.hovered then
        self.toggled = not self.toggled
        
        if self.on_toggle then
            self.on_toggle(self.toggled)
        end
    end
end

return checkbox