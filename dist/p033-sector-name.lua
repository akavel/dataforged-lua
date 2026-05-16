local ora = require 'oracles'
local f = require 'F'

local sn = ora.Space.Sector_Name
local pf = sn.Prefix
local sf = sn.Suffix
for i = 1, #pf do
  local lo, hi = ora.lohi(pf[i])
  local p = ora.demark(pf[i].Result)
  local s = ora.demark(sf[i].Result)
  print(f'<b>{lo}-{hi}</b>{p},{s}')
end
