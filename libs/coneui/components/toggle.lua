local widget = require 'libs.coneui.components.widget'
local utils = require "libs.coneui.utils"
local button = require "libs.coneui.components.button"
local types = require "libs.types"
local vec4 = types.vec4

local toggle_group = widget:extend("Text")

toggle_group.border = 3
toggle_group.style = "default"
toggle_group.state = "normal"
toggle_group.text_size = 25
toggle_group.text = "Hello World!"

function toggle_group:init(...)
    self.super.init(self, ...)

    local button_width = 1 / #self.options

    for index, option_name in pairs(self.options) do
        if option_name == self.value then
            self.value = index
        end

        self:add(button {
            position = vec4((index - 1) * button_width, 0.5, 0, 0);
            size = vec4(button_width, 0.5, -10, 0);
            border = self.border;
            style = self.style;
            state = self.state;
            text_size = self.text_size;
            toggle = (self.value == index);
            name = index;
            text = option_name;

            on_click = function()
                local previous_button = self:find(self.value)
                if previous_button then
                    previous_button.toggle = false
                end

                local selected_button = self:find(index)
                if selected_button then
                    selected_button.toggle = true
                    self.value = index

                    if self.on_change then
                        self.on_change(self.options[self.value])
                    end
                end
            end
        })
    end
end

function toggle_group:draw(x, y, w, h)
    utils.draw_text(
        x, y, w, h / 2,
        self.text,
        self.text_size,
        { 0.408, 0.408, 0.408 }
    )

    self.super.draw(self, x, y, w, h)
end

return toggle_group