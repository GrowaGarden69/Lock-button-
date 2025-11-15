-- LocalScript (StarterGui -> ScreenGui)
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local character = nil
local humanoid = nil

local screenGui = script.Parent
local lockButton = screenGui:WaitForChild("LockButton")
local lockedOverlay = screenGui:WaitForChild("LockedOverlay")

-- store original movement settings so we can restore them
local originalWalkSpeed = nil
local originalJumpPower = nil

local function updateCharacterRefs()
    character = player.Character
    if character then
        humanoid = character:FindFirstChildOfClass("Humanoid")
    else
        humanoid = nil
    end
end

player.CharacterAdded:Connect(function(char)
    character = char
    humanoid = char:WaitForChild("Humanoid")
end)

updateCharacterRefs()

local locked = false

local function lockPlayer()
    if not humanoid then updateCharacterRefs() end
    if humanoid then
        -- save current values
        originalWalkSpeed = humanoid.WalkSpeed
        originalJumpPower = humanoid.JumpPower
        humanoid.WalkSpeed = 0
        humanoid.JumpPower = 0
    end
    lockedOverlay.Visible = true
    locked = true
end

local function unlockPlayer()
    if humanoid then
        if originalWalkSpeed then humanoid.WalkSpeed = originalWalkSpeed end
        if originalJumpPower then humanoid.JumpPower = originalJumpPower end
    end
    lockedOverlay.Visible = false
    locked = false
end

lockButton.MouseButton1Click:Connect(function()
    if locked then
        unlockPlayer()
    else
        lockPlayer()
    end
end)
