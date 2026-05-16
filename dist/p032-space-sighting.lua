local ors = require 'oracles'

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

local sighting = ors.Space.Sighting
local t = sighting.Terminus.Table
local o = sighting.Outlands.Table
local e = sighting.Expanse.Table
print(t[1].Result)
