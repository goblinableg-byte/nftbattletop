-- NFT Battle Auto Farm Stars Script for Delta Executor

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")

local player = Players.LocalPlayer
local autoFarm = true
local autoCreate = true

print("🚀 NFT Battle Auto Farm загружен!")

-- Anti-AFK
player.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
    wait(1)
    VirtualUser:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
end)

-- Main farming loop
task.spawn(function()
    while autoFarm do
        task.wait(0.3)
        
        -- Auto create game
        if autoCreate then
            local buttons = {}
            for _, gui in pairs(player.PlayerGui:GetDescendants()) do
                if gui:IsA("TextButton") and (gui.Text:find("Create") or gui.Name:find("Create")) then
                    table.insert(buttons, gui)
                end
            end
            for _, btn in pairs(buttons) do
                if btn.Visible then
                    firesignal(btn.Activated)
                    print("Создана новая игра")
                end
            end
        end
        
        -- Auto claim stars / rewards
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("ProximityPrompt") then
                local name = v.Name:lower()
                if name:find("star") or name:find("claim") or name:find("reward") or name:find("collect") then
                    fireproximityprompt(v, 0)
                end
            end
        end
        
        -- Simple movement in match
        local char = player.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            if math.random(1,4) == 1 then
                local root = char.HumanoidRootPart
                root.CFrame = root.CFrame + Vector3.new(math.random(-15,15), 0, math.random(-15,15))
            end
        end
    end
end)

-- Simple GUI
local sg = Instance.new("ScreenGui")
sg.ResetOnSpawn = false
sg.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 280, 0, 200)
frame.Position = UDim2.new(0.8, 0, 0.2, 0)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
frame.BorderSizePixel = 0
frame.Parent = sg

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,40)
title.BackgroundColor3 = Color3.fromRGB(255, 80, 0)
title.Text = "NFT BATTLE AUTO FARM"
title.TextColor3 = Color3.new(1,1,1)
title.TextScaled = true
title.Parent = frame

local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(0.9,0,0,40)
toggle.Position = UDim2.new(0.05,0,0.35,0)
toggle.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
toggle.Text = "АвтоФарм: ON"
toggle.TextColor3 = Color3.new(1,1,1)
toggle.TextScaled = true
toggle.Parent = frame

toggle.MouseButton1Click:Connect(function()
    autoFarm = not autoFarm
    toggle.Text = "АвтоФарм: " .. (autoFarm and "ON" or "OFF")
    toggle.BackgroundColor3 = autoFarm and Color3.fromRGB(0,200,0) or Color3.fromRGB(200,0,0)
end)

print("✅ Скрипт готов! Используй кнопку для вкл/выкл.")