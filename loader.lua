```lua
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
    BridgeMaterial = Enum.Material.Concrete, -- Or Wood, Stone, etc.
    AutoHeal = true, -- Heal when low HP
    AutoBuyArmor = true, -- Buy armor when available
    AutoSword = true, -- Switch to best sword when picked up
}

-- // VARIABLES
local lastClickTime = 0
local Character = LocalPlayer.Character
if not Character then Character = Players.LocalPlayer.CharacterAdded:Wait() end
local RootPart = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")

-- // VELOCITY / NO KNOCKBACK FIX (ENHANCED)
-- Instead of setting velocity to 0 (which causes jitter), we use a BodyVelocity that resists knockback but allows movement
local bodyVel = Instance.new("BodyVelocity", RootPart)
bodyVel.Velocity = Vector3.new(0, 0, 0)
bodyVel.MaxForce = Vector3.new(100000, 100000, 100000)
bodyVel.Name = "KBFix"

-- Update KB Fix when character moves
Humanoid.Running:Connect(function(speed)
    if speed > 0 and Settings.NoKnockback then
        bodyVel.Velocity = Vector3.new(0, 0, 0) -- Keep grounded
    end
end)

-- // KILL AURA LOGIC (ENHANCED)
RunService.RenderStepped:Connect(function()
    if not Settings.KillAura then return end
    
    local currentTime = tick()
    if currentTime - lastClickTime < (1 / Settings.CPS) then return end

    -- Raycast from camera center in a cone (Voidware style)
    local rayOrigin = Camera.CFrame.Position
    local rayDirection1 = Camera.CFrame.LookVector * Settings.AuraRange
    local rayDirection2 = Camera.CFrame.LookVector * Settings.AuraRange * CFrame.new(0.5, 0, 0).LookVector -- Left offset ray
    local rayDirection3 = Camera.CFrame.LookVector * Settings.AuraRange * CFrame.new(-0.5, 0, 0).LookVector -- Right offset ray
    
    local raycastParams1 = RaycastParams.new()
    raycastParams1.FilterDescendantsInstances = {Character}
    raycastParams1.FilterType = Enum.RaycastFilterType.Exclude

    local result1 = workspace:Raycast(rayOrigin, rayDirection1, raycastParams1)
    local result2 = workspace:Raycast(rayOrigin, rayDirection2, raycastParams1)
    local result3 = workspace:Raycast(rayOrigin, rayDirection3, raycastParams1)

    local targets = {}
    
    if result1 and result1.Instance then
        table.insert(targets, result1.Instance.Parent)
    end
    
    if result2 and result2.Instance then
        table.insert(targets, result2.Instance.Parent)
    end
    
    if result3 and result3.Instance then
        table.insert(targets, result3.Instance.Parent)
    end

   
