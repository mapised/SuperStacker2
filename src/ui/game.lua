local menori = require 'libs.menori'
local resources = require 'src.resources'
local types = menori.types
local vec4 = types.vec4
local vec2 = types.vec2

local coneui = require "libs.coneui"

local function create_bindings(items)
    local bindings = {
        position = vec4(0, 1, 20, -20);
        anchor_point = vec2(0, 1);
        size = vec4(0, 0, 80, 80);
    }

    for i, data in pairs(items) do
        local icon, hint = unpack(data)

        table.insert(bindings, coneui.widget {
            size = vec4(1, 1, 0, 0);
            position = vec4(0, -(i-1) * 1.1, 0, 0);

            coneui.image {
                size = vec4(1, 1, 0, 0);
                image = icon;
                color = {0, 0, 0};
            };

            coneui.text {
                position = vec4(1, 0, 10, 0);
                size = vec4(5, 1, 0, 0);
                color = {0, 0, 0};
                text = hint;
                text_size = 30;
            }
        })
    end

    return coneui.widget(bindings)
end

return coneui.widget {
    -- Score
    coneui.text {
        size = vec4(1, 0.2, 0, 0);
        name = "score";
        x_align = "center";
        text = "0";
        text_size = 100;
        color = {0, 0, 0};
    };

    coneui.button {
        position = vec4(0, 0, 20, 20);
        size = vec4(0, 0, 120, 60);
        text = "Exit";
        text_size = 25;

        on_click = function()
            menori.SceneManager.pop()
            coneui.pop()
        end
    };

    coneui.button {
        position = vec4(0, 0, 140, 20);
        size = vec4(0, 0, 180, 60);
        text = "Settings";
        text_size = 25;

        on_click = function()
            coneui.push("Settings")
        end
    };

    create_bindings {
        {resources.sprites.inputs.scroll, "Zoom in/out"},
        {resources.sprites.inputs.move, "Rotate camera"},
        {resources.sprites.inputs.w, "Drop cone"}
    }
}