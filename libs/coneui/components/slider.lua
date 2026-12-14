local utils = require "libs.coneui.utils"
local styles = require "libs.coneui.styles"
local button = require "libs.coneui.components.button"
local widget = require "libs.coneui.components.widget"

local slider = widget:extend("Slider")
slider:implement(button)

slider.border = 3
slider.style = "default"
slider.state = "normal"
slider.text_size = 25
slider.text = "Hello World!"

function slider:init(...)
    self.super.init(self, ...)

    do
        self.value = self.value or 0
    end
end

local function clamp(value, min_value, max_value)
    return math.max(min_value, math.min(value, max_value))
end

function slider:draw(x, y, w, h)
    self:update_state(x, y, w, h)

    local track_width = math.max(0, w - h)

    if self.pressed and track_width > 0 then
        local mouse_x = love.mouse.getX()
        local value = clamp((mouse_x - x) / track_width, 0, 1)

        do
            self.value = clamp(math.floor(value / 0.05 + 0.5) * 0.05, 0, 1)

            if self.on_change then
                self.on_change(self.value)
            end
        end
    end

    local style = styles[self.style]
    local palette = style[self.state]
    local track_y = y + h / 2
    local track_h = h / 2

    utils.draw_frame(
        x, track_y, track_width, track_h,
        palette.background,
        self.round,
        self.border,
        palette.border
    )

    local fill_width = track_width * clamp(self.value, 0, 1)
    if fill_width > 0 then
        utils.draw_frame(
            x, track_y, fill_width, track_h,
            palette.text,
            self.round
        )
    end

    utils.draw_text(
        x, y, w, h / 2,
        self.text,
        self.text_size,
        palette.text
    )

    utils.draw_text(
        x + track_width, track_y, w - track_width, track_h,
        string.format("%.2f", self.value),
        self.text_size,
        palette.text,
        "center",
        "center"
    )

    self.super.draw(self, x, y, w, h)
end

return slider