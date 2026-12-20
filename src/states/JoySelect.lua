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

function joySelect:init()

end

function joySelect:enter(previous, world)
    self.previous = previous

end

function joySelect:update(dt)

end

function joySelect:draw()
    printCentered(0, -love.graphics.getHeight()/2 + 34, "Controller Selection", DefaultLarge)

end

function joySelect:keyreleased(key)
    if key == "escape" then
        Gamestate.pop()
    end
end
