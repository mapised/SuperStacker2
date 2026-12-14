local menori = require 'libs.menori'
local types = menori.types
local vec4 = types.vec4
local vec2 = types.vec2

local coneui = require "libs.coneui"

local function create_buttons(items, position, anchor_point, size)
    local buttons = {
        position = position or vec4(0.5, 0.5, 0, 0);
        anchor_point = anchor_point or vec2(0.5, 0.5);
        size = size or vec4(0, 0, 300, 80);
    }

    for i, data in ipairs(items) do
        local name, on_click = unpack(data)

        table.insert(buttons, coneui.button {
            size = vec4(1, 1, 0, 0);
            position = vec4(0, (i-math.ceil(#items/2))*1.3, 0, 0);
            text = name;
            text_size = 25;

            on_click = on_click
        })
    end

    return coneui.widget(buttons)
end

return coneui.widget {
    coneui.text {
        size = vec4(1, 0.4, 0, 0);
        x_align = "center";
        text = "Super Stacker 2";
        text_size = 100;
    },

    coneui.text {
        size = vec4(1,0, 0, 30);
        anchor_point = vec2(0, 1);
        position = vec4(0, 1, 10, -60);
        text = "Made by Aiden - v0.0.0";
        text_size = 25;
    },

    coneui.text {
        size = vec4(1,0, 0, 30);
        anchor_point = vec2(0, 1);
        position = vec4(0, 1, 10, -10);
        text = "All Cone Stacker Rights belong to Gavin P.";
        text_size = 25;
    },


    create_buttons {
        {
            "Play",
            function()
                menori.SceneManager.push("Classic")
                coneui.push("Game")
            end
        },
        {
            "Leaderboard",
            function()
                coneui.push("Leaderboard")
            end
        },
        {
            "Settings",
            function()
                coneui.push("Settings")
            end
        },
        {
            "Exit",
            function()
                love.event.quit()
            end
        },
    }
}