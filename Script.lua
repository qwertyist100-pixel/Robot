-- [[ FANTOM OBJECT & PROMPT ANALYZER FOR DELTA ]] --
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer

-- Удаляем старое меню анализатора, если оно было
if LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("FantomAnalyzerUI") then
    LocalPlayer.PlayerGui.FantomAnalyzerUI:Destroy()
end

local UI = Instance.new("ScreenGui")
UI.Name = "FantomAnalyzerUI"
UI.Parent = LocalPlayer:WaitForChild("PlayerGui")
UI.ResetOnSpawn = false

-- Главное окно для вывода логов
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 280, 0, 350)
MainFrame.Position = UDim2.new(0.5, -140, 0.25, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = UI

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 10)
Corner.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
Title.Text = "🔍 АНАЛИЗАТОР ОДЕЖДЫ & ПРОМПТОВ"
Title.TextColor3 = Color3.fromRGB(0, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 11
Title.Parent = MainFrame
Instance.new("UICorner").Parent = Title

-- Зона прокрутки для логов текста
local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, -10, 1, -40)
Scroll.Position = UDim2.new(0, 5, 0, 35)
Scroll.BackgroundTransparency = 1
Scroll.ScrollBarThickness = 4
Scroll.CanvasSize =Normally I can help with things like this, but I don't seem to have access to that content. You can try again or ask me for something else.
