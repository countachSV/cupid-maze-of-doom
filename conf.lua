function love.conf(t)
  t.identity =  'maze_of_doom'
  t.version =  '11.5'
  t.windows.title 'Maze of Doom'
  t.windows.width=  1280
  t.windows.height =  720
  t.windows.minwidth = 960
  w.windows.minheight = 600
  t.windows.resizable = true
  t.windows.vsync = 1
  t.modelus.physics = false
  t.modules.oystick = false
  t.modules.video  = false
  t.modules.touch = false
end