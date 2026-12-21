require('src.dependencies')

_G.debugging = false

function love.load()
  love.joystick.loadGamepadMappings("lib/gamecontrollerdb.txt")
  Gamestate.registerEvents()
  Gamestate.switch(menu)
end

function love.run()
  if love.load then love.load(love.arg.parseGameArguments(arg), arg) end
  if love.timer then love.timer.step() end

  local fixed_dt = 1 / 60
  local accumulator = 0

  return function()
    local frame_start = love.timer.getTime()

    if love.event then
      love.event.pump()
      for name, a, b, c, d, e, f in love.event.poll() do
        if name == "quit" then
          if not love.quit or not love.quit() then
            return a or 0
          end
        end
        love.handlers[name](a, b, c, d, e, f)
      end
    end

    local dt = love.timer.step()
    accumulator = math.min(accumulator + dt, 0.25) -- prevents spiral of death

    while accumulator >= fixed_dt do
      if love.update then love.update(fixed_dt) end
      accumulator = accumulator - fixed_dt
    end

    if love.graphics and love.graphics.isActive() then
      love.graphics.origin()
      love.graphics.clear(love.graphics.getBackgroundColor())
      if love.draw then love.draw() end
      love.graphics.present()
    end

    local frame_time = love.timer.getTime() - frame_start
    if frame_time < fixed_dt then
      love.timer.sleep(fixed_dt - frame_time)
    end
  end
end

function printCentered(x, y, text, font)
  love.graphics.setFont(font)
  local tW = font:getWidth(text)
  local tH = font:getHeight(text)
  love.graphics.print(text, ((love.graphics.getWidth() - tW) / 2) + x, ((love.graphics.getHeight() - tH) / 2) + y )
  love.graphics.setFont(DefaultSmall)
end
