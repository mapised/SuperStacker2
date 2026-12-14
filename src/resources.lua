local menori = require 'libs.menori'

local lighting_frag = menori.utils.shader_preprocess(love.filesystem.read('assets/basic_lighting_frag.glsl'))
local function callback(scene, builder)
	scene:traverse(function(node, index)
		if node.mesh then
			node.material:set_shader_code(nil, lighting_frag)
		end
	end)
end

local function newModel(path)
	return menori.NodeTreeBuilder.create(menori.glTFLoader.load(path), callback)[1]
end

return {
	models = {
		cone = newModel "assets/models/cone.glb",
		platform = newModel "assets/models/platform.glb"
	},

	sprites = {
		icon = love.graphics.newImage "assets/sprites/icon.png",
		checkbox = love.graphics.newImage "assets/sprites/checkbox.png",
		inputs = {
			w = love.graphics.newImage "assets/sprites/inputs/keyboard_w.png",
			move = love.graphics.newImage "assets/sprites/inputs/mouse_move.png",
			scroll = love.graphics.newImage "assets/sprites/inputs/mouse_scroll_vertical.png",
		}
	},

	sounds = {
        conedrop = love.audio.newSource("assets/sounds/conedrop.ogg", "static");
        conefall = love.audio.newSource("assets/sounds/conefall.ogg", "static");
        win = love.audio.newSource("assets/sounds/win.ogg", "static");
        gold = love.audio.newSource("assets/sounds/gold.wav", "static");
        red = love.audio.newSource("assets/sounds/red.wav", "static");
	},
}