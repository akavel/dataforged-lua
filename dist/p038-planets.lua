local ora = require'oracles'
local f = require'F'

local o = ora.Planets.Class
for i = 1, #o do
  local lohi = ora.lohitxt(o[i])
  local result = ora.demark(o[i].Result)
    :gsub(' World', '')
  print(('<b>%s</b>%s'):format(lohi, result))
end

local cats = ora.Planets.Categories
for i = 1, #cats do
  print''
  print'<br/>'
  print'<br/>'
  local cat = setmetatable(cats[i], getmetatable(ora))

  ora.printf('<b>%s</b> %s', cat.Display.Title:upper(), cat.Description)
  ora.printf('(%s)', table.concat(cat.Sample_Names, ','))
  local x = cat.Settlements
  print'<b>Settlements</b>'
  x:render_toe(function(r)
    return r:gsub(' settlements?', '')
  end)
end
