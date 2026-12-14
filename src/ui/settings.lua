local menori = require 'libs.menori'
local types = menori.types
local vec4 = types.vec4
local vec2 = types.vec2

local coneui = require "libs.coneui"
local settings = require "src.settings"

local button_width = 1/2
local button_height = 1/14

local function create_settings(items)
    local buttons = {
        position = vec4(0.5, 0.5, 0, 0);
        anchor_point = vec2(0.5, 0.5);
        size = vec4(1, 1, -20, -20);
    }

    local x, y = 0, 0

    for i, data in ipairs(items) do
        local type, key, text = unpack(data)
        local height = ((type == "slider" or type == "toggle_group") and button_height * 2) or button_height

        if y + height > 1 then
            x, y = x + button_width, 0
        end

        local key = key
        local props = {
            position = vec4(x, y, 10, 10),
            anchor_point = vec2(0, 0),
            size = vec4(button_width, height, -20, -20),
            text = text,
        }

        if type == "checkbox" then
            props.toggled = settings.get(key)
            props.on_toggle = function(value)
                settings.set(key, value)
            end

            table.insert(buttons, coneui.checkbox(props))
        else
            props.value = settings.get(key)
            props.on_change = function(value)
                settings.set(key, value)
            end

            if type == "slider" then
                table.insert(buttons, coneui.slider(props))
            elseif type == "toggle_group" then
                props.options = data[4]
                table.insert(buttons, coneui.toggle_group(props))
            end
        end

        y = y + height + 0.025
    end

    return coneui.widget(buttons)
end

return coneui.widget {
    coneui.frame {
        anchor_point = vec2(0.5, 0.5);
        position = vec4(0.5, 0.5, 0, 0);
        size = vec4(1, 1, -300, -200);
        border = 2;
        color = {0.2, 0.2, 0.2, 0};
        border_color = {0.564, 0.67, 0.709};

        coneui.button {
            position = vec4(0.5, 1, 0, 10);
            anchor_point = vec2(0.5, 0);
            size = vec4(0, 0, 120, 60);
            text = "Exit";
            text_size = 25;

            on_click = function()
                coneui.pop()
            end
        };

        create_settings {
            {"toggle_group", "language", "Localization", {"en", "es", "fr"}},
            {"slider", "camera_sensitivity", "Camera Sensitivity"},
            {"checkbox", "fullscreen", "Fullscreen"},
            {"slider", "volume", "Master Volume"},
            {"checkbox", "touchscreen", "Enable Touchscreen Controls"},
            {"slider", "music_volume", "Music Volume"},
            {"slider", "sfx_volume", "Sound Effects Volume"},
            {"checkbox", "show_fps", "Show FPS"},
            {"checkbox", "camera_rotation", "Camera Auto Rotates"},
        }
    };
}
