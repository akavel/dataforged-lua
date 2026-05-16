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
}
function ora.printf(s, ...)
  print(string.format(s, ...))
end
function ora.subtitle(s)
  ora.printf('<u><b>✦<i>%s</i></b></u>', s)
end
function ora.subtitle2(s)
  ora.printf('<u><b>✦<i>%s</i><small><small>×1-2</small></small></b></u>', s)
end
function ora.demark(s)
  return s
    :gsub('%[(.-)%]%(.-/Moves/.-%)', '<u>%1</u>')
    :gsub('%[(.-)%]%(.-%)', '%1')
end
function ora.lohi(t) return t.Floor, t.Ceiling end
function ora.hilo(t) return t.Ceiling, t.Floor end
function ora.lohitxt(t)
  local lo, hi = t.Floor, t.Ceiling
  if lo == hi then
    return lo
  else
    return lo .. '-' .. hi
  end
end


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
  return metatable.find(t, k)
end
function metatable.find(t, k)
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
function metatable.render_default(t, opt_f)
  for i = 1, #t do
    local lohi = ora.lohitxt(t[i])
    local r = ora.demark(t[i].Result)
    local r = opt_f and opt_f(r, t[i]) or r
    if lohi then
      ora.printf('<b>%s</b>%s', lohi, r)
    end
  end
end
function metatable.render_toe(t, opt_f)
  local function prefixed(pfx, s)
    return s and ('%s<b>%s</b>'):format(pfx, s) or ''
  end
  local to = t.Terminus
  local oo = t.Outlands
  local eo = t.Expanse
  for i = 1, #to do
    local tt = prefixed('t', ora.lohitxt(to[i]))
    local ot = prefixed('o', ora.lohitxt(oo[i]))
    local et = prefixed('e', ora.lohitxt(eo[i]))
    local r = ora.demark(to[i].Result)
    local r = opt_f and opt_f(r) or r
    ora.printf('%s%s%s%s', tt, ot, et, r)
  end
end

return setmetatable(ora, metatable)

