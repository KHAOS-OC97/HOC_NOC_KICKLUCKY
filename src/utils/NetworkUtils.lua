local NetworkUtils = {}

function NetworkUtils.getNetwork()
    return game:GetService("ReplicatedStorage")
        :WaitForChild("Shared")
        :WaitForChild("Packages")
        :WaitForChild("Network")
end

return NetworkUtils