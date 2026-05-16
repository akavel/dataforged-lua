local json = require 'json'

-- Read the contents of the oracles file
local oracles_path = 'starforged/oracles.json'
local f = assert(io.open(oracles_path))
local content = f:read "*a"
f:close()

-- Parse the JSON data from the oracles file
local oracles_json = json.decode(content)
local oracles = {}

for _, set in ipairs(oracles_json) do
  print(set.Name)
  oracles[set.Name] = {}
  for _, oracle in ipairs(set.Oracles) do
    print(('\t%s'):format(oracle.Name))
    oracles[set.Name][oracle.Name] = oracle.Table
    local skip = {['$id']=true, Floor=true, Ceiling=true}
    for k,v in pairs(oracle.Table[1]) do
      if not skip[k] then
        print('\t\t'..k..': '..json.encode(v))
      end
    end
  end
end



-- Initialize an empty table to store the oracles by collection
local oracles_by_collection = {}

-- Iterate through each oracle in the parsed data and add it


