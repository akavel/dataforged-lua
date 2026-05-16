local ora = require'oracles'

local o = ora.Creatures

ora.subtitle'Environment'
o.Environment:render_default()

ora.subtitle'Scale'
o.Scale:render_default()

ora.subtitle'Ultra-scale'
o:find('Ultra-scale'):render_default()

ora.subtitle'Basic Form'
local bf = o.Basic_Form
ora.printf'Space, intErior, laNd, liQuid, Air'
local s = bf.Space
local e = bf.Interior
local n = bf.Land
local q = bf.Liquid
local a = bf.Air
for i = 1, #s do
  if s[i].Result == 'Roll twice' then
    -- same result for all, shorten it
    ora.printf(
      '<b>%s</b>%s',
      ora.lohitxt(s[i]),
      ora.demark(s[i].Result))
  else
    ora.printf(
      's<b>%s</b>e<b>%s</b>n<b>%s</b>q<b>%s</b>a<b>%s</b>%s',
      ora.lohitxt(s[i]),
      ora.lohitxt(e[i]),
      ora.lohitxt(n[i]),
      ora.lohitxt(q[i]),
      ora.lohitxt(a[i]),
      ora.demark(s[i].Result))
  end
end

ora.subtitle2'First Look'
o.First_Look:render_default()

ora.subtitle'Encountered Behavior'
o.Encountered_Behavior:render_default()

ora.subtitle2'Revealed Aspect'
o.Revealed_Aspect:render_default()

