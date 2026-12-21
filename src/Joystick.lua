_G.Joysticks = love.joystick.getJoysticks()
_G.CurrentJoystick = Joysticks[1]

function setJoystick(selected)
    CurrentJoystick = Joysticks[selected]
end
