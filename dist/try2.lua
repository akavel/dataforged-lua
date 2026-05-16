local json = require 'json'

-- Read the contents of the oracles file
local oracles_path = 'starforged/oracles.json'
local f = assert(io.open(oracles_path))
local content = f:read "*a"
f:close()

-- Parse the JSON data from the oracles file
local oracles_json = json.decode(content)
local oracles = {}

function show(oracles_json, prefix)
  local prefix = prefix or ''
  for _, set in ipairs(oracles_json) do
    print(prefix .. set.Name)
    -- oracles[set.Name] = {}
    show_os(set.Oracles, prefix)
  end
end

function show_os(os_json, prefix)
  for _, oracle in ipairs(os_json) do
    if oracle.Oracles then
      show_os(oracle.Oracles, prefix .. oracle.Name..'/')
    else
      print(('\t%s'):format(prefix .. oracle.Name))
      -- oracles[set.Name][oracle.Name] = oracle.Table
      local skip = {['$id']=true, Floor=true, Ceiling=true, Suggestions=true}
      for k,v in pairs(oracle.Table[1]) do
        if not skip[k] and type(v)=='string' then
          local v = v:gsub('%[(.-)%]%(.-/Moves/.-%)', '<u>%1</u>')
          local v = v:gsub('%[(.-)%]%(.-%)', '%1')
          -- if v:match '^%[(.*)%]%(.*%)' then
          print('\t\t'..k..': '..json.encode(v))
        end
      end
    end
  end
end

show(oracles_json)

