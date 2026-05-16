local ora = require 'oracles'
local f = require 'F'

-- Goal: build table similar as in RG p.32, merging three
-- "separate" tables from Dataforged. For compactness, render
-- them as:
--   <b>t1-15o1-15e1-15</b>▸Stellar Object
--   <b>t16-35o16-35e16-35</b>▸Planet
--   ...etc.

-- "Space Sighting" oracle (RG page 32) is at:
--  [name="Space"].Oracles[name="Sighting"]
-- and has:
-- "$id": "Starforged/Oracles/Space/Sighting"
-- "Name": "Sighting"
-- "Oracles": [{
--   "Name": "Terminus"
--   "Table": [{
--     "Floor": 1,
--     "Ceiling": 15,
--     "Result": "[⏵Stellar Object](Starforged/Oracles/Space/Stellar_Object)",
--   ...}]
-- }, {
--   "Name": "Outlands"
--   ...
-- }, {
--   "Name": "Expanse"
--   ...
-- }]

-- HELPERS
local function fprint(fstring)
  print(f(fstring))
end

-- Find each of the 3 tables: t="Terminus", o="Outlands", e="Expanse"
local sighting = ora.Space.Sighting
local t = sighting.Terminus.Table
local o = sighting.Outlands.Table
local e = sighting.Expanse.Table

-- Assume all have the same number of entries, with the same Results.
-- Iterate, printing ranges & results.
for i = 1, #t do
  local t1 = t[i].Floor
  local t2 = t[i].Ceiling
  local o1 = o[i].Floor
  local o2 = o[i].Ceiling
  local e1 = e[i].Floor
  local e2 = e[i].Ceiling
  local result = ora.demark(t[i].Result)
  fprint't<b>{t1}-{t2}</b>o<b>{o1}-{o2}</b>e<b>{e1}-{e2}</b>{result}'
end

