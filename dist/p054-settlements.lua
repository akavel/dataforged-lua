local ora = require'oracles'

local function subtitle(s) ora.subtitle(s) end
local function subtitle2(s) ora.subtitle2(s) end

subtitle'Location'
ora.Settlements.Location:render_default()

subtitle'Population'
ora.Settlements.Population:render_toe()

subtitle2'First Look'
ora.Settlements.First_Look:render_default()

subtitle'Initial Contact'
ora.Settlements.Initial_Contact:render_default()

subtitle'Authority'
ora.Settlements.Authority:render_default()

subtitle2'Projects'
ora.Settlements.Projects:render_default()

subtitle2'Trouble'
ora.Settlements.Trouble:render_default()

subtitle'Name'
ora.Settlements:find'Name':render_default()
ora.printf('<b>+maybe:</b> %s', table.concat(
  {'Base', 'Citadel', 'Depot', 'Fortress', 'Hold', 'Landing',
    'Outpost', 'Port', 'Station', 'Terminal'},
  ' '))

