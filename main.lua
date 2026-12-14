local menori = require "libs.menori"
local coneui = require "libs.coneui"
local settings = require "src.settings"

local fps_font = love.graphics.newFont(20)

local sceneList = {
	Static = "src.scenes.world";
	Classic = "src.scenes.classic";
    Title = "src.scenes.title";
}

local uiList = {
	Game = "src.ui.game";
	Title = "src.ui.title";
    Settings = "src.ui.settings";
    Leaderboard = "src.ui.leaderboard"
}

local callbacks = {
    "update",
    "wheelmoved",
    "keypressed",
    "mousemoved",
    "mousepressed",
    "mousereleased",
}

local function load_scenes()
    for name, path in pairs(sceneList) do
        local scene = require(path)
        menori.SceneManager.add_scene(scene(), name)
    end
end

local function load_screens()
    for name, path in pairs(uiList) do
        local screen = require(path)
        coneui.add_screen(name, screen)
    end
end

function love.draw()
    menori.SceneManager.render()
    coneui.draw()

    if settings.get "show_fps" then
        local fps = math.floor(love.timer.getFPS())
        love.graphics.setFont(fps_font)
        love.graphics.setColor(0, 0, 0)
        love.graphics.printf(
            fps .. " FPS", -10, 10, love.graphics.getWidth(), "right"
        )
        love.graphics.setColor(1, 1, 1)
    end
end

function love.resize(w, h)
    local sX = w / 1620
    local sY = h / 1080

    coneui.utils.scale = math.min(sX, sY)
end

function love.quit()
    settings.save()
end

function love.load()
	love.resize(love.graphics.getDimensions())
    settings.load()
	load_scenes()
	load_screens()

	coneui.push("Title")
	menori.SceneManager.push("Title")

	for _, callbackName in ipairs(callbacks) do
		local eventName = callbackName

		love[eventName] = function(...)
			menori.SceneManager.handle_event(eventName, ...)
			coneui.handle_event(eventName, ...)
		end
	end
end