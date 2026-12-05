-- File: nael_webhook_full.lua
-- Deskripsi: NAEL WEBHOOK By : Aikal All-In-One Script
-- Versi: 25.0.0

local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")

-- Hapus GUI lama jika ada
if CoreGui:FindFirstChild("NaelWebhookScreenGui") then
    CoreGui.NaelWebhookScreenGui:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NaelWebhookScreenGui"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

-- Mini Widget (Visible initially)
local MiniFrame = Instance.new("TextButton")
MiniFrame.Name = "MiniFrame"
MiniFrame.Parent = ScreenGui
MiniFrame.BackgroundColor3 = Color3.fromRGB(15, 18, 25)
MiniFrame.Position = UDim2.new(0.05, 0, 0.4, 0)
MiniFrame.Size = UDim2.new(0, 95, 0, 200)
MiniFrame.AutoButtonColor = false
MiniFrame.Text = ""
MiniFrame.Active = true
MiniFrame.Draggable = true

local MiniCorner = Instance.new("UICorner")
MiniCorner.CornerRadius = UDim.new(0, 8)
MiniCorner.Parent = MiniFrame

local MiniStroke = Instance.new("UIStroke")
MiniStroke.Color = Color3.fromRGB(40, 50, 70)
MiniStroke.Thickness = 1
MiniStroke.Parent = MiniFrame

local LogoN = Instance.new("TextLabel")
LogoN.Parent = MiniFrame
LogoN.BackgroundTransparency = 1
LogoN.Position = UDim2.new(0, 0, 0, 10)
LogoN.Size = UDim2.new(1, 0, 0, 30)
LogoN.Font = Enum.Font.GothamBold
LogoN.Text = "N"
LogoN.TextColor3 = Color3.fromRGB(52, 152, 219)
LogoN.TextSize = 22

local SendStatus = Instance.new("TextLabel")
SendStatus.Parent = MiniFrame
SendStatus.BackgroundTransparency = 1
SendStatus.Position = UDim2.new(0, 0, 0, 45)
SendStatus.Size = UDim2.new(1, 0, 0, 20)
SendStatus.Font = Enum.Font.GothamBold
SendStatus.Text = "SEND ✓"
SendStatus.TextColor3 = Color3.fromRGB(46, 204, 113)
SendStatus.TextSize = 10

local AfkStatus = Instance.new("TextLabel")
AfkStatus.Parent = MiniFrame
AfkStatus.BackgroundTransparency = 1
AfkStatus.Position = UDim2.new(0, 0, 0, 70)
AfkStatus.Size = UDim2.new(1, 0, 0, 20)
AfkStatus.Font = Enum.Font.GothamBold
AfkStatus.Text = "AFK ✓"
AfkStatus.TextColor3 = Color3.fromRGB(46, 204, 113)
AfkStatus.TextSize = 10

local Divider = Instance.new("Frame")
Divider.Parent = MiniFrame
Divider.BackgroundColor3 = Color3.fromRGB(60, 70, 90)
Divider.Position = UDim2.new(0.5, 0, 0, 95)
Divider.Size = UDim2.new(0, 1, 0, 55)

local BrandText = Instance.new("TextLabel")
BrandText.Parent = MiniFrame
BrandText.BackgroundTransparency = 1
BrandText.Position = UDim2.new(0, 5, 0, 100)
BrandText.Size = UDim2.new(0, 40, 0, 90)
BrandText.Font = Enum.Font.GothamBold
BrandText.Text = "NAEL WEBHOOK"
BrandText.TextColor3 = Color3.fromRGB(255, 255, 255)
BrandText.TextSize = 10
BrandText.TextWrapped = true

local TimerLabel = Instance.new("TextLabel")
TimerLabel.Parent = MiniFrame
TimerLabel.BackgroundTransparency = 1
TimerLabel.Position = UDim2.new(0, 45, 0, 100)
TimerLabel.Size = UDim2.new(0, 45, 0, 90)
TimerLabel.Font = Enum.Font.GothamBold
TimerLabel.Text = "00:00:00"
TimerLabel.TextColor3 = Color3.fromRGB(180, 190, 210)
TimerLabel.TextSize = 9
TimerLabel.TextWrapped = true

local startTime = tick()
RunService.RenderStepped:Connect(function()
    local elapsed = tick() - startTime
    local hours = math.floor(elapsed / 3600)
    local minutes = math.floor((elapsed % 3600) / 60)
    local seconds = math.floor(elapsed % 60)
    TimerLabel.Text = string.format("%02d:%02d:%02d", hours, minutes, seconds)
end)

-- Main Panel (Hidden initially)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 18, 25)
MainFrame.Position = UDim2.new(0.5, -320, 0.5, -190)
MainFrame.Size = UDim2.new(0, 640, 0, 380)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = false

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 6)
MainCorner.Parent = MainFrame

-- Sidebar
local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Parent = MainFrame
Sidebar.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
Sidebar.Size = UDim2.new(0, 150, 1, 0)

local SidebarCorner = Instance.new("UICorner")
SidebarCorner.CornerRadius = UDim.new(0, 6)
SidebarCorner.Parent = Sidebar

local Title = Instance.new("TextLabel")
Title.Parent = Sidebar
Title.BackgroundColor3 = Color3.fromRGB(28, 33, 45)
Title.Size = UDim2.new(1, 0, 0, 50)
Title.Font = Enum.Font.GothamBold
Title.Text = "NAEL WEBHOOK\nBy : Aikal"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 12

local tabs = {"Overview", "Webhooks", "Catch Alerts", "Auto Mention", "Player Monitor", "Events", "Templates", "Settings"}
local contents = {}

for i, tabName in ipairs(tabs) do
    local TabButton = Instance.new("TextButton")
    TabButton.Name = tabName .. "Btn"
    TabButton.Parent = Sidebar
    TabButton.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
    TabButton.Position = UDim2.new(0, 0, 0, 50 + ((i - 1) * 35))
    TabButton.Size = UDim2.new(1, 0, 0, 35)
    TabButton.Font = Enum.Font.GothamMedium
    TabButton.Text = "  " .. tabName
    TabButton.TextColor3 = Color3.fromRGB(180, 190, 210)
    TabButton.TextSize = 11
    TabButton.TextXAlignment = Enum.TextXAlignment.Left

    local ContentArea = Instance.new("ScrollingFrame")
    ContentArea.Name = tabName .. "Content"
    ContentArea.Parent = MainFrame
    ContentArea.BackgroundTransparency = 1
    ContentArea.Position = UDim2.new(0, 165, 0, 10)
    ContentArea.Size = UDim2.new(1, -175, 1, -20)
    ContentArea.CanvasSize = UDim2.new(0, 0, 2.5, 0)
    ContentArea.ScrollBarThickness = 4
    ContentArea.Visible = (i == 1)

    contents[tabName] = ContentArea

    TabButton.MouseButton1Click:Connect(function()
        for _, c in pairs(contents) do
            c.Visible = false
        end
        ContentArea.Visible = true
    end)
end

-- Populate Overview Content
local ov = contents["Overview"]
local ovTitle = Instance.new("TextLabel")
ovTitle.Parent = ov
ovTitle.BackgroundTransparency = 1
ovTitle.Size = UDim2.new(1, 0, 0, 25)
ovTitle.Font = Enum.Font.GothamBold
ovTitle.Text = "Overview (Dashboard)"
ovTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
ovTitle.TextSize = 14
ovTitle.TextXAlignment = Enum.TextXAlignment.Left

-- Populate Settings Content (Community & Exit)
local st = contents["Settings"]
local stTitle = Instance.new("TextLabel")
stTitle.Parent = st
stTitle.BackgroundTransparency = 1
stTitle.Size = UDim2.new(1, 0, 0, 25)
stTitle.Font = Enum.Font.GothamBold
stTitle.Text = "Settings & Community"
stTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
stTitle.TextSize = 14
stTitle.TextXAlignment = Enum.TextXAlignment.Left

local ExitBtn = Instance.new("TextButton")
ExitBtn.Parent = st
ExitBtn.BackgroundColor3 = Color3.fromRGB(192, 57, 43)
ExitBtn.Position = UDim2.new(0, 0, 0, 50)
ExitBtn.Size = UDim2.new(0, 150, 0, 35)
ExitBtn.Font = Enum.Font.GothamBold
ExitBtn.Text = "Exit Script"
ExitBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ExitBtn.TextSize = 11

local ExitCorner = Instance.new("UICorner")
ExitCorner.CornerRadius = UDim.new(0, 4)
ExitCorner.Parent = ExitBtn

ExitBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Hide & Show Toggle
local function addHideBtn(parentFrame)
    local HideBtn = Instance.new("TextButton")
    HideBtn.Parent = parentFrame
    HideBtn.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
    HideBtn.Position = UDim2.new(0.82, 0, 0.88, 0)
    HideBtn.Size = UDim2.new(0, 95, 0, 30)
    HideBtn.Font = Enum.Font.GothamBold
    HideBtn.Text = "HIDE"
    HideBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    HideBtn.TextSize = 12

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 4)
    Corner.Parent = HideBtn

    HideBtn.MouseButton1Click:Connect(function()
        MainFrame.Visible = false
        MiniFrame.Visible = true
    end)
end

addHideBtn(MainFrame)

MiniFrame.MouseButton1Click:Connect(function()
    MainFrame.Visible = true
    MiniFrame.Visible = false
end)

-- Anti AFK Execution
Players.LocalPlayer.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
    task.wait(1)
    VirtualUser:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
end)

print("NAEL WEBHOOK By : Aikal All-In-One Loaded, tolol.")