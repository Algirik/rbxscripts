local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer

local function makeBox(player)
    local char = player.Character
    if not char then return end

    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    if char:FindFirstChild("ESPBox") then
        char.ESPBox:Destroy()
    end

    local gui = Instance.new("BillboardGui")
    gui.Name = "ESPBox"
    gui.Size = UDim2.new(0, 100, 0, 150)
    gui.AlwaysOnTop = true
    gui.Adornee = hrp
    gui.Parent = char

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.BackgroundTransparency = 1
    frame.BorderSizePixel = 2
    frame.BorderColor3 = Color3.fromRGB(255, 0, 0)
    frame.Parent = gui
end

local function setup(plr)
    if plr == localPlayer then return end
    if plr.Character then
        makeBox(plr)
    end
    plr.CharacterAdded:Connect(function()
        makeBox(plr)
    end)
end

for _, p in ipairs(Players:GetPlayers()) do
    setup(p)
end

Players.PlayerAdded:Connect(setup)
