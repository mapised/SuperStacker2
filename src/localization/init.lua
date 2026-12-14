local settings = require "src.settings"

local locales = {
    es = require "src.localization.es",
    fr = require "src.localization.fr",
}

local function localization_key(text)
    return text:lower():gsub("[^%w]+", "_"):gsub("^_", ""):gsub("_$", "")
end

local module = {}

function module.localize(text)
    text = tostring(text)
    local language = settings.get("language")

    local locale = locales[language]
    
    if locale then
        return locale[localization_key(text)] or locale[text] or text
    else
        return text
    end
end

return module