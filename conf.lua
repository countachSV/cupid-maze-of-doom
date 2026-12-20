function love.conf(t)
  t.identity = 'maze_of_doom'
  t.version = '11.5'
  t.window.title = 'Maze of Doom'
  t.window.width = 1280
  t.window.height = 720
  t.window.minwidth = 960
  t.window.minheight = 600
  t.window.resizable = true
  t.window.vsync = 1
  t.modules.physics = false
  t.modules.joystick = false
  t.modules.video = false
  t.modules.touch = false
end
