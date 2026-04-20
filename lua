-- Key System
local CORRECT_KEY = "PiqmsiqimxouopqsMxuai"
local KEY_LINK = "https://direct-link.net/4473711/PEXGUTWpC7oo"

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Create GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KeySystem"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 320, 0, 200)
frame.Position = UDim2.new(0.5, -160, 0.5, -100)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
frame.BorderSizePixel = 0
frame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundTransparency = 1
title.Text = "🔑 Key System"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

-- Get Key Button
local getKeyBtn = Instance.new("TextButton")
getKeyBtn.Size = UDim2.new(0.85, 0, 0, 30)
getKeyBtn.Position = UDim2.new(0.075, 0, 0.24, 0)
getKeyBtn.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
getKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
getKeyBtn.Text = "🔗 Get Key (Lifetime - Once Only)"
getKeyBtn.TextScaled = true
getKeyBtn.Font = Enum.Font.GothamBold
getKeyBtn.BorderSizePixel = 0
getKeyBtn.Parent = frame

local getKeyCorner = Instance.new("UICorner")
getKeyCorner.CornerRadius = UDim.new(0, 6)
getKeyCorner.Parent = getKeyBtn

-- Key TextBox
local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(0.85, 0, 0, 35)
keyBox.Position = UDim2.new(0.075, 0, 0.52, 0)
keyBox.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
keyBox.PlaceholderText = "Enter your key here..."
keyBox.PlaceholderColor3 = Color3.fromRGB(130, 130, 130)
keyBox.Text = ""
keyBox.TextScaled = true
keyBox.Font = Enum.Font.Gotham
keyBox.BorderSizePixel = 0
keyBox.Parent = frame

local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 6)
boxCorner.Parent = keyBox

-- Submit Button
local submitBtn = Instance.new("TextButton")
submitBtn.Size = UDim2.new(0.85, 0, 0, 35)
submitBtn.Position = UDim2.new(0.075, 0, 0.76, 0)
submitBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
submitBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
submitBtn.Text = "✅ Submit Key"
submitBtn.TextScaled = true
submitBtn.Font = Enum.Font.GothamBold
submitBtn.BorderSizePixel = 0
submitBtn.Parent = frame

local submitCorner = Instance.new("UICorner")
submitCorner.CornerRadius = UDim.new(0, 6)
submitCorner.Parent = submitBtn

-- Open key link in browser
getKeyBtn.MouseButton1Click:Connect(function()
    setclipboard(KEY_LINK)
    getKeyBtn.Text = "📋 Link Copied!"
    task.wait(2)
    getKeyBtn.Text = "🔗 Get Key (Lifetime - Once Only)"
end)

-- Key check
local function checkKey()
    if keyBox.Text == CORRECT_KEY then
        -- Success animation
        frame.BackgroundColor3 = Color3.fromRGB(20, 60, 20)
        submitBtn.Text = "✅ Correct!"
        task.wait(0.8)
        screenGui:Destroy()

        -- Execute your script
        loadstring(game:HttpGet("https://raw.githubusercontent.com/omgimanidiot/esp-item-v2/refs/heads/main/lua"))()
    else
        -- Wrong key animation
        frame.BackgroundColor3 = Color3.fromRGB(70, 15, 15)
        submitBtn.Text = "❌ Wrong Key!"
        task.wait(0.8)
        frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
        submitBtn.Text = "✅ Submit Key"
        keyBox.Text = ""
        keyBox.PlaceholderText = "Wrong key, try again..."
    end
end

submitBtn.MouseButton1Click:Connect(checkKey)
keyBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then checkKey() end
end)
