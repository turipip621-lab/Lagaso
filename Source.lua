local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local Mouse = player:GetMouse()

-- Crear GUI
local ScreenGui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
ScreenGui.ResetOnSpawn = false

local Button = Instance.new("TextButton", ScreenGui)
Button.Size = UDim2.new(0, 150, 0, 50)
Button.Position = UDim2.new(0.8, 0, 0.8, 0)
Button.Text = "AUTO SHOOT"
Button.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
Button.TextColor3 = Color3.fromRGB(255, 255, 255)
Button.TextScaled = true
Button.BackgroundTransparency = 0.2

local auto = false

Button.MouseButton1Click:Connect(function()
    auto = not auto
    if auto then
        Button.Text = "ON"
        Button.BackgroundColor3 = Color3.fromRGB(80, 255, 80)
    else
        Button.Text = "AUTO SHOOT"
        Button.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
    end
end)

-- Buscar jugador más cercano
local function GetClosestPlayer()
    local closest = nil
    local shortest = math.huge

    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local dist = (player.Character.HumanoidRootPart.Position - plr.Character.HumanoidRootPart.Position).Magnitude
            if dist < shortest then
                shortest = dist
                closest = plr
            end
        end
    end

    return closest
end

-- Auto disparo
RunService.RenderStepped:Connect(function()
    if auto then
        local tool = player.Character and player.Character:FindFirstChildWhichIsA("Tool")
        if tool and tool:FindFirstChild("RemoteEvent") then
            
            local target = GetClosestPlayer()
            if target then
                -- Apuntar automáticamente
                Mouse.Hit = CFrame.new(target.Character.HumanoidRootPart.Position)

                -- Disparar
                tool.RemoteEvent:FireServer()
            end
        end
    end
end)
