local json = require 'json'

-- Read the contents of the oracles file
local oracles_path = 'starforged/oracles.json'
local f = assert(io.open(oracles_path))
local content = f:read "*a"
f:close()

-- Parse the JSON data from the oracles file
local oracles_json = json.decode(content)

local ora = {
  Oracles = oracles_json,
  demark = function(s)
    return s
      :gsub('%[(.-)%]%(.-/Moves/.-%)', '<u>%1</u>')
      :gsub('%[(.-)%]%(.-%)', '%1')
  end,
  lohi = function(t) return t.Floor, t.Ceiling end,
  hilo = function(t) return t.Ceiling, t.Floor end,
  lohitxt = function(t)
    local lo, hi = t.Floor, t.Ceiling
    return lo == hi and lo or lo .. '-' .. hi
  end,
}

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
  local meta = rawget(metatable, k)
  if meta ~= nil then
    return meta
  end
  for _, o in ipairs(rawget(t, 'Oracles') or {}) do
    if rawget(o, 'Name') == k then
      local o = setmetatable(o, metatable)
      -- caching for later calls, for nice ergonomics of use
      rawset(t, k, o)
      return o
    end
  end
  local deunderscored = k:gsub('_', ' ')
  if deunderscored ~= k then
    return metatable.__index(t, deunderscored)
  end
  return nil
end
function metatable.render_default(t)
  for i = 1, #t do
    local lohi = ora.lohitxt(t[i])
    local result = ora.demark(t[i].Result)
    print(('<b>%s</b>%s'):format(lohi, result))
  end
end

return setmetatable(ora, metatable)

