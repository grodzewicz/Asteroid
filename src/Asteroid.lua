--[[
    2025
                
    Author: Gregory Rodzewicz

    --Dependencies--

    A file to organize all of the global dependencies for the project, as
    well as the assets needed. This will keep main.lua less polluted.
]]

Asteroid = Class{}

local RNG = love.math.newRandomGenerator()



function Asteroid:init(world, size, id) -- Constructor takes a physics world.
    self.x = randomIntExc(0, love.graphics.getWidth(), 50, love.graphics.getWidth() - 50)
    self.y = randomIntExc(0, love.graphics.getHeight(), 50, love.graphics.getHeight() - 50)
    self.radius = size / 2
    self.angle = math.rad(love.math.random(0, 359))
    self.points = getPoints(size)
    self.body = love.physics.newPolygonBody(world, "dynamic", self.points)
    self.body:setLinearDamping(0)
    self.body:setX(self.x)
    self.body:setY(self.y)
    self.body:setAngle(self.angle)
    self.body:setLinearVelocity(math.cos(self.angle) * 100, math.sin(self.angle) * 100)
    self.body:setUserData(id)
    print("Asteroid created at: " .. tostring(self.body:getX()) .. ", " .. tostring(self.body:getY()) .. " with angle: " .. tostring(self.angle))
end

function Asteroid:update(dt)
    self.x, self.y = self.body:getPosition()
    self.angle = self.body:getAngle()
end

function Asteroid:render()
    if self.body:getX() < 0 then
        self.body:setX(love.graphics.getWidth())
    elseif self.body:getX() > love.graphics.getWidth() then
        self.body:setX(1)
    end
    if self.body:getY() < 0 then
        self.body:setY(love.graphics.getHeight())
    elseif self.body:getY() > love.graphics.getHeight() then
        self.body:setY(1)
    end

    love.graphics.polygon("line", self.body:getWorldPoints(self.body:getShape():getPoints()))

end

function Asteroid:split()

end

function Asteroid:destroy()

end

function Asteroid:collide()

end

function getPoints(size)
    local points = {}
    local verticies = love.math.random(5,8)
    for i = 1, verticies do
        local angle = (i - 1) * love.math.random(((360 / verticies) * 0.8), ((360 / verticies) * 1.2))
        local x = math.cos(math.rad(angle)) * size / 2
        local y = math.sin(math.rad(angle)) * size / 2
        table.insert(points, x)
        table.insert(points, y)
    end

    return points
end

function randomIntExc(min, max, exMin, exMax)
    local excludedCount = (exMax - exMin) + 1 --number of excluded integers
    local validCount = (max - min) + 1 - excludedCount --number of valid integers

    --get a random number from the valid range
    local val = love.math.random(1, validCount)
    local result = min + val -1

    --check if the result is in the excluded range and push it out if it is
    if result >= exMin then
        result = result + excludedCount
    end
    
    return result
end

