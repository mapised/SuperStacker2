local modules = (...) and (...):gsub('%.init$', '') .. ".modules." or ""

local files = {
	"utils",
	"vec2",
	"vec3",
	"vec4",
	"mat4",
	"quat",
	"bound3",
	"bvh",
	"intersect"
}

local types = {}
for _, file in ipairs(files) do
	types[file] = require(modules .. file)
end

return types