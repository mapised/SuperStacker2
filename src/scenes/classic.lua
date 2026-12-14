local menori = require 'libs.menori'
local types = menori.types
local ml_utils = types.utils

local coneui = require "libs.coneui"
local resources = require "src.resources"
local settings = require "src.settings"
local world = require "src.scenes.world"

local classic = world:extend('Classic')

function classic:on_enter()
    self.super.init(self)

    self.messages = {}
    self.score = 0
    self.camera_y = 0
    self.speed = 1

    do
        self.stack = world.stack(self)
        self.placer = world.placer(self)
        self.root_node:attach(resources.models.platform)
    end
end

function classic:on_exit()
    self = nil
end

function classic:update(dt)
    self.super.update(self, dt)
    self.stack:update(dt) self.placer:update(dt)

    self.camera_y = ml_utils.lerp(self.camera_y, self.stack:get_height() + 1.5, dt * 3)
end

function classic:draw(dt)
    self.super.draw(self)

    if #self.messages > 0 then
        for _, message in pairs(self.messages) do
            message.tween:update(dt)
        end
    end
end

function classic:on_input()
    if self.placer:get_accuracy() > 50 then
        self.placer:place()

        do
            self.score = self.score + 1
            if coneui.current():find("score") then
                coneui.current():find("score").text = tostring(self.score)
            end
        end
    end
end

function classic:keypressed(key)
    if key == "space" or key == "w" or key == "up" then
        self:on_input()
    end
end

function classic:mousepressed()
    if settings.get "touchscreen" then
        self:on_input()
    end
end

return classic
