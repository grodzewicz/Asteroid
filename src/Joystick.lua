_G.Joysticks = love.joystick.getJoysticks()
_G.CurrentJoystick = Joysticks[1]

function setJoystick(selected)
    CurrentJoystick = Joysticks[selected]
end

function mapgamepad(dpup, dpdown, dpleft, dpright, a, b, start)
    local guid = CurrentJoystick:getGUID()
    local name = "CUSTOM " .. CurrentJoystick:getName()
    local os = love.system.getOS()

    local mapString = string.format(
        "%s,%s,dpup:%s,dpdown:%s,dpleft:%s,dpright:%s,a:%s,b:%s,start:%s,platform:%s,",
        guid, name, dpup, dpdown, dpleft, dpright, a, b, start, os
    )

    love.joystick.loadGamepadMappings(mapString)
end

