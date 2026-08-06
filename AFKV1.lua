--[[
    AFK - Roblox UI Script (Light Blue & White Theme)
    Tabs: نسخ (Copy) | تحكم (Control) | إعدادات (Settings)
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
    main.BackgroundColor3 = Color3.fromRGB(240, 248, 255)
    main.BorderSizePixel = 0

    local card = Instance.new("Frame", main)
    card.Size = UDim2.new(0, 300, 0, 150)
    card.Position = UDim2.new(0.5, -150, 0.5, -75)
    card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    card.BorderSizePixel = 0
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 12)
    
    local stroke = Instance.new("UIStroke", card)
    stroke.Color = Color3.fromRGB(173, 216, 230)
    stroke.Thickness = 2

    local title = Instance.new("TextLabel", card)
    title.Size = UDim2.new(1, 0, 0, 40)
    title.Position = UDim2.new(0, 0, 0, 10)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBold
    title.Text = "AFK - LOADING"
    title.TextColor3 = Color3.fromRGB(0, 0, 0)
    title.TextSize = 18

    local barBg = Instance.new("Frame", card)
    barBg.Size = UDim2.new(0.8, 0, 0, 6)
    barBg.Position = UDim2.new(0.1, 0, 0.5, 0)
    barBg.BackgroundColor3 = Color3.fromRGB(220, 230, 240)
    barBg.BorderSizePixel = 0
    Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

    local barActive = Instance.new("Frame", barBg)
    barActive.Size = UDim2.new(0, 0, 1, 0)
    barActive.BackgroundColor3 = Color3.fromRGB(173, 216, 230)
    barActive.BorderSizePixel = 0
    Instance.new("UICorner", barActive).CornerRadius = UDim.new(1, 1)

    local mentionLabel = Instance.new("TextLabel", card)
    mentionLabel.Size = UDim2.new(1, 0, 0, 20)
    mentionLabel.Position = UDim2.new(0, 0, 0.7, 0)
    mentionLabel.BackgroundTransparency = 1
    mentionLabel.Font = Enum.Font.GothamBold
    mentionLabel.Text = ""
    mentionLabel.TextColor3 = Color3.fromRGB(100, 100, 100)
    mentionLabel.TextSize = 12

    local statusLabel = Instance.new("TextLabel", card)
    statusLabel.Size = UDim2.new(1, 0, 0, 20)
    statusLabel.Position = UDim2.new(0, 0, 0.8, 0)
    statusLabel.BackgroundTransparency = 1
    statusLabel.Font = Enum.Font.GothamSemibold
    statusLabel.Text = "جاري التحميل..."
    statusLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
    statusLabel.TextSize = 13

    task.spawn(function()
        TweenService:Create(barActive, TweenInfo.new(2, Enum.EasingStyle.Linear), {Size = UDim2.new(1, 0, 1, 0)}):Play()
        task.wait(2.2)
        barActive.BackgroundColor3 = Color3.fromRGB(60, 179, 113)
        mentionLabel.Text = "@" .. LocalPlayer.Name
        statusLabel.Text = "تم التحميل بنجاح!"
        statusLabel.TextColor3 = Color3.fromRGB(60, 179, 113)
        task.wait(1.5)
        splash:Destroy()
    end)
end

createLoadingScreen()

local function getGuiParent()
    local ok, hidden = pcall(function() return gethui() end)
    if ok and hidden then return hidden end
    local ok2, cg = pcall(function() return CoreGui end)
    if ok2 and cg then return cg end
    return PlayerGui
end
local guiParent = getGuiParent()

pcall(function()
    for _, n in ipairs({"AFKHub","AFKMini","AFKSplash"}) do
        local old = guiParent:FindFirstChild(n)
        if old then old:Destroy() end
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
main.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
main.BackgroundTransparency = 0.15
main.BorderSizePixel = 0
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)
local mStroke = Instance.new("UIStroke", main)
mStroke.Color = Color3.fromRGB(173, 216, 230); mStroke.Thickness = 1.4; mStroke.Transparency = 0.25

local function makeDraggable(frame, handle)
    handle = handle or frame
    local dragging, dragInput, dragStart, startPos
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = input.Position; startPos = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    handle.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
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
title.TextSize = 20; title.TextColor3 = Color3.fromRGB(70, 130, 180)
title.TextXAlignment = Enum.TextXAlignment.Left

local miniBtn = Instance.new("TextButton", gui)
miniBtn.Name = "AFKMini"; miniBtn.Size = UDim2.new(0, 50, 0, 50); miniBtn.Position = UDim2.new(0, 10, 0.5, -25)
miniBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255); miniBtn.Visible = false; miniBtn.Text = "AFK"
miniBtn.Font = Enum.Font.GothamBold; miniBtn.TextColor3 = Color3.fromRGB(70, 130, 180); miniBtn.TextSize = 14
Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(1, 0)
makeDraggable(miniBtn)

local closeBtn = Instance.new("TextButton", main)
closeBtn.AnchorPoint = Vector2.new(1, 0); closeBtn.Position = UDim2.new(1, -8, 0, 8); closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.BackgroundColor3 = Color3.fromRGB(173, 216, 230); closeBtn.Text = "X"; closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)

local hideBtn = Instance.new("TextButton", main)
hideBtn.AnchorPoint = Vector2.new(1, 0); hideBtn.Position = UDim2.new(1, -40, 0, 8); hideBtn.Size = UDim2.new(0, 28, 0, 28)
hideBtn.BackgroundColor3 = Color3.fromRGB(173, 216, 230); hideBtn.Text = "-"; hideBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", hideBtn).CornerRadius = UDim.new(0, 8)

hideBtn.MouseButton1Click:Connect(function() main.Visible = false; miniBtn.Visible = true end)
miniBtn.MouseButton1Click:Connect(function() miniBtn.Visible = false; main.Visible = true end)
closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

local tabFrame = Instance.new("Frame", main)
tabFrame.Size = UDim2.new(0, 120, 1, -44); tabFrame.Position = UDim2.new(0, 0, 0, 44)
tabFrame.BackgroundColor3 = Color3.fromRGB(240, 248, 255); tabFrame.BorderSizePixel = 0
local tabLayout = Instance.new("UIListLayout", tabFrame)
tabLayout.Padding = UDim.new(0, 6); tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
local tabPad = Instance.new("UIPadding", tabFrame); tabPad.PaddingTop = UDim.new(0, 10)

local pagesFrame = Instance.new("Frame", main)
pagesFrame.Size = UDim2.new(1, -120, 1, -44); pagesFrame.Position = UDim2.new(0, 120, 0, 44)
pagesFrame.BackgroundTransparency = 1; pagesFrame.BorderSizePixel = 0

local tabButtons = {}
local function makeTab(name)
    local page = Instance.new("Frame", pagesFrame)
    page.Name = name; page.Size = UDim2.new(1, 0, 1, 0); page.BackgroundTransparency = 1; page.Visible = false
    local btn = Instance.new("TextButton", tabFrame)
    btn.Size = UDim2.new(1, -20, 0, 36); btn.BackgroundColor3 = Color3.fromRGB(220, 230, 240)
    btn.Font = Enum.Font.GothamBold; btn.Text = name; btn.TextSize = 14; btn.TextColor3 = Color3.fromRGB(100, 100, 100)
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    tabButtons[name] = btn
    btn.MouseButton1Click:Connect(function()
        for _, p in pairs(pagesFrame:GetChildren()) do if p:IsA("Frame") then p.Visible = false end end
        page.Visible = true
        for n, b in pairs(tabButtons) do
            if n == name then TweenService:Create(b, TweenInfo.new(0.15), {BackgroundTransparency = 0.1, TextColor3 = Color3.fromRGB(70, 130, 180)}):Play()
            else TweenService:Create(b, TweenInfo.new(0.15), {BackgroundTransparency = 0.4, TextColor3 = Color3.fromRGB(150, 150, 150)}):Play() end
        end
    end)
    return page
end

local copyPage = makeTab("نسخ")
local controlPage = makeTab("تحكم")
local settingsPage = makeTab("إعدادات")

----------------------------------------------------------------
-- Logic & State
----------------------------------------------------------------
local selectedName = nil
local currentCommands = {"explode", "res", "ice", "jc", "loopwarp", "blur", "loopkill"}
local prefix = ";"

local function sendCmd(msg)
    pcall(function() ReplicatedStorage.RemoteEvents.DataService:FireServer(msg) end)
    local sig = ReplicatedStorage:FindFirstChild("HDAdminHDClient"):FindFirstChild("Signals")
    if sig and sig:FindFirstChild("RequestCommandModification") then sig.RequestCommandModification:InvokeServer(msg) end
end

----------------------------------------------------------------
-- Page: نسخ (Copy)
----------------------------------------------------------------
local playersBar = Instance.new("ScrollingFrame", copyPage)
playersBar.Position = UDim2.new(0, 10, 0, 10); playersBar.Size = UDim2.new(1, -20, 0, 46)
playersBar.BackgroundColor3 = Color3.fromRGB(240, 248, 255); playersBar.BackgroundTransparency = 0.5
playersBar.BorderSizePixel = 0; playersBar.ScrollBarThickness = 3; playersBar.ScrollingDirection = Enum.ScrollingDirection.X
playersBar.AutomaticCanvasSize = Enum.AutomaticSize.X; Instance.new("UICorner", playersBar).CornerRadius = UDim.new(0, 8)
local pbLayout = Instance.new("UIListLayout", playersBar); pbLayout.FillDirection = Enum.FillDirection.Horizontal; pbLayout.Padding = UDim.new(0, 6); pbLayout.VerticalAlignment = Enum.VerticalAlignment.Center
local pbPad = Instance.new("UIPadding", playersBar); pbPad.PaddingLeft = UDim.new(0, 8); pbPad.PaddingRight = UDim.new(0, 8)

local selectedLabel = Instance.new("TextLabel", copyPage)
selectedLabel.BackgroundTransparency = 1; selectedLabel.Position = UDim2.new(0, 10, 0, 60); selectedLabel.Size = UDim2.new(1, -20, 0, 20)
selectedLabel.Font = Enum.Font.GothamSemibold; selectedLabel.TextSize = 13; selectedLabel.TextColor3 = Color3.fromRGB(50, 50, 50); selectedLabel.Text = "اختر لاعب من القائمة"

local resultBox = Instance.new("TextBox", copyPage)
resultBox.Size = UDim2.new(1, -20, 0, 50); resultBox.Position = UDim2.new(0, 10, 0, 85)
resultBox.BackgroundColor3 = Color3.fromRGB(240, 248, 255); resultBox.Text = "—"; resultBox.TextWrapped = true; resultBox.TextEditable = false
resultBox.Font = Enum.Font.Code; resultBox.TextSize = 10; Instance.new("UICorner", resultBox).CornerRadius = UDim.new(0, 8)

local function updateResult()
    if selectedName and #currentCommands > 0 then
        local str = ""
        for i, cmd in ipairs(currentCommands) do str = str .. (i == 1 and "" or " ") .. prefix .. cmd .. " " .. selectedName end
        resultBox.Text = str
    else resultBox.Text = "—" end
end

local playerChips = {}
local function refreshPlayers()
    for _, c in ipairs(playersBar:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
    playerChips = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            local chip = Instance.new("TextButton", playersBar)
            chip.Size = UDim2.new(0, 80, 1, -8); chip.BackgroundColor3 = Color3.fromRGB(220, 230, 240)
            chip.Font = Enum.Font.GothamBold; chip.Text = p.Name; chip.TextSize = 10; Instance.new("UICorner", chip).CornerRadius = UDim.new(0, 8)
            chip.MouseButton1Click:Connect(function()
                selectedName = p.Name; selectedLabel.Text = "تم اختيار: " .. p.Name
                for _, ch in pairs(playerChips) do TweenService:Create(ch, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(220, 230, 240)}):Play() end
                TweenService:Create(chip, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(135, 206, 250)}):Play()
                updateResult()
            end)
            playerChips[p.Name] = chip
        end
    end
end
refreshPlayers(); Players.PlayerAdded:Connect(refreshPlayers); Players.PlayerRemoving:Connect(refreshPlayers)

local copyBtn = Instance.new("TextButton", copyPage)
copyBtn.Size = UDim2.new(1, -20, 0, 34); copyBtn.Position = UDim2.new(0, 10, 0, 140)
copyBtn.BackgroundColor3 = Color3.fromRGB(135, 206, 250); copyBtn.Text = "نسخ الأوامر 📋"; copyBtn.Font = Enum.Font.GothamBold; copyBtn.TextColor3 = Color3.fromRGB(255, 255, 255); copyBtn.TextSize = 12
Instance.new("UICorner", copyBtn).CornerRadius = UDim.new(0, 8)
copyBtn.MouseButton1Click:Connect(function()
    if resultBox.Text ~= "—" then setclipboard(resultBox.Text); copyBtn.Text = "تم النسخ! ✓"; task.delay(1.5, function() copyBtn.Text = "نسخ الأوامر 📋" end) end
end)

-- أزرار السبام
local spamFrame = Instance.new("Frame", copyPage)
spamFrame.Size = UDim2.new(1, -20, 0, 120); spamFrame.Position = UDim2.new(0, 10, 0, 185); spamFrame.BackgroundTransparency = 1
local spamLayout = Instance.new("UIListLayout", spamFrame); spamLayout.Padding = UDim.new(0, 6)

local spamRunning = {}
local function makeSpamRow(text, msgFunc)
    local row = Instance.new("Frame", spamFrame); row.Size = UDim2.new(1, 0, 0, 34); row.BackgroundTransparency = 1
    local lbl = Instance.new("TextLabel", row); lbl.Size = UDim2.new(0.4, 0, 1, 0); lbl.BackgroundColor3 = Color3.fromRGB(240, 248, 255); lbl.Text = text; lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 11; Instance.new("UICorner", lbl).CornerRadius = UDim.new(0, 8)
    local startBtn = Instance.new("TextButton", row); startBtn.Size = UDim2.new(0.28, 0, 1, 0); startBtn.Position = UDim2.new(0.42, 0, 0, 0); startBtn.BackgroundColor3 = Color3.fromRGB(135, 206, 250); startBtn.Text = "تشغيل"; startBtn.Font = Enum.Font.GothamBold; startBtn.TextSize = 11; Instance.new("UICorner", startBtn).CornerRadius = UDim.new(0, 8)
    local stopBtn = Instance.new("TextButton", row); stopBtn.Size = UDim2.new(0.28, 0, 1, 0); stopBtn.Position = UDim2.new(0.72, 0, 0, 0); stopBtn.BackgroundColor3 = Color3.fromRGB(220, 230, 240); stopBtn.Text = "ايقاف"; stopBtn.Font = Enum.Font.GothamBold; stopBtn.TextSize = 11; Instance.new("UICorner", stopBtn).CornerRadius = UDim.new(0, 8)

    startBtn.MouseButton1Click:Connect(function()
        if not selectedName then return end
        spamRunning[text] = true; startBtn.Text = "شغال ✓"; startBtn.BackgroundColor3 = Color3.fromRGB(100, 149, 237)
        task.spawn(function()
            while spamRunning[text] do
                if selectedName then sendCmd(msgFunc(selectedName, prefix)) end
                task.wait(0.1)
            end
        end)
    end)
    stopBtn.MouseButton1Click:Connect(function() spamRunning[text] = false; startBtn.Text = "تشغيل"; startBtn.BackgroundColor3 = Color3.fromRGB(135, 206, 250) end)
end

makeSpamRow("سبام عادي", function(n, p) return p.."logs "..n end)
makeSpamRow("سبام قوي", function(n, p) return p.."kill "..n.." "..p.."re "..n end)
makeSpamRow("سبام مشرف", function(n, p) return p.."tp "..n.." me "..p.."freeze "..n end)

----------------------------------------------------------------
-- Page: إعدادات (Settings)
----------------------------------------------------------------
local prefixRow = Instance.new("Frame", settingsPage)
prefixRow.Size = UDim2.new(1, -20, 0, 30); prefixRow.Position = UDim2.new(0, 10, 0, 10); prefixRow.BackgroundTransparency = 1
local prefixInput = Instance.new("TextBox", prefixRow); prefixInput.Size = UDim2.new(0.4, 0, 1, 0); prefixInput.BackgroundColor3 = Color3.fromRGB(240, 248, 255); prefixInput.Text = ";"; prefixInput.Font = Enum.Font.GothamBold; Instance.new("UICorner", prefixInput).CornerRadius = UDim.new(0, 8)
prefixInput.FocusLost:Connect(function() prefix = prefixInput.Text; updateResult() end)

local addRow = Instance.new("Frame", settingsPage)
addRow.Size = UDim2.new(1, -20, 0, 30); addRow.Position = UDim2.new(0, 10, 0, 50); addRow.BackgroundTransparency = 1
local addInput = Instance.new("TextBox", addRow); addInput.Size = UDim2.new(0.75, 0, 1, 0); addInput.BackgroundColor3 = Color3.fromRGB(240, 248, 255); addInput.PlaceholderText = "أمر جديد..."; Instance.new("UICorner", addInput).CornerRadius = UDim.new(0, 8)
local addBtn = Instance.new("TextButton", addRow); addBtn.Size = UDim2.new(0.2, 0, 1, 0); addBtn.Position = UDim2.new(0.8, 0, 0, 0); addBtn.BackgroundColor3 = Color3.fromRGB(135, 206, 250); addBtn.Text = "+"; Instance.new("UICorner", addBtn).CornerRadius = UDim.new(0, 8)

local cmdScroll = Instance.new("ScrollingFrame", settingsPage)
cmdScroll.Size = UDim2.new(1, -20, 1, -100); cmdScroll.Position = UDim2.new(0, 10, 0, 90); cmdScroll.BackgroundTransparency = 1; cmdScroll.ScrollBarThickness = 3; cmdScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
local cmdLayout = Instance.new("UIListLayout", cmdScroll); cmdLayout.Padding = UDim.new(0, 4)

local function refreshCmdList()
    for _, v in pairs(cmdScroll:GetChildren()) do if v:IsA("Frame") then v:Destroy() end end
    for i, cmd in ipairs(currentCommands) do
        local row = Instance.new("Frame", cmdScroll); row.Size = UDim2.new(1, 0, 0, 28); row.BackgroundColor3 = Color3.fromRGB(240, 248, 255); Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)
        local lbl = Instance.new("TextLabel", row); lbl.Size = UDim2.new(0.7, 0, 1, 0); lbl.Position = UDim2.new(0, 8, 0, 0); lbl.BackgroundTransparency = 1; lbl.Text = ";"..cmd; lbl.TextXAlignment = Enum.TextXAlignment.Left; lbl.TextSize = 11
        local del = Instance.new("TextButton", row); del.Size = UDim2.new(0.2, 0, 0.8, 0); del.Position = UDim2.new(0.75, 0, 0.1, 0); del.BackgroundColor3 = Color3.fromRGB(255, 100, 100); del.Text = "X"; del.TextColor3 = Color3.fromRGB(255, 255, 255); Instance.new("UICorner", del).CornerRadius = UDim.new(0, 4)
        del.MouseButton1Click:Connect(function() table.remove(currentCommands, i); refreshCmdList(); updateResult() end)
    end
end
refreshCmdList()
addBtn.MouseButton1Click:Connect(function()
    local t = addInput.Text:gsub(";", ""):gsub(" ", "")
    if t ~= "" then table.insert(currentCommands, t); addInput.Text = ""; refreshCmdList(); updateResult() end
end)

----------------------------------------------------------------
-- Page: تحكم (Control)
----------------------------------------------------------------
local ctrlScroll = Instance.new("ScrollingFrame", controlPage)
ctrlScroll.Size = UDim2.new(1, 0, 1, 0); ctrlScroll.BackgroundTransparency = 1; ctrlScroll.ScrollBarThickness = 4; ctrlScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
local ctrlList = Instance.new("UIListLayout", ctrlScroll); ctrlList.Padding = UDim.new(0, 10)
local ctrlPad = Instance.new("UIPadding", ctrlScroll); ctrlPad.PaddingTop = UDim.new(0, 10); ctrlPad.PaddingLeft = UDim.new(0, 10); ctrlPad.PaddingRight = UDim.new(0, 10)

local function makeBigBtn(text, callback)
    local b = Instance.new("TextButton", ctrlScroll)
    b.Size = UDim2.new(1, 0, 0, 46); b.BackgroundColor3 = Color3.fromRGB(135, 206, 250); b.Text = text; b.Font = Enum.Font.GothamBlack; b.TextColor3 = Color3.fromRGB(255, 255, 255); b.TextSize = 16
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
    b.MouseButton1Click:Connect(callback)
end

makeBigBtn("رقصات", function() loadstring(game:HttpGet("https://raw.githubusercontent.com/7yd7/Hub/refs/heads/Branch/GUIS/Emotes.lua"))() end)
makeBigBtn("تحكم الراديو", function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Shhd-code/Raduooo/refs/heads/main/README.md"))() end)

task.delay(0.5, function() if tabButtons["نسخ"] then tabButtons["نسخ"].MouseButton1Click:Fire() end end)
