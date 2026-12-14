local menori = require 'libs.menori'
local types = menori.types
local vec3 = types.vec3

local resources = require "src.resources"
local placer = menori.class("Placer")

function placer:init(owner)
    self.owner = owner
    self.direction = -1
    self.speed = 1

    do
        self:construct()
    end
end

function placer:construct(cone)
    self.placer = cone or resources.models.cone:clone()
    self.owner.root_node:attach(self.placer)

    if self.owner.stack then
        self.placer:set_position(0, self.owner.stack:get_height() + 2.5, 0)
    end
end

function placer:update(dt)
    local x = self.placer.position.x + (self.direction * self.speed * dt * 4)
    
    if math.abs(x) > 2 then
        if x > 0 then
            self.direction = -1
        else
            self.direction = 1
        end
    end

    self.placer:set_position(vec3(x, self.placer.position.y, 0))
end

function placer:place()
    do
        local conedrop = resources.sounds.conedrop:clone()
        conedrop:setPitch(1 + ((math.random()-0.5) * 0.2))
        conedrop:play()
    end

    self.owner.root_node:detach(self.placer)
    self.owner.stack:add_cone(self.placer, true)
    self.speed = math.min(3.5, self.speed + 0.15)
    self:construct()
end

function placer:get_accuracy()
    return (1 - (math.abs(self.placer.position.x) / 2)) * 100
end

return placer