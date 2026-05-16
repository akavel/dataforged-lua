local ora = require'oracles'

local o = ora.Starships

ora.subtitle'Type'
o.Type:render_default(function(s, t)
  return t.Summary and
    ('%s: %s'):format(s, ora.demark(t.Summary))
    or s
end)

ora.subtitle'Fleet'
o.Fleet:render_default()

ora.subtitle'Initial Contact'
o.Initial_Contact:render_default()

ora.subtitle2'First Look'
o.First_Look:render_default()

ora.subtitle'Mission'
o.Mission:render_toe()

ora.subtitle'Name'
o:find'Name':render_default()

