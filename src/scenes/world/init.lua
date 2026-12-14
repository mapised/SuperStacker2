local menori = require 'libs.menori'
local settings = require 'src.settings'
local types = menori.types
local vec3 = types.vec3
local quat = types.quat
local ml_utils = types.utils

local scene = menori.Scene:extend('World')
scene.placer = require((...) .. ".placer")
scene.stack = require((...) .. ".stack")

function scene:init()
	scene.super.init(self)

	local w, h = love.graphics.getDimensions()
	self.camera = menori.PerspectiveCamera(60, w/h, 0.5, 1024)
	self.environment = menori.Environment(self.camera)
	self.root_node = menori.Node()

	self.x_angle = 0
	self.y_angle = -20
	self.view_scale = 8
end

function scene:update(dt)
	self:update_camera()
	self:update_nodes(self.root_node, self.environment)

	if settings.get "camera_rotation" and not love.mouse.isDown(2) then
        self.x_angle = self.x_angle + (dt * 20)
    end
end

function scene:render()
	love.graphics.clear(0.78, 0.78, 0.78)

	self:render_nodes(self.root_node, self.environment, {
		node_sort_comp = menori.Scene.alpha_mode_comp
	})
end

function scene:update_camera()
	local v = vec3(0.5, self.camera_y or 0, 0.5)
	self.camera.center = v
	self.camera.eye = quat.from_euler_angles(0, math.rad(self.x_angle), math.rad(self.y_angle)) * vec3.unit_z * self.view_scale + v
	self.camera:update_view_matrix()

	self.environment:set_vector('view_position', self.camera.eye)
end

-- camera control
function scene:mousemoved(x, y, dx, dy)
	if love.mouse.isDown(2) then
		local sensitivity = settings.get "camera_sensitivity"

		if sensitivity then
			local mul = sensitivity * 0.6
			love.mouse.setRelativeMode(true)
			self.y_angle = self.y_angle - dy * mul
			self.x_angle = self.x_angle - dx  * mul
			self.y_angle = ml_utils.clamp(self.y_angle, -60, 60)
		end
	else
		love.mouse.setRelativeMode(false)
	end
end

function scene:wheelmoved(x, y)
	self.view_scale = math.max(self.view_scale - y * 0.3, 3)
end

return scene