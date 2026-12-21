--[[
    2026
                
    Author: Gregory Rodzewicz

    --LevelUp--

    A file that contains all of the definitions and methods for the gamestate
    'LevelUp' used along with the gamestate library.
]]

levelUp = {} -- previously: Gamestate.new()

local gameLevel = nil
local playerScore = nil

function levelUp:init()
end

function levelUp:enter(previous, level, score)
    --print ("LevelUp:Entering level up state.")
    self.from = previous
    gameLevel = level + 1
    playerScore = score + 200
end

function levelUp:update(dt)
end

function levelUp:draw()
    love.graphics.setColor(Cyan)
    printCentered(0, -60, "LEVEL UP!", MonaXBoldXLarge)
    love.graphics.setColor(White)
    printCentered(0, 32, "Press 'Enter' on keyboard or 'A' on gamepad to continue.", MonaSmall)
end

function levelUp:keypressed(key)
end

function levelUp:keyreleased(key)
    if key == "return" then
        Gamestate.switch(game, gameLevel, playerScore)
    end
end

function levelUp:gamepadreleased(joystick, button)
    if joystick:getID() == CurrentJoystick:getID() then
        if button == "a" then
            Gamestate.switch(game, gameLevel, playerScore)
        end
    end
end

function levelUp:leave()
    --print ("Leaving level up state.")
end

