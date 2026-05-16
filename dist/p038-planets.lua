local ora = require'oracles'
local f = require'F'

local function first_word(s)
  return (s:match'%w+')
end

local o = ora.Planets.Class
local planetrolls = {}
for i = 1, #o do
  local lohi = ora.lohitxt(o[i])
  local result = first_word(ora.demark(o[i].Result))
  planetrolls[result] = lohi
end

local cats = ora.Planets.Categories
for i = 1, #cats do
  print''
  local cat = setmetatable(cats[i], getmetatable(ora))

  local name = cat.Display.Title
  ora.printf('<u>▉<b>%s %s</b></u> %s',
    planetrolls[first_word(name)],
    name:upper(),
    cat.Description)
  ora.printf('(%s)', table.concat(cat.Sample_Names, ' '))
  local x = cat.Settlements
  print'<u><b><i>Settlements</i></b></u>'
  x:render_toe(function(r)
    return r:gsub(' settlements?', '')
  end)
end
