--[[
    AFK - Roblox UI Script (Light Blue & White Theme)
    Tabs: نسخ (Copy) | تحكم (Control)
    (Redesigned by Manus)
]]

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

----------------------------------------------------------------
-- 🚀 شاشة التحميل (Splash Screen)
----------------------------------------------------------------
local function createLoadingScreen()
    local splash = Instance.new("ScreenGui")
    splash.Name = "AFKSplash"
    splash.IgnoreGuiInset = true
    splash.DisplayOrder = 9999999
    pcall(function() splash.Parent = CoreGui end)
    if not splash.Parent then splash.Parent = PlayerGui end

    local main = Instance.new("Frame", splash)
    main.Size = UDim2.new(1, 0, 1, 0)
    main.BackgroundColor3 = Color3.fromRGB(240, 248, 255) -- أبيض فاتح جداً
    main.BorderSizePixel = 0

    local card = Instance.new("Frame", main)
    card.Size = UDim2.new(0, 300, 0, 150)
    card.Position = UDim2.new(0.5, -150, 0.5, -75)
    card.BackgroundColor3 = Color3.fromRGB(255, 255, 255) -- أبيض
    card.BorderSizePixel = 0
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 12)
    
    local stroke = Instance.new("UIStroke", card)
    stroke.Color = Color3.fromRGB(173, 216, 230) -- أزرق فاتح
    stroke.Thickness = 2

    local title = Instance.new("TextLabel", card)
    title.Size = UDim2.new(1, 0, 0, 40)
    title.Position = UDim2.new(0, 0, 0, 10)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBold
    title.Text = "AFK - LOADING"
    title.TextColor3 = Color3.fromRGB(0, 0, 0) -- أسود للنص
    title.TextSize = 18

    local barBg = Instance.new("Frame", card)
    barBg.Size = UDim2.new(0.8, 0, 0, 6)
    barBg.Position = UDim2.new(0.1, 0, 0.5, 0)
    barBg.BackgroundColor3 = Color3.fromRGB(220, 230, 240) -- رمادي فاتح جداً
    barBg.BorderSizePixel = 0
    Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

    local barActive = Instance.new("Frame", barBg)
    barActive.Size = UDim2.new(0, 0, 1, 0)
    barActive.BackgroundColor3 = Color3.fromRGB(173, 216, 230) -- أزرق فاتح
    barActive.BorderSizePixel = 0
    Instance.new("UICorner", barActive).CornerRadius = UDim.new(1, 1)

    local mentionLabel = Instance.new("TextLabel", card)
    mentionLabel.Size = UDim2.new(1, 0, 0, 20)
    mentionLabel.Position = UDim2.new(0, 0, 0.7, 0)
    mentionLabel.BackgroundTransparency = 1
    mentionLabel.Font = Enum.Font.GothamBold
    mentionLabel.Text = ""
    mentionLabel.TextColor3 = Color3.fromRGB(100, 100, 100) -- رمادي غامق للنص
    mentionLabel.TextSize = 12

    local statusLabel = Instance.new("TextLabel", card)
    statusLabel.Size = UDim2.new(1, 0, 0, 20)
    statusLabel.Position = UDim2.new(0, 0, 0.8, 0)
    statusLabel.BackgroundTransparency = 1
    statusLabel.Font = Enum.Font.GothamSemibold
    statusLabel.Text = "جاري التحميل..."
    statusLabel.TextColor3 = Color3.fromRGB(150, 150, 150) -- رمادي للنص
    statusLabel.TextSize = 13

    task.spawn(function()
        TweenService:Create(barActive, TweenInfo.new(2, Enum.EasingStyle.Linear), {Size = UDim2.new(1, 0, 1, 0)}):Play()
        task.wait(2.2)

        barActive.BackgroundColor3 = Color3.fromRGB(60, 179, 113) -- أخضر فاتح للنجاح
        mentionLabel.Text = "@" .. LocalPlayer.Name
        statusLabel.Text = "تم التحميل بنجاح!"
        statusLabel.TextColor3 = Color3.fromRGB(60, 179, 113) -- أخضر فاتح للنجاح
        task.wait(1.5)
        splash:Destroy()
        print("AFK: Loaded successfully!")
    end)
end

createLoadingScreen()

-- helper: choose best parent for executor GUIs
local function getGuiParent()
    local ok, hidden = pcall(function() return gethui() end)
    if ok and hidden then return hidden end
    local ok2, cg = pcall(function() return CoreGui end)
    if ok2 and cg then return cg end
    return PlayerGui
end
local guiParent = getGuiParent()

-- cleanup old
pcall(function()
    for _, n in ipairs({"AFKHub","AFKMini","AFKSplash","SHHub","SHMini","SHSplash","MonsterHub","MonsterMini","SwordHub","SwordMini","SH_TeamCard"}) do
        local old = guiParent:FindFirstChild(n)
        if old then old:Destroy() end
        local old2 = PlayerGui:FindFirstChild(n)
        if old2 then old2:Destroy() end
    end
end)

----------------------------------------------------------------
-- Main GUI
----------------------------------------------------------------
local gui = Instance.new("ScreenGui")
gui.Name = "AFKHub"; gui.ResetOnSpawn = false; gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; gui.DisplayOrder = 9000
pcall(function() gui.Parent = guiParent end)
if not gui.Parent then gui.Parent = PlayerGui end

local main = Instance.new("Frame", gui)
main.Name = "Main"; main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.new(0.5, 0, 0.5, 0); main.Size = UDim2.new(0, 520, 0, 360)
main.BackgroundColor3 = Color3.fromRGB(255, 255, 255); -- أبيض
main.BackgroundTransparency = 0.15
main.BorderSizePixel = 0
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)
local mStroke = Instance.new("UIStroke", main)
mStroke.Color = Color3.fromRGB(173, 216, 230); -- أزرق فاتح
mStroke.Thickness = 1.4; mStroke.Transparency = 0.25
local mGradient = Instance.new("UIGradient", main)
mGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(240, 248, 255)), -- أبيض فاتح جداً
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)), -- أبيض
}
mGradient.Rotation = 135

-- دالة لجعل الإطارات قابلة للسحب (Draggable)
local function makeDraggable(frame, handle)
    handle = handle or frame
    local dragging, dragInput, dragStart, startPos
    
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
            
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    
    handle.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

makeDraggable(main, main)

local title = Instance.new("TextLabel", main)
title.BackgroundTransparency = 1
title.Size = UDim2.new(1, -90, 0, 44); title.Position = UDim2.new(0, 16, 0, 0)
title.Font = Enum.Font.GothamBlack; title.Text = "AFK | ON TOP"
title.TextSize = 20; title.TextColor3 = Color3.fromRGB(70, 130, 180) -- أزرق متوسط
title.TextXAlignment = Enum.TextXAlignment.Left

----------------------------------------------------------------
-- زر الدائرة الصغيرة (Mini Button)
----------------------------------------------------------------
local miniBtn = Instance.new("TextButton", gui)
miniBtn.Name = "AFKMini"
miniBtn.Size = UDim2.new(0, 50, 0, 50)
miniBtn.Position = UDim2.new(0.1, 0, 0.1, 0)
miniBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
miniBtn.BorderSizePixel = 0
miniBtn.Visible = false
miniBtn.Text = "AFK"
miniBtn.Font = Enum.Font.GothamBold
miniBtn.TextColor3 = Color3.fromRGB(70, 130, 180)
miniBtn.TextSize = 14
Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(1, 0)
local miniStroke = Instance.new("UIStroke", miniBtn)
miniStroke.Color = Color3.fromRGB(173, 216, 230)
miniStroke.Thickness = 2

makeDraggable(miniBtn)

----------------------------------------------------------------
-- أزرار التحكم العلوية (X و -)
----------------------------------------------------------------
local closeBtn = Instance.new("TextButton", main)
closeBtn.AnchorPoint = Vector2.new(1, 0)
closeBtn.Position = UDim2.new(1, -8, 0, 8)
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.BackgroundColor3 = Color3.fromRGB(173, 216, 230)
closeBtn.BackgroundTransparency = 0.3; closeBtn.BorderSizePixel = 0
closeBtn.Text = "X"; closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 16
closeBtn.AutoButtonColor = false
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)

local hideBtn = Instance.new("TextButton", main)
hideBtn.AnchorPoint = Vector2.new(1, 0)
hideBtn.Position = UDim2.new(1, -40, 0, 8)
hideBtn.Size = UDim2.new(0, 28, 0, 28)
hideBtn.BackgroundColor3 = Color3.fromRGB(173, 216, 230)
hideBtn.BackgroundTransparency = 0.3; hideBtn.BorderSizePixel = 0
hideBtn.Text = "-"; hideBtn.Font = Enum.Font.GothamBold
hideBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
hideBtn.TextSize = 16
hideBtn.AutoButtonColor = false
Instance.new("UICorner", hideBtn).CornerRadius = UDim.new(0, 8)

-- منطق التصغير (تحويل لدائرة)
hideBtn.MouseButton1Click:Connect(function()
    main.Visible = false
    miniBtn.Visible = true
end)

-- منطق العودة من التصغير
miniBtn.MouseButton1Click:Connect(function()
    miniBtn.Visible = false
    main.Visible = true
end)

-- منطق الإغلاق الكامل
closeBtn.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

----------------------------------------------------------------
-- بقية السكربت (Tabs & Logic)
----------------------------------------------------------------
local tabFrame = Instance.new("Frame", main)
tabFrame.Size = UDim2.new(0, 120, 1, -44); tabFrame.Position = UDim2.new(0, 0, 0, 44)
tabFrame.BackgroundColor3 = Color3.fromRGB(240, 248, 255)
tabFrame.BorderSizePixel = 0
local tabLayout = Instance.new("UIListLayout", tabFrame)
tabLayout.Padding = UDim.new(0, 6); tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
local tabPad = Instance.new("UIPadding", tabFrame)
tabPad.PaddingTop = UDim.new(0, 10)

local pagesFrame = Instance.new("Frame", main)
pagesFrame.Size = UDim2.new(1, -120, 1, -44); pagesFrame.Position = UDim2.new(0, 120, 0, 44)
pagesFrame.BackgroundTransparency = 1; pagesFrame.BorderSizePixel = 0

local tabButtons = {}
local function makeTab(name)
    local page = Instance.new("Frame", pagesFrame)
    page.Name = name; page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1; page.BorderSizePixel = 0
    page.Visible = false

    local btn = Instance.new("TextButton", tabFrame)
    btn.Size = UDim2.new(1, -20, 0, 36); btn.BackgroundColor3 = Color3.fromRGB(220, 230, 240)
    btn.BackgroundTransparency = 0.4; btn.BorderSizePixel = 0
    btn.AutoButtonColor = false
    btn.Font = Enum.Font.GothamBold; btn.Text = name
    btn.TextSize = 14; btn.TextColor3 = Color3.fromRGB(100, 100, 100)
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    local s = Instance.new("UIStroke", btn)
    s.Color = Color3.fromRGB(173, 216, 230)
    s.Transparency = 0.5

    tabButtons[name] = btn

    btn.MouseButton1Click:Connect(function()
        for _, p in pairs(pagesFrame:GetChildren()) do
            if p:IsA("Frame") then p.Visible = false end
        end
        page.Visible = true

        for n, b in pairs(tabButtons) do
            if n == name then
                TweenService:Create(b, TweenInfo.new(0.15), {BackgroundTransparency = 0.1, TextColor3 = Color3.fromRGB(70, 130, 180)}):Play()
            else
                TweenService:Create(b, TweenInfo.new(0.15), {BackgroundTransparency = 0.4, TextColor3 = Color3.fromRGB(150, 150, 150)}):Play()
            end
        end
    end)
    return page, btn
end

local copyPage    = makeTab("نسخ")
local controlPage = makeTab("تحكم")

----------------------------------------------------------------
-- Page: نسخ (Copy)
----------------------------------------------------------------
local selectedName = nil
local nameMode = "full"

local function getEffectiveName()
    if not selectedName then return nil end
    if nameMode == "three" then return selectedName:sub(1, 3) end
    return selectedName
end

local playersBar = Instance.new("ScrollingFrame", copyPage)
playersBar.Position = UDim2.new(0, 10, 0, 10); playersBar.Size = UDim2.new(1, -20, 0, 46)
playersBar.BackgroundColor3 = Color3.fromRGB(240, 248, 255)
playersBar.BackgroundTransparency = 0.5
playersBar.BorderSizePixel = 0; playersBar.ScrollBarThickness = 3
playersBar.ScrollingDirection = Enum.ScrollingDirection.X
playersBar.AutomaticCanvasSize = Enum.AutomaticSize.X
playersBar.CanvasSize = UDim2.new(0, 0, 0, 0)
playersBar.ScrollBarImageColor3 = Color3.fromRGB(135, 206, 250)
Instance.new("UICorner", playersBar).CornerRadius = UDim.new(0, 8)
local pbLayout = Instance.new("UIListLayout", playersBar)
pbLayout.FillDirection = Enum.FillDirection.Horizontal; pbLayout.Padding = UDim.new(0, 6)
pbLayout.SortOrder = Enum.SortOrder.LayoutOrder; pbLayout.VerticalAlignment = Enum.VerticalAlignment.Center
local pbPad = Instance.new("UIPadding", playersBar)
pbPad.PaddingLeft = UDim.new(0, 8); pbPad.PaddingRight = UDim.new(0, 8)

local selectedLabel = Instance.new("TextLabel", copyPage)
selectedLabel.BackgroundTransparency = 1
selectedLabel.Position = UDim2.new(0, 10, 0, 60); selectedLabel.Size = UDim2.new(1, -20, 0, 20)
selectedLabel.Font = Enum.Font.GothamSemibold; selectedLabel.TextSize = 13
selectedLabel.TextColor3 = Color3.fromRGB(50, 50, 50)
selectedLabel.TextXAlignment = Enum.TextXAlignment.Left
selectedLabel.Text = "اختر لاعب من القائمة"

local playerChips = {}
local function refreshPlayers()
    for _, c in ipairs(playersBar:GetChildren()) do
        if c:IsA("TextButton") then c:Destroy() end
    end
    playerChips = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            local chip = Instance.new("TextButton", playersBar)
            chip.Size = UDim2.new(0, 0, 1, -8); chip.AutomaticSize = Enum.AutomaticSize.X
            chip.BackgroundColor3 = Color3.fromRGB(220, 230, 240)
            chip.BackgroundTransparency = 0.2
            chip.BorderSizePixel = 0; chip.AutoButtonColor = false
            chip.Font = Enum.Font.GothamBold; chip.Text = "  " .. p.Name .. "  "
            chip.TextSize = 13; chip.TextColor3 = Color3.fromRGB(80, 80, 80)
            Instance.new("UICorner", chip).CornerRadius = UDim.new(0, 8)
            local cs = Instance.new("UIStroke", chip); cs.Color = Color3.fromRGB(173, 216, 230); cs.Transparency = 0.5
            chip.MouseButton1Click:Connect(function()
                selectedName = p.Name
                selectedLabel.Text = "تم اختيار: " .. p.Name
                for _, ch in pairs(playerChips) do
                    TweenService:Create(ch, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(220, 230, 240)}):Play()
                end
                TweenService:Create(chip, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(135, 206, 250)}):Play()
            end)
            playerChips[p.Name] = chip
        end
    end
end
refreshPlayers()
Players.PlayerAdded:Connect(refreshPlayers)
Players.PlayerRemoving:Connect(refreshPlayers)

-- حقل علامة الأدمن
local prefixRow = Instance.new("Frame", copyPage)
prefixRow.BackgroundTransparency = 1
prefixRow.Position = UDim2.new(0, 10, 0, 84); prefixRow.Size = UDim2.new(1, -20, 0, 36)

local prefixBox = Instance.new("TextBox", prefixRow)
prefixBox.Size = UDim2.new(0, 48, 1, 0); prefixBox.Position = UDim2.new(0, 0, 0, 0)
prefixBox.BackgroundColor3 = Color3.fromRGB(240, 248, 255)
prefixBox.BorderSizePixel = 0; prefixBox.Text = ";"
prefixBox.TextColor3 = Color3.fromRGB(0, 0, 0)
prefixBox.Font = Enum.Font.GothamBold; prefixBox.TextSize = 18
Instance.new("UICorner", prefixBox).CornerRadius = UDim.new(0, 8)
local pbStroke = Instance.new("UIStroke", prefixBox)
pbStroke.Color = Color3.fromRGB(173, 216, 230); pbStroke.Thickness = 1.5

local prefixLabel = Instance.new("TextLabel", prefixRow)
prefixLabel.BackgroundTransparency = 1
prefixLabel.Position = UDim2.new(0, 56, 0, 0); prefixLabel.Size = UDim2.new(1, -56, 1, 0)
prefixLabel.Font = Enum.Font.GothamSemibold; prefixLabel.TextSize = 13
prefixLabel.TextColor3 = Color3.fromRGB(50, 50, 50)
prefixLabel.TextXAlignment = Enum.TextXAlignment.Left
prefixLabel.Text = "علامة الادمن (Prefix)"

----------------------------------------------------------------
-- أزرار السبام (Spam Buttons)
----------------------------------------------------------------
local spamScroll = Instance.new("ScrollingFrame", copyPage)
spamScroll.Position = UDim2.new(0, 0, 0, 130)
spamScroll.Size = UDim2.new(1, 0, 1, -140)
spamScroll.BackgroundTransparency = 1
spamScroll.BorderSizePixel = 0
spamScroll.ScrollBarThickness = 4
spamScroll.ScrollBarImageColor3 = Color3.fromRGB(135, 206, 250)
spamScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
local spamList = Instance.new("UIListLayout", spamScroll)
spamList.Padding = UDim.new(0, 6)
local spamPad = Instance.new("UIPadding", spamScroll)
spamPad.PaddingLeft = UDim.new(0, 10); spamPad.PaddingRight = UDim.new(0, 10)

local function makeSpamRow(text, callback)
    local row = Instance.new("Frame", spamScroll)
    row.Size = UDim2.new(1, 0, 0, 40)
    row.BackgroundTransparency = 1
    
    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(0.4, 0, 1, 0)
    lbl.BackgroundColor3 = Color3.fromRGB(240, 248, 255)
    lbl.Text = text
    lbl.Font = Enum.Font.GothamBold
    lbl.TextColor3 = Color3.fromRGB(50, 50, 50)
    Instance.new("UICorner", lbl).CornerRadius = UDim.new(0, 8)
    
    local startBtn = Instance.new("TextButton", row)
    startBtn.Size = UDim2.new(0.28, 0, 1, 0)
    startBtn.Position = UDim2.new(0.42, 0, 0, 0)
    startBtn.BackgroundColor3 = Color3.fromRGB(135, 206, 250)
    startBtn.Text = "تشغيل"
    startBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    startBtn.Font = Enum.Font.GothamBold
    Instance.new("UICorner", startBtn).CornerRadius = UDim.new(0, 8)
    
    local stopBtn = Instance.new("TextButton", row)
    stopBtn.Size = UDim2.new(0.28, 0, 1, 0)
    stopBtn.Position = UDim2.new(0.72, 0, 0, 0)
    stopBtn.BackgroundColor3 = Color3.fromRGB(220, 230, 240)
    stopBtn.Text = "ايقاف"
    stopBtn.TextColor3 = Color3.fromRGB(80, 80, 80)
    stopBtn.Font = Enum.Font.GothamBold
    Instance.new("UICorner", stopBtn).CornerRadius = UDim.new(0, 8)
    
    startBtn.MouseButton1Click:Connect(function()
        if not selectedName then return end
        startBtn.Text = "شغال ✓"
        startBtn.BackgroundColor3 = Color3.fromRGB(100, 149, 237)
        callback(true)
    end)
    
    stopBtn.MouseButton1Click:Connect(function()
        startBtn.Text = "تشغيل"
        startBtn.BackgroundColor3 = Color3.fromRGB(135, 206, 250)
        callback(false)
    end)
end

-- إعداد الأوامر
local function sendCmd(msg)
    pcall(function() ReplicatedStorage.RemoteEvents.DataService:FireServer(msg) end)
    local sig = ReplicatedStorage:FindFirstChild("HDAdminHDClient"):FindFirstChild("Signals")
    if sig and sig:FindFirstChild("RequestCommandModification") then
        sig.RequestCommandModification:InvokeServer(msg)
    end
end

local spamRunning = {}
local function handleSpam(id, msgFunc, active)
    if active then
        spamRunning[id] = true
        task.spawn(function()
            while spamRunning[id] do
                local name = getEffectiveName()
                if name then sendCmd(msgFunc(name, prefixBox.Text)) end
                task.wait(0.1)
            end
        end)
    else
        spamRunning[id] = false
    end
end

makeSpamRow("سبام عادي", function(a) handleSpam("normal", function(n, p) return p.."logs "..n end, a) end)
makeSpamRow("سبام قوي", function(a) handleSpam("power", function(n, p) return p.."kill "..n.." "..p.."re "..n end, a) end)
makeSpamRow("سبام مشرف", function(a) handleSpam("mod", function(n, p) return p.."tp "..n.." me "..p.."freeze "..n end, a) end)

----------------------------------------------------------------
-- Page: تحكم (Control)
----------------------------------------------------------------
local ctrlScroll = Instance.new("ScrollingFrame", controlPage)
ctrlScroll.Size = UDim2.new(1, 0, 1, 0)
ctrlScroll.BackgroundTransparency = 1
ctrlScroll.BorderSizePixel = 0
ctrlScroll.ScrollBarThickness = 4
ctrlScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
local ctrlList = Instance.new("UIListLayout", ctrlScroll)
ctrlList.Padding = UDim.new(0, 10)
local ctrlPad = Instance.new("UIPadding", ctrlScroll)
ctrlPad.PaddingTop = UDim.new(0, 10); ctrlPad.PaddingLeft = UDim.new(0, 10); ctrlPad.PaddingRight = UDim.new(0, 10)

local function makeBigBtn(text, callback)
    local b = Instance.new("TextButton", ctrlScroll)
    b.Size = UDim2.new(1, 0, 0, 46)
    b.BackgroundColor3 = Color3.fromRGB(135, 206, 250)
    b.Text = text
    b.Font = Enum.Font.GothamBlack
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.TextSize = 16
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
    b.MouseButton1Click:Connect(callback)
end

makeBigBtn("رقصات", function() loadstring(game:HttpGet("https://raw.githubusercontent.com/7yd7/Hub/refs/heads/Branch/GUIS/Emotes.lua"))() end)
makeBigBtn("تحكم الراديو", function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Shhd-code/Raduooo/refs/heads/main/README.md"))() end)
makeBigBtn("نسخ الكل (All)", function() sendCmd(";all "..LocalPlayer.Name) end)

-- تفعيل التبويب الأول
task.delay(0.5, function()
    if tabButtons["نسخ"] then tabButtons["نسخ"].MouseButton1Click:Fire() end
end)
