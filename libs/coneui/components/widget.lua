local class = require "libs.class"
local types = require "libs.types"
local utils = require "libs.coneui.utils"

local vec4   = types.vec4
local vec2   = types.vec2

local widget = class("Widget")

widget.position = vec4(0, 0, 0, 0)
widget.anchor_point = vec4(0, 0)
widget.size = vec4(0, 0)

function widget:init(t)
    self.children = {}
    self.parent = nil
    self.visible = true

    for i, v in pairs(t) do
        if type(i) == "number" then
            if type(v) ~= "table" then
                table.insert(self, v)
            end
        else
            self[i] = v
        end

        if type(v) == "table" and v.draw then
            self:add(v)
        end
    end
end

function widget:draw(x, y, w, h)
    love.graphics.setColor(1, 1, 1, 1)
    if not self.visible then return end;

    for _, child in pairs(self.children) do
        child:draw(
            utils.get_coords(
                child.position,
                child.anchor_point,
                child.size,
                x, y, w, h
            )
        )
    end
end

function widget:add(component)
    component.parent = self
    table.insert(self.children, component)

    return self
end

function widget:remove(self, component)
    for index, child in ipairs(self.children) do
        if child == component then
            table.remove(self.children, index)
        end
    end

    return self
end

function widget:find(name)
    for _, child in pairs(self.children)  do
        if child.name == name then
            return child
        end
    end
end

function widget:clear_children()
    for index, child in ipairs(self.children) do
        self.children[index] = nil
        child = nil
    end
end

return widget