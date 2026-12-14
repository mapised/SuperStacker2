local resources = require "src.resources"
local world = require "src.scenes.world"

local title = world:extend('Classic')

function title:on_enter()
    self.super.init(self)

    self.stack = world.stack(self)
    self.placer = world.placer(self)
    self.root_node:attach(resources.models.platform)
end

function title:update(dt)
    self.super.update(self, dt)
    self.stack:update(dt) self.placer:update(dt)
end

function title:on_exit()
    self = nil
end

return title
