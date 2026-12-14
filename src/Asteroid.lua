--[[
    2025
                
    Author: Gregory Rodzewicz

    --Dependencies--

    A file to organize all of the global dependencies for the project, as
    well as the assets needed. This will keep main.lua less polluted.
]]

Asteroid = Class{}

function Asteroid:init(world, stats, id, x, y) -- Constructor takes a physics world.
    self.x = x or randomIntExc(0, love.graphics.getWidth(), 50, love.graphics.getWidth() - 50)
    self.y = y or randomIntExc(0, love.graphics.getHeight(), 50, love.graphics.getHeight() - 50)
    self.id = id
    self.size = stats[1]
    self.radius = self.size / 2
    self.health = stats[2]
    self.maxHealth = stats[2]
    self.destroyed = false
    self.angle = math.rad(love.math.random(0, 359))
    self.points = getPoints(self.size)
    self.body = love.physics.newPolygonBody(world, "dynamic", self.points)
    self.body:setLinearDamping(0)
    self.body:setX(self.x)
    self.body:setY(self.y)
    self.body:setAngle(self.angle)
    self.body:setLinearVelocity(math.cos(self.angle) * 100, math.sin(self.angle) * 100)
    self.body:setUserData(self.id)
    --print("Asteroid:Asteroid created with ID: " .. tostring(id) .. " at position (" .. tostring(self.x) .. ", " .. tostring(self.y) .. ") with size " .. tostring(self.size) .. " and health " .. tostring(self.health))
end

function Asteroid:update(dt, hits)
    if not self.destroyed then
        self.x, self.y = self.body:getPosition()
        for i, hit in ipairs(hits) do
            if hit == self.id then
                self.health = self.health - 1
            end
        end
        --print("Asteroid:Asteroid ID: " .. tostring(self.id) .. " has health: " .. tostring(self.health))
    end
end

function Asteroid:render()
    --print ("Asteroid:Checking asteroid ID: " .. tostring(self.id) .. " at position (" .. tostring(self.x) .. ", " .. tostring(self.y) .. ") with size " .. tostring(self.size) .. " and health " .. tostring(self.health) .. " and destroyed status: " .. tostring(self.destroyed))
    if not self.destroyed then
        --print ("Drawing asteroid ID: " .. tostring(self.id) .. " at position (" .. tostring(self.x) .. ", " .. tostring(self.y) .. ") with size " .. tostring(self.size) .. " and health " .. tostring(self.health) .. " and destroyed status: " .. tostring(self.destroyed))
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
end

function Asteroid:split()
    if not self.destroyed then
        --print("Asteroid:Checking if asteroid ID: " .. tostring(self.id) .. " can split. Current health: " .. tostring(self.health))
        if self.health < 1 then
            --print("Asteroid:Asteroid ID: " .. tostring(self.id) .. " is splitting.")
            self:destroy()
            return true
        else
            return false
        end
    end
end

function Asteroid:destroy()
    --print("Asteroid:Destroying asteroid ID: " .. tostring(self.id))
    self.destroyed = true
    --print("Asteroid:Asteroid ID: " .. tostring(self.id) .. " destroyed. Destroyed status: " .. tostring(self.destroyed))
    self.body:destroy()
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

