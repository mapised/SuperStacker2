local menori = require "libs.menori"
local types = menori.types
local vec4 = types.vec4
local vec2 = types.vec2

local leaderboard = require "src.network"
local coneui = require "libs.coneui"
local styles = require "libs.coneui.styles"

local HEADER_HEIGHT = 0.1
local ROW_HEIGHT = 0.09
local DIVIDER_X = 0.85

local function make_score_row(entry, index)
    local y = HEADER_HEIGHT + (index - 1) * ROW_HEIGHT

    return coneui.widget {
        position = vec4(0, y, 0, 0);
        size = vec4(1, ROW_HEIGHT, 0, 0);

        coneui.text {
            position = vec4(0, 0, 8, 0);
            size = vec4(DIVIDER_X, 1, -8, 0);
            text = tostring(entry.user or "");
            text_size = 30;
            color = styles.default.normal.text;
        };

        coneui.text {
            position = vec4(DIVIDER_X, 0, 8, 0);
            size = vec4(1 - DIVIDER_X, 1, -16, 0);
            text = tostring(entry.score or 0);
            text_size = 30;
            color = styles.default.normal.text;
        };
    }
end

return coneui.widget {
    on_enter = function()
        if not leaderboard.loaded then
            leaderboard.load()
        end

        local scores = leaderboard.get_scores()
        local container = coneui.current():find("background"):find("container"):find("score_frame")

        container:clear_children()

        if #scores == 0 then
            container:add(make_score_row({
                user = "No scores yet!";
                score = 0;
            }, 1))
        else
            for index, entry in ipairs(scores) do
                container:add(make_score_row(entry, index))
            end
        end
    end;

    coneui.frame {
        anchor_point = vec2(0.5, 0.5);
        position = vec4(0.5, 0.5, 0, 0);
        size = vec4(1, 1, -300, -200);
        border = 2;
        color = {0.2, 0.2, 0.2, 0};
        border_color = {0.564, 0.67, 0.709};
        name = "background";

        coneui.button {
            position = vec4(0.5, 1, 0, 10);
            anchor_point = vec2(0.5, 0);
            size = vec4(0, 0, 120, 60);
            text = "Exit";

            on_click = function()
                coneui.pop()
            end
        };

        coneui.widget {
            position = vec4(0, 0, 20, 20);
            size = vec4(1, 1, -40, -40);
            name = "container";

            -- score element
            coneui.widget {
                position = vec4(0, 0, 0, 0);
                size = vec4(1, 1, 0, 0);
                name = "score_frame";
            };

            -- dividers
            coneui.text {
                position = vec4(0, 0, 8, 0);
                size = vec4(DIVIDER_X, HEADER_HEIGHT, -8, 0);
                text = "Name";
                text_size = 30;
                color = styles.default.normal.text;
            };

            coneui.text {
                position = vec4(DIVIDER_X, 0, 8, 0);
                size = vec4(1 - DIVIDER_X, HEADER_HEIGHT, -16, 0);
                text = "Score";
                text_size = 30;
                color = styles.default.normal.text;
            };

            coneui.frame {
                position = vec4(0, HEADER_HEIGHT, 0, -1);
                size = vec4(1, 0, 0, 2);
                border = 0;
                color = styles.default.normal.border;
            };

            coneui.frame {
                position = vec4(DIVIDER_X, 0, -10, 0);
                size = vec4(0, 1, 2, 0);
                border = 0;
                color = styles.default.normal.border;
            };
        };
    }
}
