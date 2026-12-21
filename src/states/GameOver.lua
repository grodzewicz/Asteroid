--[[
    2026
                
    Author: Gregory Rodzewicz

    --GameOver--

    A file that contains all of the definitions and methods for the gamestate
    'GameOver' used along with the gamestate library.
]]

gameOver = {} -- previously: Gamestate.new()

function gameOver:init()
end

function gameOver:enter(previous, world)
    --print ("GameOver:Entering game over state.")
    self.from = previous
end 

function gameOver:update(dt)
end

function gameOver:draw()
    love.graphics.setColor(Red)
    printCentered(0, -60, "Game Over!", MonaXBoldXLarge)
    love.graphics.setColor(White)
    printCentered(0, 32, "Press 'Enter' on keyboard or 'A' on gamepad to return to the main menu.", MonaSmall)
    printCentered(0, 64, "Press 'Escape' on keyboard or 'B' on gamepad to quit.", MonaSmall)
end

function gameOver:keypressed(key)
end

function gameOver:keyreleased(key)
    if key == "return" then
        Gamestate.switch(menu)
    elseif key == "escape" then
        love.event.quit()
    end
end

function gameOver:gamepadreleased(joystick, button)
    if joystick:getID() == CurrentJoystick:getID() then
        if button == "a" then
            Gamestate.switch(menu)
        elseif button == "b" then
            love.event.quit()
        end
    end
end

function gameOver:leave()
    --print ("Leaving game over state.")
end