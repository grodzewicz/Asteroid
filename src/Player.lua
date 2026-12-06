--[[
    2025
                
    Author: Gregory Rodzewicz

    --Player--

    A file to define all of the attributes of the player class. This
    file also contains the definitions for all of the classes methods.
]]

Player = Class{}


function Player:init(world, size) -- Constructor takes a physics world
    self.x = love.graphics.getWidth() / 2
    self.y = love.graphics.getHeight() / 2
    self.radius = size / 2
    self.angle = math.rad(90)
    self.body = love.physics.newPolygonBody(world, "dynamic", 
        self.x + ((4 / 3) * self.radius) * math.cos(self.angle),
        self.y - ((4 / 3) * self.radius) * math.sin(self.angle),
        self.x - self.radius * ((2 / 3) * math.cos(self.angle) + math.sin(self.angle)),
        self.y + self.radius * ((2 / 3) * math.sin(self.angle) - math.cos(self.angle)),
        self.x - self.radius * ((2 / 3) * math.cos(self.angle) - math.sin(self.angle)),
        self.y + self.radius * ((2 / 3) * math.sin(self.angle) + math.cos(self.angle)))
    self.body:setLinearDamping(0.4)
    self.body:setUserData("player")
end

function Player:move(direction)
    local dx = math.cos(self.body:getAngle() + math.rad(90))
    local dy = math.sin(self.body:getAngle() + math.rad(90))
    local forwardForce = 500
    local angle = self.body:getAngle()
    --print("Movement vector: (" .. dx .. ", " .. dy .. ")")
    if direction == "up" then
        self.body:applyForce(-dx * forwardForce, dy * -forwardForce)
        --self.body:applyForce(0, 500)
    elseif direction == "down" then
        self.body:applyForce(-dx * -forwardForce, dy * forwardForce)
        --self.body:applyForce(0, -500)
    elseif direction == "left" then
        self.body:setAngularVelocity(0)
        self.body:setAngle(angle - 15 * love.timer.getDelta())
        --self.body:applyForce(-500, 0)
    elseif direction == "right" then
        self.body:setAngularVelocity(0)
        self.body:setAngle(angle + 15 * love.timer.getDelta())
        --self.body:applyForce(500, 0)
    end
end


function Player:update(dt)
    self.x, self.y = self.body:getPosition()
    self.angle = self.body:getAngle()
    --print("Player position: (" .. self.x .. ", " .. self.y .. ")")
    local pAngle = math.deg(self.angle)
    if pAngle < 0 then
        pAngle = pAngle + 360
    elseif pAngle > 360 then
        pAngle = pAngle - 360
    end
    --print("Player angle: " .. pAngle)
end

function Player:render()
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
    if debugging then
        love.graphics.setColor(212/255,48/255,2/255)
        love.graphics.setPointSize(4)
        love.graphics.points(self.x, self.y)
        love.graphics.polygon("line", 
            self.x + ((4 / 3) * self.radius-2) * math.cos(math.rad(90)),
            self.y - ((4 / 3) * self.radius-2) * math.sin(math.rad(90)), 
            self.x - self.radius-2 * ((2 / 3) * math.cos(math.rad(90)) + math.sin(math.rad(90))), 
            self.y + self.radius-2 * ((2 / 3) * math.sin(math.rad(90)) - math.cos(math.rad(90))), 
            self.x - self.radius-2 * ((2 / 3) * math.cos(math.rad(90)) - math.sin(math.rad(90))), 
            self.y + self.radius-2 * ((2 / 3) * math.sin(math.rad(90)) + math.cos(math.rad(90))))
        --love.graphics.polygon("line", 655,370,625,370,640,320)
        love.graphics.setColor(76/255,235/255,52/255)
        love.graphics.points(self.x + ((4 / 3) * self.radius+2) * math.cos(math.rad(90)),
        self.y - ((4 / 3) * self.radius+2) * math.sin(math.rad(90)))
        love.graphics.setColor(247/255,0/255,210/255)
        love.graphics.points(self.x - self.radius * ((2 / 3) * math.cos(math.rad(90)) + math.sin(math.rad(90))),
        self.y + self.radius * ((2 / 3) * math.sin(math.rad(90)) - math.cos(math.rad(90))))
        love.graphics.setColor(52/255,210/255,235/255)
        love.graphics.points(self.x - self.radius * ((2 / 3) * math.cos(math.rad(90)) - math.sin(math.rad(90))),
        self.y + self.radius * ((2 / 3) * math.sin(math.rad(90)) + math.cos(math.rad(90))))
        
        love.graphics.setColor(1,1,1)
    end
end


