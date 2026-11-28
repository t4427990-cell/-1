-- ОТ ТИМКИ — NEON EDITION 2.9 | Визуалы и интерфейс
-- Roblox Studio: StarterPlayer > StarterPlayerScripts > LocalScript.
-- Можно также синхронизировать этот .client.lua в StarterPlayerScripts через Rojo.
-- Работает самостоятельно. При наличии интерфейса 2.8 добавляет карточки
-- в «Главная» и «Визуалы+». Настройки хранятся у LocalPlayer до выхода из игры.

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local Input = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
if not player then return end
local playerGui = player:WaitForChild("PlayerGui")
local guiName = "TimkaNeonVisuals29"
if playerGui:FindFirstChild(guiName) then return end

local rgb = Color3.fromRGB
local point = UDim2.fromOffset
local full = UDim2.fromScale(1, 1)
local clear = UDim2.fromOffset(0, 0)
local white = Color3.new(1, 1, 1)
local colors = {
    ink = rgb(11, 16, 30), rail = rgb(17, 23, 42), card = rgb(24, 32, 52),
    key = rgb(35, 45, 68), selected = rgb(25, 62, 70), line = rgb(64, 79, 105),
    text = rgb(240, 244, 255), muted = rgb(174, 188, 212),
    cyan = rgb(104, 231, 236), violet = rgb(169, 139, 248), pink = rgb(244, 139, 190),
}
local regular, medium, bold = Enum.Font.Gotham, Enum.Font.GothamMedium, Enum.Font.GothamBold

-- Цветокоррекция дополняет свет карты. Градиенты в карточках иллюстрируют оттенки.
local looks = {
    {id = "map", title = "Цвета карты", sky = {rgb(31, 48, 80), rgb(79, 121, 145), rgb(165, 203, 193)},
        tint = white, contrast = 0, saturation = 0, brightness = 0},
    {id = "pearl", title = "Мягкий свет", sky = {rgb(40, 60, 89), rgb(110, 155, 176), rgb(224, 219, 182)},
        tint = rgb(252, 253, 247), contrast = 0.035, saturation = 0.065, brightness = 0.012},
    {id = "dusk", title = "Тёплый закат", sky = {rgb(64, 46, 87), rgb(181, 109, 132), rgb(253, 186, 123)},
        tint = rgb(255, 237, 222), contrast = 0.055, saturation = 0.09, brightness = 0.008},
    {id = "blue", title = "Синий час", sky = {rgb(28, 43, 85), rgb(80, 94, 163), rgb(176, 162, 208)},
        tint = rgb(226, 237, 255), contrast = 0.045, saturation = -0.045, brightness = 0},
}
local lookById = {}
for index, look in ipairs(looks) do
    look.index = index
    lookById[look.id] = look
end

local controls = {
    {id = "look", title = "Палитра сцены"},
    {id = "strength", title = "Сила эффекта"},
    {id = "bloom", title = "Мягкое свечение"},
    {id = "fps", title = "FPS на экране"},
    {id = "calm", title = "Спокойный неон"},
}
local known = {}
for _, control in ipairs(controls) do known[control.id] = control end
local pinLimit = 4

local prefs = player:FindFirstChild("TimkaVisualPrefs29")
if not prefs then
    prefs = Instance.new("Configuration")
    prefs.Name = "TimkaVisualPrefs29"
    prefs.Parent = player
end

local function numberPref(key, default, min, max)
    local value = prefs:GetAttribute(key)
    if type(value) ~= "number" or value ~= value or math.abs(value) == math.huge then return default end
    return math.clamp(value, min, max)
end

local function restorePins(raw)
    if type(raw) ~= "string" then return {"look", "fps"} end
    local result = {}
    for id in string.gmatch(raw, "[^,]+") do
        if known[id] and not table.find(result, id) then
            table.insert(result, id)
            if #result == pinLimit then break end
        end
    end
    return result
end

local savedLook = prefs:GetAttribute("look")
local state = {
    look = lookById[savedLook] and savedLook or "map",
    strength = math.round(numberPref("strength", 70, 0, 100) / 10) * 10,
    bloom = prefs:GetAttribute("bloom") == true,
    fps = prefs:GetAttribute("fps") == true,
    calm = prefs:GetAttribute("calm") == true,
    pins = restorePins(prefs:GetAttribute("pins")),
}
local geometry = {
    width = numberPref("width", 800, 240, 8000), height = numberPref("height", 548, 180, 8000),
    ax = numberPref("anchorX", 0.5, 0, 1), ay = numberPref("anchorY", 0.5, 0, 1),
    x = 0, y = 0, w = 0, h = 0, margin = 8,
}

local function make(kind, parent, name, properties)
    local object = Instance.new(kind)
    object.Name = name
    for property, value in pairs(properties or {}) do object[property] = value end
    object.Parent = parent
    return object
end

local function round(object, radius)
    return make("UICorner", object, "Corners", {CornerRadius = UDim.new(0, radius)})
end

local function outline(object, color, transparency)
    return make("UIStroke", object, "Outline", {
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = color,
        Transparency = transparency or 0, Thickness = 1,
    })
end

local function frame(parent, name, size, pos, color)
    return make("Frame", parent, name, {
        Position = pos or clear, Size = size, BorderSizePixel = 0,
        BackgroundColor3 = color or colors.ink, BackgroundTransparency = color and 0 or 1,
    })
end

local function label(parent, name, copy, size, pos, fontSize, color, font)
    return make("TextLabel", parent, name, {
        BackgroundTransparency = 1, BorderSizePixel = 0, Position = pos, Size = size,
        Text = copy, Font = font or medium, TextSize = fontSize, TextColor3 = color or colors.text,
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    })
end

local function button(parent, name, copy, size, pos, color)
    local object = make("TextButton", parent, name, {
        Size = size, Position = pos or clear, Text = copy, BorderSizePixel = 0,
        Font = medium, TextSize = 14, TextColor3 = colors.text, AutoButtonColor = false,
        BackgroundColor3 = color or colors.key, BackgroundTransparency = color and 0 or 1,
        Selectable = true,
    })
    if color then round(object, 9) end
    return object
end

local function gradient(parent, stops, rotation)
    return make("UIGradient", parent, "Color", {
        Rotation = rotation, Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, stops[1]), ColorSequenceKeypoint.new(0.56, stops[2]),
            ColorSequenceKeypoint.new(1, stops[3]),
        }),
    })
end

local function stack(parent, space)
    return make("UIListLayout", parent, "Stack", {
        Padding = UDim.new(0, space), SortOrder = Enum.SortOrder.LayoutOrder,
    })
end

local function pad(parent, l, t, r, b)
    return make("UIPadding", parent, "Padding", {
        PaddingLeft = UDim.new(0, l), PaddingTop = UDim.new(0, t),
        PaddingRight = UDim.new(0, r), PaddingBottom = UDim.new(0, b),
    })
end

local gui = make("ScreenGui", playerGui, guiName, {
    ResetOnSpawn = false, DisplayOrder = 55, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets,
})
local screen = frame(gui, "SafeArea", full)
local alive = true
local globalConnections = {}
local function listen(signal, callback)
    local connection = signal:Connect(callback)
    table.insert(globalConnections, connection)
    return connection
end

local grade = make("ColorCorrectionEffect", Lighting, "TimkaPalette29", {Enabled = false})
local bloomEffect = make("BloomEffect", Lighting, "TimkaGlow29", {
    Enabled = false, Intensity = 0, Size = 12, Threshold = 1.18,
})
local compare = false
local previewing = false
local host, previewHost
local function updateEffects()
    local look = lookById[state.look]
    local amount = state.strength / 100
    local enabled = not compare and amount > 0
    grade.TintColor = white:Lerp(look.tint, amount)
    grade.Brightness = look.brightness * amount
    grade.Contrast = look.contrast * amount
    grade.Saturation = look.saturation * amount
    grade.Enabled = enabled and look.id ~= "map"
    bloomEffect.Intensity = 0.16 * amount
    bloomEffect.Enabled = enabled and state.bloom
end

local launch = button(screen, "OpenVisuals", "Визуалы  ›", point(118, 44), UDim2.new(1, -126, 0, 8), colors.rail)
launch.TextColor3 = colors.cyan
outline(launch, colors.cyan, 0.44)
local dim = button(screen, "Dismiss", "", full, clear)
dim.BackgroundColor3 = rgb(5, 8, 20)
dim.BackgroundTransparency = 0.83
dim.Visible = false
dim.ZIndex = 2
local window = frame(screen, "Window", point(800, 548), clear, colors.ink)
window.ZIndex = 3
window.Active = true
window.Visible = false
round(window, 16)
outline(window, colors.line, 0.17)

local stripe = frame(window, "Spectrum", UDim2.new(1, -30, 0, 2), point(15, 0), white)
gradient(stripe, {colors.cyan, colors.violet, colors.pink}, 0)
local header = frame(window, "Header", UDim2.new(1, 0, 0, 54))
local titleGrip = frame(header, "MoveWindow", UDim2.new(1, -50, 1, 0))
titleGrip.Active = true
local mark = frame(titleGrip, "Mark", point(31, 31), point(13, 12), colors.selected)
round(mark, 9)
for i, color in ipairs({colors.cyan, colors.violet, colors.pink}) do
    local bar = frame(mark, "Bar" .. i, point(3, 7 + 3*i), point(6+i*4, 18-2*i), color)
    bar.Rotation = 24
    round(bar, 2)
end
local wordmark = label(titleGrip, "Brand", "ОТ ТИМКИ", UDim2.new(1, -56, 0, 22), point(53, 7), 17, colors.text, bold)
label(titleGrip, "Edition", "NEON EDITION  /  2.9", UDim2.new(1, -56, 0, 16), point(54, 29), 10, colors.muted)
local sections = button(header, "Sections", "Разделы", point(94, 44), UDim2.new(1, -146, 0, 5), colors.rail)
local close = button(header, "Close", "×", point(44, 44), UDim2.new(1, -49, 0, 5))
close.TextSize = 25
close.TextColor3 = colors.muted
frame(header, "Divider", UDim2.new(1, -24, 0, 1), UDim2.new(0, 12, 1, -1), colors.key)

local body = frame(window, "Body", UDim2.new(1, -24, 1, -91), point(12, 60))
local clip = frame(body, "Content", full)
clip.ClipsDescendants = true
local slideLayer = frame(clip, "PageLayer", full)
local sheetShade = button(body, "CloseSections", "", full, clear)
sheetShade.BackgroundColor3 = colors.ink
sheetShade.BackgroundTransparency = 0.24
sheetShade.ZIndex = 3
local nav = frame(body, "Navigation", point(150, 1), clear, colors.rail)
nav.Active = true
nav.ZIndex = 4
round(nav, 11)
pad(nav, 6, 6, 6, 6)
stack(nav, 4)
local grip = button(window, "Resize", "", point(44, 44), UDim2.new(1, -44, 1, -44))
grip.ZIndex = 2
for i = 1, 3 do
    local line = frame(grip, "Notch"..i, point(4*i, 2), point(31-3*i, 34-3*i), colors.violet)
    line.Rotation = -45
    round(line, 1)
end

local hud = frame(screen, "FpsHUD", point(78, 30), clear, colors.rail)
hud.ZIndex = 4
hud.Visible = false
round(hud, 9)
local dot = frame(hud, "Light", point(5, 5), point(9, 13), colors.cyan)
round(dot, 3)
local reading = label(hud, "Value", "— FPS", UDim2.new(1, -21, 1, 0), point(20, 0), 12, colors.text, bold)
local previewBar = frame(screen, "PreviewBar", point(245, 52), UDim2.new(0.5, -122, 0, 6), colors.ink)
previewBar.Visible = false
previewBar.ZIndex = 5
round(previewBar, 12)
outline(previewBar, colors.line, 0.1)
local before = button(previewBar, "Before", "До", point(55, 44), point(4, 4), colors.key)
local after = button(previewBar, "After", "После", point(68, 44), point(63, 4), colors.key)
local back = button(previewBar, "BackToMenu", "В меню  ›", point(106, 44), point(135, 4), colors.rail)
local function showComparison(original)
    compare = original
    updateEffects()
    before.TextColor3 = original and colors.cyan or colors.muted
    before.BackgroundColor3 = original and colors.selected or colors.key
    after.TextColor3 = original and colors.muted or colors.cyan
    after.BackgroundColor3 = original and colors.key or colors.selected
end

local function restoreHost()
    if previewHost and previewHost.Parent then previewHost.Enabled = true end
    previewHost = nil
end

local function endPreview()
    if not previewing then return end
    previewing, compare = false, false
    restoreHost()
    previewBar.Visible = false
    updateEffects()
end
local fpsConnection
local function updateFPS()
    hud.Visible = state.fps
    if state.fps and not fpsConnection then
        local frames, elapsed = 0, 0
        reading.Text = "— FPS"
        fpsConnection = RunService.RenderStepped:Connect(function(dt)
            if dt > 1 then frames, elapsed = 0, 0 return end
            frames, elapsed = frames + 1, elapsed + dt
            if elapsed >= 0.5 then
                reading.Text = tostring(math.round(frames / elapsed)) .. " FPS"
                frames, elapsed = 0, 0
            end
        end)
    elseif not state.fps and fpsConnection then
        fpsConnection:Disconnect()
        fpsConnection = nil
    end
end

-- Фон карточки: неподвижные слои неба, горного берега и отражения.
-- Текст вынесен в отдельный слой, поэтому цветной градиент не затемняет буквы.
local function landscape(parent, look, large)
    local sky = frame(parent, "Sky", full, clear, white)
    sky.ClipsDescendants = true
    round(sky, 10)
    local skyColor = gradient(sky, look.sky, 79)
    local disc = large and 27 or 16
    local sun = frame(sky, "Sun", point(disc, disc), UDim2.new(0.80, 0, 0.16, 0), look.sky[3])
    round(sun, disc)
    local ridgeSize = large and 65 or 38
    local function ridge(name, x, y, scale, rotation, color)
        local side = math.round(ridgeSize * scale)
        local mountain = frame(sky, name, point(side, side), UDim2.fromScale(x, y), color)
        mountain.AnchorPoint = Vector2.new(0.5, 0.5)
        mountain.Rotation = rotation
        return mountain
    end
    local far = ridge("FarRidge", 0.58, 0.87, 1.1, 43, look.sky[2]:Lerp(colors.ink, 0.46))
    local near = ridge("NearRidge", 0.43, 1.03, 1.35, 37, look.sky[1]:Lerp(colors.ink, 0.24))
    local sea = frame(sky, "Sea", UDim2.new(1, 0, 0.32, 0), UDim2.fromScale(0, 0.68), colors.ink)
    sea.BackgroundColor3 = look.sky[1]:Lerp(colors.ink, 0.52)
    local glint = frame(sea, "Horizon", UDim2.new(0.31, 0, 0, 1), UDim2.fromScale(0.60, 0), look.sky[3])
    glint.BackgroundTransparency = 0.32
    local reflection = frame(sea, "Reflection", UDim2.new(0.15, 0, 0, 1), UDim2.fromScale(0.67, 0.25), look.sky[3])
    reflection.BackgroundTransparency = 0.45
    local shade = frame(sky, "TextShade", full, clear, colors.ink)
    shade.ZIndex = 2
    round(shade, 10)
    make("UIGradient", shade, "Shade", {
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.04), NumberSequenceKeypoint.new(0.52, 0.35),
            NumberSequenceKeypoint.new(1, 1),
        }),
    })
    return function(nextLook)
        local palette = nextLook.sky
        skyColor.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, palette[1]), ColorSequenceKeypoint.new(0.56, palette[2]),
            ColorSequenceKeypoint.new(1, palette[3]),
        })
        sun.BackgroundColor3, glint.BackgroundColor3, reflection.BackgroundColor3 = palette[3], palette[3], palette[3]
        far.BackgroundColor3 = palette[2]:Lerp(colors.ink, 0.46)
        near.BackgroundColor3 = palette[1]:Lerp(colors.ink, 0.24)
        sea.BackgroundColor3 = palette[1]:Lerp(colors.ink, 0.52)
    end
end

local pages, navButtons = {}, {}
local currentPage, compact, drawer = "home", false, false
local slideTween
local function stopSlide()
    if slideTween then
        slideTween:Cancel()
        slideTween:Destroy()
        slideTween = nil
    end
    slideLayer.Position = clear
end

local function showDrawer(open)
    drawer = open and compact and window.Visible
    nav.Visible = drawer or not compact
    sheetShade.Visible = drawer
    sections.Text = drawer and "Скрыть" or "Разделы"
end

local function selectPage(name, animate)
    local changed = currentPage ~= name
    if changed and compare then compare = false; updateEffects() end
    currentPage = name
    for id, page in pairs(pages) do
        page.Visible = id == name
        local item = navButtons[id]
        item.BackgroundColor3 = id == name and colors.selected or colors.rail
        item.TextColor3 = id == name and colors.cyan or colors.muted
        item.SelectedMark.Visible = id == name
    end
    showDrawer(false)
    stopSlide()
    if changed and animate and not state.calm then
        slideLayer.Position = point(0, 5)
        slideTween = TweenService:Create(slideLayer, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            {Position = clear})
        slideTween:Play()
    end
end

local function addPage(id, title, order)
    local page = make("ScrollingFrame", slideLayer, "Page_" .. id, {
        Size = full, BackgroundTransparency = 1, BorderSizePixel = 0,
        CanvasSize = clear, AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y, ScrollBarThickness = 3,
        ScrollBarImageColor3 = colors.line, Visible = false,
    })
    pad(page, 1, 1, 7, 12)
    stack(page, 6)
    local item = button(nav, "Go_" .. id, title, UDim2.new(1, 0, 0, 44), clear, colors.rail)
    item.LayoutOrder = order
    item.TextXAlignment = Enum.TextXAlignment.Left
    pad(item, 15, 0, 0, 0)
    local selectedMark = frame(item, "SelectedMark", point(3, 17), point(-10, 13), colors.cyan)
    round(selectedMark, 2)
    pages[id], navButtons[id] = page, item
    return page
end

local home = addPage("home", "Главная", 1)
local scene = addPage("scene", "Визуалы", 2)
local settings = addPage("settings", "Интерфейс", 3)

local function heading(parent, name, title, order)
    local row = frame(parent, name, UDim2.new(1, 0, 0, 44))
    row.LayoutOrder = order
    label(row, "Title", title, UDim2.new(1, -63, 1, 0), point(3, 0), 21, colors.text, bold)
    return row
end

local refresh
local openPanel
local finishGesture
local toast = label(window, "Message", "", UDim2.new(1, -68, 0, 30), UDim2.new(0, 13, 1, -32), 12, colors.pink)
toast.ZIndex = 3
toast.Visible = false
toast.TextWrapped = true
toast.TextTruncate = Enum.TextTruncate.None
local function placeHUD()
    if not alive then return end
    if window.Visible then
        hud.Parent = window
        hud.Position = UDim2.new(0, 12, 1, -32)
    else
        hud.Parent = screen
        hud.Position = UDim2.new(1, -86, 0, (launch.Visible or previewing) and 62 or 7)
    end
    hud.Visible = state.fps and not (window.Visible and toast.Visible)
end
local messageTicket = 0
local function notify(message)
    messageTicket = messageTicket + 1
    local ticket = messageTicket
    toast.Text, toast.Visible = message, true
    placeHUD()
    task.delay(3, function()
        if alive and ticket == messageTicket then
            toast.Visible = false
            placeHUD()
        end
    end)
end

local function setValue(id, value)
    if state[id] == value then return end
    state[id] = value
    prefs:SetAttribute(id, value)
    if id == "look" or id == "strength" or id == "bloom" then
        compare = false
        updateEffects()
    elseif id == "fps" then updateFPS()
    elseif id == "calm" and value then stopSlide() end
    refresh()
end

local function togglePin(id)
    local index = table.find(state.pins, id)
    if index then
        table.remove(state.pins, index)
    elseif #state.pins < pinLimit then
        table.insert(state.pins, id)
    else
        notify("Уже 4 из 4. Сначала убери одну звезду.")
        return
    end
    prefs:SetAttribute("pins", table.concat(state.pins, ","))
    refresh()
end

local function star(parent, id)
    local pin = button(parent, "Pin_" .. id, "", point(44, 44), UDim2.new(1, -45, 0.5, -22))
    local icon = make("ImageLabel", pin, "Star", {
        Size = point(22, 22), Position = point(11, 11), BackgroundTransparency = 1,
    })
    pin.Activated:Connect(function() togglePin(id) end)
    return icon
end

local function paintStar(pin, pinned)
    local asset = pinned and "ico_favorite@2x.png" or "ico_favorite_off@2x.png"
    pin.Image = "rbxasset://textures/ui/InspectMenu/" .. asset
    pin.ImageColor3 = pinned and colors.pink or colors.muted
end

local function rowControl(parent, id, order, favoriteOnly, views)
    local row = frame(parent, "Control_" .. id, UDim2.new(1, 0, 0, 50), clear, colors.card)
    row.LayoutOrder = order
    round(row, 10)
    local actionWidth = id == "strength" and 121 or (id == "look" and 113 or 68)
    local name = label(row, "Title", known[id].title, UDim2.new(1, -(actionWidth+64), 1, -2),
        point(11, 1), 14, colors.text)
    name.TextWrapped = true
    name.TextTruncate = Enum.TextTruncate.None
    local pin = star(row, id)
    local action, value, minus, plus
    local x = -47-actionWidth
    if id == "strength" then
        minus = button(row, "Less", "−", point(44, 44), UDim2.new(1, x, 0.5, -22), colors.key)
        plus = button(row, "More", "+", point(44, 44), UDim2.new(1, x+77, 0.5, -22), colors.key)
        value = label(row, "Percent", "", point(33, 44), UDim2.new(1, x+44, 0.5, -22), 11, colors.text, bold)
        value.TextXAlignment = Enum.TextXAlignment.Center
        minus.Activated:Connect(function() setValue(id, math.max(0, state.strength-10)) end)
        plus.Activated:Connect(function() setValue(id, math.min(100, state.strength+10)) end)
    else
        action = button(row, "Set_" .. id, "", point(actionWidth, 44), UDim2.new(1, x, 0.5, -22), colors.key)
        action.TextSize = id == "look" and 12 or 13
        action.Activated:Connect(function()
            if id == "look" then
                local nextIndex = lookById[state.look].index % #looks + 1
                setValue(id, looks[nextIndex].id)
            else
                setValue(id, not state[id])
            end
        end)
    end
    table.insert(views, function()
        local rank = table.find(state.pins, id)
        paintStar(pin, rank ~= nil)
        if favoriteOnly then
            row.Visible = rank ~= nil
            row.LayoutOrder = order + (rank or pinLimit + 1)
        end
        if id == "strength" then
            value.Text = state.strength .. "%"
            minus.TextColor3 = state.strength == 0 and colors.muted or colors.cyan
            plus.TextColor3 = state.strength == 100 and colors.muted or colors.cyan
        elseif id == "look" then
            action.Text = lookById[state.look].title .. "  ›"
            action.TextColor3 = colors.cyan
        else
            local on = state[id]
            action.Text = on and "Вкл" or "Выкл"
            action.TextColor3 = on and colors.cyan or colors.muted
            action.BackgroundColor3 = on and colors.selected or colors.key
        end
    end)
end

local mainViews = {}
local homeHead = heading(home, "PinsHeading", "Избранное", 1)
local count = label(homeHead, "Count", "", point(54, 40), UDim2.new(1, -54, 0, 0), 13, colors.pink)
count.TextXAlignment = Enum.TextXAlignment.Right
for _, control in ipairs(controls) do rowControl(home, control.id, 10, true, mainViews) end
local empty = button(home, "ChoosePins", "Добавить избранное  ›", UDim2.new(1, 0, 0, 48), clear, colors.selected)
empty.LayoutOrder = 20
empty.TextColor3 = colors.cyan
local hint = label(home, "PinHint", "Звезда рядом с настройкой добавит её сюда.", UDim2.new(1, 0, 0, 32), clear, 12, colors.muted, regular)
hint.LayoutOrder = 21
hint.TextWrapped = true
local hero = button(home, "OpenPalette", "", UDim2.new(1, 0, 0, 86))
hero.LayoutOrder = 30
local paintHero = landscape(hero, lookById[state.look], true)
local heroKicker = label(hero, "Caption", "Палитра сцены", UDim2.new(1, -36, 0, 17), point(15, 13), 12, colors.text)
heroKicker.ZIndex = 3
local heroTitle = label(hero, "Profile", "", UDim2.new(1, -62, 0, 34), point(14, 33), 23, white, bold)
heroTitle.ZIndex = 3
local heroArrow = label(hero, "Open", "›", point(23, 50), UDim2.new(1, -32, 0.5, -25), 26, white)
heroArrow.ZIndex = 3

local paletteHead = heading(scene, "PaletteHeading", "Палитры сцены", 1)
local paletteStar = star(paletteHead, "look")
local grid = frame(scene, "Palettes", UDim2.new(1, 0, 0, 144))
grid.LayoutOrder = 2
make("UIGridLayout", grid, "Grid", {
    CellSize = UDim2.new(0.5, -4, 0, 68), CellPadding = point(8, 8),
    FillDirectionMaxCells = 2, SortOrder = Enum.SortOrder.LayoutOrder,
})
local swatches = {}
for i, look in ipairs(looks) do
    local tile = button(grid, "Palette_" .. look.id, "", point(130, 68))
    tile.LayoutOrder = i
    round(tile, 10)
    landscape(tile, look, false)
    local caption = label(tile, "NameLabel", look.title, UDim2.new(1, -16, 0, 25), UDim2.new(0, 8, 1, -27), 14, white, bold)
    caption.ZIndex = 3
    local badge = frame(tile, "Picked", point(19, 19), point(7, 6), colors.cyan)
    badge.ZIndex = 3
    round(badge, 10)
    local short = frame(badge, "TickStart", point(5, 2), point(4, 10), colors.ink)
    short.Rotation = 44
    local long = frame(badge, "TickEnd", point(9, 2), point(7, 9), colors.ink)
    long.Rotation = -46
    local border = outline(tile, colors.cyan, 0)
    swatches[look.id] = {badge = badge, border = border}
    tile.Activated:Connect(function() setValue("look", look.id) end)
end
rowControl(scene, "strength", 3, false, mainViews)
rowControl(scene, "bloom", 4, false, mainViews)
local comparison = button(scene, "Compare", "Сравнить до / после", UDim2.new(1, 0, 0, 44), clear, colors.key)
comparison.LayoutOrder = 5
comparison.Activated:Connect(function()
    if state.strength == 0 or (state.look == "map" and not state.bloom) then
        notify("Карта уже в исходном виде. Выбери оттенок или свечение.")
        return
    end
    finishGesture()
    previewing = true
    if host and host.Enabled then
        previewHost = host
        host.Enabled = false
    end
    window.Visible, dim.Visible, launch.Visible, previewBar.Visible = false, false, false, true
    showComparison(true)
    placeHUD()
end)
before.Activated:Connect(function() showComparison(true) end)
after.Activated:Connect(function() showComparison(false) end)
back.Activated:Connect(function() openPanel("scene") end)

heading(settings, "SettingsHeading", "Интерфейс", 1)
rowControl(settings, "fps", 2, false, mainViews)
rowControl(settings, "calm", 3, false, mainViews)
local calmNote = label(settings, "CalmHint", "Спокойный неон сохраняет цвета и отключает анимацию переходов.",
    UDim2.new(1, 0, 0, 39), clear, 12, colors.muted, regular)
calmNote.TextWrapped = true
calmNote.LayoutOrder = 4
local resetSize = button(settings, "ResetWindow", "Вернуть окно в центр и сбросить размер", UDim2.new(1, 0, 0, 48), clear, colors.key)
resetSize.LayoutOrder = 5
resetSize.TextSize = 13
resetSize.TextWrapped = true

local hostSignal, removingSignal, enabledSignal
local mounts = {}
local lastHero
local function updateLaunch()
    if not alive then return end
    local hasEntry = host and host.Enabled and mounts.home and mounts.home.card.Parent
    launch.Visible = not previewing and not window.Visible and not hasEntry
    placeHUD()
end

refresh = function()
    for _, update in ipairs(mainViews) do update() end
    count.Text = #state.pins .. " / " .. pinLimit
    empty.Visible = #state.pins == 0
    local look = lookById[state.look]
    if lastHero ~= look.id then
        heroTitle.Text = look.title
        paintHero(look)
        lastHero = look.id
    end
    for id, swatch in pairs(swatches) do
        swatch.badge.Visible = id == look.id
        swatch.border.Enabled = id == look.id
    end
    paintStar(paletteStar, table.find(state.pins, "look") ~= nil)
    for _, mount in pairs(mounts) do
        if mount.card.Parent then mount.update() end
    end
    placeHUD()
end

local gesture
local function writeGeometry()
    prefs:SetAttribute("width", geometry.width)
    prefs:SetAttribute("height", geometry.height)
    prefs:SetAttribute("anchorX", geometry.ax)
    prefs:SetAttribute("anchorY", geometry.ay)
end

local function placeWindow(x, y, updateAnchor)
    local g, view = geometry, screen.AbsoluteSize
    local freeX = math.max(0, view.X - 2*g.margin - g.w)
    local freeY = math.max(0, view.Y - 2*g.margin - g.h)
    g.x = g.margin + math.round(math.clamp(x-g.margin, 0, freeX))
    g.y = g.margin + math.round(math.clamp(y-g.margin, 0, freeY))
    if updateAnchor then
        if freeX > 0 then g.ax = (g.x-g.margin)/freeX end
        if freeY > 0 then g.ay = (g.y-g.margin)/freeY end
    end
    window.Position = point(g.x, g.y)
end

local function layout(x, y)
    local g, view = geometry, screen.AbsoluteSize
    if view.X < 1 or view.Y < 1 then return end
    g.margin = math.min(8, math.floor(math.min(view.X, view.Y)/16))
    local maxW, maxH = math.max(1, view.X-2*g.margin), math.max(1, view.Y-2*g.margin)
    g.w = math.floor(math.clamp(g.width, math.min(304, maxW), maxW))
    g.h = math.floor(math.clamp(g.height, math.min(254, maxH), maxH))
    window.Size = point(g.w, g.h)
    placeWindow(x or g.margin+(maxW-g.w)*g.ax, y or g.margin+(maxH-g.h)*g.ay, x ~= nil)
    local nextCompact = g.w < 650 or g.h < 365
    if nextCompact ~= compact then drawer = false end
    compact = nextCompact
    local side = 148
    sections.Visible = compact
    wordmark.TextSize = g.w < 350 and 14 or 17
    titleGrip.Size = UDim2.new(1, compact and -147 or -52, 1, 0)
    if compact then
        local sheetW = math.max(1, math.min(210, g.w-24))
        nav.Size = point(sheetW, math.min(152, math.max(1, g.h-91)))
        nav.Position = UDim2.new(1, -sheetW, 0, 0)
        clip.Position, clip.Size = clear, full
    else
        nav.Position = clear
        nav.Size = UDim2.new(0, side, 1, 0)
        clip.Position = point(side+14, 0)
        clip.Size = UDim2.new(1, -(side+14), 1, 0)
    end
    showDrawer(drawer)
end

finishGesture = function()
    if gesture then
        gesture = nil
        writeGeometry()
    end
end

local function beginGesture(kind, input)
    if gesture or not window.Visible then return end
    local inputType = input.UserInputType
    if inputType ~= Enum.UserInputType.MouseButton1 and inputType ~= Enum.UserInputType.Touch then return end
    if drawer then showDrawer(false) end
    gesture = {
        kind = kind, pointer = input, x = geometry.x, y = geometry.y,
        w = geometry.w, h = geometry.h, start = input.Position,
    }
end

titleGrip.InputBegan:Connect(function(input) beginGesture("move", input) end)
grip.InputBegan:Connect(function(input) beginGesture("resize", input) end)
listen(Input.InputChanged, function(input)
    local active = gesture
    if not active then return end
    if active.pointer.UserInputType == Enum.UserInputType.Touch then
        if input ~= active.pointer then return end
    elseif input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
    local dx, dy = input.Position.X-active.start.X, input.Position.Y-active.start.Y
    if active.kind == "move" then
        placeWindow(active.x+dx, active.y+dy, true)
    else
        local view, g = screen.AbsoluteSize, geometry
        local maxW = math.max(1, view.X-g.margin-active.x)
        local maxH = math.max(1, view.Y-g.margin-active.y)
        g.width = math.clamp(math.round(active.w+dx), math.min(304, maxW), maxW)
        g.height = math.clamp(math.round(active.h+dy), math.min(254, maxH), maxH)
        layout(active.x, active.y)
    end
end)
listen(Input.InputEnded, function(input)
    if gesture and (input == gesture.pointer or
        (gesture.pointer.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1)) then
        finishGesture()
    end
end)
listen(Input.WindowFocusReleased, finishGesture)
listen(screen:GetPropertyChangedSignal("AbsoluteSize"), function()
    finishGesture()
    layout()
end)

local function closePanel()
    endPreview()
    finishGesture()
    showDrawer(false)
    stopSlide()
    window.Visible, dim.Visible, toast.Visible = false, false, false
    updateLaunch()
end

openPanel = function(id)
    endPreview()
    dim.Visible, window.Visible = true, true
    layout()
    selectPage(id or currentPage, false)
    refresh()
    updateLaunch()
end

for id, item in pairs(navButtons) do
    item.Activated:Connect(function()
        selectPage(id, true)
        refresh()
    end)
end
sections.Activated:Connect(function() showDrawer(not drawer) end)
sheetShade.Activated:Connect(function() showDrawer(false) end)
close.Activated:Connect(closePanel)
dim.Activated:Connect(closePanel)
launch.Activated:Connect(function() openPanel(currentPage) end)
empty.Activated:Connect(function() selectPage("settings", true); refresh() end)
hero.Activated:Connect(function() selectPage("scene", true); refresh() end)
resetSize.Activated:Connect(function()
    finishGesture()
    geometry.width, geometry.height = 800, 548
    geometry.ax, geometry.ay = 0.5, 0.5
    layout()
    writeGeometry()
end)
listen(Input.InputBegan, function(input, consumed)
    if consumed or input.KeyCode ~= Enum.KeyCode.Escape then return end
    if previewing then openPanel("scene"); return end
    if not window.Visible then return end
    if drawer then showDrawer(false) else closePanel() end
end)

-- Добавляем только собственные карточки в существующие страницы версии 2.8.
-- Обе точки входа и отдельное окно читают одни и те же настройки.
local function removeMount(id)
    local mount = mounts[id]
    if not mount then return end
    mounts[id] = nil
    if mount.sizeSignal then mount.sizeSignal:Disconnect() end
    mount.card:Destroy()
end

local function mountPage(id, page)
    if mounts[id] and mounts[id].page == page then return end
    removeMount(id)
    local card = frame(page, "TimkaVisual29_" .. id, UDim2.new(1, -4, 0, 56), clear, colors.rail)
    card.LayoutOrder = -29
    round(card, 11)
    outline(card, colors.line, 0.40)
    local mount = {card = card, page = page}
    mounts[id] = mount
    if id == "home" then
        local link = button(card, "OpenFavorites", "", UDim2.new(1, -12, 0, 44), point(6, 4))
        link.TextColor3 = colors.cyan
        link.TextXAlignment = Enum.TextXAlignment.Left
        pad(link, 6, 0, 0, 0)
        link.Activated:Connect(function() openPanel("home") end)
        local rows = frame(card, "Favorites", UDim2.new(1, -12, 1, -56), point(6, 49))
        stack(rows, 4)
        local views = {}
        for _, control in ipairs(controls) do rowControl(rows, control.id, 0, true, views) end
        mount.update = function()
            local roomy = page.AbsoluteSize.X >= 290
            rows.Visible = roomy and #state.pins > 0
            card.Size = UDim2.new(1, -4, 0, rows.Visible and 53+54*#state.pins or 53)
            link.Text = "Избранное  " .. #state.pins .. "/4   ›"
            for _, update in ipairs(views) do update() end
        end
        mount.sizeSignal = page:GetPropertyChangedSignal("AbsoluteSize"):Connect(mount.update)
    else
        local link = button(card, "OpenPalettes", "", UDim2.new(1, -8, 1, -8), point(4, 4))
        local paint = landscape(link, lookById[state.look], false)
        local title = label(link, "Title", "", UDim2.new(1, -20, 1, 0), point(10, 0), 14, white, bold)
        title.ZIndex = 3
        link.Activated:Connect(function() openPanel("scene") end)
        local last
        mount.update = function()
            if last ~= state.look then
                last = state.look
                local look = lookById[last]
                title.Text = "Палитры  ›  " .. look.title
                paint(look)
            end
        end
    end
    mount.update()
    updateLaunch()
end

local function disconnectHost()
    if hostSignal then hostSignal:Disconnect(); hostSignal = nil end
    if removingSignal then removingSignal:Disconnect(); removingSignal = nil end
    if enabledSignal then enabledSignal:Disconnect(); enabledSignal = nil end
    restoreHost()
    host = nil
    removeMount("home")
    removeMount("scene")
    updateLaunch()
end

local function connectHost(candidate)
    if not alive or candidate.Parent ~= playerGui or candidate == host then return end
    if candidate.Name ~= "CompactMenu" or not candidate:IsA("ScreenGui") then return end
    disconnectHost()
    host = candidate
    enabledSignal = candidate:GetPropertyChangedSignal("Enabled"):Connect(updateLaunch)
    local function inspect(object)
        if not alive or host ~= candidate then return end
        local id
        if object.Name == "Page_home" then id = "home"
        elseif object.Name == "Page_visuals" then id = "scene"
        else return end
        if object:IsA("ScrollingFrame") and object:FindFirstAncestor("NeonMainWindow") and object:IsDescendantOf(candidate) then
            mountPage(id, object)
        end
    end
    -- Несколько частей 2.8 могут создать окно позже этого скрипта.
    hostSignal = candidate.DescendantAdded:Connect(inspect)
    removingSignal = candidate.DescendantRemoving:Connect(function(object)
        for id, mount in pairs(mounts) do
            if object == mount.page then
                -- Не изменяем дерево из обработчика DescendantRemoving.
                task.defer(function()
                    if alive and mounts[id] == mount then
                        removeMount(id)
                        updateLaunch()
                    end
                end)
            end
        end
    end)
    local main = candidate:FindFirstChild("NeonMainWindow")
    if main then
        for _, name in ipairs({"Page_home", "Page_visuals"}) do
            local page = main:FindFirstChild(name, true)
            if page then inspect(page) end
        end
    end
end

listen(playerGui.ChildAdded, connectHost)
listen(playerGui.ChildRemoved, function(child)
    if child == host then disconnectHost() end
end)

local function cleanup()
    if not alive then return end
    alive = false
    endPreview()
    finishGesture()
    stopSlide()
    disconnectHost()
    if fpsConnection then fpsConnection:Disconnect(); fpsConnection = nil end
    for _, connection in ipairs(globalConnections) do connection:Disconnect() end
    table.clear(globalConnections)
    grade:Destroy()
    bloomEffect:Destroy()
end
listen(gui.Destroying, cleanup)
listen(script.Destroying, function()
    cleanup()
    gui:Destroy()
end)

updateEffects()
updateFPS()
selectPage("home", false)
refresh()
layout()
updateLaunch()
local existing = playerGui:FindFirstChild("CompactMenu")
if existing then connectHost(existing) end
