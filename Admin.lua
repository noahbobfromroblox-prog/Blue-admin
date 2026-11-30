-- ADMIN COMMANDS 💙
-- Place in a LocalScript in StarterPlayerScripts

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "ADMIN COMMANDS"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(280, 190)
frame.Position = UDim2.new(0.5, -140, 0.5, -95)
frame.BackgroundColor3 = Color3.fromRGB(0, 90, 220)
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Text = "ADMIN COMMANDS"
title.TextScaled = true
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundColor3 = Color3.fromRGB(0, 45, 140)
title.Parent = frame

local box = Instance.new("TextBox")
box.Position = UDim2.fromOffset(10, 60)
box.Size = UDim2.new(1, -20, 0, 45)
box.PlaceholderText = "Type command..."
box.Text = ""
box.TextScaled = true
box.Parent = frame

local status = Instance.new("TextLabel")
status.Position = UDim2.fromOffset(10, 120)
status.Size = UDim2.new(1, -20, 0, 40)
status.Text = "Ready!"
status.TextColor3 = Color3.new(1,1,1)
status.BackgroundTransparency = 1
status.Parent = frame

local flying = false
local flySpeed = 50
local infiniteJump = false

local function character()
    return player.Character
end

local function run(cmd)
    local args = string.split(string.lower(cmd), " ")
    local hum = character() and character():FindFirstChildOfClass("Humanoid")

    if args[1] == "speed" then
        local n = math.clamp(tonumber(args[2]) or 16, 0, 1000)
        if hum then hum.WalkSpeed = n end
        status.Text = "Walk speed: " .. n

    elseif args[1] == "flyspeed" then
        flySpeed = math.clamp(tonumber(args[2]) or 50, 0, 1000)
        status.Text = "Fly speed: " .. flySpeed

    elseif args[1] == "fly" then
        flying = true
        status.Text = "Flying enabled"

    elseif args[1] == "unfly" then
        flying = false
        status.Text = "Flying disabled"

    elseif args[1] == "infinitejump" then
        infiniteJump = true
        status.Text = "Infinite jump enabled"

    elseif args[1] == "nojump" then
        infiniteJump = false
        status.Text = "Infinite jump disabled"

    else
        status.Text = "Unknown command"
    end
end

box.FocusLost:Connect(function(enter)
    if enter then
        run(box.Text)
        box.Text = ""
    end
end)

UIS.JumpRequest:Connect(function()
    if infiniteJump then
        local hum = character() and character():FindFirstChildOfClass("Humanoid")
        if hum then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)
