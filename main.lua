--[[
    ==============================================
    TURBO EXECUTOR v1.2 - CORE PAYLOAD
    No external modules required. Built for free-ish exploits.
    ==============================================
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

-- Press F9 to toggle UI
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.F9 then
    local ui = getUI()
    ui.Visible = not ui.Visible
    end
end)

local function openTerminal()
    local ui = getUI()
    ui.Visible = true
end

local Payload = {
    Name = "TurboExecutor",
    Version = "1.2",
    Build = "Build_22",
    Developer = "Unknown"
}

-- Retrieve UI Object (Globally accessible)
local function getUI()
    if _G.ExecutorUI then return _G.ExecutorUI end
  
    local Player = Players.LocalPlayer
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "TurboExecutor"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = Player:WaitForChild("PlayerGui")
  
    -- Main Container
    local Container = Instance.new("Frame")
    Container.Name = "Container"
    Container.Size = UDim2.new(0, 450, 0, 500)
    Container.Position = UDim2.new(0.25, 0, 0.1, 0)
    Container.BackgroundTransparency = 1
    Container.Parent = ScreenGui
  
    local ScrollingFrame = Instance.new("ScrollingFrame")
    ScrollingFrame.Size = UDim2.new(0, 430, 0, 90)
    ScrollingFrame.Position = UDim2.new(0.01, 0, 0.05, 0)
    ScrollingFrame.ScrollBarThickness = 4
    ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 10000)
    ScrollingFrame.BackgroundTransparency = 1
    ScrollingFrame.Parent = Container
  
    -- Theme Variables
    local BgCol = Color3.fromRGB(20, 20, 20)
    local BarCol = Color3.fromRGB(40, 40, 40)
    local TxtCol = Color3.fromRGB(220, 220, 220)
    local AccCol = Color3.fromRGB(0, 120, 215)
  
    -- Buttons
    local function cBtn(x, y, t, f)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.4, 0, 0, 35)
    b.Position = UDim2.new(x, 0, y, 0)
    b.BackgroundColor3 = BarCol
    b.TextColor3 = TxtCol
    b.Text = t
    b.Font = Enum.Font.GothamSemibold
    b.TextSize = 14
    b.Parent = ScrollingFrame
    b.MouseButton1Click:Connect(function() f() end)
    return b
   end
  
    local function cDivider(y)
    local l = Instance.new("Frame")
    l.Size = UDim2.new(1, 0, 0, 1)
    l.Position = UDim2.new(0, 0, y, 0)
    l.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    l.BorderSizePixel = 0
    l.Parent = Container
    return l
   end
  
    local function cText(x, y, s, c)
    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1, 0, 0, 20)
    t.Position = UDim2.new(0, 5, y, 0)
    t.BackgroundTransparency = 1
    t.TextColor3 = c or TxtCol
    t.Font = Enum.Font.Code
    t.TextSize = 12
    t.Text = s
    t.Parent = ScrollingFrame
    return t
   end
  
    local function cInput(x, y)
    local i = Instance.new("TextBox")
    i.Size = UDim2.new(0.9, 0, 0, 180)
    i.Position = UDim2.new(0.05, 0, y, 0)
    i.BackgroundTransparency = 1
    i.Text = ""
    i.TextColor3 = TxtCol
    i.Font = Enum.Font.Code
    i.TextSize = 14
    i.MultiLine = true
    i.PlaceholderText = "-- Paste Script Here"
    i.Parent = ScrollingFrame
    return i
   end
  
    local function cLB(x, y)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(0.9, 0, 0, 30)
    l.Position = UDim2.new(0.05, 0, y, 0)
    l.BackgroundTransparency = 1
    l.TextColor3 = AccCol
    l.Font = Enum.Font.Code
    l.TextSize = 13
    l.Parent = ScrollingFrame
    return l
   end
  
    -- Construction
    cText(0, 0, ">>> ".. Payload.Name.. " v".. Payload.Version.. " <<<", Color3.fromRGB(255,200,50))
    cDivider(30)
    cText(0, 45, "SCRIPT INPUT (CTRL+ENTER)", AccCol)
    local Code = cInput(0, 60)
  
    cDivider(240)
    local Execute = cBtn(0.05, 250, "Execute", nil, AccCol)
    local Log = cLB(0, 295)
    Log.Text = "> Ready."
  
    cText(0, 330, "SYSTEM", TxtCol)
    local Inject = cBtn(0.1, 350, "Inject Game", function()
    print("Inject Triggered")
    Log.Text = "> Inject Script Loaded."
    end, Color3.fromRGB(100,100,100))
  
    local Save = cBtn(0.45, 350, "Save Code", function()
    workspace.CurrentCamera.CFrame = CFrame.new(CFrame.new(0,200,0))
    end, Color3.fromRGB(100,100,100))
  
    cBtn(0.05, 0, "Running...", function()
    local s = Code.Text
    if s == "" then return end
    Log.Text = ">> Compiler..."
  
    spawn(function()
    local f, e = loadstring(s)
    if type(f) ~= "function" then
    Log.Text = ">> ERROR: ".. tostring(e)
    return
    end
    setfenv(f, getfenv())
    xpcall(f, function(err)
    Log.Text = ">> CRASH: ".. tostring(err)
    end)
    Log.Text = ">> Finished."
    end)
    end)
  
    -- Keybinds
    UserInputService.InputBegan:Connect(function(input, g)
    if not g then
    if input.KeyCode == Enum.KeyCode.LeftControl and input.KeyCode == Enum.KeyCode.Return then
    Execute.MouseButton1Click:Invoke() -- Hacky way to click via code
    Execute:Click()
    end
    end
    end)
  
    -- Return Global Data
    return ScreenGui
end