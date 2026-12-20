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

-- function menu:threaderror
-- function menu:lowmemory
-- function menu:filedropped
-- function menu:directorydropped

function menu:draw()
    printCentered(0, -60, "ASTEROID GAME", DefaultLarge)
    printCentered(0, 0, "Press 'Enter' to start new game", DefaultSmall)
    printCentered(0, 32, "Press 'Escape' to quit", DefaultSmall)
    printCentered(0, 64, "Joysticks installed: " .. tostring(joystickCount), DefaultSmall)
    printCentered(0, 64 + 30, "Current joystick name: " .. CurrentJoystick:getName(), DefaultSmall)
    printCentered(0, 64 + 60, "Currnet joystick GUID: " .. tostring(CurrentJoystick:getGUID()), DefaultSmall)
    printCentered(0, 64 + 90, "Current joystick is gamepad: " .. tostring(CurrentJoystick:isGamepad()), DefaultSmall)
    printCentered(0, 64 + 120, "Current joystick has " .. tostring(CurrentJoystick:getButtonCount()) .. " buttons.", DefaultSmall)
    printCentered(0, 64 + 150, "Current joystick button number " .. tostring(pressedButton) .. " was pressed.", DefaultSmall)
    printCentered(0, 64 + 180, "Current joystick has " .. tostring(CurrentJoystick:getAxisCount()) .. " axes.", DefaultSmall)
    printCentered(0, 64 + 210, "Axis 1 direction is: " .. tostring(axisDir1) .. " Axis 2 direction is: " .. tostring(axisDir2), DefaultSmall)
    printCentered(0, 64 + 240, "Mapping String: " .. CurrentJoystick:getGamepadMappingString(), DefaultSmall)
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
    if key == "c" then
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
    if button == "a" then
        print("Button 'A' was pressed.")
    elseif button == "b" then
        print("Button 'B' was pressed.")
    elseif button == "x" then
        print("Button 'X' was pressed.")
    elseif button == "y" then
        print("Button 'Y' was pressed.")
    elseif button == "back" then
        print("Button 'BACK' was pressed.")
    elseif button == "guide" then
        print("Button 'GUIDE' was pressed.")
    elseif button == "start" then
        print("Button 'START' was pressed.")
    elseif button == "leftstick" then
        print("Button 'LEFT STICK' was pressed.")
    elseif button == "rightstick" then
        print("Button 'RIGHT STICK' was pressed.")
    elseif button == "leftshoulder" then
        print("Button 'LEFT SHOULDER' was pressed.")
    elseif button == "rightshoulder" then
        print("Button 'RIGHT SHOULDER' was pressed.")
    elseif button == "dpup" then
        print("Direction Pad 'UP' was pressed.")
    elseif button == "dpdown" then
        print("Direction Pad 'DOWN' was pressed.")
    elseif button == "dpleft" then
        print("Direction Pad 'LEFT' was pressed.")
    elseif button == "dpright" then
        print("Direction Pad 'RIGHT' was pressed.")
    end
end
-- function menu:gamepadreleased

-- function menu:touchmoved
-- function menu:touchpressed
-- function menu:touchreleased

