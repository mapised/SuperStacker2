local menori = require 'libs.menori'
local types = menori.types
local vec3 = types.vec3

local tween = require "libs.tween"
local resources = require "src.resources"

local stack = menori.class("Stack")

function stack:init(owner, name)
    self.owner = owner
    self.tweens = {}
    self.stack = menori.Node()
    self.owner.root_node:attach(self.stack)

    do
        self:add_cone(resources.models.cone:clone())
    end
end

function stack:update(dt)
    for index, tween in pairs(self.tweens) do
        local tween, cone = unpack(tween)
        
        if tween.clock <= 0.5 then
            tween:update(dt)
            cone._transform_flag = true
        else
            table.remove(self.tweens, index)
        end
    end
end

function stack:add_cone(cone, tweens)
    local length = self:get_length()
    
    if cone then
        self.stack:attach(cone)
        cone.name = "Cone" .. length

        if tweens then
            table.insert(self.tweens,{
                tween.new(0.5, cone.position, {y = self:get_height()}, tween.easing.outBounce),
                cone
            })
            cone:set_position(vec3(0, self:get_height() + 0.25, 0))
        else
            cone:set_position(vec3(0, self:get_height(), 0))
        end
    end
end

function stack:remove_cones(amount)
	for i = #self.children, #self.children - amount, -1 do
		self.children[i].parent = nil
		self.children[i] = nil
	end
end

function stack:get_length()
    return (self.stack:children_count()-1)
end

function stack:get_height()
    return self:get_length() * 0.45
end

return stack