local localization = require "src.localization"

local utils = {}
local fonts = {}
utils.scale = 1

function utils.get_coords(position, anchor_point, size, x, y, w, h)
    local scale = utils.scale

    local x, y, w, h =
        x + ((w * position.x) + (position.z * scale)),
        y + ((h * position.y) + (position.w * scale)),
        (w * size.x) + (size.z * scale),
        (h * size.y) + (size.w * scale)

    x = x - (w * anchor_point.x)
    y = y - (h * anchor_point.y)

    return x, y, w, h
end

function utils.draw_image(x, y, w, h, image, color)
    local sx, sy = w / image:getWidth(), h / image:getHeight()
    love.graphics.setColor(unpack(color))
    love.graphics.draw(image, x, y, 0, sx, sy)
    love.graphics.setColor(1, 1, 1, 1)
end

function utils.draw_frame(x, y, w, h, color, round, border, border_color)
    love.graphics.setColor(unpack(color))
    love.graphics.rectangle("fill", x, y, w, h, round or 0)

    if border and border > 0 then
        love.graphics.setColor(unpack(border_color))
        love.graphics.setLineWidth(border * utils.scale)
        love.graphics.rectangle("line", x, y, w, h, round or 0)
    end
end

function utils.draw_text(x, y, w, h, text, text_size, color, x_align, y_align)
    if not fonts[text_size] then
        fonts[text_size] = love.graphics.newFont("assets/Acme 9 Regular.ttf", math.ceil(text_size))
    end

    text = localization.localize(text)
    local font = fonts[text_size]
    local _, lines = font:getWrap(text, w / utils.scale)
    local line_height = font:getHeight() * utils.scale
    local total_height = #lines * line_height

    local oy = 0
    if y_align == "center" then
        oy = (h - total_height) / 2
    elseif y_align == "bottom" then
        oy = h - total_height
    end

    love.graphics.setFont(font)
    love.graphics.setColor(unpack(color))

    for i, line in ipairs(lines) do
        local line_width = font:getWidth(line) * utils.scale
        local ox = 0

        if x_align == "center" then
            ox = (w - line_width) / 2
        elseif x_align == "right" then
            ox = w - line_width
        end

        love.graphics.print(line, x + ox, y + oy + (i - 1) * line_height, 0, utils.scale, utils.scale)
    end

    love.graphics.setColor(1, 1, 1, 1)
end

function utils.contains(mx, my, x, y, w, h)
    if mx > x and mx < x + w then
        if my > y and my < y + h then
            return true
        end
    end

    return false
end

function utils.copy(value)
    if type(value) ~= 'table' then return value end
      local t = setmetatable({}, getmetatable(value))
      for k, v in pairs(value) do
        if k ~= "parent" then
            t[utils.copy(k)] = utils.copy(v)
        end
	end
      return t
end

return utils