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
local function subtitle(s)
  ora.printf('<u><b>✦<i>%s</i></b></u>', s)
end
local function subtitle2(s)
  ora.printf('<u><b>✦<i>%s</i><small><small>×1-2</small></small></b></u>', s)
end
for i = 1, #cats do
  print''
  local cat = setmetatable(cats[i], getmetatable(ora))

  local name = cat.Display.Title
  ora.printf('<u>▉<b>%s %s</b></u> %s',
    planetrolls[first_word(name)],
    name:upper(),
    cat.Description)
  ora.printf('(%s)', table.concat(cat.Sample_Names, ' '))

  subtitle'Settlements'
  cat.Settlements:render_toe(function(r)
    return r:gsub(' settlements?', '')
  end)

  subtitle'Atmosphere'
  cat.Atmosphere:render_default()

  subtitle'Life'
  cat.Life:render_default()

  subtitle2'Observ.from space'
  cat.Observed_From_Space:render_default()

  subtitle2'Planetside feature'
  cat.Feature:render_default()

  if cat.Diversity then
    subtitle'Diversity'
    cat.Diversity:render_default(function(s)
      return s
        :gsub('two', '2')
        :gsub('three', '3')
        :gsub('four', '4')
        :gsub('five', '5')
        :gsub(' or more', '+')
    end)
    subtitle'Biomes'
    cat.Biomes:render_default()
  end
end
