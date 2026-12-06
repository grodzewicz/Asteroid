--[[
    2026
                
    Author: Gregory Rodzewicz

    --GameOver--

    A file that contains all of the definitions and methods for the gamestate 'GameOver'
    used along with the gamestate library.
]]

gameOver = {} -- previously: Gamestate.new()

function gameOver:init()
end

function gameOver:enter(previous, world)
    print ("GameOver:Entering game over state.")
    self.from = previous
end 

function gameOver:update(dt)
end

function gameOver:draw()
    love.graphics.print("Game Over! Press 'Enter' to return to the main menu.", 300, 300)
end

function gameOver:keypressed(key)
end

function gameOver:keyreleased(key)
    if key == "return" then
        Gamestate.switch(menu)
    end
end

function gameOver:leave()
    print ("Leaving game over state.")
end