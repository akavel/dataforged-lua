local json = require 'json'

-- Read the contents of the oracles file
local oracles_path = 'starforged/oracles.json'
local f = assert(io.open(oracles_path))
local content = f:read "*a"
f:close()

-- Parse the JSON data from the oracles file
local oracles_json = json.decode(content)

local metatable = {}
function metatable.__index(t, k)
  if type(k) ~= 'string' then
    return rawget(t, k)
  end
  local maybe = rawget(t, k)
  if maybe ~= nil then
    return maybe
  end
  for _, o in ipairs(t.Oracles or {}) do
    if rawget(o, 'Name') == k then
      return setmetatable(o, metatable)
    end
  end
  return nil
end

return setmetatable({
  Oracles = oracles_json,
  demark = function(s)
    return s
      :gsub('%[(.-)%]%(.-/Moves/.-%)', '<u>%1</u>')
      :gsub('%[(.-)%]%(.-%)', '%1')
  end,
}, metatable)

