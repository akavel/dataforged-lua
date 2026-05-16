local json = require 'json'

-- Read the contents of the oracles file
local oracles_path = 'starforged/oracles.json'
local f = assert(io.open(oracles_path))
local content = f:read "*a"
f:close()

-- Parse the JSON data from the oracles file
local oracles_json = json.decode(content)

local metatable = {}
function metatable.__len(t)
  local tbl = rawget(t, 'Table')
  if tbl then return rawlen(tbl) end
  return rawlen(t)
end
function metatable.__index(t, k)
  if type(k) == 'number' then
    local tbl = rawget(t, 'Table')
    if tbl then return rawget(tbl, k) end
  end
  if type(k) ~= 'string' then
    return rawget(t, k)
  end
  local maybe = rawget(t, k)
  if maybe ~= nil then
    return maybe
  end
  for _, o in ipairs(rawget(t, 'Oracles') or {}) do
    if rawget(o, 'Name') == k then
      return setmetatable(o, metatable)
    end
  end
  local deunderscored = k:gsub('_', ' ')
  if deunderscored ~= k then
    return metatable.__index(t, deunderscored)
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
  lohi = function(t) return t.Floor, t.Ceiling end,
  hilo = function(t) return t.Ceiling, t.Floor end,
}, metatable)

