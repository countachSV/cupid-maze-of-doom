local U = require('src.util')
local R = require('src.render')
local A = require('src.actors')
local W = require('src.world')
local H = require('src.hud')

local assets = U.assets
local world = W.world
local hud = H.hud
local sound = U.sound
local levels = U.levels
local util = U.util
local font = U.font
local p = U.palette
local light = R.light
local notes = U.notes
local backdrop = R.backdrop
local tiles = R.tiles

local VW, VH = 320, 180
local real_dimensions = love.graphics.getDimensions

local game = { canvas = nil, real_w = 1280, real_h = 720, state = 'menu', level = 1, best = 1, menu_index = 1, world = nil, t = 0, clear_t = 0, dead_t = 0, fade = 1, wall = nil
}

local function save_progress() pcall(love.filesystem.write, 'progress.txt', tostring(game.best)) end
local function load_progress()
  local exists = false
  local ok0, info = pcall(love.filesystem.getInfo, 'progress.txt')
  if ok0 and info then exists = true end
  if not exists then return end
  local ok, data = pcall(love.filesystem.read, 'progress.txt')
  if ok and data then
    local n = tonumber(data)
    if n then game.best = math.max(1, math.min(10, math.floor(n))) end
  end
end
local function start_level(n)
  game.level = n
  game.world = world.build(n)
  game.state = 'play'
  game.dead_t = 0
  game.clear_t = 0
  game.fade = 1
  sound.start_ambient()
end

