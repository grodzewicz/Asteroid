--[[
    2025
                
    Author: Gregory Rodzewicz

    --Menu--

    A file that contains all of the definitions and methods for the gamestate 
    'Menu' used along with the gamestate library.
]]

menu = {} -- previously: Gamestate.new()

local joystickCount = nil
local pressedButton = "None"
local axisDir1 = 0
local axisDir2 = 0 

function menu:init()
end

function menu:enter(previous, world)
    self.from = previous
    joystickCount = love.joystick.getJoystickCount()
    joysticks = love.joystick.getJoysticks()
end
-- function menu:resume()
-- function menu:leave()
-- function menu:quit()
function menu:update(dt)
    if joystickCount ~= nil and joystickCount > 0 then
        if CurrentJoystick:isDown(1) then
            pressedButton = 1
        elseif CurrentJoystick:isDown(2) then
            pressedButton = 2
        elseif CurrentJoystick:isDown(3) then
            pressedButton = 3
        elseif CurrentJoystick:isDown(4) then
            pressedButton = 4
        elseif CurrentJoystick:isDown(5) then
            pressedButton = 5
        elseif CurrentJoystick:isDown(6) then
            pressedButton = 6
        elseif CurrentJoystick:isDown(7) then
            pressedButton = 7
        elseif CurrentJoystick:isDown(8) then
            pressedButton = 8
        elseif CurrentJoystick:isDown(9) then
            pressedButton = 9
        elseif CurrentJoystick:isDown(10) then
            pressedButton = 10
        end
        axisDir1, axisDir2 = CurrentJoystick:getAxes()
    end
end

-- function menu:threaderror
-- function menu:lowmemory
-- function menu:filedropped
-- function menu:directorydropped

function menu:draw()
    printCentered(0, -96, "ASTEROID GAME", MonaXBoldXLarge)
    printCentered(0, 0, "Press 'Enter' on keyboard or 'A' on gamepad to start new game", MonaSmall)
    printCentered(0, 32, "Press 'Escape' on keyboard or 'B' on gamepad to quit", MonaSmall)
    if joystickCount ~= nil and joystickCount > 0 then
        printCentered(0, 64, "Joystick / Gamepad detected press 'C' to setup", MonaSmall)
    end

end

-- function menu:visible
-- function menu:focus
-- function menu:resize
-- function menu:displayrotated

function menu:keypressed(key)
end

function menu:keyreleased(key)
    if key == "return" then
        Gamestate.switch(game)
    end
    if key == "escape" then
        love.event.quit()
    end
    if key == "c" and joystickCount > 0 then
        Gamestate.push(joySelect)
    end
end

-- function menu:textinput
-- function menu:textedited
-- function menu:mousefocus
-- function menu:mousemoved
-- function menu:mousepressed
-- function menu:mousereleased
-- function menu:wheelmoved

-- function menu:joystickadded
-- function menu:joystickremoved
-- function menu:joystickaxis
-- function menu:joystickpressed
-- function menu:joystickreleased
-- function menu:joystickhat

-- function menu:gamepadaxis
function menu:gamepadpressed(joystick, button)
end

function menu:gamepadreleased(joystick, button)
    if joystick:getID() == CurrentJoystick:getID() then
        if button == "a" then
            Gamestate.switch(game)
        elseif button == "b" then
            love.event.quit()
        end
    end
end


-- function menu:touchmoved
-- function menu:touchpressed
-- function menu:touchreleased

