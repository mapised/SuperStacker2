local https = require "https"
local json = require "libs.json"

local network = {loaded = false}
local scores = {}

function network.load()
    local code, body = https.request("https://conestackerserver.share.zrok.io/toptenjson")

    if code == 200 then
        local data = json.decode(body)
        if data["scores"] then
            scores = data["scores"]
            network.loaded = true
        end
    else
        print("Leaderboard failed to load.")
    end

    return network.get_scores()
end

function network.get_scores()
    return scores
end

return network