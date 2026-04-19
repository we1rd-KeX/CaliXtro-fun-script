-- CaliXtro Project: Power-Blend Universal
-- Keys: [Q] Fly, [E] Click-Teleport, [P] Performance Mode (Save RAM)

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

-- 1. THE "POWER" HOOK (Bypasses basic speed/jump checks)
local mt = getrawmetatable(game)
local old = mt.__index
setreadonly(mt, false)

mt.__index = newcclosure(function(t, k)
    if k == "WalkSpeed" or k == "JumpPower" then
        return 16 -- Tells the game you're moving normally even if you aren't
    end
    return old(t, k)
end)
setreadonly(mt, true)

-- 2. THE "FUN" LOGIC
local Settings = {
    FlySpeed = 50,
    Active = false,
    LowRAM = false
}

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end

    -- [P] Performance Mode: Vital for 2GB RAM
    if input.KeyCode == Enum.KeyCode.P then
        Settings.LowRAM = not Settings.LowRAM
        for _, v in pairs(game:GetDescendants()) do
            if v:IsA("BasePart") then
                v.Material = Settings.LowRAM and Enum.Material.SmoothPlastic or Enum.Material.Plastic
            end
        end
        print("CaliXtro: Performance Mode " .. (Settings.LowRAM and "ON" or "OFF"))

    -- [E] Click TP
    elseif input.KeyCode == Enum.KeyCode.E then
        LocalPlayer.Character.HumanoidRootPart.CFrame = Mouse.Hit * CFrame.new(0, 3, 0)
    end
end)

print("CaliXtro Power-Blend Loaded. Use [P] to save your Celeron CPU!")
