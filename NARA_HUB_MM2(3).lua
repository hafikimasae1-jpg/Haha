--====================================================
-- NARA HUB MM2 | PURPLE EDITION
-- Mobile-friendly UI starter / demonstration
-- UI controls are functional; game actions are placeholders.
--====================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Remove an older copy
local old = playerGui:FindFirstChild("NARA_HUB_MM2")
if old then old:Destroy() end

local CONFIG = {
    GuiName = "NARA_HUB_MM2",
    FloatSize = 56,
    MinFloatSize = 40,
    MaxFloatSize = 90,
    Accent = Color3.fromRGB(167, 105, 255),
    Accent2 = Color3.fromRGB(91, 203, 255),
    Background = Color3.fromRGB(15, 12, 25),
    Panel = Color3.fromRGB(27, 22, 43),
    Card = Color3.fromRGB(36, 29, 56),
    Text = Color3.fromRGB(245, 241, 255),
    Muted = Color3.fromRGB(164, 155, 185),
}

local gui = Instance.new("ScreenGui")
gui.Name = CONFIG.GuiName
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999
gui.Parent = playerGui

local function corner(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 12)
    c.Parent = parent
    return c
end

local function stroke(parent, color, transparency, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color or CONFIG.Accent
    s.Transparency = transparency or 0.35
    s.Thickness = thickness or 1
    s.Parent = parent
    return s
end

local function tween(obj, duration, props)
    local t = TweenService:Create(obj, TweenInfo.new(duration or 0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), props)
    t:Play()
    return t
end

local function make(className, props, parent)
    local obj = Instance.new(className)
    for k, v in pairs(props or {}) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local function label(parent, text, size, color, font)
    return make("TextLabel", {
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or CONFIG.Text,
        TextSize = size or 14,
        Font = font or Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Size = UDim2.new(1, 0, 0, 22),
    }, parent)
end

local main = make("Frame", {
    Name = "Main",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(570, 390),
    BackgroundColor3 = CONFIG.Background,
    BorderSizePixel = 0,
}, gui)
corner(main, 18)
stroke(main, CONFIG.Accent, 0.2, 1.4)

local scale = Instance.new("UIScale")
scale.Scale = UserInputService.TouchEnabled and 0.78 or 1
scale.Parent = main

local sizeConstraint = Instance.new("UISizeConstraint")
sizeConstraint.MinSize = Vector2.new(300, 300)
sizeConstraint.MaxSize = Vector2.new(650, 520)
sizeConstraint.Parent = main

local top = make("Frame", {
    Name = "TopBar",
    Size = UDim2.new(1, 0, 0, 58),
    BackgroundColor3 = Color3.fromRGB(34, 25, 54),
    BorderSizePixel = 0,
}, main)
corner(top, 18)

local title = label(top, "  NARA HUB", 19, CONFIG.Text, Enum.Font.GothamBold)
title.Size = UDim2.new(0.6, 0, 0, 28)
title.Position = UDim2.fromOffset(12, 5)

local subtitle = label(top, "  PURPLE EDITION  •  MM2 UI", 9, CONFIG.Muted)
subtitle.Position = UDim2.fromOffset(14, 31)
subtitle.Size = UDim2.new(0.7, 0, 0, 16)

local minimize = make("TextButton", {
    Text = "—",
    Font = Enum.Font.GothamBold,
    TextSize = 20,
    TextColor3 = CONFIG.Text,
    BackgroundColor3 = CONFIG.Card,
    Size = UDim2.fromOffset(34, 30),
    Position = UDim2.new(1, -82, 0, 14),
    AutoButtonColor = false,
}, top)
corner(minimize, 9)

local close = make("TextButton", {
    Text = "×",
    Font = Enum.Font.GothamBold,
    TextSize = 23,
    TextColor3 = Color3.fromRGB(255, 125, 145),
    BackgroundColor3 = CONFIG.Card,
    Size = UDim2.fromOffset(34, 30),
    Position = UDim2.new(1, -42, 0, 14),
    AutoButtonColor = false,
}, top)
corner(close, 9)

local sidebar = make("Frame", {
    Position = UDim2.fromOffset(12, 70),
    Size = UDim2.new(0, 142, 1, -82),
    BackgroundColor3 = CONFIG.Panel,
    BorderSizePixel = 0,
}, main)
corner(sidebar, 14)

local sideLayout = make("UIListLayout", {
    Padding = UDim.new(0, 7),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, sidebar)
make("UIPadding", {
    PaddingTop = UDim.new(0, 12),
    PaddingLeft = UDim.new(0, 9),
    PaddingRight = UDim.new(0, 9),
}, sidebar)

local content = make("Frame", {
    Position = UDim2.fromOffset(166, 70),
    Size = UDim2.new(1, -178, 1, -82),
    BackgroundTransparency = 1,
}, main)

local pages = {}
local currentPage
local tabButtons = {}

local function showPage(name)
    for pageName, page in pairs(pages) do page.Visible = pageName == name end
    for tabName, button in pairs(tabButtons) do
        local active = tabName == name
        tween(button, 0.16, {
            BackgroundColor3 = active and Color3.fromRGB(75, 48, 112) or CONFIG.Card,
            TextColor3 = active and CONFIG.Text or CONFIG.Muted,
        })
    end
    currentPage = name
end

local function createPage(name, icon)
    local tab = make("TextButton", {
        Name = name .. "Tab",
        Size = UDim2.new(1, 0, 0, 39),
        BackgroundColor3 = CONFIG.Card,
        Text = icon .. "  " .. name,
        TextColor3 = CONFIG.Muted,
        TextSize = 12,
        Font = Enum.Font.GothamSemibold,
        AutoButtonColor = false,
    }, sidebar)
    corner(tab, 10)
    tabButtons[name] = tab

    local page = make("ScrollingFrame", {
        Name = name .. "Page",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = CONFIG.Accent,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false,
    }, content)
    make("UIListLayout", {
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, page)
    make("UIPadding", {
        PaddingRight = UDim.new(0, 5),
        PaddingBottom = UDim.new(0, 8),
    }, page)

    pages[name] = page
    tab.MouseButton1Click:Connect(function() showPage(name) end)
    return page
end

local function section(parent, text)
    local wrap = make("Frame", {
        Size = UDim2.new(1, -2, 0, 30),
        BackgroundTransparency = 1,
    }, parent)
    local t = label(wrap, text, 12, CONFIG.Accent2, Enum.Font.GothamBold)
    t.Position = UDim2.fromOffset(3, 2)
    return wrap
end

local function card(parent, height)
    local f = make("Frame", {
        Size = UDim2.new(1, -2, 0, height or 48),
        BackgroundColor3 = CONFIG.Card,
        BorderSizePixel = 0,
    }, parent)
    corner(f, 11)
    return f
end

local function addInfo(parent, text, detail)
    local f = card(parent, 58)
    local a = label(f, text, 13, CONFIG.Text, Enum.Font.GothamSemibold)
    a.Position = UDim2.fromOffset(12, 7)
    a.Size = UDim2.new(1, -24, 0, 20)
    local b = label(f, detail, 10, CONFIG.Muted)
    b.Position = UDim2.fromOffset(12, 29)
    b.Size = UDim2.new(1, -24, 0, 18)
end

local function addToggle(parent, text, callback, initial)
    local f = card(parent, 48)
    local name = label(f, text, 12, CONFIG.Text, Enum.Font.GothamSemibold)
    name.Position = UDim2.fromOffset(12, 0)
    name.Size = UDim2.new(1, -82, 1, 0)

    local track = make("TextButton", {
        Size = UDim2.fromOffset(44, 24),
        Position = UDim2.new(1, -56, 0.5, -12),
        BackgroundColor3 = initial and CONFIG.Accent or Color3.fromRGB(72, 66, 86),
        Text = "",
        AutoButtonColor = false,
    }, f)
    corner(track, 20)

    local knob = make("Frame", {
        Size = UDim2.fromOffset(18, 18),
        Position = initial and UDim2.new(1, -21, 0.5, -9) or UDim2.fromOffset(3, 3),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
    }, track)
    corner(knob, 20)

    local enabled = initial == true
    local function update()
        tween(track, 0.16, {BackgroundColor3 = enabled and CONFIG.Accent or Color3.fromRGB(72, 66, 86)})
        tween(knob, 0.16, {Position = enabled and UDim2.new(1, -21, 0.5, -9) or UDim2.fromOffset(3, 3)})
    end

    track.MouseButton1Click:Connect(function()
        enabled = not enabled
        update()
        if callback then callback(enabled) end
    end)
    return function() return enabled end
end

local function addButton(parent, text, callback)
    local b = make("TextButton", {
        Size = UDim2.new(1, -2, 0, 44),
        BackgroundColor3 = Color3.fromRGB(66, 43, 101),
        Text = text,
        TextColor3 = CONFIG.Text,
        TextSize = 12,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = false,
    }, parent)
    corner(b, 11)
    stroke(b, CONFIG.Accent, 0.55, 1)
    b.MouseButton1Click:Connect(function()
        tween(b, 0.08, {BackgroundColor3 = Color3.fromRGB(92, 59, 137)})
        task.delay(0.09, function()
            if b.Parent then tween(b, 0.15, {BackgroundColor3 = Color3.fromRGB(66, 43, 101)}) end
        end)
        if callback then callback() end
    end)
    return b
end

local function addSlider(parent, text, minValue, maxValue, defaultValue, callback)
    local f = card(parent, 68)
    local titleLabel = label(f, text, 12, CONFIG.Text, Enum.Font.GothamSemibold)
    titleLabel.Position = UDim2.fromOffset(12, 5)
    titleLabel.Size = UDim2.new(1, -75, 0, 20)

    local valueLabel = make("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -66, 0, 5),
        Size = UDim2.fromOffset(54, 20),
        Text = tostring(defaultValue),
        TextColor3 = CONFIG.Accent2,
        TextSize = 12,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Right,
    }, f)

    local bar = make("Frame", {
        Position = UDim2.fromOffset(12, 40),
        Size = UDim2.new(1, -24, 0, 7),
        BackgroundColor3 = Color3.fromRGB(68, 60, 82),
        BorderSizePixel = 0,
    }, f)
    corner(bar, 8)

    local fill = make("Frame", {
        Size = UDim2.new((defaultValue-minValue)/(maxValue-minValue), 0, 1, 0),
        BackgroundColor3 = CONFIG.Accent,
        BorderSizePixel = 0,
    }, bar)
    corner(fill, 8)

    local knob = make("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new((defaultValue-minValue)/(maxValue-minValue), 0, 0.5, 0),
        Size = UDim2.fromOffset(17, 17),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
    }, bar)
    corner(knob, 20)
    stroke(knob, CONFIG.Accent, 0.2, 1)

    local dragging = false
    local value = defaultValue
    local function setFromX(x)
        local ratio = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        value = math.floor(minValue + (maxValue-minValue)*ratio + 0.5)
        fill.Size = UDim2.new(ratio, 0, 1, 0)
        knob.Position = UDim2.new(ratio, 0, 0.5, 0)
        valueLabel.Text = tostring(value)
        if callback then callback(value) end
    end

    local hit = make("TextButton", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(5, 29),
        Size = UDim2.new(1, -10, 0, 28),
        Text = "",
        AutoButtonColor = false,
    }, f)

    hit.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            setFromX(input.Position.X)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            setFromX(input.Position.X)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    return function() return value end
end

-- Pages
local home = createPage("หน้าหลัก", "⌂")
local playerPage = createPage("ผู้เล่น", "♙")
local cameraPage = createPage("กล้อง", "◉")
local floatPage = createPage("ปุ่มลอย", "✦")
local settingsPage = createPage("ตั้งค่า", "⚙")

section(home, "WELCOME")
addInfo(home, "NARA HUB MM2", "Purple Edition • Mobile-friendly interface")
addInfo(home, "สถานะ UI", "ปุ่มและสไลเดอร์พร้อมใช้งาน • ฟังก์ชันเกมเป็นตัวอย่าง")
addButton(home, "แจ้งเตือนทดสอบ", function()
    print("[NARA HUB] UI button clicked")
end)

section(playerPage, "PLAYER CONTROLS")
addToggle(playerPage, "ตัวอย่าง: เปิด/ปิดความเร็ว", function(v)
    print("[NARA HUB] Speed demo:", v)
end, false)
addToggle(playerPage, "ตัวอย่าง: กระโดดไม่จำกัด", function(v)
    print("[NARA HUB] Infinite jump demo:", v)
end, false)
addToggle(playerPage, "ตัวอย่าง: Noclip", function(v)
    print("[NARA HUB] Noclip demo:", v)
end, false)

section(cameraPage, "CAMERA")
addToggle(cameraPage, "ตัวอย่าง: ล็อกกล้อง", function(v)
    print("[NARA HUB] Camera lock demo:", v)
end, false)
addSlider(cameraPage, "ความไวกล้อง", 1, 100, 50, function(v)
    print("[NARA HUB] Camera sensitivity:", v)
end)

section(floatPage, "FLOATING BUTTON")
addInfo(floatPage, "ปุ่มลอย", "กดหนึ่งครั้งเพื่อเรียก callback ทันที ไม่มีหน้าต่างยืนยัน")
local floatEnabled = true
local floatToggle = addToggle(floatPage, "แสดงปุ่มลอย", function(v)
    floatEnabled = v
end, true)

local floatButton
local floatSize = CONFIG.FloatSize
local function applyFloatSize(value)
    floatSize = value
    if floatButton then
        floatButton.Size = UDim2.fromOffset(value, value)
        local text = floatButton:FindFirstChild("FloatText")
        if text then text.TextSize = math.clamp(math.floor(value * 0.34), 14, 30) end
    end
end

addSlider(floatPage, "ขนาดปุ่มลอย", CONFIG.MinFloatSize, CONFIG.MaxFloatSize, CONFIG.FloatSize, applyFloatSize)
addButton(floatPage, "ทดสอบการกดปุ่มลอย", function()
    print("[NARA HUB] Floating action fired immediately")
end)

section(settingsPage, "GENERAL")
addSlider(settingsPage, "ขนาดหน้าต่าง", 65, 100, 78, function(v)
    scale.Scale = v / 100
end)
addButton(settingsPage, "ลบ UI และปิด", function()
    gui:Destroy()
end)

-- Floating action button
floatButton = make("TextButton", {
    Name = "FloatingButton",
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -18, 0.58, 0),
    Size = UDim2.fromOffset(floatSize, floatSize),
    BackgroundColor3 = Color3.fromRGB(83, 49, 132),
    Text = "",
    AutoButtonColor = false,
    Visible = true,
    ZIndex = 20,
}, gui)
corner(floatButton, 18)
stroke(floatButton, CONFIG.Accent2, 0.12, 1.5)

local floatText = make("TextLabel", {
    Name = "FloatText",
    BackgroundTransparency = 1,
    Size = UDim2.fromScale(1, 1),
    Text = "N",
    TextColor3 = CONFIG.Text,
    TextSize = 19,
    Font = Enum.Font.GothamBlack,
    ZIndex = 21,
}, floatButton)

floatButton.MouseButton1Click:Connect(function()
    tween(floatButton, 0.08, {BackgroundColor3 = Color3.fromRGB(119, 73, 177)})
    task.delay(0.1, function()
        if floatButton.Parent then tween(floatButton, 0.16, {BackgroundColor3 = Color3.fromRGB(83, 49, 132)}) end
    end)
    -- Immediate single-press action; no confirmation dialog.
    print("[NARA HUB] Floating action fired immediately")
end)

-- Keep visibility synchronized with the floating-button toggle
local originalToggle = floatToggle
-- The toggle callback updates this value; this small watcher is intentionally avoided.
-- Use a direct connection to the toggle control's state through the button below.
local floatCard = floatPage:FindFirstChildWhichIsA("Frame")
-- Locate the floating visibility switch by its displayed label.
for _, descendant in ipairs(floatPage:GetDescendants()) do
    if descendant:IsA("TextLabel") and descendant.Text == "แสดงปุ่มลอย" then
        local holder = descendant.Parent
        local switch = holder and holder:FindFirstChildWhichIsA("TextButton")
        if switch then
            switch.MouseButton1Click:Connect(function()
                task.defer(function()
                    floatButton.Visible = floatEnabled
                end)
            end)
        end
    end
end

-- Drag window by its top bar
do
    local dragging = false
    local dragStart, startPos
    top.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = main.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

local minimized = false
minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    sidebar.Visible = not minimized
    content.Visible = not minimized
    tween(main, 0.2, {Size = minimized and UDim2.fromOffset(260, 58) or UDim2.fromOffset(570, 390)})
    minimize.Text = minimized and "+" or "—"
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

showPage("หน้าหลัก")
print("[NARA HUB MM2] Purple Edition UI loaded.")
