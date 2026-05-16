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


-- Find each of the 3 tables: t="Terminus", o="Outlands", e="Expanse"
local t = ora.Space.Sighting.Terminus
local o = ora.Space.Sighting.Outlands
local e = ora.Space.Sighting.Expanse

-- Assume all have the same number of entries, with the same Results.
-- Iterate, printing ranges & results.
for i = 1, #t do
  local tt = ora.lohitxt(t[i])
  local ot = ora.lohitxt(o[i])
  local et = ora.lohitxt(e[i])
  local result = ora.demark(t[i].Result)
  print(f't<b>{tt}</b>o<b>{ot}</b>e<b>{et}</b>{result}')
end

