local ora = require'oracles'

local o = ora.Characters

ora.subtitle2'First Look'
o.First_Look:render_default()

ora.subtitle'Initial Disposition'
o.Disposition:render_default()

ora.subtitle'Role'
o.Role:render_default()

ora.subtitle'Goal'
o.Goal:render_default()

ora.subtitle'Revealed Aspect'
o.Revealed_Aspect:render_default()

ora.subtitle'Name'
ora.printf'Given, Family, <small>Callsign</small>'
local n = o:find'Name'
local gn = n.Given_Name
local fn = n.Family_Name
local cs = n.Callsign
for i = 1, #gn do
  ora.printf('<b>%s</b>%s %s <small>%s</small>',
    ora.lohitxt(gn[i]),
    ora.demark(gn[i].Result),
    ora.demark(fn[i].Result),
    ora.demark(cs[i].Result))
end



