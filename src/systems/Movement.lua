local Constants = require(script.Parent.Parent.config.Constants)

local Movement = {}

function Movement.ForcedTP(targetCFrame)
    local player = game:GetService("Players").LocalPlayer
    local char = player and player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")

    if hrp then
        hrp.Velocity = Vector3.new(0, 0, 0)
        hrp.CFrame = targetCFrame
    end
end

function Movement.smoothFlyTo(hrp, hum, targetPos, flySpeed)
    local target = Vector3.new(targetPos.X, Constants.FIXED_Y, targetPos.Z)

    if hrp then
        hrp.Anchored = true
    end

    while hrp and hum and hum.Health > 0 do
        local dt = task.wait()
        local pos = hrp.Position
        local dir = (target - pos)
        local dist = dir.Magnitude

        if dist < 2 then
            hrp.CFrame = CFrame.new(target)
            break
        end

        local moveDist = math.clamp(flySpeed * dt, 0, dist)
        hrp.CFrame = CFrame.new(pos + dir.Unit * moveDist)
    end

    if hrp and hrp.Parent then
        hrp.Anchored = false
    end
end

return Movement