local assets = require('src.assets')
local world  = require('src.world')
local hud = require('src.hud')
local sounds = require('src.sound')
local util = require('src.util')
local font  = require('src.font')
local p  =  require('src.pallete')
local light = require('src.light')
local notes  = require('src.notes')
local backdrop = require('src.backdrop')
local tiles = require('src.tiles')

local VW, VH = 320, 180
local real_dimensions = love.graphics.getDimensions 

local game = {
  canvas  = nil,
  real_w = 1280,
  real_h = 720,
  state = 'menu',
  level = 1,
  best = 1,
  menu_index =  1,
  world =  nil,
  t = 0,
  clear_t = 0,
  dead_t = 0,
  fade = 1,
  wall = nil,
}
local function save_progress()
  pcall(love.filesystem.write, 'progress.txt', tostring(game.best))
end 

local function load_progress()
  local ok, data = pcall(love.filesystem.read, 'progress.txt')
  if ok and data then 
    local  n =  tonumber(data)
    if n  then game.best = math.max(1, math.min(10, math.floor(n)))  end
  end
end
local function start_level(n) 
  game.level = n
  game.world = world.build(n)
  game.state = play
  game.dead_t = 0
  game.fade = 1
  sound.start_ambient()
end 
local function menu_items()
 local items = {}
  if game.best  >  1 then
    items[#items  +  1] = {label ' continue  - room '.. game.best, action = 'continue'}
  end
items[#items  +  1] = {label 'descend', action = 'new'}
items[#items  +  1] = {label 'hot to play', action = 'howto'}
items[#items  +  1] = {label 'leave', action = 'quit'}
end 
local function activcate(item)
  if not item then return end
  sound.play('ui', 0.5, 1)
  if item.action == 'new' then 
    game.best  = 1
    save_progress()
    notes.reset()
    start_level(1)
  elseif item.action == 'continue' then 
    start_level(game.best)
  elseif item.action ==  'howto' then
    game.state = 'howto'
  elseif item.action == 'quit' then 
    love.event.quit()
  end
end
local function read_input()
    local kb = love.keyboard
    return { left = kb.isDown('a') or kb.isDown('left'), right = kb.isDown('d') or kb.isDown('right'), up = kb.isDown('w') or kb.isDown('up'), down = kbisDown('s') or kb.isDown('down'),  jump =  kb.isDown(space)}
end
function love.load()
  

  
