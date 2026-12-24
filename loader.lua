-- // BEDWARS ULTIMATE SCRIPT BY JOSHMAKESCASH (ENHANCED)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- // ADVANCED SETTINGS
local Settings = {
    KillAura = true,
    AuraRange = 100, -- Max distance to target
    CPS = 25, -- Clicks per second
    TeamProtection = true, -- Don't hit teammates
    NoKnockback = true,
    AutoBridge = true,
    BridgeMaterial = Enum.Material.Concrete, 
    AutoHeal = true, 
    AutoBuyArmor = true, 
    AutoSword = true, 
}

-- // VARIABLES
local lastClickTime = 0
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local RootPart = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")

-- // VELOCITY / NO KNOCKBACK FIX (ENHANCED)
local bodyVel = Instance.new("BodyVelocity", RootPart)
bodyVel.Velocity = Vector3.new(0, 0, 0)
bodyVel.MaxForce = Vector3.new(100000, 100000, 100000)
bodyVel.Name = "KBFix"

Humanoid.Running:Connect(function(speed)
    if speed > 0 and Settings.NoKnoback then
        bodyVel.Velocity = Vector3.new(0, 0, 0) 
    end
end)

-- // KILL AURA LOGIC (ENHANCED)
RunService.RenderStepped:Connect(function()
    if not Settings.KillAura then return end
    
    local currentTime = tick()
    if currentTime - lastClickTime < (1 / Settings.CPS) then return end

    local rayOrigin = Camera.CFrame.Position
    local rayDirection1 = Camera.CFrame.LookVector * Settings.AuraRange
    local rayDirection2 = (Camera.CFrame * CFrame.Angles(0, math.rad(15), 0)).LookVector * Settings.AuraRange
    local rayDirection3 = (Camera.CFrame * CFrame.Angles(0, math.rad(-15), 0)).LookVector * Settings.AuraRange
    
    local raycastParams = RaycastParams.new()
    raycastParams.FilterDescendantsInstances = {Character}
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude

    local result1 = workspace:Raycast(rayOrigin, rayDirection1, raycastParams)
    local result2 = workspace:Raycast(rayOrigin, rayDirection2, raycastParams)
    local result3 = workspace:Raycast(rayOrigin, rayDirection3, raycastParams)

    local target = nil
    if result1 and result1.Instance then target = result1.Instance.Parent end
    if not target and result2 and result2.Instance then target = result2.Instance.Parent end
    if not target and result3 and result3.Instance then target = result3.Instance.Parent end

    if target and target:FindFirstChild("Humanoid") then
        if not Settings.TeamProtection or target.Team ~= LocalPlayer.Team then
            ReplicatedStorage.Events.Attack:FireServer(target)
            lastClickTime = currentTime
        end
    end
end)

print("Josh's Enhanced Bedwars Script Loaded Successfully!")
