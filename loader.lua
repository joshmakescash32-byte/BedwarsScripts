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

wait() -- Wait for everything to load

local Character 
while not Character do 
    wait(0.1) 
    if LocalPlayer.Character then 
        Character = LocalPlayer.Character 
        break 
    end 
end 

local RootPart 
while not RootPart do 
    wait(0.1) 
    if Character:FindFirstChild("HumanoidRootPart") then 
        RootPart = Character.HumanoidRootPart 
        break 
    end 
end 

local Humanoid  
while not Humanoid do  
    wait(0.1)  
    if Character:FindFirstChild("Humanoid") then  
        Humanoid = Character.Humanoid  
        break  
    end  
end  

-- // VELOCITY / NO KNOCKBACK FIX (ENHANCED)
-- Instead of setting velocity to 0 (which causes jitter), we use a BodyVelocity that resists knockback but allows movement
if not RootPart:FindFirstChild("KBFix") then  
local bodyVel = Instance.new("BodyVelocity", RootPart)  
bodyVel.Velocity = Vector3.new(0, 0, 0)  
bodyVel.MaxForce = Vector3.new(100000, 100000, 100000)  
bodyVel.Name = "KBFix"  
end  

-- Update KB Fix when character moves
Humanoid.Running:Connect(function(speed)
    if speed > 0 and Settings.NoKnockback then
        local kbFix2   
        while not kbFix2 do   
            wait(0.1)   
            if RootPart:FindFirstChild("KBFix") then   
                kbFix2=RootPart.KBFix   
                break   
            end   
        end  

        kbFix2.Velocity=Vector3.new(0, 0, 0)--Keep grounded   
	end       
end)

-- // KILL AURA LOGIC (ENHANCED)
RunService.RenderStepped:Connect(function()
	if not Settings.KillAura then return end
	
	local currentTime=tick()
	if currentTime-lastClickTime<(1/Settings.CPS)then return end
	
	-- Raycast from camera center in a cone (Voidware style)
	local rayOrigin=Camera.CFrame.Position
	
	---Left offset ray---
	local rayDirection2=Camera.CFrame.LookVector*Settings.AuraRange*CFrame.new(-7,-15,-6).LookVector
	
	---Right offset ray---
	local rayDirection3=Camera.CFrame.LookVector*Settings.AuraRange*CFrame.new(7,-15,-6).LookVector
	
	---Center---
	local rayDirection1=Camera.CFrame.LookVector*Settings.AuraRange*CFrame.new(0,-15,-4).LookVector 
	
	local raycastParams=RaycastParams.new()
	raycastParams.FilterDescendantsInstances={Character}
	raycastParams.FilterType=Enum.RaycastFilterType.Exclude

	local result1=workspace:Raycast(rayOrigin+rayDirection1.Unit*4(rayDirection1.Unit),rayDirection1*45(raycastParams))
	local result2=workspace:Raycast(rayOrigin+rayDirection2.Unit*4(rayDirection2.Unit),rayDirection2*45(raycastParams))
	local result3=workspace:Raycast(rayOrigin+rayDirection3.Unit*4(rayDirection3.Unit),rayDirection3*45(raycastParams))

	local targets={}
	
	if result1 and result1.Instance then    
	    table.insert(targets,result1.Instance.Parent)
	end
    
	if result2 and result2.Instance then    
	    table.insert(targets,result2.Instance.Parent)
	end
    
	if result3 and result3.Instance then    
	    table.insert(targets,result3.Instance.Parent)
	end

