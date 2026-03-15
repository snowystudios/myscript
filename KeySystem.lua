-- ╔══════════════════════════════════════════╗
-- ║         Universal Key System UI          ║
-- ║   Paste your Discord invite below ↓      ║
-- ╚══════════════════════════════════════════╝

local DISCORD_INVITE = "https://discord.gg/XXXXXXX"  -- << Replace with your Discord invite link

-- ══════════════════════════════════════════
--  Services
-- ══════════════════════════════════════════
local Players          = game:GetService("Players")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService       = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui   = LocalPlayer:WaitForChild("PlayerGui")

-- ══════════════════════════════════════════
--  Destroy any existing instance
-- ══════════════════════════════════════════
if PlayerGui:FindFirstChild("KeySystemGui") then
    PlayerGui.KeySystemGui:Destroy()
end

-- ══════════════════════════════════════════
--  ScreenGui
-- ══════════════════════════════════════════
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name            = "KeySystemGui"
ScreenGui.ZIndexBehavior  = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn    = false
ScreenGui.IgnoreGuiInset  = true
ScreenGui.Parent          = PlayerGui

-- ══════════════════════════════════════════
--  Blur / Dim overlay
-- ══════════════════════════════════════════
local Overlay = Instance.new("Frame")
Overlay.Name          = "Overlay"
Overlay.Size          = UDim2.new(1, 0, 1, 0)
Overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Overlay.BackgroundTransparency = 1
Overlay.BorderSizePixel = 0
Overlay.ZIndex        = 1
Overlay.Parent        = ScreenGui

TweenService:Create(Overlay, TweenInfo.new(0.4), {BackgroundTransparency = 0.45}):Play()

-- ══════════════════════════════════════════
--  Main Window
-- ══════════════════════════════════════════
local Window = Instance.new("Frame")
Window.Name               = "Window"
Window.Size               = UDim2.new(0, 420, 0, 310)
Window.Position           = UDim2.new(0.5, -210, 0.5, -155)
Window.BackgroundColor3   = Color3.fromRGB(15, 15, 20)
Window.BorderSizePixel    = 0
Window.ClipsDescendants   = true
Window.ZIndex             = 2
Window.Parent             = ScreenGui

-- Rounded corners
local WindowCorner = Instance.new("UICorner")
WindowCorner.CornerRadius = UDim.new(0, 14)
WindowCorner.Parent       = Window

-- Subtle border via UIStroke
local WindowStroke = Instance.new("UIStroke")
WindowStroke.Color       = Color3.fromRGB(80, 60, 180)
WindowStroke.Thickness   = 1.5
WindowStroke.Transparency = 0.3
WindowStroke.Parent      = Window

-- Pop-in animation
Window.BackgroundTransparency = 1
TweenService:Create(Window, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
    {BackgroundTransparency = 0}):Play()

-- ══════════════════════════════════════════
--  Gradient accent bar (top)
-- ══════════════════════════════════════════
local AccentBar = Instance.new("Frame")
AccentBar.Name             = "AccentBar"
AccentBar.Size             = UDim2.new(1, 0, 0, 3)
AccentBar.Position         = UDim2.new(0, 0, 0, 0)
AccentBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
AccentBar.BorderSizePixel  = 0
AccentBar.ZIndex           = 3
AccentBar.Parent           = Window

local AccentGrad = Instance.new("UIGradient")
AccentGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   Color3.fromRGB(120, 60, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(60, 160, 255)),
    ColorSequenceKeypoint.new(1,   Color3.fromRGB(120, 60, 255)),
})
AccentGrad.Parent = AccentBar

-- Animate gradient offset for a shimmer effect
local gradOffset = 0
RunService.Heartbeat:Connect(function(dt)
    gradOffset = (gradOffset + dt * 0.25) % 1
    AccentGrad.Offset = Vector2.new(gradOffset, 0)
end)

-- ══════════════════════════════════════════
--  Title bar
-- ══════════════════════════════════════════
local TitleBar = Instance.new("Frame")
TitleBar.Name             = "TitleBar"
TitleBar.Size             = UDim2.new(1, 0, 0, 48)
TitleBar.Position         = UDim2.new(0, 0, 0, 3)
TitleBar.BackgroundColor3 = Color3.fromRGB(20, 18, 30)
TitleBar.BorderSizePixel  = 0
TitleBar.ZIndex           = 3
TitleBar.Parent           = Window

-- Lock icon (Unicode)
local LockIcon = Instance.new("TextLabel")
LockIcon.Name              = "LockIcon"
LockIcon.Size              = UDim2.new(0, 30, 0, 30)
LockIcon.Position          = UDim2.new(0, 16, 0.5, -15)
LockIcon.BackgroundTransparency = 1
LockIcon.Text              = "🔑"
LockIcon.TextSize          = 20
LockIcon.ZIndex            = 4
LockIcon.Parent            = TitleBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name              = "TitleLabel"
TitleLabel.Size              = UDim2.new(1, -120, 1, 0)
TitleLabel.Position          = UDim2.new(0, 52, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text              = "Key System"
TitleLabel.TextColor3        = Color3.fromRGB(230, 225, 255)
TitleLabel.TextSize          = 17
TitleLabel.Font              = Enum.Font.GothamBold
TitleLabel.TextXAlignment    = Enum.TextXAlignment.Left
TitleLabel.ZIndex            = 4
TitleLabel.Parent            = TitleBar

local SubLabel = Instance.new("TextLabel")
SubLabel.Name              = "SubLabel"
SubLabel.Size              = UDim2.new(1, -120, 0, 14)
SubLabel.Position          = UDim2.new(0, 52, 0, 28)
SubLabel.BackgroundTransparency = 1
SubLabel.Text              = "Enter your key to continue"
SubLabel.TextColor3        = Color3.fromRGB(130, 120, 170)
SubLabel.TextSize          = 11
SubLabel.Font              = Enum.Font.Gotham
SubLabel.TextXAlignment    = Enum.TextXAlignment.Left
SubLabel.ZIndex            = 4
SubLabel.Parent            = TitleBar

-- Close button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Name              = "CloseBtn"
CloseBtn.Size              = UDim2.new(0, 28, 0, 28)
CloseBtn.Position          = UDim2.new(1, -40, 0.5, -14)
CloseBtn.BackgroundColor3  = Color3.fromRGB(200, 60, 80)
CloseBtn.Text              = "✕"
CloseBtn.TextColor3        = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize          = 13
CloseBtn.Font              = Enum.Font.GothamBold
CloseBtn.BorderSizePixel   = 0
CloseBtn.ZIndex            = 5
CloseBtn.Parent            = TitleBar

local CloseBtnCorner = Instance.new("UICorner")
CloseBtnCorner.CornerRadius = UDim.new(0, 6)
CloseBtnCorner.Parent       = CloseBtn

CloseBtn.MouseButton1Click:Connect(function()
    TweenService:Create(Window, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
        {BackgroundTransparency = 1, Size = UDim2.new(0, 400, 0, 290)}):Play()
    TweenService:Create(Overlay, TweenInfo.new(0.25), {BackgroundTransparency = 1}):Play()
    task.delay(0.3, function() ScreenGui:Destroy() end)
end)

-- Drag functionality
local dragging, dragStart, startPos = false, nil, nil
TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging  = true
        dragStart = input.Position
        startPos  = Window.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        Window.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- ══════════════════════════════════════════
--  Body
-- ══════════════════════════════════════════
local Body = Instance.new("Frame")
Body.Name             = "Body"
Body.Size             = UDim2.new(1, 0, 1, -51)
Body.Position         = UDim2.new(0, 0, 0, 51)
Body.BackgroundTransparency = 1
Body.ZIndex           = 3
Body.Parent           = Window

-- ── Info text ──────────────────────────────
local InfoLabel = Instance.new("TextLabel")
InfoLabel.Name              = "InfoLabel"
InfoLabel.Size              = UDim2.new(1, -40, 0, 36)
InfoLabel.Position          = UDim2.new(0, 20, 0, 18)
InfoLabel.BackgroundTransparency = 1
InfoLabel.Text              = "A valid key is required to use this script.\nGet your free key by joining our Discord server."
InfoLabel.TextColor3        = Color3.fromRGB(170, 165, 200)
InfoLabel.TextSize          = 13
InfoLabel.Font              = Enum.Font.Gotham
InfoLabel.TextWrapped        = true
InfoLabel.TextXAlignment     = Enum.TextXAlignment.Center
InfoLabel.ZIndex             = 4
InfoLabel.Parent             = Body

-- ── Key input box ──────────────────────────
local InputFrame = Instance.new("Frame")
InputFrame.Name             = "InputFrame"
InputFrame.Size             = UDim2.new(1, -40, 0, 42)
InputFrame.Position         = UDim2.new(0, 20, 0, 72)
InputFrame.BackgroundColor3 = Color3.fromRGB(25, 22, 38)
InputFrame.BorderSizePixel  = 0
InputFrame.ZIndex           = 4
InputFrame.Parent           = Body

local InputCorner = Instance.new("UICorner")
InputCorner.CornerRadius = UDim.new(0, 8)
InputCorner.Parent       = InputFrame

local InputStroke = Instance.new("UIStroke")
InputStroke.Color       = Color3.fromRGB(70, 55, 130)
InputStroke.Thickness   = 1.2
InputStroke.Parent      = InputFrame

local KeyIcon = Instance.new("TextLabel")
KeyIcon.Size              = UDim2.new(0, 36, 1, 0)
KeyIcon.Position          = UDim2.new(0, 0, 0, 0)
KeyIcon.BackgroundTransparency = 1
KeyIcon.Text              = "🔐"
KeyIcon.TextSize          = 16
KeyIcon.ZIndex            = 5
KeyIcon.Parent            = InputFrame

local TextBox = Instance.new("TextBox")
TextBox.Name              = "TextBox"
TextBox.Size              = UDim2.new(1, -46, 1, 0)
TextBox.Position          = UDim2.new(0, 36, 0, 0)
TextBox.BackgroundTransparency = 1
TextBox.PlaceholderText   = "Enter key here..."
TextBox.PlaceholderColor3 = Color3.fromRGB(90, 85, 120)
TextBox.Text              = ""
TextBox.TextColor3        = Color3.fromRGB(220, 215, 255)
TextBox.TextSize          = 13
TextBox.Font              = Enum.Font.GothamMedium
TextBox.TextXAlignment    = Enum.TextXAlignment.Left
TextBox.ClearTextOnFocus  = false
TextBox.ZIndex            = 5
TextBox.Parent            = InputFrame

-- Highlight border on focus
TextBox.Focused:Connect(function()
    TweenService:Create(InputStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(120, 80, 255)}):Play()
end)
TextBox.FocusLost:Connect(function()
    TweenService:Create(InputStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(70, 55, 130)}):Play()
end)

-- ── GET FREE KEY button ────────────────────
local GetKeyBtn = Instance.new("TextButton")
GetKeyBtn.Name             = "GetKeyBtn"
GetKeyBtn.Size             = UDim2.new(1, -40, 0, 42)
GetKeyBtn.Position         = UDim2.new(0, 20, 0, 126)
GetKeyBtn.BackgroundColor3 = Color3.fromRGB(88, 101, 242)   -- Discord blurple
GetKeyBtn.Text             = ""
GetKeyBtn.BorderSizePixel  = 0
GetKeyBtn.ZIndex           = 4
GetKeyBtn.Parent           = Body

local GetKeyCorner = Instance.new("UICorner")
GetKeyCorner.CornerRadius = UDim.new(0, 8)
GetKeyCorner.Parent       = GetKeyBtn

local GetKeyGrad = Instance.new("UIGradient")
GetKeyGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   Color3.fromRGB(110, 80, 255)),
    ColorSequenceKeypoint.new(1,   Color3.fromRGB(88, 101, 242)),
})
GetKeyGrad.Rotation = 90
GetKeyGrad.Parent   = GetKeyBtn

-- Discord logo + label inside button
local DiscordIcon = Instance.new("TextLabel")
DiscordIcon.Size              = UDim2.new(0, 28, 1, 0)
DiscordIcon.Position          = UDim2.new(0, 12, 0, 0)
DiscordIcon.BackgroundTransparency = 1
DiscordIcon.Text              = "💬"
DiscordIcon.TextSize          = 18
DiscordIcon.ZIndex            = 5
DiscordIcon.Parent            = GetKeyBtn

local GetKeyLabel = Instance.new("TextLabel")
GetKeyLabel.Size              = UDim2.new(1, -50, 1, 0)
GetKeyLabel.Position          = UDim2.new(0, 40, 0, 0)
GetKeyLabel.BackgroundTransparency = 1
GetKeyLabel.Text              = "GET FREE KEY  →"
GetKeyLabel.TextColor3        = Color3.fromRGB(255, 255, 255)
GetKeyLabel.TextSize          = 14
GetKeyLabel.Font              = Enum.Font.GothamBold
GetKeyLabel.TextXAlignment    = Enum.TextXAlignment.Left
GetKeyLabel.ZIndex            = 5
GetKeyLabel.Parent            = GetKeyBtn

-- Hover / click animations
GetKeyBtn.MouseEnter:Connect(function()
    TweenService:Create(GetKeyBtn, TweenInfo.new(0.15),
        {BackgroundColor3 = Color3.fromRGB(100, 115, 255)}):Play()
end)
GetKeyBtn.MouseLeave:Connect(function()
    TweenService:Create(GetKeyBtn, TweenInfo.new(0.15),
        {BackgroundColor3 = Color3.fromRGB(88, 101, 242)}):Play()
end)
GetKeyBtn.MouseButton1Down:Connect(function()
    TweenService:Create(GetKeyBtn, TweenInfo.new(0.08),
        {Size = UDim2.new(1, -44, 0, 40), Position = UDim2.new(0, 22, 0, 128)}):Play()
end)
GetKeyBtn.MouseButton1Up:Connect(function()
    TweenService:Create(GetKeyBtn, TweenInfo.new(0.12),
        {Size = UDim2.new(1, -40, 0, 42), Position = UDim2.new(0, 20, 0, 126)}):Play()
end)

-- Open Discord in browser
GetKeyBtn.MouseButton1Click:Connect(function()
    if syn and syn.request then
        -- Synapse X
        setclipboard(DISCORD_INVITE)
    end
    -- Universal: works in most executors
    if pcall(function() return setclipboard end) then
        setclipboard(DISCORD_INVITE)
    end
    -- Open URL (works in executors that support it)
    if pcall(function() return os end) then
        os.execute('start "" "' .. DISCORD_INVITE .. '"')
    end
    -- Roblox-native fallback
    if game:GetService("GuiService") then
        pcall(function()
            game:GetService("GuiService"):OpenBrowserWindow(DISCORD_INVITE)
        end)
    end
    -- Visual feedback
    GetKeyLabel.Text = "  Link Copied! ✓"
    TweenService:Create(GetKeyBtn, TweenInfo.new(0.2),
        {BackgroundColor3 = Color3.fromRGB(60, 180, 100)}):Play()
    task.delay(2, function()
        GetKeyLabel.Text = "GET FREE KEY  →"
        TweenService:Create(GetKeyBtn, TweenInfo.new(0.2),
            {BackgroundColor3 = Color3.fromRGB(88, 101, 242)}):Play()
    end)
end)

-- ── Submit / Activate button ───────────────
local SubmitBtn = Instance.new("TextButton")
SubmitBtn.Name             = "SubmitBtn"
SubmitBtn.Size             = UDim2.new(1, -40, 0, 42)
SubmitBtn.Position         = UDim2.new(0, 20, 0, 180)
SubmitBtn.BackgroundColor3 = Color3.fromRGB(30, 28, 45)
SubmitBtn.Text             = ""
SubmitBtn.BorderSizePixel  = 0
SubmitBtn.ZIndex           = 4
SubmitBtn.Parent           = Body

local SubmitCorner = Instance.new("UICorner")
SubmitCorner.CornerRadius = UDim.new(0, 8)
SubmitCorner.Parent       = SubmitBtn

local SubmitStroke = Instance.new("UIStroke")
SubmitStroke.Color     = Color3.fromRGB(70, 55, 130)
SubmitStroke.Thickness = 1.2
SubmitStroke.Parent    = SubmitBtn

local SubmitLabel = Instance.new("TextLabel")
SubmitLabel.Size              = UDim2.new(1, 0, 1, 0)
SubmitLabel.BackgroundTransparency = 1
SubmitLabel.Text              = "Activate Key"
SubmitLabel.TextColor3        = Color3.fromRGB(200, 195, 240)
SubmitLabel.TextSize          = 14
SubmitLabel.Font              = Enum.Font.GothamBold
SubmitLabel.ZIndex            = 5
SubmitLabel.Parent            = SubmitBtn

SubmitBtn.MouseEnter:Connect(function()
    TweenService:Create(SubmitStroke, TweenInfo.new(0.15),
        {Color = Color3.fromRGB(120, 80, 255)}):Play()
end)
SubmitBtn.MouseLeave:Connect(function()
    TweenService:Create(SubmitStroke, TweenInfo.new(0.15),
        {Color = Color3.fromRGB(70, 55, 130)}):Play()
end)

-- ── Activate key handler (no real check) ──
SubmitBtn.MouseButton1Click:Connect(function()
    local key = TextBox.Text
    if key == "" then
        -- Shake animation to prompt user
        local origPos = InputFrame.Position
        for i = 1, 4 do
            TweenService:Create(InputFrame, TweenInfo.new(0.05),
                {Position = UDim2.new(0, 20 + (i % 2 == 0 and 6 or -6), 0, 72)}):Play()
            task.wait(0.05)
        end
        InputFrame.Position = origPos
        TweenService:Create(InputStroke, TweenInfo.new(0.15),
            {Color = Color3.fromRGB(220, 60, 80)}):Play()
        task.delay(1, function()
            TweenService:Create(InputStroke, TweenInfo.new(0.2),
                {Color = Color3.fromRGB(70, 55, 130)}):Play()
        end)
        return
    end

    -- ── Place your script logic here ──────────
    -- This fires when the user presses "Activate Key"
    -- Example: loadstring(game:HttpGet("your_script_url"))()
    -- ─────────────────────────────────────────

    -- Success visual
    SubmitLabel.Text = "✓  Key Accepted!"
    TweenService:Create(SubmitBtn, TweenInfo.new(0.2),
        {BackgroundColor3 = Color3.fromRGB(40, 160, 90)}):Play()
    TweenService:Create(SubmitStroke, TweenInfo.new(0.2),
        {Color = Color3.fromRGB(40, 160, 90)}):Play()
    task.delay(0.8, function()
        TweenService:Create(Window, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
            {BackgroundTransparency = 1, Position = UDim2.new(0.5, -210, 0.4, -155)}):Play()
        TweenService:Create(Overlay, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
        task.delay(0.35, function() ScreenGui:Destroy() end)
    end)
end)

-- ── Footer ─────────────────────────────────
local Footer = Instance.new("TextLabel")
Footer.Name              = "Footer"
Footer.Size              = UDim2.new(1, -40, 0, 18)
Footer.Position          = UDim2.new(0, 20, 1, -26)
Footer.BackgroundTransparency = 1
Footer.Text              = "Join our Discord to receive your key for free."
Footer.TextColor3        = Color3.fromRGB(80, 75, 110)
Footer.TextSize          = 11
Footer.Font              = Enum.Font.Gotham
Footer.TextXAlignment    = Enum.TextXAlignment.Center
Footer.ZIndex            = 4
Footer.Parent            = Body

-- ══════════════════════════════════════════
--  Done
-- ══════════════════════════════════════════
print("[KeySystem] UI loaded successfully.")
