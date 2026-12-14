local utils = require "libs.coneui.utils"
local styles = require "libs.coneui.styles"
local widget = require 'libs.coneui.components.widget'

local button = widget:extend("button")

button.border = 3
button.style = "default"
button.state = "normal"
button.text_size = 25
button.text = "Hello World!"
button.x_align = "center"
button.y_align = "center"

function widget:update_state(x, y, w, h)
    local mx, my = love.mouse.getPosition()
    self.hovered = utils.contains(mx, my, x, y, w, h)

    if self.hovered then
        if self.pressed then
            self.state = "pressed"
        else
            self.state = "hover"
        end
    else
        self.state = self.toggle and "pressed" or "normal"
    end
end

function button:draw(x, y, w, h)
    self:update_state(x, y, w, h)
    
    do
        local style = styles[self.style]
        local pallete = style[self.state]

        utils.draw_frame(
            x, y, w, h,
            pallete.background,
            self.round,
            self.border,
            pallete.border
        )

        utils.draw_text(
            x, y, w, h,
            self.text,
            self.text_size,
            pallete.text,
            self.x_align,
            self.y_align
        )
    end

    self.super.draw(self, x, y, w, h)
end

function button:mousepressed()
    if self.hovered then
        self.pressed = true
        if self.on_click then
            self.on_click()
        end
    end
end

function button:mousereleased()
    self.pressed = false
end

return button