local modules = (...) and (...):gsub('%.init$', '') .. "."

local coneui = {
    widget = require (modules .. 'components.widget'),
    button = require (modules .. 'components.button'),
    frame = require (modules .. 'components.frame'),
    text = require (modules .. 'components.text'),
    image = require (modules .. 'components.image'),
    checkbox = require (modules .. "components.checkbox"),
    slider = require (modules .. "components.slider"),
    toggle_group = require (modules .. "components.toggle"),
    utils = require (modules .. 'utils'),
}

local screens = {}
local screen_stack = {}

function coneui.draw()
    local screen = coneui.current()

    if screen then
        screen:draw(
            0, 0,
            love.graphics.getDimensions()
        )
    end
end

function coneui.get_all_components()
    local components = {}
    
    local function visit(component)
        for _, child in pairs(component.children) do
            table.insert(components, child)
            visit(child)
        end
    end

    visit(coneui.current())

    return components
end

function coneui.handle_event(event_name, ...)
    local screen = coneui.current()

    if screen then
        for _, component in pairs(coneui:get_all_components()) do
            if component[event_name] then
                component[event_name](component, ...)
            end
        end
    end
end

function coneui.add_screen(name, screen)
    screens[name] = screen
end

function coneui.push(name)
	local screen = screens[name]
	table.insert(screen_stack, screen)

	if screen and screen.on_enter then
		screen.on_enter()
	end

	return screen
end

function coneui.pop()
	table.remove(screen_stack, #screen_stack)
	local prev_scene = coneui.current()

	if prev_scene and prev_scene.on_enter then
		prev_scene.on_enter()
	end

	return prev_scene
end

function coneui.current()
    return screen_stack[#screen_stack]
end

return coneui