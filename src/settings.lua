local json = require "libs.json"

local settings = {}

local defaults = {
    volume = 1;
    camera_sensitivity = 0.5;
    camera_rotation = true;
    touchscreen = false;
    fullscreen = false;
    show_fps = true;
    language = "en";
}

local callbacks = {
    volume = function(volume)
        love.audio.setVolume(volume)
    end;

    fullscreen = function(fullscreen)
        love.window.setFullscreen(fullscreen)
    end
}

settings.values = nil

local function copy_defaults()
    local result = {}
    for key, value in pairs(defaults) do
        result[key] = value
    end
    return result
end

function settings.load()
    settings.values = copy_defaults()

    local contents = love.filesystem.read("string", "settings.json")

    if contents then
        local success, data = pcall(json.decode, contents)

        if success and type(data) == "table" then
            for key, value in pairs(data) do
                if type(settings.values[key]) == type(value) then
                    settings.values[key] = value
                end
            end
        else
            print("Could not read settings file")
        end
    end

    for key, value in pairs(settings.values) do
        if callbacks[key] then
            callbacks[key](value)
        end
    end

    return settings.values
end

function settings.save()
    local success, data = pcall(json.encode, settings.values)

    print(success)

    if success then
        love.filesystem.write("settings.json", data)
    end
end

function settings.reset()
    settings.values = copy_defaults()
    settings.save()
end

function settings.get(key)
    return settings.values[key]
end

function settings.set(key, value)
    settings.values[key] = value

    if callbacks[key] then
        callbacks[key](value)
    end
end

return settings