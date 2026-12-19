-- PART 1: CONFIG, UNIVERSAL SCRIPTS & WINDOW
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer

local Hub = {
    Accent = Color3.fromRGB(245, 175, 50),
    AccentElements = {},
    ThemeColors = {
        Color3.fromRGB(245, 175, 50),
        Color3.fromRGB(255, 255, 255),
        Color3.fromRGB(115, 105, 255),
        Color3.fromRGB(65, 135, 255),
        Color3.fromRGB(80, 220, 130),
        Color3.fromRGB(255, 95, 115),
        Color3.fromRGB(85, 215, 235),
        Color3.fromRGB(215, 115, 255)
    },
    GamesList = {
        {
            Name = "For delta user",
            PlaceId = 83231110576031,
            Image = "rbxthumb://type=GameThumbnail&id=83231110576031&w=512&h=512",
            ScriptURL = "YOUR_RAW_SCRIPT_URL_HERE"
        },
        {
            Name = "Infinite Yield",
            Image = "rbxassetid://13344335912",
            ScriptURL = "https://githubusercontent.com"
        },
        {
            Name = "Nameless Admin",
            Image = "rbxassetid://13344335912",
            ScriptURL = "https://githubusercontent.com"
        },
        {
            Name = "CMD-X Admin",
            Image = "rbxassetid://13344335912",
            ScriptURL = "https://githubusercontent.com"
        },
        {
            Name = "Fates Admin",
            Image = "rbxassetid://13344335912",
            ScriptURL = "https://githubusercontent.com"
        },
        {
            Name = "Dark Dex V3",
            Image = "rbxassetid://13344335912",
            ScriptURL = "https://githubusercontent.com"
        },
        {
            Name = "SimpleSpy V3",
            Image = "rbxassetid://13344335912",
            ScriptURL = "https://githubusercontent.com"
        },
        {
            Name = "Hydroxide",
            Image = "rbxassetid://13344335912",
            ScriptURL = "https://githubusercontent.com"
        },
        {
            Name = "Orca Hub",
            Image = "rbxassetid://13344335912",
            ScriptURL = "https://githubusercontent.com"
        },
        {
            Name = "Sirius Hub",
            Image = "rbxassetid://13344335912",
            ScriptURL = "https://sirius.menu"
        },
        {
            Name = "Universal Fly GUI",
            Image = "rbxassetid://13344335912",
            ScriptURL = "https://githubusercontent.com"
        },
        {
            Name = "Mobile Shiftlock",
            Image = "rbxassetid://13344335912",
            ScriptURL = "https://githubusercontent.com"
        },
        {
            Name = "Universal BTools",
            Image = "rbxassetid://13344335912",
            CustomFunc = function()
                Instance.new("HopperBin", LocalPlayer.Backpack).BinType = Enum.BinType.Clone
                Instance.new("HopperBin", LocalPlayer.Backpack).BinType = Enum.BinType.Hammer
                Instance.new("HopperBin", LocalPlayer.Backpack).BinType = Enum.BinType.Grab
            end
        },
        {
            Name = "FPS Booster",
            Image = "rbxassetid://13344335912",
            CustomFunc = function()
                for _, v in ipairs(workspace:GetDescendants()) do
                    if v:IsA("BasePart") then
                        v.Material = Enum.Material.SmoothPlastic
                        v.Reflectance = 0
                    elseif v:IsA("Decal") or v:IsA("Texture") then
                        v.Transparency = 1
                    end
                end
            end
        },
        {
            Name = "Anti-AFK",
            Image = "rbxassetid://13344335912",
            CustomFunc = function()
                local vu = game:GetService("VirtualUser")
                LocalPlayer.Idled:Connect(function()
                    vu:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                    task.wait(1)
                    vu:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                end)
            end
        },
        {
            Name = "Rejoin Server",
            Image = "rbxassetid://13344335912",
            CustomFunc = function()
                TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
            end
        }
    }
}

local function GetSafeParent()
    if typeof(gethui) == "function" then
        local ok, hui = pcall(gethui)
        if ok and hui then return hui end
    end
    local ok = pcall(function() return CoreGui.Name end)
    if ok then return CoreGui end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local ParentGui = GetSafeParent()
if ParentGui:FindFirstChild("DeltaHubLoader") then
    ParentGui.DeltaHubLoader:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DeltaHubLoader"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = ParentGui

-- Floating Toggle Pill (Minimize / Reopen)
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 44, 0, 44)
ToggleBtn.Position = UDim2.new(0, 14, 0.5, -22)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
ToggleBtn.Text = "YH"
ToggleBtn.Font = Enum.Font.GothamBlack
ToggleBtn.TextSize = 16
ToggleBtn.TextColor3 = Hub.Accent
ToggleBtn.Parent = ScreenGui
table.insert(Hub.AccentElements, ToggleBtn)

local TogCorner = Instance.new("UICorner")
TogCorner.CornerRadius = UDim.new(1, 0)
TogCorner.Parent = ToggleBtn

local TogStroke = Instance.new("UIStroke")
TogStroke.Color = Color3.fromRGB(55, 55, 62)
TogStroke.Thickness = 1.5
TogStroke.Parent = ToggleBtn

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 620, 0, 380)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.BackgroundColor3 = Color3.fromRGB(14, 14, 16)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

local UIScale = Instance.new("UIScale")
UIScale.Parent = MainFrame

local function UpdateScale()
    local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
    UIScale.Scale = (vp.X < 700 or vp.Y < 430) and math.clamp(math.min(vp.X / 680, vp.Y / 430), 0.65, 1) or 1
end
UpdateScale()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(UpdateScale)
end

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(45, 45, 50)
MainStroke.Thickness = 1
MainStroke.Parent = MainFrame

local dragging, dragInput, dragStart, startPos = false
MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
-- PART 2: SIDEBAR, PROFILE & TOP BAR
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 175, 1, 0)
Sidebar.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame

local SideCorner = Instance.new("UICorner")
SideCorner.CornerRadius = UDim.new(0, 10)
SideCorner.Parent = Sidebar

local SideDivider = Instance.new("Frame")
SideDivider.Size = UDim2.new(0, 1, 1, 0)
SideDivider.Position = UDim2.new(1, 0, 0, 0)
SideDivider.BackgroundColor3 = Color3.fromRGB(38, 38, 42)
SideDivider.BorderSizePixel = 0
SideDivider.Parent = Sidebar

local LogoLabel = Instance.new("TextLabel")
LogoLabel.Size = UDim2.new(1, 0, 0, 90)
LogoLabel.Position = UDim2.new(0, 0, 0, 10)
LogoLabel.BackgroundTransparency = 1
LogoLabel.Text = "YH"
LogoLabel.Font = Enum.Font.GothamBlack
LogoLabel.TextSize = 46
LogoLabel.TextColor3 = Hub.Accent
LogoLabel.Parent = Sidebar
table.insert(Hub.AccentElements, LogoLabel)

local TabBox = Instance.new("Frame")
TabBox.Size = UDim2.new(1, -24, 0, 52)
TabBox.Position = UDim2.new(0, 12, 0, 155)
TabBox.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
TabBox.Parent = Sidebar

local TabCorner = Instance.new("UICorner")
TabCorner.CornerRadius = UDim.new(0, 8)
TabCorner.Parent = TabBox

local TabStroke = Instance.new("UIStroke")
TabStroke.Color = Color3.fromRGB(45, 45, 50)
TabStroke.Parent = TabBox

local TabIndicator = Instance.new("Frame")
TabIndicator.Size = UDim2.new(0, 3, 0, 26)
TabIndicator.Position = UDim2.new(0, 0, 0.5, -13)
TabIndicator.BackgroundColor3 = Hub.Accent
TabIndicator.BorderSizePixel = 0
TabIndicator.Parent = TabBox
table.insert(Hub.AccentElements, TabIndicator)

local IndCorner = Instance.new("UICorner")
IndCorner.CornerRadius = UDim.new(1, 0)
IndCorner.Parent = TabIndicator

local TabTitle = Instance.new("TextLabel")
TabTitle.Size = UDim2.new(1, -20, 0, 20)
TabTitle.Position = UDim2.new(0, 16, 0, 8)
TabTitle.BackgroundTransparency = 1
TabTitle.Text = "Universal"
TabTitle.Font = Enum.Font.GothamBold
TabTitle.TextSize = 14
TabTitle.TextColor3 = Color3.fromRGB(240, 240, 240)
TabTitle.TextXAlignment = Enum.TextXAlignment.Left
TabTitle.Parent = TabBox

local TabSub = Instance.new("TextLabel")
TabSub.Size = UDim2.new(1, -20, 0, 16)
TabSub.Position = UDim2.new(0, 16, 0, 27)
TabSub.BackgroundTransparency = 1
TabSub.Text = "all scripts"
TabSub.Font = Enum.Font.Gotham
TabSub.TextSize = 11
TabSub.TextColor3 = Color3.fromRGB(130, 130, 138)
TabSub.TextXAlignment = Enum.TextXAlignment.Left
TabSub.Parent = TabBox

local ProfileBox = Instance.new("Frame")
ProfileBox.Size = UDim2.new(1, -24, 0, 52)
ProfileBox.Position = UDim2.new(0, 12, 1, -64)
ProfileBox.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
ProfileBox.Parent = Sidebar

local ProfCorner = Instance.new("UICorner")
ProfCorner.CornerRadius = UDim.new(0, 8)
ProfCorner.Parent = ProfileBox

local ProfStroke = Instance.new("UIStroke")
ProfStroke.Color = Color3.fromRGB(40, 40, 45)
ProfStroke.Parent = ProfileBox

local AvatarImg = Instance.new("ImageLabel")
AvatarImg.Size = UDim2.new(0, 34, 0, 34)
AvatarImg.Position = UDim2.new(0, 9, 0.5, -17)
AvatarImg.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
AvatarImg.Parent = ProfileBox

task.spawn(function()
    local ok, thumb = pcall(function()
        return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
    end)
    if ok and thumb then AvatarImg.Image = thumb end
end)

local AvCorner = Instance.new("UICorner")
AvCorner.CornerRadius = UDim.new(1, 0)
AvCorner.Parent = AvatarImg

local DisplayName = Instance.new("TextLabel")
DisplayName.Size = UDim2.new(1, -52, 0, 18)
DisplayName.Position = UDim2.new(0, 50, 0, 9)
DisplayName.BackgroundTransparency = 1
DisplayName.Text = LocalPlayer.DisplayName
DisplayName.Font = Enum.Font.GothamBold
DisplayName.TextSize = 12
DisplayName.TextColor3 = Color3.fromRGB(235, 235, 240)
DisplayName.TextXAlignment = Enum.TextXAlignment.Left
DisplayName.TextTruncate = Enum.TextTruncate.AtEnd
DisplayName.Parent = ProfileBox

local UserName = Instance.new("TextLabel")
UserName.Size = UDim2.new(1, -52, 0, 14)
UserName.Position = UDim2.new(0, 50, 0, 27)
UserName.BackgroundTransparency = 1
UserName.Text = "@" .. LocalPlayer.Name
UserName.Font = Enum.Font.Gotham
UserName.TextSize = 10
UserName.TextColor3 = Hub.Accent
UserName.TextXAlignment = Enum.TextXAlignment.Left
UserName.TextTruncate = Enum.TextTruncate.AtEnd
UserName.Parent = ProfileBox
table.insert(Hub.AccentElements, UserName)

local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -176, 1, 0)
ContentArea.Position = UDim2.new(0, 176, 0, 0)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainFrame

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 42)
TopBar.BackgroundTransparency = 1
TopBar.Parent = ContentArea

local TopSubText = Instance.new("TextLabel")
TopSubText.Size = UDim2.new(0, 160, 1, 0)
TopSubText.Position = UDim2.new(0, 16, 0, 0)
TopSubText.BackgroundTransparency = 1
TopSubText.Text = "For delta user"
TopSubText.Font = Enum.Font.GothamMedium
TopSubText.TextSize = 12
TopSubText.TextColor3 = Color3.fromRGB(150, 150, 158)
TopSubText.TextXAlignment = Enum.TextXAlignment.Left
TopSubText.Parent = TopBar

local DotsHolder = Instance.new("Frame")
DotsHolder.Size = UDim2.new(0, 180, 0, 20)
DotsHolder.Position = UDim2.new(1, -194, 0.5, -10)
DotsHolder.BackgroundTransparency = 1
DotsHolder.Parent = TopBar

local DotsLayout = Instance.new("UIListLayout")
DotsLayout.FillDirection = Enum.FillDirection.Horizontal
DotsLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
DotsLayout.VerticalAlignment = Enum.VerticalAlignment.Center
DotsLayout.Padding = UDim.new(0, 6)
DotsLayout.Parent = DotsHolder

for _, color in ipairs(Hub.ThemeColors) do
    local Dot = Instance.new("TextButton")
    Dot.Size = UDim2.new(0, 13, 0, 13)
    Dot.BackgroundColor3 = color
    Dot.Text = ""
    Dot.AutoButtonColor = false
    Dot.Parent = DotsHolder

    local DotCorner = Instance.new("UICorner")
    DotCorner.CornerRadius = UDim.new(1, 0)
    DotCorner.Parent = Dot

    Dot.MouseButton1Click:Connect(function()
        Hub.Accent = color
        for _, el in ipairs(Hub.AccentElements) do
            if el:IsA("TextLabel") or el:IsA("TextButton") then el.TextColor3 = color
            elseif el:IsA("Frame") then el.BackgroundColor3 = color end
        end
    end)
end
-- PART 3: SCRIPTS GRID, SEARCH & UNLOAD
local GamesPanel = Instance.new("Frame")
GamesPanel.Size = UDim2.new(1, -28, 1, -106)
GamesPanel.Position = UDim2.new(0, 14, 0, 44)
GamesPanel.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
GamesPanel.Parent = ContentArea

local PanelCorner = Instance.new("UICorner")
PanelCorner.CornerRadius = UDim.new(0, 8)
PanelCorner.Parent = GamesPanel

local PanelStroke = Instance.new("UIStroke")
PanelStroke.Color = Color3.fromRGB(45, 42, 36)
PanelStroke.Parent = GamesPanel

local PanelTitle = Instance.new("TextLabel")
PanelTitle.Size = UDim2.new(1, -24, 0, 32)
PanelTitle.Position = UDim2.new(0, 14, 0, 4)
PanelTitle.BackgroundTransparency = 1
PanelTitle.Text = "Universal Scripts (" .. #Hub.GamesList .. ")"
PanelTitle.Font = Enum.Font.GothamBold
PanelTitle.TextSize = 13
PanelTitle.TextColor3 = Color3.fromRGB(235, 235, 240)
PanelTitle.TextXAlignment = Enum.TextXAlignment.Left
PanelTitle.Parent = GamesPanel

local SearchBox = Instance.new("TextBox")
SearchBox.Size = UDim2.new(1, -28, 0, 32)
SearchBox.Position = UDim2.new(0, 14, 0, 38)
SearchBox.BackgroundColor3 = Color3.fromRGB(14, 14, 16)
SearchBox.PlaceholderText = "Search scripts..."
SearchBox.PlaceholderColor3 = Color3.fromRGB(115, 115, 122)
SearchBox.Text = ""
SearchBox.Font = Enum.Font.Gotham
SearchBox.TextSize = 12
SearchBox.TextColor3 = Color3.fromRGB(240, 240, 240)
SearchBox.TextXAlignment = Enum.TextXAlignment.Left
SearchBox.ClearTextOnFocus = false
SearchBox.Parent = GamesPanel

local SearchPad = Instance.new("UIPadding")
SearchPad.PaddingLeft = UDim.new(0, 12)
SearchPad.Parent = SearchBox

local SearchCorner = Instance.new("UICorner")
SearchCorner.CornerRadius = UDim.new(0, 6)
SearchCorner.Parent = SearchBox

local SearchStroke = Instance.new("UIStroke")
SearchStroke.Color = Color3.fromRGB(50, 46, 38)
SearchStroke.Parent = SearchBox

local CardsScroll = Instance.new("ScrollingFrame")
CardsScroll.Size = UDim2.new(1, -28, 1, -86)
CardsScroll.Position = UDim2.new(0, 14, 0, 78)
CardsScroll.BackgroundTransparency = 1
CardsScroll.BorderSizePixel = 0
CardsScroll.ScrollBarThickness = 4
CardsScroll.ScrollBarImageColor3 = Color3.fromRGB(70, 70, 78)
CardsScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
CardsScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
CardsScroll.Parent = GamesPanel

local GridLayout = Instance.new("UIGridLayout")
GridLayout.CellSize = UDim2.new(0, 124, 0, 125)
GridLayout.CellPadding = UDim2.new(0, 10, 0, 10)
GridLayout.SortOrder = Enum.SortOrder.LayoutOrder
GridLayout.Parent = CardsScroll

local Cards = {}

for _, gameData in ipairs(Hub.GamesList) do
    local Card = Instance.new("TextButton")
    Card.Name = gameData.Name
    Card.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
    Card.Text = ""
    Card.AutoButtonColor = false
    Card.Parent = CardsScroll

    local CardCorner = Instance.new("UICorner")
    CardCorner.CornerRadius = UDim.new(0, 8)
    CardCorner.Parent = Card

    local CardStroke = Instance.new("UIStroke")
    CardStroke.Color = (gameData.PlaceId == game.PlaceId) and Hub.Accent or Color3.fromRGB(45, 45, 50)
    CardStroke.Parent = Card

    local Thumb = Instance.new("ImageLabel")
    Thumb.Size = UDim2.new(0, 76, 0, 76)
    Thumb.Position = UDim2.new(0.5, -38, 0, 10)
    Thumb.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    Thumb.Image = gameData.Image
    Thumb.ScaleType = Enum.ScaleType.Crop
    Thumb.Parent = Card

    local ThumbCorner = Instance.new("UICorner")
    ThumbCorner.CornerRadius = UDim.new(0, 6)
    ThumbCorner.Parent = Thumb

    local GameTitle = Instance.new("TextLabel")
    GameTitle.Size = UDim2.new(1, -12, 0, 22)
    GameTitle.Position = UDim2.new(0, 6, 1, -28)
    GameTitle.BackgroundTransparency = 1
    GameTitle.Text = gameData.Name
    GameTitle.Font = Enum.Font.GothamBold
    GameTitle.TextSize = 11
    GameTitle.TextColor3 = Color3.fromRGB(235, 235, 240)
    GameTitle.TextTruncate = Enum.TextTruncate.AtEnd
    GameTitle.Parent = Card

    Card.MouseEnter:Connect(function()
        TweenService:Create(CardStroke, TweenInfo.new(0.15), {Color = Hub.Accent}):Play()
    end)
    Card.MouseLeave:Connect(function()
        local baseColor = (gameData.PlaceId == game.PlaceId) and Hub.Accent or Color3.fromRGB(45, 45, 50)
        TweenService:Create(CardStroke, TweenInfo.new(0.15), {Color = baseColor}):Play()
    end)

    Card.MouseButton1Click:Connect(function()
        GameTitle.Text = "Executing..."
        GameTitle.TextColor3 = Hub.Accent
        task.spawn(function()
            local success, err = pcall(function()
                if gameData.CustomFunc then
                    gameData.CustomFunc()
                else
                    loadstring(game:HttpGet(gameData.ScriptURL))()
                end
            end)
            if success then
                GameTitle.Text = "Executed!"
                GameTitle.TextColor3 = Color3.fromRGB(80, 220, 130)
            else
                GameTitle.Text = "Error!"
                GameTitle.TextColor3 = Color3.fromRGB(255, 95, 115)
                warn("[Delta Hub Error]:", err)
            end
            task.wait(1.5)
            GameTitle.Text = gameData.Name
            GameTitle.TextColor3 = Color3.fromRGB(235, 235, 240)
        end)
    end)

    table.insert(Cards, {Button = Card, Name = gameData.Name:lower()})
end

SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
    local query = SearchBox.Text:lower()
    for _, item in ipairs(Cards) do
        item.Button.Visible = (query == "" or item.Name:find(query, 1, true) ~= nil)
    end
end)

local UnloadBtn = Instance.new("TextButton")
UnloadBtn.Size = UDim2.new(1, -28, 0, 38)
UnloadBtn.Position = UDim2.new(0, 14, 1, -50)
UnloadBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
UnloadBtn.Text = "  ⏻  Unload loader"
UnloadBtn.Font = Enum.Font.GothamMedium
UnloadBtn.TextSize = 13
UnloadBtn.TextColor3 = Color3.fromRGB(160, 160, 168)
UnloadBtn.TextXAlignment = Enum.TextXAlignment.Left
UnloadBtn.AutoButtonColor = false
UnloadBtn.Parent = ContentArea

local UnloadPad = Instance.new("UIPadding")
UnloadPad.PaddingLeft = UDim.new(0, 12)
UnloadPad.Parent = UnloadBtn

local UnloadCorner = Instance.new("UICorner")
UnloadCorner.CornerRadius = UDim.new(0, 8)
UnloadCorner.Parent = UnloadBtn

local UnloadStroke = Instance.new("UIStroke")
UnloadStroke.Color = Color3.fromRGB(45, 42, 36)
UnloadStroke.Parent = UnloadBtn

UnloadBtn.MouseEnter:Connect(function()
    TweenService:Create(UnloadBtn, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(255, 95, 95)}):Play()
end)
UnloadBtn.MouseLeave:Connect(function()
    TweenService:Create(UnloadBtn, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(160, 160, 168)}):Play()
end)

UnloadBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)
