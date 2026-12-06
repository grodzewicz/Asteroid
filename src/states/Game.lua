--[[
    2025
                
    Author: Gregory Rodzewicz

    --game--

    A file that contains all of the definitions and methods for the gamestate 'game'
    used along with the gamestate library.
]]

game = {} -- previously: Gamestate.new()

local shipSize = 30
local lrgAsteroid = {135, 3}
local medAsteroid = {90, 2}
local smlAsteroid = {45, 1}
local asteroidCount = 1
local missleCount = 1
local indexToRemoveMiss = {}
local indexToRemoveAst = {}
local playerHit = false
local gameLevel = 1

function game:init()
    self.player = nil
    self.asteroid = {}
    self.missle = {}
end

function game:enter(previous, level)
    print ("Game:Entering game state.")
    self.from = previous
    gameLevel = level or 1
    self.gWorld = love.physics.newWorld(0, 0)
    self.gWorld:setCallbacks(beginContact, endContact, preSolve, postSolve)
    self.player = Player(self.gWorld, shipSize)
    for i = 1, gameLevel do
        table.insert(self.asteroid, asteroidCount, Asteroid(self.gWorld, lrgAsteroid, asteroidCount))
        asteroidCount = asteroidCount + 1
    end
end

-- function game:resume()

function game:leave()
    print ("Game:Leaving game state.")
    if not self.player.destroyed then
        self.player:destroy()
    end
    self.player = nil
    for i, asteroid in ipairs(self.asteroid) do
        if not asteroid.destroyed then
            asteroid:destroy()
        end
        asteroid = nil
    end
    self.asteroid = {}
    indexToRemoveAst = {}
    asteroidCount = 1
    for i, missle in ipairs(self.missle) do
        if not missle.destroyed then
            missle:destroy()
        end
        missle = nil
    end
    self.missle = {}
    indexToRemoveMiss = {}
    missleCount = 1
    self.gWorld:destroy()
    self.gWorld = nil
end

-- function game:quit()

function game:update(dt)
    print ("Game:Updating game state. Number of asteroids: " .. tostring(#self.asteroid) .. ", Number of missles: " .. tostring(#self.missle))
    self.gWorld:update(dt)
    -- START OPERATIONS FOR PLAYER UPDATES
    if self.player:update(dt, playerHit) then
        print("Game:Player has been destroyed. Game over.")
        playerHit = false -- Reset the playerHit flag after processing the update
        self.player:destroy()
        Gamestate.switch(gameOver)
        print("Game:Switching to game over state.")
        return
    end
    playerHit = false -- Reset the playerHit flag after processing the update
    -- END OPERATIONS FOR PLAYER UPDATES
    -- START OPERATIONS FOR ASTEROID UPDATES AND REMOVAL
    print("Game:Begin update for asteroids.")
    local levelUpTriggered = true
    for i, asteroid in ipairs(self.asteroid) do
        asteroid:update(dt, indexToRemoveAst)
        if asteroid:split() then
            if asteroid.size == 135 then
                table.insert(self.asteroid, asteroidCount, Asteroid(self.gWorld, medAsteroid, asteroidCount, asteroid.x + 50, asteroid.y))
                asteroidCount = asteroidCount + 1
                table.insert(self.asteroid, asteroidCount, Asteroid(self.gWorld, medAsteroid, asteroidCount, asteroid.x - 50, asteroid.y))
                asteroidCount = asteroidCount + 1
            elseif asteroid.size == 90 then
                table.insert(self.asteroid, asteroidCount, Asteroid(self.gWorld, smlAsteroid, asteroidCount, asteroid.x, asteroid.y + 30))
                asteroidCount = asteroidCount + 1
                table.insert(self.asteroid, asteroidCount, Asteroid(self.gWorld, smlAsteroid, asteroidCount, asteroid.x, asteroid.y - 30))
                asteroidCount = asteroidCount + 1
            end
        end
        if not asteroid.destroyed then
            levelUpTriggered = false
        end
    end
    for i = #indexToRemoveAst, 1, -1 do
        indexToRemoveAst[i] = nil
    end
    if levelUpTriggered then
        print("Game:Level up! All asteroids destroyed.")
        Gamestate.switch(levelUp, gameLevel)
        print("Game:Switching to level up state.")
        return
    end
    print("Game:End update for asteroids.")
    -- END OPERATIONS FOR ASTEROID UPDATES AND REMOVAL
    -- START OPERATIONS FOR MISSLE UPDATES AND REMOVAL
    print("Game:Begin update for missles.")
    for i, missle in ipairs(self.missle) do
        if missle:update(dt) then
            missle.destroyed = true
            missle.body:destroy()
        end
    end
    for i = #indexToRemoveMiss, 1, -1 do
        local idx = indexToRemoveMiss[i]
        self.missle[idx]:destroy()
    end
    for i = #indexToRemoveMiss, 1, -1 do
        indexToRemoveMiss[i] = nil
    end
    print("Game:End update for missles.")
    -- END OPERATIONS FOR MISSLE UPDATES AND REMOVAL
end

-- function game:threaderror
-- function game:lowmemory
-- function game:filedropped
-- function game:directorydropped

function game:draw()
    love.graphics.setColor(2/255, 189/255, 89/255)
    love.graphics.print("The current framerate is: " .. tostring(love.timer.getFPS()) .. " FPS. The number of bodies in the world is: " .. tostring(self.gWorld:getBodyCount()), 10, 10)
    love.graphics.print("Player Health: " .. tostring(self.player.health) .. "/" .. tostring(self.player.maxHealth) .. ". Player immunity: " .. tostring(self.player.immune) .. ". Immunity Timer: " .. tostring(self.player.immuneTimer), 10, 30)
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
    print("Game:COLLISION DETECTED between: " .. tostring(bodyA) .. " and " .. tostring(bodyB))
    if isBodyA then
        print("Game:Body A is a bullet.")
        if not isBodyB and bodyB ~= "player" then
            print("Game:Asteroid hit by bullet. Destroying asteroid and bullet.")
            indexToRemoveMiss[#indexToRemoveMiss + 1] = bodyA
            indexToRemoveAst[#indexToRemoveAst + 1] = bodyB
        end
    elseif isBodyB then
        print("Game:Body B is a bullet.")
        if not isBodyA and bodyA ~= "player" then
            print("Game:Asteroid hit by bullet. Destroying asteroid and bullet.")
            indexToRemoveMiss[#indexToRemoveMiss + 1] = bodyB
            indexToRemoveAst[#indexToRemoveAst + 1] = bodyA
        end
    else if bodyA == "player" or bodyB == "player" then
        print("Game:Player hit by asteroid. Game over.")
        -- Handle game over logic here (e.g., transition to a game over state)
        playerHit = true
    else
        print("Game:Neither body is a bullet. Collision between: " .. tostring(bodyA) .. " and " .. tostring(bodyB))
    end
end
end


function endContact(a, b, coll)
end

function preSolve(a, b, coll)
end

function postSolve(a, b, coll, normalimpulse1, tangentimpulse1, normalimpulse2, tangentimpulse2)
end

