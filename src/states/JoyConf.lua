--[[
    2026
                
    Author: Gregory Rodzewicz

    --JoyConf--

    A file that contains all of the definitions and methods for the gamestate 
    'joyConf' used along with the gamestate library.
]]

joyConf = {} -- previously: Gamestate.new()

local accel = ""
local decel = ""
local leftTurn = ""
local rightTurn = ""
local accept = ""
local cancel = ""
local pause = ""
local assignAccel = {}
local assignDecel = {}
local assignLeftTurn = {}
local assignRightTurn = {}
local assignAccept = {}
local assignCancel = {}
local assignPause = {}
local assigning = "accel"
local lastPressed = ""
local lastAxis = ""
local lastAxisVal = ""
local lastHat = ""
local lastHatDir = ""
local checkPressed = ""
local checkAxis = ""
local checkAxisVal = ""
local checkHat = ""
local checkHatDir = ""
local match = true
local assignedKeys = {}
local keyString = ""
local used = false

function joyConf:init()

end

function joyConf:enter(previous, world)
    self.previous = previous

end

function joyConf:update(dt)
    if assigning == "accel" then
        if lastPressed ~= "" then
            if checkPressed == lastPressed then
                assignAccel = {"button", checkPressed}
                keyString = "b" .. tostring(checkPressed)
                assignedKeys[keyString] = true
                accel = checkPressed
                lastPressed = ""
                checkPressed = ""
                keystriing = ""
                assigning = "decel"
            else
                match = false
                checkPressed = ""
            end
        elseif lastAxis ~= "" then
            if checkAxis ~= "" then
                if checkAxis == lastAxis and checkAxisVal == lastAxisVal then
                    assignAccel = {"axis", checkAxis, checkAxisVal}
                    if checkAxisVal == -1 then
                        keyString = "-a" .. tostring(checkAxis)
                    elseif checkAxisVal == 1 then
                        keystring = "+a" .. tostring(checkAxis)
                    end
                    assignedKeys[keyString] = true
                    accel = checkAxis
                    lastAxis = ""
                    lastAxisVal = ""
                    checkAxis = ""
                    checkAxisVal = ""
                    keyString = ""
                    assigning = "decel"
                else
                    match = false
                    checkAxis = ""
                    checkAxisVal = ""
                end
            end
        elseif lastHat ~= "" then
            if checkHat == lastHat then
                assignAccel = {"hat", checkHat, checkHatDir}
                keyString = "h" .. tostring(checkHat)
                assignedKeys[keyString] = true
                accel = checkHat
                lastHat = ""
                lastHatDir = ""
                checkHat = ""
                checkHatDir = ""
                keyString = ""
                assigning = "decel"
            else
                match = false
                checkHat = ""
                checkHatDir = ""
            end
        end
    elseif assigning == "decel" then
        if lastPressed ~= "" then
            if checkPressed == lastPressed then
                assignDecel = {"button", checkPressed}
                keyString = "b" .. tostring(checkPressed)
                assignedKeys[keyString] = true
                accel = checkPressed
                lastPressed = ""
                checkPressed = ""
                keystriing = ""
                assigning = "leftTurn"
            else
                match = false
                checkPressed = ""
            end
        elseif lastAxis ~= "" then
            if checkAxis == lastAxis then
                assignDecel = {"axis", checkAxis, checkAxisVal}
                    if checkAxisVal == -1 then
                        keyString = "-a" .. tostring(checkAxis)
                    elseif checkAxisVal == 1 then
                        keystring = "+a" .. tostring(checkAxis)
                    end
                assignedKeys[keyString] = true
                decel = checkAxis
                lastAxis = ""
                lastAxisVal = ""
                checkAxis = ""
                checkAxisVal = ""
                keyString = ""
                assigning = "leftTurn"
            else
                match = false
                checkAxis = ""
                checkAxisVal = ""
            end
        elseif lastHat ~= "" then
            if checkHat == lastHat then
                assignDecel = {"hat", checkHat, checkHatDir}
                keyString = "h" .. tostring(checkHat)
                assignedKeys[keyString] = true
                decel = checkHat
                lastHat = ""
                lastHatDir = ""
                checkHat = ""
                checkHatDir = ""
                keyString = ""
                assigning = "leftTurn"
            else
                match = false
                checkHat = ""
                checkHatDir = ""
            end
        end
    elseif assigning == "leftTurn" then
        if lastPressed ~= "" then
            if checkPressed == lastPressed then
                assignLeftTurn = {"button", checkPressed}
                keyString = "b" .. tostring(checkPressed)
                assignedKeys[keyString] = true
                leftTurn = checkPressed
                lastPressed = ""
                checkPressed = ""
                keystriing = ""
                assigning = "rightTurn"
            else
                match = false
                checkPressed = ""
            end
        elseif lastAxis ~= "" then
            if checkAxis == lastAxis then
                assignLeftTurn = {"axis", checkAxis, checkAxisVal}
                    if checkAxisVal == -1 then
                        keyString = "-a" .. tostring(checkAxis)
                    elseif checkAxisVal == 1 then
                        keystring = "+a" .. tostring(checkAxis)
                    end
                assignedKeys[keyString] = true
                leftTurn = checkAxis
                lastAxis = ""
                lastAxisVal = ""
                checkAxis = ""
                checkAxisVal = ""
                keyString = ""
                assigning = "rightTurn"
            else
                match = false
                checkAxis = ""
                checkAxisVal = ""
            end
        elseif lastHat ~= "" then
            if checkHat == lastHat then
                assignLeftTurn = {"hat", checkHat, checkHatDir}
                keyString = "h" .. tostring(checkHat)
                assignedKeys[keyString] = true
                leftTurn = checkHat
                lastHat = ""
                lastHatDir = ""
                checkHat = ""
                checkHatDir = ""
                keyString = ""
                assigning = "rightTurn"
            else
                match = false
                checkHat = ""
                checkHatDir = ""
            end
        end
    elseif assigning == "rightTurn" then
        if lastPressed ~= "" then
            if checkPressed == lastPressed then
                assignRightTurn = {"button", checkPressed}
                keyString = "b" .. tostring(checkPressed)
                assignedKeys[keyString] = true
                rightTurn = checkPressed
                lastPressed = ""
                checkPressed = ""
                keystriing = ""
                assigning = "accept"
            else
                match = false
                checkPressed = ""
            end
        elseif lastAxis ~= "" then
            if checkAxis == lastAxis then
                assignRightTurn = {"axis", checkAxis, checkAxisVal}
                    if checkAxisVal == -1 then
                        keyString = "-a" .. tostring(checkAxis)
                    elseif checkAxisVal == 1 then
                        keystring = "+a" .. tostring(checkAxis)
                    end
                assignedKeys[keyString] = true
                rightTurn = checkAxis
                lastAxis = ""
                lastAxisVal = ""
                checkAxis = ""
                checkAxisVal = ""
                keyString = ""
                assigning = "accept"
            else
                match = false
                checkAxis = ""
                checkAxisVal = ""
            end
        elseif lastHat ~= "" then
            if checkHat == lastHat then
                assignRightTurn = {"hat", checkHat, checkHatDir}
                keyString = "h" .. tostring(checkHat)
                assignedKeys[keyString] = true
                rightTurn = checkHat
                lastHat = ""
                lastHatDir = ""
                checkHat = ""
                checkHatDir = ""
                keyString = ""
                assigning = "accept"
            else
                match = false
                checkHat = ""
                checkHatDir = ""
            end
        end
    elseif assigning == "accept" then
        if lastPressed ~= "" then
            if checkPressed == lastPressed then
                assignAccept = {"button", checkPressed}
                keyString = "b" .. tostring(checkPressed)
                assignedKeys[keyString] = true
                accept = checkPressed
                lastPressed = ""
                checkPressed = ""
                keystriing = ""
                assigning = "cancel"
            else
                match = false
                checkPressed = ""
            end
        elseif lastAxis ~= "" then
            if checkAxis == lastAxis then
                assignAccept = {"axis", checkAxis, checkAxisVal}
                    if checkAxisVal == -1 then
                        keyString = "-a" .. tostring(checkAxis)
                    elseif checkAxisVal == 1 then
                        keystring = "+a" .. tostring(checkAxis)
                    end
                assignedKeys[keyString] = true
                accept = checkAxis
                lastAxis = ""
                lastAxisVal = ""
                checkAxis = ""
                checkAxisVal = ""
                keyString = ""
                assigning = "cancel"
            else
                match = false
                checkAxis = ""
                checkAxisVal = ""
            end
        elseif lastHat ~= "" then
            if checkHat == lastHat then
                assignAccept = {"hat", checkHat, checkHatDir}
                keyString = "h" .. tostring(checkHat)
                assignedKeys[keyString] = true
                accept = checkHat
                lastHat = ""
                lastHatDir = ""
                checkHat = ""
                checkHatDir = ""
                keyString = ""
                assigning = "cancel"
            else
                match = false
                checkHat = ""
                checkHatDir = ""
            end
        end
    elseif assigning == "cancel" then
        if lastPressed ~= "" then
            if checkPressed == lastPressed then
                assignCancel = {"button", checkPressed}
                    if checkAxisVal == -1 then
                        keyString = "-a" .. tostring(checkAxis)
                    elseif checkAxisVal == 1 then
                        keystring = "+a" .. tostring(checkAxis)
                    end
                assignedKeys[keyString] = true
                cancel = checkPressed
                lastPressed = ""
                checkPressed = ""
                keystriing = ""
                assigning = "pause"
            else
                match = false
                checkPressed = ""
            end
        elseif lastAxis ~= "" then
            if checkAxis == lastAxis then
                assignCancel = {"axis", checkAxis, checkAxisVal}
                keyString = "a" .. tostring(checkAxis)
                assignedKeys[keyString] = true
                cancel = checkAxis
                lastAxis = ""
                lastAxisVal = ""
                checkAxis = ""
                checkAxisVal = ""
                keyString = ""
                assigning = "pause"
            else
                match = false
                checkAxis = ""
                checkAxisVal = ""
            end
        elseif lastHat ~= "" then
            if checkHat == lastHat then
                assignCancel = {"hat", checkHat, checkHatDir}
                keyString = "h" .. tostring(checkHat)
                assignedKeys[keyString] = true
                cancel = checkHat
                lastHat = ""
                lastHatDir = ""
                checkHat = ""
                checkHatDir = ""
                keyString = ""
                assigning = "pause"
            else
                match = false
                checkHat = ""
                checkHatDir = ""
            end
        end
    elseif assigning == "pause" then
        if lastPressed ~= "" then
            if checkPressed == lastPressed then
                assignPause = {"button", checkPressed}
                keyString = "b" .. tostring(checkPressed)
                assignedKeys[keyString] = true
                pause = checkPressed
                lastPressed = ""
                checkPressed = ""
                keystriing = ""
                assigning = "complete"
            else
                match = false
                checkPressed = ""
            end
        elseif lastAxis ~= "" then
            if checkAxis == lastAxis then
                assignPause = {"axis", checkAxis, checkAxisVal}
                    if checkAxisVal == -1 then
                        keyString = "-a" .. tostring(checkAxis)
                    elseif checkAxisVal == 1 then
                        keystring = "+a" .. tostring(checkAxis)
                    end
                assignedKeys[keyString] = true
                pause = checkAxis
                lastAxis = ""
                lastAxisVal = ""
                checkAxis = ""
                checkAxisVal = ""
                keyString = ""
                assigning = "complete"
            else
                match = false
                checkAxis = ""
                checkAxisVal = ""
            end
        elseif lastHat ~= "" then
            if checkHat == lastHat then
                assignPause = {"hat", checkHat, checkHatDir}
                keyString = "h" .. tostring(checkHat)
                assignedKeys[keyString] = true
                pause = checkHat
                lastHat = ""
                lastHatDir = ""
                checkHat = ""
                checkHatDir = ""
                keyString = ""
                assigning = "complete"
            else
                match = false
                checkHat = ""
                checkHatDir = ""
            end
        end
    elseif assigning == "complete" then

    end
end

function joyConf:draw()
    printCentered(0, -love.graphics.getHeight()/2 + 34, "Controller Configuration", MonaXBoldLarge)
    love.graphics.setFont(MonaSmall)
    love.graphics.print("assigning: " .. tostring(assigning), 5, 5)
    love.graphics.print("lastPressed: " .. tostring(lastPressed), 5, 20)
    love.graphics.print("lastAxis: " .. tostring(lastAxis), 5, 35)
    love.graphics.print("lastAxisVal: " .. tostring(lastAxisVal), 5, 50)
    love.graphics.print("lastHat: " .. tostring(lastHat), 5, 65)
    love.graphics.print("lastHatDir: " .. tostring(lastHatDir), 5, 80)
    love.graphics.print("checkPressed: " .. tostring(checkPressed), 5, 95)
    love.graphics.print("checkAxis: " .. tostring(checkAxis), 5, 110)
    love.graphics.print("checkAxisVal: " .. tostring(checkAxisVal), 5, 125)
    love.graphics.print("checkHat: " .. tostring(checkHat), 5, 140)
    love.graphics.print("checkHatDir: " .. tostring(checkHatDir), 5, 155)
    love.graphics.print("keyString: " .. tostring(keyString), 5, 170)
    love.graphics.print("match: " .. tostring(match), 5, 185)
    love.graphics.print("used: " .. tostring(used), 5, 200)

    if assigning == "accel" then
        if not used then
            if match then
                if lastPressed == "" and lastAxis == "" and lastHat == "" then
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
                if lastPressed == "" and lastAxis == "" and lastHat == "" then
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
                if lastPressed == "" and lastAxis == "" and lastHat == "" then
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
                if lastPressed == "" and lastAxis == "" and lastHat == "" then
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
                if lastPressed == "" and lastAxis == "" and lastHat == "" then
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
                if lastPressed == "" and lastAxis == "" and lastHat == "" then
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
                if lastPressed == "" and lastAxis == "" and lastHat == "" then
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

    end
end

function joyConf:keyreleased(key)
    if key == "escape" then
        Gamestate.pop()
    end
end

-- function joyConf:joystickadded
-- function joyConf:joystickremoved

function joyConf:joystickaxis(joystick, axis, value)
    print("Joystick axis pressed")
    if joystick == CurrentJoystick and value == -1 or value == 1 then
        print("Joystick was current")
        if value == -1 then
            keyString = "-a" .. tostring(axis)
        elseif value == 1 then
            keyString = "+a" .. tostring(axis)
        end
        print("Key string is: " .. keyString)
        if lastAxis == "" and not assignedKeys[keyString] then
            print("lastAxis == '' and not assignedKeys[keyString]. Assigning lastAxis and lastAxisVal")
            lastAxis = axis
            lastAxisVal = value
            used = false
            print("lastAxis: " .. tostring(lastAxis))
            print("lastAxisVal: " .. tostring(lastAxisVal))
            print("used: " .. tostring(used))
        elseif assignedKeys[keyString] then
            print("assignedKeys[keyString]. Assigning used = true")
            used = true
            print("used: " .. tostring(used))
        else
            print("Last case. Set checkAxis and checkAxisVal")
            checkAxis = axis
            checkAxisVal = value
            match = true
            print("checkAxis: " .. tostring(checkAxis))
            print("checkAxisVal: " .. tostring(checkAxisVal))
            print("used: " .. tostring(used))
            print("match: " .. tostring(match))
        end
        keyString = ""
    end
end
function joyConf:joystickpressed(joystick, button)
    if joystick == CurrentJoystick then
        keyString = "b" .. tostring(button)
        if lastPressed == "" and not assignedKeys[keyString] then
            lastPressed = button
            used = false
        elseif assignedKeys[keyString] then
            used = true
        else
            checkPressed = button
            match = true
        end
        keyString = ""
    end
end

-- function joyConf:joystickreleased

function joyConf:joystickhat (Joystick, hat, dir)
    if joystick == CurrentJoystick then
        keyString = "h" .. tostring(hat)
        if lastHat == "" and not assignedKeys[keyString] then
            lastHat = hat
            lastHatDir = dir
            used = false
        elseif assignedKeys[keyString] then
            used = true
        else
            checkHat = hat
            checkHatDir = dir
            match = true
        end
        keyString = ""
    end
end
