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

    printCentered(0, -love.graphics.getHeight()/2 + 34, "Controller Selection", MonaXBoldLarge)
    love.graphics.setColor(White)
    love.graphics.setLineWidth(3)
    love.graphics.rectangle("line", 10, boxStart, 1260, 48)
    love.graphics.rectangle("line", 15, boxStart + 5, 1250, 38)
    love.graphics.setLineWidth(1)
    love.graphics.setFont(MonaSmall)
    love.graphics.print("Navigate: " .. utf8.char(0x2191) .. " " .. utf8.char(0x2044) .. " " .. utf8.char(0x2193), 28, boxStart + 15)
    love.graphics.print("Select: 'RETURN'", 28 + 301 + 10, boxStart + 15)
    love.graphics.print("Select & Configure: 'C'", 28 + 602 + 20, boxStart + 15)
    love.graphics.print("Go Back: 'ESCAPE'", 28 + 903 + 30, boxStart + 15)
    love.graphics.setFont(DefaultSmall)
    boxStart = boxStart + 58
    for i = 1, #Joysticks do
        local mapString = Joysticks[i]:getGamepadMappingString()
        local configString = mapString:match("^[^,]*,%s*([^,]*)%s*")
        local vendorID, productID, ProductVersion = Joysticks[i]:getDeviceInfo()
        if i == selectedJoy then
            love.graphics.setColor(Silver)
            love.graphics.rectangle("fill", 10, boxStart, 1260, 107)
            love.graphics.setColor(Black)
            love.graphics.setLineWidth(2)
            love.graphics.rectangle("line", 15, boxStart + 5, 1250, 97)
            love.graphics.setLineWidth(1)
            if Joysticks[i]:getGUID() == CurrentJoystick:getGUID() then
                printCentered(0, -love.graphics.getHeight()/2 + boxStart + 24, "** ACTIVE **", MonaMedium)
            end
            love.graphics.setFont(MonaSmall)
            love.graphics.print("Joystick Name: " .. Joysticks[i]:getName(), 25, boxStart + 41)
            love.graphics.print("Number of Buttons: " .. tostring(Joysticks[i]:getButtonCount()), 615 + 20, boxStart + 41)
            love.graphics.print("Vendor ID: " .. tostring(vendorID), 1000 + 30, boxStart + 41)
            love.graphics.print("Configured: " .. tostring(Joysticks[i]:isGamepad()), 25, boxStart + 57)
            love.graphics.print("Number of Axes: " .. tostring(Joysticks[i]:getAxisCount()), 615 + 20, boxStart + 57)
            love.graphics.print("Product ID: " .. tostring(productID), 1000 + 30, boxStart + 57)
            love.graphics.print("Configuration Name: " .. configString, 25, boxStart + 73)
            love.graphics.print("Number of Tophats: " .. tostring(Joysticks[i]:getHatCount()), 615 + 20, boxStart + 73)
            love.graphics.print("Version: " .. tostring(productVersion), 1000 + 30, boxStart + 73)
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
            love.graphics.setFont(MonaSmall)
            love.graphics.print("Joystick Name: " .. Joysticks[i]:getName(), 25, boxStart + 41)
            love.graphics.print("Number of Buttons: " .. tostring(Joysticks[i]:getButtonCount()), 615 + 20, boxStart + 41)
            love.graphics.print("Vendor ID: " .. tostring(vendorID), 1000 + 30, boxStart + 41)
            love.graphics.print("Configured: " .. tostring(Joysticks[i]:isGamepad()), 25, boxStart + 57)
            love.graphics.print("Number of Axes: " .. tostring(Joysticks[i]:getAxisCount()), 615 + 20, boxStart + 57)
            love.graphics.print("Product ID: " .. tostring(productID), 1000 + 30, boxStart + 57)
            love.graphics.print("Configuration Name: " .. configString, 25, boxStart + 73)
            love.graphics.print("Number of Tophats: " .. tostring(Joysticks[i]:getHatCount()), 615 + 20, boxStart + 73)
            love.graphics.print("Version: " .. tostring(productVersion), 1000 + 30, boxStart + 73)
        end
        love.graphics.setColor(White)
        love.graphics.setFont(DefaultSmall)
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
    if key == "return" then
        setJoystick(selectedJoy)
    end
    if key == "c" then
        setJoystick(selectedJoy)
        return Gamestate.push(joyConf)
    end
end
