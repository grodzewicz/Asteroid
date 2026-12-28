--[[
    2026
                
    Author: Gregory Rodzewicz

    --JoyConf--

    A file that contains all of the definitions and methods for the gamestate 
    'joyConf' used along with the gamestate library.
]]

joyConf = {} -- previously: Gamestate.new()

local assignAccel = ""
local assignDecel = ""
local assignLeftTurn = ""
local assignRightTurn = ""
local assignAccept = ""
local assignCancel = ""
local assignPause = ""
local assigning = ""
local match = true
local assignedKeys = {}
local used = false
local confirm = false
local lastInput = ""
local checkInput = ""

function joyConf:init()

end

function joyConf:enter(previous, world)
    self.previous = previous
    assigning = "accel"
end

function joyConf:leave()
    assignAccel = ""
    assignDecel = ""
    assignLeftTurn = ""
    assignRightTurn = ""
    assignAccept = ""
    assignCancel = ""
    assignPause = ""
    assigning = ""
    match = true
    assignedKeys = {}
    used = false
    confirm = false
    lastInput = ""
    checkInput = ""
end

function joyConf:update(dt)
    if assigning == "accel" then
        if verifyinputs() then
                assignAccel = checkInput
                assignedKeys[checkInput] = true
                resetinput()
                assigning = "decel"
        end
    elseif assigning == "decel" then
        if verifyinputs() then
                assignDecel = checkInput
                assignedKeys[checkInput] = true
                resetinput()
                assigning = "leftTurn"
        end
    elseif assigning == "leftTurn" then
        if verifyinputs() then
                assignLeftTurn = checkInput
                assignedKeys[checkInput] = true
                resetinput()
                assigning = "rightTurn"
        end
    elseif assigning == "rightTurn" then
        if verifyinputs() then
                assignRightTurn = checkInput
                assignedKeys[checkInput] = true
                resetinput()
                assigning = "accept"
        end
    elseif assigning == "accept" then
        if verifyinputs() then
                assignAccept = checkInput
                assignedKeys[checkInput] = true
                resetinput()
                assigning = "cancel"
        end
    elseif assigning == "cancel" then
        if verifyinputs() then
                assignCancel = checkInput
                assignedKeys[checkInput] = true
                resetinput()
                assigning = "pause"
        end
    elseif assigning == "pause" then
        if verifyinputs() then
                assignPause = checkInput
                assignedKeys[checkInput] = true
                resetinput()
                assigning = "complete"
        end
    elseif assigning == "complete" then
        if confirm then
            mapgamepad(assignAccel, assignDecel, assignLeftTurn, assignRightTurn, assignAccept, assignCancel, assignStart)
            Gamestate.pop()
        end
    end
end

function joyConf:draw()
    printCentered(0, -love.graphics.getHeight()/2 + 34, "Controller Configuration", MonaXBoldLarge)

    if assigning == "accel" then
        if not used then
            if match then
                if lastInput == "" then
                    printCentered(0, 0, "Please select a joystick button for 'Accelerate'", MonaMedium)
                else
                    printCentered(0, 0, "Please confirm the joystick button for 'Accelerate'", MonaMedium) 
                end
            else
                printCentered(0, 0, "That button does not match. Please confirm the joystick button for 'Accelerate'", MonaMedium)
            end
        else
            printCentered(0, 0, "That button has already been assigned. Please select a different button", MonaMedium)
        end
    elseif assigning == "decel" then
        if not used then
            if match then
                if lastInput == "" then
                    printCentered(0, 0, "Please select a joystick button for 'Decelerate'", MonaMedium)
                else
                    printCentered(0, 0, "Please confirm the joystick button for 'Decelerate'", MonaMedium) 
                end
            else
                printCentered(0, 0, "That button does not match. Please confirm the joystick button for 'Decelerate'", MonaMedium)
            end
        else
            printCentered(0, 0, "That button has already been assigned. Please select a different button", MonaMedium)
        end
    elseif assigning == "leftTurn" then
        if not used then
            if match then
                if lastInput == "" then
                    printCentered(0, 0, "Please select a joystick button for 'Left Turn'", MonaMedium)
                else
                    printCentered(0, 0, "Please confirm the joystick button for 'Left Turn'", MonaMedium) 
                end
            else
                printCentered(0, 0, "That button does not match. Please confirm the joystick button for 'Left Turn'", MonaMedium)
            end
        else
            printCentered(0, 0, "That button has already been assigned. Please select a different button", MonaMedium)
        end
    elseif assigning == "rightTurn" then
        if not used then
            if match then
                if lastInput == "" then
                    printCentered(0, 0, "Please select a joystick button for 'Right Turn'", MonaMedium)
                else
                    printCentered(0, 0, "Please confirm the joystick button for 'Right Turn'", MonaMedium) 
                end
            else
                printCentered(0, 0, "That button does not match. Please confirm the joystick button for 'Right Turn'", MonaMedium)
            end
        else
            printCentered(0, 0, "That button has already been assigned. Please select a different button", MonaMedium)
        end
    elseif assigning == "accept" then
        if not used then
            if match then
                if lastInput == "" then
                    printCentered(0, 0, "Please select a joystick button for 'Accept'", MonaMedium)
                else
                    printCentered(0, 0, "Please confirm the joystick button for 'Accept'", MonaMedium) 
                end
            else
                printCentered(0, 0, "That button does not match. Please confirm the joystick button for 'Accept'", MonaMedium)
            end
        else
            printCentered(0, 0, "That button has already been assigned. Please select a different button", MonaMedium)
        end
    elseif assigning == "cancel" then
        if not used then
            if match then
                if lastInput == "" then
                    printCentered(0, 0, "Please select a joystick button for 'Cancel'", MonaMedium)
                else
                    printCentered(0, 0, "Please confirm the joystick button for 'Cancel'", MonaMedium) 
                end
            else
                printCentered(0, 0, "That button does not match. Please confirm the joystick button for 'Cancel'", MonaMedium)
            end
        else
            printCentered(0, 0, "That button has already been assigned. Please select a different button", MonaMedium)
        end
    elseif assigning == "pause" then
        if not used then
            if match then
                if lastInput == "" then
                    printCentered(0, 0, "Please select a joystick button for 'Pause'", MonaMedium)
                else
                    printCentered(0, 0, "Please confirm the joystick button for 'Pause'", MonaMedium) 
                end
            else
                printCentered(0, 0, "That button does not match. Please confirm the joystick button for 'Pause'", MonaMedium)
            end
        else
            printCentered(0, 0, "That button has already been assigned. Please select a different button", MonaMedium)
        end
    elseif assigning == "complete" then
        printCentered(0, 0, "Press 'Return' to accept configuration. Press 'Escape' to abort configuration.", MonaMedium)
    end
end

function joyConf:keyreleased(key)
    if key == "escape" then
        Gamestate.pop()
    end
    if key == "return" and assigning == "complete" then
        confirm = true
    end
end

function joyConf:joystickaxis(joystick, axis, value)
    if joystick == CurrentJoystick and value == -1 or value == 1 then
        local keyString = makekeystring("axis", axis, value)
        if lastInput == "" and not assignedKeys[keyString] then
            lastInput = keyString
            used = false
        elseif assignedKeys[keyString] then
            used = true
        else
            checkInput = keyString
            match = true
        end
        keyString = ""
    end
end
function joyConf:joystickpressed(joystick, button)
    if joystick == CurrentJoystick then
        local keyString = makekeystring("button", button)
        if lastInput == "" and not assignedKeys[keyString] then
            lastInput = keyString
            used = false
        elseif assignedKeys[keyString] then
            used = true
        else
            checkInput = keyString
            match = true
        end
        keyString = ""
    end
end
function joyConf:joystickhat (Joystick, hat, dir)
    if joystick == CurrentJoystick and dir == "u" or dir == "d" or dir == "l" or dir == "r" then
        local keyString = makekeystring("hat", hat, dir)
        if lastInput == "" and not assignedKeys[keyString] then
            lastInput = keyString
            used = false
        elseif assignedKeys[keyString] then
            used = true
        else
            checkInput = keyString
            match = true
        end
        keyString = ""
    end
end
-- function joyConf:joystickadded
-- function joyConf:joystickremoved
-- function joyConf:joystickreleased

function makekeystring(iType, ident, val)
    local key = ""
    local id = ident - 1
    local prefix = ""
    local postfix = ""

    if iType == "button" then
        prefix = "b"
    elseif iType == "axis" then
        if val == -1 then
            prefix = "-a"
        elseif val == 1 then
            prefix = "+a"
        end
    elseif iType == "hat" then
        prefix = "h"
        if val == "u" then
            postfix = ".1"
        elseif val == "d" then
            postfix = ".4"
        elseif val == "r" then
            postfix = ".2"
        elseif val == "l" then
            postfix = ".8"
        end
    end

    key = prefix .. tostring(id) .. postfix

    return key
end

function verifyinputs()
    if checkInput ~= "" and checkInput == lastInput then 
        return true
    elseif checkInput ~= "" then
        match = false
        checkInput = ""
        return false
    end

    return false
end

function resetinput()
    lastInput = ""
    checkInput = ""
    match = true
    used = false
end

