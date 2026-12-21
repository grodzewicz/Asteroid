--[[
    2026
                
    Author: Gregory Rodzewicz

    --Paused--

    A file that contains all of the definitions and methods for the gamestate
    'paused' used along with the gamestate library.
]]

paused = {} -- previously: Gamestate.new()

function paused:init()
end

function paused:enter(previous, world)
    print ("Paused:Entering paused state.")
    self.from = previous
end 

function paused:update(dt)
end 

function paused:draw()
    local W, H = love.graphics.getDimensions()
    local rgba = {}
    
    -- Draw the screen from the previous state
    --print("Paused:Drawing previous state.")
    self.from:draw()

    --Draw the pause overlay
    rgba = Black
    table.insert(rgba, 0.45) -- Add alpha value for transparency
    love.graphics.setColor(rgba)
    love.graphics.rectangle("fill", 0, 0, W, H)
    love.graphics.setColor(Maroon)
    printCentered(0, -60, "PAUSED", MonaXBoldXLarge)
    love.graphics.setColor(White)
    printCentered(0, 32, "Press 'ENTER' on keyboard or 'A' on gamepad to resume.", MonaSmall)
    printCentered(0, 64, "Press 'Escape' on keyboard or 'B' on gamepad to quit.", MonaSmall)
end

function paused:keypressed(key)
end 

function paused:keyreleased(key)
    if key == "return" then
        Gamestate.pop()
    elseif key == "escape" then
        love.event.quit()
    end
end 

function paused:gamepadreleased(joystick, button)
    if joystick:getID() == CurrentJoystick:getID() then
        if button == "a" then
            Gamestate.pop()
        elseif button == "b" then
            love.event.quit()
        end
    end
end

function paused:leave()
    print ("Leaving paused state.")
end

function paused:quit()
    print ("Quitting paused state.")
end 
