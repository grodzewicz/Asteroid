--[[
    2026
                
    Author: Gregory Rodzewicz

    --JoySelect--

    A file that contains all of the definitions and methods for the gamestate 
    'joySelect' used along with the gamestate library. This module handles the 
    interface for selecting an active joystick/gamepad for use in the game. It
    displays attached joysticks and allows selection of the active one. It also
    is the entrance into the configuration of the joystick/gamepad for remapping 
    of the buttons.
]]

joySelect = {} -- previously: Gamestate.new()

local selectedJoy = 1


function joySelect:init()

end

function joySelect:enter(previous, world)
    self.previous = previous

end

function joySelect:update(dt)

end

function joySelect:draw()
    local boxStart = 79

    printCentered(0, -love.graphics.getHeight()/2 + 34, "Controller Selection", DefaultLarge)
    for i = 1, #Joysticks do
        local mapString = Joysticks[i]:getGamepadMappingString()
        local configString = mapString:match("^[^,]*,%s*([^,]*)%s*")
        if i == selectedJoy then
            love.graphics.setColor(Silver)
            love.graphics.rectangle("fill", 10, boxStart, 1260, 107)
            love.graphics.setColor(Black)
            love.graphics.setLineWidth(2)
            love.graphics.rectangle("line", 15, boxStart + 5, 1250, 97)
            love.graphics.setLineWidth(1)
            if Joysticks[i]:getGUID() == CurrentJoystick:getGUID() then
                printCentered(0, -love.graphics.getHeight()/2 + boxStart + 24, "** ACTIVE **", DefaultMedium)
            end
            love.graphics.setFont(DefaultSmall)
            love.graphics.print("Joystick Name: " .. Joysticks[i]:getName(), 25, boxStart + 41)
            love.graphics.print("Number of Buttons: " .. tostring(Joysticks[i]:getButtonCount()), love.graphics.getWidth()/2 + 10, boxStart + 41)
            love.graphics.print("Configured: " .. tostring(Joysticks[i]:isGamepad()), 25, boxStart + 55)
            love.graphics.print("Number of Axes: " .. tostring(Joysticks[i]:getAxisCount()), love.graphics.getWidth()/2 + 10, boxStart + 55)
            love.graphics.print("Configuration Name: " .. configString, 25, boxStart + 69)
            love.graphics.print("Number of Tophats: " .. tostring(Joysticks[i]:getHatCount()), love.graphics.getWidth()/2 + 10, boxStart + 69)
            printCentered(0, -love.graphics.getHeight()/2 + boxStart + 89, "GUID: " .. tostring(Joysticks[i]:getGUID()), DefaultSmall)
        else
            love.graphics.setColor(Black)
            love.graphics.rectangle("fill", 10, boxStart, 1260, 107)
            love.graphics.setColor(Silver)
            love.graphics.setLineWidth(2)
            love.graphics.rectangle("line", 15, boxStart + 5, 1250, 97)
            love.graphics.setLineWidth(1)
            if Joysticks[i]:getGUID() == CurrentJoystick:getGUID() then
                printCentered(0, -love.graphics.getHeight()/2 + boxStart + 24, "** ACTIVE **", DefaultMedium)
            end
            love.graphics.setFont(DefaultSmall)
            love.graphics.print("Joystick Name: " .. Joysticks[i]:getName(), 25, boxStart + 41)
            love.graphics.print("Number of Buttons: " .. tostring(Joysticks[i]:getButtonCount()), love.graphics.getWidth()/2 + 10, boxStart + 41)
            love.graphics.print("Configured: " .. tostring(Joysticks[i]:isGamepad()), 25, boxStart + 55)
            love.graphics.print("Number of Axes: " .. tostring(Joysticks[i]:getAxisCount()), love.graphics.getWidth()/2 + 10, boxStart + 55)
            love.graphics.print("Configuration Name: ", 25, boxStart + 69)
            love.graphics.print("Number of Tophats: " .. tostring(Joysticks[i]:getHatCount()), love.graphics.getWidth()/2 + 10, boxStart + 69)
            printCentered(0, -love.graphics.getHeight()/2 + boxStart + 89, "GUID: " .. tostring(Joysticks[i]:getGUID()), DefaultSmall)
        end
        love.graphics.setColor(White)
        boxStart = boxStart + 117
    end

end

function joySelect:keyreleased(key)
    if key == "escape" then
        Gamestate.pop()
    end
    if key == "up" then
        if selectedJoy > 1 then
            selectedJoy = selectedJoy - 1
        end
    end
    if key == "down" then
        if selectedJoy < #Joysticks then
            selectedJoy = selectedJoy + 1
        end
    end
    
end
