local ora = require'oracles'
local f = require'F'

print'<b>Planetside Peril</b>'
print'Lifebearing/Lifeless'

local o1 = ora.Planets.Peril.Lifebearing
local o2 = ora.Planets.Peril.Lifeless
for i = 1, #o1 do
  local v1 = ora.lohitxt(o1[i]) or '-'
  local v2 = ora.lohitxt(o2[i]) or '-'
  local r = ora.demark(o1[i].Result)
  ora.printf('<b>%s/%s</b>%s', v1, v2, r)
end

