--[[
    2025
                
    Author: Gregory Rodzewicz

    --Player--

    A file to define all of the attributes of the player class. This
    file also contains the definitions for all of the classes methods.
]]

Player = Class{}


function Player:init(world, size, health, immune) -- Constructor takes a physics world
    self.x = love.graphics.getWidth() / 2
    self.y = love.graphics.getHeight() / 2
    self.radius = size / 2
    self.angle = math.rad(90)
    self.health = health or 3
    self.maxHealth = 3
    self.immune = immune or false
    self.immuneTimer = 0
    self.destroyed = false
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

function Player:destroy()
    self.destroyed = true
    self.body:destroy()
end

function Player:update(dt, hit)
    if self.destroyed then
        return
    end
    self.x, self.y = self.body:getPosition()
    self.angle = self.body:getAngle()
    if love.keyboard.isDown("w") or CurrentJoystick:isGamepadDown("dpup") then
        self:move("up")
    elseif love.keyboard.isDown("s") or CurrentJoystick:isGamepadDown("dpdown") then
        self:move("down")
    elseif love.keyboard.isDown("a") or CurrentJoystick:isGamepadDown("dpleft") then
        self:move("left")
    elseif love.keyboard.isDown("d") or CurrentJoystick:isGamepadDown("dpright") then
        self:move("right")
    end
    if hit and not self.immune then
        self.health = self.health - 1
        print("Player:Player hit! Health: " .. tostring(self.health))
        if self.health < 1 then
            print("Player:Game Over!")
            return true -- Indicate that the player has been destroyed
            -- Handle game over logic here (e.g., transition to a game over state)
        else
            self.immune = true
            self.immuneTimer = 10
        end 
    end
    if self.immune then
        self.immuneTimer = self.immuneTimer - dt
        if self.immuneTimer <= 0 then
            self.immune = false
            self.immuneTimer = 0
            print("Player:Player is no longer immune.")
        end
    end
end

function Player:render()
    if self.destroyed then
        return
    end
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

function Player:move(direction)
    if self.destroyed then
        return
    end
    local dx = math.cos(self.body:getAngle() + math.rad(90))
    local dy = math.sin(self.body:getAngle() + math.rad(90))
    local forwardForce = 200
    local angle = self.body:getAngle()
    if direction == "up" then
        self.body:applyForce(-dx * forwardForce, dy * -forwardForce)
    elseif direction == "down" then
        self.body:applyForce(-dx * -forwardForce, dy * forwardForce)
    elseif direction == "left" then
        self.body:setAngularVelocity(0)
        self.body:setAngle(angle - 5 * love.timer.getDelta())
    elseif direction == "right" then
        self.body:setAngularVelocity(0)
        self.body:setAngle(angle + 5 * love.timer.getDelta())
    end
end



