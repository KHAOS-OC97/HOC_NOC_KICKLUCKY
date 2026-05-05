local Players = game:GetService("Players")

local PlayerUtils = {}
local player = Players.LocalPlayer

function PlayerUtils.getPlayer()
    return player
end

function PlayerUtils.getCharacter()
    return player and player.Character
end

function PlayerUtils.getHumanoidRootPart()
    local char = PlayerUtils.getCharacter()
    return char and char:FindFirstChild("HumanoidRootPart")
end

function PlayerUtils.getHumanoid()
    local char = PlayerUtils.getCharacter()
    return char and char:FindFirstChild("Humanoid")
end

function PlayerUtils.getSafeParent()
    return player and player:WaitForChild("PlayerGui")
end

function PlayerUtils.cleanupUI(uiName)
    local safeParent = PlayerUtils.getSafeParent()
    if not safeParent then
        return
    end

    for _, child in pairs(safeParent:GetChildren()) do
        if child.Name == uiName then
            child:Destroy()
        end
    end
end

return PlayerUtils