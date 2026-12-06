--[[
    2025
                
    Author: Gregory Rodzewicz

    --game--

    A file that contains all of the definitions and methods for the gamestate 'game'
    used along with the gamestate library.
]]

game = {} -- previously: Gamestate.new()

local shipSize = 30
local lrgAsteroid = 90
local medAsteroid = 60
local smlAsteroid = 30
local asteroidCount = 1
local missleCount = 1
local indexToRemoveMiss = {}
local indexToRemoveAst = {}



function game:init()
    self.player = nil
    self.asteroid = {}
    self.missle = {}
end

function game:enter(previous)
    self.from = previous
    self.gWorld = love.physics.newWorld(0, 0)
    self.gWorld:setCallbacks(beginContact, endContact, preSolve, postSolve)
    self.player = Player(self.gWorld, shipSize)
    for i = 1, 1 do
        table.insert(self.asteroid, asteroidCount, Asteroid(self.gWorld, lrgAsteroid, "asteroid" .. tostring(asteroidCount)))
        asteroidCount = asteroidCount + 1
    end
end
-- function game:resume()
-- function game:leave()
-- function game:quit()

function game:update(dt)
    self.gWorld:update(dt)
    --print("WORLD UPDATE:The number of bodies in the world is: " .. tostring(self.gWorld:getBodyCount()))
    self.player:update(dt)
    for i, asteroid in ipairs(self.asteroid) do
        asteroid:update(dt)
    end
    -- START OPERATIONS FOR MISSLE UPDATES AND REMOVAL
    for i, missle in ipairs(self.missle) do
        if missle:update(dt) then
            missle.destroyed = true
            missle.body:destroy()
        end
    end
    for i = #indexToRemoveMiss, 1, -1 do
        local idx = indexToRemoveMiss[i]
        self.missle[idx]:destroy()
        --table.remove(self.missle, idx)
        --missleCount = missleCount - 1
    end
    for i = #indexToRemoveMiss, 1, -1 do
        indexToRemoveMiss[i] = nil
    end
    -- END OPERATIONS FOR MISSLE UPDATES AND REMOVAL
end
-- function game:threaderror
-- function game:lowmemory
-- function game:filedropped
-- function game:directorydropped

function game:draw()
    love.graphics.setColor(2/255, 189/255, 89/255)
    love.graphics.print("The current framerate is: " .. tostring(love.timer.getFPS()) .. " FPS. The number of bodies in the world is: " .. tostring(self.gWorld:getBodyCount()))
    love.graphics.setColor(1,1,1)
    self.player:render()
    for i, asteroid in ipairs(self.asteroid) do
        asteroid:render()
    end
    for i, missle in ipairs(self.missle) do
        missle:render()
    end
end
-- function game:visible
-- function game:focus
-- function game:resize
-- function game:displayrotated

function game:keypressed(key)
    if key == "w" then
        self.player:move("up")
    elseif key == "s" then
        self.player:move("down")
    elseif key == "a" then
        self.player:move("left")
    elseif key == "d" then
        self.player:move("right")
    elseif key == "space" then
        for i = 1, 1 do
            table.insert(self.missle, missleCount, Missle(self.gWorld, 
                self.player.body:getX()  + ((4 / 3) * self.player.radius + 2) * math.cos(self.player.body:getAngle() - math.rad(90)), 
                self.player.body:getY() + ((4 / 3) * self.player.radius + 2) * math.sin(self.player.body:getAngle() - math.rad(90)), 
                self.player.body:getAngle() - math.rad(90), missleCount))
            missleCount = missleCount + 1
        end
    end
end
function game:keyreleased(key)
    if key == "w" then
        self.player:move("up")
    elseif key == "s" then
        self.player:move("down")
    end
end
-- function game:textinput
-- function game:textedited

-- function game:mousefocus
-- function game:mousemoved
-- function game:mousepressed
-- function game:mousereleased
-- function game:wheelmoved

-- function game:joystickadded
-- function game:joystickremoved
-- function game:joystickaxis
-- function game:joystickpressed
-- function game:joystickreleased
-- function game:joystickhat

-- function game:gamepadaxis
-- function game:gamepadpressed
-- function game:gamepadreleased

-- function game:touchmoved
-- function game:touchpressed
-- function game:touchreleased

function beginContact(a, b, coll)
    local bodyA = a:getBody():getUserData()
    local bodyB = b:getBody():getUserData()
    local isBodyA = a:getBody():isBullet()
    local isBodyB = b:getBody():isBullet()
    print("COLLISION DETECTED between: " .. tostring(bodyA) .. " and " .. tostring(bodyB))
    if isBodyA then
        print("Body A is a bullet.")
        if not isBodyB and bodyB ~= "player" then
            print("Asteroid hit by bullet. Destroying asteroid and bullet.")
            indexToRemoveMiss[#indexToRemoveMiss + 1] = a:getBody():getUserData()
        end
    elseif isBodyB then
        print("Body B is a bullet.")
        if not isBodyA and bodyA ~= "player" then
            print("Asteroid hit by bullet. Destroying asteroid and bullet.")
            indexToRemoveMiss[#indexToRemoveMiss + 1] = b:getBody():getUserData()
        end
    else
        print("Neither body is a bullet. Collision between: " .. tostring(bodyA) .. " and " .. tostring(bodyB))
    end

end

function endContact(a, b, coll)
end

function preSolve(a, b, coll)
end

function postSolve(a, b, coll, normalimpulse1, tangentimpulse1, normalimpulse2, tangentimpulse2)
end

