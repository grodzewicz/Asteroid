--[[
    2026
                
    Author: Gregory Rodzewicz

    --Missle--

    A file to define all of the attributes of the missle class. This
    file also contains the definitions for all of the classes methods.
]]

Missle = Class{}

function Missle:init(world, x, y, angle, id) -- Constructor takes a physics world
    self.x = x
    self.y = y
    self.angle = angle
    self.destroyed = false
    self.body = love.physics.newCircleBody(world, "dynamic", self.x, self.y, 3)
    self.body:setLinearDamping(0)
    self.body:setAngle(self.angle)
    self.body:setBullet(true)
    self.body:setLinearVelocity(math.cos(self.angle) * 500, math.sin(self.angle) * 500)
    self.body:setUserData(id)
end

function Missle:update(dt)
    if not self.destroyed then
        if self.body:getX() < 2 then
            return true
        elseif self.body:getX() > love.graphics.getWidth() - 2 then
            return true
        end
        if self.body:getY() < 2 then
            return true
        elseif self.body:getY() > love.graphics.getHeight() - 2 then
            return true
        end
    end
end

function Missle:render()
    if not self.destroyed then
        love.graphics.circle("fill", self.body:getX(), self.body:getY(), 3)
    end
end

function Missle:destroy()
    print("Missle:Missle " .. tostring(self.body:getUserData()) .. " Destroyed")
    self.destroyed = true
    self.body:destroy()
end
