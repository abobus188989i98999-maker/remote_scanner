local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")

-- 1. ОСНОВНОЙ КОНТЕЙНЕР
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Remote_Scanner_Ultimate_Final"
ScreenGui.ResetOnSpawn = false

-- Проверка прав на CoreGui
local success, err = pcall(function()
    ScreenGui.Parent = CoreGui
end)
if not success then
    ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

-- 2. ГЛАВНОЕ ОКНО (Широкое)
local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
MainFrame.Size = UDim2.new(0, 750, 0, 480) -- Увеличена высота для удобства
MainFrame.Position = UDim2.new(0.5, -375, 0.5, -240)
MainFrame.Active = true
MainFrame.Draggable = true

-- КНОПКА ЗАКРЫТИЯ (X)
local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = MainFrame
CloseBtn.Position = UDim2.new(1, -30, 0, 0)
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Text = "X"
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.BorderColor3 = Color3.fromRGB(0, 0, 0)
CloseBtn.Font = Enum.Font.RobotoMono
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

-- ЗАГОЛОВОК РАЗДЕЛА
local Title = Instance.new("TextLabel")
Title.Parent = MainFrame
Title.Size = UDim2.new(1, -30, 0, 30)
Title.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Text = "  REMOTE RECONNAISSANCE ENGINE V3"
Title.Font = Enum.Font.RobotoMono
Title.TextXAlignment = Enum.TextXAlignment.Left

-- ПОИСК
local SearchBar = Instance.new("TextBox")
SearchBar.Parent = MainFrame
SearchBar.Position = UDim2.new(0.05, 0, 0.08, 0)
SearchBar.Size = UDim2.new(0.9, 0, 0, 30)
SearchBar.PlaceholderText = "Type remote name to search..."
SearchBar.Text = ""
SearchBar.BorderColor3 = Color3.fromRGB(0, 0, 0)
SearchBar.Font = Enum.Font.SourceSansItalic

-- КНОПКА СКАНА
local ScanBtn = Instance.new("TextButton")
ScanBtn.Parent = MainFrame
ScanBtn.Position = UDim2.new(0.05, 0, 0.16, 0)
ScanBtn.Size = UDim2.new(0.9, 0, 0, 35)
ScanBtn.Text = "RUN FULL SYSTEM SCAN"
ScanBtn.Font = Enum.Font.SourceSansBold
ScanBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ScanBtn.BorderColor3 = Color3.fromRGB(0, 0, 0)

-- СПИСОК (ScrollingFrame)
local ResultsFrame = Instance.new("ScrollingFrame")
ResultsFrame.Parent = MainFrame
ResultsFrame.Position = UDim2.new(0.05, 0, 0.26, 0)
ResultsFrame.Size = UDim2.new(0.9, 0, 0, 270)
ResultsFrame.BackgroundColor3 = Color3.fromRGB(252, 252, 252)
ResultsFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
ResultsFrame.ScrollBarThickness = 8

local ListLayout = Instance.new("UIListLayout")
ListLayout.Parent = ResultsFrame
ListLayout.Padding = UDim.new(0, 5)

-- СТАТИСТИКА (Счетчик типов)
local StatBar = Instance.new("TextLabel")
StatBar.Parent = MainFrame
StatBar.Position = UDim2.new(0.05, 0, 0.85, 0)
StatBar.Size = UDim2.new(0.9, 0, 0, 50)
StatBar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
StatBar.TextColor3 = Color3.fromRGB(255, 255, 255)
StatBar.Font = Enum.Font.Code
StatBar.TextSize = 14
StatBar.Text = "SYSTEM IDLE | AWAITING SCAN"

--- ФУНКЦИОНАЛ ---

local function createEntry(obj)
    local isEvent = obj:IsA("RemoteEvent")
    local EntryFrame = Instance.new("Frame")
    EntryFrame.Parent = ResultsFrame
    EntryFrame.Size = UDim2.new(1, -10, 0, 45) -- Высота для двух строк
    EntryFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    EntryFrame.BorderColor3 = Color3.fromRGB(230, 230, 230)
    EntryFrame.Name = obj.Name:lower()

    -- Имя и Тип (Верхняя строка)
    local NameLabel = Instance.new("TextLabel")
    NameLabel.Parent = EntryFrame
    NameLabel.Size = UDim2.new(0.8, 0, 0.5, 0)
    NameLabel.Position = UDim2.new(0.02, 0, 0, 0)
    NameLabel.BackgroundTransparency = 1
    NameLabel.RichText = true
    NameLabel.TextXAlignment = Enum.TextXAlignment.Left
    NameLabel.Font = Enum.Font.SourceSansBold
    NameLabel.TextSize = 12
    local color = isEvent and "rgb(0,120,215)" or "rgb(150,0,200)"
    NameLabel.Text = string.format("<font color='%s'>[%s]</font> %s", color, obj.ClassName, obj.Name)

    -- ПОЛНЫЙ ПУТЬ (Нижняя строка)
    local PathLabel = Instance.new("TextLabel")
    PathLabel.Parent = EntryFrame
    PathLabel.Size = UDim2.new(0.8, 0, 0.5, 0)
    PathLabel.Position = UDim2.new(0.02, 0, 0.5, 0)
    PathLabel.BackgroundTransparency = 1
    PathLabel.TextColor3 = Color3.fromRGB(130, 130, 130)
    PathLabel.Text = obj:GetFullName()
    PathLabel.TextXAlignment = Enum.TextXAlignment.Left
    PathLabel.Font = Enum.Font.Code
    PathLabel.TextSize = 10

    -- Кнопка COPY PATH
    local CopyBtn = Instance.new("TextButton")
    CopyBtn.Parent = EntryFrame
    CopyBtn.Size = UDim2.new(0.15, 0, 0.8, 0)
    CopyBtn.Position = UDim2.new(0.83, 0, 0.1, 0)
    CopyBtn.Text = "COPY PATH"
    CopyBtn.Font = Enum.Font.SourceSansBold
    CopyBtn.TextSize = 10
    CopyBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    CopyBtn.BorderColor3 = Color3.fromRGB(0, 0, 0)

    CopyBtn.MouseButton1Click:Connect(function()
        if setclipboard then
            setclipboard(obj:GetFullName())
            CopyBtn.Text = "COPIED!"
            task.wait(0.5)
            CopyBtn.Text = "COPY PATH"
        end
    end)
end

ScanBtn.MouseButton1Click:Connect(function()
    for _, child in pairs(ResultsFrame:GetChildren()) do
        if child:IsA("Frame") then child:Destroy() end
    end
    
    local ev, fn = 0, 0
    for _, obj in pairs(game:GetDescendants()) do
        if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
            if obj:IsA("RemoteEvent") then ev = ev + 1 else fn = fn + 1 end
            createEntry(obj)
        end
    end
    
    StatBar.Text = string.format("TOTAL FOUND: %d\nREMOTE EVENTS: %d | REMOTE FUNCTIONS: %d", (ev + fn), ev, fn)
    ResultsFrame.CanvasSize = UDim2.new(0, 0, 0, ListLayout.AbsoluteContentSize.Y)
end)

SearchBar:GetPropertyChangedSignal("Text"):Connect(function()
    local query = SearchBar.Text:lower()
    for _, item in pairs(ResultsFrame:GetChildren()) do
        if item:IsA("Frame") then
            item.Visible = string.find(item.Name, query) and true or false
        end
    end
    ResultsFrame.CanvasSize = UDim2.new(0, 0, 0, ListLayout.AbsoluteContentSize.Y)
end)
