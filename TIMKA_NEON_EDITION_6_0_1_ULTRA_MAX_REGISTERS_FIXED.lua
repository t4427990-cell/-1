-- TIMKA NEON EDITION 6.0.1 ULTRA MAX — MODULAR REBUILD / 2026-12-11
-- All 30 function modules retained byte-for-byte from FIXED_FULL.
-- Runtime is rebuilt to report compilation and initialization failures on screen.
-- This is NOT a bypass of Roblox server security or an automatic server installation.
-- Independent first-stage interface. Only the small loader is parsed as Luau code.
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local client = Players.LocalPlayer
if not client and not RunService:IsServer() then
    local n = 0
    while n < 12 and not Players.LocalPlayer do
        task.wait(.25)
        n += .25
    end
    client = Players.LocalPlayer
end
local bootScreen
local bootStatus
local bootDetails
local bootStart = os.clock()
local messages = {}
local function stage(message, details, failure)
    local label = tostring(message)
    messages[#messages+1] = label
    if #messages > 20 then table.remove(messages,1) end
    print("[TIMKA REBUILD] "..label)
    if bootStatus and bootStatus.Parent then
        bootStatus.Text = label
        bootStatus.TextColor3 = failure and Color3.fromRGB(255,128,134) or Color3.fromRGB(239,201,125)
    end
    if bootDetails and bootDetails.Parent then
        bootDetails.Text = tostring(details or "")
    end
    if failure then warn("[TIMKA REBUILD / ERROR] "..label.." : "..tostring(details)) end
end
local function initializeBoot()
    if RunService:IsServer() then return end
    local pg = client and client:WaitForChild("PlayerGui",20)
    if not pg then warn("[TIMKA REBUILD] Нет PlayerGui"); return end
    local old = pg:FindFirstChild("TIMKA_REBUILD_STATUS")
    if old then old:Destroy() end
    local screen = Instance.new("ScreenGui")
    screen.Name = "TIMKA_REBUILD_STATUS"
    screen.ResetOnSpawn = false
    screen.DisplayOrder = 100000
    screen.IgnoreGuiInset = false
    local frame = Instance.new("Frame")
    frame.Name = "StatusPanel"
    frame.Size = UDim2.new(.92,0,0,158)
    frame.AnchorPoint = Vector2.new(.5,0)
    frame.Position = UDim2.new(.5,0,.06,0)
    frame.BackgroundColor3 = Color3.fromRGB(19,18,24)
    frame.BorderSizePixel = 0
    frame.Parent = screen
    local rounded = Instance.new("UICorner")
    rounded.CornerRadius = UDim.new(0,12)
    rounded.Parent = frame
    local border = Instance.new("UIStroke")
    border.Color = Color3.fromRGB(219,180,99)
    border.Thickness = 1
    border.Transparency = .15
    border.Parent = frame
    local head = Instance.new("TextLabel")
    head.BackgroundTransparency = 1
    head.Font = Enum.Font.GothamBold
    head.TextColor3 = Color3.fromRGB(248,218,156)
    head.TextSize = 15
    head.TextXAlignment = Enum.TextXAlignment.Left
    head.Text = "TIMKA 6.0.1 ULTRA MAX / REBUILD"
    head.Position = UDim2.fromOffset(13,10)
    head.Size = UDim2.new(1,-26,0,25)
    head.Parent = frame
    local state = Instance.new("TextLabel")
    state.BackgroundTransparency = 1
    state.Font = Enum.Font.GothamBold
    state.TextColor3 = Color3.fromRGB(239,201,125)
    state.TextSize = 14
    state.TextWrapped = true
    state.TextXAlignment = Enum.TextXAlignment.Left
    state.Text = "Подготовка ..."
    state.Position = UDim2.fromOffset(13,38)
    state.Size = UDim2.new(1,-26,0,35)
    state.Parent = frame
    local details = Instance.new("TextLabel")
    details.BackgroundTransparency = 1
    details.Font = Enum.Font.Gotham
    details.TextColor3 = Color3.fromRGB(230,230,234)
    details.TextSize = 12
    details.TextWrapped = true
    details.TextXAlignment = Enum.TextXAlignment.Left
    details.TextYAlignment = Enum.TextYAlignment.Top
    details.Text = "Подробная ошибка появится здесь, если запуск остановится."
    details.Position = UDim2.fromOffset(13,77)
    details.Size = UDim2.new(1,-26,1,-80)
    details.Parent = frame
    local dismiss = Instance.new("TextButton")
    dismiss.Name = "CloseDiagnostics"
    dismiss.Text = "×"
    dismiss.Font = Enum.Font.GothamBold
    dismiss.TextSize = 16
    dismiss.TextColor3 = Color3.fromRGB(252,236,190)
    dismiss.Size = UDim2.fromOffset(26,26)
    dismiss.Position = UDim2.new(1,-34,0,5)
    dismiss.BackgroundTransparency = .4
    dismiss.BackgroundColor3 = Color3.fromRGB(86,61,42)
    dismiss.Parent = frame
    dismiss.Activated:Connect(function() screen:Destroy() end)
    screen.Parent = pg
    bootScreen, bootStatus, bootDetails = screen, state, details
end
pcall(initializeBoot)
stage("Загрузчик запущен", "Проверка среды и подготовка 30 модулей.")
local function failure(where, problem)
    stage("Ошибка: "..tostring(where), tostring(problem):sub(1,1800), true)
end
local compiler = loadstring
if type(compiler) ~= "function" then
    failure("нет динамического компилятора", "Этот экзекьютор не предоставляет loadstring. Попробуй второй файл с пометкой NATIVE, он не требует loadstring.")
    return
end
local compileOK, compileProbe, probeError = pcall(compiler, "return 2 + 3", "TIMKA_PROBE")
if not compileOK or type(compileProbe)~="function" then
    failure("loadstring недоступен", tostring(probeError or compileProbe)..". Используй файл NATIVE.")
    return
end
local probeOK, probeValue=pcall(compileProbe)
if not probeOK or probeValue~=5 then
    failure("тест компилятора", probeValue)
    return
end
stage("Компилятор работает", "Модули теперь компилируются по отдельности.")

local sources = {
    {name="premiumSchema", source=[===========[
function Bundle.premiumSchema()
    local schema = {
        maxBytes=8192,
        presetOrder={"real", "reflections", "cinema", "rain", "night"},
        tierNames={"Low", "Medium", "High", "Ultra"},
        flags={materials=true, water=true, atmosphere=true, cinema=true, shadows=true, keepTime=false, autofocus=false},
        ranges={
            time={0, 23.99}, light={.2, 4}, exposure={-1.25, 1.25}, temperature={-1, 1}, softness={0, 1},
            diffuse={0, 1}, specular={0, 1}, density={0, .65}, haze={0, 3}, glare={0, 1}, bloom={0, .7}, rays={0, .4},
            dof={0, .7}, focus={5, 160}, focusRadius={3, 100}, contrast={-.3, .3}, saturation={-.5, .3}, wet={0, 1},
            rain={0, 1}, reflect={0, 1}, clarity={0, 1}, wave={0, 1}, waveSpeed={0, 30}, material={0, 1}, neon={0, 1},
        },
    }
    schema.shortcutDefaults = {next="J", compare="K", toggle="L", enabled=true}
    schema.shortcutOrder = {"next", "compare", "toggle"}
    function schema.cleanShortcuts(raw)
        if type(raw) ~= "table" or type(raw.enabled) ~= "boolean" then return nil end
        local result = {enabled=raw.enabled}
        local assigned = {}
        for _, name in ipairs(schema.shortcutOrder) do
            local value = raw[name]
            if type(value) ~= "string" or #value ~= 1 or not value:match("^[A-Z]$") or assigned[value] then return nil end
            result[name], assigned[value] = value, true
        end
        return result
    end
    local function bounded(value, a, b)
        return type(value) == "number" and value == value and value >= a and value <= b
    end
    local function cleanSlot(raw)
        if type(raw) ~= "table" or not table.find(schema.presetOrder, raw.base)
            or type(raw.values) ~= "table" or type(raw.flags) ~= "table"
            or not bounded(raw.intensity, 0, 1)
            or (raw.quality ~= "Auto" and not table.find(schema.tierNames, raw.quality)) then return nil end
        local values, flags = {}, {}
        for key, range in pairs(schema.ranges) do
            local value = raw.values[key]
            if not bounded(value, range[1], range[2]) then return nil end
            values[key] = value
        end
        for key in pairs(schema.flags) do
            local value = raw.flags[key]
            if type(value) ~= "boolean" then return nil end
            flags[key] = value
        end
        return {base=raw.base, values=values, flags=flags, intensity=raw.intensity, quality=raw.quality}
    end
    function schema.clean(raw, strict)
        local result = {version=1, selected=1, slots={}}
        if type(raw) ~= "table" or raw.version ~= 1 or type(raw.slots) ~= "table" then
            if strict then return nil, "Формат файла пресетов S++ версии 1" end
            return result
        end
        local selectionValid = bounded(raw.selected, 1, 3) and raw.selected == math.floor(raw.selected)
        if selectionValid then result.selected = raw.selected
        elseif strict then return nil, "Номер слота должен быть от 1 до 3" end
        if strict then
            for key in pairs(raw.slots) do
                if key ~= "slot1" and key ~= "slot2" and key ~= "slot3" then return nil, "Неизвестный слот" end
            end
        end
        for i = 1, 3 do
            local key = "slot" .. i
            local slot = raw.slots[key]
            if slot ~= nil then
                result.slots[key] = cleanSlot(slot)
                if strict and result.slots[key] == nil then return nil, "Ошибка данных в слоте " .. i end
            end
        end
        if raw.shortcuts ~= nil then
            result.shortcuts = schema.cleanShortcuts(raw.shortcuts)
            if strict and not result.shortcuts then return nil, "Горячие клавиши должны быть разными буквами A–Z" end
        end
        return result
    end
    return schema
end

-- Проверяем исходные URI карт. Roblox сам загружает производные наборы PBR для рендера.
]===========]},
    {name="premiumResources", source=[===========[
function Bundle.premiumResources(c)
    local ContentProvider = game:GetService("ContentProvider")
    local Storage = game:GetService("ReplicatedStorage")
    local resources = {}
    local fields = {"ColorMap", "NormalMap", "RoughnessMap", "MetalnessMap"}
    local statuses,queue,jobs,listeners = {},{},{},{}
    local head, tail, workers, count = 1, 0, 0, 0
    local alive, pumpQueued, nextEviction = true, false, 0
    local cacheLimit, cacheLifetime, maxRetention, evictionInterval = 192,20,40,.35
    local waiting,waitingIds = {},{}
    local firstWaiting,lastWaiting,waitingCount = 1,1,0
    local capacityTimer,capacityDue
    local drainWaiting

    local function notify(reason)
        if c.changed then c.changed(reason) end
        for _, callback in pairs(listeners) do callback(reason) end
    end

    local function cancelCapacity()
        if capacityTimer then pcall(task.cancel,capacityTimer); capacityTimer = nil end
        capacityDue = nil
    end

    local function scheduleCapacity(due)
        if not alive or not due or waitingCount == 0 then return end
        if capacityDue and capacityDue <= due then return end
        cancelCapacity()
        capacityDue = due
        capacityTimer = task.delay(math.max(.01,due-os.clock()),function()
            capacityTimer,capacityDue = nil,nil
            if alive then drainWaiting() end
        end)
    end

    local function normalize(value)
        if type(value) ~= "string" then return nil end
        local id = value:match("^rbxassetid://([1-9]%d*)$") or value:match("^https?://www%.roblox%.com/asset/%?id=([1-9]%d*)$")
        if id and #id <= 20 then return "rbxassetid://" .. id end
        if value:match("^rbxasset://[%w%._/%-]+$") then return value end
        return nil
    end

    local pump
    local function expires(item)
        -- Repeated reads must not prevent admission when every cached URI is in use.
        return math.min(item.used+cacheLifetime,item.added+maxRetention)
    end
    local function schedule()
        if not alive or pumpQueued or workers >= 3 or head > tail then return end
        pumpQueued = true
        task.defer(function() pumpQueued = false; pump() end)
    end
    local function finish(item, job, state, cancelThread)
        if jobs[item] ~= job then return end
        jobs[item] = nil
        workers -= 1
        if job.timeout then pcall(task.cancel, job.timeout) end
        if cancelThread and job.thread then pcall(task.cancel, job.thread) end
        if job.probe then job.probe:Destroy() end
        if alive and statuses[item.id] == item then
            item.state = state
            notify()
        end
        schedule()
        if alive and waitingCount > 0 then
            scheduleCapacity(math.max(os.clock(),nextEviction,expires(item)))
        end
    end
    pump = function()
        while alive and workers < 3 and head <= tail do
            local item = queue[head]
            queue[head] = nil
            head += 1
            workers += 1
            local job = {}
            jobs[item] = job
            job.timeout = task.delay(20, function()
                job.timeout = nil
                finish(item, job, "missing", true)
            end)
            job.thread = task.spawn(function()
                local result = "missing"
                local ok = pcall(function()
                    local probe = Instance.new("Decal")
                    job.probe = probe
                    probe.Texture = item.id
                    ContentProvider:PreloadAsync({probe}, function(_, fetchStatus)
                        if fetchStatus == Enum.AssetFetchStatus.Success then result = "ready" end
                    end)
                end)
                finish(item, job, ok and result or "missing", false)
            end)
        end
        if head > tail then head, tail = 1, 0 end
    end

    local function makeSpace(now)
        if count < cacheLimit then return true end
        local oldest, earliest
        for _, item in pairs(statuses) do
            if item.state ~= "pending" then
                local expiry = expires(item)
                if not earliest or expiry < earliest or (expiry == earliest and item.used < oldest.used) then
                    oldest,earliest = item,expiry
                end
            end
        end
        if not oldest then return false,nil end -- The next completed load will wake the queue.
        local due = math.max(nextEviction,earliest)
        if due > now then return false,due end
        statuses[oldest.id] = nil
        count -= 1
        nextEviction = now+evictionInterval
        return true
    end

    local function enqueue(id,now)
        local item = {id=id,state="pending",used=now,added=now}
        statuses[id] = item
        count += 1
        tail += 1
        queue[tail] = item
        schedule()
    end

    local function alreadyLoaded(id)
        -- A completed URI can outlive our Lua metadata in the engine's asset cache.
        local ok,status = pcall(function() return ContentProvider:GetAssetFetchStatus(id) end)
        return ok and status == Enum.AssetFetchStatus.Success
    end

    drainWaiting = function()
        if not alive then return end
        local changed = false
        local now = os.clock()
        while waitingCount > 0 do
            local id = waiting[firstWaiting]
            local loaded = alreadyLoaded(id)
            if not loaded then
                local allowed,due = makeSpace(now)
                if not allowed then
                    scheduleCapacity(due)
                    break
                end
            end
            waiting[firstWaiting],waitingIds[id] = nil,nil
            firstWaiting = firstWaiting % cacheLimit + 1
            waitingCount -= 1
            if not loaded then enqueue(id,now) end
            changed = true
        end
        if waitingCount == 0 then cancelCapacity() end
        if changed then notify("capacity") end
    end

    local function checkAsset(id)
        if not alive then return "unverified" end
        local now = os.clock()
        local item = statuses[id]
        if item then
            item.used = now
            return item.state
        end
        if waitingIds[id] then return "unverified",true end
        if alreadyLoaded(id) then return "ready" end
        if waitingCount == 0 then
            local allowed,due = makeSpace(now)
            if allowed then
                enqueue(id,now)
                return "pending"
            end
            waiting[lastWaiting],waitingIds[id] = id,true
            lastWaiting = lastWaiting % cacheLimit + 1
            waitingCount = 1
            scheduleCapacity(due)
        elseif waitingCount < cacheLimit then
            waiting[lastWaiting],waitingIds[id] = id,true
            lastWaiting = lastWaiting % cacheLimit + 1
            waitingCount += 1
        end
        return "unverified",true
    end

    function resources.root() return Storage:FindFirstChild("TimkaVizualAssets") end

    function resources.subscribe(callback)
        local token = {}
        if alive then listeners[token] = callback end
        return function() listeners[token] = nil end
    end

    function resources.inspect(instance)
        local state, issue = "ready", nil
        local constrained = false
        for _, field in ipairs(fields) do
            local metadata = instance:GetAttribute("Timka" .. field)
            local expected = normalize(metadata)
            local readable, value = pcall(function() return instance[field] end)
            local actual = readable and normalize(value)
            if (metadata ~= nil and not expected) or (readable and type(value) == "string" and not actual)
                or (actual and expected and actual ~= expected) then
                return "missing", field
            end
            local id = actual or expected
            if not id then
                state, issue = "unverified", field
            else
                local check, capacity = checkAsset(id)
                constrained = constrained or capacity == true
                if check == "missing" then return check, field, constrained end
                if check == "unverified" then state, issue = check, field end
                if check == "pending" and state == "ready" then state, issue = check, field end
            end
        end
        return state, issue, constrained
    end

    function resources.texture(attribute)
        local root = resources.root()
        local id = root and normalize(root:GetAttribute(attribute))
        if not id then return nil, "missing" end
        return id, checkAsset(id)
    end

    function resources.rain() return resources.texture("TimkaRainTexture") end

    function resources.ready(attribute)
        local id, status = resources.texture(attribute)
        return status == "ready" and id or nil
    end

    function resources.retry()
        for id, item in pairs(statuses) do
            if item.state == "missing" then statuses[id] = nil; count -= 1 end
        end
        scheduleCapacity(os.clock())
    end

    c.cleanup(function()
        alive = false
        cancelCapacity()
        for item, job in pairs(jobs) do finish(item, job, "missing", true) end
        table.clear(waiting)
        table.clear(waitingIds)
        table.clear(listeners)
        waitingCount = 0
        table.clear(queue)
        table.clear(statuses)
        head, tail, count = 1, 0, 0
    end)
    return resources
end

-- Реестр и очереди связаны отдельными указателями. Обход видит только живые записи.
]===========]},
    {name="premiumPartWork", source=[===========[
function Bundle.premiumPartWork(prioritize)
    local q = {remaining=0, pending=0}
    local fast: {first: any, last: any} = {first=nil, last=nil}
    local slow: {first: any, last: any} = {first=nil, last=nil}
    local first, last, cursor
    local liveCount, sequence, fence = 0, 0, 0
    local requested, scanning, fastStreak = 0, 0, 0

    local function detach(record)
        local lane = record.lane
        if not lane then return end
        if record.prev then record.prev.next = record.next else lane.first = record.next end
        if record.next then record.next.prev = record.prev else lane.last = record.prev end
        record.lane, record.prev, record.next = nil, nil, nil
        q.pending -= 1
    end
    function q.push(record, immediate)
        if not record.sequence then return end
        local lane = (immediate or prioritize(record.part)) and fast or slow
        if record.lane == fast or record.lane == lane then return end
        detach(record)
        record.lane, record.prev = lane, lane.last
        if lane.last then lane.last.next = record else lane.first = record end
        lane.last = record
        q.pending += 1
    end
    function q.add(record, enqueue)
        if record.sequence then return end
        sequence += 1
        liveCount += 1
        record.sequence, record.rosterPrev, record.rosterNext = sequence, last, nil
        record.visited, record.serviced = 0, 0
        if last then last.rosterNext = record else first = record end
        last = record
        if enqueue ~= false then q.push(record, false) end
    end
    function q.remove(record)
        if not record.sequence then return end
        detach(record)
        if cursor == record then cursor = record.rosterNext end
        if q.remaining > 0 and record.sequence <= fence and record.visited ~= scanning then
            q.remaining -= 1
        end
        if record.rosterPrev then record.rosterPrev.rosterNext = record.rosterNext else first = record.rosterNext end
        if record.rosterNext then record.rosterNext.rosterPrev = record.rosterPrev else last = record.rosterPrev end
        record.sequence, record.rosterPrev, record.rosterNext = nil, nil, nil
        liveCount -= 1
        if liveCount == 0 then cursor, scanning, fastStreak = nil, requested, 0 end
    end
    function q.sweep() requested += 1 end
    function q.unschedule()
        while fast.first do detach(fast.first) end
        while slow.first do detach(slow.first) end
        cursor, scanning, q.remaining, fastStreak = nil, requested, 0, 0
    end
    function q.discover(budget)
        if q.remaining == 0 and requested ~= scanning then
            scanning, fence, cursor, q.remaining = requested, sequence, first, liveCount
        end
        for _ = 1, math.min(budget, q.remaining) do
            local record = cursor
            cursor = record.rosterNext
            record.visited = scanning
            q.remaining -= 1
            if record.serviced < scanning then q.push(record, false) end
        end
        if q.remaining == 0 then cursor = nil end
    end
    function q.pop(fair)
        local record = ((fair or fastStreak >= 3) and slow.first) or fast.first or slow.first
        if not record then return nil end
        fastStreak = record.lane == fast and slow.first and fastStreak + 1 or 0
        detach(record)
        record.serviced = requested
        return record
    end
    return q
end

-- Snow is an explicit choice. Fog can be blended into either graphics controller.
]===========]},
    {name="premiumWeatherPolicy", source=[===========[
function Bundle.premiumWeatherPolicy(owner, mode)
    local legacyAllowed = owner == "legacy" or owner == "shared"
    return legacyAllowed and (mode == "rain" or mode == "heavy" or mode == "storm" or mode == "snow"),
        ((owner == "shared" or owner == "rain") and mode == "fog") or (owner == "shared" and mode == "storm"),
        owner == "legacy" and mode == "storm"
end

-- Cloud cover and haze are distinct layers. A local Atmosphere supplies aerial perspective,
-- while one Clouds instance under Terrain shapes the backdrop without a custom skybox.
]===========]},
    {name="visualProduction", source=[===========[
function Bundle.visualProduction()
    local rgb = Color3.fromRGB
    local production = {}
    local function clouds(cover, density, color)
        return {Cover=cover, Density=density, Color=color}
    end
    local function shot(cover, mass, cloudColor, air, fill, silhouette, highlights, lens)
        return {clouds=clouds(cover,mass,cloudColor), air=air, fill=fill, shadow=silhouette,
            highlights=highlights, lens=lens}
    end
    -- air: Density, Haze, Glare, Offset. Highlights: ray intensity/spread, Bloom threshold/size.
    -- lens: near/far intensity, focal distance, band in focus. Fill: sky and interior.
    production.legacy = {
        real     = shot(.31,.41,rgb(242,247,255), {.205,.48,.083,.15},{.55,.86},.47,{.073,.63,1.74,20},{0,.055,90,64}),
        cinema   = shot(.49,.53,rgb(244,210,177), {.273,1.24,.19,.085},{.39,.79},.69,{.136,.76,1.63,24},{.055,.23,54,30}),
        neon     = shot(.63,.33,rgb(107,107,153), {.29,1.35,0,.03},{.33,.96},.48,{0,.52,1.28,30},{.012,.11,51,38}),
        galaxy   = shot(.09,.24,rgb(101,111,172), {.15,.64,0,.22},{.34,.62},.73,{0,.52,1.45,25},{0,.02,110,85}),
        anime    = shot(.56,.66,rgb(255,249,241), {.18,.52,.11,.22},{.65,.55},.18,{.065,.46,1.64,16},{0,.015,90,73}),
        winter   = shot(.86,.43,rgb(217,230,242), {.324,1.37,.016,.07},{.76,.62},.89,{.016,.71,1.83,20},{0,.06,73,54}),
        sunset   = shot(.42,.54,rgb(250,177,128), {.272,1.18,.215,.099},{.41,.74},.67,{.152,.87,1.68,25},{.025,.115,73,45}),
        night    = shot(.31,.33,rgb(127,151,192), {.233,.81,0,.125},{.26,.79},.57,{0,.61,1.55,19},{0,.055,78,59}),
        vivid    = shot(.27,.60,rgb(249,250,231), {.149,.31,.17,.27},{.62,.75},.27,{.09,.52,1.70,21},{0,.025,86,71}),
        tropical = shot(.47,.66,rgb(250,248,223), {.24,.80,.19,.16},{.58,.91},.53,{.117,.72,1.72,24},{0,.05,87,64}),
        vhs      = shot(.69,.31,rgb(215,187,190), {.27,1.02,.04,.14},{.52,.38},.78,{.038,.76,1.58,18},{.02,.065,49,41}),
        dream    = shot(.70,.40,rgb(234,216,248), {.31,1.50,.24,.13},{.74,.44},.92,{.117,.92,1.52,35},{.065,.15,60,40}),
        photo    = shot(.43,.25,rgb(241,244,249), {.19,.45,.06,.22},{.49,.77},.38,{.043,.55,1.83,18},{.07,.22,46,22}),
        unreal   = shot(.41,.70,rgb(237,236,219), {.25,.85,.23,.09},{.43,.93},.51,{.124,.71,1.65,26},{.015,.09,76,51}),
        aurora   = shot(.13,.25,rgb(137,160,197), {.18,.56,0,.14},{.38,.69},.60,{0,.63,1.50,26},{0,.035,106,82}),
        sakura   = shot(.64,.37,rgb(251,218,222), {.24,1.12,.13,.15},{.60,.53},.83,{.105,.82,1.62,25},{.06,.15,45,29}),
        blood    = shot(.57,.53,rgb(133,75,82), {.34,1.67,.04,.03},{.24,.80},.32,{.043,.59,1.43,25},{.012,.095,52,36}),
        rain     = shot(.76,.57,rgb(172,186,204), {.329,1.55,.036,.055},{.64,.86},.89,{.032,.71,1.59,21},{0,.10,64,45}),
        ocean    = shot(.33,.56,rgb(231,248,249), {.26,.88,.12,.16},{.57,.97},.57,{.082,.77,1.68,25},{0,.065,105,73}),
        volcano  = shot(.91,.67,rgb(133,111,113), {.37,2,.07,.00},{.28,.74},.84,{.033,.77,1.39,31},{.016,.13,66,47}),
        gold     = shot(.32,.54,rgb(255,213,152), {.22,.92,.28,.13},{.43,.78},.67,{.169,.89,1.71,30},{.018,.12,73,45}),
        crystal  = shot(.25,.32,rgb(227,247,255), {.16,.45,.14,.24},{.67,.96},.35,{.083,.69,1.79,19},{0,.074,69,51}),
        surreal  = shot(.75,.49,rgb(177,211,198), {.31,1.45,.11,.07},{.46,.82},.89,{.073,.85,1.53,28},{.11,.22,36,22}),
        noir     = shot(.57,.28,rgb(186,187,193), {.26,1.14,.20,.08},{.31,.61},.23,{.133,.61,1.59,21},{.045,.16,49,29}),
    }
    production.premium = {
        real={clouds=clouds(.36,.42,rgb(242,248,255)), rays=.62, bloomSize=21, near=.16,
            fill=rgb(17,25,38), offset=.17, twilight=.70, puddle=rgb(187,218,235), signRange=9},
        reflections={clouds=clouds(.43,.64,rgb(237,241,247)), rays=.69, bloomSize=19, near=.12,
            fill=rgb(19,31,53), offset=.23, twilight=.90, puddle=rgb(212,230,242), signRange=10},
        cinema={clouds=clouds(.52,.46,rgb(253,197,158)), rays=.89, bloomSize=28, near=.24,
            fill=rgb(24,36,55), offset=.08, twilight=1.30, puddle=rgb(236,197,157), signRange=11},
        rain={clouds=clouds(.91,.72,rgb(168,185,203)), rays=.75, bloomSize=23, near=.07,
            fill=rgb(31,40,52), offset=.06, twilight=.28, puddle=rgb(171,201,220), signRange=13},
        night={clouds=clouds(.53,.36,rgb(114,132,165)), rays=.68, bloomSize=27, near=.10,
            fill=rgb(26,35,60), offset=.11, twilight=.38, puddle=rgb(153,181,228), signRange=18},
    }
    production.water = {
        tropical={color=rgb(39,146,153),reflect=.48,clarity=.64,wave=.15,speed=9},
        ocean={color=rgb(22,109,139),reflect=.57,clarity=.49,wave=.34,speed=17},
        crystal={color=rgb(61,131,160),reflect=.57,clarity=.67,wave=.09,speed=6},
    }
    production.waterDefault={color=rgb(37,131,152),reflect=.49,clarity=.54,wave=.19,speed=11}

    local function phase(lo,hi,value)
        local x = math.clamp((value-lo)/(hi-lo),0,1)
        return x*x*(3-2*x)
    end
    function production.solar(altitude)
        local day = phase(-.055,.33,altitude)
        local dusk = (1-phase(.026,.40,math.abs(altitude)))*phase(-.24,-.042,altitude)
        local blue = (1-phase(.16,.47,math.abs(altitude)))*(1-phase(-.205,-.025,altitude))
        return day,dusk,blue,1-phase(-.35,-.02,altitude)
    end
    function production.weather(mode, power)
        power = math.clamp(power,0,1)
        if mode == "snow" then
            return clouds(.63+power*.22,.28+power*.29,rgb(220,230,245)), .08+power*.08
        elseif mode == "storm" then
            return clouds(.91+power*.08,.61+power*.26,rgb(124,142,171)), .49+power*.26
        elseif mode == "rain" or mode == "heavy" then
            return clouds(.75+power*.21,.48+power*.27,rgb(166,181,200)), .33+power*.34
        elseif mode == "fog" then
            return clouds(.77,.37,rgb(202,213,225)), .17+power*.13
        end
        return nil,0
    end

    function production.rainPower(configured, mode, intensity)
        if mode == "snow" then return 0 end
        local power = math.clamp(intensity,0,1)
        if mode == "rain" then return math.max(configured,.18+.54*power) end
        if mode == "heavy" or mode == "storm" then return math.max(configured,.52+.48*power) end
        return configured
    end

    function production.rainEmitter(emitter, power, far)
        local amount = math.clamp(power,0,1)
        local width = (far and .18 or .32) + amount*(far and .10 or .17)
        local scatter = far and .06 or .1
        emitter.Drag,emitter.WindAffectsDrag = far and .31 or .18,true
        emitter.Orientation = Enum.ParticleOrientation.VelocityParallel
        emitter.Speed = far and NumberRange.new(23+amount*10,34+amount*14) or NumberRange.new(32+amount*13,43+amount*17)
        emitter.Lifetime = NumberRange.new(far and .62 or .43,far and .84 or .67)
        emitter.Acceleration = Vector3.new(1+amount*6,far and -10 or -18,1+amount*3)
        emitter.SpreadAngle = far and Vector2.new(4,7) or Vector2.new(2,4)
        emitter.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0,width*.86,scatter),NumberSequenceKeypoint.new(1,width*1.17,scatter),
        })
        emitter.Squash = NumberSequence.new(far and .65 or .42)
        emitter.LightInfluence,emitter.LightEmission = far and .82 or .61,far and .005 or .026
        local alpha = far and .66 or (.41-.085*amount)
        emitter.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.12,alpha,.055),
            NumberSequenceKeypoint.new(.55,alpha+.075,.045),NumberSequenceKeypoint.new(.86,alpha+.22),
            NumberSequenceKeypoint.new(1,1),
        })
    end

    function production.signTint(part)
        local authored = part:GetAttribute("TimkaVizualNeonTint")
        if typeof(authored) == "Color3" then return authored end
        local color = part.Color
        local neutral = color.R >= color.B and rgb(252,216,169) or rgb(179,205,251)
        return color:Lerp(neutral,.24)
    end
    function production.signPriority(part,position,direction)
        local delta = part.Position-position
        local distance = delta.Magnitude
        local facing = distance < 1 and 1 or delta:Dot(direction)/distance
        return distance*(1.15-.28*math.clamp(facing,-1,1))
    end

    function production.lightning(age)
        -- Short primary pulse with a slow exposure tail. No repeated hard-white flashes.
        if age >= .93 or age < 0 then return 0 end
        local onset = phase(0,.026,age)
        local pulse = .29*math.exp(-age*10)
        local returnStroke = .067*math.exp(-((age-.175)/.068)^2)
        return onset*(pulse+returnStroke+.079*math.exp(-age*4.8))
    end

    return production
end

-- Optional authored Beam templates provide shafts with real placement and depth occlusion.
-- The visual controller clones only nearby templates and never alters the source.
]===========]},
    {name="sunShafts", source=[===========[
function Bundle.sunShafts()
    local Collection = game:GetService("CollectionService")
    local World = game:GetService("Workspace")
    local Lighting = game:GetService("Lighting")
    local tag = "TimkaVizualSunShaft"
    local pool, candidates, indexed, connections = {},{},{},{}
    local groups,firstBySource,beamWatches,worldConnections = {},{},{},{}
    local scan
    local age, cursor = 0,1
    local shafts = {}
    local function drop(source)
        local entry = pool[source]
        if not entry then return end
        pool[source] = nil
        entry.moved:Disconnect()
        entry.beam:Destroy()
    end
    local function clearIndex()
        for _, connection in ipairs(worldConnections) do connection:Disconnect() end
        for _, connection in pairs(beamWatches) do connection:Disconnect() end
        table.clear(worldConnections)
        table.clear(beamWatches)
        table.clear(groups)
        table.clear(firstBySource)
        scan = nil
    end
    function shafts:clear()
        for source in pairs(pool) do drop(source) end
        for _, connection in ipairs(connections) do connection:Disconnect() end
        table.clear(connections)
        table.clear(candidates)
        table.clear(indexed)
        clearIndex()
        age,cursor = 0,1
    end
    local function removeGroup(source)
        local first = firstBySource[source]
        if first then
            local row = groups[first]
            row[source] = nil
            if not next(row) then groups[first] = nil end
            firstBySource[source] = nil
        end
    end
    local function matches(first,last,other)
        return (other.Attachment0 == first and other.Attachment1 == last)
            or (other.Attachment0 == last and other.Attachment1 == first)
    end
    local function conflicts(group,first,last)
        if not group then return false end
        for other in pairs(group) do
            if other.Enabled and other:IsDescendantOf(World) and matches(first,last,other) then return true end
        end
        return false
    end
    local function hasAuthoredShaft(first,last)
        return conflicts(groups[first],first,last) or conflicts(groups[last],first,last)
    end
    local function syncGroup(beam)
        removeGroup(beam)
        local first,last = beam.Attachment0,beam.Attachment1
        if not beam.Enabled or not first or not last or not beam:IsDescendantOf(World) then return end
        local group = groups[first] or {}
        groups[first],firstBySource[beam],group[beam] = group,first,true
        for source in pairs(pool) do
            if matches(first,last,source) then drop(source) end
        end
    end
    local function watchBeam(beam)
        if beamWatches[beam] or not beam:IsA("Beam") or beam:GetAttribute("TimkaVizualOwned")
            or not beam:IsDescendantOf(World) then return end
        beamWatches[beam] = beam.Changed:Connect(function(key)
            if key ~= "Enabled" and key ~= "Attachment0" and key ~= "Attachment1" then return end
            if key ~= "Enabled" then drop(beam) end
            syncGroup(beam)
        end)
        syncGroup(beam)
    end
    local function beginIndex()
        if worldConnections[1] then return end
        worldConnections[1] = World.DescendantAdded:Connect(watchBeam)
        worldConnections[2] = World.DescendantRemoving:Connect(function(beam)
            local connection = beamWatches[beam]
            if not connection then return end
            connection:Disconnect()
            beamWatches[beam] = nil
            removeGroup(beam)
            local generation = worldConnections[1]
            task.defer(function()
                if worldConnections[1] == generation then watchBeam(beam) end
            end)
        end)
        local children = World:GetChildren()
        scan = {{children=children,next=1,count=#children}}
    end
    local function scanIndex()
        -- Keep a branch at a time; even initial discovery never snapshots the whole map.
        local deadline = os.clock()+.0015
        for work = 1,192 do
            local depth = #scan
            if depth == 0 then return true end
            local branch = scan[depth]
            local index = branch.next
            if index > branch.count then
                scan[depth] = nil
            else
                local node = branch.children[index]
                branch.children[index],branch.next = nil,index+1
                if node:IsDescendantOf(World) then
                    watchBeam(node)
                    local children = node:GetChildren()
                    if #children > 0 then scan[depth+1] = {children=children,next=1,count=#children} end
                end
            end
            if work%16 == 0 and os.clock() >= deadline then break end
        end
        return #scan == 0
    end
    local function register(source)
        if not source:IsA("Beam") or indexed[source] or source:GetAttribute("TimkaVizualOwned") then return end
        candidates[#candidates+1] = source
        indexed[source] = #candidates
    end
    local function unregister(source)
        drop(source)
        local index = indexed[source]
        if not index then return end
        local last = #candidates
        if index < last then
            local moved = candidates[last]
            candidates[index],indexed[moved] = moved,index
            if index < cursor and last >= cursor then cursor = index end
        end
        candidates[last],indexed[source] = nil,nil
    end
    local function bind()
        if connections[1] then return end
        connections[1] = Collection:GetInstanceAddedSignal(tag):Connect(register)
        connections[2] = Collection:GetInstanceRemovedSignal(tag):Connect(unregister)
        for _, source in ipairs(Collection:GetTagged(tag)) do register(source) end
    end
    local function activate(source,cap)
        local beam = Instance.new("Beam")
        beam.Name = "TimkaLocalSunShaft"
        beam:SetAttribute("TimkaVizualOwned",true)
        beam.FaceCamera,beam.LightInfluence,beam.LightEmission = true,.18,.46
        beam.Segments = cap >= 4 and 8 or 5
        beam.Enabled = false
        beam.Parent = source.Parent
        pool[source] = {
            beam=beam,opacity=0,
            moved=source.AncestryChanged:Connect(function()
                if source:IsDescendantOf(World) then beam.Parent = source.Parent else drop(source) end
            end),
        }
    end
    function shafts:step(dt,camera,cap,intensity,tint)
        if not camera or intensity <= .001 or cap <= 0 then
            if connections[1] then self:clear() end
            return
        end
        bind()
        if #candidates == 0 then
            if worldConnections[1] then clearIndex() end
            age = 0
            return
        end
        beginIndex()
        if scan then
            if not scanIndex() then return end
            scan = nil
        end
        age += dt
        if age < .24 then return end
        local elapsed = math.min(age,.35)
        age = 0
        local sunHeight = Lighting:GetSunDirection().Y
        local elevation = math.clamp((sunHeight+.072)/.19,0,1)
        local power = elevation*elevation*(3-2*elevation)*math.min(1,intensity*5)
        local position = camera.CFrame.Position
        local radius = cap >= 4 and 118 or 75
        local function usable(source)
            local first,last = source.Attachment0,source.Attachment1
            if source.Enabled or not source:IsDescendantOf(World) or not first or not last or first == last
                or not first:IsDescendantOf(World) or not last:IsDescendantOf(World) then return nil end
            local a,b = first.WorldPosition,last.WorldPosition
            if (a-b).Magnitude < .08 or hasAuthoredShaft(first,last) then return nil end
            local midpoint = a:Lerp(b,.5)
            if (midpoint-position).Magnitude <= radius then return midpoint end
            return nil
        end
        local pairsInUse = {}
        local function duplicate(source)
            local first,last = source.Attachment0,source.Attachment1
            return (pairsInUse[first] and pairsInUse[first][last]) or (pairsInUse[last] and pairsInUse[last][first])
        end
        local function reserve(source)
            local first,last = source.Attachment0,source.Attachment1
            local ends = pairsInUse[first] or {}
            pairsInUse[first],ends[last] = ends,true
        end
        local count = 0
        for source, entry in pairs(pool) do
            if count >= cap or (power <= .009 and entry.opacity < .002) or not usable(source) or duplicate(source) then
                drop(source)
            else
                reserve(source)
                count += 1
            end
        end
        if power > .015 then
            for _ = 1,math.min(12,#candidates) do
                if count >= cap then break end
                if cursor > #candidates then cursor = 1 end
                local source = candidates[cursor]
                cursor += 1
                if not pool[source] and usable(source) and not duplicate(source) then
                    activate(source,cap)
                    reserve(source)
                    count += 1
                end
            end
        end
        local warm = 1-math.clamp(sunHeight*2.7,0,1)
        local sunColor = tint:Lerp(Color3.fromRGB(255,215,164),.57*warm)
        for source, entry in pairs(pool) do
            local beam,midpoint = entry.beam,usable(source)
            if not midpoint or beam.Parent ~= source.Parent then
                drop(source)
            else
                local fade = 1-math.clamp(((midpoint-position).Magnitude-radius*.53)/(radius*.47),0,1)
                local scale = source:GetAttribute("TimkaShaftOpacity")
                if type(scale) ~= "number" or scale ~= scale then scale = 1 end
                local goal = .26*power*fade*math.clamp(scale,0,1)
                entry.opacity += (goal-entry.opacity)*(1-math.exp(-elapsed*5))
                local opacity = entry.opacity
                beam.Attachment0,beam.Attachment1 = source.Attachment0,source.Attachment1
                beam.Width0,beam.Width1,beam.Texture = source.Width0,source.Width1,source.Texture
                beam.CurveSize0,beam.CurveSize1 = source.CurveSize0,source.CurveSize1
                beam.TextureMode,beam.TextureLength,beam.TextureSpeed = source.TextureMode,source.TextureLength,0
                beam.Color = ColorSequence.new(sunColor, sunColor:Lerp(tint,.52))
                beam.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.14,1-opacity),
                    NumberSequenceKeypoint.new(.45,1-opacity*.74),NumberSequenceKeypoint.new(.76,1-opacity*.31),
                    NumberSequenceKeypoint.new(1,1),
                })
                beam.Enabled = opacity > .001
            end
        end
    end
    return shafts
end

-- Локальный демонстрационный стенд. На карте используются те же Beam-шаблоны.
]===========]},
    {name="sunShaftDemo", source=[===========[
function Bundle.sunShaftDemo(stand,placement,texture)
    local Collection = game:GetService("CollectionService")
    local model = Instance.new("Model")
    model.Name = "TimkaSunShaftDemo"
    model.Parent = stand
    local function piece(name,size,offset,color,alpha)
        local part = Instance.new("Part")
        part.Name,part.Size,part.CFrame = name,size,placement*CFrame.new(offset)
        part.Color,part.Transparency = color,alpha
        part.Anchored,part.CanCollide,part.CanTouch,part.CanQuery = true,false,false,false
        part.CastShadow = false
        part.Parent = model
        return part
    end
    local frame = Color3.fromRGB(64,68,82)
    local left = piece("WindowJamb",Vector3.new(.23,2.24,.44),Vector3.new(-2.44,3.8,0),frame,0)
    local right = piece("WindowJamb",Vector3.new(.23,2.24,.44),Vector3.new(2.44,3.8,0),frame,0)
    piece("WindowLintel",Vector3.new(5.1,.22,.46),Vector3.new(0,4.91,0),frame,0)
    piece("WindowSill",Vector3.new(5.1,.17,.62),Vector3.new(0,2.69,0),frame,0)
    local beams = {}
    for index, receiver in ipairs({left,right}) do
        local marker = piece("ShaftEndpoint",Vector3.new(.1,.1,.1),
            Vector3.new(index == 1 and -3.48 or .96,1.22,5),frame,1)
        local startPoint = Instance.new("Attachment")
        startPoint.Position = Vector3.new(index == 1 and .39 or -.39,.39,0)
        startPoint.Parent = receiver
        local endPoint = Instance.new("Attachment")
        endPoint.Parent = marker
        local beam = Instance.new("Beam")
        beam.Name,beam.Enabled = "SunShaftTemplate",false
        beam.Width0,beam.Width1 = index == 1 and .56 or .77,index == 1 and 2.15 or 2.45
        beam.Attachment0,beam.Attachment1 = startPoint,endPoint
        beam.TextureMode,beam.TextureLength = Enum.TextureMode.Stretch,1
        if texture then beam.Texture = texture end
        beam.Parent = receiver
        Collection:AddTag(beam,"TimkaVizualSunShaft")
        beams[index] = beam
    end
    return model,beams
end

-- Local decorative rain uses projected alpha masks or a procedural fallback silhouette.
]===========]},
    {name="premiumRainDecor", source=[===========[
function Bundle.premiumRainDecor(c)
    local World = game:GetService("Workspace")
    local rng = Random.new()
    local drop = {puddles=0}
    local folder,splash,bursts,ignoredCharacter,candidate,reopenTarget
    local age, visualAge, roofAge, roofCursor = 0, 0, 0, 1
    local pools = {}
    local footprintOffsets = {{-1,-1},{1,-1},{-1,1},{1,1},{0,1},{1,0}}
    local params = RaycastParams.new()
    params.FilterType, params.IgnoreWater = Enum.RaycastFilterType.Exclude, false
    local ground = {Asphalt=true, Concrete=true, Pavement=true, Cobblestone=true,
        Granite=true, Rock=true, Slate=true, Brick=true, Ground=true, Mud=true, Basalt=true}

    local function makePart(name)
        local part = Instance.new("Part")
        part.Name = name
        part:SetAttribute("TimkaVizualOwned", true)
        part.Transparency, part.CastShadow = 1, false
        part.Anchored, part.CanCollide, part.CanTouch, part.CanQuery = true, false, false, false
        part.Size = Vector3.new(.06, .04, .06)
        return part
    end

    local function parentFolder()
        if not folder then
            folder = Instance.new("Folder")
            folder.Name = "TimkaVizualRainDecor"
            folder.Parent = World
        end
        return folder
    end

    local function grounded(hit)
        if not hit or hit.Normal.Y < .95 or not ground[hit.Material.Name] then return false end
        local target = hit.Instance
        if target:GetAttribute("TimkaVizualNoPuddles") or target:GetAttribute("TimkaVizualDryOnly") then return false end
        if target:IsA("Terrain") then return true end
        return target:IsA("BasePart") and target.Anchored and target.CanCollide and target.CanQuery ~= false and c.eligible(target)
            and target.Transparency < .85
    end

    local function sampleSurface(position)
        local hit = World:Raycast(position + Vector3.new(0, 7, 0), Vector3.new(0, -21, 0), params)
        if grounded(hit) then return hit end
        return nil
    end

    local function contactPlane(position, normal, turn)
        local forward = Vector3.new(math.cos(turn), 0, math.sin(turn))
        local back = (forward - normal * forward:Dot(normal)).Unit
        return CFrame.fromMatrix(position, normal:Cross(back), normal, back)
    end

    local function skyVisible(point, normal)
        return World:Raycast(point + normal*.18, Vector3.new(0, 150, 0), params) == nil
    end

    local function footprint(hit,width,length,turn)
        local plane = contactPlane(hit.Position,hit.Normal,turn)
        local minHeight,maxHeight = 0,0
        local tolerance = hit.Material.Name == "Asphalt" and .044 or .025
        local checks = {hit.Position}
        for index,corner in ipairs(footprintOffsets) do
            local sample = plane:PointToWorldSpace(Vector3.new(corner[1]*width*.5,0,corner[2]*length*.5))
            local edge = World:Raycast(sample+Vector3.new(0,.38,0),Vector3.new(0,-.77,0),params)
            if not grounded(edge) or edge.Instance ~= hit.Instance or edge.Normal:Dot(hit.Normal) < .987 then return nil end
            local distance: number = (edge.Position-sample):Dot(hit.Normal)
            minHeight,maxHeight = math.min(minHeight,distance),math.max(maxHeight,distance)
            if maxHeight-minHeight > tolerance then return nil end
            if index <= 4 then checks[index+1] = edge.Position end
        end
        return contactPlane(hit.Position+hit.Normal*(maxHeight+.016),hit.Normal,turn),checks
    end

    local function supported(record)
        local target = record.target
        if not target:IsDescendantOf(World) or target:GetAttribute("TimkaVizualNoPuddles")
            or target:GetAttribute("TimkaVizualDryOnly") then return false end
        if not record.targetFrame then return true end
        return target.CFrame == record.targetFrame and target.Size == record.targetSize and target.Material == record.material
            and target.Anchored and target.CanCollide and target.CanQuery ~= false and target.Transparency < .85
    end

    local function buildPuddle(puddle,tier,mask,scatter)
        local target,plane,width,length = puddle.target,puddle.plane,puddle.width,puddle.length
        local anchor = makePart("TimkaVizualPuddle")
        anchor.Size, anchor.CFrame = Vector3.new(width, .012, length), plane
        local gui = Instance.new("SurfaceGui")
        gui.Face, gui.Adornee, gui.AlwaysOnTop = Enum.NormalId.Top, anchor, false
        gui.LightInfluence, gui.Brightness, gui.MaxDistance = .77, 1, 84
        gui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
        local resolution = c.mobile and 64 or 96
        gui.CanvasSize, gui.ZIndexBehavior = Vector2.new(resolution, resolution), Enum.ZIndexBehavior.Sibling
        local tint = Color3.fromRGB(57,74,89)
        if puddle.targetFrame then tint = tint:Lerp(target.Color,.31) end
        local highlight = tint:Lerp(scatter or Color3.fromRGB(185,211,226),.43)
        local blend,glint,gradient
        if mask then
            blend = Instance.new("ImageLabel")
            blend.Name, blend.Image = "WaterSilhouette",mask
            blend.BackgroundTransparency = 1
            blend.Size = UDim2.fromScale(1,1)
            blend.ImageColor3, blend.ImageTransparency = tint,1
            blend.Parent = gui
            glint = blend:Clone()
            glint.Name, glint.ImageColor3, glint.ZIndex = "SkyTint",highlight,2
            gradient = Instance.new("UIGradient")
            gradient.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0,.14),NumberSequenceKeypoint.new(.33,.64),
                NumberSequenceKeypoint.new(.73,.97),NumberSequenceKeypoint.new(1,1),
            })
            gradient.Rotation = 66
            gradient.Parent, glint.Parent = glint,gui
        else
            blend = Instance.new("CanvasGroup")
            blend.Name, blend.Size = "WaterSilhouette", UDim2.fromScale(1,1)
            blend.BackgroundTransparency, blend.GroupTransparency = 1,1
            blend.Parent = gui
            local contours = {{.50,.50,.70,.70},{.39,.31,.52,.45},{.66,.57,.53,.44},{.31,.57,.42,.49},{.62,.31,.48,.34}}
            for _, shape in ipairs(contours) do
                local lobe = Instance.new("Frame")
                lobe.AnchorPoint = Vector2.new(.5,.5)
                lobe.Position = UDim2.fromScale(shape[1]+rng:NextNumber(-.036,.036), shape[2]+rng:NextNumber(-.04,.04))
                lobe.Size = UDim2.fromScale(shape[3], shape[4])
                lobe.Rotation = rng:NextNumber(-34,34)
                lobe.BackgroundColor3, lobe.BorderSizePixel = Color3.fromRGB(255,255,255),0
                local sheen = Instance.new("UIGradient")
                sheen.Color, sheen.Rotation = ColorSequence.new(highlight,tint),66
                sheen.Parent = lobe
                local smooth = Instance.new("UICorner")
                smooth.CornerRadius, smooth.Parent = UDim.new(.49,0),lobe
                lobe.Parent = blend
            end
        end
        local ripple, edge
        if not c.mobile or tier == 4 then
            ripple = Instance.new("Frame")
            ripple.AnchorPoint = Vector2.new(.5,.5)
            ripple.Position = UDim2.fromScale(rng:NextNumber(.44,.55),rng:NextNumber(.44,.55))
            ripple.Size, ripple.BackgroundTransparency, ripple.ZIndex = UDim2.fromScale(.12,.12),1,3
            local rounded = Instance.new("UICorner")
            rounded.CornerRadius, rounded.Parent = UDim.new(.5,0), ripple
            edge = Instance.new("UIStroke")
            edge.Color, edge.Thickness, edge.Transparency = highlight,.85,1
            edge.Parent, ripple.Parent = ripple,gui
        end
        gui.Parent = anchor
        anchor.Parent = parentFolder()
        puddle.node,puddle.blend,puddle.glint,puddle.gradient,puddle.mask = anchor,blend,glint,gradient,mask
        puddle.tint,puddle.highlight,puddle.angle = tint,highlight,66
        puddle.ripple,puddle.edge,puddle.wave = ripple,edge,rng:NextNumber(0,1)
        puddle.exposed,puddle.coveredAge,puddle.opacity,puddle.drying = true,0,0,0
        puddle.probe,puddle.corner = 1,2
        pools[#pools+1] = puddle
    end

    local function emitSplash(hit, texture, tier, power)
        if not splash then
            splash = makePart("TimkaVizualSplash")
            bursts = Instance.new("ParticleEmitter")
            bursts.Name = "TimkaVizualSplashes"
            bursts:SetAttribute("TimkaVizualOwned", true)
            bursts.Enabled, bursts.Rate = false, 0
            bursts.EmissionDirection = Enum.NormalId.Top
            bursts.Orientation = Enum.ParticleOrientation.VelocityParallel
            bursts.Speed,bursts.Lifetime = NumberRange.new(2.0,5.7),NumberRange.new(.12,.25)
            bursts.Acceleration,bursts.SpreadAngle = Vector3.new(0,-34,0),Vector2.new(49,50)
            bursts.Size = NumberSequence.new({NumberSequenceKeypoint.new(0,.25,.085),NumberSequenceKeypoint.new(1,.085,.025)})
            bursts.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,.33), NumberSequenceKeypoint.new(1,1)})
            bursts.LightInfluence = .6
            bursts.Parent, splash.Parent = splash, parentFolder()
        end
        bursts.Texture = texture
        local name = hit.Material.Name
        local absorption = (name == "Ground" or name == "Mud") and .57 or (name == "Rock" and .82 or 1)
        splash.CFrame = contactPlane(hit.Position+hit.Normal*.049,hit.Normal,0)
        bursts:Emit(math.max(1,math.round((tier == 4 and 8 or 4)*power*absorption)))
    end

    local function removePool(index)
        if pools[index] == reopenTarget then reopenTarget = nil end
        pools[index].node:Destroy()
        table.remove(pools,index)
        if index < roofCursor then roofCursor -= 1 end
    end

    local function recheckRoof(puddle)
        local budget = puddle.exposed and 1 or 2
        for _ = 1,budget do
            local point = puddle.checks[puddle.probe]
            if not puddle.targetFrame then
                local hit = World:Raycast(point+puddle.normal*.12,Vector3.new(0,-.26,0),params)
                if not grounded(hit) or hit.Instance ~= puddle.target
                    or math.abs((hit.Position-point):Dot(puddle.normal)) > .025 then return false end
            end
            if not skyVisible(point,puddle.normal) then
                puddle.exposed,puddle.reopening,reopenTarget = false,nil,nil
                break
            end
            if puddle.exposed then
                if puddle.probe == 1 then
                    puddle.probe = puddle.corner
                    puddle.corner = puddle.corner % (#puddle.checks-1)+2
                else
                    puddle.probe = 1
                end
            else
                puddle.reopening = (puddle.reopening or 0)+1
                puddle.probe = puddle.probe % #puddle.checks + 1
                if puddle.reopening >= #puddle.checks then
                    puddle.exposed,puddle.coveredAge,puddle.reopening,reopenTarget = true,0,nil,nil
                    break
                end
                reopenTarget = puddle
            end
        end
        return true
    end

    function drop.step(dt,camera,pos,raining,power,wet,tier,texture,character,splashTexture,mask,scatter)
        if folder and folder.Parent ~= World then drop.clear() end
        local limit = tier == 4 and (c.mobile and 5 or 7) or (tier == 3 and (c.mobile and 3 or 4) or 0)
        local step = math.min(dt, .2)
        local reachable = camera and pos
        if character ~= ignoredCharacter then
            ignoredCharacter = character
            params.FilterDescendantsInstances = character and {character} or {}
        end
        local canRewet = reachable and limit > 0 and wet >= .12
        roofAge, visualAge = roofAge + step, visualAge + step
        local roofInterval = c.mobile and .32 or .26
        if canRewet and #pools > 0 and roofAge >= roofInterval then
            roofAge = 0
            local function inRange(index)
                local puddle = pools[index]
                return index <= limit and supported(puddle) and (puddle.center-pos).Magnitude < 72
            end
            local reopening = reopenTarget and table.find(pools,reopenTarget)
            if reopening and inRange(reopening) then
                if not recheckRoof(reopenTarget) then removePool(reopening) end
            else
                reopenTarget = nil
                for _ = 1,#pools do
                    if roofCursor > #pools then roofCursor = 1 end
                    local index = roofCursor
                    roofCursor += 1
                    if inRange(index) then
                        if not recheckRoof(pools[index]) then removePool(index) end
                        break
                    end
                end
            end
        end
        local elapsed = visualAge
        local animate = elapsed >= (c.mobile and .092 or .061)
        if animate then visualAge = 0 end
        for i = #pools, 1, -1 do
            local puddle = pools[i]
            if puddle.node.Parent ~= folder or not supported(puddle) then
                removePool(i)
                continue
            end
            local eligible = reachable and (puddle.center-pos).Magnitude < 72 and i <= limit
            local relevant = eligible and puddle.exposed
            if not puddle.exposed then puddle.coveredAge += step end
            puddle.drying = raining and 0 or puddle.drying + step
            local goal = relevant and wet*math.max(0,1-puddle.drying/18)*.61 or 0
            local speed = goal > puddle.opacity and 1.8 or (eligible and not puddle.exposed and 8 or 3.2)
            puddle.opacity += (goal-puddle.opacity)*(1-math.exp(-step*speed))
            if animate then
                local desired = 1-puddle.opacity
                if puddle.mask then
                    if math.abs(puddle.blend.ImageTransparency-desired) > .003 then puddle.blend.ImageTransparency = desired end
                    local ray = pos and (pos-puddle.center) or nil
                    local facing = ray and math.abs(ray:Dot(puddle.normal))/math.max(1,ray.Magnitude) or 1
                    local glaze = puddle.opacity*(.12+.59*(1-math.clamp(facing,0,1))^2.4)
                    puddle.glint.ImageTransparency = 1-glaze
                    if ray and ray.Magnitude > .1 then
                        local plane = puddle.node.CFrame
                        local x,z = ray:Dot(plane.RightVector),ray:Dot(-plane.LookVector)
                        if x*x+z*z > .03 then
                            local angle = math.deg(math.atan2(z,x))
                            puddle.angle += ((angle-puddle.angle+180)%360-180)*math.min(1,elapsed*5)
                            puddle.gradient.Rotation = puddle.angle
                        end
                    end
                    if scatter then
                        local goalColor = puddle.tint:Lerp(scatter,.43)
                        puddle.highlight = puddle.highlight:Lerp(goalColor,math.min(1,elapsed*3))
                        puddle.glint.ImageColor3 = puddle.highlight
                    end
                elseif math.abs(puddle.blend.GroupTransparency-desired) > .003 then
                    puddle.blend.GroupTransparency = desired
                end
                if puddle.ripple then
                    puddle.wave = (puddle.wave+elapsed*(.71+.29*power))%1
                    local size = .075+puddle.wave*.29
                    puddle.ripple.Size = UDim2.fromScale(size,size)
                    local strength = raining and relevant and puddle.opacity*math.sin(math.pi*puddle.wave)*.56 or 0
                    puddle.edge.Transparency = 1-strength
                    puddle.edge.Color = puddle.highlight
                end
            end
            -- Allow one full round of roof checks before discarding a covered puddle.
            local couldReopen = canRewet and eligible and not puddle.exposed
                and puddle.coveredAge < #puddle.checks*(limit+1)*(roofInterval+.2)
            if goal < .003 and puddle.opacity < .006 and not couldReopen then removePool(i) end
        end
        drop.puddles = #pools
        if roofCursor > #pools then roofCursor = 1 end
        if not raining or not reachable or limit == 0 then
            candidate = nil
            if splash then splash:Destroy(); splash, bursts = nil, nil end
            if #pools == 0 and folder then folder:Destroy(); folder = nil end
            return
        end
        age += step
        if candidate then
            local pending = candidate
            if #pools >= limit or wet < .22 or not supported(pending) or (pending.center-pos).Magnitude >= 72 then
                candidate = nil
                return
            end
            -- Distribute roof checks across frames, finishing with a fresh center check.
            for _ = 1,2 do
                local index = pending.nextCheck
                if not skyVisible(pending.checks[index],pending.normal) then
                    candidate = nil
                    return
                end
                if index == 1 then
                    buildPuddle(pending,tier,mask,scatter)
                    drop.puddles = #pools
                    candidate = nil
                    return
                end
                pending.nextCheck = index % #pending.checks + 1
            end
            return
        end
        if age < (tier == 4 and (c.mobile and .33 or .23) or .42) then return end
        age = 0
        local canSplash = wet > .11 and (splashTexture or texture)
        local canPlace = #pools < limit and wet >= .22
        if not canSplash and not canPlace then return end
        local along = camera.CFrame.LookVector * rng:NextNumber(2.5, 10)
        local spread = Vector3.new(rng:NextNumber(-7,7), 0, rng:NextNumber(-7,7))
        local hit = sampleSurface(pos + Vector3.new(along.X,0,along.Z) + spread)
        if not hit or not skyVisible(hit.Position,hit.Normal) then return end
        if canSplash then emitSplash(hit,canSplash,tier,power) end
        if not canPlace then return end
        local smoothGround = hit.Material.Name == "Asphalt" or hit.Material.Name == "Concrete" or hit.Material.Name == "Pavement"
        local scale = smoothGround and 1 or .73
        local width, length = scale*rng:NextNumber(1.45,4.35),scale*rng:NextNumber(.90,2.8)
        local span = math.max(width,length)*.5
        for _, puddle in ipairs(pools) do
            if (puddle.center-hit.Position).Magnitude < puddle.span+span+.37 then return end
        end
        local plane,checks = footprint(hit,width,length,rng:NextNumber(-math.pi,math.pi))
        if plane then
            local part = not hit.Instance:IsA("Terrain") and hit.Instance or nil
            candidate = {
                plane=plane,checks=checks,nextCheck=2,target=hit.Instance,targetFrame=part and part.CFrame,
                targetSize=part and part.Size,material=part and part.Material,center=hit.Position,
                normal=hit.Normal,width=width,length=length,span=span,
            }
        end
    end

    function drop.clear()
        if folder then folder:Destroy() end
        folder,splash,bursts,ignoredCharacter,candidate,reopenTarget = nil,nil,nil,nil,nil,nil
        params.FilterDescendantsInstances = {}
        age, visualAge, roofAge, roofCursor, drop.puddles = 0, 0, 0, 1, 0
        table.clear(pools)
    end
    return drop
end

]===========]},
    {name="premiumGraphics", source=[===========[
function Bundle.premiumGraphics(c)
    -- Helper registry instead of 72 permanent local-function registers (Luau limit 200).
    local __TIMKA_PFG = {}
    local Lighting = game:GetService("Lighting")
    local World = game:GetService("Workspace")
    local Collection = game:GetService("CollectionService")
    local Materials = game:GetService("MaterialService")
    local Storage = game:GetService("ReplicatedStorage")
    local RunService = game:GetService("RunService")
    local Input = game:GetService("UserInputService")
    local HttpService = game:GetService("HttpService")
    local SoundService = game:GetService("SoundService")
    local presetSchema = Bundle.premiumSchema()
    local production = Bundle.visualProduction()
    local shafts = Bundle.sunShafts()
    local terrain = World.Terrain
    local rgb = Color3.fromRGB
    local white = rgb(255, 255, 255)
    local black = rgb(0, 0, 0)
    local tag = "TimkaVizualSPlus"
    local fields = {"TimkaVizualKind", "TimkaVizualDryVariant", "TimkaVizualWetVariant",
        "TimkaVizualSurfaceKey", "TimkaVizualNeon", "TimkaVizualNeonFace", "TimkaVizualDryOnly"}
    local watchedAttributes = {TimkaVizualGlazing=true,TimkaVizualDemoLook=true,TimkaVizualNeonTint=true}
    for _, name in ipairs(fields) do watchedAttributes[name] = true end
    local demos = {
        {"Metal", Enum.Material.Metal, rgb(152, 163, 178)},
        {"Stone", Enum.Material.Granite, rgb(152, 139, 126)},
        {"Wood", Enum.Material.WoodPlanks, rgb(155, 111, 76)},
        {"Brick", Enum.Material.Brick, rgb(164, 94, 73)},
        {"Glass", Enum.Material.Glass, rgb(204, 227, 233)},
        {"Asphalt", Enum.Material.Asphalt, rgb(84, 88, 93)},
        {"Concrete", Enum.Material.Concrete, rgb(162, 161, 152)},
    }
    local kindInfo = {
        Metal={wet=.11, gloss=.12}, Stone={wet=.24, gloss=.08}, Wood={wet=.21, gloss=.06},
        Brick={wet=.22, gloss=.06}, Glass={wet=.03, gloss=.11}, Asphalt={wet=.32, gloss=.13},
        Concrete={wet=.26, gloss=.09},
    }
    local materialKind = {
        Metal="Metal", CorrodedMetal="Metal", DiamondPlate="Metal", Foil="Metal",
        Granite="Stone", Rock="Stone", Slate="Stone", Marble="Stone", Basalt="Stone",
        Limestone="Stone", Sandstone="Stone", Cobblestone="Stone", Pavement="Stone",
        Wood="Wood", WoodPlanks="Wood", Brick="Brick", Glass="Glass", Asphalt="Asphalt", Concrete="Concrete",
    }
    local presetOrder = presetSchema.presetOrder
    local presets = {
        real={name="Ultra Realistic++", description="Дневной свет, различимые фактуры и прозрачная вода.",
            time=10.7, light=2.56, exposure=-.14, temperature=.06, softness=.51, diffuse=.56, specular=.78,
            ambient=rgb(91, 96, 106), outdoor=rgb(132, 142, 155), sky=rgb(204, 219, 236), decay=rgb(137, 155, 178),
            density=.26, haze=.62, glare=.09, bloom=.11, rays=.065, dof=.05, focus=72, focusRadius=55,
            contrast=.035, saturation=-.02, wet=0, rain=0, water=rgb(34, 106, 114), reflect=.42,
            clarity=.63, wave=.13, waveSpeed=10, material=.85, neon=0, bloomThreshold=1.66},
        reflections={name="RTX Style++", description="Косой солнечный свет, усиленное отражение неба и блики на металле.",
            time=15.55, light=2.79, exposure=-.19, temperature=.22, softness=.27, diffuse=.41, specular=1,
            ambient=rgb(81, 91, 111), outdoor=rgb(119, 135, 154), sky=rgb(208, 219, 235), decay=rgb(172, 145, 112),
            density=.235, haze=.68, glare=.19, bloom=.18, rays=.095, dof=.05, focus=78, focusRadius=64,
            contrast=.065, saturation=-.025, wet=.18, rain=0, water=rgb(31, 88, 100), reflect=.62,
            clarity=.50, wave=.12, waveSpeed=7, material=1, neon=.20, bloomThreshold=1.64},
        cinema={name="Cinematic Masterpiece", description="Закатный контровой свет и управляемая глубина резкости.",
            time=17.82, light=2.46, exposure=-.18, temperature=.33, softness=.68, diffuse=.41, specular=.73,
            ambient=rgb(85, 80, 105), outdoor=rgb(123, 117, 135), sky=rgb(222, 208, 197), decay=rgb(206, 139, 94),
            density=.30, haze=1.05, glare=.19, bloom=.18, rays=.12, dof=.26, focus=47, focusRadius=22,
            contrast=.09, saturation=-.08, wet=.07, rain=0, water=rgb(63, 87, 105), reflect=.46,
            clarity=.43, wave=.16, waveSpeed=8, material=.89, neon=.16, bloomThreshold=1.52},
        rain={name="Rain Reflections++", description="Рассеянный свет, дождь под открытым небом и низкая шероховатость мокрых поверхностей.",
            time=15.22, light=1.89, exposure=-.079, temperature=-.16, softness=.87, diffuse=.61, specular=.88,
            ambient=rgb(91, 99, 115), outdoor=rgb(114, 125, 143), sky=rgb(176, 193, 207), decay=rgb(108, 125, 153),
            density=.36, haze=1.55, glare=0, bloom=.15, rays=0, dof=.09, focus=51, focusRadius=42,
            contrast=.045, saturation=-.13, wet=.88, rain=.72, water=rgb(43, 71, 82), reflect=.54,
            clarity=.37, wave=.32, waveSpeed=16, material=1, neon=.40, bloomThreshold=1.48},
        night={name="Night City Ultra", description="Ночная экспозиция, прохладный дальний план и свет от неоновых вывесок.",
            time=21.52, light=1.26, exposure=-.18, temperature=-.16, softness=.46, diffuse=.33, specular=.88,
            ambient=rgb(61, 62, 82), outdoor=rgb(69, 79, 105), sky=rgb(156, 168, 199), decay=rgb(76, 92, 137),
            density=.25, haze=.74, glare=.04, bloom=.19, rays=0, dof=.10, focus=58, focusRadius=42,
            contrast=.09, saturation=-.04, wet=.30, rain=0, water=rgb(25, 44, 64), reflect=.46,
            clarity=.30, wave=.085, waveSpeed=6, material=.91, neon=.94, bloomThreshold=1.49},
    }
    local ranges, tierNames = presetSchema.ranges, presetSchema.tierNames
    local mobile = Input.TouchEnabled and not Input.KeyboardEnabled
    local saved, blocked, sceneNodes, scopes = {}, setmetatable({}, {__mode="k"}), {}, {}
    local partConflicts = setmetatable({}, {__mode="k"})
    local sceneTarget, sceneTransition, exposureTarget
    local collecting = false
    local parts, signs, emitters = {}, {}, {}
    local variantCatalog, surfaceCatalog, variantCache, surfaceCache = {}, {}, {}, {}
    local lookupRevision = -1
    local missingLookupSlots = 768
    local knownAssets, watchAssets
    local enrolling = {}
    local enrollment = Bundle.premiumPartWork(function() return false end)
    local signCursor = 1
    local assetRevision,textureRevision,capacityRevision = 0,0,0
    local wetEase, wetBand, wetOn, wetAge, neonAge = 0, 0, false, 0, 0
    local viewPosition, viewDirection
    local work = Bundle.premiumPartWork(function(part)
        if not viewPosition or not part.Parent then return false end
        local delta = part.Position - viewPosition
        local distance = delta.Magnitude
        return distance < 25 or (distance < 135 and delta:Dot(viewDirection) > distance * .37)
    end)
    local stats = {tagged=0, demoTagged=0, processed=0, mapProcessed=0, mapPBR=0, mapVerified=0,
        variants=0, surfaces=0, wetMaps=0, wetFallback=0, glass=0, neon=0,
        pending=0, missingVariant=0, missingSurface=0, missingWet=0, missingTextures=0,
        pendingTextures=0, unverifiedTextures=0, verified=0, unmatched=0, ineligible=0}
    local issues = {}
    local config: {[string]: any} = table.clone(presets.real)
    local flags = table.clone(presetSchema.flags)
    local quality, autoTier, tier = "Auto", mobile and 2 or 3, 0
    local currentPreset, basePreset, preview = "real", "real", nil
    local book = presetSchema.clean(c.stored)
    local s = {mode="legacy", before=false, intensity=1, flags=flags, ranges=ranges,
        presets=presets, presetOrder=presetOrder, tierNames=tierNames, stats=stats}
    local live, closed, sceneDirty, materialsDirty, rainDirty = false, false, false, false, false
    local cameraSignals, assetSignals, resourceSignals = {}, {}, {}
    local frameConnection, cameraWatch, fpsUnsubscribe
    local rainHost, rainEmitter, rainVeil, demo
    local demoBeams,demoTextureState
    local shaftTextureDirty = false
    local rainTexture, weatherOwner, oldWeather, oldWeatherPower
    local rainAudio = {volume=0,silent=0}
    local splashTexture, puddleMask
    local shaftCloudLoss = 0
    local stormAge, stormWait, stormFlash, stormFlashing = 0,7,0,false
    local stormRng = Random.new()
    local rainPower = 0
    local assetWarning, rainStatus, demoCount = nil, "off", 0
    local rainBinding = "TimkaVizualRain_" .. HttpService:GenerateGUID(false)
    local rainBound, roofCovered, roofAge, focusAge = false, false, .30, 0
    local lastRoofPosition, cameraCharacter
    local sampleTime, fps, quietSamples = 0, 0, 0
    local observeAge, focusNode = 0, nil
    local adapt, adaptAge, skyAge, sunBand = 0, 0, 0, nil
    local resources = c.resources or Bundle.premiumResources({cleanup=c.cleanup})
    c.cleanup(resources.subscribe(function(reason)
        if reason == "capacity" then capacityRevision += 1 else textureRevision += 1 end
        if live then materialsDirty,rainDirty,shaftTextureDirty = true,true,true end
    end))
    local controlledPost = {BloomEffect=true, DepthOfFieldEffect=true, SunRaysEffect=true, ColorCorrectionEffect=true}
    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Exclude
    rayParams.IgnoreWater = true

    __TIMKA_PFG.refreshDemoTexture = function()
        shaftTextureDirty = false
        if not demo or not demo.Parent or not demoBeams then return end
        local id,state = resources.texture("TimkaSunShaftTexture")
        demoTextureState = state
        if state == "pending" or (id and state == "unverified") then return end
        local texture = state == "ready" and id or ""
        for _, beam in ipairs(demoBeams) do
            if beam:IsDescendantOf(demo) and beam.Texture ~= texture then beam.Texture = texture end
        end
    end

    __TIMKA_PFG.destroyDemo = function()
        if demo then demo:Destroy() end
        demo,demoBeams,demoTextureState,assetWarning,demoCount = nil,nil,nil,nil,0
    end

    __TIMKA_PFG.weatherIntensity = function()
        return c.weatherPower and math.clamp(c.weatherPower(),0,1) or .5
    end

    __TIMKA_PFG.desiredRain = function()
        return flags.atmosphere and production.rainPower(config.rain,oldWeather,oldWeatherPower or .5)*s.intensity or 0
    end

    __TIMKA_PFG.setEmitterEnabled = function(emitter,enabled)
        if not emitter or emitter.Enabled == enabled then return end
        emitter.Enabled = enabled
        if not enabled then emitter:Clear() end
    end

    __TIMKA_PFG.setRainEnabled = function(enabled)
        __TIMKA_PFG.setEmitterEnabled(rainEmitter,enabled)
        __TIMKA_PFG.setEmitterEnabled(rainVeil,enabled)
    end

    __TIMKA_PFG.smoothstep = function(a, b, value)
        local t = math.clamp((value-a)/(b-a), 0, 1)
        return t*t*(3-2*t)
    end

    __TIMKA_PFG.mix = function(a, b, t)
        if typeof(a) == "Color3" then return a:Lerp(b, t) end
        return a + (b - a) * t
    end

    -- Preserve a newer value written by the map while the effect is on.
    __TIMKA_PFG.set = function(target, object, property, value, trackUnchanged)
        local prior = object[property]
        local entry = target[property]
        if prior == value and not entry and not trackUnchanged then return end
        if not entry or prior ~= entry.last then
            entry = {original=prior}
            target[property] = entry
        end
        if prior ~= value then object[property] = value end
        entry.last = object[property]
    end

    __TIMKA_PFG.restore = function(target, object)
        for property, entry in pairs(target) do
            if object[property] == entry.last then object[property] = entry.original end
        end
        table.clear(target)
    end

    __TIMKA_PFG.original = function(object, key)
        local entry = saved[object] and saved[object][key]
        local current = object[key]
        if entry and current == entry.last then return entry.original end
        return current
    end

    __TIMKA_PFG.write = function(object, key, value)
        if blocked[object] and blocked[object][key] then return end
        if collecting then
            local targets = sceneTarget[object]
            if not targets then targets = {}; sceneTarget[object] = targets end
            targets[key] = value
            return
        end
        local props = saved[object]
        if not props then props = {}; saved[object] = props end
        local entry = props[key]
        if entry and object[key] ~= entry.last then
            local released = blocked[object] or {}
            blocked[object], released[key], props[key] = released, true, nil
            return
        end
        __TIMKA_PFG.set(props, object, key, value, true)
    end

    __TIMKA_PFG.observeScene = function()
        for object, props in pairs(saved) do
            for key, entry in pairs(props) do
                if object[key] ~= entry.last then
                    local released = blocked[object]
                    if not released then released = {}; blocked[object] = released end
                    released[key] = true
                    props[key] = nil
                end
            end
        end
    end

    __TIMKA_PFG.restoreSceneProperties = function()
        for object, props in pairs(saved) do __TIMKA_PFG.restore(props, object) end
        table.clear(saved)
    end

    __TIMKA_PFG.invalidateScene = function(object)
        if object and (object:GetAttribute("TimkaVizualOwned") or not
            (controlledPost[object.ClassName] or object:IsA("Atmosphere") or object:IsA("Sky") or object:IsA("Clouds"))) then return end
        sceneDirty = true
    end

    __TIMKA_PFG.mark = function(part, immediate)
        local record = parts[part]
        if record then work.push(record, immediate) end
    end

    local watchedProperties = {
        Material=true, Anchored=true, MaterialVariant=true, TextureID=true, Color=true, Transparency=true,
        Reflectance=true, CustomPhysicalProperties=true, Name=true,
    }

    __TIMKA_PFG.notifyProperty = function(record, key)
        if parts[record.part] ~= record or record.writing[key] or not watchedProperties[key]
            or (key == "TextureID" and not record.mesh) then return end
        local value = record.part[key]
        if record.observed[key] == value then return end
        record.observed[key] = value
        work.push(record, true)
    end

    __TIMKA_PFG.writePartValue = function(record, key, value)
        local part = record.part
        if part[key] == value then return value end
        record.writing[key] = true
        part[key] = value
        record.writing[key] = nil
        local actual = part[key]
        record.observed[key] = actual
        return actual
    end

    __TIMKA_PFG.setSurfaceParent = function(record, child, parent)
        record.movingSurface = child
        child.Parent = parent
        record.movingSurface = nil
        record.observedSurfaces[child] = child.Parent == record.part and true or nil
    end

    __TIMKA_PFG.clearDependencies = function(record, keep)
        for asset in pairs(record.dependencies) do
            if not keep or keep[asset] == nil then
                local watch = resourceSignals[asset]
                if watch then
                    watch.users[record] = nil
                    if not next(watch.users) then
                        for _, connection in ipairs(watch.connections) do connection:Disconnect() end
                        resourceSignals[asset] = nil
                    end
                end
            end
        end
        record.dependencies = keep or {}
    end

    __TIMKA_PFG.cancelEnrollment = function(part)
        local record = enrolling[part]
        if record then enrollment.remove(record); enrolling[part] = nil end
    end

    __TIMKA_PFG.schedulePart = function(part)
        if parts[part] or enrolling[part] or not part:IsA("BasePart") or part:IsA("Terrain") then return end
        local record = {part=part}
        enrolling[part] = record
        enrollment.add(record)
    end

    __TIMKA_PFG.dropNeon = function(record)
        if not record.neon then return end
        record.neon:Destroy()
        record.neon = nil
        emitters[record] = nil
        stats.neon -= 1
    end

    __TIMKA_PFG.restorePart = function(part, record)
        -- Возврат варианта перед восстановлением пользовательской физики.
        local function release(key, entry)
            if part[key] == entry.last then __TIMKA_PFG.writePartValue(record, key, entry.original) end
            record.props[key] = nil
        end
        local variant = record.props.MaterialVariant
        if variant then release("MaterialVariant", variant) end
        for key, entry in pairs(record.props) do release(key, entry) end
        if record.clone then
            local clone = record.clone
            record.clone = nil
            clone:Destroy()
        end
        if record.surface and record.surface.Parent == nil and not part:FindFirstChildOfClass("SurfaceAppearance") then
            local surface = record.surface
            pcall(__TIMKA_PFG.setSurfaceParent, record, surface, part)
            record.movingSurface = nil
        end
        record.surface = nil
        for key in pairs(record.applied) do stats[key] -= 1 end
        table.clear(record.applied)
        for key in pairs(record.issues) do
            local left = issues[key] - 1
            issues[key] = left > 0 and left or nil
        end
        table.clear(record.issues)
        record.finish, record.finishBand, record.finishStrength = nil, nil, nil
    end

    __TIMKA_PFG.registerSign = function(record, enabled)
        local index = record.signIndex
        if enabled and not index then
            record.signIndex = #signs + 1
            signs[record.signIndex] = record
        elseif not enabled and index then
            local last = #signs
            local move = signs[last]
            if index < last then signs[index], move.signIndex = move, index end
            signs[last], record.signIndex = nil, nil
            __TIMKA_PFG.dropNeon(record)
        end
    end

    __TIMKA_PFG.untrack = function(part)
        __TIMKA_PFG.cancelEnrollment(part)
        local record = parts[part]
        if not record then return end
        for _, connection in ipairs(record.connections) do connection:Disconnect() end
        parts[part] = nil
        work.remove(record)
        __TIMKA_PFG.registerSign(record, false)
        __TIMKA_PFG.dropNeon(record)
        stats.tagged -= 1
        if record.demo then stats.demoTagged -= 1 end
        __TIMKA_PFG.restorePart(part, record)
        __TIMKA_PFG.clearDependencies(record)
    end

    __TIMKA_PFG.eligible = function(part)
        if not part:IsDescendantOf(World) or not part.Anchored then return false end
        local parent = part.Parent
        while parent and parent ~= World do
            if parent:IsA("Tool") or (parent:IsA("Model") and parent:FindFirstChildOfClass("Humanoid")) then return false end
            parent = parent.Parent
        end
        return true
    end

    local rainDecor = Bundle.premiumRainDecor({eligible=__TIMKA_PFG.eligible, mobile=mobile})

    __TIMKA_PFG.track = function(part)
        __TIMKA_PFG.cancelEnrollment(part)
        if parts[part] or not part:IsA("BasePart") or part:IsA("Terrain") or not Collection:HasTag(part, tag) then return end
        local record = {part=part, props={}, blocked=partConflicts[part] or {}, connections={}, applied={}, issues={},
            observed={}, observedSurfaces={}, writing={}, dependencies={}, movingSurface=nil :: any, clone=nil :: any,
            mesh=part:IsA("MeshPart"),
            demo=part:GetAttribute("TimkaVizualDemoLook") ~= nil}
        parts[part] = record
        stats.tagged += 1
        if record.demo then stats.demoTagged += 1 end
        for key in pairs(watchedProperties) do
            if key ~= "TextureID" or record.mesh then record.observed[key] = part[key] end
        end
        local function changed() __TIMKA_PFG.mark(part, true) end
        table.insert(record.connections, part.AttributeChanged:Connect(function(name)
            if watchedAttributes[name] then changed() end
        end))
        table.insert(record.connections, part.Changed:Connect(function(key) __TIMKA_PFG.notifyProperty(record, key) end))
        if record.mesh then
            for _, child in ipairs(part:GetChildren()) do
                if child:IsA("SurfaceAppearance") then record.observedSurfaces[child] = true end
            end
            local function surfaceChanged(child)
                if parts[part] ~= record or child == record.movingSurface or not child:IsA("SurfaceAppearance") then return end
                if child == record.clone then
                    if child.Parent ~= part then changed() end
                    return
                end
                if child:GetAttribute("TimkaVizualOwned") then return end
                local inside = child.Parent == part and true or nil
                if record.observedSurfaces[child] == inside then return end
                record.observedSurfaces[child] = inside
                record.checkSurface = true
                changed()
            end
            table.insert(record.connections, part.ChildAdded:Connect(surfaceChanged))
            table.insert(record.connections, part.ChildRemoved:Connect(surfaceChanged))
        end
        table.insert(record.connections, part.AncestryChanged:Connect(changed))
        table.insert(record.connections, part.Destroying:Connect(function() __TIMKA_PFG.untrack(part) end))
        work.add(record)
    end

    __TIMKA_PFG.markApplied = function(record, key)
        if record.applied[key] then return end
        record.applied[key] = true
        stats[key] += 1
        if not record.demo then
            if key == "processed" then __TIMKA_PFG.markApplied(record, "mapProcessed") end
            if key == "variants" or key == "surfaces" then __TIMKA_PFG.markApplied(record, "mapPBR") end
            if key == "verified" then __TIMKA_PFG.markApplied(record, "mapVerified") end
        end
    end

    __TIMKA_PFG.report = function(record, category, detail)
        __TIMKA_PFG.markApplied(record, category)
        if detail then
            local key = category .. "\n" .. detail
            if record.issues[key] then return end
            record.issues[key] = true
            issues[key] = (issues[key] or 0) + 1
        end
    end

    __TIMKA_PFG.observeResource = function(record, asset)
        local watch = resourceSignals[asset]
        if not watch then
            watch = {revision=0, users={}}
            resourceSignals[asset] = watch
            local function changed()
                watch.revision += 1
                materialsDirty = true
            end
            local function detach()
                if resourceSignals[asset] ~= watch then return end
                for _, connection in ipairs(watch.connections) do connection:Disconnect() end
                resourceSignals[asset] = nil
                changed()
            end
            watch.connections = {
                asset.Changed:Connect(function(key)
                    if key == "Name" or key == "BaseMaterial" or key == "Color" or key == "AlphaMode"
                        or key == "Archivable" or key == "StudsPerTile" or key == "MaterialPattern"
                        or key == "CustomPhysicalProperties" or key:match("Map$") or key:match("MapContent$") then changed() end
                end),
                asset.AttributeChanged:Connect(function(name)
                    if name == "TimkaVizualKind" or name:match("^Timka[%a]+Map$") then changed() end
                end),
                asset.Destroying:Connect(detach),
            }
        end
        watch.users[record] = true
        record.checked[asset] = watch.revision
    end

    __TIMKA_PFG.acceptable = function(record, asset)
        __TIMKA_PFG.observeResource(record, asset)
        local state, field, capacity = resources.inspect(asset)
        if capacity then record.waitingForCache = true end
        if state == "ready" then return true, true end
        if state == "missing" then
            __TIMKA_PFG.report(record, "missingTextures", asset.Name .. " / " .. field)
            return false, false
        end
        if state == "pending" then __TIMKA_PFG.markApplied(record, "pendingTextures")
        else __TIMKA_PFG.report(record, "unverifiedTextures", asset.Name .. " / метаданные " .. field) end
        -- Existing custom templates can render even when their locked URI is unreadable.
        return true, false
    end

    __TIMKA_PFG.syncLookups = function()
        if lookupRevision == assetRevision then return end
        lookupRevision = assetRevision
        table.clear(variantCache)
        table.clear(surfaceCache)
        missingLookupSlots = 768
    end

    __TIMKA_PFG.rememberLookup = function(cache, name, asset)
        if asset then cache[name] = asset
        elseif missingLookupSlots > 0 then
            missingLookupSlots -= 1
            cache[name] = false
        end
    end

    __TIMKA_PFG.lookupVariant = function(material, name)
        __TIMKA_PFG.syncLookups()
        local byName = variantCache[material]
        if not byName then byName = {}; variantCache[material] = byName end
        local asset = byName[name]
        if asset == nil then
            asset = Materials:GetMaterialVariant(material, name)
            __TIMKA_PFG.rememberLookup(byName, name, asset)
        end
        return asset or nil
    end

    __TIMKA_PFG.findVariant = function(material, kind, suffix, override)
        if type(override) == "string" and override ~= "" then
            return __TIMKA_PFG.lookupVariant(material, override), override
        end
        local simple = "TimkaSPlus_" .. kind .. suffix
        local qualified = "TimkaSPlus_" .. kind .. "_" .. material.Name .. suffix
        local installed = __TIMKA_PFG.lookupVariant(material, qualified) or __TIMKA_PFG.lookupVariant(material, simple)
        return installed, installed and installed.Name or qualified
    end

    __TIMKA_PFG.lookupSurface = function(name)
        __TIMKA_PFG.syncLookups()
        local asset = surfaceCache[name]
        if asset == nil then
            local root = resources.root()
            local catalog = root and root:FindFirstChild("SurfaceLooks")
            asset = catalog and catalog:FindFirstChild(name)
            asset = asset and asset:IsA("SurfaceAppearance") and asset or nil
            __TIMKA_PFG.rememberLookup(surfaceCache, name, asset)
        end
        return asset or nil
    end

    __TIMKA_PFG.authorValue = function(record, key): any
        local entry = record.props[key]
        return entry and entry.original or record.part[key]
    end

    __TIMKA_PFG.setPart = function(record, key, value)
        if record.blocked[key] then return end
        local old, entry = record.part[key], record.props[key]
        if old == value and not entry then return end
        if entry and old ~= entry.last then
            record.props[key], record.blocked[key] = nil, true
            partConflicts[record.part] = record.blocked
            return
        end
        if not entry then entry = {original=old}; record.props[key] = entry end
        entry.last = __TIMKA_PFG.writePartValue(record, key, value)
        -- Permit the float and color quantization of BasePart properties.
        local actual = entry.last
        local accepted = actual == value
        if not accepted and type(actual) == "number" and type(value) == "number" then
            accepted = math.abs(actual-value) <= 1e-5
        elseif not accepted and typeof(actual) == "Color3" and typeof(value) == "Color3" then
            local tolerance = 1/255+.00001
            accepted = math.abs(actual.R-value.R) <= tolerance and math.abs(actual.G-value.G) <= tolerance
                and math.abs(actual.B-value.B) <= tolerance
        end
        if not accepted then
            record.props[key], record.blocked[key] = nil, true
            partConflicts[record.part] = record.blocked
        end
    end

    __TIMKA_PFG.originalSurfaceOf = function(part, record)
        local present = part:FindFirstChildOfClass("SurfaceAppearance")
        if record.clone and record.clone.Parent ~= part then
            record.blocked.SurfaceAppearance = true
            partConflicts[part] = record.blocked
            return present or record.surface
        end
        if record.clone and record.checkSurface then
            record.checkSurface = false
            for _, child in ipairs(part:GetChildren()) do
                if child ~= record.clone and child:IsA("SurfaceAppearance") then
                    record.blocked.SurfaceAppearance = true
                    partConflicts[part] = record.blocked
                    return child
                end
            end
        end
        if present == record.clone then return record.surface end
        return present
    end

    __TIMKA_PFG.installedKind = function(asset, name)
        local declared = asset and asset:GetAttribute(fields[1])
        if kindInfo[declared] then return declared end
        if type(name) ~= "string" then return nil end
        local family = name:match("^TimkaSPlus_(%a+)_[%w_]+$") or name:match("^Timka56_(%a+)_[%w_]+$")
        if kindInfo[family] then return family end
        return nil
    end

    __TIMKA_PFG.kindOf = function(part, hint, variantName, surface, surfaceKey, transparency)
        if hint ~= nil then return kindInfo[hint] and hint or nil end
        local variant = variantName ~= "" and __TIMKA_PFG.lookupVariant(part.Material, variantName) or nil
        local installed = __TIMKA_PFG.installedKind(surface, surface and surface.Name) or __TIMKA_PFG.installedKind(nil, surfaceKey and surfaceKey .. "_Dry")
            or __TIMKA_PFG.installedKind(variant, variant and variant.Name)
        if installed then return installed end
        local builtIn = materialKind[part.Material.Name]
        if builtIn then return builtIn end
        if (part.Material == Enum.Material.Plastic or part.Material == Enum.Material.SmoothPlastic)
            and transparency >= .35 then
            local name = part.Name:lower()
            if part:GetAttribute("TimkaVizualGlazing") == true or name:find("window", 1, true) or name:find("glass", 1, true)
                or name:find("pane", 1, true) then return "Glass" end
        end
        return nil
    end

    __TIMKA_PFG.applyFinish = function(record, strength, band)
        local finish = record.finish
        if not finish or (record.finishBand == band and record.finishStrength == strength) then return end
        record.finishBand, record.finishStrength = band, strength
        local baseReflectance = __TIMKA_PFG.authorValue(record, "Reflectance")
        if finish.glass then
            local opacity = __TIMKA_PFG.authorValue(record, "Transparency")
            if opacity < .85 then
                __TIMKA_PFG.setPart(record, "Transparency", __TIMKA_PFG.mix(opacity, math.max(.30, opacity), strength))
                __TIMKA_PFG.markApplied(record, "glass")
            end
            if not finish.wet then __TIMKA_PFG.setPart(record, "Reflectance", math.max(baseReflectance, .075*strength + band*.047)) end
        elseif finish.wet then
            -- A thin film lowers the diffuse albedo without flattening the textured wet finish.
            local damp = finish.kind == "Metal" and .08 or .24
            __TIMKA_PFG.setPart(record,"Color",__TIMKA_PFG.authorValue(record,"Color"):Lerp(black,finish.info.wet*band*strength*damp))
        else
            __TIMKA_PFG.setPart(record, "Color", __TIMKA_PFG.authorValue(record, "Color"):Lerp(black, finish.info.wet * band * strength))
            local gloss = finish.kind == "Metal" and not record.applied.variants and .075*strength or 0
            __TIMKA_PFG.setPart(record, "Reflectance", math.max(baseReflectance, gloss, finish.info.gloss * band*.72))
            if band > 0 then __TIMKA_PFG.markApplied(record, "wetFallback")
            elseif record.applied.wetFallback then record.applied.wetFallback = nil; stats.wetFallback -= 1 end
        end
    end

    __TIMKA_PFG.applyPart = function(part, record)
        for key, entry in pairs(record.props) do
            if part[key] ~= entry.last then
                record.props[key], record.blocked[key] = nil, true
                record.observed[key] = part[key]
                partConflicts[part] = record.blocked
            end
        end
        local permitted = __TIMKA_PFG.eligible(part)
        __TIMKA_PFG.registerSign(record, permitted and part.Material == Enum.Material.Neon and part:GetAttribute(fields[5]) == true)
        local demoLook = part:GetAttribute("TimkaVizualDemoLook")
        local strength = config.material * s.intensity
        local enabled = demoLook ~= nil or (flags.materials and strength > .01)
        local staysDry = not demoLook and part:GetAttribute("TimkaVizualDryOnly") == true
        local useWet = demoLook == "Wet" or (not demoLook and wetOn and not staysDry)
        local band = demoLook and (useWet and 1 or 0) or (staysDry and 0 or wetBand)
        local variantName = __TIMKA_PFG.authorValue(record, "MaterialVariant")
        local baseTransparency = __TIMKA_PFG.authorValue(record, "Transparency")
        local isMesh = part:IsA("MeshPart")
        local originalSurface = isMesh and __TIMKA_PFG.originalSurfaceOf(part, record)
        local surfaceKey = part:GetAttribute(fields[4])
        if type(surfaceKey) ~= "string" then surfaceKey = nil end
        local hint = part:GetAttribute(fields[1])
        local kind = enabled and permitted and __TIMKA_PFG.kindOf(part, hint, variantName, originalSurface, surfaceKey, baseTransparency)
        local info = kindInfo[kind]
        local dryName, wetName = part:GetAttribute(fields[2]), part:GetAttribute(fields[3])
        local meshAppearance = isMesh and (originalSurface or part.TextureID ~= "" or surfaceKey ~= nil)
        local dryAsset, wetAsset, dryLabel, wetLabel
        if info and meshAppearance then
            if surfaceKey and surfaceKey ~= "" and not record.blocked.SurfaceAppearance then
                dryLabel = surfaceKey .. "_Dry"
                dryAsset = __TIMKA_PFG.lookupSurface(dryLabel)
                if useWet then
                    wetLabel = surfaceKey .. "_Wet"
                    wetAsset = __TIMKA_PFG.lookupSurface(wetLabel)
                end
            end
        elseif info then
            dryAsset, dryLabel = __TIMKA_PFG.findVariant(part.Material, kind, "_Dry", dryName)
            if useWet then wetAsset, wetLabel = __TIMKA_PFG.findVariant(part.Material, kind, "_Wet", wetName) end
        end
        -- Catalogue revisions invalidate lookups. A part only rebuilds when its own bindings change.
        local signature = {permitted, enabled, useWet, demoLook or false, part.Material, variantName,
            originalSurface or false, isMesh and part.TextureID or false, surfaceKey or false,
            dryLabel or false, wetLabel or false, kind or false, dryAsset or false, wetAsset or false,
            record.blocked.SurfaceAppearance == true,record.blocked.MaterialVariant == true,
            record.waitingForCache and capacityRevision or 0,record.textureRevision and textureRevision or 0}
        local previous = record.signature
        local same = previous ~= nil
        if previous then
            for i, value in ipairs(signature) do if value ~= previous[i] then same = false; break end end
        end
        if same then
            for asset, revision in pairs(record.dependencies) do
                local watch = resourceSignals[asset]
                if not watch or watch.revision ~= revision then same = false; break end
            end
        end
        if same then __TIMKA_PFG.applyFinish(record, strength, band); return end
        __TIMKA_PFG.restorePart(part, record)
        record.signature = signature
        if not permitted or not enabled or not info then
            __TIMKA_PFG.clearDependencies(record)
            record.textureRevision,record.waitingForCache = nil,nil
            signature[#signature-1],signature[#signature] = 0,0
            if not permitted then __TIMKA_PFG.markApplied(record, "ineligible"); return end
            __TIMKA_PFG.markApplied(record, "processed")
            if enabled and part.Material ~= Enum.Material.Neon then
                __TIMKA_PFG.report(record, "unmatched", "Тип материала: " .. part.Material.Name)
            end
            return
        end
        __TIMKA_PFG.markApplied(record, "processed")
        record.checked = {}
        record.waitingForCache = false
        local wetMap = false
        if meshAppearance then
            if dryLabel then
                local function pick(asset, name, missing)
                    if not asset then
                        __TIMKA_PFG.report(record, missing, "SurfaceAppearance " .. name)
                        return nil
                    end
                    local valid, verified = __TIMKA_PFG.acceptable(record, asset)
                    if valid then return asset, verified end
                    return nil
                end
                local template, verified
                if useWet then
                    template, verified = pick(wetAsset, wetLabel, "missingWet")
                    wetMap = template ~= nil
                end
                if not template then template, verified = pick(dryAsset, dryLabel, "missingSurface") end
                if template then
                    local clone = template:Clone()
                    if clone then
                        clone:SetAttribute("TimkaVizualOwned", true)
                        record.clone = clone
                        if originalSurface then
                            record.surface = originalSurface
                            __TIMKA_PFG.setSurfaceParent(record, originalSurface, nil)
                        end
                        clone.Parent = part
                        __TIMKA_PFG.markApplied(record, "surfaces")
                        if verified then __TIMKA_PFG.markApplied(record, "verified") end
                    else
                        wetMap = false
                        __TIMKA_PFG.report(record, "missingSurface", template.Name .. " / Archivable")
                    end
                end
            elseif originalSurface then
                local valid, verified = __TIMKA_PFG.acceptable(record, originalSurface)
                if valid then __TIMKA_PFG.markApplied(record, "surfaces") end
                if verified then __TIMKA_PFG.markApplied(record, "verified") end
                if useWet then __TIMKA_PFG.report(record, "missingWet", kind .. " / TimkaVizualSurfaceKey для мокрого шаблона") end
            else
                __TIMKA_PFG.report(record, "missingSurface", kind .. " / TimkaVizualSurfaceKey для MeshPart")
            end
        else
            local function pick(asset, name, missing)
                if not asset then __TIMKA_PFG.report(record, missing, "MaterialVariant " .. name); return nil end
                local valid, verified = __TIMKA_PFG.acceptable(record, asset)
                if valid then return asset, verified end
                return nil
            end
            local variant, verified
            if useWet then
                variant, verified = pick(wetAsset, wetLabel, "missingWet")
                wetMap = variant ~= nil
            end
            if not variant then variant, verified = pick(dryAsset, dryLabel, "missingVariant") end
            if variant then
                if part.MaterialVariant ~= variant.Name and not record.blocked.MaterialVariant then
                    local physical = part.CurrentPhysicalProperties
                    __TIMKA_PFG.setPart(record, "MaterialVariant", variant.Name)
                    if part.CustomPhysicalProperties == nil and part.CurrentPhysicalProperties ~= physical then
                        __TIMKA_PFG.setPart(record, "CustomPhysicalProperties", physical)
                    end
                end
                if part.MaterialVariant == variant.Name then
                    __TIMKA_PFG.markApplied(record, "variants")
                    if verified then __TIMKA_PFG.markApplied(record, "verified") end
                else
                    wetMap = false
                end
            end
        end
        if not (originalSurface or record.clone or demoLook) then
            record.finish = {kind=kind, info=info, wet=wetMap,
                glass=kind == "Glass" and part.Material == Enum.Material.Glass}
            __TIMKA_PFG.applyFinish(record, strength, band)
        end
        if wetMap then __TIMKA_PFG.markApplied(record, "wetMaps") end
        record.textureRevision = record.applied.pendingTextures or record.applied.missingTextures or nil
        signature[#signature-1] = record.waitingForCache and capacityRevision or 0
        signature[#signature] = record.textureRevision and textureRevision or 0
        __TIMKA_PFG.clearDependencies(record, record.checked)
        record.checked = nil
    end

    __TIMKA_PFG.updateSigns = function(dt)
        neonAge += dt
        if neonAge < .34 then return end
        neonAge = 0
        local cap = (mobile and ({0,2,5,8}) or ({0,3,7,13}))[tier]
        local reach = (mobile and ({0,28,47,63}) or ({0,34,60,92}))[tier]
        local worst,worstScore
        local power = config.neon * s.intensity
        for record in pairs(emitters) do
            local part = record.part
            local distance = viewPosition and (part.Position - viewPosition).Magnitude or math.huge
            local authoredLight = false
            for _, child in ipairs(part:GetChildren()) do
                if child ~= record.neon and child:IsA("Light") then authoredLight = true; break end
            end
            if power <= .015 or distance > reach*1.12 or stats.neon > cap or not __TIMKA_PFG.eligible(part) or authoredLight
                or record.neon.Parent ~= part or record.neonFace ~= part:GetAttribute("TimkaVizualNeonFace")
                or part.Material ~= Enum.Material.Neon then __TIMKA_PFG.dropNeon(record)
            else
                local light = record.neon
                local fade = 1-__TIMKA_PFG.smoothstep(reach*.74,reach*1.12,distance)
                local sx, sy, sz = part.Size.X, part.Size.Y, part.Size.Z
                local sizeFactor = math.clamp(math.sqrt(math.max(sx*sy,sy*sz,sx*sz))/4,.52,1.32)
                local fill = power*fade*sizeFactor*(light:IsA("SurfaceLight") and 1.07 or .68)
                light.Brightness += (math.min(fill,1.05)-light.Brightness)*.46
                light.Color = light.Color:Lerp(production.signTint(part),.6)
                local reachGoal = production.premium[basePreset].signRange*(.50+power*.46)*(.86+.14*sizeFactor)
                light.Range += (reachGoal-light.Range)*.52
                local score = production.signPriority(part,viewPosition,viewDirection)
                if not worstScore or score > worstScore then worst,worstScore = record,score end
            end
        end
        if power <= .015 or cap == 0 or not viewPosition then return end
        local replaced = false
        for _ = 1, math.min(mobile and 10 or 18,#signs) do
            if signCursor > #signs then signCursor = 1 end
            local record = signs[signCursor]
            signCursor += 1
            local part = record.part
            if not record.neon and __TIMKA_PFG.eligible(part) and (part.Position-viewPosition).Magnitude < reach*.88
                and not part:FindFirstChildWhichIsA("Light") then
                local hasSlot = stats.neon < cap
                if not hasSlot and worst and not replaced and production.signPriority(part,viewPosition,viewDirection) < worstScore*.70 then
                    __TIMKA_PFG.dropNeon(worst)
                    hasSlot,replaced = true,true
                end
                if not hasSlot then continue end
                local face = part:GetAttribute("TimkaVizualNeonFace")
                local direction = type(face) == "string" and table.find({"Front","Back","Left","Right","Top","Bottom"},face)
                local light = Instance.new(direction and "SurfaceLight" or "PointLight")
                if direction then light.Face,light.Angle = Enum.NormalId[face], 112 end
                light.Name = "TimkaVizualSignLight"
                light.Color,light.Brightness = production.signTint(part),power*.12
                light.Range, light.Shadows = production.premium[basePreset].signRange*(.5+power*.5), false
                light.Parent = part
                record.neon, record.neonFace, emitters[record] = light, face, true
                stats.neon += 1
            end
        end
    end

    __TIMKA_PFG.traverseBatch = function()
        local budget = ({6, 11, 17, 25})[tier]
        if fps > 0 and fps < 30 then budget = math.max(3, math.floor(budget*.55)) end
        for _ = 1, math.min(budget*2, enrollment.pending) do
            local record = enrollment.pop()
            if not record then break end
            __TIMKA_PFG.track(record.part)
        end
        work.discover(budget * 3)
        for _ = 1, budget do
            local record = work.pop()
            if not record then break end
            __TIMKA_PFG.applyPart(record.part, record)
        end
        stats.pending = work.pending + work.remaining + enrollment.pending
    end

    __TIMKA_PFG.chooseTier = function(): (number, string)
        local desired = quality == "Auto" and autoTier or table.find(tierNames, quality)
        local fpsMode = c.fpsMode()
        local limit = fpsMode == "max" and 1 or (fpsMode == "balance" and 2 or 4)
        local reason = limit < 4 and (limit == 1 and "FPS Boost · максимум (предел Low)" or "FPS Boost · баланс (предел Medium)")
            or (quality == "Auto" and (mobile and "Auto · мобильный профиль (предел High)" or "Auto · адаптация к частоте кадров"))
            or "Ручной уровень"
        return math.min(desired, limit), reason
    end

    __TIMKA_PFG.ensure = function(class)
        local parent = class == "Clouds" and terrain or Lighting
        local object = sceneNodes[class]
        if object and object.Parent == parent then return object end
        if object then object:Destroy() end
        object = Instance.new(class)
        object.Name = "TimkaVizual" .. class
        object:SetAttribute("TimkaVizualOwned", true)
        if object:IsA("PostEffect") then object.Enabled = false end
        if class == "Clouds" then object.Cover, object.Density = 0,.35 end
        sceneNodes[class] = object
        object.Parent = parent
        return object
    end

    __TIMKA_PFG.managePost = function(class, props)
        local function disableAuthored(parent)
            if not parent then return end
            for _, object in ipairs(parent:GetChildren()) do
                if object.ClassName == class and object ~= sceneNodes[class] then __TIMKA_PFG.write(object, "Enabled", false) end
            end
        end
        disableAuthored(Lighting)
        disableAuthored(World.CurrentCamera)
        local object = __TIMKA_PFG.ensure(class)
        for key, value in pairs(props) do __TIMKA_PFG.write(object, key, value) end
        __TIMKA_PFG.write(object, "Enabled", true)
        return object
    end

    __TIMKA_PFG.blendWrite = function(object, key, value, strength)
        __TIMKA_PFG.write(object, key, __TIMKA_PFG.mix(__TIMKA_PFG.original(object, key), value, strength))
    end

    __TIMKA_PFG.setWeather = function(owner)
        if weatherOwner == owner then return end
        weatherOwner = owner
        c.setWeatherOwner(owner)
        if live then sceneDirty = true end
    end

    __TIMKA_PFG.stopRain = function()
        if rainBound then RunService:UnbindFromRenderStep(rainBinding); rainBound = false end
        if rainHost then rainHost:Destroy() end
        rainHost,rainEmitter,rainVeil,rainTexture = nil,nil,nil,nil
        rainAudio.wanted,rainPower = nil,0
    end

    __TIMKA_PFG.clearRainSound = function()
        if rainAudio.sound then rainAudio.sound:Destroy() end
        rainAudio.sound,rainAudio.id = nil,nil
        rainAudio.volume,rainAudio.silent,rainAudio.started,rainAudio.paused = 0,0,false,false
    end

    __TIMKA_PFG.stepRainSound = function(dt, outdoors)
        local audio = rainAudio
        local sound = audio.sound
        if sound and sound.Parent ~= SoundService then __TIMKA_PFG.clearRainSound(); sound = nil end
        local localOwner = weatherOwner == "rain" and rainHost ~= nil
        local audible = localOwner and outdoors and audio.wanted ~= nil and audio.wanted == audio.id
        local goal = audible and sound and sound.IsLoaded and rainPower*.34 or 0
        local step = math.min(dt,.25)
        audio.volume += (goal-audio.volume)*(1-math.exp(-step*(audible and 4.5 or 5.2)))
        if not audible and audio.volume < .002 then audio.volume = 0 end
        if sound and goal == 0 and audio.volume == 0 and (not localOwner or audio.id ~= audio.wanted) then
            __TIMKA_PFG.clearRainSound()
            sound = nil
        end
        if not sound and localOwner and audio.wanted then
            sound = Instance.new("Sound")
            sound.Name,sound.SoundId = "TimkaVizualRainSound",audio.wanted
            sound.Looped,sound.Volume = true,0
            sound.Parent = SoundService
            audio.sound,audio.id = sound,audio.wanted
        end
        if not sound then return end
        if audible and sound.IsLoaded then
            audio.silent = 0
            if not audio.started then
                sound:Play()
                audio.started = true
            elseif audio.paused then
                sound:Resume()
                audio.paused = false
            end
        elseif audio.volume == 0 then
            audio.silent += step
            if audio.started and not audio.paused and audio.silent >= 1.25 then
                sound:Pause()
                audio.paused = true
            end
        end
        sound.Volume = sound.IsLoaded and audio.volume or 0
    end

    __TIMKA_PFG.followRain = function()
        local camera = World.CurrentCamera
        if camera and rainHost then
            local view = camera:GetRenderCFrame()
            local direction = view.LookVector
            local lateral = Vector3.new(direction.X, 0, direction.Z)
            rainHost.CFrame = CFrame.new(view.Position + lateral*9 + Vector3.new(0, 18, 0))
        end
    end

    __TIMKA_PFG.updateRain = function()
        rainDirty = false
        local power = __TIMKA_PFG.desiredRain()
        splashTexture = resources.ready("TimkaSplashTexture")
        puddleMask = resources.ready("TimkaPuddleMask")
        if power <= .015 then
            rainStatus = oldWeather == "snow" and config.rain*s.intensity > .015 and flags.atmosphere and "snow" or "off"
            __TIMKA_PFG.stopRain()
            __TIMKA_PFG.setWeather(s.intensity > .01 and "shared" or "scene")
            return
        end
        local texture, state = resources.rain()
        rainStatus = state
        if not texture or state ~= "ready" then
            __TIMKA_PFG.stopRain()
            __TIMKA_PFG.setWeather("shared")
            return
        end
        -- Отпускаем прежний эмиттер до включения S++. Укрытие не передаёт резерву управление дождём.
        __TIMKA_PFG.setWeather("rain")
        if not rainHost then
            rainHost = Instance.new("Part")
            rainHost.Name = "TimkaVizualRain"
            rainHost.Anchored, rainHost.CanCollide, rainHost.CanTouch, rainHost.CanQuery = true, false, false, false
            rainHost.Transparency, rainHost.CastShadow = 1, false
            rainHost.CFrame = CFrame.new(0, -9999, 0)
            rainEmitter = Instance.new("ParticleEmitter")
            rainEmitter.Name = "TimkaVizualDrops"
            rainEmitter:SetAttribute("TimkaVizualOwned", true)
            rainEmitter.Enabled = false
            rainEmitter.Shape = Enum.ParticleEmitterShape.Box
            rainEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
            rainEmitter.EmissionDirection = Enum.NormalId.Bottom
            rainEmitter.Color = ColorSequence.new(rgb(192,214,235))
            rainEmitter.Parent, rainHost.Parent = rainHost, World
            __TIMKA_PFG.followRain()
            RunService:BindToRenderStep(rainBinding, Enum.RenderPriority.Camera.Value + 1, __TIMKA_PFG.followRain)
            rainBound = true
            roofAge = 1
        end
        local width = ({24, 31, 39, 45})[tier]
        rainHost.Size = Vector3.new(width, 1, width)
        if rainTexture ~= texture then rainEmitter.Texture, rainTexture = texture, texture end
        rainPower = power
        production.rainEmitter(rainEmitter,power,false)
        local volume = ({31,57,104,161})[tier] * (.27+.73*power)*math.min(1,power*3.3)
        local secondary = tier >= 3 and power >= .35
        rainEmitter.Rate = volume * (secondary and .76 or 1)
        if secondary then
            if not rainVeil then
                rainVeil = Instance.new("ParticleEmitter")
                rainVeil.Name = "TimkaVizualDropsFar"
                rainVeil:SetAttribute("TimkaVizualOwned",true)
                rainVeil.Enabled = false
                rainVeil.Shape, rainVeil.ShapeStyle = Enum.ParticleEmitterShape.Box,Enum.ParticleEmitterShapeStyle.Volume
                rainVeil.EmissionDirection = Enum.NormalId.Bottom
                rainVeil.Color = ColorSequence.new(rgb(201,218,233))
                rainVeil.Parent = rainHost
            end
            rainVeil.Texture, rainVeil.Rate = texture, volume*.36
            production.rainEmitter(rainVeil,power,true)
        elseif rainVeil then
            rainVeil:Destroy()
            rainVeil = nil
        end
        local root = resources.root()
        local rawAudio = root and root:GetAttribute("TimkaRainSound")
        local digits = type(rawAudio) == "string" and (rawAudio:match("^rbxassetid://([1-9]%d*)$") or rawAudio:match("^([1-9]%d*)$"))
        rainAudio.wanted = digits and #digits <= 20 and "rbxassetid://" .. digits or nil
    end

    __TIMKA_PFG.sceneStep = function(dt)
        if not sceneTransition then return end
        local tween = sceneTransition
        tween.age, tween.step = tween.age+dt, tween.step+dt
        if tween.step < .047 then return end
        tween.step = 0
        local t = __TIMKA_PFG.smoothstep(0, tween.seconds, tween.age)
        for _, row in ipairs(tween.rows) do
            local object, key, from, to = row[1], row[2], row[3], row[4]
            if object == Lighting or object.Parent then
                if key == "ClockTime" then
                    __TIMKA_PFG.write(object, key, (from + ((to-from+12)%24-12)*t)%24)
                elseif typeof(to) == "Color3" or type(to) == "number" then
                    if object == Lighting and key == "ExposureCompensation" then
                        to = math.clamp(to+adapt+stormFlash-tween.exposureOffset,-3,3)
                    end
                    __TIMKA_PFG.write(object, key, __TIMKA_PFG.mix(from, to, t))
                else
                    __TIMKA_PFG.write(object, key, to)
                end
            end
        end
        if t >= 1 then sceneTransition = nil end
    end

    __TIMKA_PFG.commitScene = function()
        for object, props in pairs(saved) do
            local targets = sceneTarget[object]
            for key, entry in pairs(props) do
                if not targets or targets[key] == nil then
                    if object[key] == entry.last then object[key] = entry.original end
                    props[key] = nil
                end
            end
            if next(props) == nil then saved[object] = nil end
        end
        local rows = {}
        for object, targets in pairs(sceneTarget) do
            for key, value in pairs(targets) do
                local before = object[key]
                __TIMKA_PFG.write(object,key,before)
                if before ~= value or (object == Lighting and key == "ExposureCompensation") then
                    rows[#rows+1] = {object, key, before, value}
                end
            end
        end
        sceneTarget = nil
        sceneTransition = {rows=rows,age=0,step=0,seconds=tier <= 2 and .49 or .82,exposureOffset=adapt+stormFlash}
    end

    __TIMKA_PFG.applyScene = function()
        sceneDirty = false
        if not live then return end
        __TIMKA_PFG.observeScene()
        focusNode = nil
        local strength = s.intensity
        if strength <= .01 then
            sceneTransition, exposureTarget = nil, nil
            __TIMKA_PFG.restoreSceneProperties()
            for class, object in pairs(sceneNodes) do object:Destroy(); sceneNodes[class] = nil end
            rainStatus = "off"
            __TIMKA_PFG.stopRain()
            rainDecor.clear()
            __TIMKA_PFG.setWeather("scene")
            return
        end
        sceneTarget, collecting = {}, true
        local shot = production.premium[basePreset]
        local weatherClouds, weatherFill = production.weather(oldWeather,oldWeatherPower or .5)
        if not flags.atmosphere then weatherClouds, weatherFill = nil, 0 end
        if oldWeather == "off" and __TIMKA_PFG.desiredRain() > .015 then
            weatherClouds, weatherFill = production.weather("rain",__TIMKA_PFG.desiredRain())
        end
        shaftCloudLoss = math.max(weatherFill,__TIMKA_PFG.desiredRain()*.61)
        local actualClock = Lighting.ClockTime
        local base = __TIMKA_PFG.original(Lighting, "ClockTime")
        local controlled = not flags.keepTime and not (blocked[Lighting] and blocked[Lighting].ClockTime)
        local clock = controlled and (base+((config.time-base+12)%24-12)*strength)%24 or actualClock
        local solarY = controlled and math.cos((clock-12)*math.pi/12) or Lighting:GetSunDirection().Y
        local day,sunset,postSunset,night = production.solar(solarY)
        local horizonWeight = math.clamp(sunset*shot.twilight*(1-weatherFill*.88),0,1.18)
        local sunrise = clock < 12
        local horizon = sunrise and rgb(253,218,176) or rgb(250,175,114)
        local twilightAir = sunrise and rgb(146,173,216) or rgb(119,140,187)
        if flags.shadows then
            __TIMKA_PFG.write(Lighting, "GlobalShadows", true)
            __TIMKA_PFG.blendWrite(Lighting,"ShadowSoftness",config.softness+(1-config.softness)*weatherFill*.48,strength)
        end
        if controlled then __TIMKA_PFG.write(Lighting, "ClockTime", clock) end
        local keyEnergy = config.light*(.82+.18*day+sunset*.10-night*.10-weatherFill*.27)
        __TIMKA_PFG.blendWrite(Lighting,"Brightness",math.max(.15,keyEnergy),strength)
        exposureTarget = __TIMKA_PFG.mix(__TIMKA_PFG.original(Lighting,"ExposureCompensation"),
            config.exposure+postSunset*.068+night*.048-weatherFill*.044,strength)
        __TIMKA_PFG.write(Lighting, "ExposureCompensation", math.clamp(exposureTarget+adapt+stormFlash,-3,3))
        __TIMKA_PFG.blendWrite(Lighting,"EnvironmentDiffuseScale",__TIMKA_PFG.mix(config.diffuse,.69,weatherFill*.64),strength)
        __TIMKA_PFG.blendWrite(Lighting,"EnvironmentSpecularScale",math.clamp(config.specular*(1+sunset*.075-weatherFill*.071),0,1),strength)
        local skyFill = config.outdoor:Lerp(rgb(63,80,113),night*.26+horizonWeight*.12)
        skyFill = skyFill:Lerp(twilightAir,postSunset*.22*(1-weatherFill*.7))
        skyFill = skyFill:Lerp(oldWeather=="snow" and rgb(142,162,183) or rgb(102,122,149),weatherFill*.35)
        __TIMKA_PFG.blendWrite(Lighting,"OutdoorAmbient",skyFill,strength)
        local interior = config.ambient:Lerp(rgb(43,54,76),night*.19):Lerp(rgb(114,122,145),weatherFill*.14)
        __TIMKA_PFG.blendWrite(Lighting,"Ambient",interior,strength)
        __TIMKA_PFG.blendWrite(Lighting, "ColorShift_Bottom", shot.fill, strength)
        local warmth = math.abs(config.temperature)
        local tint = white:Lerp(config.temperature >= 0 and rgb(255,237,208) or rgb(214,234,255), warmth)
        tint = tint:Lerp(horizon, horizonWeight*.083)
        local sunlight = black:Lerp(config.temperature >= 0 and rgb(105,63,27) or rgb(29,56,108), warmth)
        __TIMKA_PFG.blendWrite(Lighting, "ColorShift_Top", sunlight:Lerp(horizon, horizonWeight*.23), strength)
        local _, legacyFog = Bundle.premiumWeatherPolicy(weatherOwner, oldWeather)
        if flags.atmosphere or legacyFog then
            local atmosphere
            for _, object in ipairs(Lighting:GetChildren()) do
                if object:IsA("Atmosphere") and object ~= sceneNodes.Atmosphere then atmosphere = object; break end
            end
            if atmosphere and sceneNodes.Atmosphere then
                sceneNodes.Atmosphere:Destroy(); sceneNodes.Atmosphere = nil
            end
            atmosphere = atmosphere or __TIMKA_PFG.ensure("Atmosphere")
            local tintDensity = atmosphere == sceneNodes.Atmosphere and 0 or __TIMKA_PFG.original(atmosphere, "Density")
            local authoredDensity = flags.atmosphere and config.density or tintDensity
            local density = legacyFog and math.max(authoredDensity, oldWeather == "fog" and .38 or .30) or authoredDensity
            if flags.atmosphere then density = math.max(density,.16+weatherFill*.29) end
            __TIMKA_PFG.write(atmosphere, "Density", __TIMKA_PFG.mix(tintDensity, density, strength))
            local haze = legacyFog and math.max(config.haze, 1.65) or config.haze
            __TIMKA_PFG.blendWrite(atmosphere, "Haze",math.max(haze,.39+weatherFill*1.44),strength)
            if flags.atmosphere then
                __TIMKA_PFG.blendWrite(atmosphere, "Offset", shot.offset, strength)
                __TIMKA_PFG.blendWrite(atmosphere, "Glare", config.glare*(1-weatherFill*.84), strength)
                local scatter = config.sky:Lerp(horizon,horizonWeight*.34):Lerp(twilightAir,postSunset*.18)
                if weatherClouds then scatter = scatter:Lerp(weatherClouds.Color,weatherFill*.50) end
                local decay = config.decay:Lerp(twilightAir,postSunset*.33*(1-weatherFill*.8))
                __TIMKA_PFG.blendWrite(atmosphere,"Color",scatter,strength)
                __TIMKA_PFG.blendWrite(atmosphere,"Decay",decay,strength)
            end
        elseif sceneNodes.Atmosphere then
            sceneNodes.Atmosphere:Destroy(); sceneNodes.Atmosphere = nil
        end
        if terrain and flags.atmosphere and tier >= 2 then
            local authored = terrain:FindFirstChildWhichIsA("Clouds")
            if authored == sceneNodes.Clouds then
                for _, object in ipairs(terrain:GetChildren()) do
                    if object ~= authored and object:IsA("Clouds") then authored = object; break end
                end
            end
            if authored and authored ~= sceneNodes.Clouds and sceneNodes.Clouds then
                sceneNodes.Clouds:Destroy()
                sceneNodes.Clouds = nil
            end
            local cloud = authored or __TIMKA_PFG.ensure("Clouds")
            local data = shot.clouds
            for key, value in pairs(data) do
                local layer = weatherClouds and __TIMKA_PFG.mix(value,weatherClouds[key],.70) or value
                if key == "Color" then
                    layer = layer:Lerp(horizon,horizonWeight*.23):Lerp(twilightAir,postSunset*.24*(1-weatherFill))
                end
                __TIMKA_PFG.blendWrite(cloud,key,layer,strength)
            end
        elseif sceneNodes.Clouds then
            sceneNodes.Clouds:Destroy()
            sceneNodes.Clouds = nil
        end
        if flags.water and terrain then
            __TIMKA_PFG.blendWrite(terrain, "WaterColor", config.water, strength)
            __TIMKA_PFG.blendWrite(terrain, "WaterReflectance", config.reflect, strength)
            __TIMKA_PFG.blendWrite(terrain, "WaterTransparency", config.clarity, strength)
            __TIMKA_PFG.blendWrite(terrain, "WaterWaveSize", config.wave, strength)
            __TIMKA_PFG.blendWrite(terrain, "WaterWaveSpeed", config.waveSpeed, strength)
        end
        if flags.cinema then
            __TIMKA_PFG.managePost("ColorCorrectionEffect", {Brightness=0, Contrast=config.contrast * strength,
                Saturation=config.saturation * strength, TintColor=white:Lerp(tint, strength * .75)})
            if tier >= 2 and config.bloom > .01 then
                __TIMKA_PFG.managePost("BloomEffect", {Intensity=config.bloom * strength * (tier == 2 and .6 or 1),
                    Size=tier == 4 and shot.bloomSize or math.min(shot.bloomSize,23),
                    Threshold=math.max(config.bloomThreshold,1.34+.23*day)})
            end
            if tier >= 3 and config.rays > .01 then
                local sun = __TIMKA_PFG.smoothstep(-.08,.14,solarY)
                __TIMKA_PFG.managePost("SunRaysEffect", {Intensity=config.rays*strength*sun*(1-weatherFill*.94),Spread=shot.rays})
            end
            if tier >= 3 and config.dof > .01 then
                local amount = config.dof * strength * (tier == 3 and .72 or 1)
                focusNode = __TIMKA_PFG.managePost("DepthOfFieldEffect", {NearIntensity=amount*shot.near, FarIntensity=amount,
                    FocusDistance=config.focus, InFocusRadius=config.focusRadius})
            end
        end
        collecting = false
        __TIMKA_PFG.commitScene()
        __TIMKA_PFG.updateRain()
    end

    __TIMKA_PFG.updateCamera = function(dt)
        local camera = World.CurrentCamera
        local char = c.player.Character
        if char ~= cameraCharacter then
            cameraCharacter = char
            rayParams.FilterDescendantsInstances = char and {char} or {}
            roofAge, lastRoofPosition = 1, nil
            __TIMKA_PFG.setRainEnabled(false)
        end
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local view = camera and camera:GetRenderCFrame()
        local pos = view and view.Position
        viewPosition, viewDirection = pos, view and view.LookVector
        local probe = pos and root and (root.Position-pos).Magnitude < 24 and root.Position or pos
        local rainOutdoors = false
        roofAge, focusAge = roofAge + dt, focusAge + dt
        if not pos then
            __TIMKA_PFG.setRainEnabled(false)
            roofCovered, roofAge = true, 1
        else
            local moved = not lastRoofPosition or (pos-lastRoofPosition).Magnitude > 6
            local accelerated = moved and roofAge >= (mobile and .10 or .075)
            if (rainEmitter or tier >= 2) and (roofAge >= (rainEmitter and .19 or .5) or accelerated) then
                roofAge = 0
                lastRoofPosition = pos
                local up = Vector3.new(0, 155, 0)
                local covered = World:Raycast(probe, up, rayParams) ~= nil
                if not covered and (probe-pos).Magnitude > 4 then covered = World:Raycast(pos, up, rayParams) ~= nil end
                roofCovered = covered
            end
            if rainEmitter then
                rainOutdoors = not roofCovered
                __TIMKA_PFG.setRainEnabled(rainOutdoors)
            end
            if focusNode and not sceneTransition and flags.autofocus and focusAge >= (tier == 4 and .14 or .24) then
                local interval = focusAge
                focusAge = 0
                local hit = World:Raycast(pos, view.LookVector * 180, rayParams)
                local goal = hit and math.clamp(hit.Distance :: number, 7, 160) or config.focus
                __TIMKA_PFG.write(focusNode, "FocusDistance", __TIMKA_PFG.mix(focusNode.FocusDistance, goal, 1 - math.exp(-interval * 3.3)))
            end
        end
        __TIMKA_PFG.stepRainSound(dt,rainOutdoors)
        rainDecor.step(dt,camera,probe,rainOutdoors,rainPower,wetEase,tier,rainTexture,char,
            splashTexture,puddleMask,production.premium[basePreset].puddle)
    end

    __TIMKA_PFG.watchCamera = function()
        for _, connection in ipairs(cameraSignals) do connection:Disconnect() end
        table.clear(cameraSignals)
        local camera = World.CurrentCamera
        if camera then
            table.insert(cameraSignals, camera.ChildAdded:Connect(__TIMKA_PFG.invalidateScene))
            table.insert(cameraSignals, camera.ChildRemoved:Connect(__TIMKA_PFG.invalidateScene))
        end
        __TIMKA_PFG.setRainEnabled(false)
        sceneDirty, roofAge = true, 1
    end

    __TIMKA_PFG.sample = function(measured, seconds)
        if not measured then sampleTime, fps, quietSamples = 0, 0, 0; return end
        fps = measured
        sampleTime += seconds
        if sampleTime < 2 then return end
        sampleTime = 0
        if quality ~= "Auto" or c.fpsMode() == "max" or c.fpsMode() == "balance" then return end
        local maxTier = mobile and 3 or 4
        local threshold = mobile and 27 or 43
        if fps < threshold then
            autoTier, quietSamples = math.max(1, autoTier - 1), 0
        elseif fps >= (mobile and 46 or 56) then
            quietSamples += 1
            if quietSamples >= 3 then autoTier = math.min(maxTier, autoTier + 1); quietSamples = 0 end
        else
            quietSamples = 0
        end
    end

    __TIMKA_PFG.heartbeat = function(dt)
        local desired = __TIMKA_PFG.chooseTier()
        if tier ~= desired then tier, sceneDirty, rainDirty = desired, true, true end
        local selected, selectedPower = c.weatherMode(), __TIMKA_PFG.weatherIntensity()
        if selected ~= oldWeather or selectedPower ~= oldWeatherPower then
            oldWeather, oldWeatherPower, sceneDirty = selected, selectedPower, true
        end
        local step = math.min(dt, .25)
        -- Дождевой пресет высыхает при выключении осадков. Другие режимы могут задавать мокрость вручную.
        local precipitation = __TIMKA_PFG.desiredRain()
        local retainedWet = basePreset ~= "rain" and config.wet*s.intensity or 0
        local fromRain = precipitation*(.64+.50*config.wet)
        local goal = flags.materials and math.min(1,math.max(retainedWet,fromRain)) or 0
        -- Tagged wet finishes converge gradually. Existing hysteresis still bounds rebuilds.
        wetEase += (goal-wetEase) * (1-math.exp(-step*(goal > wetEase and .62 or .19)))
        if math.abs(wetEase-goal) < .003 then wetEase = goal end
        wetAge += step
        if wetAge >= (({.48,.37,.27,.22})[tier]) then
            wetAge = 0
            local nextWet = wetOn and wetEase >= .215 or wetEase >= .345
            local band = math.floor(wetEase*8+.5)/8
            if nextWet ~= wetOn or (band ~= wetBand and math.abs(wetEase-wetBand) > .086) then
                wetOn, wetBand, materialsDirty = nextWet, band, true
            end
        end
        observeAge += dt
        if observeAge >= .33 then
            observeAge = 0
            __TIMKA_PFG.observeScene()
            if resources.root() ~= knownAssets then watchAssets() end
        end
        skyAge, adaptAge = skyAge+step, adaptAge+step
        if skyAge >= .7 then
            skyAge = 0
            local engineTime = flags.keepTime or (blocked[Lighting] and blocked[Lighting].ClockTime)
            if engineTime then
                local band = math.floor(Lighting:GetSunDirection().Y*14)
                if band ~= sunBand then sunBand, sceneDirty = band, true end
            end
        end
        if sceneDirty then __TIMKA_PFG.applyScene() end
        if rainDirty then __TIMKA_PFG.updateRain() end
        if shaftTextureDirty then __TIMKA_PFG.refreshDemoTexture() end
        __TIMKA_PFG.sceneStep(step)
        __TIMKA_PFG.updateCamera(dt)
        if oldWeather == "storm" and flags.atmosphere and tier > 1 and not roofCovered then
            stormAge += step
            if stormAge >= stormWait then
                stormAge, stormWait, stormFlashing = 0,stormRng:NextNumber(7,15),true
            end
            local flash = stormFlashing and production.lightning(stormAge) or 0
            stormFlash = flash*(oldWeatherPower or .5)*s.intensity
        else
            stormAge, stormFlash, stormFlashing = 0,0,false
        end
        if adaptAge >= .12 then
            local interval = adaptAge
            adaptAge = 0
            local sun = Lighting:GetSunDirection()
            local daylight = production.solar(sun.Y)
            local sheltered = roofCovered and (.025+.153*daylight) or 0
            local overcast = rainEmitter and rainEmitter.Enabled and rainPower*.058 or 0
            local looking = not roofCovered and viewDirection and __TIMKA_PFG.smoothstep(.83,.995,viewDirection:Dot(sun)) or 0
            local target = tier >= 2 and math.clamp((sheltered+overcast-looking*daylight*.12)*s.intensity,-.14,.20) or 0
            adapt += (target-adapt)*(1-math.exp(-interval*(target > adapt and .82 or 1.72)))
            if math.abs(adapt-target) < .003 then adapt = target end
        end
        if exposureTarget and not sceneTransition then
            local target = math.clamp(exposureTarget+adapt+stormFlash,-3,3)
            if math.abs(Lighting.ExposureCompensation-target) > .001 then __TIMKA_PFG.write(Lighting,"ExposureCompensation",target) end
        end
        if materialsDirty then
            materialsDirty = false
            __TIMKA_PFG.syncLookups()
            work.sweep()
        end
        __TIMKA_PFG.traverseBatch()
        __TIMKA_PFG.updateSigns(dt)
        local lightShafts = flags.cinema and config.rays*s.intensity*(1-shaftCloudLoss)^1.55 or 0
        local rayTint = config.sky:Lerp(rgb(179,197,225),shaftCloudLoss*.45)
        shafts:step(step,World.CurrentCamera,tier == 4 and (mobile and 3 or 5) or (tier == 3 and 2 or 0),lightShafts,rayTint)
    end

    __TIMKA_PFG.connect = function(signal, callback)
        table.insert(scopes, signal:Connect(callback))
    end

    __TIMKA_PFG.catalogChanged = function()
        assetRevision += 1
        materialsDirty = true
    end

    __TIMKA_PFG.releaseCatalog = function(catalog, item)
        local connections = catalog[item]
        if not connections then return end
        for _, connection in ipairs(connections) do connection:Disconnect() end
        catalog[item] = nil
    end

    __TIMKA_PFG.clearCatalog = function(catalog)
        for item in pairs(catalog) do __TIMKA_PFG.releaseCatalog(catalog, item) end
    end

    __TIMKA_PFG.watchEntry = function(catalog, item, variant)
        if catalog[item] then return end
        local connections = {item:GetPropertyChangedSignal("Name"):Connect(__TIMKA_PFG.catalogChanged)}
        if variant then
            connections[2] = item:GetPropertyChangedSignal("BaseMaterial"):Connect(__TIMKA_PFG.catalogChanged)
        end
        catalog[item] = connections
    end

    watchAssets = function()
        for _, connection in ipairs(assetSignals) do connection:Disconnect() end
        table.clear(assetSignals)
        __TIMKA_PFG.clearCatalog(surfaceCatalog)
        local assets = resources.root()
        knownAssets = assets
        if assets then
            local function discover(item)
                if item:IsA("SurfaceAppearance") or item.Parent == assets then
                    __TIMKA_PFG.watchEntry(surfaceCatalog, item, false)
                    __TIMKA_PFG.catalogChanged()
                end
            end
            for _, item in ipairs(assets:GetDescendants()) do discover(item) end
            table.insert(assetSignals, assets.DescendantAdded:Connect(discover))
            table.insert(assetSignals, assets.DescendantRemoving:Connect(function(item)
                if surfaceCatalog[item] then __TIMKA_PFG.releaseCatalog(surfaceCatalog, item); __TIMKA_PFG.catalogChanged() end
            end))
            for _, attribute in ipairs({"TimkaRainTexture", "TimkaRainSound", "TimkaSplashTexture", "TimkaPuddleMask"}) do
                table.insert(assetSignals, assets:GetAttributeChangedSignal(attribute):Connect(function() rainDirty = true end))
            end
            table.insert(assetSignals,assets:GetAttributeChangedSignal("TimkaSunShaftTexture"):Connect(function()
                shaftTextureDirty = true
            end))
        end
        assetRevision += 1
        materialsDirty,rainDirty,shaftTextureDirty = true,true,true
    end

    __TIMKA_PFG.start = function()
        if live then return end
        __TIMKA_PFG.setWeather("scene")
        c.takeLegacy(true)
        live = true
        oldWeather, oldWeatherPower = c.weatherMode(), __TIMKA_PFG.weatherIntensity()
        tier = __TIMKA_PFG.chooseTier()
        __TIMKA_PFG.watchCamera()
        cameraWatch = World:GetPropertyChangedSignal("CurrentCamera"):Connect(__TIMKA_PFG.watchCamera)
        __TIMKA_PFG.connect(Lighting.ChildAdded, __TIMKA_PFG.invalidateScene)
        __TIMKA_PFG.connect(Lighting.ChildRemoved, __TIMKA_PFG.invalidateScene)
        if terrain then
            __TIMKA_PFG.connect(terrain.ChildAdded,__TIMKA_PFG.invalidateScene)
            __TIMKA_PFG.connect(terrain.ChildRemoved,__TIMKA_PFG.invalidateScene)
        end
        __TIMKA_PFG.connect(Collection:GetInstanceAddedSignal(tag), __TIMKA_PFG.schedulePart)
        __TIMKA_PFG.connect(Collection:GetInstanceRemovedSignal(tag), __TIMKA_PFG.untrack)
        local function discoverVariant(item)
            if item:IsA("MaterialVariant") then
                __TIMKA_PFG.watchEntry(variantCatalog, item, true)
                __TIMKA_PFG.catalogChanged()
            end
        end
        __TIMKA_PFG.connect(Materials.DescendantAdded, discoverVariant)
        __TIMKA_PFG.connect(Materials.DescendantRemoving, function(item)
            if variantCatalog[item] then __TIMKA_PFG.releaseCatalog(variantCatalog, item); __TIMKA_PFG.catalogChanged() end
        end)
        for _, item in ipairs(Materials:GetDescendants()) do discoverVariant(item) end
        local function rootChanged(child)
            if child.Name == "TimkaVizualAssets" then task.defer(function() if live then watchAssets() end end) end
        end
        __TIMKA_PFG.connect(Storage.ChildAdded, rootChanged)
        __TIMKA_PFG.connect(Storage.ChildRemoved, rootChanged)
        watchAssets()
        for _, part in ipairs(Collection:GetTagged(tag)) do __TIMKA_PFG.schedulePart(part) end
        __TIMKA_PFG.applyScene()
        fpsUnsubscribe = c.subscribeFPS(__TIMKA_PFG.sample)
        frameConnection = RunService.Heartbeat:Connect(__TIMKA_PFG.heartbeat)
    end

    __TIMKA_PFG.stop = function(holdConflicts)
        if not live then return end
        live = false
        if frameConnection then frameConnection:Disconnect(); frameConnection = nil end
        if cameraWatch then cameraWatch:Disconnect(); cameraWatch = nil end
        if fpsUnsubscribe then fpsUnsubscribe(); fpsUnsubscribe = nil end
        for _, list in ipairs({scopes, cameraSignals, assetSignals}) do
            for _, connection in ipairs(list) do connection:Disconnect() end
            table.clear(list)
        end
        __TIMKA_PFG.stopRain()
        __TIMKA_PFG.clearRainSound()
        rainDecor.clear()
        shafts:clear()
        rainStatus = "off"
        sceneTransition, exposureTarget = nil, nil
        __TIMKA_PFG.observeScene()
        __TIMKA_PFG.restoreSceneProperties()
        if not holdConflicts then table.clear(blocked); table.clear(partConflicts) end
        for _, object in pairs(sceneNodes) do object:Destroy() end
        table.clear(sceneNodes)
        for part in pairs(parts) do __TIMKA_PFG.untrack(part) end
        for part in pairs(enrolling) do __TIMKA_PFG.cancelEnrollment(part) end
        __TIMKA_PFG.clearCatalog(variantCatalog)
        __TIMKA_PFG.clearCatalog(surfaceCatalog)
        knownAssets = nil
        table.clear(variantCache)
        table.clear(surfaceCache)
        signCursor, focusNode, tier, stats.pending = 1, nil, 0, 0
        viewPosition, viewDirection, lastRoofPosition, cameraCharacter = nil, nil, nil, nil
        rayParams.FilterDescendantsInstances = {}
        wetEase, wetBand, wetOn, wetAge, neonAge = 0, 0, false, 0, 0
        adapt, adaptAge, skyAge, sunBand, roofAge, roofCovered = 0, 0, 0, nil, 1, false
        stormAge, stormWait, stormFlash, stormFlashing = 0,7,0,false
        splashTexture, puddleMask, shaftCloudLoss = nil,nil,0
        sceneDirty,materialsDirty,rainDirty,shaftTextureDirty = false,false,false,false
        sampleTime, fps, quietSamples = 0, 0, 0
    end

    __TIMKA_PFG.render = function()
        if closed then return end
        if s.mode == "premium" and not s.before then
            if demo and not demo.Parent then demo.Parent = World; shaftTextureDirty = true end
            if live then sceneDirty, materialsDirty = true, true else __TIMKA_PFG.start() end
        else
            __TIMKA_PFG.setWeather("scene")
            __TIMKA_PFG.stop(s.before)
            if demo then demo.Parent = nil end
            c.takeLegacy(s.mode ~= "legacy")
            if s.mode == "legacy" then __TIMKA_PFG.setWeather("legacy") end
        end
    end

    function s.select(id)
        local custom = id == "custom" and book.slots["slot" .. book.selected]
        local selection = presets[custom and custom.base or id]
        if not selection then return end
        currentPreset, basePreset, config = id, custom and custom.base or id, table.clone(selection)
        if custom then
            for key, value in pairs(custom.values) do config[key] = value end
            for key, value in pairs(custom.flags) do flags[key] = value end
            quality, s.intensity = custom.quality, custom.intensity
        end
        s.current = currentPreset
        if s.mode ~= "premium" then s.mode = "premium"; s.before = false end
        __TIMKA_PFG.render()
    end

    function s.edit(key: string, value: any)
        local range = ranges[key]
        if not range or type(value) ~= "number" or value ~= value then return end
        config[key] = math.clamp(value, range[1], range[2])
        if live then
            sceneDirty = true
            if key == "wet" or key == "material" or key == "neon" then materialsDirty = true end
        end
    end

    function s.get(key) return config[key] end
    function s.setFlag(key, value)
        if flags[key] == nil then return end
        flags[key] = value == true
        if live then
            sceneDirty = true
            if key == "materials" then materialsDirty = true end
        end
    end
    function s.setIntensity(value) s.intensity = math.clamp(value, 0, 1); __TIMKA_PFG.render() end
    function s.setQuality(value)
        if value ~= "Auto" and not table.find(tierNames, value) then return end
        quality, quietSamples = value, 0
    end
    function s.getQuality() return quality end
    __TIMKA_PFG.saveBook = function()
        if not preview then c.savePresets(presetSchema.clean(book)) end
    end

    function s.selectSlot(index)
        if index ~= 1 and index ~= 2 and index ~= 3 then return end
        book.selected = index
        __TIMKA_PFG.saveBook()
    end
    function s.getSlot() return book.selected end
    function s.storeCustom()
        local values = {}
        for key in pairs(ranges) do values[key] = config[key] end
        book.slots["slot" .. book.selected] = {base=basePreset, flags=table.clone(flags), values=values,
            intensity=s.intensity, quality=quality}
        s.current, currentPreset = "custom", "custom"
        __TIMKA_PFG.saveBook()
    end
    function s.hasCustom() return book.slots["slot" .. book.selected] ~= nil end
    function s.reloadPresets(data)
        local received = presetSchema.clean(data)
        if preview then
            book = presetSchema.clean(c.mergePresets(preview.book, book, received))
            preview.book = received
        else
            book = received
        end
    end
    function s.exportPresets()
        return HttpService:JSONEncode(presetSchema.clean(book))
    end
    function s.importPresets(encoded)
        if type(encoded) ~= "string" or #encoded > presetSchema.maxBytes or #encoded < 2 then
            return false, "Вставь JSON до 8 КБ"
        end
        local ok, decoded = pcall(HttpService.JSONDecode, HttpService, encoded)
        if not ok then return false, "Не удалось прочитать JSON" end
        local valid, message = presetSchema.clean(decoded, true)
        if not valid then return false, message end
        -- Import merges nonempty validated slots. It never clears an existing slot by omission.
        for key, value in pairs(valid.slots) do book.slots[key] = value end
        book.selected = valid.selected
        if valid.shortcuts then book.shortcuts = valid.shortcuts end
        __TIMKA_PFG.saveBook()
        return true, "Пресеты импортированы"
    end
    function s.hasPreview() return preview ~= nil end
    function s.startPreview()
        if preview then return end
        preview = {config=table.clone(config), preset=currentPreset, base=basePreset, mode=s.mode, before=s.before,
            flags=table.clone(flags), intensity=s.intensity, quality=quality, book=presetSchema.clean(book)}
        s.mode, s.before = "premium", false
        __TIMKA_PFG.render()
    end
    function s.finishPreview(keep)
        if not preview then return end
        if not keep then
            config, currentPreset, basePreset, s.current = preview.config, preview.preset, preview.base, preview.preset
            s.mode, s.before, s.intensity, quality, book = preview.mode, preview.before, preview.intensity, preview.quality, preview.book
            for key, value in pairs(preview.flags) do flags[key] = value end
        end
        preview = nil
        if keep then __TIMKA_PFG.saveBook() end
        __TIMKA_PFG.render()
    end
    function s.compare()
        if s.mode ~= "premium" then return end
        s.before = not s.before
        __TIMKA_PFG.render()
    end
    function s.setMode(mode)
        if mode ~= "original" and mode ~= "premium" and mode ~= "legacy" then return end
        if preview then s.finishPreview(false) end
        if mode ~= "premium" then
            __TIMKA_PFG.destroyDemo()
            table.clear(blocked)
            table.clear(partConflicts)
        end
        preview, s.mode, s.before = nil, mode, false
        __TIMKA_PFG.render()
    end

    function s.runShortcut(action)
        if closed then return false end
        if action == "toggle" then
            s.setMode(s.mode == "premium" and "legacy" or "premium")
        elseif action == "next" then
            local index = table.find(presetOrder, currentPreset) or 0
            s.select(presetOrder[index % #presetOrder + 1])
        elseif action == "compare" and s.mode == "premium" then
            s.compare()
        else
            return false
        end
        return true
    end

    function s.shortcuts() return table.clone(book.shortcuts or presetSchema.shortcutDefaults) end
    function s.setShortcut(action, key)
        if not table.find(presetSchema.shortcutOrder, action) then return false end
        local previous = s.shortcuts()
        previous[action] = key
        local value = presetSchema.cleanShortcuts(previous)
        if not value then return false end
        book.shortcuts = value
        __TIMKA_PFG.saveBook()
        return true
    end
    function s.enableShortcuts(enabled)
        book.shortcuts = s.shortcuts()
        book.shortcuts.enabled = enabled == true
        __TIMKA_PFG.saveBook()
    end
    function s.resetShortcuts()
        book.shortcuts = table.clone(presetSchema.shortcutDefaults)
        __TIMKA_PFG.saveBook()
    end
    function s.keypress(key)
        local assigned = book.shortcuts or presetSchema.shortcutDefaults
        if not assigned.enabled then return false end
        for _, action in ipairs(presetSchema.shortcutOrder) do
            if key.Name == assigned[action] then return s.runShortcut(action) end
        end
        return false
    end

    function s.retryResources()
        resources.retry()
        capacityRevision += 1
        textureRevision += 1
        assetRevision += 1
        if live then materialsDirty,rainDirty,shaftTextureDirty = true,true,true end
    end

    function s.retryLighting()
        if not live then return end
        __TIMKA_PFG.observeScene()
        table.clear(blocked)
        sceneDirty = true
    end

    function s.toggleDemo()
        if demo then __TIMKA_PFG.destroyDemo(); return end
        if not live then assetWarning = "Включи S++ и режим After, чтобы открыть стенд"; return end
        local camera = World.CurrentCamera
        if not camera then assetWarning = "Камера пока недоступна"; return end
        local root = resources.root()
        local template = root and root:FindFirstChild("DemoSwatch")
        local surfaceLooks = root and root:FindFirstChild("SurfaceLooks")
        local useMesh = template and template:IsA("MeshPart")
        local view = camera.CFrame
        local position = view.Position + view.LookVector * 21
        local facing = Vector3.new(view.LookVector.X, 0, view.LookVector.Z)
        if facing.Magnitude < .01 then facing = Vector3.new(0, 0, -1) end
        local placement = CFrame.lookAt(position, position + facing)
        local stand = Instance.new("Folder")
        stand.Name = "TimkaVizualDemo"
        local missing, checking = 0, 0
        for index, data in ipairs(demos) do
            for row, state in ipairs({"Dry", "Wet"}) do
                local key = data[1]
                local surface = useMesh and surfaceLooks and surfaceLooks:FindFirstChild("Timka56_" .. key .. "_" .. state)
                local meshSample = surface and surface:IsA("SurfaceAppearance")
                local material = meshSample and surface or __TIMKA_PFG.findVariant(data[2], key, "_" .. state)
                local valid = material and resources.inspect(material)
                if valid == "ready" then
                    local piece = meshSample and template:Clone() or Instance.new("Part")
                    for _, oldChild in ipairs(piece:GetChildren()) do oldChild:Destroy() end
                    piece.Name = key .. "_" .. state
                    piece.Size = Vector3.new(2.58, 2.30, .54)
                    piece.CFrame = placement * CFrame.new((index - 4) * 2.80, (1.5 - row) * 2.87, 0) * CFrame.Angles(.08, .18, 0)
                    piece.Color, piece.Material, piece.MaterialVariant = white, data[2], ""
                    piece.Anchored, piece.CanCollide, piece.CanQuery, piece.CanTouch = true, false, false, false
                    piece.CastShadow = false
                    piece.Transparency = key == "Glass" and not meshSample and .33 or 0
                    piece:SetAttribute(fields[1], key)
                    piece:SetAttribute(fields[4], meshSample and ("Timka56_" .. key) or nil)
                    piece:SetAttribute("TimkaVizualDemoLook", state)
                    if not meshSample then
                        -- Force an exact dry/wet lookup even on a map with other variants installed.
                        piece:SetAttribute(state == "Wet" and fields[3] or fields[2], material.Name)
                    end
                    piece.Parent = stand
                    Collection:AddTag(piece, tag)
                    local label = Instance.new("BillboardGui")
                    label.Size = UDim2.fromOffset(116, 24)
                    label.StudsOffset = Vector3.new(0, 1.35, 0)
                    label.Parent = piece
                    local title = Instance.new("TextLabel")
                    title.BackgroundTransparency = 1
                    title.Size = UDim2.fromScale(1, 1)
                    title.Text, title.TextColor3, title.TextStrokeTransparency = key .. " · " .. state, white, .35
                    title.TextSize, title.Font = 12, Enum.Font.GothamMedium
                    title.Parent = label
                else
                    missing += 1
                    if valid == "pending" then checking += 1 end
                end
            end
        end
        local _, beams = Bundle.sunShaftDemo(stand,placement)
        demo,demoBeams,demoCount = stand,beams,14-missing
        demo.Parent = World
        for _, child in ipairs(demo:GetChildren()) do __TIMKA_PFG.track(child) end
        local hint = "Стенд · лучи: Cinematic Masterpiece, High/Ultra, ясная погода"
        __TIMKA_PFG.refreshDemoTexture()
        if missing > 0 then
            local details = ("\nPBR · отсутствуют: %d · проверяются: %d. Открой снова после загрузки"):format(missing-checking,checking)
            hint ..= details
        end
        assetWarning = hint
    end

    function s.qualityStatus()
        local _,reason=__TIMKA_PFG.chooseTier()
        return tier>0 and tierNames[tier] or "выключен",reason
    end
    function s.hasDemo() return demo ~= nil end
    function s.diagnostics()
        local actual = tier > 0 and tierNames[tier] or "S++ выключен"
        local _, reason = __TIMKA_PFG.chooseTier()
        local readable, style = pcall(function() return Lighting.LightingStyle end)
        local lighting = readable and style and style.Name or "недоступно"
        local messages: {string} = {
            string.format("Выбрано %s · действует %s · %s", quality, actual, reason),
            ("Lighting %s · FPS %s"):format(lighting, fps > 0 and tostring(math.round(fps)) or "—"),
        }
        if lighting ~= "Realistic" then messages[#messages + 1] = "В Studio выбери Lighting → LightingStyle → Realistic" end
        if assetWarning then messages[#messages + 1] = assetWarning end
        if demo and demo.Parent and demoTextureState ~= "ready" then
            messages[#messages + 1] = demoTextureState == "pending" and "Стенд · загружается маска лучей"
                or "Стенд · TimkaSunShaftTexture пока недоступна"
        end
        if not resources.root() then messages[#messages + 1] = "PBR-пакет ещё не подключён" end
        if live then
            messages[#messages + 1] = ("Мокрость %d%% · лужи %d · неон %d · автоэкспозиция %+.2f EV")
                :format(math.round(wetEase*100), rainDecor.puddles, stats.neon, adapt)
            if weatherOwner == "shared" and oldWeather ~= "off" then
                messages[#messages + 1] = "Погода · Визуалы+ (" .. oldWeather .. ")"
            end
            if rainStatus == "ready" then
                if not rainAudio.wanted then
                    messages[#messages + 1] = "Звук дождя · укажи TimkaRainSound у TimkaVizualAssets"
                elseif rainAudio.sound and not rainAudio.sound.IsLoaded then
                    messages[#messages + 1] = "Звук дождя · аудио ожидает загрузки или разрешения"
                end
            end
            local mapTags = stats.tagged - stats.demoTagged
            messages[#messages + 1] = ("Метки карты %d · обработано %d · очередь %d · стенд %d")
                :format(mapTags, stats.mapProcessed, stats.pending, demoCount)
            messages[#messages + 1] = ("MaterialVariant %d · UV %d · доступные карты на карте %d · мокрые карты %d · глянец %d")
                :format(stats.variants, stats.surfaces, stats.mapVerified, stats.wetMaps, stats.wetFallback)
            messages[#messages + 1] = ("Не хватает Variant %d · SurfaceAppearance %d · мокрых версий %d · карт %d")
                :format(stats.missingVariant, stats.missingSurface, stats.missingWet, stats.missingTextures)
            messages[#messages + 1] = ("Ожидают загрузки %d · без метаданных %d · неизвестный тип %d · пропущено %d")
                :format(stats.pendingTextures, stats.unverifiedTextures, stats.unmatched, stats.ineligible)
            if mapTags == 0 then
                messages[#messages + 1] = "На деталях карты нет тега TimkaVizualSPlus"
            elseif flags.materials and stats.mapPBR == 0 and stats.pending == 0 then
                messages[#messages + 1] = "PBR карты не подключены на разрешённых деталях"
            end
            local firstByCategory = {}
            for warning in pairs(issues) do
                local category, detail = warning:match("^([^\n]+)\n(.+)$")
                if category and (not firstByCategory[category] or detail < firstByCategory[category]) then
                    firstByCategory[category] = detail
                end
            end
            for _, category in ipairs({"missingVariant", "missingSurface", "missingWet", "missingTextures", "unverifiedTextures"}) do
                local detail = firstByCategory[category]
                if detail then messages[#messages + 1] = "Проверить · " .. string.sub(detail, 1, 95) end
            end
            if rainStatus ~= "off" then
                local rainMessage = ({ready=rainPower > .68 and "Ливень · капли загружены" or (rainPower > .35 and "Дождь · капли загружены" or "Морось · капли загружены"), pending="Загрузка текстуры капель",
                    missing="Нет доступа к Rain_Drop или отсутствует её ID", unverified="Текстура капель ожидает проверки",
                    snow="Выбран снег Визуалов+ · приоритет снега"})[rainStatus]
                messages[#messages + 1] = "Дождь · " .. rainMessage
            end
        end
        local conflicts = {}
        for object, fieldsLost in pairs(blocked) do
            for key in pairs(fieldsLost) do conflicts[#conflicts + 1] = object.ClassName .. "." .. key end
        end
        table.sort(conflicts)
        if conflicts[1] then
            local detail = table.concat(conflicts, ", ", 1, math.min(2, #conflicts))
            messages[#messages + 1] = ("Сцене возвращено свойств: %d · %s"):format(#conflicts, detail)
        end
        return table.concat(messages, "\n")
    end
    s.current = currentPreset
    c.cleanup(function()
        closed = true
        __TIMKA_PFG.stop()
        __TIMKA_PFG.destroyDemo()
        c.takeLegacy(false)
        __TIMKA_PFG.setWeather("legacy")
    end)
    return s
end


]===========]},
    {name="premiumMenu", source=[===========[
function Bundle.premiumMenu(c)
    local s = c.premium
    local function section(title, rows)
        local frame, content = c.card("vizualspp", title, 46 + rows * 42)
        return content, frame
    end
    local controlRenders, highlights = {}, {}
    local refresh
    local function button(parent, text, row, callback, column, selected)
        local obj = c.button(parent, text, row * 42, function() callback(); refresh() end, c.accent)
        obj.TextWrapped = true
        if column then
            obj.Position = UDim2.new((column - 1) * .5, (column - 1) * 3, 0, row * 42)
            obj.Size = UDim2.new(.5, -3, 0, 34)
        end
        if selected then
            c.buttonBases[obj] = function()
                return selected() and Color3.fromRGB(30, 87, 109) or c.colors.panelLight
            end
            highlights[#highlights + 1] = function()
                obj.BackgroundColor3 = c.buttonBases[obj]()
                obj.TextColor3 = selected() and c.accent or c.colors.white
            end
        end
        return obj
    end
    local function toggle(parent, label, row, key)
        local _, get, set = c.toggle(parent, label, row * 42, s.flags[key], function(value)
            s.setFlag(key, value)
            refresh()
        end)
        controlRenders[#controlRenders + 1] = function()
            if get() ~= s.flags[key] then set(s.flags[key], false) end
        end
    end
    local function stepper(parent, label, row, key, step, digits)
        local range = s.ranges[key]
        local _, set = c.stepper(parent, label, row * 42, s.get(key), range[1], range[2], step, digits, function(value)
            s.edit(key, value)
        end)
        controlRenders[#controlRenders + 1] = function() set(s.get(key)) end
    end
    local main = section("◈  VIZUAL S++", 11)
    local detail = c.label(main, "", 0, 42)
    detail.TextColor3 = c.colors.white
    for index, id in ipairs(s.presetOrder) do
        button(main, s.presets[id].name, index, function() s.select(id) end, nil, function()
            return s.current == id and s.mode == "premium"
        end)
    end
    local compare = button(main, "Before / After", 6, s.compare, 1, function() return s.before end)
    button(main, "Включить S++", 6, function() s.setMode("premium") end, 2, function()
        return s.mode == "premium" and not s.before
    end)
    button(main, "Исходная графика", 7, function() s.setMode("original") end, 1, function()
        return s.mode == "original"
    end)
    button(main, "Вернуть Визуалы+", 7, function() s.setMode("legacy") end, 2, function()
        return s.mode == "legacy"
    end)
    local _, setIntensity = c.stepper(main, "Интенсивность S++", 8 * 42, s.intensity, 0, 1, .10, 2, s.setIntensity)
    controlRenders[#controlRenders + 1] = function() setIntensity(s.intensity) end
    local mode = c.label(main, "", 9 * 42, 36)
    local shortcuts = c.label(main,
        "Клавиши и кнопки переключения — в разделе Управление",
        10 * 42, 26)
    shortcuts.TextScaled = true
    c.new("UITextSizeConstraint", shortcuts, {MinTextSize=8, MaxTextSize=12})

    local materials = section("Материалы и текстуры", 5)
    toggle(materials, "Материалы разрешённых деталей", 0, "materials")
    stepper(materials, "Выраженность материалов", 1, "material", .10, 2)
    local demo = button(materials, "Показать демостенд", 2, s.toggleDemo)
    c.label(materials, "Две строки стенда показывают сухие и мокрые карты из пакета. Установи пакет в Studio и проверь доступ к PNG.", 3 * 42, 71)

    local lighting = section("Освещение", 11)
    toggle(lighting, "Естественные тени", 0, "shadows")
    toggle(lighting, "Сохранить время карты", 1, "keepTime")
    stepper(lighting, "Время суток", 2, "time", .25, 2)
    local function atTime(value)
        s.setFlag("keepTime", false)
        s.edit("time", value)
    end
    button(lighting, "Рассвет", 3, function() atTime(6.35) end, 1)
    button(lighting, "Закат", 3, function() atTime(17.8) end, 2)
    stepper(lighting, "Яркость света", 4, "light", .15, 2)
    stepper(lighting, "Экспозиция", 5, "exposure", .10, 2)
    stepper(lighting, "Цветовая температура", 6, "temperature", .10, 2)
    stepper(lighting, "Мягкость теней", 7, "softness", .10, 2)
    stepper(lighting, "Рассеянный свет", 8, "diffuse", .10, 2)
    stepper(lighting, "Блеск неоновых вывесок", 9, "neon", .10, 2)
    local lightHint = c.label(lighting, "С Medium экспозиция реагирует на укрытие. High и Ultra показывают размеченные солнечные лучи.", 10 * 42, 38)
    lightHint.TextScaled = true
    c.new("UITextSizeConstraint", lightHint, {MinTextSize=9, MaxTextSize=12})

    local reflections = section("Отражения и вода", 7)
    toggle(reflections, "Оформление воды Terrain", 0, "water")
    stepper(reflections, "Отражения окружения", 1, "specular", .10, 2)
    stepper(reflections, "Мокрые поверхности", 2, "wet", .10, 2)
    stepper(reflections, "Отражающая способность воды", 3, "reflect", .10, 2)
    stepper(reflections, "Прозрачность воды", 4, "clarity", .10, 2)
    stepper(reflections, "Размер волн", 5, "wave", .05, 2)
    stepper(reflections, "Скорость волн", 6, "waveSpeed", 1, 0)

    local weather = section("Погода и атмосфера", 6)
    toggle(weather, "Атмосфера и локальный дождь", 0, "atmosphere")
    stepper(weather, "Количество дождя", 1, "rain", .10, 2)
    stepper(weather, "Плотность атмосферы", 2, "density", .05, 2)
    stepper(weather, "Дальняя дымка", 3, "haze", .15, 2)
    stepper(weather, "Ореол солнца", 4, "glare", .05, 2)
    local weatherHint = c.label(weather, "Снег имеет приоритет. High и Ultra добавляют брызги и рябь под открытым небом.", 5 * 42, 38)
    weatherHint.TextScaled = true
    c.new("UITextSizeConstraint", weatherHint, {MinTextSize=9, MaxTextSize=12})

    local cinema = section("Кинематографические эффекты", 9)
    toggle(cinema, "Кинематографическая обработка", 0, "cinema")
    toggle(cinema, "Автофокус по центру камеры", 1, "autofocus")
    stepper(cinema, "Bloom", 2, "bloom", .05, 2)
    stepper(cinema, "Солнечные лучи", 3, "rays", .025, 3)
    stepper(cinema, "Размытие глубины", 4, "dof", .05, 2)
    stepper(cinema, "Точка фокуса (studs)", 5, "focus", 5, 0)
    stepper(cinema, "Зона резкости (studs)", 6, "focusRadius", 5, 0)
    stepper(cinema, "Контраст", 7, "contrast", .025, 3)
    stepper(cinema, "Насыщенность", 8, "saturation", .05, 2)

    local editor = section("Редактор премиальных пресетов", 9)
    local preview = button(editor, "Временный предпросмотр", 0, s.startPreview, nil, s.hasPreview)
    local cancel = button(editor, "Отменить", 1, function() s.finishPreview(false) end, 1)
    local keep = button(editor, "Оставить изменения", 1, function() s.finishPreview(true) end, 2)
    local slot = button(editor, "Выбрать слот", 2, function() s.selectSlot(s.getSlot()%3 + 1) end, 1)
    local load = button(editor, "Загрузить слот", 2, function() s.select("custom") end, 2)
    button(editor, "Сохранить в слот", 3, s.storeCustom)
    local field = c.new("TextBox", editor, {
        Position=UDim2.fromOffset(0, 4 * 42), Size=UDim2.new(1, 0, 0, 73),
        BackgroundColor3=c.colors.panelLight, TextColor3=c.colors.white,
        PlaceholderText="JSON пресетов S++", Text="", ClearTextOnFocus=false,
        TextSize=12, Font=Enum.Font.Code, MultiLine=true, TextWrapped=true,
        TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top,
        ClipsDescendants=true,
    })
    local importStatus = c.label(editor, "Для копии без сервера сохрани JSON отдельно", 7 * 42, 37)
    button(editor, "Экспорт JSON", 6, function() field.Text = s.exportPresets(); importStatus.Text = "JSON готов для копирования" end, 1)
    button(editor, "Импорт JSON", 6, function()
        local _, message = s.importPresets(field.Text)
        importStatus.Text = message
    end, 2)
    local storage = c.label(editor, "", 8 * 42, 38)

    local controls = section("Управление S++", 6)
    local bindings, capture, shortcutMessage = {}, nil, "Нажми Alt и выбранную букву. Кнопки слева работают касанием."
    for index, row in ipairs({{"next", "Следующий пресет"}, {"compare", "До / после"}, {"toggle", "S++ / Визуалы+"}}) do
        local action, caption = row[1], row[2]
        button(controls, caption, index-1, function() s.runShortcut(action) end, 1)
        bindings[action] = button(controls, "", index-1, function()
            if capture == action then
                capture, shortcutMessage = nil, "Назначение отменено"
            else
                capture, shortcutMessage = action, "Нажми букву A–Z на клавиатуре"
            end
        end, 2)
    end
    local keyboard = button(controls, "", 3, function()
        capture = nil
        s.enableShortcuts(not s.shortcuts().enabled)
    end, 1)
    button(controls, "Сбросить клавиши", 3, function()
        capture, shortcutMessage = nil, "Восстановлены Alt+J, Alt+K и Alt+L"
        s.resetShortcuts()
    end, 2)
    local shortcutStatus = c.label(controls, "", 4 * 42, 63)

    local performance, diagnosticsCard = section("Производительность и диагностика", 11)
    for index, name in ipairs({"Low", "Medium", "High", "Ultra", "Auto"}) do
        local column
        if index < 5 then column = (index-1)%2+1 end
        button(performance, name, math.floor((index-1)/2), function() s.setQuality(name) end,
            column, function() return s.getQuality() == name end)
    end
    button(performance, "Проверить ресурсы", 3, s.retryResources, 1)
    button(performance, "Повторить захват света", 3, s.retryLighting, 2)
    local diagnostics = c.label(performance, "", 4 * 42, 7 * 42 - 5)
    diagnostics.TextYAlignment = Enum.TextYAlignment.Top
    diagnostics.AutomaticSize = Enum.AutomaticSize.Y
    c.connect(diagnostics:GetPropertyChangedSignal("AbsoluteSize"), function()
        local size = math.max(46 + 11 * 42, 46 + 4 * 42 + diagnostics.AbsoluteSize.Y)
        diagnosticsCard.Size = UDim2.new(1, -4, 0, size)
    end)
    refresh = function()
        local selected = s.presets[s.current]
        detail.Text = selected and selected.description or "Пользовательский профиль"
        mode.Text = s.mode == "legacy" and "Активен прежний раздел Визуалы+" or
            (s.mode == "original" and "Исходная графика карты" or
                (s.before and "Before · исходная графика" or "After · Vizual s++"))
        compare.Text = s.before and "After · S++" or "Before / After"
        compare.Interactable = s.mode == "premium"
        preview.Interactable = not s.hasPreview()
        cancel.Visible, keep.Visible = s.hasPreview(), s.hasPreview()
        load.Interactable = s.hasCustom()
        slot.Text = ("Слот %d / 3"):format(s.getSlot())
        demo.Text = s.hasDemo() and "Убрать демостенд" or "Показать демостенд"
        diagnostics.Text = s.diagnostics()
        local keys = s.shortcuts()
        for action, object in pairs(bindings) do object.Text = capture == action and "Нажми букву" or ("Назначить · Alt+" .. keys[action]) end
        keyboard.Text = keys.enabled and "Клавиши включены" or "Клавиши отключены"
        shortcutStatus.Text = shortcutMessage
        storage.Text = s.hasPreview() and "Предпросмотр · изменения слотов пока временные" or c.storageStatus()
        for _, render in ipairs(controlRenders) do render() end
        for _, render in ipairs(highlights) do render() end
    end
    refresh()
    c.connect(c.page:GetPropertyChangedSignal("Visible"), function()
        if c.page.Visible then refresh() else capture = nil end
    end)
    local disconnect = c.subscribeFPS(function()
        if c.page.Visible and c.page.Parent then
            diagnostics.Text = s.diagnostics()
            if not s.hasPreview() then storage.Text = c.storageStatus() end
        end
    end)
    c.cleanup(disconnect)
    local inputs = game:GetService("UserInputService")
    local gui = game:GetService("GuiService")
    c.connect(inputs.InputBegan, function(input, handled)
        if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
        if handled or inputs:GetFocusedTextBox() or gui.MenuIsOpen then return end
        if capture then
            if not c.page.Visible or input.KeyCode == Enum.KeyCode.Escape then
                capture, shortcutMessage = nil, "Назначение отменено"
            elseif s.setShortcut(capture, input.KeyCode.Name) then
                capture, shortcutMessage = nil, "Сочетание сохранено"
            else
                shortcutMessage = "Выбери свободную букву A–Z. Системные клавиши оставлены Roblox."
            end
            refresh()
            return
        end
        if (inputs:IsKeyDown(Enum.KeyCode.LeftAlt) or inputs:IsKeyDown(Enum.KeyCode.RightAlt)) and s.keypress(input.KeyCode) then
            refresh()
        end
    end)
    return refresh
end


]===========]},
    {name="profile", source=[===========[
function Bundle.profile()
    local visualDefaults = {
        trail = "off", trailColor = {45, 220, 255}, trailLength = 1,
        trailBrightness = 1, weather = "off", weatherPower = 0.5,
        weatherColor = {180, 220, 255}, sky = "default",
        light = "default", brightness = 2, contrast = 0,
        saturation = 0, aura = "off", auraColor = {115, 95, 255},
        fps = "off", cinematic = false, nightVision = false,
        magic = false, magicColor = {155, 100, 255},
        hd = "original", hdStrength = 0.6,
        jumpCircle = false, jumpColor = {165, 105, 255},
        jumpRadius = 3, jumpLife = 0.65,
        skinEnabled = false, skinOpacity = 0.45,
        skinColor = {165, 105, 255}, skinAll = false,
        auraBallEnabled = false, auraBallColor = {255, 90, 225},
        auraBallSize = 5, auraBallGlow = 0.75,
        auraRingEnabled = true, auraArcsEnabled = true,
        auraParticlesEnabled = true, auraSpin = 1.1,
        ambientEnabled = false, ambientStrength = 0.4,
        theme = "cyan", menuTransparency = 0, fpsOverlay = true, cameraOverride = "game",
        skyCycle = false, skyCycleMinutes = 10, particleDensity = 1
    }
    -- Схема 5.0. Любой профиль проходит проверку и на клиенте, и на сервере.
    local profileSchema = {}
    profileSchema.cleanPremium = Bundle.premiumSchema().clean
    local shaderDefaults = {
        power=.90, contrast=0, saturation=0, temperature=0, bloom=1, softness=1,
        dof=1, rays=1, haze=1, vignette=1, clock=-1, useClock=true, tintOn=false, tint={255,255,255},
        exposure=0, dynamic=1, autofocus=false, autofocusPreset=true, focusDistance=0, focusRadius=0,
        mixPreset="original", mixAmount=0,
    }
    local shaderRanges = {
        power={0,1}, contrast={-.45,.45}, saturation={-.65,.65}, temperature={-1,1},
        bloom={0,2}, softness={0,2}, dof={0,2}, rays={0,2}, haze={0,2}, vignette={0,2}, clock={-1,23.99},
        exposure={-1.25,1.25}, dynamic={0,1.5}, focusDistance={0,175}, focusRadius={0,120}, mixAmount={0,1},
    }
    local presetIds = {
        "real","cinema","neon","galaxy","anime","winter","sunset","night","vivid","tropical","vhs","dream",
        "photo","unreal","aurora","sakura","blood","rain","ocean","volcano","gold","crystal","surreal","noir",
    }
    local function sane(schema, data)
        local result = {}
        data = type(data) == "table" and data or {}
        for key, fallback in pairs(schema) do
            local value = data[key]
            if type(fallback) == "table" then
                result[key] = sane(fallback, value)
            elseif type(value) ~= type(fallback) then
                result[key] = fallback
            elseif type(value) == "number" and (value ~= value or math.abs(value) == math.huge) then
                result[key] = fallback
            else
                result[key] = value
            end
        end
        return result
    end
    local function clampFields(values, ranges)
        for key, range in pairs(ranges) do values[key] = math.clamp(values[key],range[1],range[2]) end
    end
    local function clampColor(values)
        for i=1,3 do values[i] = math.clamp(math.round(values[i]),0,255) end
    end
    local function cleanOption(data)
        local profile = sane(shaderDefaults,data)
        clampFields(profile,shaderRanges)
        if profile.clock < 0 then profile.clock = -1 end
        if not table.find(presetIds,profile.mixPreset) then profile.mixPreset="original" end
        clampColor(profile.tint)
        return profile
    end
    local targets = {30,45,60,90,120}
    local customSlots = 10
    local function cleanName(value)
        if type(value) ~= "string" or #value > 80 or not utf8.len(value) then return nil end
        value = value:gsub("[%c]",""):match("^%s*(.-)%s*$")
        if value == "" then return nil end
        local cutoff = utf8.offset(value,27)
        return cutoff and value:sub(1,cutoff-1) or value
    end
    local interfaceDefaults={theme="cyan",menuWidth=950,menuHeight=515,menuTransparency=0,
        fpsOverlay=true,popupEnabled=true,popupBehindWalls=false,popupHold=0,popupRadius=35,popupCenter=false}
    profileSchema.interfaceDefaults=interfaceDefaults
    function profileSchema.clean(data)
        if type(data) ~= "table" then data = {} end
        local raw = type(data.shaders) == "table" and data.shaders or {}
        local shader = sane({preset="original",quality=5,auto=true,target=60,enabled=true,
            wet=true,wetValue=.2,menuWidth=725,menuHeight=800,adaptiveExposure=true}, raw)
        shader.profiles = {}
        local old = type(raw.profiles) == "table" and raw.profiles or {}
        for _, id in ipairs(presetIds) do
            local saved = old[id]
            if data.schemaVersion ~= 40 and data.schemaVersion ~= 50 and id == shader.preset and type(saved) ~= "table" then
                saved = {
                    power=raw.power, bloom=raw.bloom == false and 0 or 1, dof=raw.dof == false and 0 or 1,
                    rays=raw.rays == false and 0 or 1, vignette=raw.vignette == false and 0 or 1,
                    softness=raw.soft == false and 0 or 1, useClock=raw.clock,
                }
                if raw.lite == true then shader.quality = 1 end
            end
            shader.profiles[id] = cleanOption(saved)
        end
        if data.schemaVersion == 40 then
            shader.quality = type(raw.quality) == "number" and math.min(shader.quality+1,5) or 5
        elseif data.schemaVersion ~= 50 and raw.lite == true then shader.quality = 2 end
        shader.quality = math.clamp(math.round(shader.quality),1,5)
        shader.wetValue = math.clamp(shader.wetValue,.05,.5)
        shader.menuWidth = math.clamp(shader.menuWidth,320,1100)
        shader.menuHeight = math.clamp(shader.menuHeight,360,950)
        if not table.find(targets,shader.target) then shader.target = 60 end
        shader.custom = {}
        local custom = type(raw.custom) == "table" and raw.custom or {}
        for i=1,customSlots do
            local key = "custom_"..i
            local item = custom[key]
            if type(item) == "table" and table.find(presetIds,item.base) then
                local name = cleanName(item.name)
                if name then
                    shader.custom[key] = {name=name,base=item.base,option=cleanOption(item.option),
                        secondary=cleanOption(item.secondary)}
                end
            end
        end
        shader.favorites = {}
        local favorites = type(raw.favorites) == "table" and raw.favorites or {}
        for _,id in ipairs(presetIds) do if favorites[id] == true then shader.favorites[id] = true end end
        for id in pairs(shader.custom) do if favorites[id] == true then shader.favorites[id] = true end end
        if not shader.profiles[shader.preset] and not shader.custom[shader.preset] then shader.preset="original" end

        local visualInput = type(data.visuals)=="table" and table.clone(data.visuals) or {}
        if data.schemaVersion==32 then
            for _,k in ipairs({"theme","menuTransparency","fpsOverlay","cameraOverride"}) do visualInput[k]=data[k] end
            for _,k in ipairs({"menuWidth","menuHeight"}) do
                local v=data[k]
                if type(v)=="number" and v==v then
                    shader[k]=math.clamp(v,k=="menuWidth" and 320 or 360,k=="menuWidth" and 1100 or 950)
                end
            end
        end
        local visuals = sane(visualDefaults, visualInput)
        clampFields(visuals,{
            menuTransparency={0,.3},brightness={0,5},contrast={-1,1},saturation={-1,1},hdStrength={0,1},
            ambientStrength={0,1},weatherPower={.1,1},skyCycleMinutes={2,60},particleDensity={0,1},
            trailLength={.2,3},trailBrightness={.5,4},jumpRadius={1.5,8},jumpLife={.25,1.5},
            skinOpacity={0,.95},auraBallSize={2,12},auraBallGlow={0,1},auraSpin={0,5}
        })
        for key, value in pairs(visualDefaults) do
            if type(value) == "table" then clampColor(visuals[key]) end
        end
        for key, choices in pairs({
            theme={"cyan","purple","green"},cameraOverride={"game","first","third"},
            light={"default","fullbright","warm","day","cave"},
            sky={"default","clear","sunrise","sunset","stars","space","anime","aurora","warmbox"},
            weather={"off","rain","heavy","snow","storm","fog"},
            hd={"original","hd","ultra","film"},fps={"off","beauty","balance","max"},
            trail={"off","neon","rainbow","fire","electric","particles"},
            aura={"off","glow","sparks","fireflies","steps","jumps"},
        }) do
            if not table.find(choices, visuals[key]) then visuals[key] = visualDefaults[key] end
        end
        local rawUI=data.interface
        if type(rawUI)~="table" then
            rawUI={theme=visuals.theme,menuTransparency=visuals.menuTransparency,fpsOverlay=visuals.fpsOverlay,
                menuWidth=shader.menuWidth,menuHeight=shader.menuHeight}
            if data.schemaVersion==32 then
                for key in pairs(interfaceDefaults) do if data[key]~=nil then rawUI[key]=data[key] end end
            end
        end
        local interface=sane(interfaceDefaults,rawUI)
        if not table.find({"cyan","purple","green"},interface.theme) then interface.theme="cyan" end
        clampFields(interface,{menuWidth={230,1100},menuHeight={175,950},menuTransparency={0,.3},
            popupHold={0,1.5},popupRadius={12,90}})
        return {schemaVersion=50, shaders=shader, visuals=visuals,interface=interface,
            premium=profileSchema.cleanPremium(data.premium)}
    end
    function profileSchema.defaultShader() return sane(shaderDefaults) end
    profileSchema.shaderRanges = shaderRanges
    profileSchema.presetIds = table.freeze(presetIds)

    -- Three-way merge: across late loads only changes made since the fallback override saved data.
    local function equal(a,b)
        if type(a) ~= "table" or type(b) ~= "table" then return a == b end
        for key,value in pairs(a) do if not equal(value,b[key]) then return false end end
        for key in pairs(b) do if a[key] == nil then return false end end
        return true
    end
    local function merge(base,localValue,remoteValue)
        if equal(base,localValue) then return remoteValue end
        if type(base) ~= "table" or base[1] ~= nil or type(localValue) ~= "table" or type(remoteValue) ~= "table" then return localValue end
        local out = {}
        for key,value in pairs(remoteValue) do out[key] = value end
        for key in pairs(base) do out[key] = merge(base[key],localValue[key],remoteValue[key]) end
        for key,value in pairs(localValue) do
            if base[key] == nil then out[key] = merge(nil,value,remoteValue[key]) end
        end
        return out
    end
    profileSchema.merge,profileSchema.equal = merge,equal
    profileSchema.cleanName,profileSchema.cleanOption = cleanName,cleanOption
    profileSchema.targets,profileSchema.customSlots = table.freeze(targets),customSlots
    profileSchema.maxJsonBytes = 42000
    return profileSchema
end

]===========]},
    {name="looks", source=[===========[
function Bundle.looks()
    local looks = {}
    local rgb = Color3.fromRGB
        local function grade(b, c, s, tint)
            return {Brightness=b, Contrast=c, Saturation=s, TintColor=tint}
        end
        local function light(brightness, exposure, ambient, outdoor, top, bottom, diffuse, specular)
            return {Brightness=brightness, ExposureCompensation=exposure, Ambient=ambient,
                OutdoorAmbient=outdoor, ColorShift_Top=top, ColorShift_Bottom=bottom,
                EnvironmentDiffuseScale=diffuse, EnvironmentSpecularScale=specular}
        end
        local function fog(density, offset, haze, glare, color, decay)
            return {Density=density, Offset=offset, Haze=haze, Glare=glare, Color=color, Decay=decay}
        end
        local function bloom(intensity, size, threshold)
            return {Intensity=intensity, Size=size, Threshold=threshold}
        end
        local function rays(intensity, spread)
            return {Intensity=intensity, Spread=spread}
        end
        local function lens(near, far, focus, radius)
            return {NearIntensity=near, FarIntensity=far, FocusDistance=focus, InFocusRadius=radius}
        end
        local function sky(stars, sun, moon)
            return {StarCount=stars, SunAngularSize=sun, MoonAngularSize=moon, CelestialBodiesShown=true}
        end
        local presets = {
            real = {
                name="Ultra Realistic", description="Боковой дневной свет, тёплые блики и чёткая воздушная перспектива.",
                cc=grade(0, .055, .025, rgb(255,252,247)),
                light=light(2.15, -.10, rgb(90,92,100), rgb(145,153,167), rgb(255,240,217), rgb(16,21,30), .88,.72),
                atm=fog(.23,.18,.72,.21,rgb(200,218,237),rgb(115,132,158)),
                bloom=bloom(.18,22,1.55), rays=rays(.095,.58), dof=lens(.04,.10,82,55),
                shadows=.64, clock=9.4, sky=sky(90,10,9), vignette=.12, edge=rgb(15,21,28)
            },
            cinema = {
                name="Cinematic 4K", description="Холодные тени, янтарный контровой свет и мягкая постановочная глубина резкости.",
                cc=grade(-.015,.15,-.11,rgb(255,244,227)),
                light=light(1.95,-.15,rgb(49,67,80),rgb(104,129,148),rgb(255,196,138),rgb(21,51,59),.74,.61),
                atm=fog(.28,.11,1.28,.28,rgb(212,202,182),rgb(72,113,139)),
                bloom=bloom(.32,29,1.27), rays=rays(.14,.72), dof=lens(.16,.29,46,24),
                shadows=.73, clock=16.95, sky=sky(120,12,9), vignette=.40, edge=rgb(11,17,26), focus=true, motion=.84
            },
            neon = {
                name="Cyberpunk", description="Сине-фиолетовая ночь, ореолы вокруг вывесок и блеск отмеченного мокрого асфальта.",
                cc=grade(-.025,.18,.22,rgb(222,224,255)),
                light=light(1.38,-.16,rgb(56,40,100),rgb(62,95,151),rgb(205,118,255),rgb(32,106,210),.70,.96),
                atm=fog(.31,.03,1.58,.04,rgb(114,122,194),rgb(76,45,139)),
                bloom=bloom(.52,31,1.05), rays=rays(.03,.50), dof=lens(.07,.17,52,29),
                shadows=.44, clock=22.0, sky=sky(850,1,7), vignette=.28, edge=rgb(13,9,38), wet=.89, motion=.47
            },
            galaxy = {
                name="Galaxy", description="Густое звёздное небо над синей далью с пурпурной дымкой.",
                cc=grade(-.035,.13,.12,rgb(220,225,255)),
                light=light(1.36,-.22,rgb(38,42,86),rgb(77,82,139),rgb(139,165,255),rgb(99,47,146),.64,.67),
                atm=fog(.18,.22,.85,0,rgb(132,138,209),rgb(77,45,142)),
                bloom=bloom(.38,34,1.22), rays=rays(.025,.75), dof=lens(.07,.07,95,65),
                shadows=.68, clock=.4, sky=sky(3000,0,3.8), vignette=.24, edge=rgb(10,9,31), motion=.32
            },
            anime = {
                name="Anime", description="Персиковый закат, лавандовые тени и светлая пастельная даль.",
                cc=grade(.025,.07,.08,rgb(255,241,247)),
                light=light(2.02,.01,rgb(116,109,153),rgb(180,164,203),rgb(255,190,154),rgb(58,46,89),.79,.32),
                atm=fog(.26,.17,1.75,.15,rgb(255,205,202),rgb(152,123,185)),
                bloom=bloom(.24,24,1.16), rays=rays(.08,.78), dof=lens(.06,.11,65,41),
                shadows=.58, clock=17.65, sky=sky(330,17,10), vignette=.08, edge=rgb(76,46,94)
            },
            winter = {
                name="Winter Wonderland", description="Рассеянный белый свет, серебристые блики и прохладная снежная пелена.",
                cc=grade(.012,.065,-.14,rgb(233,246,255)),
                light=light(1.87,-.08,rgb(105,123,152),rgb(158,183,211),rgb(228,243,255),rgb(24,43,69),.91,.73),
                atm=fog(.33,.10,2.38,.13,rgb(216,236,255),rgb(143,171,211)),
                bloom=bloom(.36,37,1.35), rays=rays(.075,.86), dof=lens(.07,.14,61,45),
                shadows=.86, clock=8.65, sky=sky(30,10,10), vignette=.10, edge=rgb(35,59,86), motion=.67
            },
            sunset = {
                name="Golden Sunset", description="Низкое золотое солнце, длинные тени и переход в розово-фиолетовую даль.",
                cc=grade(.005,.105,.065,rgb(255,245,226)),
                light=light(2.4,-.14,rgb(82,68,85),rgb(132,111,125),rgb(255,172,87),rgb(46,27,64),.76,.74),
                atm=fog(.30,.13,1.55,.48,rgb(255,194,139),rgb(159,101,132)),
                bloom=bloom(.36,30,1.35), rays=rays(.22,.80), dof=lens(.035,.12,78,50),
                shadows=.61, clock=17.77, sky=sky(200,15,9), vignette=.16, edge=rgb(43,26,34), motion=.90
            },
            night = {
                name="Dark Fantasy", description="Холодный лунный свет, плотный лесной туман и глубокие тени.",
                cc=grade(-.035,.18,-.16,rgb(212,231,247)),
                light=light(1.15,-.21,rgb(40,54,64),rgb(64,92,110),rgb(177,208,225),rgb(26,45,47),.58,.51),
                atm=fog(.39,.02,2.32,.035,rgb(126,161,176),rgb(46,71,87)),
                bloom=bloom(.22,24,1.29), rays=rays(.04,.62), dof=lens(.10,.19,45,24),
                shadows=.57, clock=21.4, sky=sky(1150,1,12), vignette=.37, edge=rgb(7,18,23), wet=.26
            },
            vivid = {
                name="Vibrant HDR", description="Чистые полутона, умеренно сочные цвета и запас яркости в светлых участках.",
                cc=grade(0,.085,.20,rgb(254,253,250)),
                light=light(2.10,-.23,rgb(98,101,110),rgb(150,162,177),rgb(255,247,233),rgb(14,22,32),.90,.87),
                atm=fog(.17,.18,.38,.085,rgb(192,219,245),rgb(119,153,191)),
                bloom=bloom(.15,21,1.80), rays=rays(.07,.54), dof=lens(.035,.07,90,64),
                shadows=.54, clock=11.9, sky=sky(15,9,8), vignette=.07, edge=rgb(23,29,38)
            },
            tropical = {
                name="Tropical Paradise", description="Ясное голубое небо, дневные тени и бирюзовый отражённый свет.",
                cc=grade(.006,.095,.15,rgb(246,255,252)),
                light=light(2.32,-.13,rgb(79,106,116),rgb(149,184,199),rgb(255,244,217),rgb(25,60,67),.87,.91),
                atm=fog(.16,.22,.55,.13,rgb(163,218,251),rgb(81,159,207)),
                bloom=bloom(.19,22,1.55), rays=rays(.095,.70), dof=lens(.035,.085,93,65),
                shadows=.49, clock=13.45, sky=sky(0,11,8), vignette=.08, edge=rgb(16,54,63), wet=.32
            },
            vhs = {
                name="Retro VHS", description="Тёплый выцветший кадр, видеошум, развёртка и бегущая полоса трекинга.",
                cc=grade(.014,-.11,-.26,rgb(255,241,221)),
                light=light(1.82,-.12,rgb(108,96,86),rgb(157,146,129),rgb(250,220,181),rgb(43,36,32),.77,.35),
                atm=fog(.24,.09,1.06,.12,rgb(221,211,190),rgb(139,138,121)),
                bloom=bloom(.22,17,1.25), rays=rays(.04,.61), dof=lens(.075,.13,47,27),
                shadows=.79, clock=15.3, sky=sky(40,12,8), vignette=.27, edge=rgb(35,29,24), tape=.86
            },
            dream = {
                name="Dream World", description="Розово-сиреневая дымка, мягкий рассеянный свет и воздушные размытые дали.",
                cc=grade(.024,-.065,.012,rgb(255,235,254)),
                light=light(1.95,.015,rgb(125,97,145),rgb(190,157,201),rgb(255,205,239),rgb(62,39,100),.74,.47),
                atm=fog(.30,.09,2.04,.26,rgb(245,207,241),rgb(166,135,210)),
                bloom=bloom(.49,42,1.12), rays=rays(.115,.93), dof=lens(.18,.32,43,22),
                shadows=.90, clock=6.9, sky=sky(420,15,14), vignette=.19, edge=rgb(81,36,104), focus=true
            },
            photo = {
                name="Photorealistic", description="Нейтральное дневное освещение, естественные материалы и чистые белые.",
                cc=grade(0,.035,.01,rgb(255,254,252)),
                light=light(2.35,-.18,rgb(83,87,96),rgb(150,160,171),rgb(255,248,232),rgb(14,19,23),.82,.83),
                atm=fog(.16,.18,.43,.12,rgb(208,227,244),rgb(147,171,192)),
                bloom=bloom(.13,22,1.72),rays=rays(.069,.52),dof=lens(.045,.09,100,72),
                shadows=.49,clock=11.15,sky=sky(25,10,9),vignette=.08,edge=rgb(15,20,27),motion=.78
            },
            unreal = {
                name="Unreal Cinematic", description="Боковой свет, плотная даль и подчёркнутый силуэт в контровом свете.",
                cc=grade(-.018,.23,-.14,rgb(251,241,231)),
                light=light(2.56,-.27,rgb(35,51,70),rgb(95,124,145),rgb(255,177,106),rgb(25,55,72),.69,.85),
                atm=fog(.30,.05,1.55,.55,rgb(213,194,163),rgb(79,106,141)),
                bloom=bloom(.41,37,1.30),rays=rays(.22,.88),dof=lens(.21,.32,35,17),
                shadows=.53,clock=16.78,sky=sky(300,14,10),vignette=.41,edge=rgb(10,14,22),focus=true,motion=.80
            },
            aurora = {
                name="Aurora Borealis", description="Движущаяся бирюзово-фиолетовая завеса над холодным ночным горизонтом.",
                cc=grade(-.026,.13,.06,rgb(220,249,245)),
                light=light(1.37,-.21,rgb(28,66,74),rgb(60,125,124),rgb(166,246,209),rgb(74,38,124),.68,.78),
                atm=fog(.20,.20,1.21,.02,rgb(104,156,182),rgb(69,60,137)),
                bloom=bloom(.41,35,1.13),rays=rays(.02,.53),dof=lens(.049,.08,115,85),
                shadows=.76,clock=1.5,sky=sky(2800,0,6),vignette=.23,edge=rgb(8,26,38),aurora=1,motion=.57
            },
            sakura = {
                name="Japanese Sakura", description="Розовый ранний рассвет, молочная даль и мягкие тени цвета сливы.",
                cc=grade(.021,-.035,-.035,rgb(255,239,243)),
                light=light(1.94,.04,rgb(127,99,124),rgb(195,153,167),rgb(255,211,198),rgb(55,31,53),.87,.37),
                atm=fog(.23,.05,1.88,.17,rgb(255,216,222),rgb(173,112,162)),
                bloom=bloom(.34,36,1.18),rays=rays(.108,.79),dof=lens(.15,.23,44,28),
                shadows=.89,clock=6.75,sky=sky(260,13,9),vignette=.11,edge=rgb(90,57,79),focus=true,motion=.58
            },
            blood = {
                name="Blood Moon", description="Красная луна с мягким ореолом, холодные тени и багровый горизонт.",
                cc=grade(-.040,.19,-.10,rgb(255,220,220)),
                light=light(1.33,-.27,rgb(47,30,51),rgb(94,59,76),rgb(255,106,89),rgb(50,27,64),.59,.66),
                atm=fog(.23,.12,1.39,.02,rgb(157,93,107),rgb(73,50,94)),
                bloom=bloom(.33,32,1.16),rays=rays(.027,.59),dof=lens(.065,.14,71,41),
                shadows=.66,clock=23.3,sky=sky(1500,0,11),vignette=.34,edge=rgb(30,8,18),moon=1,motion=.47
            },
            rain = {
                name="After Rain", description="Свет сквозь уходящую облачность, прохладная влажная даль и блеск отмеченного покрытия.",
                cc=grade(.003,.103,-.042,rgb(238,247,254)),
                light=light(2.11,-.16,rgb(65,84,102),rgb(123,145,164),rgb(255,231,189),rgb(26,54,76),.76,.97),
                atm=fog(.32,.09,1.61,.25,rgb(177,208,225),rgb(98,130,162)),
                bloom=bloom(.30,26,1.35),rays=rays(.157,.70),dof=lens(.06,.16,62,43),
                shadows=.61,clock=15.34,sky=sky(100,12,10),vignette=.18,edge=rgb(16,30,45),wet=1,motion=.86
            },
            ocean = {
                name="Ocean Paradise", description="Бирюзовая вода, светлые блики и почти прозрачная тропическая даль.",
                cc=grade(.006,.081,.14,rgb(236,254,255)),
                light=light(2.36,-.18,rgb(67,105,126),rgb(135,184,211),rgb(255,240,213),rgb(11,69,87),.86,.96),
                atm=fog(.15,.20,.49,.21,rgb(158,223,246),rgb(83,155,204)),
                bloom=bloom(.22,27,1.52),rays=rays(.100,.75),dof=lens(.027,.09,115,83),
                shadows=.40,clock=12.4,sky=sky(0,12,9),vignette=.085,edge=rgb(10,47,63),wet=.42,water=1,motion=.74
            },
            volcano = {
                name="Volcanic World", description="Красно-оранжевый контровой свет, угольный передний план и слои пепельной дымки.",
                cc=grade(-.022,.195,-.075,rgb(255,232,218)),
                light=light(1.91,-.25,rgb(63,47,56),rgb(124,75,60),rgb(255,128,64),rgb(72,20,32),.58,.48),
                atm=fog(.41,.01,2.77,.33,rgb(216,135,105),rgb(107,74,89)),
                bloom=bloom(.50,33,1.32),rays=rays(.154,.63),dof=lens(.058,.17,69,48),
                shadows=.47,clock=17.33,sky=sky(120,14,9),vignette=.31,edge=rgb(30,12,16),motion=.52
            },
            gold = {
                name="Black & Gold", description="Плотные тени и узкие янтарные блики на глянцевых поверхностях.",
                cc=grade(-.024,.23,-.16,rgb(255,235,195)),
                light=light(1.95,-.31,rgb(34,30,35),rgb(82,69,54),rgb(255,207,118),rgb(44,30,22),.55,.94),
                atm=fog(.19,.17,.81,.21,rgb(219,180,116),rgb(117,87,63)),
                bloom=bloom(.34,21,1.42),rays=rays(.128,.48),dof=lens(.073,.14,48,30),
                shadows=.39,clock=17.06,sky=sky(170,9,10),vignette=.40,edge=rgb(13,10,11),wet=.68,motion=.46
            },
            crystal = {
                name="Crystal Fantasy", description="Ледяное голубое свечение, фиолетовые отражения и сияющие кромки.",
                cc=grade(.011,.097,.115,rgb(229,247,255)),
                light=light(1.93,-.079,rgb(88,81,138),rgb(135,165,218),rgb(172,224,255),rgb(84,42,128),.81,.89),
                atm=fog(.24,.14,1.46,.22,rgb(175,213,253),rgb(130,92,181)),
                bloom=bloom(.57,39,1.10),rays=rays(.108,.80),dof=lens(.083,.16,57,31),
                shadows=.78,clock=7.65,sky=sky(620,14,11),vignette=.17,edge=rgb(23,31,74),wet=.37,motion=.68
            },
            surreal = {
                name="Dreamscape", description="Мятная засветка, лавандовый горизонт и широкие сказочные ореолы.",
                cc=grade(.037,-.085,.11,rgb(242,255,249)),
                light=light(1.83,.07,rgb(126,100,150),rgb(153,196,185),rgb(220,255,211),rgb(99,64,146),.79,.52),
                atm=fog(.32,.08,2.30,.26,rgb(219,190,249),rgb(127,113,196)),
                bloom=bloom(.59,46,1.03),rays=rays(.097,.94),dof=lens(.20,.32,31,19),
                shadows=.93,clock=6.26,sky=sky(680,18,14),vignette=.15,edge=rgb(68,39,96),aurora=.33,focus=true,motion=.49
            },
            noir = {
                name="Cinematic Noir", description="Почти монохромная сцена, жёсткий боковой свет и глубокая мягкая виньетка.",
                cc=grade(-.037,.31,-1,rgb(250,250,250)),
                light=light(1.94,-.34,rgb(29,29,31),rgb(96,96,98),rgb(238,238,238),rgb(16,16,19),.54,.63),
                atm=fog(.29,.11,1.92,.17,rgb(177,177,181),rgb(88,88,93)),
                bloom=bloom(.22,19,1.43),rays=rays(.19,.56),dof=lens(.12,.24,42,22),
                shadows=.24,clock=7.2,sky=sky(250,9,10),vignette=.48,edge=rgb(8,8,10),focus=true,motion=.36,mono=1
            }
        }
    local function blend(a,b,t)
        if typeof(a) == "Color3" then return a:Lerp(b,t) end
        return a+(b-a)*t
    end
    local function clockMix(a,b,t)
        return (a+((b-a+12)%24-12)*t)%24
    end
    local function scaledFog(haze,key,value)
        if key == "Density" then return math.clamp(value*haze,0,.68) end
        if key == "Haze" then return math.clamp(value*haze,0,6) end
        if key == "Glare" then return math.clamp(value*haze,0,1) end
        return value
    end
    local production = Bundle.visualProduction()
    local function tuned(id,profile,sceneClock)
        local preset = presets[id]
        local result = {}
        for key,value in pairs(preset) do result[key] = typeof(value) == "table" and table.clone(value) or value end
        local shot = production.legacy[id]
        result.clouds = table.clone(shot.clouds)
        result.waterLook = table.clone(production.water[id] or production.waterDefault)
        result.atm.Density, result.atm.Haze, result.atm.Glare, result.atm.Offset = table.unpack(shot.air)
        result.light.EnvironmentDiffuseScale, result.light.EnvironmentSpecularScale = table.unpack(shot.fill)
        -- Keep a usable floor in shadow without lifting every pixel or bleaching the sunlit key.
        result.light.Ambient = result.light.Ambient:Lerp(rgb(43,48,60),.17)
        result.light.ColorShift_Top = result.light.ColorShift_Top:Lerp(rgb(0,0,0),.43)
        result.shadows = shot.shadow
        result.rays.Intensity, result.rays.Spread, result.bloom.Threshold, result.bloom.Size = table.unpack(shot.highlights)
        result.bloom.Intensity = math.min(result.bloom.Intensity,.34)
        result.dof = lens(table.unpack(shot.lens))
        local degree = profile.temperature
        local color = degree >= 0 and rgb(255,205,158) or rgb(177,220,255)
        local amount = math.abs(degree)
        result.cc.TintColor = result.cc.TintColor:Lerp(color,amount*.48)
        result.light.ColorShift_Top = result.light.ColorShift_Top:Lerp(color,amount*.42)
        if profile.tintOn then
            local tint = result.cc.TintColor
            local custom = rgb(table.unpack(profile.tint))
            result.cc.TintColor = Color3.new(tint.R*custom.R,tint.G*custom.G,tint.B*custom.B)
        end
        result.cc.Contrast = result.cc.Contrast+profile.contrast
        result.cc.Saturation = result.cc.Saturation+profile.saturation
        result.light.ExposureCompensation = math.clamp(result.light.ExposureCompensation+profile.exposure,-2,2)
        result.bloom.Intensity = result.bloom.Intensity*profile.bloom
        result.rays.Intensity = result.rays.Intensity*profile.rays
        result.shadows = math.clamp(result.shadows*profile.softness,0,1)
        result.vignette = result.vignette*profile.vignette
        for key,value in pairs(result.atm) do result.atm[key] = scaledFog(profile.haze,key,value) end
        result.hazeWeight = math.min(profile.haze,1)
        local focus = profile.focusDistance
        if focus > 0 then result.dof.FocusDistance = focus end
        if profile.focusRadius > 0 then result.dof.InFocusRadius = profile.focusRadius end
        result.dof.FarIntensity = math.min(result.dof.FarIntensity*profile.dof,1)
        result.dof.NearIntensity = math.min(result.dof.NearIntensity*profile.dof,1)
        result.focus = profile.autofocus and 1 or (profile.autofocusPreset and preset.focus and 1 or 0)
        result.focus = profile.dof > 0 and result.focus or 0
        result.clock = profile.useClock and (profile.clock >= 0 and profile.clock or preset.clock) or sceneClock
        result.useClock = profile.useClock
        result.motion = (preset.motion or .62)*profile.dynamic
        result.mono = (preset.mono or 0)*(1-math.clamp(profile.saturation,0,.65))
        result.power = profile.power
        return result
    end
    local function group(a,b,t)
        local out = {}
        for key,value in pairs(a) do
            if type(value) == "boolean" then out[key] = value or b[key]
            else out[key] = blend(value,b[key],t) end
        end
        return out
    end
    function looks.resolve(state,sceneClock)
        if not state.enabled then return nil end
        local item = state.custom[state.preset]
        local id = item and item.base or state.preset
        local option = item and item.option or state.profiles[id]
        if not option then return nil end
        local look = tuned(id,option,sceneClock)
        local mixId,t = option.mixPreset,option.mixAmount
        if t <= 0 or mixId == "original" or (mixId == id and not item) then
            return look.power > 0 and look or nil
        end
        local other = tuned(mixId,item and item.secondary or state.profiles[mixId],sceneClock)
        local first,second = (1-t)*look.power,t*other.power
        local total = first+second
        if total <= 0 then return nil end
        if second <= 0 then look.power=total; return look end
        if first <= 0 then other.power=total; return other end
        local w = second/total
        for _, key in ipairs({"cc","light","atm","bloom","rays","dof","sky","clouds","waterLook"}) do look[key] = group(look[key],other[key],w) end
        for _, key in ipairs({"vignette","shadows","tape","wet","focus","hazeWeight","motion","aurora","moon","water","mono"}) do
            look[key] = blend(look[key] or 0,other[key] or 0,w)
        end
        look.edge = blend(look.edge,other.edge,w)
        look.clock,look.useClock = clockMix(look.clock,other.clock,w),look.useClock or other.useClock
        look.power = total
        return look
    end
    looks.production = production
    looks.presets,looks.grade,looks.light,looks.fog = presets,grade,light,fog
    looks.bloom,looks.rays,looks.lens,looks.sky,looks.mix,looks.clockMix = bloom,rays,lens,sky,blend,clockMix
    return looks
end

]===========]},
    {name="dynamics", source=[===========[
function Bundle.dynamics()
    local dynamics = {}
    local production = Bundle.visualProduction()
    local rgb = Color3.fromRGB
    local factors = {
        {up=0,down=0}, {up=.79,down=.61}, {up=.87,down=.70},
        {up=.94,down=.80}, {up=.96,down=.88},
    }
    function dynamics.qualityStep(state,fps,seconds,cap,target)
        local tier = math.clamp(state.tier,1,cap)
        if state.cap ~= cap or state.target ~= target then
            state.low,state.high,state.cap,state.target = 0,0,cap,target
        end
        state.tier = tier
        if not fps then state.low,state.high = 0,0; return tier end
        local threshold = factors[tier]
        state.low = tier > 1 and fps < target*threshold.down and state.low+seconds or 0
        state.high = tier < cap and fps >= target*factors[tier+1].up and state.high+seconds or 0
        if state.low >= 3.5 then
            state.tier,state.low,state.high = tier-1,0,0
        elseif state.high >= 9 then
            state.tier,state.low,state.high = tier+1,0,0
        end
        return state.tier
    end

    -- Intervals are bounded by the controller; no framebuffer readback or per-pixel work.
    function dynamics.new(workspace,lighting)
        local self = {adapt=0, exposureGoal=0, roofTime=1, focusTime=1, occlusion=0, solarTime=nil}
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.IgnoreWater = true
        local free = {}
        local function new(class,parent,fields)
            local object = Instance.new(class)
            for key,value in pairs(fields) do object[key]=value end
            object.Parent = parent
            return object
        end
        local anchor, beams, moon
        local cameraAt, tintAt, alphaAt, moonAlphaAt
        local phase = 0
        local function addAnchor()
            if anchor then return end
            anchor = new("Part",nil,{
                Name="TimkaSkyOptics", Anchored=true, Transparency=1, CastShadow=false,
                CanCollide=false,CanQuery=false,CanTouch=false, Size=Vector3.new(1,1,1),
            })
            free[#free+1] = anchor
        end
        local function addBeams()
            if beams then return end
            beams = {}
            for i=1,6 do
                local first = new("Attachment",anchor,{})
                local second = new("Attachment",anchor,{})
                local layer = new("Beam",anchor,{
                    Attachment0=first, Attachment1=second, FaceCamera=true, Enabled=false,
                    LightEmission=.8, LightInfluence=0, Width0=100, Width1=155, Segments=18,
                })
                beams[i] = {first,second,layer}
            end
        end
        local function addMoon()
            if moon then return end
            local point = new("Attachment",anchor,{})
            local board = new("BillboardGui",point,{
                Name="TimkaBloodMoon",Size=UDim2.fromScale(102,102),AlwaysOnTop=false,
                LightInfluence=0,Brightness=1.3,MaxDistance=1350,Enabled=false,
            })
            local discs = {}
            for i=1,4 do
                local factor = 1-(i-1)*.142
                local disc = new("Frame",board,{
                    AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(factor,factor),
                    BackgroundColor3=({rgb(116,28,58),rgb(148,35,59),rgb(199,55,61),rgb(255,118,92)})[i],
                    BackgroundTransparency=1, BorderSizePixel=0, ZIndex=i,
                })
                new("UICorner",disc,{CornerRadius=UDim.new(1,0)})
                discs[i] = disc
            end
            local disk = discs[4]
            new("UIGradient",disk,{
                Color=ColorSequence.new(rgb(255,200,145),rgb(155,43,57)), Rotation=115,
            })
            local craters = {}
            for i, spot in ipairs({{.34,.34,.21},{.56,.60,.25},{.62,.26,.12},{.30,.65,.14},{.61,.48,.18}}) do
                local crater = new("Frame",disk,{
                    Position=UDim2.fromScale(spot[1],spot[2]),Size=UDim2.fromScale(spot[3],spot[3]*.71),
                    BackgroundColor3=rgb(110,40,52),BackgroundTransparency=1,BorderSizePixel=0,
                    ZIndex=5, Rotation=({-15,22,78,12,43})[i],
                })
                new("UICorner",crater,{CornerRadius=UDim.new(1,0)})
                craters[i]=crater
            end
            moon = {point=point,board=board,discs=discs,craters=craters}
        end
        function self:character(character)
            params.FilterDescendantsInstances = character and {character} or {}
            self.roofTime,self.focusTime,self.focusGoal = 2,2,nil
        end
        function self:reset()
            self.adapt,self.exposureGoal,self.occlusion,self.roofTime = 0,0,0,1
            self.focusGoal,self.solarTime,self.focusTime = nil,nil,1
            self:sky(nil,0,0,0,0)
        end
        function self:sample(dt,camera,tier,enableExposure,activeFocus,weather)
            self.roofTime,self.focusTime = self.roofTime+dt,self.focusTime+dt
            local solar = lighting:GetSunDirection()
            local sunY = math.clamp(solar.Y,-1,1)
            local day,twilight,blue,night = production.solar(sunY)
            local lookState = self.solarTime
            if not lookState then lookState={}; self.solarTime=lookState end
            lookState.sun,lookState.day,lookState.twilight,lookState.blue,lookState.night = sunY,day,twilight,blue,night
            local exposure = 0
            if camera and enableExposure then
                local frame = camera.CFrame
                if self.roofTime >= (tier >= 4 and .32 or .56) then
                    self.roofTime = 0
                    local roof = workspace:Raycast(frame.Position,Vector3.new(0,84,0),params)
                    local side = roof and workspace:Raycast(frame.Position+frame.RightVector*5,Vector3.new(0,76,0),params)
                    local covered = roof and (side and 1 or .53) or 0
                    if roof and roof.Distance > 35 then covered=covered*.72 end
                    self.occlusion = covered
                end
                local cloud = ({rain=.10,heavy=.16,storm=.25,fog=.14,snow=.08})[weather] or 0
                exposure = (.12+.19*day)*self.occlusion-.095*day*(1-self.occlusion)+cloud*.20
            else
                self.occlusion = 0
            end
            self.exposureGoal = exposure
            local speed = exposure < self.adapt and 2.24 or 1.18
            self.adapt = self.adapt+(exposure-self.adapt)*(1-math.exp(-math.min(dt,.35)*speed))
            if camera and activeFocus and self.focusTime >= (tier>=5 and .13 or .23) then
                self.focusTime=0
                local cf=camera.CFrame
                local hit=workspace:Raycast(cf.Position,cf.LookVector*190,params)
                self.focusGoal=hit and math.clamp(hit.Distance,9,175) or nil
            elseif not activeFocus then
                self.focusGoal=nil
            end
            return lookState
        end
        function self:pose(class,key,value,profile,weather,weatherPower)
            local time = self.solarTime
            if not time then return value end
            local strength = profile.motion
            local day,dusk,blue,night = time.day,time.twilight,time.blue,time.night
            local mist = weather=="fog" and .38 or (weather=="storm" and .32 or (weather=="heavy" and .18 or (weather=="rain" and .07 or 0)))
            if class == "Lighting" then
                if key == "ExposureCompensation" then
                    return math.clamp(value+profile.exposure*self.adapt+(.07*dusk+.039*blue)*strength,-3,3)
                elseif key == "Ambient" or key == "OutdoorAmbient" then
                    local target = rgb(74,95,141):Lerp(rgb(172,134,115),dusk*.68):Lerp(rgb(155,178,204),day*.66)
                    return value:Lerp(target,(key=="Ambient" and .18 or .26)*strength)
                elseif key == "ColorShift_Top" then
                    return value:Lerp(rgb(146,164,231):Lerp(rgb(255,166,108),dusk):Lerp(rgb(255,240,217),day*.63),.28*strength)
                elseif key == "Brightness" then
                    return value*(1+(.065*day+.07*dusk-.20*night)*strength)
                end
            elseif class == "Atmosphere" then
                if key == "Density" then return math.clamp(value+profile.haze*strength*((1-day)*.033+dusk*.045+mist*.12*weatherPower),0,.76) end
                if key == "Haze" then return math.clamp(value+profile.haze*strength*(dusk*.49+blue*.31+mist*weatherPower),0,7) end
                if key == "Glare" then return value*(1+(.18*dusk-.63*(1-day))*strength) end
                if key == "Color" then
                    return value:Lerp(rgb(116,141,197):Lerp(rgb(250,177,142),dusk):Lerp(rgb(191,222,247),day*.62),
                        .21*strength*profile.haze)
                end
            elseif class == "SunRaysEffect" and key == "Intensity" then
                return value*math.clamp(.07+.90*day+.61*dusk-.61*mist,0,1.22)
            end
            return value
        end
        function self:sky(camera,aurora,redMoon,tier,dt)
            local ready = camera and (aurora>.008 or redMoon>.008)
            if not ready then
                if anchor and anchor.Parent then anchor.Parent=nil end
                return
            end
            addAnchor()
            local position=camera.CFrame.Position
            if not cameraAt or (position-cameraAt).Magnitude>.5 then
                cameraAt=position
                anchor.CFrame=CFrame.new(position)
            end
            if not anchor.Parent then anchor.Parent=workspace end
            if aurora>.008 then addBeams() end
            phase=(phase+dt*.43)%(math.pi*2)
            local opacity = math.round(aurora*32)/32
            if beams then
                local count=({0,2,3,5,6})[tier] or 0
                for i,entry in ipairs(beams) do
                    local first,last,beam=entry[1],entry[2],entry[3]
                    beam.Enabled=i<=count and aurora>.008
                    if beam.Enabled then
                        local angle=(i-1)/count*math.pi*2
                        local span=angle+.67
                        local elev=125+i*22+math.sin(phase*2+angle)*44
                        first.Position=Vector3.new(math.sin(angle)*1140,elev,-math.cos(angle)*1140)
                        last.Position=Vector3.new(math.sin(span)*1110,elev+65,-math.cos(span)*1110)
                        beam.CurveSize0=105+math.sin(phase*3+angle)*105
                        beam.CurveSize1=-122+math.cos(phase*3+angle)*76
                        if tintAt~=tier then
                            beam.Color=ColorSequence.new({
                                ColorSequenceKeypoint.new(0,rgb(118,87,244)),
                                ColorSequenceKeypoint.new(.38,rgb(70,244,181)),
                                ColorSequenceKeypoint.new(.69,rgb(79,222,239)),
                                ColorSequenceKeypoint.new(1,rgb(164,93,252)),
                            })
                            beam.Segments=tier>=4 and 20 or 11
                        end
                        if alphaAt~=opacity or tintAt~=tier then
                            beam.Transparency=NumberSequence.new({
                                NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.27,1-opacity*.45),
                                NumberSequenceKeypoint.new(.64,1-opacity*.59),NumberSequenceKeypoint.new(1,1),
                            })
                        end
                    end
                end
                if aurora>.008 then tintAt,alphaAt=tier,opacity end
            end
            if redMoon>.008 then addMoon() end
            if moon then
                local dir=lighting:GetMoonDirection()
                moon.board.Enabled=redMoon>.008 and dir.Y>-.025
                local quant=math.round(redMoon*48)/48
                if moon.board.Enabled then
                    moon.point.Position=dir*870
                    if moonAlphaAt~=quant then
                        for i,disc in ipairs(moon.discs) do
                            disc.BackgroundTransparency=1-quant*({.12,.24,.43,.98})[i]
                        end
                        for _,crater in ipairs(moon.craters) do crater.BackgroundTransparency=1-quant*.29 end
                        moonAlphaAt=quant
                    end
                end
            end
        end
        function self:destroy()
            for _,object in ipairs(free) do object:Destroy() end
            table.clear(free)
            anchor,beams,moon=nil,nil,nil
        end
        return self
    end
    return dynamics
end

-- Optional game mechanic. The place's server controls participation and arena bounds.
]===========]},
    {name="arenaKnockback", source=[===========[
function Bundle.arenaKnockback()
    local Players = game:GetService("Players")
    local World = game:GetService("Workspace")
    local Storage = game:GetService("ReplicatedStorage")
    local Collection = game:GetService("CollectionService")
    if Storage:FindFirstChild("TimkaArenaKnockback") then return end
    local requests = Instance.new("RemoteEvent")
    requests.Name = "TimkaArenaKnockback"
    local rateLimit, noticeLimit = {},{}

    local function liveRoot(player)
        if player.Parent ~= Players or player:GetAttribute("TimkaArenaKnockbackParticipant") ~= true then return nil end
        local character = player.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if root and root:IsA("BasePart") and not root.Anchored and humanoid and humanoid.Health > 0 then return root end
        return nil
    end

    local function contains(arena, position)
        local localPosition = arena.CFrame:PointToObjectSpace(position)
        local half = arena.Size*.5
        return math.abs(localPosition.X) <= half.X and math.abs(localPosition.Y) <= half.Y
            and math.abs(localPosition.Z) <= half.Z
    end

    local function arenaAt(position)
        for _, zone in ipairs(Collection:GetTagged("TimkaKnockbackArena")) do
            if zone:IsA("BasePart") and zone.Anchored and zone:IsDescendantOf(World) and contains(zone,position) then
                return zone
            end
        end
        return nil
    end

    local function knockback(origin, target, arena, maximumDistance)
        local root = liveRoot(target)
        if not root or root == origin or not contains(arena,root.Position) then return false end
        local distance = root.Position-origin.Position
        if distance.Magnitude > maximumDistance then return false end
        local horizontal = Vector3.new(distance.X,0,distance.Z)
        if horizontal.Magnitude < .18 then return false end
        local mass = root.AssemblyMass
        if mass <= 0 or mass > 1000 then return false end
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances = {origin.Parent,root.Parent,arena}
        if World:Raycast(origin.Position,distance,params) then return false end
        root:ApplyImpulse((horizontal.Unit*28+Vector3.new(0,12,0))*mass)
        return true
    end

    requests.OnServerEvent:Connect(function(player,requestId,action,userId,excluding)
        if type(requestId) ~= "number" or requestId < 1 or requestId > 10000000 or requestId%1 ~= 0 then return end
        if action ~= "single" and action ~= "area" then return end
        if action == "single" and (type(userId) ~= "number" or math.abs(userId) > 9007199254740991 or userId%1 ~= 0) then return end
        local now = os.clock()
        if now < (rateLimit[player] or 0) then
            if now >= (noticeLimit[player] or 0) then
                noticeLimit[player] = now+.75
                requests:FireClient(player,requestId,0,"cooldown")
            end
            return
        end
        rateLimit[player] = now + (action == "area" and 3 or 1.4)
        local origin = World:GetAttribute("TimkaArenaKnockbackEnabled") == true and liveRoot(player)
        local arena = origin and arenaAt(origin.Position)
        local count = 0
        if arena and action == "single" then
            local target = Players:GetPlayerByUserId(userId)
            if target and target ~= player and knockback(origin,target,arena,14) then count = 1 end
        elseif arena then
            local skip = {}
            if type(excluding) == "table" then
                for index = 1,math.min(128,#excluding) do
                    local id = excluding[index]
                    if type(id) == "number" and id%1 == 0 then skip[id] = true end
                end
            end
            for _, target in ipairs(Players:GetPlayers()) do
                if target ~= player and not skip[target.UserId] and knockback(origin,target,arena,10) then count += 1 end
                if count >= 5 then break end
            end
        end
        requests:FireClient(player,requestId,count,not arena and "unavailable" or nil)
    end)
    Players.PlayerRemoving:Connect(function(player) rateLimit[player],noticeLimit[player] = nil,nil end)
    requests.Parent = Storage
end

-- Optional retreat ability for experiences that explicitly authorize it on the server.
]===========]},
    {name="retreatClient", source=[===========[
function Bundle.retreatClient(hooks)
    local client = {stage="Idle",reason="ready",ack=false}
    local remote, connection, serial, sent
    local distance, fov, sight
    local attempts, retryAt, nextPacket = 0,0,0
    local awaiting, deadline, capacityWait, requestedRevision
    local denied = false
    local retryDelay = {1,2,4,8,12}
    local maxAttempts = #retryDelay+1
    local stages = {Idle=true,Detecting=true,Searching=true,Teleporting=true,Cooldown=true}

    function client:show(stage,reason)
        self.stage,self.reason = stage,reason
        hooks.paint(stage,reason)
    end
    local function reset()
        client.ack,denied = false,false
        attempts,retryAt = 0,0
        awaiting,deadline,capacityWait,requestedRevision = nil,nil,nil,nil
    end
    function client:stop()
        if connection then connection:Disconnect(); connection = nil end
        local endpoint, needsStop = remote,sent
        remote,serial,sent = nil,nil,nil
        distance,fov,sight = nil,nil,nil
        reset()
        if needsStop and endpoint and endpoint.Parent then endpoint:FireServer("stop",hooks.nextSerial()) end
    end
    local function backoff(now)
        retryAt = retryDelay[attempts] and now+retryDelay[attempts] or math.huge
    end
    function client:sync(endpoint,wantedDistance,wantedFov,wantedSight,now)
        if endpoint ~= remote then
            self:stop()
            remote = endpoint
            connection = endpoint.OnClientEvent:Connect(function(id,stage,reason,kind)
                if remote ~= endpoint or id ~= serial or not stages[stage] or type(reason) ~= "string" then return end
                if kind == "accepted" and awaiting then
                    self.ack,awaiting,deadline,capacityWait = true,nil,nil,nil
                elseif kind == "rejected" and (awaiting or self.ack) then
                    self.ack,awaiting,deadline = false,nil,nil
                    capacityWait,denied = reason == "session_capacity",reason ~= "session_capacity"
                    backoff(hooks.clock())
                elseif kind ~= "state" or not self.ack then
                    return
                end
                self:show(stage,reason)
            end)
        end
        if wantedDistance ~= distance or wantedFov ~= fov or wantedSight ~= sight then
            distance,fov,sight = wantedDistance,wantedFov,wantedSight
            serial = nil -- Ignore replies carrying the previous configuration.
            reset()
        end
        if self.ack or denied or now < nextPacket then return end
        if deadline then
            if now < deadline then return end
            deadline = nil
            backoff(now)
            self:show("Idle",capacityWait and "session_capacity" or "server_timeout")
        end
        local revision = endpoint:GetAttribute("TimkaRetreatCapacityRevision")
        local reopened = capacityWait and revision ~= requestedRevision
        if not reopened and (attempts >= maxAttempts or now < retryAt) then return end
        local recover = attempts >= maxAttempts
        attempts = math.min(attempts+1,maxAttempts)
        requestedRevision = revision
        serial,awaiting,deadline,nextPacket = hooks.nextSerial(),true,now+1.5,now+(recover and 2 or .30)
        sent = true
        self:show("Idle","waiting")
        endpoint:FireServer("enable",serial,distance,fov,sight)
    end
    return client
end

]===========]},
    {name="retreatMachine", source=[===========[
function Bundle.retreatMachine(hooks)
    local machine = {stage="Idle", due=0}
    local character, search, proposed
    local function state(name, reason)
        machine.stage = name
        if type(reason) ~= "string" then reason = "geometry_error" end
        pcall(hooks.report,name,reason)
    end
    local function rest(now, reason, duration)
        character,search,proposed = nil,nil,nil
        machine.due = now+duration
        state("Cooldown",reason)
    end
    local function advance(now)
        if now < machine.due then return end
        local stage = machine.stage
        if stage == "Cooldown" then state("Idle","ready"); return end
        local current,reason = hooks.snapshot()
        if not current then
            rest(now,reason or "no_character",.50)
            return
        end
        if stage ~= "Idle" and current.character ~= character then
            rest(now,"character_changed",.24)
            return
        end
        if stage == "Idle" then
            character = current.character
            state("Detecting","checking")
        elseif stage == "Detecting" then
            local seen,why = hooks.detect(current)
            if seen then
                search = hooks.begin(current)
                state("Searching","searching")
            else
                character = nil
                machine.due = now+.36
                state("Idle",why or "not_seen")
            end
        elseif stage == "Searching" then
            local target,done,why = hooks.search(current,search)
            if target then
                proposed = target
                state("Teleporting","validating")
            elseif done then
                rest(now,why or "no_position",.55)
            end
        elseif stage == "Teleporting" then
            local moved,why = hooks.move(current,proposed,now)
            rest(now,why or (moved and "moved" or "no_position"),moved and 1.65 or .55)
        end
    end
    function machine:step(now)
        local ok = pcall(advance,now)
        if not ok then rest(now,"geometry_error",.80) end
    end
    return machine
end

]===========]},
    {name="arenaRetreat", source=[===========[
function Bundle.arenaRetreat()
    local Players = game:GetService("Players")
    local World = game:GetService("Workspace")
    local Storage = game:GetService("ReplicatedStorage")
    local Collection = game:GetService("CollectionService")
    local RunService = game:GetService("RunService")
    if Storage:FindFirstChild("TimkaArenaRetreat") then return end
    local remote = Instance.new("RemoteEvent")
    remote.Name = "TimkaArenaRetreat"
    local capacityRevision, limit = 0,24
    remote:SetAttribute("TimkaRetreatProtocol",2)
    remote:SetAttribute("TimkaRetreatCapacityRevision",capacityRevision)
    local sessions, roster, packetAt, movedAt, stoppedAt = {},{},{},{},{}
    local cursor = 1

    local function contains(area, point)
        local p,h = area.CFrame:PointToObjectSpace(point),area.Size*.5
        return math.abs(p.X)<=h.X and math.abs(p.Y)<=h.Y and math.abs(p.Z)<=h.Z
    end
    local function mag(point)
        return point.X == point.X and point.Y == point.Y and point.Z == point.Z
            and math.abs(point.X) < 1e5 and math.abs(point.Y) < 1e5 and math.abs(point.Z) < 1e5
    end
    local function number(value, fallback, low, high)
        if type(value) ~= "number" or value ~= value then return fallback end
        return math.clamp(value,low,high)
    end
    local function activePart(obj)
        return obj:IsA("BasePart") and obj.Anchored and obj:IsDescendantOf(World)
    end
    local function avatar(character)
        if not character or not character:IsDescendantOf(World) then return nil end
        local hum = character:FindFirstChildOfClass("Humanoid")
        local root = character:FindFirstChild("HumanoidRootPart")
        if not hum or not root or not root:IsA("BasePart") or hum.Health<=0 or not mag(root.Position) then return nil end
        return root,hum
    end
    local function arenaAt(position)
        for _, zone in ipairs(Collection:GetTagged("TimkaRetreatArena")) do
            if activePart(zone) and not zone.CanCollide and contains(zone,position) then return zone end
        end
        return nil
    end
    local function roomAllows(player, zone, marker)
        if not activePart(marker) or marker.CanCollide or not contains(zone,marker.Position) then return false end
        local zoneId = zone:GetAttribute("TimkaRetreatZoneId")
        if type(zoneId) ~= "string" or zoneId == "" or marker:GetAttribute("TimkaRetreatZoneId") ~= zoneId then return false end
        local markerGroup = marker:GetAttribute("TimkaRetreatGroup")
        return not markerGroup or markerGroup == player:GetAttribute("TimkaRetreatGroup")
    end
    local function rayParams(exclude, forSupport)
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances = exclude
        params.IgnoreWater = forSupport == false
        params.RespectCanCollide = true
        return params
    end
    local function watchable(context)
        local zone,origin = context.zone,context.root.Position
        local observers, taken, overflow = {},{},false
        local function include(model, eye)
            if taken[eye] or not eye:IsA("BasePart") or not eye:IsDescendantOf(World) or not contains(zone,eye.Position)
                or (eye.Position-origin).Magnitude > context.sight+context.distance then return end
            taken[eye] = true
            if #observers>=12 then overflow = true;return end
            local attr = model:GetAttribute("TimkaRetreatFov")
            local fov = math.max(context.fov,number(attr,context.fov,45,160))
            observers[#observers+1] = {
                eye=eye, cosine=math.cos(math.rad(fov*.5)),
                params=rayParams({model,context.character,zone},false),
            }
        end
        for _, tagged in ipairs(Collection:GetTagged("TimkaRetreatObserver")) do
            -- Player observers come from server-approved opposing teams below.
            if tagged:IsA("Model") and tagged ~= context.character and not Players:GetPlayerFromCharacter(tagged) then
                local root = avatar(tagged)
                if root then include(tagged,tagged:FindFirstChild("Head") or root) end
            elseif tagged:IsA("BasePart") and tagged.Anchored then
                include(tagged,tagged)
            end
        end
        if context.player.Team and not context.player.Neutral then
            for _, other in ipairs(Players:GetPlayers()) do
                if other ~= context.player and other.Team and not other.Neutral and other.Team ~= context.player.Team
                    and other:GetAttribute("TimkaRetreatParticipant") == true then
                    local root = avatar(other.Character)
                    if root then include(other.Character,other.Character:FindFirstChild("Head") or root) end
                end
            end
        end
        return observers,overflow
    end
    local function visibility(observers, position, reach, height)
        local blocked = false
        local upper = position+Vector3.new(0,height,0)
        for _, observer in ipairs(observers) do
            for _, spot in ipairs({upper,position}) do
                local eye = observer.eye
                local delta = spot-eye.Position
                local length = delta.Magnitude
                if length < .10 then return "visible" end
                if length <= reach and eye.CFrame.LookVector:Dot(delta.Unit) >= observer.cosine then
                    if not World:Raycast(eye.Position,delta,observer.params) then return "visible" end
                    blocked = true
                end
            end
        end
        return blocked and "occluded" or "not_seen"
    end
    local function footHeight(character,hum,root)
        local height = root.Size.Y*.5 + math.max(0,hum.HipHeight)
        if hum.RigType == Enum.HumanoidRigType.R6 then
            local leg = character:FindFirstChild("Left Leg")
            height += leg and leg.Size.Y or 2
        end
        return height
    end
    local function geometry(context, marker)
        local zone,root = context.zone,context.root
        if not roomAllows(context.player,zone,marker) then return nil end
        local origin = root.Position
        local distance = (marker.Position-origin).Magnitude
        if distance < 3 or distance > context.distance or math.abs(marker.Position.Y-origin.Y) > 9 then return nil end
        local exclude = {context.character,zone,marker}
        local floorParams = rayParams(exclude,true)
        local ground = World:Raycast(marker.Position+Vector3.new(0,4,0),Vector3.new(0,-11,0),floorParams)
        if not ground or ground.Material == Enum.Material.Water or ground.Normal.Y < .75 then return nil end
        if not ground.Instance:IsA("Terrain") and (not activePart(ground.Instance) or not ground.Instance.CanCollide) then return nil end
        local stepUp = context.footHeight
        local width = math.max(root.Size.X,root.Size.Z,1.8)
        local top = math.max(root.Size.Y*.7,context.eyeHeight+.45)
        local target = ground.Position+Vector3.new(0,stepUp+.07,0)
        local half = width*.39
        local checks = {Vector3.new(-half,0,-half),Vector3.new(-half,0,half),
            Vector3.new(half,0,-half),Vector3.new(half,0,half)}
        for _, offset in ipairs(checks) do
            local sample = World:Raycast(ground.Position+offset+Vector3.new(0,.65,0),Vector3.new(0,-1.30,0),floorParams)
            if not sample or sample.Material == Enum.Material.Water or sample.Normal.Y < .75
                or (not sample.Instance:IsA("Terrain") and (not activePart(sample.Instance) or not sample.Instance.CanCollide))
                or math.abs(sample.Position.Y-ground.Position.Y) > .27 then return nil end
        end
        if target.Y <= World.FallenPartsDestroyHeight+12 or math.abs(target.Y-origin.Y)>6
            or (target-origin).Magnitude>context.distance or not contains(zone,target)
            or not contains(zone,target+Vector3.new(0,top,0)) then return nil end
        local boxHeight = stepUp+top-.28
        local box = Vector3.new(width,boxHeight,width)
        local offset = Vector3.new(0,.29+boxHeight*.5-stepUp,0)
        local overlap = OverlapParams.new()
        overlap.FilterType,overlap.FilterDescendantsInstances = Enum.RaycastFilterType.Exclude,exclude
        overlap.RespectCanCollide,overlap.MaxParts = true,1
        if #World:GetPartBoundsInBox(CFrame.new(target+offset),box,overlap)>0 then return nil end
        if World:Blockcast(CFrame.new(origin+offset),box,target-origin,rayParams(exclude,false)) then return nil end
        for _, other in ipairs(Players:GetPlayers()) do
            if other ~= context.player then
                local otherRoot = avatar(other.Character)
                if otherRoot and (otherRoot.Position-target).Magnitude < width+1 then return nil end
            end
        end
        return target
    end

    local function makeSession(player, session)
        local previousStage, previousReason
        return Bundle.retreatMachine({
            report=function(stage, reason)
                if previousStage ~= stage or previousReason ~= reason then
                    previousStage,previousReason = stage,reason
                    remote:FireClient(player,session.serial,stage,reason,"state")
                end
            end,
            snapshot=function()
                if World:GetAttribute("TimkaArenaRetreatEnabled") ~= true or player:GetAttribute("TimkaRetreatParticipant") ~= true then
                    return nil,"not_authorized"
                end
                local character = player.Character
                local root,hum = avatar(character)
                if not root or root.Anchored or hum.Sit then return nil,"no_character" end
                local zone = arenaAt(root.Position)
                if not zone then return nil,"outside_arena" end
                local stepUp = footHeight(character,hum,root)
                local support = World:Raycast(root.Position+Vector3.new(0,.15,0),Vector3.new(0,-stepUp-.65,0),rayParams({character,zone},true))
                if not support or support.Normal.Y < .55 or support.Material == Enum.Material.Water then return nil,"no_character" end
                local head = character:FindFirstChild("Head")
                local eyeHeight = head and head:IsA("BasePart") and math.clamp(head.Position.Y-root.Position.Y,.7,3.8) or 1.5
                return {player=player,character=character,root=root,zone=zone,eyeHeight=eyeHeight,footHeight=stepUp,
                    distance=math.min(session.distance,number(zone:GetAttribute("TimkaRetreatMaxDistance"),36,8,56)),
                    fov=math.max(session.fov,number(zone:GetAttribute("TimkaRetreatMinFov"),80,45,155)),
                    sight=math.max(session.sight,number(zone:GetAttribute("TimkaRetreatSightRange"),100,24,150))}
            end,
            detect=function(context)
                local observers,overflow = watchable(context)
                if overflow then return false,"too_many_observers" end
                if #observers==0 then return false,"no_observers" end
                local view = visibility(observers,context.root.Position,context.sight,context.eyeHeight)
                return view == "visible",view
            end,
            begin=function(context)
                local markers = {}
                local origin = context.root.Position
                for _, marker in ipairs(Collection:GetTagged("TimkaRetreatAnchor")) do
                    if roomAllows(player,context.zone,marker) then
                        local distance = (marker.Position-origin).Magnitude
                        if distance >=3 and distance<=context.distance then markers[#markers+1] = {node=marker,distance=distance} end
                    end
                end
                table.sort(markers,function(a,b) return a.distance<b.distance end)
                return {zone=context.zone,markers=markers,next=1,best=nil}
            end,
            search=function(context,search)
                if search.zone ~= context.zone then return nil,true,"outside_arena" end
                local observers,overflow = watchable(context)
                if overflow then return nil,true,"too_many_observers" end
                local view = visibility(observers,context.root.Position,context.sight,context.eyeHeight)
                if view ~= "visible" then return nil,true,view end
                -- Use a small, bounded number of collision validations per tick.
                local last = math.min(#search.markers,16)
                for _ = 1,2 do
                    if search.next>last then return search.best,true,"no_position" end
                    local marker = search.markers[search.next].node
                    search.next += 1
                    local position = geometry(context,marker)
                    if position then
                        local destinationView = visibility(observers,position,context.sight,context.eyeHeight)
                        if destinationView ~= "visible" then
                            local choice = {marker=marker,zone=context.zone}
                            if destinationView == "occluded" then return choice,true end
                            search.best = search.best or choice
                        end
                    end
                end
                return nil,false
            end,
            move=function(context, choice, now)
                if now < (movedAt[player] or 0) then return false,"cooldown" end
                if context.zone ~= choice.zone then return false,"outside_arena" end
                local observers,overflow = watchable(context)
                if overflow then return false,"too_many_observers" end
                local view = visibility(observers,context.root.Position,context.sight,context.eyeHeight)
                if view ~= "visible" then return false,view end
                local position = geometry(context,choice.marker)
                if not position or visibility(observers,position,context.sight,context.eyeHeight) == "visible" then
                    return false,"destination_changed"
                end
                local root,character = context.root,context.character
                local offset = root.CFrame:ToObjectSpace(character:GetPivot())
                movedAt[player] = now+1.65
                character:PivotTo(CFrame.new(position)*root.CFrame.Rotation*offset)
                root.AssemblyLinearVelocity,root.AssemblyAngularVelocity = Vector3.zero,Vector3.zero
                return true,"moved"
            end,
        })
    end

    local function remove(player)
        local entry = sessions[player]
        if not entry then return end
        local index,last = entry.index,#roster
        if index < last then
            local shifted = roster[last]
            roster[index],sessions[shifted].index = shifted,index
            if index < cursor and last >= cursor then cursor = index end
        end
        roster[last],sessions[player] = nil,nil
        if last == limit then
            capacityRevision += 1
            remote:SetAttribute("TimkaRetreatCapacityRevision",capacityRevision)
        end
    end
    local function permitted(player)
        return World:GetAttribute("TimkaArenaRetreatEnabled") == true and player:GetAttribute("TimkaRetreatParticipant") == true
    end
    remote.OnServerEvent:Connect(function(player, action, serial, distance, fov, sight)
        if type(serial) ~= "number" or serial%1 ~= 0 or serial<1 or serial>1e8 then return end
        if action == "stop" then
            stoppedAt[player] = math.max(serial,stoppedAt[player] or 0)
            local session = sessions[player]
            if session and serial>=session.serial then remove(player) end
            return
        end
        if action ~= "enable" or serial <= (stoppedAt[player] or 0) then return end
        local session = sessions[player]
        if session and serial < session.serial then return end
        local now = os.clock()
        if now < (packetAt[player] or 0) then return end
        packetAt[player] = now+.22
        if not permitted(player) then
            remove(player)
            remote:FireClient(player,serial,"Idle","not_authorized","rejected")
            return
        end
        if not session then
            if #roster>=limit then
                remote:FireClient(player,serial,"Idle","session_capacity","rejected")
                return
            end
            session = {index=#roster+1}
            roster[session.index],sessions[player] = player,session
            session.machine = makeSession(player,session)
        end
        session.serial = serial
        session.distance = number(distance,28,8,56)
        session.fov = number(fov,100,45,155)
        session.sight = number(sight,120,24,180)
        remote:FireClient(player,serial,session.machine.stage,"ready","accepted")
    end)
    Players.PlayerRemoving:Connect(function(player)
        remove(player)
        packetAt[player],movedAt[player],stoppedAt[player] = nil,nil,nil
    end)
    local elapsed = 0
    RunService.Heartbeat:Connect(function(dt)
        if #roster==0 then elapsed=0;return end
        elapsed += dt
        if elapsed < .17 then return end
        elapsed = 0
        local now = os.clock()
        for _ = 1,math.min(4,#roster) do
            if #roster==0 then break end
            if cursor > #roster then cursor = 1 end
            local player = roster[cursor]
            if not permitted(player) then
                remote:FireClient(player,sessions[player].serial,"Idle","not_authorized","rejected")
                remove(player)
            else
                sessions[player].machine:step(now)
                cursor += 1
            end
        end
    end)
    remote.Parent = Storage
end

]===========]},
    {name="server", source=[===========[
function Bundle.server(schema)
    -- Сохраняет совместимость с DataStore версии 4.0.
    local Players=game:GetService("Players")
    local DataStoreService=game:GetService("DataStoreService")
    local ReplicatedStorage=game:GetService("ReplicatedStorage")
    local HttpService=game:GetService("HttpService")
    local RunService=game:GetService("RunService")
    local available,store=pcall(function()
        return DataStoreService:GetDataStore(RunService:IsStudio() and "TimkaStudioShaders40" or "TimkaShaders40")
    end)
    if not available then
        warn("TIMKA: хранилище недоступно, настройки действуют в сеансе • "..tostring(store))
        return
    end
    assert(not ReplicatedStorage:FindFirstChild("TimkaShaderSettingsEvent"),"TIMKA: требуется один Script TimkaShaderStorage")
    local remote=Instance.new("RemoteEvent")
    remote.Name="TimkaShaderSettingsEvent"
    remote:SetAttribute("TimkaPremiumRevision",1)
    remote:SetAttribute("TimkaShortcutRevision",1)
    local states={}
    local closing=false
    local function tell(s,action,data,id)
        if s.player.Parent==Players then remote:FireClient(s.player,action,id or s.request,data) end
    end
    local function prepare(s)
        if s.loading or s.loadBackoff or s.ready or s.stale or s.exiting or closing then return end
        s.loading=true
        task.spawn(function()
            local newer=false
            local ok,result=pcall(function()
                return store:UpdateAsync(s.key,function(current)
                    if s.exiting or closing then return nil end
                    if type(current)~="table" then current={} end
                    newer=type(current.started)=="number" and
                        (current.started>s.started or (current.started==s.started and type(current.token)=="string" and current.token>s.token))
                    if newer then return nil end
                    local profile=current.profile
                    if not profile and type(current.shaders)=="table" then profile=current end
                    return {token=s.token,started=s.started,profile=profile}
                end)
            end)
            s.loading=false
            if s.exiting or closing then return end
            if ok and type(result)=="table" and result.token==s.token then
                s.ready,s.loadRetries,s.loaded=true,0,result.profile
                tell(s,"profile",s.loaded)
            elseif ok and newer then
                s.stale=true
                tell(s,"inactive")
            else
                s.loadRetries=math.min(s.loadRetries+1,5)
                tell(s,"waiting")
                s.loadBackoff=true
                task.delay(math.min(2^s.loadRetries,32),function()
                    s.loadBackoff=false
                    prepare(s)
                end)
            end
        end)
    end
    local function flush(s,force)
        if s.writing or not s.ready or not s.pending then return end
        if not force and DataStoreService:GetRequestBudgetForRequestType(Enum.DataStoreRequestType.UpdateAsync)<1 then
            return
        end
        local pending=s.pending
        local own=false
        s.writing=true
        local ok,result=pcall(function()
            return store:UpdateAsync(s.key,function(current)
                own=type(current)=="table" and current.token==s.token
                if not own then return nil end
                return {token=s.token,started=s.started,profile=pending.profile}
            end)
        end)
        s.writing=false
        if ok and result and own then
            s.loaded,s.writeRetries=pending.profile,0
            if s.pending==pending then s.pending=nil end
            tell(s,"saved",pending.serial,pending.request)
        elseif ok and not own then
            s.ready,s.stale,s.pending=false,true,nil
            tell(s,"inactive")
        else
            s.writeRetries=math.min(s.writeRetries+1,4)
            tell(s,"retrying",pending.serial,pending.request)
        end
    end
    local function schedule(s,delay)
        if s.scheduled or s.exiting or closing or not s.ready then return end
        s.scheduled=true
        task.delay(delay,function()
            s.scheduled=false
            if s.exiting or closing then return end
            flush(s,false)
            if s.pending then schedule(s,math.min(4*2^s.writeRetries,60)) end
        end)
    end
    local function validRequest(id)
        return type(id)=="string" and #id==36 and id:match("^[%x%-]+$")~=nil
    end
    remote.OnServerEvent:Connect(function(player,action,id,serial,encoded)
        if closing or not validRequest(id) then return end
        local s=states[player]
        if action=="load" then
            if not s then
                s={player=player,key="player:"..player.UserId,token=HttpService:GenerateGUID(false),
                    started=DateTime.now().UnixTimestampMillis,serial=0,loadRetries=0,writeRetries=0}
                states[player]=s
            elseif s.exiting or id==s.request then return end
            s.request,s.serial=id,0
            if s.ready then tell(s,"profile",s.pending and s.pending.profile or s.loaded)
            elseif s.stale then tell(s,"inactive")
            else prepare(s) end
            return
        end
        if action~="save" or not s or not s.ready or s.exiting or id~=s.request then return end
        if type(serial)~="number" or serial~=math.floor(serial) or serial<=s.serial or serial>1e9
            or type(encoded)~="string" or #encoded>schema.maxJsonBytes then return end
        local now=os.clock()
        s.tokens=math.min(14,(s.tokens or 14)+(now-(s.lastPacket or now))*4)
        s.lastPacket=now
        if s.tokens<1 then return end
        s.tokens=s.tokens-1
        local ok,data=pcall(HttpService.JSONDecode,HttpService,encoded)
        if not ok or type(data)~="table" or data.schemaVersion~=50 then return end
        local premium = schema.cleanPremium(data.premium, true)
        local previous = s.pending and s.pending.profile or s.loaded
        local previousPremium = type(previous) == "table" and previous.premium or nil
        if not premium then
            data.premium = previousPremium
        elseif not premium.shortcuts and type(previousPremium) == "table" then
            premium.shortcuts = previousPremium.shortcuts
            data.premium = premium
        end
        s.serial=serial
        s.pending={profile=schema.clean(data),serial=serial,request=id}
        schedule(s,4)
    end)
    remote.Parent=ReplicatedStorage
    local function drain(s)
        local deadline=os.clock()+19
        if s.draining then
            while s.draining and os.clock()<deadline do task.wait(.1) end
            return
        end
        s.exiting,s.draining=true,true
        repeat
            while s.writing and os.clock()<deadline do task.wait(.1) end
            if not s.writing then flush(s,true) end
            if not s.ready or not s.pending or os.clock()>=deadline then break end
            task.wait(1)
        until false
        s.draining=false
    end
    Players.PlayerRemoving:Connect(function(player)
        local s=states[player]
        if s then drain(s); states[player]=nil end
    end)
    game:BindToClose(function()
        closing=true
        local waiting=0
        for _,s in pairs(states) do
            if s.pending or s.writing then
                waiting=waiting+1
                task.spawn(function() drain(s); waiting=waiting-1 end)
            end
        end
        local deadline=os.clock()+23
        while waiting>0 and os.clock()<deadline do task.wait(.1) end
    end)
end



-- ОТ ТИМКИ | NEON EDITION 5.4 — FULL EDITION + SHADERS 5.2
-- Полный единый Lua-файл. Клиентский запуск сохраняет исходные точки входа 3.2.
-- Не разделяй этот файл на части.

]===========]},
    {name="mapParticles", source=[===========[
function Bundle.mapParticles(c)
    local world=c.world
    local registry=c.owned
    local leases=setmetatable({}, {__mode="k"})
    local tracked={}
    local work=Bundle.premiumPartWork(function() return false end)
    local factor=1
    local closed=false
    local function eligible(object)
        if not object:IsA("ParticleEmitter") or registry[object]~=nil or object:GetAttribute("TimkaVizualOwned")
            or not object:IsDescendantOf(world) then return false end
        local ancestor=object.Parent
        while ancestor and ancestor~=world do
            if ancestor:IsA("Model") and ancestor:FindFirstChildOfClass("Humanoid") then return false end
            ancestor=ancestor.Parent
        end
        return true
    end
    local function release(object)
        local state=leases[object]
        if not state then return end
        if object.Rate==state.last then object.Rate=state.base end
        leases[object]=nil
    end
    local function apply(object)
        if factor==1 or not eligible(object) then release(object);return end
        local state=leases[object]
        if not state or object.Rate~=state.last then state={base=object.Rate};leases[object]=state end
        local rate=state.base*factor
        if object.Rate~=rate then object.Rate=rate end
        state.last=object.Rate
    end
    local function append(object)
        if tracked[object] or not object:IsA("ParticleEmitter") or object:GetAttribute("TimkaVizualOwned") then return end
        local record={part=object}
        tracked[object]=record
        work.add(record,factor~=1)
    end
    local initialized=false
    local function refresh()
        if closed then return end
        local mode=c.mode()
        local nextFactor=mode=="max" and .12 or (mode=="balance" and .55 or 1)
        if factor==nextFactor then return end
        factor=nextFactor
        if factor==1 then
            work.unschedule()
            -- Возвращаем принадлежащие менеджеру значения при выключении режима.
            for object in pairs(leases) do release(object) end
        elseif not initialized then
            initialized=true
            -- Один обход при первом включении. Записи в движок ограничены по кадрам.
            for _,object in ipairs(world:GetDescendants()) do append(object) end
        else
            work.sweep()
        end
    end
    c.connect(world.DescendantAdded,function(object)
        if initialized then append(object) end
    end)
    c.connect(world.DescendantRemoving,function(object)
        local record=tracked[object]
        if record then work.remove(record); tracked[object]=nil end
        release(object)
    end)
    c.connect(c.heartbeat,function()
        if closed or factor==1 then return end
        work.discover(64)
        for _=1,32 do
            local record=work.pop()
            if not record then break end
            apply(record.part)
        end
    end)
    c.cleanup(function()
        closed=true
        for object in pairs(leases) do release(object) end
        for object,record in pairs(tracked) do work.remove(record); tracked[object]=nil end
        work.unschedule()
    end)
    c.extras.refreshMapParticles=refresh
    refresh()
end

]===========]},
    {name="profileControls", source=[===========[
function Bundle.profileControls(c)
    local controls={}
    local fields={
        ["Кинематографический режим"]={"visuals","cinematic"},["Ночное зрение"]={"visuals","nightVision"},
        ["Магическая атмосфера"]={"visuals","magic"},["Круг при прыжке"]={"visuals","jumpCircle"},
        ["Атмосферная дымка"]={"visuals","ambientEnabled"},["Плавная смена дня и ночи"]={"visuals","skyCycle"},
        ["Полупрозрачный персонаж"]={"visuals","skinEnabled"},["Включить аксессуары"]={"visuals","skinAll"},
        ["Включить Aura Ball"]={"visuals","auraBallEnabled"},["Круги под ногами"]={"visuals","auraRingEnabled"},
        ["Вращающиеся световые ленты"]={"visuals","auraArcsEnabled"},["Звёзды и частицы"]={"visuals","auraParticlesEnabled"},
        ["Контраст"]={"visuals","contrast"},["Насыщенность"]={"visuals","saturation"},
        ["Интенсивность"]={"visuals","weatherPower"},["Плотность"]={"visuals","particleDensity"},
        ["Длина"]={"visuals","trailLength"},["Размер кольца"]={"visuals","jumpRadius"},
        ["Время свечения"]={"visuals","jumpLife"},["Сила улучшений"]={"visuals","hdStrength"},
        ["Сила атмосферы"]={"visuals","ambientStrength"},["Цикл (мин)"]={"visuals","skyCycleMinutes"},
        ["Прозрачность"]={"visuals","skinOpacity"},["Размер"]={"visuals","auraBallSize"},
        ["Свечение"]={"visuals","auraBallGlow"},["Вращение"]={"visuals","auraSpin"},
        ["Сила глянца"]={"shaders","wetValue"},
        ["Прозрачность фона"]={"root","menuTransparency"},["Включить мини-меню игрока"]={"root","popupEnabled"},
        ["Выбор игрока через стены"]={"root","popupBehindWalls"},["Открывать по центру экрана"]={"root","popupCenter"},
        ["Удержание (сек)"]={"root","popupHold"},["Радиус выбора (px)"]={"root","popupRadius"},
        ["Показывать FPS в шапке меню"]={"root","fpsOverlay"},
    }
    c.extras.bindProfileControl=function(caption,parent,render)
        local field=fields[caption]
        if caption=="Яркость" then
            local card=parent.Parent
            local title=card and card:FindFirstChildOfClass("TextLabel")
            field={"visuals",title and title.Text:find("СЛЕДЫ",1,true) and "trailBrightness" or "brightness"}
        end
        if not field then return end
        controls[#controls+1]=function()
            local values=field[1]=="root" and c.settings or c.settings[field[1]]
            render(values[field[2]])
        end
    end
    c.extras.refreshProfileControls=function()
        for _,render in ipairs(controls) do render() end
    end
    c.cleanup(function()
        table.clear(controls)
        c.extras.bindProfileControl=nil
        c.extras.refreshProfileControls=nil
    end)
end

]===========]},
    {name="controller", source=[===========[
function Bundle.controller(c)

    local settings,visuals,extrasAPI=c.settings,c.settings.visuals,c.extras
    local connect,new,registerCleanup=c.connect,c.new,c.cleanup
    local player,playerGui,gui=c.player,c.playerGui,c.gui
    local RunService,Workspace,Lighting=game:GetService("RunService"),game:GetService("Workspace"),game:GetService("Lighting")
    local TweenService=game:GetService("TweenService")
    local HttpService=game:GetService("HttpService")
    local UIS=game:GetService("UserInputService")
    local CollectionService=game:GetService("CollectionService")
    local profileSchema,looks,dynamics=c.schema,c.looks,c.dynamics
    local rgb=Color3.fromRGB
    local white=rgb(255,255,255)
    local PRESETS,presetOrder=looks.presets,profileSchema.presetIds
    local grade,fog,bloom,rays,lens,sky,mix=looks.grade,looks.fog,looks.bloom,looks.rays,looks.lens,looks.sky,looks.mix
    local qualityNames={"Potato","Low","Medium","High","Ultra"}
    local active=true
    registerCleanup(function()active=false end)
    local function scope()
        local connections, cleanup = {},{}
        local alive = true
        local owner = {}
        function owner:track(connection)
            if alive then connections[#connections+1]=connection else connection:Disconnect() end
            return connection
        end
        function owner:connect(signal,callback)
            return self:track(signal:Connect(callback))
        end
        function owner:defer(callback)
            if alive then cleanup[#cleanup+1]=callback else callback() end
        end
        function owner:close()
            if not alive then return end
            alive=false
            for _, connection in ipairs(connections) do connection:Disconnect() end
            for i=#cleanup,1,-1 do
                local ok,message=pcall(cleanup[i])
                if not ok then warn("TIMKA: очистка • "..tostring(message)) end
            end
            table.clear(connections)
            table.clear(cleanup)
        end
        return owner
    end

    local scopes={}
    local function onCharacter(ready,removing)
        local function reset(character)
            if scopes[ready] then scopes[ready]:close() end
            scopes[ready]=scope()
            ready(character,nil,nil,scopes[ready])
        end
        connect(player.CharacterAdded,reset)
        connect(player.CharacterRemoving,function(character) if removing then removing(character) end end)
        if player.Character then reset(player.Character) end
    end
    registerCleanup(function()for _,bucket in pairs(scopes) do bucket:close() end end)
        -- Один контроллер владеет всеми изменениями Lighting, неба и постобработки.
        do
            local controller = {flash=0,tier=5,bypass=false,premiumPaused=false}
            extrasAPI.graphics = controller
            local D = settings.shaders
            local current, owned, tracked = {}, {}, {}
            local running, queued, closed, initialized = nil, false, false, false
            local zeros={vignette=0,edge=rgb(15,18,24),tape=0,wet=0,focus=0,motion=0,
                exposure=0,haze=0,aurora=0,auroraDay=0,moon=0}
            local shown=table.clone(zeros)
            local stable
            local optics=dynamics.new(Workspace,Lighting)
            local shafts=Bundle.sunShafts()
            local clockWriting=false
            local cycleTime, cycleElapsed = nil, 0
            local unflashed, flashOnly, particleTier
            local cameraScope=scope()
            local catalog
            local terrain=Workspace.Terrain
            local faces = {SkyboxBk="162001887",SkyboxDn="161998893",SkyboxFt="162001897",
                SkyboxLf="162001904",SkyboxRt="162001919",SkyboxUp="162001926"}
            local neutral = {
                ColorCorrectionEffect=grade(0,0,0,white),
                BloomEffect=bloom(0,24,1.3),
                SunRaysEffect=rays(0,.70),
                DepthOfFieldEffect=lens(0,0,55,34),
                Atmosphere={Density=0,Offset=0,Haze=0,Glare=0,Color=white,Decay=rgb(110,130,165)},
                Sky={StarCount=0,SunAngularSize=11,MoonAngularSize=9,CelestialBodiesShown=true},
                Clouds={Cover=0,Density=.35,Color=white},
            }
            local visualKeys = {ColorCorrectionEffect=true,BloomEffect=true,SunRaysEffect=true,DepthOfFieldEffect=true}
            local function baseValue(object, key)
                local entry = tracked[object] and tracked[object][key]
                if entry and object[key] == entry.last then return entry.base end
                return object[key]
            end
            local function write(object,key,value)
                local fields = tracked[object]
                if not fields then fields = {}; tracked[object] = fields end
                local before = object[key]
                local entry = fields[key]
                if not entry or before ~= entry.last then
                    entry = {base=before}
                    fields[key] = entry
                end
                if before~=value then
                    if key=="ClockTime" and object==Lighting then clockWriting=true end
                    object[key]=value
                    clockWriting=false
                end
                entry.last = object[key]
            end
            local function restore(object, keep)
                local fields = tracked[object]
                if not fields then return end
                for key, entry in pairs(fields) do
                    if not keep or keep[key] == nil then
                        if object[key] == entry.last then object[key] = entry.base end
                        fields[key] = nil
                    end
                end
                if not next(fields) then tracked[object] = nil end
            end
            local function forget(class)
                local object = current[class]
                if not object then return end
                current[class] = nil
                if owned[class] == object then
                    tracked[object] = nil
                    object:Destroy()
                    owned[class] = nil
                else
                    restore(object)
                end
            end
            local function findNode(class)
                if not catalog then
                    catalog={}
                    local function index(parent,camera)
                        if not parent then return end
                        for _,item in ipairs(parent:GetChildren()) do
                            local id=item.ClassName
                            if neutral[id] and item~=owned[id] and (not camera or visualKeys[id]) then
                                if not catalog[id] then catalog[id]={} end
                                table.insert(catalog[id],item)
                            end
                        end
                    end
                    index(Lighting,false)
                    if terrain then
                        for _, item in ipairs(terrain:GetChildren()) do
                            if item:IsA("Clouds") and item~=owned.Clouds then
                                if not catalog.Clouds then catalog.Clouds={} end
                                table.insert(catalog.Clouds,item)
                            end
                        end
                    end
                    index(Workspace.CurrentCamera,true)
                end
                local fallback
                for _,item in ipairs(catalog[class] or {}) do
                    if item.Parent then
                        if not visualKeys[class] or baseValue(item,"Enabled") then return item end
                        fallback=fallback or item
                    end
                end
                return fallback
            end
            local function node(class, required)
                local existing = findNode(class)
                local object = current[class]
                if object and (not object.Parent or (existing and existing ~= object)
                    or (not existing and object ~= owned[class])) then
                    forget(class)
                    object = nil
                end
                if object or not required then return object end
                if not existing then
                    existing = Instance.new(class)
                    owned[class] = existing
                    existing.Name = "TimkaGraphics" .. class
                    if class ~= "Sky" then
                        for key, value in pairs(neutral[class]) do existing[key] = value end
                    end
                    if visualKeys[class] then existing.Enabled = false end
                    current[class] = existing
                    existing.Parent = class == "Clouds" and terrain or Lighting
                else
                    current[class] = existing
                end
                return existing
            end
            local function underlying(class, object, key)
                if visualKeys[class] and not baseValue(object,"Enabled") and key ~= "Enabled" then
                    return neutral[class][key]
                end
                return baseValue(object,key)
            end
            local function blendGroup(destination, source, weight, object)
                for key, value in pairs(source) do
                    local base = destination[key]
                    if base == nil then base = baseValue(object,key) end
                    destination[key] = mix(base,value,weight)
                end
            end
            local function blendClock(a,b,t)
                return looks.clockMix(a,b,t)
            end
            local function qualityCap()
                if visuals.fps == "max" then return 1 end
                if visuals.fps == "balance" then return 3 end
                return 5
            end
            controller.qualityCap=qualityCap
            function controller.quality()
                return math.min(D.quality,controller.tier,qualityCap())
            end
            local function present()
                if extrasAPI.shaderPresentation then extrasAPI.shaderPresentation(shown) end
            end
            local function buildPlan()
                local plan, used = {}, {}
                if controller.bypass or controller.premiumPaused then
                    cycleTime=nil
                    return {[Lighting]={}},table.clone(zeros)
                end
                local maximum=visuals.fps=="max"
                local quality=controller.quality()
                local hd=not maximum and visuals.hd~="original" and visuals.hdStrength or 0
                local skyPreset=extrasAPI.skyPresets and extrasAPI.skyPresets[visuals.sky]
                local oldClock=baseValue(Lighting,"ClockTime")
                local fallbackClock=skyPreset and skyPreset.time or
                    ({warm=17.5,day=13,fullbright=14})[visuals.light] or oldClock
                local p=looks.resolve(D,fallbackClock)
                local strength=p and p.power or 0
                local lightPlan, skyPlan, fogPlan = {}, {}, {}
                plan[Lighting] = lightPlan
                local mode = visuals.light
                if mode ~= "default" then
                    lightPlan.Brightness = visuals.brightness
                    if mode == "fullbright" or mode == "cave" then
                        lightPlan.Ambient, lightPlan.OutdoorAmbient = rgb(215,215,225),rgb(215,215,225)
                        lightPlan.GlobalShadows = false
                        if mode == "fullbright" then lightPlan.ClockTime = 14 end
                    elseif mode == "warm" then
                        lightPlan.ClockTime = 17.5
                        lightPlan.Ambient,lightPlan.OutdoorAmbient = rgb(185,145,115),rgb(255,205,165)
                    elseif mode == "day" then
                        lightPlan.ClockTime = 13
                        lightPlan.Ambient,lightPlan.OutdoorAmbient = rgb(145,155,175),rgb(210,220,240)
                    end
                end
                if p then
                    blendGroup(lightPlan,p.light,strength,Lighting)
                    if lightPlan.GlobalShadows == nil and strength >= .5 then lightPlan.GlobalShadows = true end
                    lightPlan.ShadowSoftness = mix(baseValue(Lighting,"ShadowSoftness"),
                        p.shadows,strength)
                end
                if visuals.nightVision then
                    lightPlan.Ambient,lightPlan.OutdoorAmbient = rgb(200,220,200),rgb(200,220,200)
                    lightPlan.GlobalShadows,lightPlan.ExposureCompensation = false,1.1
                end
                if maximum then lightPlan.GlobalShadows = false end
                if skyPreset then lightPlan.ClockTime = skyPreset.time end
                if p and p.useClock then
                    lightPlan.ClockTime = p.clock
                end
                if visuals.skyCycle then
                    cycleTime = cycleTime or Lighting.ClockTime
                    lightPlan.ClockTime = cycleTime
                else
                    cycleTime = nil
                end

                if skyPreset then
                    skyPlan = sky(skyPreset.stars,skyPreset.sun,skyPreset.moon)
                    if visuals.sky=="warmbox" then
                        for prop,id in pairs(faces) do skyPlan[prop]="rbxassetid://"..id end
                    end
                elseif p then
                    skyPlan = table.clone(p.sky)
                    skyPlan.StarCount=math.round(skyPlan.StarCount*({.30,.50,.76,.93,1})[quality])
                end
                if next(skyPlan) then
                    local object = node("Sky",true)
                    if not skyPreset then
                        for _, key in ipairs({"StarCount","SunAngularSize","MoonAngularSize"}) do
                            skyPlan[key] = mix(baseValue(object,key),skyPlan[key],strength)
                        end
                    end
                    if p and not skyPreset and (p.moon or 0)*strength>.12 and quality>=2 then
                        skyPlan.MoonAngularSize=math.max(0,skyPlan.MoonAngularSize*(1-math.min(1,(p.moon or 0)*strength*1.52)))
                    end
                    plan[object], used.Sky = skyPlan,true
                end

                local storm = visuals.weather == "storm"
                local mist = visuals.weather == "fog"
                local snow = visuals.weather == "snow"
                local air = visuals.weatherPower
                local weatherClouds, weatherFill = looks.production.weather(visuals.weather,air)
                if terrain and not maximum and (weatherClouds or p) then
                    local object = node("Clouds",true)
                    local cloudPlan = {}
                    if p then blendGroup(cloudPlan,p.clouds,strength,object) end
                    if weatherClouds then blendGroup(cloudPlan,weatherClouds,.66+air*.34,object) end
                    plan[object], used.Clouds = cloudPlan,true
                end
                if weatherClouds and not visuals.nightVision and not maximum then
                    local brightness = lightPlan.Brightness or baseValue(Lighting,"Brightness")
                    lightPlan.Brightness = brightness * (1-weatherFill*.39)
                    local diffuse = lightPlan.EnvironmentDiffuseScale or baseValue(Lighting,"EnvironmentDiffuseScale")
                    lightPlan.EnvironmentDiffuseScale = mix(diffuse,snow and .76 or .61,weatherFill)
                    local outdoor = lightPlan.OutdoorAmbient or baseValue(Lighting,"OutdoorAmbient")
                    local airColor = snow and rgb(168,183,208) or rgb(105,126,150)
                    lightPlan.OutdoorAmbient = outdoor:Lerp(airColor,weatherFill*.48)
                end
                local shaderHaze = p and p.hazeWeight > 0
                if shaderHaze or weatherClouds or visuals.ambientEnabled then
                    local object = node("Atmosphere",true)
                    if visuals.ambientEnabled then
                        local a = visuals.ambientStrength
                        fogPlan = fog(.12+.22*a,.08,.3+2*a,.08+.16*a,rgb(189,204,245),rgb(105,130,180))
                    end
                    if shaderHaze then
                        blendGroup(fogPlan,p.atm,strength*p.hazeWeight,object)
                    end
                    if weatherClouds then
                        local density = mist and .32+.17*air or (snow and .22+.08*air or .21+.12*air)
                        local haze = mist and 1.5+1.5*air or .80+air
                        fogPlan.Density = math.max(fogPlan.Density or baseValue(object,"Density"),density)
                        fogPlan.Haze = math.max(fogPlan.Haze or baseValue(object,"Haze"),haze)
                        fogPlan.Glare = math.min(fogPlan.Glare or baseValue(object,"Glare"),storm and .04 or .09)
                        local airTint = storm and rgb(123,143,169) or rgb(180,198,219)
                        fogPlan.Color = (fogPlan.Color or baseValue(object,"Color")):Lerp(airTint,mist and .48 or .51)
                        if fogPlan.Offset == nil and baseValue(object,"Density") == 0 then fogPlan.Offset = .05 end
                    end
                    plan[object], used.Atmosphere = fogPlan,true
                end

                local blendColor = skyPreset or hd > 0 or p or visuals.cinematic
                    or visuals.nightVision or visuals.fps == "beauty" or visuals.contrast ~= 0 or visuals.saturation ~= 0
                flashOnly = not blendColor and controller.flash > 0 and not maximum
                if blendColor or flashOnly then
                    local object = node("ColorCorrectionEffect",true)
                    local g = table.clone(neutral.ColorCorrectionEffect)
                    local function toward(look,t)
                        for key,value in pairs(look) do g[key] = mix(g[key],value,t) end
                    end
                    if skyPreset then toward(grade(skyPreset.brightness,skyPreset.contrast,skyPreset.saturation,skyPreset.tint),1) end
                    if hd > 0 then
                        local film = visuals.hd == "film"
                        toward(grade(film and -.025 or .008,visuals.hd == "ultra" and .16 or .10,film and .045 or .15,
                            film and rgb(255,239,222) or rgb(245,250,255)),hd)
                    end
                    if visuals.cinematic and not p then toward(grade(-.01,.12,.07,rgb(255,238,225)),.60) end
                    if visuals.fps == "beauty" then g.Contrast,g.Saturation = math.max(g.Contrast,.04),math.max(g.Saturation,.09) end
                    if p then toward(p.cc,strength) end
                    if visuals.nightVision then g.Brightness,g.TintColor = .08,rgb(175,255,190) end
                    local baseTint = underlying("ColorCorrectionEffect",object,"TintColor")
                    local tint = g.TintColor
                    g.TintColor = Color3.new(tint.R*baseTint.R,tint.G*baseTint.G,tint.B*baseTint.B)
                    g.Brightness = math.clamp(g.Brightness+underlying("ColorCorrectionEffect",object,"Brightness"),-1,1)
                    g.Contrast = math.clamp(g.Contrast+underlying("ColorCorrectionEffect",object,"Contrast")+visuals.contrast,-1,1)
                    g.Saturation = math.clamp(g.Saturation+underlying("ColorCorrectionEffect",object,"Saturation")+visuals.saturation,-1,1)
                    if p and p.mono>0 then g.Saturation=mix(g.Saturation,-1,math.min(1,p.mono*strength*1.14)) end
                    g.Enabled = true
                    plan[object], used.ColorCorrectionEffect = g,true
                end
                local function post(class,data,weight,reference)
                    if weight <= 0 then return end
                    local object = node(class,true)
                    local result = {}
                    local activeBefore = baseValue(object,"Enabled")
                    for key,value in pairs(data) do
                        local base = underlying(class,object,key)
                        if activeBefore and reference[key] then
                            result[key] = math.max(base,value*weight)
                        elseif activeBefore then
                            result[key] = mix(base,value,weight)
                        elseif reference[key] then
                            result[key] = value*weight
                        else
                            result[key] = value
                        end
                    end
                    result.Enabled = true
                    plan[object],used[class] = result,true
                end
                if not maximum then
                    local bloomBase = math.max(visuals.cinematic and .28 or 0,visuals.fps == "beauty" and .18 or 0,
                        hd*(visuals.hd == "ultra" and .36 or .22))
                    local bloomStrength = p and p.bloom.Intensity or 0
                    local power = mix(bloomBase,bloomStrength,p and strength or 0)
                    local limit = ({0,.42,.68,.90,1})[quality]
                    if power > .001 and limit>0 then
                        post("BloomEffect",bloom(power*limit,
                            math.min(p and mix(24,p.bloom.Size,strength) or 24,({10,16,24,36,55})[quality]),
                            p and mix(1.25,p.bloom.Threshold,strength) or 1.25),1,{Intensity=true})
                    end
                    local dayRays = hd > 0 and (visuals.hd == "ultra" or visuals.hd == "film") and hd*.08 or 0
                    local rayPower = mix(dayRays,p and p.rays.Intensity or 0,p and strength or 0)
                        * (1-weatherFill*.91)
                    if quality >= 3 and rayPower > .001 then
                        post("SunRaysEffect",rays(rayPower*({0,0,.54,.85,1})[quality],
                            p and mix(.70,p.rays.Spread,strength) or .70),1,{Intensity=true})
                    end
                    if p and quality>=4 and math.max(p.dof.NearIntensity,p.dof.FarIntensity)>.001 then
                        post("DepthOfFieldEffect",p.dof,strength*(quality==4 and .70 or 1),{NearIntensity=true,FarIntensity=true})
                    end
                end
                if p and p.water and p.water>.02 and quality>=3 then
                    local terrain=Workspace.Terrain
                    if terrain then
                        local power=p.water*strength
                        plan[terrain]={
                            WaterColor=mix(baseValue(terrain,"WaterColor"),p.waterLook.color,power),
                            WaterReflectance=mix(baseValue(terrain,"WaterReflectance"),p.waterLook.reflect,power),
                            WaterTransparency=mix(baseValue(terrain,"WaterTransparency"),p.waterLook.clarity,power),
                            WaterWaveSize=mix(baseValue(terrain,"WaterWaveSize"),p.waterLook.wave,power),
                            WaterWaveSpeed=mix(baseValue(terrain,"WaterWaveSpeed"),p.waterLook.speed,power),
                        }
                    end
                end
                for class in pairs(neutral) do if not used[class] then node(class,false) end end
                local appearance={
                    vignette=p and math.min(p.vignette*strength,.78) or 0,
                    edge=p and p.edge or shown.edge,
                    tape=p and strength*(p.tape or 0)*(quality<=2 and .52 or 1) or 0,
                    wet=p and D.wet and quality>=4 and (p.wet or 0)*D.wetValue*strength or 0,
                    focus=p and quality>=4 and strength*(p.focus or 0) or 0,
                    motion=p and p.motion*strength*(({.27,.55,.73,.92,1})[quality]) or (visuals.skyCycle and .37 or 0),
                    exposure=p and D.adaptiveExposure and quality>=2 and strength or 0,
                    haze=p and p.hazeWeight or (next(fogPlan) and .65 or 0),
                    aurora=p and quality>=2 and not skyPreset and (p.aurora or 0)*strength or 0,
                    auroraDay=p and (p.aurora or 0)<.5 and .45 or 0,
                    moon=p and quality>=2 and not skyPreset and (p.moon or 0)*strength or 0,
                }
                if appearance.motion>0 and lightPlan.Brightness==nil then
                    lightPlan.Brightness=baseValue(Lighting,"Brightness")
                    lightPlan.Ambient=baseValue(Lighting,"Ambient")
                    lightPlan.OutdoorAmbient=baseValue(Lighting,"OutdoorAmbient")
                    lightPlan.ColorShift_Top=baseValue(Lighting,"ColorShift_Top")
                    lightPlan.ExposureCompensation=baseValue(Lighting,"ExposureCompensation")
                end
                return plan,appearance
            end

            local function finish(job)
                for object in pairs(tracked) do restore(object,job.plan[object]) end
                for class in pairs(current) do
                    if not job.plan[current[class]] then forget(class) end
                end
                shown = job.appearance
                stable=job
                running=nil
                if controller.bypass or not current.SunRaysEffect then shafts:clear() end
                if controller.bypass or (shown.motion==0 and shown.exposure==0 and shown.focus==0
                    and shown.aurora==0 and shown.moon==0) then
                    optics:reset()
                elseif shown.aurora<=.008 and shown.moon<=.008 then
                    optics:sky(nil,0,0,0,0)
                end
                present()
            end
            local function advance(job,t)
                for _, row in ipairs(job.rows) do
                    local object,key,a,b,class = row[1],row[2],row[3],row[4],row[5]
                    if class then b=optics:pose(class,key,b,job.appearance,visuals.weather,visuals.weatherPower) end
                    if object == Lighting or object.Parent then
                        local value
                        if key == "ClockTime" then
                            value = cycleTime or blendClock(a,b,t)
                        elseif type(a) == "string" then
                            value = t >= .5 and b or a
                        elseif type(a) == "boolean" then
                            if key == "Enabled" then value = (t < 1 and (a or b)) or b
                            elseif t >= .55 then value = b else value = a end
                        else
                            value = mix(a,b,t)
                            if key == "StarCount" then value = math.round(value) end
                        end
                        if key == "Brightness" and object == current.ColorCorrectionEffect then
                            unflashed = value
                            local flash = visuals.fps ~= "max" and controller.flash or 0
                            value = math.clamp(value+flash,-1,1)
                        end
                        write(object,key,value)
                    end
                end
                for key, value in pairs(job.appearance) do shown[key] = mix(job.previous[key],value,t) end
                present()
            end
            function controller.update(immediate,quick,ownershipChange)
                if not active or closed or (controller.premiumPaused and not ownershipChange) then return end
                local plan,appearance = buildPlan()
                local option=D.enabled and (D.profiles[D.preset] or (D.custom[D.preset] or {}).option)
                local particleQuality=not controller.bypass and not controller.premiumPaused and option and (option.power>0 or option.mixAmount>0) and controller.quality() or 0
                if particleTier ~= particleQuality then
                    particleTier = particleQuality
                    extrasAPI.refreshParticles()
                    if extrasAPI.refreshAuraQuality then extrasAPI.refreshAuraQuality() end
                if extrasAPI.tintOrb then extrasAPI.tintOrb() end
                end
                local job={plan=plan,appearance=appearance,previous=table.clone(shown),rows={},motionRows={},elapsed=0,duration=quick and .17 or .66}
                local classes = {}
                for class,object in pairs(current) do classes[object] = class end
                local combined = {}
                for object in pairs(plan) do combined[object] = true end
                for object in pairs(tracked) do combined[object] = true end
                for object in pairs(combined) do
                    local desired = plan[object] or {}
                    local class = classes[object]
                    local keys = {}
                    for key in pairs(desired) do keys[key] = true end
                    for key in pairs(tracked[object] or {}) do keys[key] = true end
                    for key in pairs(keys) do
                        local start = object[key]
                        if key == "Brightness" and class == "ColorCorrectionEffect" and unflashed ~= nil then
                            local entry = tracked[object] and tracked[object].Brightness
                            if entry and entry.last == start then start = unflashed end
                        end
                        local target = desired[key]
                        if target == nil then
                            if class and neutral[class][key] ~= nil then
                                target = underlying(class,object,key)
                            else
                                target = baseValue(object,key)
                            end
                        elseif class and visualKeys[class] and key ~= "Enabled" and not object.Enabled then
                            start = neutral[class][key]
                        end
                        local motionClass
                        if desired[key]~=nil and not controller.bypass then
                            if object==Lighting and (key=="Ambient" or key=="OutdoorAmbient" or key=="Brightness"
                                or key=="ColorShift_Top" or (key=="ExposureCompensation" and not visuals.nightVision)) then
                                if appearance.motion>0 or appearance.exposure>0 then motionClass="Lighting" end
                            elseif class=="Atmosphere" and appearance.motion>0 and desired[key]~=nil then
                                motionClass=class
                            elseif class=="SunRaysEffect" and key=="Intensity" and (appearance.motion>0 or visuals.skyCycle) then
                                motionClass=class
                            end
                        end
                        job.rows[#job.rows+1]={object,key,start,target,motionClass}
                        if motionClass then job.motionRows[#job.motionRows+1]={object,motionClass,key,target} end
                    end
                end
                if immediate or not initialized then
                    if appearance.motion>0 or appearance.exposure>0 then
                        optics:sample(.05,Workspace.CurrentCamera,controller.quality(),appearance.exposure>0,false,
                            visuals.weather)
                    end
                    advance(job,1)
                    finish(job)
                else
                    running = job
                end
                initialized = true
                if extrasAPI.hdStatus then
                    extrasAPI.hdStatus.Text = "Графика • " .. (extrasAPI.hdNames[visuals.hd] or visuals.hd)
                        .. (visuals.fps == "max" and " • ограничено FPS" or "")
                end
            end
            -- Synchronous lease transfer: stop the old transition and restore its underlying map state.
            function controller.setPremiumOwnership(enabled)
                if closed or controller.premiumPaused == enabled then return false end
                controller.premiumPaused = enabled
                shafts:clear()
                controller.flash = 0
                catalog = nil
                controller.update(true, false, true)
                return true
            end
            function controller.setFlash(value)
                controller.flash = (controller.bypass or controller.premiumPaused) and 0 or value
                if controller.bypass or controller.premiumPaused then return end
                local cc = current.ColorCorrectionEffect
                if flashOnly and value == 0 then
                    controller.update(true)
                elseif cc and cc.Enabled and unflashed ~= nil then
                    write(cc,"Brightness",math.clamp(unflashed+value,-1,1))
                elseif not running or not cc then
                    controller.update(true)
                end
            end
            local function queueUpdate(object)
                if closed then return end
                if object and (not neutral[object.ClassName] or object == owned[object.ClassName]) then return end
                catalog=nil
                if queued then return end
                queued = true
                task.defer(function()
                    queued = false
                    if active and not closed then controller.update() end
                end)
            end
            local function watchCamera()
                cameraScope:close()
                cameraScope=scope()
                local camera=Workspace.CurrentCamera
                if camera then
                    cameraScope:connect(camera.ChildAdded,queueUpdate)
                    cameraScope:connect(camera.ChildRemoved,queueUpdate)
                end
                queueUpdate()
            end
            connect(Lighting.ChildAdded,queueUpdate)
            connect(Lighting.ChildRemoved,queueUpdate)
            if terrain then
                connect(terrain.ChildAdded,queueUpdate)
                connect(terrain.ChildRemoved,queueUpdate)
            end
            connect(Workspace:GetPropertyChangedSignal("CurrentCamera"),watchCamera)
            watchCamera()
            local dynamicElapsed=0
            local defaultClockSignal=Lighting:GetPropertyChangedSignal("ClockTime")
            connect(defaultClockSignal,function()
                if cycleTime or not stable or not stable.plan[Lighting].ClockTime then return end
                -- A daylight script may write the clock. Keeping the last authored value avoids restoring a stale time.
                local fields=tracked[Lighting]
                local entry=fields and fields.ClockTime
                if entry and Lighting.ClockTime~=entry.last and not clockWriting then
                    entry.base=Lighting.ClockTime
                end
            end)
            onCharacter(function(character) optics:character(character) end,function() optics:character(nil) end)
            connect(RunService.Heartbeat,function(dt)
                if closed or not active or controller.premiumPaused then return end
                local ray = current.SunRaysEffect
                local quality = controller.quality()
                local shaftPower = not controller.bypass and ray and ray.Enabled and ray.Intensity or 0
                local tint = current.Atmosphere and current.Atmosphere.Color or white
                shafts:step(dt,Workspace.CurrentCamera,quality == 5 and 5 or (quality == 4 and 2 or 0),shaftPower,tint)
                local job=running
                local holder=job or stable
                if not holder then return end
                local params=holder.appearance
                local playing=not controller.bypass and params.motion>.001
                local animate=playing or params.aurora>.008 or params.moon>.008 or params.focus>0 or params.exposure>0
                local cycling=not controller.bypass and visuals.skyCycle
                if not job and not animate and not cycling then
                    dynamicElapsed,cycleElapsed=0,0
                    return
                end
                if cycling then
                    cycleElapsed=cycleElapsed+dt
                    if cycleElapsed>=.075 then
                        cycleTime=((cycleTime or Lighting.ClockTime)+cycleElapsed*24/(60*visuals.skyCycleMinutes))%24
                        cycleElapsed=0
                        write(Lighting,"ClockTime",cycleTime)
                    end
                else
                    cycleElapsed=0
                end
                dynamicElapsed=dynamicElapsed+dt
                local camera=Workspace.CurrentCamera
                local quality=controller.quality()
                local weather=visuals.weather
                local step=(quality>=4 and .064 or .12)
                if dynamicElapsed>=step and (animate or job) then
                    local elapsed=dynamicElapsed
                    dynamicElapsed=0
                    local sceneTime=holder.plan[Lighting].ClockTime
                    if not job and not cycleTime and sceneTime and not controller.bypass and Lighting.ClockTime~=sceneTime then
                        write(Lighting,"ClockTime",sceneTime)
                    end
                    optics:sample(elapsed,camera,quality,holder.appearance.exposure>0,shown.focus>0,weather)
                    local solar=optics.solarTime
                    local aurora=shown.aurora*math.max(shown.auroraDay or 0,1-solar.day)
                    local cloud=weather=="storm" and .35 or (weather=="fog" and .55 or 1)
                    optics:sky(camera,aurora*cloud,shown.moon*(1-solar.day)*cloud,quality,elapsed)
                    if not job then
                        for _,row in ipairs(holder.motionRows) do
                            local object,class,key,value=row[1],row[2],row[3],row[4]
                            if object==Lighting or object.Parent then
                                local prior=object[key]
                                local target=optics:pose(class,key,value,shown,weather,visuals.weatherPower)
                                if type(target)=="number" and math.abs(target-prior)<.002 then target=prior end
                                write(object,key,target)
                            end
                        end
                        local focusObject=current.DepthOfFieldEffect
                        if shown.focus>0 and focusObject and focusObject.Enabled and camera then
                            local plan=holder.plan[focusObject]
                            local focus=optics.focusGoal or plan.FocusDistance
                            local currentFocus=focusObject.FocusDistance
                            if math.abs(focus-currentFocus)>.07 then
                                write(focusObject,"FocusDistance",mix(currentFocus,focus,
                                    1-math.exp(-math.min(elapsed,.25)*(2.2+shown.focus))))
                            end
                        end
                    end
                end
                if job then
                    job.elapsed=job.elapsed+dt
                    local t=math.clamp(job.elapsed/(job.duration or .66),0,1)
                    advance(job,t*t*(3-2*t))
                    if t>=1 then finish(job) end
                end
            end)
            function controller.reset()
                if closed then return end
                closed,running,stable=true,nil,nil
                optics:destroy()
                shafts:clear()
                cameraScope:close()
                for class in pairs(current) do forget(class) end
                for object in pairs(tracked) do restore(object) end
            end
            registerCleanup(controller.reset)
        end

end

]===========]},
    {name="editor", source=[===========[
function Bundle.editor(c)

    local settings,visuals,extrasAPI=c.settings,c.settings.visuals,c.extras
    local connect,new,registerCleanup=c.connect,c.new,c.cleanup
    local player,playerGui,gui=c.player,c.playerGui,c.gui
    local RunService,Workspace,Lighting=game:GetService("RunService"),game:GetService("Workspace"),game:GetService("Lighting")
    local TweenService=game:GetService("TweenService")
    local HttpService=game:GetService("HttpService")
    local UIS=game:GetService("UserInputService")
    local CollectionService=game:GetService("CollectionService")
    local profileSchema,looks,dynamics=c.schema,c.looks,c.dynamics
    local rgb=Color3.fromRGB
    local white=rgb(255,255,255)
    local PRESETS,presetOrder=looks.presets,profileSchema.presetIds
    local grade,fog,bloom,rays,lens,sky,mix=looks.grade,looks.fog,looks.bloom,looks.rays,looks.lens,looks.sky,looks.mix
    local qualityNames={"Potato","Low","Medium","High","Ultra"}
    local active=true
    registerCleanup(function()active=false end)

    local cyan,violet=c.cyan,c.violet
    local C=c.C
    local menu=c.menu
    local saveSettings=c.save
    local status=c.status
    local function setPage(name)
        if extrasAPI.showMenu then extrasAPI.showMenu("visuals") end
        local wanted=name=="editor" and "◎  ПРЕДПРОСМОТР" or "✦  КОЛЛЕКЦИЯ ШЕЙДЕРОВ"
        local page=c.page
        task.defer(function()
            if not active or not page.Parent then return end
            for _,card in ipairs(page:GetChildren()) do
                if card:IsA("Frame") then
                    local title=card:FindFirstChildOfClass("TextLabel")
                    if title and title.Text==wanted then
                        local y=card.AbsolutePosition.Y-page.AbsolutePosition.Y+page.CanvasPosition.Y-4
                        page.CanvasPosition=Vector2.new(0,math.max(0,y))
                        break
                    end
                end
            end
        end)
    end
    local savedNotice=extrasAPI.saveMessage or "Настройки действуют в сеансе"
    local function stopHost() gui:FindFirstChild("TimkaShutdown"):Fire() end
    local function decode(value)
        if type(value)~="string" or #value>profileSchema.maxJsonBytes then return nil end
        local ok,data=pcall(HttpService.JSONDecode,HttpService,value)
        if ok and type(data)=="table" then return data end
    end
    local draftBase
    local function uiCard(_,title,height) return c.card("visuals",title,height) end
    local uiRow,uiLabel,uiButton,uiToggle,uiStepper,uiStatus=c.row,c.label,c.button,c.toggle,c.stepper,c.statusLabel
    local corner,stroke,gradient,tween=c.corner,c.stroke,c.gradient,c.tween
    extrasAPI.resize=function()
        extrasAPI.setWindowSize(settings.shaders.menuWidth,settings.shaders.menuHeight)
    end
        -- Декоративный слой объектива. Все формы строятся средствами Roblox UI.
        do
            local overlay = new("ScreenGui",playerGui,{
                Name="TimkaShaderLens", ResetOnSpawn=false, IgnoreGuiInset=true, DisplayOrder=4,
                Enabled=false, ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
            })
            overlay.ScreenInsets = Enum.ScreenInsets.None
            registerCleanup(function() overlay:Destroy() end)
            local edges = {}
            local function edge(x,y,w,h,angle)
                local frame = new("Frame",overlay,{
                    Position=UDim2.fromScale(x,y), Size=UDim2.fromScale(w,h),
                    BackgroundColor3=rgb(15,18,24), BorderSizePixel=0, Active=false,
                })
                local strip = gradient(frame,white,white,angle)
                edges[#edges+1] = {frame,strip}
            end
            edge(0,0,1,.26,90)
            edge(0,.74,1,.26,270)
            edge(0,0,.24,1,0)
            edge(.76,0,.24,1,180)
            local tape = new("Frame",overlay,{
                Size=UDim2.fromScale(1,1), BackgroundTransparency=1, Active=false, Visible=false,
            })
            local noise = {}
            for i=1,28 do
                noise[i] = new("Frame",tape,{
                    Size=UDim2.new(1,0,0,(i%7 == 0 and 2 or 1)), Position=UDim2.fromScale(0,(i-.5)/28),
                    BackgroundColor3=rgb(16,16,24), BackgroundTransparency=1, BorderSizePixel=0, Active=false,
                })
            end
            local track = new("Frame",tape,{
                Size=UDim2.fromScale(1,.046), BackgroundColor3=rgb(239,234,216),
                BackgroundTransparency=.96, BorderSizePixel=0, Active=false,
            })
            local trackingGradient = gradient(track,white,white,90)
            trackingGradient.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0,1), NumberSequenceKeypoint.new(.24,.56),
                NumberSequenceKeypoint.new(.48,0), NumberSequenceKeypoint.new(.61,.88), NumberSequenceKeypoint.new(1,1),
            })
            local grain = {}
            for i=1,8 do
                grain[i] = new("Frame",tape,{
                    Size=UDim2.fromOffset(3,1), BackgroundColor3=white, BackgroundTransparency=1,
                    BorderSizePixel=0, Active=false,
                })
            end
            local tapeStrength, tapeTime, tapeElapsed = 0,0,0
            local rng = Random.new()
            connect(RunService.Heartbeat,function(dt)
                if not active or not tape.Visible then return end
                tapeTime,tapeElapsed = (tapeTime+dt)%12,tapeElapsed+dt
                local tier = extrasAPI.graphics.quality()
                if tapeElapsed < (tier >= 3 and .083 or .16) then return end
                tapeElapsed = 0
                track.Position = UDim2.fromScale(0,(tapeTime*.19)%1.10-.055)
                track.BackgroundTransparency = 1-tapeStrength*(.039+rng:NextNumber(0,.048))
                for _, item in ipairs(grain) do
                    item.Position = UDim2.fromScale(rng:NextNumber(),rng:NextNumber())
                    item.Size = UDim2.fromOffset(rng:NextInteger(1,12),1)
                    item.BackgroundTransparency = 1-rng:NextNumber(.035,.18)*tapeStrength
                end
            end)

            -- Только поверхности, отмеченные разработчиком проекта.
            local tag = "TimkaWetSurface"
            local leases = {}
            local queue, cursor, wet, lastVignette, lastEdge, lastTape = nil, 1, 0
            local queuedTarget, wetCadence=0,0
            local function release(part)
                local state = leases[part]
                if not state then return end
                if part.Reflectance == state.last then part.Reflectance = state.base end
                leases[part] = nil
            end
            local function sync(part)
                if wet <= 0 or not CollectionService:HasTag(part,tag) or not part:IsDescendantOf(Workspace) then
                    release(part)
                    return
                end
                if not part:IsA("BasePart") or part:IsA("Terrain") then return end
                local state = leases[part]
                if not state or part.Reflectance ~= state.last then state = {base=part.Reflectance}; leases[part] = state end
                part.Reflectance = math.max(state.base,wet)
                state.last = part.Reflectance
            end
            local function restart()
                queue,cursor,queuedTarget = {},1,wet
                if wet > 0 then
                    for _, object in ipairs(CollectionService:GetTagged(tag)) do queue[#queue+1] = object end
                else
                    for part in pairs(leases) do queue[#queue+1] = part end
                end
            end
            extrasAPI.releaseLegacyWet = function()
                wet, queuedTarget, wetCadence = 0, 0, 0
                queue, cursor = nil, 1
                for part in pairs(leases) do release(part) end
            end
            extrasAPI.rescanSurfaces=restart
            connect(RunService.Heartbeat,function(dt)
                if not active then return end
                wetCadence=math.min(wetCadence+dt,.16)
                if not queue and wet~=queuedTarget and (wet==0 or wetCadence>=.16) then
                    wetCadence=0
                    restart()
                end
                if not queue then return end
                for i=cursor,math.min(cursor+23,#queue) do sync(queue[i]) end
                cursor = cursor+24
                if cursor > #queue then
                    queue = nil
                end
            end)
            connect(CollectionService:GetInstanceAddedSignal(tag),function(part)
                if wet > 0 then sync(part) end
            end)
            connect(CollectionService:GetInstanceRemovedSignal(tag),release)
            connect(Workspace.DescendantRemoving,function(part) if leases[part] then release(part) end end)
            registerCleanup(function()
                for part in pairs(leases) do release(part) end
                queue = nil
                extrasAPI.shaderPresentation = nil
                extrasAPI.rescanSurfaces = nil
                extrasAPI.releaseLegacyWet = nil
            end)
            extrasAPI.shaderPresentation = function(state)
                local v = math.round(state.vignette*256)/256
                local t = math.round(state.tape*256)/256
                if not active then return end
                if v ~= lastVignette or state.edge ~= lastEdge then
                    local sequence = NumberSequence.new({
                        NumberSequenceKeypoint.new(0,1-v),
                        NumberSequenceKeypoint.new(.32,1-v*.57),
                        NumberSequenceKeypoint.new(.69,1-v*.15),
                        NumberSequenceKeypoint.new(1,1),
                    })
                    for _, entry in ipairs(edges) do
                        entry[1].BackgroundColor3,entry[2].Transparency = state.edge,sequence
                    end
                    lastVignette,lastEdge = v,state.edge
                end
                if t ~= lastTape then
                    tape.Visible,tapeStrength,lastTape = t > 0,t,t
                    for i,item in ipairs(noise) do
                        item.BackgroundTransparency = 1-t*(i%7 == 0 and .17 or .073)
                    end
                end
                overlay.Enabled = v > 0 or t > 0
                local wetAmount = math.round(state.wet*40)/40
                wet=wetAmount
            end
        end

        -- Коллекция, редактор и временные состояния камеры используют тот же контроллер.
        local function buildShaderEditor()
            local D=settings.shaders
            local controller=extrasAPI.graphics
            local toolButtons,renderers,tiles,slots={},{},{},{}
            local fpsText,detail,editCaption,saveText,previewText
            local favoriteOnly=false
            local lastFps
            local governor={tier=D.quality,low=0,high=0}
            local rng=Random.new()
            local function selection()
                local item=D.custom[D.preset]
                return item and item.option or D.profiles[D.preset], item and item.base or D.preset,item
            end
            local function labelOf(id)
                local preset=PRESETS[id] or D.custom[id]
                return preset and preset.name or "Графика сцены"
            end
            local function split(parent,label,y,x,width,callback,accent)
                local b=uiButton(parent,label,y,callback,accent)
                b.Position=UDim2.new(x,2,0,y)
                b.Size=UDim2.new(width,-4,0,34)
                b.TextSize=12
                b.TextWrapped=true
                return b
            end
            local function colorButton(button,selected)
                button.BackgroundColor3=selected and rgb(23,105,117) or C.panelLight
                button.TextColor3=selected and cyan or C.white
            end
            local function trackHighlight(button,check)
                extrasAPI.buttonBase=extrasAPI.buttonBase or setmetatable({},{__mode="k"})
                extrasAPI.buttonBase[button]=function() return check() and rgb(23,105,117) or C.panelLight end
                toolButtons[#toolButtons+1]=function() colorButton(button,check()) end
            end
            local function textField(parent,value,x,y,width,placeholder)
                local field=new("TextBox",parent,{
                    Position=UDim2.new(x,2,0,y),Size=UDim2.new(width,-4,0,35),
                    BackgroundColor3=C.panelLight,TextColor3=C.white,PlaceholderColor3=C.muted,
                    ClearTextOnFocus=false,Text=value,PlaceholderText=placeholder or "",TextSize=13,
                    Font=Enum.Font.GothamMedium,
                })
                corner(field,7)
                stroke(field,violet,.43)
                return field
            end
            local refresh
            local function changed(repaint,quick)
                controller.update(false,quick)
                if repaint~=false and refresh then refresh() end
                if not draftBase then saveSettings() end
            end
            local function replaceShaders(data)
                table.clear(D)
                for key,value in pairs(data) do D[key]=value end
                extrasAPI.resize()
                governor.tier,governor.low,governor.high=D.quality,0,0
                controller.tier=D.quality
            end
            local function startPreview()
                if draftBase then return false end
                draftBase=profileSchema.clean(settings).shaders; extrasAPI.previewBase=draftBase
                return true
            end
            local function skipCompare()
                controller.bypass=false
                controller.update()
            end
            local collection, gallery=uiCard("shaders","✦  КОЛЛЕКЦИЯ ШЕЙДЕРОВ",1024)
            local galleryHeading=uiStatus(gallery,"",0)
            galleryHeading.TextSize=16
            detail=uiLabel(gallery,"",29,42)
            local favoriteButton=split(gallery,"☆ Избранное",75,0,.33,function()
                favoriteOnly=not favoriteOnly
                refresh()
            end)
            trackHighlight(favoriteButton,function() return favoriteOnly end)
            local function choose(id)
                D.preset,D.enabled=id,true
                controller.bypass=false
                changed()
            end
            split(gallery,"Случайный",75,.33,.34,function()
                local items={}
                for _,id in ipairs(presetOrder) do
                    if id~=D.preset and (not favoriteOnly or D.favorites[id]) then items[#items+1]=id end
                end
                for id in pairs(D.custom) do
                    if id~=D.preset and (not favoriteOnly or D.favorites[id]) then items[#items+1]=id end
                end
                if #items>0 then choose(items[rng:NextInteger(1,#items)]) end
            end)
            local favoriteToggle=split(gallery,"☆ Добавить",75,.67,.33,function()
                if not selection() then return end
                D.favorites[D.preset]=not D.favorites[D.preset] or nil
                changed()
            end,violet)
            local master=split(gallery,"",114,0,.47,function()
                if D.preset=="original" then
                    choose("real")
                else
                    D.enabled=not D.enabled
                    controller.bypass=false
                    changed()
                end
            end,cyan)
            local before=split(gallery,"До / После",114,.47,.29,function()
                controller.bypass=not controller.bypass
                controller.update()
                refresh()
            end,violet)
            trackHighlight(before,function() return controller.bypass end)
            split(gallery,"Редактор ›",114,.76,.24,function() setPage("editor") end)
            for _,id in ipairs(presetOrder) do
                local b=split(gallery,PRESETS[id].name,160,0,.5,function() choose(id) end)
                b.TextXAlignment=Enum.TextXAlignment.Left
                b.TextSize=12
                new("UIPadding",b,{PaddingLeft=UDim.new(0,14),PaddingRight=UDim.new(0,3)})
                local mark=new("Frame",b,{
                    Position=UDim2.fromOffset(-8,7),Size=UDim2.new(0,3,1,-14),BorderSizePixel=0,
                    BackgroundColor3=PRESETS[id].light.ColorShift_Top,
                })
                corner(mark,3)
                tiles[id]=b
                trackHighlight(b,function() return D.enabled and D.preset==id end)
            end
            local empty=uiLabel(gallery,"В избранном пока пусто.",159,28)
            local function galleryLayout()
                local index=0
                for _,id in ipairs(presetOrder) do
                    local tile=tiles[id]
                    tile.Visible=not favoriteOnly or D.favorites[id]==true
                    if tile.Visible then
                        tile.Position=UDim2.new((index%2)*.5,2,0,156+math.floor(index/2)*42)
                        tile.Text=PRESETS[id].name..(D.favorites[id] and "  ★" or "")
                        index=index+1
                    end
                end
                empty.Visible=index==0
                collection.Size=UDim2.new(1,-4,0,205+math.max(1,math.ceil(index/2))*42)
            end

            local _, quality=uiCard("shaders","◈  КАЧЕСТВО И FPS",333)
            for i,name in ipairs(qualityNames) do
                local b=split(quality,name,3,(i-1)/5,.2,function()
                    D.quality=i
                    governor.tier,governor.low,governor.high=i,0,0
                    controller.tier=i
                    changed()
                end)
                trackHighlight(b,function() return D.quality==i end)
            end
            uiLabel(quality,"Целевой FPS",39,22)
            for i,target in ipairs(profileSchema.targets) do
                local b=split(quality,tostring(target),65,(i-1)/5,.2,function()
                    D.target=target
                    governor.low,governor.high=0,0
                    changed()
                end)
                trackHighlight(b,function() return D.target==target end)
            end
            local _,_,autoRender=uiToggle(quality,"Автоматически подстраивать качество",110,D.auto,function(value)
                D.auto=value
                governor.tier,governor.low,governor.high=D.quality,0,0
                controller.tier=D.quality
                changed()
            end)
            local _,_,exposureRender=uiToggle(quality,"Адаптация экспозиции в помещении",150,D.adaptiveExposure,function(value)
                D.adaptiveExposure=value
                changed()
            end)
            fpsText=uiStatus(quality,"",190)
            uiLabel(quality,"Potato убирает дорогую оптику. High добавляет DOF и глянец. Ultra даёт полную оптику и более частую адаптацию.",222,40)
            saveText=uiLabel(quality,"",264,26)
            extrasAPI.shaderSaveStatus=saveText
            saveText.Text=savedNotice

            local _, custom=uiCard("shaders","◇  СОБСТВЕННЫЕ ПРЕСЕТЫ",379)
            local customName=textField(custom,"",0,4,.59,"Название пресета")
            split(custom,"Сохранить копию",4,.59,.41,function()
                local option,id,item=selection()
                if not option then status("Сначала выбери пресет"); return end
                local name=profileSchema.cleanName(customName.Text)
                if not name then status("Введи название до 26 символов"); return end
                local slot, existing
                for i=1,profileSchema.customSlots do
                    local key="custom_"..i
                    if D.custom[key] and D.custom[key].name==name then existing=key end
                    if not D.custom[key] and not slot then slot=key end
                end
                slot=existing or slot
                if not slot then status("Все 10 ячеек заняты. Удали одну или введи её имя для обновления"); return end
                D.custom[slot]={
                    name=name,base=id,option=profileSchema.cleanOption(option),
                    secondary=profileSchema.cleanOption(item and item.secondary or D.profiles[option.mixPreset]),
                }
                choose(slot)
                status("Пользовательский пресет сохранён")
            end)
            for i=1,profileSchema.customSlots do
                local key="custom_"..i
                local button=split(custom,"",49+math.floor((i-1)/2)*41,((i-1)%2)*.5,.5,function()
                    if D.custom[key] then choose(key); customName.Text=D.custom[key].name end
                end)
                slots[key]=button
                trackHighlight(button,function() return D.preset==key and D.enabled end)
            end
            split(custom,"Удалить выбранный",262,0,1,function()
                local item=D.custom[D.preset]
                if not item then status("Выбери собственный пресет"); return end
                D.custom[D.preset],D.favorites[D.preset]=nil,nil
                choose(item.base)
            end,violet)
            uiLabel(custom,"Повторное сохранение того же имени обновляет ячейку.",301,27)

            local _, tools=uiCard("editor","◎  ПРЕДПРОСМОТР",158)
            editCaption=uiStatus(tools,"",0)
            previewText=uiLabel(tools,"",30,29)
            split(tools,"Начать",67,0,.33,function() startPreview(); refresh() end)
            split(tools,"Применить",67,.33,.34,function()
                if not draftBase then return end
                draftBase=nil; extrasAPI.previewBase=nil
                saveSettings(true)
                refresh()
            end,cyan)
            split(tools,"Отменить",67,.67,.33,function()
                if not draftBase then return end
                local prior=draftBase
                draftBase=nil; extrasAPI.previewBase=nil
                replaceShaders(prior)
                skipCompare()
                refresh()
            end,violet)

            local settingsFrame,details=uiCard("editor","✦  СВЕТ, ВОЗДУХ И ОПТИКА",811)
            local ranges=profileSchema.shaderRanges
            local function numeric(caption,key,y,step,suffix,special)
                local row=uiRow(details,y,37)
                row.BackgroundColor3=rgb(14,24,54)
                corner(row,8)
                local label=uiLabel(row,caption,0,35)
                label.Size=UDim2.new(.54,-5,1,0)
                local box=textField(row,"",.66,1,.23)
                local function shown(option)
                    if special=="clock" and option[key]<0 then
                        local _,id=selection()
                        return PRESETS[id].clock
                    end
                    return option[key]
                end
                local function press(delta)
                    local option=selection()
                    if not option then return end
                    local v=math.round((shown(option)+step*delta)*100)/100
                    if special=="clock" then v=v%24 end
                    option[key]=math.clamp(v,ranges[key][1],ranges[key][2])
                    changed()
                end
                split(row,"−",1,.53,.13,function() press(-1) end)
                split(row,"+",1,.89,.11,function() press(1) end)
                local editing
                connect(box.Focused,function()
                    editing=D.preset
                    local option=selection()
                    if option then box.Text=tostring(suffix and math.round(shown(option)*100) or shown(option)) end
                end)
                connect(box.FocusLost,function()
                    local option=editing==D.preset and selection()
                    editing=nil
                    if not option then refresh(); return end
                    local input=box.Text:gsub("%%",""):gsub(",",".")
                    local value=tonumber(input)
                    if special=="clock" then
                        local h,m=input:match("^%s*(%d%d?):(%d%d)%s*$")
                        if h then h,m=tonumber(h),tonumber(m); value=h<24 and m<60 and h+m/60 or nil end
                    end
                    if value and math.abs(value)<math.huge then
                        if suffix then value=value/100 end
                        option[key]=math.clamp(value,ranges[key][1],ranges[key][2])
                        changed()
                    else refresh() end
                end)
                renderers[#renderers+1]=function(option)
                    if box:IsFocused() then return end
                    local value=shown(option)
                    if special=="clock" then
                        local minutes=math.round(value*60)%1440
                        box.Text=("%02d:%02d"):format(math.floor(minutes/60),minutes%60)
                    elseif suffix then box.Text=("%d%%"):format(math.round(value*100))
                    elseif special=="auto" and value==0 then box.Text="Пресет"
                    else box.Text=string.format("%.2f",value) end
                end
            end
            for i,field in ipairs({
                {"Интенсивность","power",.05,true}, {"Экспозиция","exposure",.05}, {"Контраст","contrast",.05},
                {"Насыщенность","saturation",.05},{"Температура","temperature",.1},{"Динамика света","dynamic",.1,true},
                {"Свечение Bloom","bloom",.1,true},{"Мягкость теней","softness",.1,true},{"Глубина резкости","dof",.1,true},
                {"Солнечные лучи","rays",.1,true},{"Атмосферная дымка","haze",.1,true},{"Виньетка","vignette",.1,true},
                {"Дистанция фокуса","focusDistance",5,false,"auto"},{"Зона резкости","focusRadius",5,false,"auto"},
                {"Время суток","clock",.5,false,"clock"},
            }) do numeric(field[1],field[2],(i-1)*39,field[3],field[4],field[5]) end
            local _,_,renderClock=uiToggle(details,"Использовать время этого пресета",589,true,function(value)
                local p=selection(); if p then p.useClock=value; changed() end
            end)
            local _,_,renderFocus=uiToggle(details,"Автофокус этого пресета (High / Ultra)",627,false,function(value)
                local p=selection()
                if p then p.autofocus=value; p.autofocusPreset=false; changed() end
            end)
            split(details,"Время пресета",666,0,.50,function()
                local p=selection(); if p then p.clock=-1; changed() end
            end)
            split(details,"Сбросить настройки",666,.50,.50,function()
                local p,id,item=selection()
                if p then
                    if item then item.option=profileSchema.defaultShader() else D.profiles[id]=profileSchema.defaultShader() end
                    changed()
                end
            end,violet)
            uiLabel(details,"Для фокуса и зоны резкости 0 возвращает значение пресета.",709,28)
            local previousClock,previousFocus
            renderers[#renderers+1]=function(option)
                local _,id=selection()
                local f=option.autofocus or (option.autofocusPreset and PRESETS[id].focus) or false
                if previousClock~=option.useClock then renderClock(option.useClock,false); previousClock=option.useClock end
                if previousFocus~=f then renderFocus(f,false); previousFocus=f end
            end

            local colorCard,palette=uiCard("editor","◇  ПАЛИТРА HSV / RGB / HEX",379)
            local tintButton,_,renderTint=uiToggle(palette,"Применить собственный оттенок",0,false,function(value)
                local p=selection(); if p then p.tintOn=value; changed() end
            end)
            local sv=new("Frame",palette,{
                Position=UDim2.fromOffset(3,43),Size=UDim2.new(.82,-12,0,131),BorderSizePixel=0,
                BackgroundColor3=rgb(255,0,0),Active=true,ClipsDescendants=true,
            })
            corner(sv,8)
            local whiteLayer=new("Frame",sv,{Size=UDim2.fromScale(1,1),BorderSizePixel=0,BackgroundColor3=white})
            gradient(whiteLayer,white,white,0).Transparency=NumberSequence.new(0,1)
            local black=rgb(0,0,0)
            local blackLayer=new("Frame",sv,{Size=UDim2.fromScale(1,1),BorderSizePixel=0,BackgroundColor3=black})
            gradient(blackLayer,black,black,90).Transparency=NumberSequence.new(1,0)
            local hue=new("Frame",palette,{
                Position=UDim2.new(.82,1,0,43),Size=UDim2.new(.18,-6,0,131),BorderSizePixel=0,
                BackgroundColor3=white,Active=true,ClipsDescendants=true,
            })
            corner(hue,8)
            local rainbow={}
            for i=0,6 do rainbow[i+1]=ColorSequenceKeypoint.new(i/6,Color3.fromHSV(i/6,1,1)) end
            new("UIGradient",hue,{Color=ColorSequence.new(rainbow),Rotation=90})
            local function cursor(parent,size)
                local f=new("Frame",parent,{Size=size,BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),BorderSizePixel=0,ZIndex=4})
                stroke(f,white,.05,2)
                corner(f,4)
                return f
            end
            local dot=cursor(sv,UDim2.fromOffset(11,11))
            local line=cursor(hue,UDim2.new(1,-5,0,5))
            local inputs={}
            local titles={"R","G","B","HEX","Hue °","Sat %","Value %"}
            for i,name in ipairs(titles) do
                local x,w,y
                if i<=4 then x,w,y=(i-1)*.21,i==4 and .37 or .21,182
                else x,w,y=(i-5)/3,1/3,246 end
                local label=uiLabel(palette,name,y,18)
                label.Position,label.Size=UDim2.new(x,5,0,y),UDim2.new(w,-8,0,20)
                inputs[i]=textField(palette,"",x,y+21,w)
            end
            local chip=new("Frame",tintButton,{Size=UDim2.fromOffset(25,18),Position=UDim2.new(1,-89,.5,-9),BorderSizePixel=0})
            corner(chip,5)
            stroke(chip,cyan,.32)
            local h,s,v=0,0,1
            local drag,dragOwner,dragPreset,lastTint,lastDragUpdate,hsvOwner
            local function unpackHSV(p)
                local newHue,newS,newV=rgb(table.unpack(p.tint)):ToHSV()
                if hsvOwner~=p or newS>.001 then h=newHue end
                hsvOwner,s,v=p,newS,newV
            end
            local function drawColor(p)
                local color=rgb(table.unpack(p.tint))
                if not drag then unpackHSV(p) end
                sv.BackgroundColor3=Color3.fromHSV(h,1,1)
                dot.Position=UDim2.fromScale(s,1-v)
                line.Position=UDim2.fromScale(.5,h)
                chip.BackgroundColor3=color
                local values={
                    p.tint[1],p.tint[2],p.tint[3],("#%02X%02X%02X"):format(table.unpack(p.tint)),
                    math.round(h*360),math.round(s*100),math.round(v*100),
                }
                for i,field in ipairs(inputs) do if not field:IsFocused() then field.Text=tostring(values[i]) end end
                if lastTint~=p.tintOn then renderTint(p.tintOn,false); lastTint=p.tintOn end
            end
            renderers[#renderers+1]=drawColor
            local function setHSV(p)
                local c=Color3.fromHSV(h%1,s,v)
                p.tint={math.round(c.R*255),math.round(c.G*255),math.round(c.B*255)}
                p.tintOn=true
            end
            local function dragColor(input)
                local p=dragPreset==D.preset and selection()
                if not p or not drag then return end
                local position,size=drag.AbsolutePosition,drag.AbsoluteSize
                local x=math.clamp((input.Position.X-position.X)/math.max(1,size.X),0,1)
                local y=math.clamp((input.Position.Y-position.Y)/math.max(1,size.Y),0,1)
                if drag==hue then h=math.min(.99999,y) else s,v=x,1-y end
                setHSV(p)
                drawColor(p)
                if os.clock()-(lastDragUpdate or 0)>.054 then
                    lastDragUpdate=os.clock()
                    controller.update(false,true)
                end
            end
            for _,widget in ipairs({sv,hue}) do
                connect(widget.InputBegan,function(input)
                    if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
                        drag,dragOwner,dragPreset=widget,input,D.preset
                        dragColor(input)
                    end
                end)
            end
            connect(UIS.InputChanged,function(input)
                if not drag then return end
                if input==dragOwner or (dragOwner.UserInputType==Enum.UserInputType.MouseButton1 and
                    input.UserInputType==Enum.UserInputType.MouseMovement) then dragColor(input) end
            end)
            connect(UIS.InputEnded,function(input)
                if drag and (input==dragOwner or (dragOwner.UserInputType==Enum.UserInputType.MouseButton1 and
                    input.UserInputType==Enum.UserInputType.MouseButton1)) then
                    drag,dragOwner,dragPreset=nil,nil,nil
                    changed()
                end
            end)
            local editingColors={}
            for i,field in ipairs(inputs) do
                connect(field.Focused,function() editingColors[i]=D.preset end)
                connect(field.FocusLost,function()
                    local p=editingColors[i]==D.preset and selection()
                    editingColors[i]=nil
                    if not p then refresh(); return end
                    if i==4 then
                        local hex=field.Text:match("^%s*#?(%x%x%x%x%x%x)%s*$")
                        if not hex then refresh(); return end
                        for j=1,3 do p.tint[j]=tonumber(hex:sub(j*2-1,j*2),16) end
                    else
                        local value=tonumber(field.Text)
                        if not value or math.abs(value)>=math.huge or value~=value then refresh(); return end
                        if i<=3 then p.tint[i]=math.clamp(math.round(value),0,255)
                        else
                            unpackHSV(p)
                            if i==5 then h=(value%360)/360
                            elseif i==6 then s=math.clamp(value/100,0,1)
                            else v=math.clamp(value/100,0,1) end
                            setHSV(p)
                        end
                    end
                    p.tintOn=true
                    changed()
                end)
            end
            split(palette,"Сбросить оттенок",310,0,1,function()
                local p=selection(); if p then p.tint,p.tintOn={255,255,255},false; changed() end
            end)

            local blendCard,blender=uiCard("editor","◈  СМЕШИВАНИЕ ДВУХ ПРЕСЕТОВ",763)
            local blendInfo=uiStatus(blender,"",0)
            local function updateBlend()
                local p,id=selection()
                if not p then return end
                blendInfo.Text=labelOf(id).."  /  "..(p.mixPreset=="original" and "Без второго пресета" or labelOf(p.mixPreset))
                    .."  ·  "..math.round(p.mixAmount*100).."% B"
            end
            renderers[#renderers+1]=updateBlend
            local amount=textField(blender,"0",.39,37,.22,"0–100")
            local function setAmount(value)
                local p=selection()
                if p then p.mixAmount=math.clamp(value,0,1); changed() end
            end
            renderers[#renderers+1]=function(p)
                if not amount:IsFocused() then amount.Text=tostring(math.round(p.mixAmount*100)) end
            end
            connect(amount.FocusLost,function()
                local value=tonumber(amount.Text)
                if value and math.abs(value)<math.huge then setAmount(value/100) else refresh() end
            end)
            split(blender,"−10%",37,0,.39,function() local p=selection(); if p then setAmount(p.mixAmount-.10) end end)
            split(blender,"+10%",37,.61,.39,function() local p=selection(); if p then setAmount(p.mixAmount+.10) end end)
            local function selectMix(id)
                local p,_,item=selection()
                if not p then return end
                p.mixPreset=id
                if item then item.secondary=profileSchema.cleanOption(D.profiles[id]) end
                if id=="original" then p.mixAmount=0 elseif p.mixAmount==0 then p.mixAmount=.50 end
                changed()
            end
            split(blender,"Без второго пресета",78,0,1,function() selectMix("original") end,violet)
            for i,id in ipairs(presetOrder) do
                local b=split(blender,PRESETS[id].name,120+math.floor((i-1)/2)*42,((i-1)%2)*.5,.5,function() selectMix(id) end)
                trackHighlight(b,function() local p=selection(); return p and p.mixPreset==id end)
            end
            uiLabel(blender,"0% показывает пресет A. 100% показывает пресет B с его настройками.",632,37)

            local _, transfer=uiCard("editor","◇  ИМПОРТ И ЭКСПОРТ JSON",331)
            local transferBox=textField(transfer,"",0,2,1,"Вставь JSON или нажми «Экспорт»")
            transferBox.Size=UDim2.new(1,-4,0,122)
            transferBox.MultiLine=true
            transferBox.TextWrapped=true
            transferBox.TextXAlignment=Enum.TextXAlignment.Left
            transferBox.TextYAlignment=Enum.TextYAlignment.Top
            transferBox.TextTruncate=Enum.TextTruncate.AtEnd
            split(transfer,"Экспорт в поле",139,0,.5,function()
                transferBox.Text=HttpService:JSONEncode({schemaVersion=50,shaders=D})
                status("Выдели JSON в поле, чтобы скопировать")
            end)
            split(transfer,"Импортировать",139,.5,.5,function()
                local data=decode(transferBox.Text)
                if not data or (data.schemaVersion~=50 and data.schemaVersion~=40) or type(data.shaders)~="table"
                    or type(data.shaders.profiles)~="table" then
                    status("Нужен JSON шейдеров TIMKA 4.0 или 5.0"); return
                end
                startPreview()
                replaceShaders(profileSchema.clean(data).shaders)
                controller.update()
                refresh()
                status("Импорт открыт в предпросмотре")
            end,violet)
            uiLabel(transfer,"Импорт открывает предпросмотр. Нажми «Применить», чтобы сохранить.",185,44)

            local _, surface=uiCard("scene","◇  ПОВЕРХНОСТИ",215)
            local _,_,wetRender=uiToggle(surface,"Глянец отмеченных деталей",0,D.wet,function(value)
                D.wet=value
                changed()
            end)
            uiStepper(surface,"Сила глянца",39,D.wetValue,.05,.5,.05,2,function(value) D.wetValue=value; changed() end)
            uiLabel(surface,"Тег TimkaWetSurface включает глянец для подходящих пресетов на High и Ultra.",81,39)
            split(surface,"↻  Пересканировать поверхности",130,0,1,function()
                if extrasAPI.rescanSurfaces then extrasAPI.rescanSurfaces() end
            end,cyan)
            local _, window=uiCard("shaders","◎  РАЗМЕР МЕНЮ И ФОТОРЕЖИМ",294)
            local _,syncWidth=uiStepper(window,"Ширина меню",2,D.menuWidth,320,1100,40,0,function(value)
                D.menuWidth=value; extrasAPI.resize(); if not draftBase then saveSettings() end
            end)
            local _,syncHeight=uiStepper(window,"Высота меню",45,D.menuHeight,360,950,40,0,function(value)
                D.menuHeight=value; extrasAPI.resize(); if not draftBase then saveSettings() end
            end)
            extrasAPI.syncWidth,extrasAPI.syncHeight=syncWidth,syncHeight
            local photoToken,photoActive=0,false
            local hidden={}
            local function conceal(screen)
                if screen:IsA("ScreenGui") and screen.Name~="TimkaShaderLens" and not screen:GetAttribute("TimkaKeepInPhoto")
                    and screen.Enabled then
                    hidden[screen]=true
                    screen.Enabled=false
                end
            end
            local function endPhoto()
                photoToken,photoActive=photoToken+1,false
                for screen in pairs(hidden) do
                    if screen.Parent and not screen.Enabled then screen.Enabled=true end
                end
                table.clear(hidden)
            end
            local function photo()
                if photoActive then endPhoto(); return end
                photoToken,photoActive=photoToken+1,true
                local token=photoToken
                for _,screen in ipairs(playerGui:GetChildren()) do conceal(screen) end
                task.delay(12,function()
                    if active and token==photoToken then endPhoto() end
                end)
            end
            connect(playerGui.ChildAdded,function(screen) if photoActive then conceal(screen) end end)
            registerCleanup(endPhoto)
            split(window,"Фоторежим · 12 сек",91,0,1,photo,cyan)
            uiLabel(window,"F8 скрывает или возвращает интерфейс проекта.",128,26)
            split(window,"Повторить сохранение",206,0,1,function() saveSettings(true) end,cyan)
            split(window,"Выгрузить эффекты TIMKA",162,0,1,stopHost,violet)
            connect(UIS.InputBegan,function(input,processed)
                if not processed and input.KeyCode==Enum.KeyCode.F8 then photo() end
            end)

            local function updateStatus()
                local tier=controller.quality()
                local base=lastFps and ("%d FPS"):format(math.round(lastFps)) or "Измеряем FPS"
                fpsText.Text=("%s  ·  %s  ·  цель %d"):format(base,qualityNames[tier],D.target)
                if tier<D.quality then fpsText.Text=fpsText.Text.."  ·  адаптация" end
    
            end
            local lastShQuality,lastShExposure,lastShWet
            refresh=function()
                local option,id,item=selection()
                local name=labelOf(D.preset)
                galleryHeading.Text=name
                detail.Text=PRESETS[id] and PRESETS[id].description or "Выбери визуальный профиль для сцены."
                editCaption.Text=option and name or "Выбери пресет на вкладке «Шейдеры»"
                previewText.Text=draftBase and "Предпросмотр активен · изменения пока временные" or "Изменения сохраняются автоматически"
                if lastShQuality~=D.auto then autoRender(D.auto,false); lastShQuality=D.auto end
                if lastShExposure~=D.adaptiveExposure then exposureRender(D.adaptiveExposure,false); lastShExposure=D.adaptiveExposure end
                if lastShWet~=D.wet then wetRender(D.wet,false); lastShWet=D.wet end
                settingsFrame.Visible,blendCard.Visible,colorCard.Visible=option~=nil,option~=nil,option~=nil
                favoriteToggle.Text=D.favorites[D.preset] and "★ Убрать" or "☆ Добавить"
                master.Text=option and D.enabled and "Шейдер включён" or "Включить шейдер"
                before.Text=controller.bypass and "До · сцена" or "До / После"
                for key,b in pairs(slots) do
                    local value=D.custom[key]
                    b.Text=value and (value.name..(D.favorites[key] and " ★" or "")) or "Свободно"
                    b.Visible=not favoriteOnly or D.favorites[key]==true
                end
                for _,render in ipairs(toolButtons) do render() end
                galleryLayout()
                if option then for _,render in ipairs(renderers) do render(option) end end
                updateStatus()
            end
            local unsubscribe=extrasAPI.subscribeFPS(function(fps,seconds)
                if fps then lastFps=fps end
                local option=selection()
                if option and D.enabled and (option.power>0 or option.mixAmount>0) and D.auto
                    and not controller.bypass and not controller.premiumPaused then
                    local cap=math.min(D.quality,controller.qualityCap())
                    local oldTier=controller.tier
                    controller.tier=dynamics.qualityStep(governor,fps,seconds,cap,D.target)
                    if oldTier~=controller.tier then controller.update() end
                else
                    governor.tier,governor.low,governor.high=D.quality,0,0
                    if controller.tier~=D.quality then controller.tier=D.quality; controller.update() end
                end
                updateStatus()
            end)
            registerCleanup(unsubscribe)
            extrasAPI.refreshShaderUI=refresh
            controller.tier=D.quality
            refresh()
            controller.update(true)
        end
        buildShaderEditor()


end

-- Ultra Max has a separate data format. It is also used to validate server inputs.
]===========]},
    {name="ultraCore", source=[===========[
function Bundle.ultraCore()
    local core = {}
    core.modes = {"Micro","Mini","Compact","Normal","Ultra Expanded","Custom"}
    core.commands = {"ultra","avatarstudio","visuals","vizualspp","themes","settings","allfunctions","performance"}
    core.types = {Hat=true,HairAccessory=true,FaceAccessory=true,NeckAccessory=true,ShoulderAccessory=true,
        FrontAccessory=true,BackAccessory=true,WaistAccessory=true,Shirt=true,Pants=true,TShirt=true,Face=true,
        JacketAccessory=true,SweaterAccessory=true,ShirtAccessory=true,PantsAccessory=true,TShirtAccessory=true,
        ShortsAccessory=true,DressSkirtAccessory=true,LeftShoeAccessory=true,RightShoeAccessory=true,
        EyebrowAccessory=true,EyelashAccessory=true}
    local defaults = {theme="royal",quality="Balanced",motion="Normal",mode="Normal",dock="off",season="off",
        wallpaper="off",transparent=.02,accent="D9AB46",secondary="F2D68A",font="Gotham",scale=1,radius=10,density=8,
        hologram=false,intro=true,mute=true,volume=.25,hud=false,monitor=false,rotation=true,
        hudX=.92,hudY=.20,hudSize=1,hudPortraitX=.92,hudPortraitY=.20,hudTime=false,
        width=950,height=515,portraitWidth=390,portraitHeight=640,autoFold=false,wallSpeed=1,seasonDensity=1,portraitX=.5,portraitY=.5,landscapeX=.5,landscapeY=.5}
    local enums = {mode=core.modes,theme={"legacy","royal","obsidian","white","custom"},
        quality={"Performance","Balanced","Ultra MAX"},motion={"Instant","Fast","Normal","Smooth"},
        dock={"off","left","right","top"},season={"off","spring","summer","autumn","winter","newyear","auto"},
        wallpaper={"off","stars","gold","rain","wave","city"},font={"Gotham","SourceSans","RobotoMono"}}
    local ranges = {wallSpeed={.5,2},seasonDensity={.25,1},transparent={0,.24},scale={.9,1.3},radius={3,22},density={4,16},volume={0,1},
        hudX={0,1},hudY={0,1},hudPortraitX={0,1},hudPortraitY={0,1},hudSize={.8,1.5},
        width={240,1600},height={190,1100},portraitX={0,1},portraitY={0,1},landscapeX={0,1},landscapeY={0,1},
        portraitWidth={240,1600},portraitHeight={190,1100}}
    local bodyFields = {"HeadColor","TorsoColor","LeftArmColor","RightArmColor","LeftLegColor","RightLegColor"}
    core.bodyFields = bodyFields
    local function numeric(value,a,b)
        return type(value)=="number" and value==value and value>=a and value<=b
    end
    local function id(value)
        return numeric(value,1,9007199254740991) and value%1==0
    end
    core.validID = id
    local function hex(value)
        return type(value)=="string" and #value==6 and value:match("^%x+$") ~= nil
    end
    core.hex = hex
    local function dense(list,limit)
        if type(list)~="table" or #list>limit then return false end
        for k in pairs(list) do if not numeric(k,1,#list) or k%1~=0 then return false end end
        for i=1,#list do if list[i]==nil then return false end end
        return true
    end
    local function allowedFields(data, fields)
        for k in pairs(data) do if not fields[k] then return false end end
        return true
    end
    core.assetFields={"Head","Torso","LeftArm","RightArm","LeftLeg","RightLeg","Face","Shirt","Pants","GraphicTShirt",
        "ClimbAnimation","FallAnimation","IdleAnimation","JumpAnimation","MoodAnimation","RunAnimation","SwimAnimation","WalkAnimation"}
    core.scaleFields={"HeightScale","WidthScale","DepthScale","HeadScale","BodyTypeScale","ProportionScale"}
    local accessoryKinds={Hat=true,Hair=true,Face=true,Neck=true,Shoulder=true,Front=true,Back=true,Waist=true,
        TShirt=true,Shirt=true,Pants=true,Jacket=true,Sweater=true,Shorts=true,LeftShoe=true,RightShoe=true,DressSkirt=true,Eyebrow=true,Eyelash=true}
    local wearable = {
        Hat={"Hat"},HairAccessory={"Hair"},FaceAccessory={"Face"},NeckAccessory={"Neck"},
        ShoulderAccessory={"Shoulder"},FrontAccessory={"Front"},BackAccessory={"Back"},WaistAccessory={"Waist"},
        EyebrowAccessory={"Eyebrow",true},EyelashAccessory={"Eyelash",true},
        TShirtAccessory={"TShirt",true},ShirtAccessory={"Shirt",true},SweaterAccessory={"Sweater",true},
        JacketAccessory={"Jacket",true},PantsAccessory={"Pants",true},ShortsAccessory={"Shorts",true},
        DressSkirtAccessory={"DressSkirt",true},LeftShoeAccessory={"LeftShoe",true,1},RightShoeAccessory={"RightShoe",true,1},
    }
    local classic={Shirt="Shirt",Pants="Pants",TShirt="GraphicTShirt",Face="Face"}
    core.wearable,core.classic=wearable,classic
    function core.layerEntries(base)
        local indexes={}
        for i,item in ipairs(base.accessories) do if item.layer then indexes[#indexes+1]=i end end
        table.sort(indexes,function(a,b)
            local left,right=base.accessories[a],base.accessories[b]
            return left.order<right.order or left.order==right.order and a<b
        end)
        return indexes
    end
    -- Materialize old v2 deltas using the replacement semantics they were saved with.
    function core.resolveLook(look)
        if not look.base then return nil end
        local base=core.cleanBase(look.base)
        local replaced={}
        for i,item in ipairs(look.items) do
            local field=classic[item.kind]
            if field then base.assets[field]=item.id
            else
                local info=wearable[item.kind]
                if not replaced[item.kind] then
                    replaced[item.kind]=true
                    for index=#base.accessories,1,-1 do
                        local current=base.accessories[index]
                        if current.kind==info[1] and current.layer==(info[2]==true) then table.remove(base.accessories,index) end
                    end
                end
                base.accessories[#base.accessories+1]={id=item.id,kind=info[1],layer=info[2]==true,order=100+i,puff=0}
            end
        end
        for name,value in pairs(look.colors) do base.colors[name]=value end
        return {rig=look.rig,base=base,items={},colors={}}
    end
    function core.toggleWear(look,item)
        if not id(item.id) then return false,"Некорректный Asset ID" end
        local base=look.base
        local field=classic[item.kind]
        if field then base.assets[field]=base.assets[field]==item.id and 0 or item.id;return true end
        local info=wearable[item.kind]
        if not info then return false,"Неизвестный тип предмета" end
        local layered=info[2]==true
        if layered and look.rig~="R15" then return false,"Для этого предмета нужен R15" end
        local count,layerCount,replaceAt=0,0,nil
        local accessories=base.accessories
        for i,current in ipairs(accessories) do
            if current.id==item.id then
                if current.kind~=info[1] or current.layer~=layered then return false,"Тип уже надетого предмета отличается" end
                table.remove(accessories,i);return true
            end
            if current.kind==info[1] and current.layer==layered then
                if info[3]==1 then replaceAt=i end
                count+=1
            end
            if current.layer then layerCount+=1 end
        end
        if replaceAt then
            local old=accessories[replaceAt]
            accessories[replaceAt]={id=item.id,kind=info[1],layer=true,order=old.order,puff=0}
            return true
        end
        if #accessories>=40 or count>=3 or (layered and layerCount>=10) then
            return false,"Достигнут лимит подиума: снимите предмет из комплекта"
        end
        local order=0
        if layered then
            local indexes=core.layerEntries(base)
            if #indexes>0 then order=accessories[indexes[#indexes]].order end
            if order>=1000 then
                for i,index in ipairs(indexes) do accessories[index].order=i end
                order=#indexes
            end
            order+=1
        end
        accessories[#accessories+1]={id=item.id,kind=info[1],layer=layered,order=order,puff=0}
        return true
    end
    local vectors={"Position","Rotation","Scale"}
    function core.cleanBase(raw)
        if type(raw)~="table" or not allowedFields(raw,{assets=true,scales=true,colors=true,accessories=true,staticFace=true,headShape=true})
            or type(raw.staticFace)~="boolean" or not dense(raw.accessories,40) then return nil end
        local base={assets={},scales={},colors={},accessories={},staticFace=raw.staticFace}
        for _,group in ipairs({{"assets",core.assetFields},{"scales",core.scaleFields},{"colors",core.bodyFields}}) do
            local key,names=group[1],group[2]
            if type(raw[key])~="table" then return nil end
            for name in pairs(raw[key]) do if not table.find(names,name) then return nil end end
            for _,name in ipairs(names) do
                local value=raw[key][name]
                if key=="assets" and value~=0 and not id(value) then return nil end
                if key=="scales" and not numeric(value,0,4) then return nil end
                if key=="colors" and not hex(value) then return nil end
                base[key][name]=key=="colors" and string.upper(value) or value
            end
        end
        if raw.headShape~=nil then
            if type(raw.headShape)~="string" or #raw.headShape>96 or not raw.headShape:match("^[%w_ %-]*$") then return nil end
            base.headShape=raw.headShape
        end
        local seen={}
        for i,a in ipairs(raw.accessories) do
            if type(a)~="table" or not allowedFields(a,{id=true,kind=true,layer=true,order=true,puff=true,Position=true,Rotation=true,Scale=true})
                or not id(a.id) or seen[a.id] or not accessoryKinds[a.kind] or type(a.layer)~="boolean"
                or not numeric(a.order,-1000,1000) or a.order%1~=0 or not numeric(a.puff,-1,1) then return nil end
            seen[a.id]=true
            local entry=table.clone(a)
            for _,key in ipairs(vectors) do
                local v=a[key]
                if v~=nil then
                    if not dense(v,3) or #v~=3 then return nil end
                    for _,n in ipairs(v) do if not numeric(n,key=="Scale" and 0 or -360,360) then return nil end end
                    entry[key]=table.clone(v)
                end
            end
            base.accessories[i]=entry
        end
        return base
    end
    function core.captureBase(desc)
        local base={assets={},scales={},colors={},accessories={},staticFace=desc.StaticFacialAnimation}
        for _,name in ipairs(core.assetFields) do base.assets[name]=desc[name] end
        for _,name in ipairs(core.scaleFields) do base.scales[name]=desc[name] end
        for _,name in ipairs(core.bodyFields) do base.colors[name]=desc[name]:ToHex() end
        local byID={}
        for i,item in ipairs(desc:GetAccessories(true)) do
            local entry={id=item.AssetId,kind=item.AccessoryType.Name,layer=item.IsLayered==true,order=item.Order or 0,puff=item.Puffiness or 0}
            base.accessories[i]=entry;byID[entry.id]=entry
        end
        for _,child in ipairs(desc:GetChildren()) do
            if child:IsA("AccessoryDescription") then
                local entry=byID[child.AssetId]
                if not entry or child.Instance then return nil end
                for _,key in ipairs(vectors) do
                    local v=child[key]
                    if v then entry[key]={v.X,v.Y,v.Z} end
                end
            elseif child:IsA("BodyPartDescription") then
                if child.Instance then return nil end
                if child.BodyPart==Enum.BodyPart.Head and child.HeadShape~="" then base.headShape=child.HeadShape end
            end
        end
        return core.cleanBase(base)
    end
    function core.installBase(desc,base)
        for _,key in ipairs({"assets","scales"}) do for name,value in pairs(base[key]) do desc[name]=value end end
        for name,value in pairs(base.colors) do desc[name]=Color3.fromHex(value) end
        desc.StaticFacialAnimation=base.staticFace
        local accessories={}
        local byID={}
        for i,entry in ipairs(base.accessories) do
            accessories[i]={AssetId=entry.id,AccessoryType=Enum.AccessoryType[entry.kind],IsLayered=entry.layer,
                Order=entry.layer and entry.order or nil,Puffiness=entry.layer and entry.puff or nil}
            byID[entry.id]=entry
        end
        desc:SetAccessories(accessories,true)
        core.applyAccessoryFit(desc,base,byID)
    end
    function core.applyAccessoryFit(desc,base,byID)
        if not byID then
            byID={}
            for _,entry in ipairs(base.accessories) do byID[entry.id]=entry end
        end
        for _,child in ipairs(desc:GetChildren()) do
            if base.headShape and child:IsA("BodyPartDescription") and child.BodyPart==Enum.BodyPart.Head then child.HeadShape=base.headShape end
            local entry=child:IsA("AccessoryDescription") and byID[child.AssetId]
            if entry then for _,key in ipairs(vectors) do
                if entry[key] then child[key]=Vector3.new(table.unpack(entry[key])) end
            end end
        end
    end
    core.widgetNames={"fps","clock","graphics","quality","effects","arena"}
    function core.widgetDefaults(index,profile)
        return {on=index==1 or index==3 or index==2 and profile.hudTime,pinned=false,color="F6F4EE",alpha=.32,scale=1,
            x=profile.hudX,y=math.min(.9,profile.hudY+(index-1)*.075),px=profile.hudPortraitX,py=math.min(.9,profile.hudPortraitY+(index-1)*.06)}
    end
    local function cleanWidgets(raw)
        if type(raw)~="table" then return nil end
        local result={}
        for name,w in pairs(raw) do
            if not table.find(core.widgetNames,name) or type(w)~="table"
                or not allowedFields(w,{on=true,pinned=true,x=true,y=true,px=true,py=true,color=true,alpha=true,scale=true})
                or type(w.on)~="boolean" or type(w.pinned)~="boolean" or not hex(w.color)
                or not numeric(w.alpha,0,.9) or not numeric(w.scale,.7,1.6) then return nil end
            for _,k in ipairs({"x","y","px","py"}) do if not numeric(w[k],0,1) then return nil end end
            result[name]=table.clone(w)
        end
        return result
    end
    function core.cleanLook(data)
        if type(data)~="table" or not allowedFields(data,{items=true,colors=true,rig=true,base=true}) then return nil end
        if not dense(data.items,18) or (data.rig~="R6" and data.rig~="R15") then return nil end
        local result = {rig=data.rig,items={},colors={}}
        if data.base~=nil then
            result.base=core.cleanBase(data.base)
            if not result.base then return nil end
            if data.rig=="R6" then for _,a in ipairs(result.base.accessories) do if a.layer then return nil end end end
        end
        local seen,slots = {},{}
        for _,item in ipairs(data.items) do
            if type(item)~="table" or not allowedFields(item,{id=true,kind=true}) or not id(item.id)
                or type(item.kind)~="string" or not core.types[item.kind] or seen[item.id] then return nil end
            local info=wearable[item.kind]
            if data.rig=="R6" and info and info[2] then return nil end
            local limit=info and (info[3] or 3) or 1
            slots[item.kind]=(slots[item.kind] or 0)+1
            if slots[item.kind]>limit then return nil end
            seen[item.id]=true
            result.items[#result.items+1] = {id=item.id,kind=item.kind}
        end
        if type(data.colors)~="table" then return nil end
        for field,value in pairs(data.colors) do
            if not table.find(bodyFields,field) or not hex(value) then return nil end
            result.colors[field] = string.upper(value)
        end
        -- Legacy deltas replace singleton slots. The complete snapshot can hold
        -- several pieces in one slot and is always what we save or share.
        if result.base and not core.cleanBase(core.resolveLook(result).base) then return nil end
        return result
    end
    function core.newProfile()
        local out = table.clone(defaults)
        out.favorites = {"visuals","vizualspp","avatarstudio","performance"}
        out.clips = {}
        out.quick = {}
        out.widgets = {}
        out.looks = {}
        return out
    end
    function core.cleanProfile(raw)
        if type(raw)~="table" then return nil end
        local out = core.newProfile()
        for k,v in pairs(raw) do
            local accepted = enums[k] or ranges[k] or defaults[k]~=nil or k=="favorites" or k=="looks" or k=="widgets" or k=="clips" or k=="quick"
            if not accepted then return nil end
            if enums[k] then
                if not table.find(enums[k],v) then return nil end
                out[k]=v
            elseif ranges[k] then
                if not numeric(v,ranges[k][1],ranges[k][2]) then return nil end
                out[k]=v
            elseif k=="accent" or k=="secondary" then
                if not hex(v) then return nil end
                out[k]=string.upper(v)
            elseif k=="favorites" then
                if not dense(v,6) then return nil end
                out[k]={}
                for _,command in ipairs(v) do
                    if not table.find(core.commands,command) or table.find(out[k],command) then return nil end
                    out[k][#out[k]+1]=command
                end
            elseif k=="clips" then
                if not dense(v,12) then return nil end
                for _,value in ipairs(v) do
                    if not id(value) or table.find(out.clips,value) then return nil end
                    out.clips[#out.clips+1]=value
                end
            elseif k=="quick" then
                if not dense(v,3) then return nil end
                for _,entry in ipairs(v) do
                    if type(entry)~="table" or not allowedFields(entry,{name=true,quality=true,motion=true,wallpaper=true,mode=true})
                        or type(entry.name)~="string" or #entry.name==0 or #entry.name>48 or not utf8.len(entry.name) then return nil end
                    for _,key in ipairs({"quality","motion","wallpaper","mode"}) do
                        if not table.find(enums[key],entry[key]) then return nil end
                    end
                    out.quick[#out.quick+1]=table.clone(entry)
                end
            elseif k=="widgets" then
                out.widgets=cleanWidgets(v)
                if not out.widgets then return nil end
            elseif k=="looks" then
                if not dense(v,8) then return nil end
                for i,record in ipairs(v) do
                    if type(record)~="table" or not allowedFields(record,{name=true,star=true,look=true}) or type(record.name)~="string"
                        or #record.name<1 or #record.name>72 or not utf8.len(record.name) or type(record.star)~="boolean" then return nil end
                    local look=core.cleanLook(record.look)
                    if not look then return nil end
                    out.looks[i]={name=record.name,star=record.star,look=look}
                end
            elseif type(v)=="boolean" and type(defaults[k])=="boolean" then
                out[k]=v
            else
                return nil
            end
        end
        return out
    end
    function core.geometry(mode, width, height, desiredW, desiredH)
        width=numeric(width,1,1e6) and width or 800
        height=numeric(height,1,1e6) and height or 360
        local usableW,usableH=math.max(1,width-16),math.max(1,height-12)
        local portrait=height>width
        local aimW=numeric(desiredW,1,1600) and desiredW or (portrait and defaults.portraitWidth or defaults.width)
        local aimH=numeric(desiredH,1,1100) and desiredH or (portrait and defaults.portraitHeight or defaults.height)
        if mode=="Micro" then aimW,aimH=56,56
        elseif mode=="Mini" then aimW,aimH=480,118
        elseif mode=="Compact" then aimW,aimH=565,405
        elseif mode=="Ultra Expanded" then aimW,aimH=usableW,usableH
        elseif mode=="Normal" then aimW,aimH=950,515 end
        local w,h=math.min(usableW,math.max(1,aimW)),math.min(usableH,math.max(1,aimH))
        return math.floor(w),math.floor(h),mode=="Compact" or w<570
    end
    function core.place(width,height,w,h,x,y,dock)
        local x0,y0 = math.min(w/2,width/2),math.min(h/2,height/2)
        local x1,y1 = math.max(x0,width-x0),math.max(y0,height-y0)
        return dock=="left" and x0 or dock=="right" and x1 or math.clamp(width*x,x0,x1),
            dock=="top" and y0 or math.clamp(height*y,y0,y1)
    end
    local partitions = {
        THEME={theme=true,accent=true,secondary=true,font=true,transparent=true,hologram=true,season=true,wallpaper=true,wallSpeed=true,seasonDensity=true,radius=true},
        HUD={widgets=true,hud=true,hudX=true,hudY=true,hudPortraitX=true,hudPortraitY=true,hudSize=true,hudTime=true},
        UI={theme=true,accent=true,secondary=true,font=true,transparent=true,hologram=true,season=true,wallpaper=true,
            autoFold=true,wallSpeed=true,seasonDensity=true,quality=true,motion=true,mode=true,dock=true,scale=true,radius=true,density=true,width=true,height=true,portraitWidth=true,portraitHeight=true,
            portraitX=true,portraitY=true,landscapeX=true,landscapeY=true,favorites=true,mute=true,volume=true,intro=true},
    }
    function core.partition(kind,state)
        local result = {}
        for k in pairs(partitions[kind] or {}) do result[k]=state[k] end
        return result
    end
    function core.safeJSON(text,limit)
        if type(text)~="string" or #text>limit then return false end
        local depth, quoted, escaped=0,false,false
        for i=1,#text do
            local byte=string.byte(text,i)
            if quoted then
                if escaped then escaped=false
                elseif byte==92 then escaped=true
                elseif byte==34 then quoted=false end
            elseif byte==34 then quoted=true
            elseif byte==91 or byte==123 then
                depth+=1
                if depth>10 then return false end
            elseif byte==93 or byte==125 then
                depth-=1
                if depth<0 then return false end
            end
        end
        return depth==0 and not quoted
    end
    function core.readCode(http,expected,code)
        if type(code)~="string" or #code>8192 then return nil,"Длина кода" end
        local version,kind,signature,body=code:match("^TIMKA/([12])/([A-Z]+)/(%x+)/(.+)$")
        if not signature or (version=="2" and kind~="AVATAR") or kind~=expected or #signature~=8 or signature~=core.checksum(body) then return nil,"Тип, версия или контрольная сумма" end
        if not core.safeJSON(body,8192) then return nil,"Превышена глубина JSON" end
        local ok,raw=pcall(http.JSONDecode,http,body)
        if not ok or type(raw)~="table" then return nil,"JSON" end
        if kind=="AVATAR" then
            local look=core.cleanLook(raw)
            if not look or (look.base~=nil)~=(version=="2") then return nil,"Недопустимый образ" end
            return look
        end
        local fields=partitions[kind]
        if not fields or not allowedFields(raw,fields) or not next(raw) then return nil,"Недопустимые поля" end
        local checked=core.cleanProfile(raw)
        if not checked then return nil,"Недопустимые значения" end
        for name in pairs(raw) do raw[name]=checked[name] end
        return raw
    end
    function core.checksum(text)
        local a,b=1,0
        for index=1,#text do
            a=(a+string.byte(text,index))%65521
            b=(b+a)%65521
        end
        return ("%08x"):format(b*65536+a)
    end
    function core.writeCode(http,kind,data)
        if kind=="AVATAR" then
            local checked=core.cleanLook(data)
            if not checked then return nil end
            data=checked.base and core.resolveLook(checked) or checked
        end
        local body=http:JSONEncode(data)
        if #body>8100 then return nil end
        return (kind=="AVATAR" and data.base and "TIMKA/2/" or "TIMKA/1/")..kind.."/"..core.checksum(body).."/"..body
    end
    function core.log(buffer, message)
        if #buffer==32 then table.remove(buffer,1) end
        buffer[#buffer+1]=message
    end
    return core
end

-- Separate capability and DataStore for this edition. The base settings protocol is untouched.
]===========]},
    {name="ultraStorage", source=[===========[
function Bundle.ultraStorage(core)
    local storage=game:GetService("ReplicatedStorage")
    local players=game:GetService("Players")
    local data=game:GetService("DataStoreService")
    local http=game:GetService("HttpService")
    local studio=game:GetService("RunService"):IsStudio()
    if storage:FindFirstChild("TimkaUltraProfilesV1") then return end
    local ok,store=pcall(data.GetDataStore,data,studio and "TimkaUltraMaxStudioV1" or "TimkaUltraMaxV1")
    if not ok then return end
    local remote=Instance.new("RemoteEvent")
    remote.Name="TimkaUltraProfilesV1"
    remote:SetAttribute("Schema",1)
    remote:SetAttribute("UltraProfileFormat",2)
    local sessions={}
    local function legacySupportsLooks(profile)
        for _,record in ipairs(profile.looks) do
            if record.look.base then return false end
            local kinds={}
            for _,item in ipairs(record.look.items) do
                local kind=item.kind
                if kinds[kind] or kind=="EyebrowAccessory" or kind=="EyelashAccessory" then return false end
                kinds[kind]=true
            end
        end
        return true
    end
    local function forLegacy(profile)
        if not legacySupportsLooks(profile) then return nil end
        local result=table.clone(profile)
        for _,key in ipairs({"quick","clips","widgets","wallSpeed","seasonDensity","autoFold"}) do result[key]=nil end
        return result
    end
    local function forV2(profile)
        for _,record in ipairs(profile.looks) do
            if record.look.base then record.look=core.resolveLook(record.look) end
        end
        return profile
    end
    remote.OnServerEvent:Connect(function(player,verb,request,revision,text,format)
        if (verb~="get" and verb~="put") or not core.validID(request) then return end
        local legacy=format==nil or format==1
        if not legacy and format~=2 then remote:FireClient(player,request,"unsupported_format");return end
        if verb=="put" and (type(text)~="string" or #text>98304 or type(revision)~="number" or revision<0 or revision%1~=0 or revision>1e8) then
            remote:FireClient(player,request,"invalid")
            return
        end
        local now=os.clock()
        local session=sessions[player] or {next=0}
        sessions[player]=session
        if session.busy then
            -- Never leave the client waiting for an acknowledgement that will not arrive.
            remote:FireClient(player,request,"busy",math.max(.75,session.next-now))
            return
        end
        if now<session.next then
            remote:FireClient(player,request,"rate_limited",math.max(.15,session.next-now))
            return
        end
        session.next=now+(verb=="put" and 4 or 2)
        local profile
        if verb=="put" then
            if not core.safeJSON(text,98304) then remote:FireClient(player,request,"invalid");return end
            local decoded,raw=pcall(http.JSONDecode,http,text)
            profile=decoded and core.cleanProfile(raw)
            if not profile then remote:FireClient(player,request,"invalid");return end
            if legacy then
                profile=forLegacy(profile)
                if not profile then remote:FireClient(player,request,"requires_avatar_v2");return end
            else
                profile=forV2(profile)
            end
        end
        session.busy=true
        local key="p"..player.UserId
        local status,result
        local refusedLegacy=false
        if verb=="get" then
            status,result=pcall(store.GetAsync,store,key)
        else
            status,result=pcall(store.UpdateAsync,store,key,function(current)
                local previous=type(current)=="table" and current.revision or 0
                refusedLegacy=false
                if legacy and type(current)=="table" then
                    local currentProfile=core.cleanProfile(current.profile)
                    if current.format==2 or not currentProfile or not legacySupportsLooks(currentProfile) then
                        refusedLegacy=true;return nil
                    end
                end
                if previous~=revision then return nil end
                return {revision=revision+1,format=legacy and 1 or 2,profile=profile}
            end)
        end
        session.busy=false
        if sessions[player]~=session or player.Parent~=players then return end
        if not status then remote:FireClient(player,request,"unavailable");return end
        if verb=="put" and not result then
            remote:FireClient(player,request,refusedLegacy and "requires_avatar_v2" or "conflict");return
        end
        if verb=="get" and result==nil then remote:FireClient(player,request,"empty",0);return end
        local version=type(result)=="table" and result.revision
        local value=type(result)=="table" and core.cleanProfile(result.profile)
        if type(version)~="number" or version<0 or version%1~=0 or version>1e8 or not value then
            remote:FireClient(player,request,"invalid")
            return
        end
        if legacy then value=forLegacy(value) else value=forV2(value) end
        if not value then remote:FireClient(player,request,"requires_avatar_v2");return end
        remote:FireClient(player,request,verb=="put" and "saved" or "profile",version,http:JSONEncode(value))
    end)
    players.PlayerRemoving:Connect(function(player) sessions[player]=nil end)
    remote.Parent=storage
end

-- Replaces overlapping transitions per property. Disjoint tweens can still run concurrently.
]===========]},
    {name="ultraTweens", source=[===========[
function Bundle.ultraTweens(c)
    local byObject={}
    local pending=0
    local manager={}
    local function remove(record, cancel)
        if not record.active then return end
        record.active=false
        pending-=1
        record.done:Disconnect()
        record.destroyed:Disconnect()
        for _,key in ipairs(record.keys) do
            if record.slots[key]==record then record.slots[key]=nil end
        end
        if not next(record.slots) and byObject[record.object]==record.slots then byObject[record.object]=nil end
        if cancel then record.animation:Cancel() end
        record.animation:Destroy()
    end
    function manager.play(object,time,values,style,direction)
        local slots=byObject[object] or {}
        for key in pairs(values) do if slots[key] then remove(slots[key],true) end end
        local speed=c.motion()
        if speed=="Instant" or pending>=96 then
            for key,value in pairs(values) do object[key]=value end
            return {Cancel=function()end}
        end
        local animation=c.service:Create(object,TweenInfo.new(time*(speed=="Fast" and .65 or speed=="Smooth" and 1.25 or 1),style,direction),values)
        local record={active=true,object=object,slots=slots,keys={},animation=animation}
        byObject[object]=slots
        for key in pairs(values) do slots[key]=record;record.keys[#record.keys+1]=key end
        pending+=1
        record.done=animation.Completed:Connect(function()remove(record,false)end)
        record.destroyed=object.Destroying:Connect(function()remove(record,true)end)
        animation:Play()
        return {Cancel=function()remove(record,true)end}
    end
    function manager.count() return pending end
    function manager.clear()
        while next(byObject) do
            local _,slots=next(byObject)
            local _,record=next(slots)
            remove(record,true)
        end
    end
    return manager
end

-- Public Roblox catalog snapshot. The client reconfirms each page before enabling try-on.
]===========]},
    {name="ultraCatalogIndex", source=[===========[
function Bundle.ultraCatalogIndex()
    return {
        {376527500,"FaceAccessory","Orange Shades"},
        {18112476810,"NeckAccessory","User Ads Backstage Pass"},
        {119934643965525,"ShoulderAccessory","Starwisp"},
        {16290585600,"FrontAccessory","Earbuds"},
        {122679841619004,"BackAccessory","Key of Infinite Wonders"},
        {93448468211775,"WaistAccessory"," absorbent matching blue"},
        {79730315899945,"JacketAccessory","Jacket"},
        {105762871412830,"ShirtAccessory","✅ Shirt"},
        {18423498823,"SweaterAccessory","Sweater"},
        {75282985905560,"PantsAccessory","Pants"},
        {14672948886,"PantsAccessory","Shoes"},
        {14684287956,"DressSkirtAccessory","👗 Dress 👗"},
        {133065122715540,"ShortsAccessory","Shorts"},
        {79246567419262,"JacketAccessory","Classic Silver Luxury Watch"},
        {70589979057853,"PantsAccessory","✅ Blue"},
        {110910948229324,"ShirtAccessory","✅ Gold"},
        {80763486814683,"PantsAccessory","✅ Black"},
        {128622639915870,"Hat","Gold"},
        {125654140966022,"BackAccessory","Cyber Neon HMR Ring Back"},
        {123034377800010,"FaceAccessory","Left Ice Cluster "},
        {376526673,"FaceAccessory","Stylish Aviators"},
        {18112503797,"NeckAccessory","Living Art: User Ads"},
        {150381051,"ShoulderAccessory","Spring Fairy"},
        {86404483074277,"FrontAccessory","V2.0 Christmas Lights (Colored)"},
        {128200448259580,"BackAccessory","Jumanji: Open World Mouse Finbar's Backpack "},
        {90151514169216,"WaistAccessory","Black Hanging Y2K Waist Suspender 1.0"},
        {120305211674586,"JacketAccessory","Jacket"},
        {76026283576549,"ShirtAccessory","shirt"},
        {14953126293,"SweaterAccessory","Sweater"},
        {139763292663915,"PantsAccessory","Pants"},
        {14672953536,"PantsAccessory","Shoes"},
        {14684291449,"DressSkirtAccessory","👗 Dress 👗"},
        {132773090981490,"ShortsAccessory","Shorts"},
        {127189956586914,"PantsAccessory","Classic Blue Denim Overalls"},
        {71717795338978,"PantsAccessory","Blue"},
        {76715385882910,"JacketAccessory","Gold"},
        {92436351397772,"PantsAccessory","Black"},
        {127832599101390,"FaceAccessory","gold"},
        {77877880308193,"Hat","Studded Black green Cyber Goth Gas Mask"},
        {138306222989818,"Hat","Ice Frozen Fox Kemono Head (Star Eyes)"},
        {121730727020320,"FaceAccessory","Sleek Sunglasses"},
        {376527115,"NeckAccessory","Jade Necklace with Shell Pendant"},
        {82506262177515,"ShoulderAccessory","Girl Avatar Bundle Shoulder"},
        {140217304136945,"FrontAccessory","🦌 Christmas Reindeer"},
        {71409823493730,"BackAccessory","Silver Block"},
        {87470074178066,"WaistAccessory","♡ baby fawn tail bambi deer choco brown"},
        {131356828467780,"JacketAccessory","Jacket"},
        {18873288651,"ShirtAccessory","Shirt"},
        {17361661089,"SweaterAccessory","sweater"},
        {112417238340687,"PantsAccessory"," PANTS"},
        {134627494041787,"PantsAccessory","Shoes"},
        {14684334637,"DressSkirtAccessory","👗 Dress 👗"},
        {73689043949164,"ShortsAccessory","Shorts"},
        {15644711754,"ShirtAccessory","Holdable Dual Bomb - Classic Brickbattle"},
        {115241753099764,"DressSkirtAccessory","Blue"},
        {102885679494886,"PantsAccessory","✅ Gold"},
        {92419695469046,"PantsAccessory","Black"},
        {73504218743226,"Hat","gold"},
        {14067692052,"Hat","Cyber Blue Hood"},
        {113447052954108,"ShoulderAccessory","Iced Out Luxury Designer Rich Watch"},
        {118308788444510,"FaceAccessory","Cute Cookie Bite"},
        {107016726530712,"NeckAccessory","Roblox Learn Heart Necklace"},
        {113259026648744,"ShoulderAccessory","Boy Avatar Shoulder"},
        {97956435042472,"FrontAccessory","earbuds + ipod bunii"},
        {126467859383648,"BackAccessory","Gretel's Retribution"},
        {129654807973329,"WaistAccessory","Holdable Dual Karambit - Darkheart Black Void"},
        {139459264739766,"JacketAccessory","Jacket"},
        {132808046495418,"ShirtAccessory","✅ Shirt"},
        {84030687872089,"SweaterAccessory","Sweater"},
        {87117382976558,"PantsAccessory","Pants"},
        {96151629817391,"PantsAccessory","Shoes"},
        {86040033002206,"DressSkirtAccessory","Dress"},
        {82982997976301,"ShortsAccessory","Shorts"},
        {134570426221858,"PantsAccessory","Classic Green Denim Overalls"},
        {133139016167694,"ShirtAccessory","✅ Blue"},
        {132826218450417,"JacketAccessory","[👑KING👑] Gold Suit"},
        {120952231591851,"JacketAccessory","✅ Black"},
        {80139046158947,"Hat","Gold"},
        {103109032949565,"Hat","Black Cyber Elf Ears"},
        {120140193295012,"Hat","Ice Crown"},
        {131614997647252,"FaceAccessory","Seraph Wings"},
        {70628516537542,"NeckAccessory","Christmas"},
        {78708503573594,"ShoulderAccessory","Christmas Santa Bag"},
        {3756389957,"FrontAccessory","Cursed Flames"},
        {134701030137552,"BackAccessory","Epic Ink Aura"},
        {18670125985,"WaistAccessory","Elite Suspender Waist Straps V3 Silver"},
        {93388501891363,"JacketAccessory","Jacket"},
        {75001421614807,"ShirtAccessory","Shirt"},
        {17361644360,"SweaterAccessory","sweater"},
        {124850482874470,"PantsAccessory","Pants"},
        {105554187311750,"PantsAccessory","Shoes"},
        {99042670046611,"DressSkirtAccessory","Dress"},
        {12161501315,"ShortsAccessory","✅ Shorts"},
        {134267229069194,"SweaterAccessory","Black Classic Sweater"},
        {131769523233704,"TShirtAccessory","✅ Blue"},
        {127817873394509,"PantsAccessory","✅ Gold"},
        {88305103859479,"JacketAccessory","Black"},
        {108275518718205,"Hat","✅ Gold"},
        {126260658556002,"BackAccessory","Cyber Titan Turbine Jetpack Red"},
        {15163021318,"BackAccessory","Ice Viking Shield"},
        {86314641248471,"FaceAccessory","anime glasses"},
        {113936189730604,"NeckAccessory","Black Tactical Neck Gaiter Face Mask"},
        {77947662255350,"ShoulderAccessory","Boy Avatar Bundle Shoulder"},
        {110427246937459,"FrontAccessory","Winter Christmas Plaid Scarf [3.0]"},
        {123722472060201,"BackAccessory","Epic Ink Aura Light Pink"},
        {13547427878,"WaistAccessory","Cat Tail"},
        {12734133101,"JacketAccessory","Jacket"},
        {129963117482349,"ShirtAccessory","Shirt 👕"},
        {17410700006,"SweaterAccessory","sweater"},
        {13683613133,"PantsAccessory","🧶 Pants 🧶"},
        {132058123911115,"PantsAccessory","Shoes"},
        {126618505232944,"DressSkirtAccessory","Dress"},
        {118498578085745,"ShortsAccessory","Red distressed torn denim Jorts shorts"},
        {125538831014781,"DressSkirtAccessory","Maid Dress Cute Anime Classic Ruffle Emo Black"},
        {118863622457539,"PantsAccessory","💯 Blue"},
        {101645356485171,"JacketAccessory","Gold Blocky Suit w/ Tie"},
        {78382441586730,"ShirtAccessory","✅ Black"},
        {116149044671057,"Hat","Gold"},
        {72936380013383,"Hat","Mecha Rodent Cyber Helm| Slate Blue & Coral"},
        {120548368132339,"Hat","[EMISSIVE/GLOWING] Ice Crown"},
        {136457733167605,"FaceAccessory","Black Shades"},
        {104446747191536,"NeckAccessory","3.0 Plaid Scarf Brown Snow Cozy Striped Knit Warm"},
        {74450601740888,"ShoulderAccessory","Oldschool Animation Pack Shoulder"},
        {117586346317406,"FrontAccessory","cozy cute winter fluffy deer fawn flowy dress"},
        {101307895599479,"BackAccessory","The Cat in the Hat Narwhal Backpack "},
        {84629336575689,"WaistAccessory","RIVALS Keyrambit"},
        {119374617159521,"JacketAccessory","Jacket"},
        {90841630279607,"ShirtAccessory","Shirt 🦄"},
        {17680135838,"SweaterAccessory","Sweater"},
        {13683625075,"PantsAccessory","🧶 Pants 🧶"},
        {14673094527,"PantsAccessory","Shoes "},
        {116001514801094,"DressSkirtAccessory","Dress"},
        {135168322016429,"ShortsAccessory","Y2K Active Shorts (Grey Camo)"},
        {79151309457181,"PantsAccessory","Blue Classic Jeans"},
        {96862158949431,"ShirtAccessory","Blue"},
        {18727388079,"ShirtAccessory","Y2K ☆ Gold Party Top"},
        {127366671446472,"PantsAccessory","Black"},
        {78341225228159,"Hat","Gold"},
        {8716143051,"Hat","Black Cyber Jester"},
        {137516073712399,"FrontAccessory","3.0 Crystallized Ice Front Jewelry in White"},
        {70671047184136,"FaceAccessory","Deal With It Meme Pixel Sunglasses"},
        {109351405808922,"NeckAccessory","[BEST] Cartoony GTA 6 Chain"},
        {79802642771513,"ShoulderAccessory","Girl Emo Avatar"},
        {140451367560592,"FrontAccessory","Christmas"},
        {192557913,"BackAccessory","Sparkling Angel Wings"},
        {18154390923,"WaistAccessory","Elite Suspender Waist Straps"},
        {117803731463357,"JacketAccessory","Jacket"},
        {18873373969,"ShirtAccessory","Shirt"},
        {14905998934,"SweaterAccessory","✅ sweater"},
        {13683599572,"PantsAccessory","🧶 Pants 🧶"},
        {72859783247314,"PantsAccessory","Shoes"},
        {15254396896,"DressSkirtAccessory","✅ Dress"},
        {9513234743,"ShortsAccessory","Shorts"},
        {130216776107410,"PantsAccessory","Classic Platform Peep Toe High Heels in Zebra"},
        {134238057885805,"TShirtAccessory","✅ blue"},
        {119148669252943,"PantsAccessory","[👑KING👑] GOLD pants"},
        {134020630557224,"DressSkirtAccessory","✅ Black"},
        {84640411550779,"FaceAccessory","gold"},
        {95465546850682,"WaistAccessory","Cyber Demon (RED) - Glowing Red Belt Tail Aura"},
        {96269087923937,"Hat","Ice Blue Nightfall Valk"},
        {86580378204047,"FaceAccessory","۶ৎ kawaii doll 3d eyes with lashes"},
        {71781751654902,"NeckAccessory","Christmas 🎄"},
        {80860190568906,"ShoulderAccessory","Christmas Boy Avatar"},
        {111865883962618,"FrontAccessory","┊♰ ꒱ cozy off shoulder winter dress 3.0 ꒰plaid꒱"},
        {117267057946484,"BackAccessory","Heart Confetti (Pink)"},
        {77651599453951,"WaistAccessory","Halloween Music Emote Pack 🎃 Forsaken"},
        {126648584759699,"JacketAccessory","Jacket"},
        {100992912978132,"ShirtAccessory","Shirt"},
        {16792363101,"SweaterAccessory","Sweater"},
        {134820851507580,"PantsAccessory","Y2K Zebra Baggy Cargo Pants"},
        {84922274436638,"PantsAccessory","Shoes"},
        {102458077787420,"DressSkirtAccessory","Dress"},
        {16313365373,"ShortsAccessory","Shorts"},
        {120392626371736,"SweaterAccessory","St. Louis Blues NHL Winter Classic Jersey"},
        {115157121616040,"PantsAccessory","✅ Blue"},
        {79203285825093,"PantsAccessory","GOLD"},
        {114301777775346,"ShortsAccessory","Black"},
        {95121678442715,"ShoulderAccessory","Gold"},
        {134098879368562,"ShoulderAccessory","Left Cyber Wasp Pauldron (Inferno)"},
        {135335415752011,"Hat","Ice Cube (Transparent Addon)"},
        {99390056782510,"FaceAccessory","Christmas"},
        {95759058631463,"NeckAccessory","Christmas Cape"},
        {91869215484913,"ShoulderAccessory","Galaxy"},
        {135553105897768,"FrontAccessory","Pink Scarf 3.0"},
        {97606430674586,"BackAccessory","Frozen Moon Sword"},
        {97751191098023,"WaistAccessory","Black Goth Grunge White Skull Chained Rope Belt"},
        {16313276670,"JacketAccessory","Jacket"},
        {81640854910120,"ShirtAccessory","Shirt 🦄"},
        {18993330845,"SweaterAccessory","sweater"},
        {105640494999535,"PantsAccessory","pants"},
        {108858007069600,"PantsAccessory","Shoes"},
        {103838193736907,"DressSkirtAccessory","dress"},
        {108293217897916,"ShortsAccessory","shorts"},
        {13487299666,"PantsAccessory","Classic Vintage Orange Stripe Bathing Suit"},
        {12697792763,"DressSkirtAccessory","✅ Blue"},
        {125630790183560,"ShirtAccessory","✅ Gold"},
        {120753440990476,"PantsAccessory","✅ Black"},
        {109869957739946,"ShoulderAccessory","Gold"},
        {77966994808486,"BackAccessory","White Cyber Wings"},
        {73150054882314,"BackAccessory","Glowing Ice Blue Angel Eye Wings (Emissive)"},
        {73764714382181,"FaceAccessory","Y2K Star Chain Trendy Low Thin Siren Nerd Glasses"},
        {97014221222474,"NeckAccessory","White Knit Sweater Kawaii Cozy Kitty Winter Cape"},
        {92103900635619,"ShoulderAccessory","Christmas"},
        {100252180048277,"FrontAccessory","cute gothic mini babydoll dress - 3.0 white"},
        {84181171518044,"BackAccessory","Red and Black Angel Wings"},
        {82049174570329,"WaistAccessory","Christmas Santa Sleigh"},
        {139396472625343,"JacketAccessory","jacket"},
        {90912586711752,"ShirtAccessory","shirt"},
        {18995917594,"SweaterAccessory","sweater"},
        {14797332479,"PantsAccessory","🙉 Pants 🙉"},
        {14672986736,"PantsAccessory","Shoes"},
        {98636284724133,"DressSkirtAccessory","Dress"},
        {16313379908,"ShortsAccessory","Shorts"},
        {133099161876249,"JacketAccessory","Blue Classic School Girl Uniform"},
        {87149710047149,"ShirtAccessory","Blue"},
        {112889296777606,"TShirtAccessory","👑GOLD👑"},
        {120499108732981,"JacketAccessory","✅ black"},
        {75830939725190,"Hat","Gold"},
        {101513264710419,"Hat","Chrome Cyber Modern Headphones (Brown&Beige)"},
        {84280980739612,"Hat","Glow Celestial Angel Halo - Ice Blue (Emissive)"},
        {112601868499057,"FaceAccessory","♡ ⋮ Cute Kawaii Emo Nerdy Mustache"},
        {89728916471078,"NeckAccessory","Black Plaid Scarf"},
        {120966019616410,"ShoulderAccessory","[ANIMATED] Devil ↔ Angel Cats Monochrome"},
        {89424103242208,"FrontAccessory","White Shoulder Bag"},
        {116196037834895,"BackAccessory","Santa Sack Bag Christmas Cartoony Gift Backpack"},
        {77412693261562,"WaistAccessory","Black Torn Waist Coat w/ Chains"},
        {105164727131571,"JacketAccessory","Jacket"},
        {18873307129,"ShirtAccessory","Shirt"},
        {124884363480355,"SweaterAccessory","Sweater"},
        {13683558742,"PantsAccessory","🧶 Pants 🧶"},
        {120008438943137,"PantsAccessory","Shoes"},
        {72386329260820,"DressSkirtAccessory","dress"},
        {129770070502060,"ShortsAccessory","Red Street Y2k Cargo Shorts (PBR)"},
        {139578764712138,"PantsAccessory","Classic Brown Jeans"},
        {108762314327429,"PantsAccessory","Blue"},
        {138139790200089,"JacketAccessory","Royal Gold Suit 👑"},
        {76507174411841,"DressSkirtAccessory","✅ Black"},
        {95504726343617,"BackAccessory","✅ Gold"},
        {15725455984,"FaceAccessory","Expanded Blue Cyber Helmet"},
        {126205699533865,"BackAccessory","White Ice Crystal Wings"},
        {136417103367439,"FaceAccessory","black round rectangular tear drop glasses"},
        {129055253489985,"NeckAccessory","cross chain"},
        {81309247621911,"ShoulderAccessory","Christmas"},
        {94728945328718,"FrontAccessory","🦌 Christmas Reindeer"},
        {115241839813934,"BackAccessory","RIVALS Keyper"},
        {104596972505864,"WaistAccessory","Gojo Katana"},
        {111749750218102,"JacketAccessory","JACKET"},
        {125700993363496,"ShirtAccessory","✅ Shirt"},
        {16792360702,"SweaterAccessory","Sweater"},
        {88538688993558,"PantsAccessory","Y2K Pink Line Cropped Track Pants Sneakers"},
        {76683462191076,"PantsAccessory","Shoes"},
        {108569278016153,"DressSkirtAccessory","Dress"},
        {105082252570576,"ShortsAccessory","74 Off Shoulder Cable Knit Shorts (Silver Grey)"},
        {17430508223,"TShirtAccessory","Classic 🔥"},
        {93641671429231,"PantsAccessory","✅ Blue"},
        {121169056546960,"ShirtAccessory","✅Gold"},
        {91945574942647,"ShortsAccessory","Black"},
        {78427058716586,"Hat","gold "},
        {110914481861736,"FaceAccessory","Black Cyber Hanging Chain Glasses"},
        {129318251590934,"Hat","ice out diamond earrings"},
        {77114547635728,"FaceAccessory","Christmas Noob Face 4"},
        {91767714362419,"NeckAccessory","Steampunk Scarf"},
        {72192725971077,"ShoulderAccessory","[ANIMATED] Devil & Angel Wings"},
        {120049173600243,"FrontAccessory","pretty black princess dress"},
        {75293061264300,"BackAccessory","The Cat In The Hat Narwhal Accessory "},
        {94853568970901,"WaistAccessory","cutesy plaid mini skirt white"},
        {134689364598598,"JacketAccessory","Jacket"},
        {77688067454876,"ShirtAccessory","Shirt"},
        {110414835485248,"SweaterAccessory","Sweater"},
        {13683688770,"PantsAccessory","🧶 Pants 🧶"},
        {98983182063160,"PantsAccessory","Shoes"},
        {102211542195302,"DressSkirtAccessory","Dress"},
        {132689567519586,"ShortsAccessory","Peppermint Parade Costume Shorts"},
        {120497162425793,"TShirtAccessory","Classic Black&White Tank Top"},
        {15897272615,"TShirtAccessory","Blue 👕"},
        {122742270627419,"JacketAccessory","Bright Gold Suit 👑"},
        {121385731645299,"PantsAccessory","Black"},
        {122198940640696,"Hat","Gold"},
        {119505019158051,"ShoulderAccessory","♾️ Green Cyber Ninja Armor Left Arm R15"},
        {110411656276728,"ShoulderAccessory","Ice Cube Shoulder pal | TPOT BFB BFDI OSC"},
        {75517793065233,"FaceAccessory","Rockstar Punk Silver Extreme Piercing Set"},
        {124442197389942,"NeckAccessory","Black Headphones Neck"},
        {92403094377615,"ShoulderAccessory","Mai Sakurajima Anime Girl Hug"},
        {96943582076652,"FrontAccessory","silly big belly christmas winter snowman suit"},
        {94668929089708,"BackAccessory","Fallen Moon Sword"},
        {84016972911673,"WaistAccessory","Christmas"},
        {77704684237610,"JacketAccessory","jacket"},
        {119059869998197,"ShirtAccessory","Shirt"},
        {16792356275,"SweaterAccessory","Sweater"},
        {119874103032352,"PantsAccessory","Pants"},
        {76211078934144,"PantsAccessory","Shoes"},
        {107666695510369,"DressSkirtAccessory","Dress"},
        {100239445904391,"ShortsAccessory","shorts"},
        {96019335455396,"ShirtAccessory","Classic Maid Dress Black White Frill Aesthetic"},
        {89061884232240,"SweaterAccessory","Blue"},
        {92626941908361,"TShirtAccessory","👑  GOLD"},
        {105102768829646,"ShirtAccessory","✅ Black"},
        {116682909549279,"Hat","Gold"},
        {115442584048199,"BackAccessory","Molten Cyber Void Sword Held"},
        {125936451649567,"FrontAccessory","DR Mini Bag Ice Blue"},
        {102702422571506,"FaceAccessory","Glasses"},
        {18236318644,"NeckAccessory","Gold Clover Necklace 3.0"},
        {116905687424394,"ShoulderAccessory","Retro Arcade Shoulder Pal"},
        {70851765975616,"FrontAccessory","♡ : christmas"},
        {84177344159695,"BackAccessory","Santa Christmas Single Strap Backpack"},
        {89050372431356,"WaistAccessory","Pink Skirt"},
        {72460417229097,"JacketAccessory","Gingerbread House Icing Jacket"},
        {121238963712216,"ShirtAccessory","Shirt 👕"},
        {16792358586,"SweaterAccessory","Sweater"},
        {81452645271468,"PantsAccessory","Y2K Street Light Wash Faded Baggy Pants"},
        {14673154270,"PantsAccessory","Shoes "},
        {118310700064896,"DressSkirtAccessory","Dress"},
        {106883655106426,"ShortsAccessory","Black Racing Longline Shorts"},
        {127110484638579,"SweaterAccessory","Classic Alt White Sweater"},
        {71720981968375,"ShirtAccessory","Blue"},
        {127208440827892,"TShirtAccessory","✅ Gold"},
        {124744454978711,"JacketAccessory","✅ Black"},
        {70773028829884,"Hat","Gold"},
        {74928214547189,"BackAccessory","Davy Bazooka Cyber Blue"},
        {81986978975099,"FaceAccessory","♡ cute kawaii ice cream scoop eat yummy tweencore"},
        {6239323549,"FaceAccessory","Celebrity Bling"},
        {106945918497904,"NeckAccessory","3.0 Plaid Scarf White Snow Cozy Striped Knit Y2K"},
        {135185992068354,"ShoulderAccessory","Cute White Angel Wings"},
        {119497272557521,"FrontAccessory","[ORIGINAL] GTA VI Physical Disc Case"},
        {120719346999519,"BackAccessory","[ANIMATED] Key of Infinite Wonders"},
        {112638615073421,"WaistAccessory","ARP WaterBlaster 9000"},
        {133929894802622,"JacketAccessory","Jacket"},
        {18873353143,"ShirtAccessory","Shirt"},
        {16792365701,"SweaterAccessory","Sweater"},
        {13683575168,"PantsAccessory","🧶 Pants 🧶"},
        {14673209221,"PantsAccessory","Shoes"},
        {140629400654837,"DressSkirtAccessory","Dress"},
        {135658389243651,"ShortsAccessory","Olive Green Baggy Drawstring Cargo Shorts"},
        {9040114196,"JacketAccessory","Classic Highschool Letterman Jacket"},
        {88034402427134,"TShirtAccessory","✅ Blue"},
        {87343681776530,"PantsAccessory","Gold Flared Pants"},
        {134992595255891,"TShirtAccessory","✅Black✅"},
        {18167623711,"Hat","Gold"},
        {114897818154397,"NeckAccessory","Cyber Goth Cross Necklace (Gold)"},
        {82893115272510,"NeckAccessory","Ice Snowflake Collar - Blue"},
        {18648573074,"FaceAccessory","୨୧: white ribbon eyepatch low / chibi"},
        {96943282159690,"NeckAccessory","gold 67 chain necklace"},
        {123786131640660,"ShoulderAccessory","Girl Cute Avatar"},
        {17135170320,"FrontAccessory","pillow"},
        {128430656691718,"BackAccessory","Y2K Guitar w/ Chain"},
        {140094326801741,"WaistAccessory","Christmas Fluffy Tail with Ornaments"},
        {97872211609701,"JacketAccessory","Jacket"},
        {18873294692,"ShirtAccessory","Shirt"},
        {14960926796,"SweaterAccessory","Sweater ✅ "},
        {121611842270805,"PantsAccessory","pants"},
        {14673224749,"PantsAccessory","Shoes"},
        {109702434840712,"DressSkirtAccessory","Dress"},
        {105141567833652,"ShortsAccessory","shorts"},
        {81229701458959,"PantsAccessory","Classic Platform Peep Toe High Heels in White"},
        {91314688074068,"TShirtAccessory","✅ Blue"},
        {73251013714886,"DressSkirtAccessory","✅🔴Emissive Gold Mini Dress✅🔴"},
        {101668991612585,"DressSkirtAccessory","✅ Black"},
        {15300799946,"NeckAccessory","Gold"},
        {13448172233,"Hat","Cyber Horned Cap"},
        {94316871449184,"BackAccessory","Blue Kawaii Winter Ice Dragon Pal ❄️+ Fairy Addon"},
        {78989566349825,"FaceAccessory","black mustache"},
        {102479973401382,"NeckAccessory","Black Hoodie"},
        {94338100520653,"ShoulderAccessory","Merry Christmas Text"},
        {87681518343235,"FrontAccessory","Cute Bacon Hair Cape"},
        {126911659656733,"BackAccessory","🖤, . black devil wing set"},
        {5861465755,"WaistAccessory","Wheelchair"},
        {14797342723,"JacketAccessory","🙉 Jacket 🙉"},
        {119572205653637,"ShirtAccessory","Shirt 🦄"},
        {17679259154,"SweaterAccessory","Sweater"},
        {103677352681869,"PantsAccessory","☆彡pants👑"},
        {14673229471,"PantsAccessory","Shoes"},
        {139551225605485,"DressSkirtAccessory","Dress"},
        {124873046145163,"ShortsAccessory","Satin Wide Leg Shorts Gold"},
        {85549520415848,"JacketAccessory","Pink Suit - Classic Slender"},
        {117659005131219,"JacketAccessory","Blue"},
        {73334435983864,"PantsAccessory","GOLD"},
        {13702281169,"DressSkirtAccessory","✅ Black"},
        {120457246676458,"BackAccessory","✅  Gold"},
        {134698965886225,"FaceAccessory","Red Cyber Glasses"},
        {99319078105736,"ShoulderAccessory","evil cola w ice (r6)"},
        {15284805647,"FaceAccessory","Glasses"},
        {131878261935376,"NeckAccessory","cute kawaii christmas kitty black scarf"},
        {108194583344331,"ShoulderAccessory","Luffy Gear 5 Aura Haki"},
        {140431830093349,"FrontAccessory","White Gold Cherry Charm Shoulder Bag by Coach"},
        {13935777037,"BackAccessory","huge white angel wings"},
        {100062427122934,"WaistAccessory","Black Waist Coat Tailcoat"},
        {14918224749,"JacketAccessory","🥞 Pancake Cropped Off Shoulder Jacket 🥞"},
        {106321834814793,"ShirtAccessory","Shirt"},
        {17680112811,"SweaterAccessory","Sweater"},
        {115785334192889,"PantsAccessory","Pants"},
        {101052766569662,"DressSkirtAccessory","Dress"},
        {14818700494,"ShortsAccessory","💎 Crystal Shorts Pants 💎"},
        {9040449680,"JacketAccessory","Classic Highschool Letterman Jacket"},
        {85445479097866,"JacketAccessory","✅ Blue"},
        {87123001315910,"ShirtAccessory","✅ Gold"},
        {96060393723364,"PantsAccessory","✅ Black"},
        {17043446994,"FaceAccessory","✅ Gold"},
        {17769000428,"Hat","Slouched Cyber Sigil Cap"},
        {130738799528001,"BackAccessory","Ana | Herrscher of Ice - Adds | HI3"},
        {72551247712306,"FaceAccessory","christmas"},
        {84591356552726,"NeckAccessory","gothic vamp choker & silver layered necklaces 3.0"},
        {108585254211944,"ShoulderAccessory","[Animated] Weirdcore Following Eyes Aura"},
        {131740907052260,"FrontAccessory","Star Wand"},
        {114528447334590,"BackAccessory","Hero Cloak"},
        {138144922163208,"WaistAccessory","[Blush Fashion] Christmas Red Belt Skirt"},
        {12734136173,"JacketAccessory","Jacket"},
        {18873300527,"ShirtAccessory","Shirt"},
        {17680153663,"SweaterAccessory","Sweater"},
        {92216734855380,"PantsAccessory","pants"},
        {14684319534,"DressSkirtAccessory","👗 Dress 👗"},
        {97414888955127,"ShortsAccessory","shorts"},
        {9040022153,"JacketAccessory","Classic Highschool Letterman Jacket"},
        {88870674132743,"JacketAccessory","✅ Blue "},
        {107911019900382,"PantsAccessory","Gold"},
        {133909397626309,"ShortsAccessory","Black"},
        {110079500100759,"ShoulderAccessory","Gold"},
        {82721710596482,"BackAccessory","Lighting Round Cyber Cape"},
        {134641156897536,"Hat","Ice"},
        {18557389382,"FaceAccessory","Thin Rimmed Low Glasses "},
        {118605602423853,"NeckAccessory","Christmas"},
        {115633829152935,"ShoulderAccessory","Black Cat on Shoulder"},
        {100066255826836,"FrontAccessory","♡ cute flowy babydoll dress kawaii white"},
        {99635836147253,"BackAccessory","Angelic White Ascended Champion's Cape"},
        {76492631904808,"WaistAccessory","Enchanted Pixel Netherite Sword And Totem"},
        {81168748634127,"JacketAccessory","Jacket"},
        {96688301888149,"Shirt","Shirt"},
        {73459549289174,"SweaterAccessory","Sweater"},
        {139924038394061,"PantsAccessory","pants"},
        {136987013460273,"DressSkirtAccessory","Dress"},
        {16897478946,"ShortsAccessory","Pink Astral Shorts"},
        {139562921477452,"ShirtAccessory","☆ Classic Black T-shirt Dress"},
        {113838233526482,"DressSkirtAccessory","Blue"},
        {133026690478764,"TShirtAccessory","👑 GOLD👑\n"},
        {77215759960313,"ShortsAccessory","Black"},
        {13448369885,"Hat","Gold"},
        {13789221296,"Hat","⚡ Cyber Fedora ⚡"},
        {105285520188957,"Hat","Crown Ice Crystal "},
        {122082758491029,"FaceAccessory","Black Glasses"},
        {134509324925691,"NeckAccessory","autism chain necklace"},
        {14928353936,"ShoulderAccessory","Wings"},
        {98508441517639,"FrontAccessory","cute gothic babydoll dress 3.0 baby pink"},
        {112416963940858,"BackAccessory","(ANIMATED) Alya cape"},
        {138648784848614,"WaistAccessory","RIVALS Keylisong"},
        {138429217662205,"JacketAccessory","White Worn Distressed Workwear Jacket"},
        {105507390522617,"Shirt","Shirt"},
        {129584486338504,"SweaterAccessory","Sweater"},
        {13683587527,"PantsAccessory","🧶 Pants 🧶"},
        {137006981782248,"DressSkirtAccessory","Dress"},
        {77218641792384,"ShortsAccessory","Button Swim Shorts (Green)"},
        {93486812209002,"SweaterAccessory","Classical Oversized Plain Sweater in Brown"},
        {16068131818,"ShirtAccessory","✅ Blue"},
        {90701466303011,"TShirtAccessory","Gold"},
        {81179639947967,"DressSkirtAccessory","Black"},
        {129345197671039,"Hat","gold"},
        {101645956054478,"BackAccessory","Blue Cyber Chrome Cross Designer Backpack"},
        {100002941563262,"BackAccessory","Bunch of Winter Ice Blue Heart Balloons "},
        {127140356557975,"FaceAccessory","rose"},
        {128196949583926,"NeckAccessory","3.0 Zipper Turtleneck Black Wool Basic Neck Collar"},
        {107798422192878,"ShoulderAccessory","Fairy Wings"},
        {88573890656842,"FrontAccessory","delicate babydoll laced sweet dress pink stripes"},
        {95574708709617,"BackAccessory","(1.0) White Sprayground Shark Backpack"},
        {131049675602420,"WaistAccessory","Hsin - Fluffy Black and White Fox Tail | WuWa"},
        {17248942823,"JacketAccessory","Orange & White Swirling Jacket"},
        {18959810375,"Shirt","SHIRT"},
        {126101516718925,"SweaterAccessory","Sweater"},
        {122273880678986,"PantsAccessory","PANTS"},
        {71337156789158,"DressSkirtAccessory","Dress"},
        {13987975014,"ShortsAccessory","👾 Pixel Sword Shorts Pants 👾"},
        {77095965830879,"ShirtAccessory","Black Classic Corset Top With Purple Bow Ribbon"},
        {74444374783891,"DressSkirtAccessory","Blue"},
        {137334462638081,"PantsAccessory","Gold"},
        {133072637151093,"ShortsAccessory","Black"},
        {121476882163715,"Hat","gold"},
        {11445638552,"BackAccessory","CYBER SWORD"},
        {17859571593,"Hat","FORSAKEN ITrapped Permafrost crown of ice"},
        {96708313304217,"FaceAccessory","♡ gothic laced ribbon mask white"},
        {94868149424444,"NeckAccessory","♡ neapolitan pink brown plaid scarf"},
        {73030365010139,"ShoulderAccessory","Galaxy"},
        {71348833759118,"FrontAccessory","christmas"},
        {86091457138871,"BackAccessory","Christmas Aura Full Body"},
        {91740587724305,"WaistAccessory","Tail"},
        {99666232980890,"JacketAccessory","jacket"},
        {1053954069,"Shirt","Shirt "},
        {117152440834928,"SweaterAccessory","Sweater"},
        {13363991709,"PantsAccessory","🍊 Pants 🍊"},
        {110905740749639,"DressSkirtAccessory","Dress"},
        {130522247324238,"ShortsAccessory","Military Shorts | Camo | Jungle A"},
        {100929434613290,"ShirtAccessory","Fluo Purple Classic Polo Shirt"},
        {129911261433189,"DressSkirtAccessory","Blue"},
        {18483342634,"PantsAccessory","[👑KING👑] GOLD pants\n"},
        {84014954500220,"DressSkirtAccessory","✅ Black"},
        {121432731790287,"Hat","Gold"},
        {78647715703205,"Hat","Cyber Butterfly Blue Beanie"},
        {13203573747,"FrontAccessory","Luxury Fashion Tote in Ice"},
        {72228496847961,"FaceAccessory","Blood stained cracked glasses"},
        {113377651652391,"NeckAccessory","Christmas"},
        {77762950612663,"ShoulderAccessory","Cartoony Rainbow Crown Neck Fur Dragon Aura Combo"},
        {130870115395193,"FrontAccessory","Winter Christmas Plaid Scarf [1.0]"},
        {139475892133668,"BackAccessory","Black Single-strap Backpack"},
        {126757604055962,"WaistAccessory","gothic black lace mini skirt 3.0 + emo chain mace"},
    }
end

-- Only an isolated, non-colliding client rig is animated. The live character
-- supplies pose data and temporarily leases its LocalTransparencyModifier.
]===========]},
    {name="ultraFitting", source=[===========[
function Bundle.ultraFitting(player,onStop)
    local world=game:GetService("Workspace")
    local run=game:GetService("RunService")
    local active
    local function stop(reason)
        local state=active
        if not state then return end
        active=nil
        for _,wire in ipairs(state.wires) do wire:Disconnect() end
        if state.proxy then state.proxy:Destroy() end
        for part,old in pairs(state.hidden) do
            -- A part can be temporarily detached and reparented by the game.
            -- It still needs its lease restored after DescendantRemoving.
            if state.revealed and part.LocalTransparencyModifier==1 then part.LocalTransparencyModifier=old end
        end
        if reason then onStop(reason) end
    end
    local function visualError(message)
        error(message.." · доступен 3D-подиум",0)
    end
    local function motorKey(node)
        local a,b=node.Part0,node.Part1
        if not a or not b then return nil end
        return a.Name.."\0"..b.Name.."\0"..node.Name
    end
    local function matchingBone(bone,root,liveRoot)
        if not root or not bone:IsDescendantOf(root) then return nil end
        local path={}
        local node=bone
        while node~=root do path[#path+1]=node;node=node.Parent end
        local match=liveRoot
        for i=#path,1,-1 do
            local part=path[i]
            local nextMatch
            for _,child in ipairs(match:GetChildren()) do
                if child.Name==part.Name and child.ClassName==part.ClassName then
                    if nextMatch then return nil end
                    nextMatch=child
                end
            end
            if not nextMatch then return nil end
            match=nextMatch
        end
        return match
    end
    local function start(model,rig,fx,quality)
        stop()
        local char=player.Character
        local hum=char and char:FindFirstChildOfClass("Humanoid")
        local camera=world.CurrentCamera
        if world:GetAttribute("TimkaUltraLocalTryOnAllowed")~=true then return false,"Карта разрешает только 3D-просмотр" end
        if not hum or not camera or hum.Health<=0 or hum.RigType.Name~=rig or camera.CameraSubject~=hum then
            return false,"Для примерки нужны свой живой персонаж, его камера и совпадающий риг"
        end
        local state={hidden={},wires={},revealed=false}
        active=state
        local ok,reason=pcall(function()
            local head=char:FindFirstChild("Head")
            if not head or (camera.CFrame.Position-head.Position).Magnitude<1.6 then error("Переключитесь на вид от третьего лица",0) end
            local proxy=model:Clone()
            state.proxy=proxy
            proxy.Name="TimkaLocalFitting"
            local nodes=proxy:GetDescendants()
            local liveNodes=char:GetDescendants()
            local root=proxy:FindFirstChild("HumanoidRootPart")
            local parts,body,links,bones,motors={},{},{},{},{}
            local bodyNames,sizes={},{}
            local cages,targets=0,0
            for _,node in ipairs(nodes) do
                if node:IsA("BasePart") then
                    parts[node]=true
                    if node.Parent==proxy then
                        if bodyNames[node.Name] then visualError("Дублируется часть тела") end
                        bodyNames[node.Name]=true
                        local source=char:FindFirstChild(node.Name)
                        if not source or not source:IsA("BasePart") then visualError("Не совпадает состав частей тела") end
                        body[node]=source
                        sizes[#sizes+1]={source,node}
                    end
                elseif node:IsA("WrapLayer") and node.Enabled then cages+=1
                elseif node:IsA("WrapTarget") then targets+=1
                elseif node:IsA("Bone") then bones[#bones+1]=node
                end
            end
            if not root or not body[root] then visualError("Нет совместимого корня") end
            local skinned=cages>0 or #bones>0
            local resized=false
            for _,pair in ipairs(sizes) do
                local source,target=pair[1].Size,pair[2].Size
                if (source-target).Magnitude>.08 then
                    for _,axis in ipairs({"X","Y","Z"}) do
                        local ratio=target[axis]/source[axis]
                        if ratio<.8 or ratio>1.25 then visualError("Пропорции образа слишком отличаются") end
                    end
                    resized=true
                end
            end
            -- For a proportional R15 edit, retain the receiving body's own
            -- C0/C1 and apply only its matching animation transforms.
            local articulated=skinned or (resized and rig=="R15")
            if resized and rig~="R15" then visualError("Изменённые пропорции R6 доступны на подиуме") end
            if articulated and (rig~="R15" or cages>0 and targets==0 or not proxy:FindFirstChildOfClass("Humanoid")) then
                visualError("Нет совместимого R15 и клеток деформации")
            end
            local count=0
            for part in pairs(parts) do
                count+=1
                part.Anchored,part.CanCollide,part.CanTouch,part.CanQuery=true,false,false,false
                part.Massless,part.CastShadow=true,false
            end
            if count>64 or #bones>96 or #nodes>600 then visualError("Слишком сложная модель") end
            -- Build an explicit graph. Never parent a loose assembly to the live scene.
            local function join(a,b,fromA)
                links[a]=links[a] or {}
                links[a][#links[a]+1]={part=b,offset=fromA}
                links[b]=links[b] or {}
                links[b][#links[b]+1]={part=a,offset=fromA:Inverse()}
            end
            local disable={}
            local standHum=proxy:FindFirstChildOfClass("Humanoid")
            if standHum then
                standHum.RequiresNeck=false;standHum.EvaluateStateMachine=false
                standHum.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
            end
            for _,node in ipairs(nodes) do
                if node:IsA("Motor6D") or node:IsA("Weld") or node:IsA("WeldConstraint") then
                    local a,b=node.Part0,node.Part1
                    if node.Enabled==false or not a or not b or not parts[a] or not parts[b] or a==b then
                        visualError("Отключённое или неподдерживаемое крепление")
                    end
                    if node:IsA("Motor6D") then
                        if not body[a] or not body[b] then visualError("Аксессуар имеет отдельную анимацию") end
                        local recorded=node:GetAttribute("TimkaStudioJoint")
                        if recorded then node.C0=recorded end
                        motors[#motors+1]=node
                    end
                    local offset=node:IsA("WeldConstraint") and a.CFrame:ToObjectSpace(b.CFrame) or node.C0*node.C1:Inverse()
                    join(a,b,offset)
                    if not articulated then disable[#disable+1]=node end
                elseif node:IsA("LuaSourceContainer") or node:IsA("Constraint") or node:IsA("JointInstance")
                    or node:IsA("Sound") or node:IsA("Light") or node:IsA("ParticleEmitter") or node:IsA("Animator")
                    or node:IsA("Beam") or node:IsA("Trail") then disable[#disable+1]=node end
            end
            local function walk(initial)
                local seen,queue={},{}
                for part,source in pairs(initial) do
                    local at={part,source}
                    seen[part]=at;queue[#queue+1]=at
                end
                for _,at in ipairs(queue) do
                    for _,edge in ipairs(links[at[1]] or {}) do
                        if not seen[edge.part] then
                            local child={edge.part,at[2],at[3] and at[3]*edge.offset or edge.offset}
                            seen[edge.part]=child;queue[#queue+1]=child
                        end
                    end
                end
                if #queue~=count then visualError("Часть аксессуара не связана с телом") end
                return queue
            end
            local pose
            if articulated then
                walk({[root]=body[root]})
                local liveMotors,motorPairs,bonePairs={},{},{}
                for _,node in ipairs(liveNodes) do
                    if node:IsA("Motor6D") and node.Part0 and node.Part1 and node.Part0.Parent==char and node.Part1.Parent==char then
                        local key=motorKey(node)
                        liveMotors[key]=liveMotors[key]==nil and node or false
                    end
                end
                for _,motor in ipairs(motors) do
                    local live=liveMotors[motorKey(motor)]
                    if not live or live.Enabled==false then visualError("Скелет игровой модели отличается") end
                    motorPairs[#motorPairs+1]={motor,live}
                end
                if #motors==0 then visualError("Нет суставов для деформации") end
                for _,bone in ipairs(bones) do
                    local container=bone.Parent
                    while container and not container:IsA("BasePart") do container=container.Parent end
                    local source=container and body[container]
                    local live=source and matchingBone(bone,container,source)
                    if not live then visualError("Кость аксессуара или тела не имеет пары") end
                    bonePairs[#bonePairs+1]={bone,live}
                end
                pose=function()
                    root.CFrame=body[root].CFrame
                end
                local function updateSkeleton()
                    if active~=state then return end
                    for _,pair in ipairs(motorPairs) do
                        if pair[2].Enabled==false then
                            stop("Анимация персонажа больше не совместима · доступен 3D-подиум");return
                        end
                        pair[1].Transform=pair[2].Transform
                    end
                    for _,pair in ipairs(bonePairs) do pair[1].Transform=pair[2].Transform end
                end
                updateSkeleton()
                if active~=state then return end
                state.wires[#state.wires+1]=run.PreSimulation:Connect(updateSkeleton)
                for part in pairs(parts) do part.Anchored=part==root end
            else
                local pairsByPart=walk(body)
                pose=function()
                    for _,pair in ipairs(pairsByPart) do
                        pair[1].CFrame=pair[3] and pair[2].CFrame*pair[3] or pair[2].CFrame
                    end
                end
            end
            for _,node in ipairs(disable) do node:Destroy() end
            local function watch(signal,fn) state.wires[#state.wires+1]=signal:Connect(fn) end
            local function cancel() stop("Примерка снята · 3D-просмотр доступен") end
            for _,part in ipairs(liveNodes) do
                if part:IsA("BasePart") and part.Name~="HumanoidRootPart" and
                    (part.Parent==char or part:FindFirstAncestorOfClass("Accessory")) then
                    if part.LocalTransparencyModifier>.05 then visualError("Видимостью персонажа управляет игра") end
                    state.hidden[part]=part.LocalTransparencyModifier
                end
            end
            local activateEffects
            local function reveal()
                for part,old in pairs(state.hidden) do
                    if not part:IsDescendantOf(char) or part.LocalTransparencyModifier~=old then
                        stop("Внешность изменилась во время сборки · доступен 3D-подиум");return
                    end
                end
                for part in pairs(state.hidden) do part.LocalTransparencyModifier=1 end
                if articulated then for part in pairs(parts) do part.LocalTransparencyModifier=0 end end
                state.revealed=true
                if activateEffects then activateEffects() end
            end
            if articulated then for part in pairs(parts) do part.LocalTransparencyModifier=1 end end
            pose()
            proxy.Parent=camera
            activateEffects=function()
                if quality=="Performance" or fx=="off" then return end
                local anchor=proxy:FindFirstChild("UpperTorso") or proxy:FindFirstChild("Torso")
                if anchor then
                    local a,b=Instance.new("Attachment"),Instance.new("Attachment")
                    a.Position,b.Position=Vector3.new(-.38,.25,.3),Vector3.new(.38,.25,.3)
                    a.Parent,b.Parent=anchor,anchor
                    local trail=Instance.new("Trail")
                    trail.Attachment0,trail.Attachment1=a,b
                    trail.Color=ColorSequence.new(Color3.fromRGB(193,124,39),Color3.fromRGB(255,230,156))
                    trail.Transparency=NumberSequence.new(.68,1);trail.Lifetime=.22;trail.MinLength=.12;trail.Parent=anchor
                    if quality=="Ultra MAX" then
                        local light=Instance.new("PointLight")
                        light.Color=Color3.fromRGB(255,209,127);light.Brightness=.38;light.Range=5;light.Shadows=false;light.Parent=anchor
                    end
                end
            end
            if not articulated then reveal() end
            if active~=state then return end
            watch(hum.Died,cancel);watch(player.CharacterRemoving,cancel);watch(player.CharacterAdded,cancel)
            watch(world:GetPropertyChangedSignal("CurrentCamera"),cancel)
            watch(world:GetAttributeChangedSignal("TimkaUltraLocalTryOnAllowed"),cancel)
            local function structure(node)
                if node:IsA("BasePart") or node:IsA("Accessory") or node:IsA("JointInstance") or node:IsA("Motor6D")
                    or node:IsA("Bone") or node:IsA("WrapLayer") or node:IsA("WrapTarget") then cancel() end
            end
            watch(char.DescendantAdded,structure);watch(char.DescendantRemoving,structure)
            local settleFrames=0
            watch(run.PreRender,function()
                if world.CurrentCamera~=camera or camera.CameraSubject~=hum or proxy.Parent~=camera or player.Character~=char
                    or not head:IsDescendantOf(char) or hum.Health<=0
                    or (camera.CFrame.Position-head.Position).Magnitude<1.6 then cancel();return end
                if articulated then
                    local connected=true
                    for part in pairs(parts) do
                        if part.AssemblyRootPart~=root then connected=false;break end
                    end
                    if not connected then
                        settleFrames+=1
                        if state.revealed or settleFrames>=3 then
                            stop("Roblox не собрал единый скелет копии · доступен 3D-подиум")
                        end
                        return
                    end
                    if not state.revealed then
                        reveal()
                        if active~=state then return end
                        onStop("Примерка на своём экране включена")
                    end
                end
                for part in pairs(state.hidden) do if part.LocalTransparencyModifier~=1 then cancel();return end end
                pose()
            end)
        end)
        if not ok then stop();return false,tostring(reason) end
        if active~=state then return false,"Внешность изменилась · доступен 3D-подиум" end
        return true,state.revealed and "Примерка на своём экране включена" or "Проверяю сборку скелета…"
    end
    return {start=start,stop=stop,active=function()return active~=nil end,visible=function()return active~=nil and active.revealed end}
end

-- Only a response for this exact ID and type counts as confirmed.
]===========]},
    {name="ultraCatalogCheck", source=[===========[
function Bundle.ultraCatalogCheck(catalog,itemType,kindName,items)
    local ids,expected={},{}
    for _,item in ipairs(items) do
        if not expected[item.id] then ids[#ids+1]=item.id;expected[item.id]=item.kind end
    end
    local output={}
    if #ids==0 then return output end
    local ok,response=pcall(catalog.GetBatchItemDetailsAsync,catalog,ids,itemType)
    if not ok or type(response)~="table" then
        for _,id in ipairs(ids) do output[id]={status="error"} end
        return output
    end
    for _,id in ipairs(ids) do output[id]={status="unavailable"} end
    for _,detail in ipairs(response) do
        local id=type(detail)=="table" and detail.Id
        if type(id)=="number" and expected[id] then
            local actual=kindName(detail.AssetType or detail.AssetTypeId)
            local state="confirmed"
            if not actual or (detail.ItemType~=nil and kindName(detail.ItemType)~="Asset") then
                state="error"
            elseif actual~=expected[id] then state="mismatch"
            elseif type(detail.Name)~="string" or detail.Name=="" then state="error" end
            output[id]={status=state,actual=actual,name=detail.Name}
        end
    end
    return output
end

-- One catalog and one HumanoidDescription pipeline for the Avatar Studio and Showroom.
]===========]},
    {name="ultraAvatar", source=[===========[
function Bundle.ultraAvatar(c)
    local core,ui=c.core,c.ui
    local Players=game:GetService("Players")
    local Catalog=game:GetService("AvatarEditorService")
    local player=c.player
    local wearable,classic=core.wearable,core.classic
    local filters={"Любая категория","Hat","HairAccessory","FaceAccessory","BackAccessory","Shirt","Pants","JacketAccessory","LeftShoeAccessory","RightShoeAccessory"}
    for _,name in ipairs((function()
        local names={}
        for name in pairs(core.types) do if not table.find(filters,name) and name~="Любая категория" then names[#names+1]=name end end
        table.sort(names)
        return names
    end)()) do filters[#filters+1]=name end
    local styleNames={"Gold King","Neon Samurai","Cyber Ninja","Dark Knight","Ice Emperor","Royal Phantom","Golden Dragon","Street Legend"}
    local byName,byValue={},{}
    for _,kind in ipairs(Enum.AvatarAssetType:GetEnumItems()) do
        byName[kind.Name],byValue[kind.Value]=kind,kind.Name
    end
    local api={}
    local original,rig,model,world,cam,view,fields,notice,rows,nextPage
    local resolvedLook
    local selectedAccessory=1
    local records,ordered,tried,cacheCount={},{},{},0
    local effects={}
    local look={rig="R15",items={},colors={}}
    local catalogRevision,previewRevision,offset,storageIndex=0,0,1,1
    local busyCatalog,busyPreview,queued,opened,showOriginal=false,false,false,false,false
    local nextCatalogAt=0
    local inflightCatalog=0
    local filter,style,lightPreset,pose=1,1,1,1
    local yaw,zoom,spin=.35,1,true
    local clipCursor=0
    local animation,track
    local fxMode="off"
    local fxIntensity,fxRadius,fxPhase=1,1,0
    local effectCenter,positions=nil,{}
    local refreshPreview,refreshPips,refreshRows,loadCatalog,refreshEquipped
    local updateAngles
    local function say(text) if notice then notice.Text=text end end
    local fitting=Bundle.ultraFitting(player,say)
    function api.fitted() return fitting.visible() end
    local resolvedRevision
    local function bump() previewRevision+=1 end
    local function clearEffects()
        for _,piece in ipairs(effects) do piece:Destroy() end
        table.clear(effects);table.clear(positions);effectCenter=nil
    end
    local function stopTrack()
        if track then track:Stop(0);track:Destroy();track=nil end
        if animation then animation:Destroy();animation=nil end
    end
    local function clearRig()
        clearEffects()
        stopTrack()
        if model then model:Destroy();model=nil end
    end
    local function recolor()
        if not view then return end
        local cold=lightPreset==2
        view.Ambient=cold and Color3.fromRGB(152,178,231) or Color3.fromRGB(181,166,141)
        view.LightColor=cold and Color3.fromRGB(214,228,255) or Color3.fromRGB(255,230,174)
        view.BackgroundColor3=lightPreset==3 and Color3.fromRGB(23,21,30) or Color3.fromRGB(25,21,17)
    end
    function updateAngles()
        if not model or not cam then return end
        local cf,size=model:GetBoundingBox()
        local center=cf.Position+Vector3.new(0,size.Y*.04,0)
        local range=math.max(size.Y,size.X*.9,4)*1.44/zoom
        cam.CFrame=CFrame.lookAt(center+Vector3.new(math.sin(yaw)*range,size.Y*.1,math.cos(yaw)*range),center)
    end
    local function kindName(value)
        if type(value)=="number" then return byValue[value] end
        if typeof(value)=="EnumItem" then return value.Name end
        if type(value)=="string" then return value end
    end
    local confirmedBaseKey,confirmedBaseAt
    local function confirmBase(base,ownedKeys)
        local expected,ids={},{}
        local function expect(id,name)
            if id==0 or ownedKeys and ownedKeys[id]==name then return end
            if expected[id] and expected[id]~=name then error("Один ID указан для разных частей тела",0) end
            if not expected[id] then ids[#ids+1]=id;expected[id]=name end
        end
        for field,id in pairs(base.assets) do
            local kind=field=="GraphicTShirt" and "TShirt" or field
            expect(id,kind)
        end
        for _,acc in ipairs(base.accessories) do
            local kind=acc.kind=="Hat" and "Hat" or acc.kind.."Accessory"
            expect(acc.id,kind)
        end
        table.sort(ids)
        local parts={}
        for i,id in ipairs(ids) do parts[i]=tostring(id).."/"..expected[id] end
        local key=table.concat(parts,",")
        if confirmedBaseKey==key and os.clock()-confirmedBaseAt<30 then return end
        for first=1,#ids,30 do
            local batch={table.unpack(ids,first,math.min(first+29,#ids))}
            local ok,details=pcall(Catalog.GetBatchItemDetailsAsync,Catalog,batch,Enum.AvatarItemType.Asset)
            if not ok or type(details)~="table" then error("Проверка ресурсов временно недоступна",0) end
            local found={}
            for _,item in ipairs(details) do
                local want=expected[item.Id]
                local actual=kindName(item.AssetType or item.AssetTypeId)
                if want and (actual==want or (want=="Head" and actual=="DynamicHead")
                    or (want:match("Animation$") and actual=="Animation")) then found[item.Id]=true end
            end
            for _,id in ipairs(batch) do if not found[id] then error("Roblox не подтвердил ресурс образа: "..id,0) end end
        end
        confirmedBaseKey,confirmedBaseAt=key,os.clock()
    end
    local function cache(id,kind,name)
        local existing=records[id]
        if existing then existing.kind,existing.name=kind,name or kind;return existing end
        if cacheCount>=500 then
            for i,old in ipairs(tried) do
                local used=false
                for _,item in ipairs(look.items) do if item.id==old then used=true;break end end
                if not used then records[old]=nil;table.remove(tried,i);cacheCount-=1;break end
            end
        end
        if cacheCount>=500 then return nil end
        local obj={id=id,kind=kind,name=type(name)=="string" and name or kind}
        records[id]=obj
        tried[#tried+1]=id
        cacheCount+=1
        return obj
    end
    local function details(item)
        local saved=records[item.id]
        if saved and saved.detailsAt and os.clock()-saved.detailsAt<30 then return saved.kind==item.kind end
        local ok,result=pcall(Catalog.GetItemDetailsAsync,Catalog,item.id,Enum.AvatarItemType.Asset)
        local kind=ok and type(result)=="table" and kindName(result.AssetType or result.AssetTypeId)
        if kind~=item.kind or result.Id~=item.id then return false end
        local rec=cache(item.id,kind,result.Name)
        if rec then rec.detailsAt=os.clock() end
        return true
    end
    local function setDecorations()
        clearEffects()
        if not model or not opened or fxMode=="off" or c.effectQuality()=="Performance" then return end
        local bounds,size=model:GetBoundingBox()
        effectCenter=bounds
        local amount=math.max(2,math.floor((c.effectQuality()=="Ultra MAX" and 18 or 10)*fxIntensity))
        for i=1,amount do
            local angle=i*2*math.pi/amount
            local part=Instance.new("Part")
            part.Anchored,part.CanCollide,part.CanTouch,part.CanQuery=true,false,false,false
            part.Shape=(fxMode=="orbital" or fxMode=="sparks") and Enum.PartType.Ball or Enum.PartType.Block
            part.Material,part.Color=Enum.Material.Neon,Color3.fromRGB(234,177,70)
            part.Transparency=.30
            local feather=fxMode=="wings"
            part.Size=feather and Vector3.new(.055,.075+((i%5)*.045),.42) or Vector3.new(.085,.085,.085)
            local x,z=math.cos(angle)*1.85,math.sin(angle)*1.85
            if feather then x,z=(i%2==0 and 1 or -1)*(1.1+i%5*.23),.65 end
            local h=feather and .66+(i%6)*.3 or -.45*size.Y+.3*(i%3)
            if fxMode=="sparks" then
                h=-size.Y*.44+(i%7)*size.Y*.12
                part.Size=Vector3.new(.06,.12,.06)
            elseif fxMode=="rays" then
                part.Size=Vector3.new(.045,.6+(i%4)*.1,.045)
            end
            positions[i]=CFrame.new(x*fxRadius,h,z*fxRadius)*CFrame.Angles(0,0,angle)
            part.CFrame=bounds*positions[i]
            part.Parent=world
            effects[#effects+1]=part
        end
    end
    local function runPose()
        if not model then return end
        for _,motor in ipairs(model:GetDescendants()) do
            if motor:IsA("Motor6D") then
                local originalJoint=motor:GetAttribute("TimkaStudioJoint")
                if not originalJoint then originalJoint=motor.C0;motor:SetAttribute("TimkaStudioJoint",originalJoint) end
                local name=motor.Name:gsub(" ","")
                local side=name=="LeftShoulder" and 1 or name=="RightShoulder" and -1 or 0
                local roll=pose==2 and side*.43 or pose==3 and side*1.1 or 0
                motor.C0=originalJoint*CFrame.Angles(0,0,roll)
            end
        end
    end
    local function getOriginal()
        local current=player.Character
        local hum=current and current:FindFirstChildOfClass("Humanoid")
        if hum then
            local ok,value=pcall(hum.GetAppliedDescription,hum)
            if ok and value then return value,hum.RigType.Name end
        end
        local ok,value=pcall(Players.GetHumanoidDescriptionFromUserIdAsync,Players,player.UserId)
        if ok and value then return value,"R15" end
    end
    local originalBase,originalKeys
    local function clearOriginal()
        if original then original:Destroy();original=nil end
        originalBase,originalKeys=nil,nil
    end
    local function captureOriginal()
        local ok,base=pcall(core.captureBase,original)
        if not ok or not base then return end
        originalBase,originalKeys=base,{}
        for field,id in pairs(base.assets) do
            originalKeys[id]=field=="GraphicTShirt" and "TShirt" or field
        end
        for _,acc in ipairs(base.accessories) do
            originalKeys[acc.id]=acc.kind=="Hat" and "Hat" or acc.kind.."Accessory"
        end
    end
    local function withBase(choice)
        if not choice.base and originalBase then
            choice.base=originalBase
            -- A source-local R6 delta may have captured an R15 original.
            if choice.rig=="R6" then
                choice.base=core.cleanBase(originalBase)
                local entries=choice.base.accessories
                for i=#entries,1,-1 do if entries[i].layer then table.remove(entries,i) end end
            end
        end
        return core.resolveLook(choice)
    end
    local function currentLook()
        local clean=core.cleanLook(look)
        return clean and withBase(clean)
    end
    local rigidFields={Hat="HatAccessory",Hair="HairAccessory",Face="FaceAccessory",Neck="NeckAccessory",
        Shoulder="ShouldersAccessory",Front="FrontAccessory",Back="BackAccessory",Waist="WaistAccessory"}
    local function makeDescription(selection,portable)
        local desc=portable and Instance.new("HumanoidDescription") or original:Clone()
        local ok,err=pcall(function()
            if portable then core.installBase(desc,portable.base);return end
            local layers=desc:GetAccessories(false)
            local changedLayers,replaced=false,{}
            for i,item in ipairs(selection.items) do
                local field=classic[item.kind]
                if field then desc[field]=item.id
                else
                    local info=wearable[item.kind]
                    if not info[2] then
                        local rigidField=rigidFields[info[1]]
                        desc[rigidField]=replaced[item.kind] and desc[rigidField]..","..item.id or tostring(item.id)
                    else
                        changedLayers=true
                        local accessoryType=Enum.AccessoryType[info[1]]
                        if not replaced[item.kind] then
                            for index=#layers,1,-1 do
                                if layers[index].AccessoryType==accessoryType then table.remove(layers,index) end
                            end
                        end
                        layers[#layers+1]={AssetId=item.id,AccessoryType=accessoryType,IsLayered=true,Order=100+i,Puffiness=0}
                    end
                end
                replaced[item.kind]=true
            end
            if changedLayers then desc:SetAccessories(layers,false) end
            for name,value in pairs(selection.colors) do desc[name]=Color3.fromHex(value) end
        end)
        if not ok then desc:Destroy();error(err,0) end
        return desc
    end
    function refreshPreview(forceOriginal)
        if not opened then return end
        fitting.stop()
        resolvedLook,resolvedRevision=nil,nil
        if refreshEquipped then refreshEquipped() end
        if forceOriginal then clearOriginal() end
        bump()
        if busyPreview then queued=true;return end
        busyPreview=true
        local revision=previewRevision
        local choice=core.cleanLook(look)
        local isOriginal=showOriginal
        say("Собираю риг…")
        task.spawn(function()
            local preview,newOriginal,newRig,portable
            local ok,message=pcall(function()
                if not choice then error("Недопустимый образ",0) end
                if not original and (isOriginal or not choice.base) then
                    newOriginal,newRig=getOriginal()
                    if not newOriginal then error("Исходный аватар недоступен",0) end
                    if revision~=previewRevision or not opened then newOriginal:Destroy();return end
                    original,rig=newOriginal,newRig
                    captureOriginal()
                    if not choice.base and not fields.rigChosen and #choice.items==0 then choice.rig=rig;look.rig=rig end
                end
                if not isOriginal then
                    local complete=withBase(choice)
                    portable=complete and core.cleanLook(complete)
                    if complete and not portable then error("Аксессуары образа конфликтуют или превышен лимит",0) end
                    if portable then
                        confirmBase(portable.base,originalKeys)
                        if revision~=previewRevision or not opened then return end
                    else
                        for _,item in ipairs(choice.items) do
                            if not details(item) then error("Тип или доступ к предмету не подтверждён: "..item.id,0) end
                            if revision~=previewRevision or not opened then return end
                        end
                    end
                end
                local desc=isOriginal and original:Clone() or makeDescription(choice,portable)
                local success,loaded=pcall(Players.CreateHumanoidModelFromDescriptionAsync,Players,desc,Enum.HumanoidRigType[isOriginal and rig or choice.rig])
                desc:Destroy()
                if not success or not loaded then error("Roblox не собрал этот образ",0) end
                preview=loaded
            end)
            busyPreview=false
            if not opened or revision~=previewRevision then
                if preview then preview:Destroy() end
            elseif ok and preview then
                clearRig()
                model=preview
                local root=model:FindFirstChild("HumanoidRootPart")
                if root then root.Anchored=true end
                for _,obj in ipairs(model:GetDescendants()) do
                    if obj:IsA("BasePart") then obj.CanCollide,obj.CanTouch,obj.CanQuery=false,false,false end
                end
                model:PivotTo(CFrame.new())
                model.Parent=world
                if not isOriginal then resolvedLook,resolvedRevision=portable or choice,revision end
                setDecorations();updateAngles();runPose()
                local count=portable and #portable.base.accessories or #choice.items
                say((isOriginal and "Исходный" or "Предпросмотр").." · "..(isOriginal and rig or choice.rig).." · аксессуаров "..count)
            elseif not ok then
                say(tostring(message):sub(1,180))
            end
            if refreshEquipped then refreshEquipped() end
            if queued then queued=false;refreshPreview(false) end
        end)
    end
    local function useItem(item)
        if not item then return end
        local nextLook=currentLook()
        if nextLook then
            local ok,why=core.toggleWear(nextLook,item)
            if not ok then say(why);return end
            look,showOriginal=nextLook,false
        else
            -- A custom original containing instance-based assets can still use
            -- the old preview path without claiming a portable merged look.
            nextLook=core.cleanLook(look)
            local hasItem=false
            for i=#nextLook.items,1,-1 do
                if nextLook.items[i].kind==item.kind then
                    hasItem=nextLook.items[i].id==item.id
                    table.remove(nextLook.items,i)
                end
            end
            if not hasItem then nextLook.items[#nextLook.items+1]={id=item.id,kind=item.kind} end
            if not core.cleanLook(nextLook) then say("Этот предмет требует R15 или заполнены слоты");return end
            look,showOriginal=nextLook,false
        end
        refreshPreview()
    end
    local catalogStatuses={confirmed="Подтверждён",unavailable="Недоступен",mismatch="Другой тип",
        error="Ошибка загрузки",pending="Не проверен"}
    function refreshRows()
        if not rows then return end
        local confirmed=0
        for _,item in ipairs(ordered) do if item.status=="confirmed" then confirmed+=1 end end
        for i,row in ipairs(rows) do
            local result=ordered[offset+i-1]
            row.Visible=result~=nil
            if result then
                local kind=result.status=="mismatch" and (result.kind.." → "..result.actual) or result.kind
                row.Text=catalogStatuses[result.status].." · "..result.name.." · "..kind
            end
            fields.thumbs[i].Image=result and result.status=="confirmed" and ("rbxthumb://type=Asset&id="..result.id.."&w=150&h=150") or ""
        end
        refreshPips.Text=("%d подтверждено из %d · %d–%d"):format(confirmed,#ordered,#ordered==0 and 0 or offset,math.min(#ordered,offset+#rows-1))
    end
    local manifest
    local sourceMode="live"
    local packCursor=1
    local auditToken,auditBusy,auditInFlight=0,false,false
    local function getManifest()
        if not manifest then manifest=Bundle.ultraCatalogIndex() end
        return manifest
    end
    local function packPage(query,category,first)
        local result={}
        local term=string.lower(query)
        local entries=getManifest()
        while first<=#entries and #result<30 do
            local entry=entries[first];first+=1
            if (category==1 or entry[2]==filters[category]) and
                (term=="" or string.find(string.lower(entry[3]),term,1,true) or tostring(entry[1])==term) then
                result[#result+1]={Id=entry[1],AssetType=entry[2],Name=entry[3]}
            end
        end
        return result,first
    end
    local function paintReview(item,result)
        item.status,item.actual=result.status,result.actual
        if item.status~="confirmed" then
            confirmedBaseKey=nil
            if records[item.id] then records[item.id].detailsAt=nil end
            return
        end
        item.name=result.name
        local rec=cache(item.id,item.kind,item.name)
        if rec then rec.detailsAt=os.clock() end
    end
    local function auditManifest()
        if not opened or busyCatalog or inflightCatalog>0 or auditInFlight then say("Дождитесь окончания запроса");return end
        auditToken+=1
        local token=auditToken
        local entries=getManifest()
        auditBusy,auditInFlight=true,true
        local tally={confirmed=0,unavailable=0,mismatch=0,error=0,pending=#entries}
        local function update()
            fields.audit.Text=("Подтверждено %d · недоступно %d · другой тип %d\nОшибки %d · не проверено %d")
                :format(tally.confirmed,tally.unavailable,tally.mismatch,tally.error,tally.pending)
            refreshRows()
        end
        fields.auditExport.Text=""
        if sourceMode=="index" then
            for _,item in ipairs(ordered) do item.status,item.actual="pending",nil end
        end
        update()
        task.spawn(function()
            local export={"AssetId,ExpectedType,RobloxType,Status"}
            for first=1,#entries,30 do
                if not opened or auditToken~=token then break end
                local batch={}
                for i=first,math.min(first+29,#entries) do
                    local entry=entries[i]
                    batch[#batch+1]={id=entry[1],kind=entry[2]}
                end
                local verdicts=Bundle.ultraCatalogCheck(Catalog,Enum.AvatarItemType.Asset,kindName,batch)
                if not opened or auditToken~=token then break end
                for _,item in ipairs(batch) do
                    local result=verdicts[item.id]
                    if not result then result={status="error"} end
                    tally[result.status]+=1;tally.pending-=1
                    -- Types are enum names (or blank); no user-generated names enter the CSV.
                    local actual=result.actual and result.actual:match("^%a+$") and result.actual or ""
                    export[#export+1]=table.concat({item.id,item.kind,actual,result.status},",")
                end
                if sourceMode=="index" then
                    for _,item in ipairs(ordered) do
                        local result=verdicts[item.id]
                        if result then paintReview(item,result) end
                    end
                end
                update()
                if tally.pending>0 then task.wait(.75) end
            end
            auditInFlight=false
            if not opened or auditToken~=token then return end
            auditBusy=false
            fields.auditExport.Text=table.concat(export,"\n")
            say("Проверка подборки завершена · CSV можно скопировать")
        end)
    end
    function loadCatalog(advance)
        if not opened or busyCatalog or inflightCatalog>=2 or auditInFlight then say("Дождитесь окончания запроса");return end
        if os.clock()<nextCatalogAt then say("Подождите перед следующим запросом");return end
        local packed=sourceMode=="index"
        if advance and (#ordered>=500 or (packed and manifest and packCursor>#manifest)
            or (not packed and (not nextPage or nextPage.IsFinished))) then say("Это последняя страница");return end
        if advance and fields.search.Text~=fields.lastQuery then say("Запрос изменился. Нажмите «Искать»");return end
        local query=fields.search.Text
        if #query>100 or not utf8.len(query) then say("Введите до 100 байт текста запроса");return end
        if not advance then table.clear(ordered);offset=1;packCursor=1;nextPage=nil;fields.lastQuery=query;refreshRows() end
        catalogRevision+=1
        local ticket=catalogRevision
        local category=filter
        inflightCatalog+=1;busyCatalog=true;nextCatalogAt=os.clock()+.55
        say("Проверяю ID и типы предметов в Roblox…")
        task.spawn(function()
            local pages,nextCursor=nextPage,packCursor
            local ok,candidates=pcall(function()
                if packed then
                    local found
                    found,nextCursor=packPage(query,category,nextCursor)
                    return found
                end
                if not advance then
                    local params=CatalogSearchParams.new()
                    params.SearchKeyword=query;params.Limit=30
                    local types={}
                    for name in pairs(core.types) do
                        if byName[name] and (category==1 or name==filters[category]) then types[#types+1]=byName[name] end
                    end
                    params.AssetTypes=types
                    pages=Catalog:SearchCatalogAsync(params)
                else pages:AdvanceToNextPageAsync() end
                return pages:GetCurrentPage()
            end)
            if not opened or ticket~=catalogRevision then inflightCatalog-=1;return end
            if not ok or type(candidates)~="table" then
                inflightCatalog-=1;busyCatalog=false
                say("Ошибка загрузки страницы Roblox. Повторите поиск");return
            end
            packCursor,nextPage=nextCursor,pages
            local seen,batch={},{}
            for _,item in ipairs(ordered) do seen[item.id]=true end
            local firstNew=#ordered+1
            for _,item in ipairs(candidates) do
                local id,kind=item.Id,kindName(item.AssetType or item.AssetTypeId)
                if core.validID(id) and core.types[kind] and not seen[id] and #ordered<500 then
                    local entry={id=id,kind=kind,name=type(item.Name)=="string" and item.Name or tostring(id),status="pending"}
                    ordered[#ordered+1]=entry;batch[#batch+1]=entry;seen[id]=true
                end
            end
            if advance and firstNew<=#ordered then offset=firstNew end
            refreshRows()
            local verdicts=Bundle.ultraCatalogCheck(Catalog,Enum.AvatarItemType.Asset,kindName,batch)
            inflightCatalog-=1
            if not opened or ticket~=catalogRevision then return end
            busyCatalog=false
            local confirmed=0
            for _,item in ipairs(batch) do
                local result=verdicts[item.id]
                if not result then result={status="error"} end
                paintReview(item,result)
                if result.status=="confirmed" then confirmed+=1 end
            end
            refreshRows()
            say(("Проверено на странице %d из %d · %s"):format(confirmed,#batch,packed and "подборка" or "поиск Roblox"))
        end)
    end
    local function updateSaved()
        local slots=c.profile().looks
        storageIndex=math.clamp(storageIndex,1,math.min(8,#slots+1))
        local record=slots[storageIndex]
        if record then fields.name.Text=record.name end
        fields.saved.Text=("Слот %d/8 · %s"):format(storageIndex,record and ((record.star and "★ " or "")..record.name) or "пусто")
    end
    local function changeSaved(callback)
        local state=core.cleanProfile(c.profile())
        storageIndex=math.clamp(storageIndex,1,math.min(8,#state.looks+1))
        local slot=state.looks[storageIndex]
        if not callback(state.looks,slot) then return end
        if c.commit(state) then updateSaved() end
    end
    function api.mount()
        if fields then return end
        fields={}
        local _,preview=ui.card("avatarstudio","Avatar Studio · 3D Showroom",823)
        notice=ui.label(preview,"Подиум · примерка на себе включается отдельной кнопкой.",0,38)
        view=ui.make("ViewportFrame",preview,{Name="UltraAvatarViewport",Size=UDim2.new(1,0,0,225),Position=UDim2.fromOffset(0,39),BorderSizePixel=0})
        world=ui.make("WorldModel",view,{})
        cam=ui.make("Camera",view,{FieldOfView=35})
        view.CurrentCamera=cam
        ui.pair(preview,270,"← Повернуть",function()yaw-=.35;spin=false;updateAngles()end,"Повернуть →",function()yaw+=.35;spin=false;updateAngles()end)
        ui.pair(preview,307,"− Приближение",function()zoom=math.max(.65,zoom-.14);updateAngles()end,"+ Приближение",function()zoom=math.min(2,zoom+.14);updateAngles()end)
        ui.pair(preview,344,"Автовращение",function()spin=not spin;say(spin and "Автовращение включено" or "Автовращение выключено")end,"Свет подиума",function()lightPreset=lightPreset%3+1;recolor()end)
        ui.pair(preview,381,"Оригинал / образ",function()showOriginal=not showOriginal;refreshPreview()end,"Обновить оригинал",function()refreshPreview(true)end)
        ui.pair(preview,418,"Сбросить примерку",function()fields.rigChosen=nil;look={rig=rig or "R15",items={},colors={}};showOriginal=false;refreshPreview()end,"R6 / R15",function()
            local nextLook=core.cleanLook({rig=look.rig=="R15" and "R6" or "R15",items=look.items,colors=look.colors,base=look.base})
            if not nextLook then say("Снимите многослойную одежду перед переходом на R6");return end
            fields.rigChosen=true;look=nextLook;showOriginal=false;refreshPreview()
        end)
        ui.pair(preview,455,"Поза подиума",function()pose=pose%3+1;runPose()end,"Золотые эффекты",function()
            local modes={"off","orbital","wings","sparks","rays"};fxMode=modes[table.find(modes,fxMode)%#modes+1]
            setDecorations();say("Эффект подиума · "..fxMode)
        end)
        fields.colors=ui.input(preview,"HEX цвета тела, например EAB990",492)
        ui.button(preview,"Применить цвет тела в 3D",528,function()
            if not core.hex(fields.colors.Text) then say("Нужны шесть HEX-символов");return end
            for _,name in ipairs(core.bodyFields) do look.colors[name]=fields.colors.Text end
            showOriginal=false;refreshPreview()
        end)
        local function reorderLayer(direction)
            local resolved=currentLook()
            if not resolved then say("Сначала соберите образ");return end
            local positions=core.layerEntries(resolved.base)
            if #positions<2 then say("Для смены порядка нужны два слоя одежды");return end
            local layers={}
            for i,index in ipairs(positions) do layers[i]=resolved.base.accessories[index] end
            for i,index in ipairs(positions) do
                local entry=layers[(i-direction-1)%#layers+1];entry.order=i
                resolved.base.accessories[index]=entry
            end
            look,showOriginal=resolved,false;refreshPreview()
        end
        ui.pair(preview,565,"Слои одежды ←",function()reorderLayer(-1)end,"Слои одежды →",function()reorderLayer(1)end)
        ui.pair(preview,604,"Примерить на себе",function()
            if busyPreview or showOriginal or not model or resolvedRevision~=previewRevision then say("Сначала соберите выбранный образ");return end
            local _,message=fitting.start(model,resolvedLook.rig,fxMode,c.effectQuality())
            say(message)
        end,"Снять примерку",function()fitting.stop();say("Исходный игровой образ")end)
        ui.pair(preview,642,"Интенсивность FX",function()fxIntensity=fxIntensity==1 and .45 or fxIntensity==.45 and .7 or 1;setDecorations()end,
            "Радиус FX",function()fxRadius=fxRadius>=1.3 and .8 or fxRadius+.25;setDecorations()end)
        fields.equipped=ui.label(preview,"Аксессуары образа",680,30)
        refreshEquipped=function()
            local base=not showOriginal and resolvedLook and resolvedLook.base
            local items=base and base.accessories
            if not items or #items==0 then fields.equipped.Text="Аксессуары образа · пусто";return end
            selectedAccessory=math.clamp(selectedAccessory,1,#items)
            local item=items[selectedAccessory]
            local name=records[item.id] and records[item.id].name or tostring(item.id)
            fields.equipped.Text=("%d/%d · %s · %s"):format(selectedAccessory,#items,item.kind,name)
        end
        ui.pair(preview,713,"Следующий аксессуар",function()
            if resolvedLook and resolvedLook.base and #resolvedLook.base.accessories>0 then
                selectedAccessory=selectedAccessory%#resolvedLook.base.accessories+1;refreshEquipped()
            end
        end,"Снять выбранный",function()
            local resolved=currentLook()
            if not resolved or not resolved.base.accessories[selectedAccessory] then return end
            table.remove(resolved.base.accessories,selectedAccessory)
            look,showOriginal=resolved,false;refreshPreview()
        end)
        local _,catalog=ui.card("avatarstudio","Публичный каталог · до 500 записей",628)
        fields.search=ui.input(catalog,"Название предмета",0)
        ui.pair(catalog,37,"Искать",function()loadCatalog(false)end,"Стиль / запрос",function()
            fields.search.Text=styleNames[style];style=style%#styleNames+1;loadCatalog(false)
        end)
        local typeButton
        typeButton=ui.button(catalog,filters[1],74,function()
            if busyCatalog or inflightCatalog>=2 or auditInFlight or os.clock()<nextCatalogAt then say("Дождитесь окончания запроса");return end
            filter=filter%#filters+1;typeButton.Text=filters[filter];loadCatalog(false)
        end)
        refreshPips=ui.label(catalog,"",108,28)
        rows={}
        fields.thumbs={}
        for i=1,7 do
            rows[i]=ui.button(catalog,"",137+(i-1)*35,function()
                local entry=ordered[offset+i-1]
                if not entry then return end
                if entry.status~="confirmed" then say(catalogStatuses[entry.status].." · ID "..entry.id);return end
                useItem(entry)
            end)
            rows[i].TextXAlignment=Enum.TextXAlignment.Left
            ui.make("UIPadding",rows[i],{PaddingLeft=UDim.new(0,39)})
            fields.thumbs[i]=ui.make("ImageLabel",rows[i],{Size=UDim2.fromOffset(29,29),Position=UDim2.fromOffset(-35,2),
                BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit})
            rows[i].TextTruncate=Enum.TextTruncate.AtEnd
        end
        ui.pair(catalog,384,"← Карточки",function()offset=math.max(1,offset-#rows);refreshRows()end,"Карточки →",function()
            if offset+#rows<=#ordered then offset+=#rows;refreshRows() else loadCatalog(true) end
        end)
        fields.seed=ui.input(catalog,"Seed случайного образа",422)
        ui.button(catalog,"Подобрать из загруженного каталога",459,function()
            local seed=math.floor(math.clamp(tonumber(fields.seed.Text) or (math.floor(os.clock()*1000)%1000000),-1000000000,1000000000))
            local random=Random.new(seed)
            local chosen={}
            for _,item in ipairs(ordered) do
                if item.status=="confirmed" and (look.rig=="R15" or not (wearable[item.kind] and wearable[item.kind][2])) then chosen[#chosen+1]=item end
            end
            if #chosen==0 then say("Сначала загрузите страницу подтверждённых предметов");return end
            local result,seen={rig=look.rig,colors=table.clone(look.colors),items={},base=look.base},{}
            for i=#chosen,2,-1 do local index=random:NextInteger(1,i);chosen[i],chosen[index]=chosen[index],chosen[i] end
            for _,item in ipairs(chosen) do
                if not seen[item.kind] then seen[item.kind]=true;result.items[#result.items+1]={id=item.id,kind=item.kind} end
                if #result.items==6 then break end
            end
            fields.seed.Text=tostring(seed);look,showOriginal=result,false;refreshPreview()
        end)
        local sourceButton
        sourceButton=ui.button(catalog,"Источник · поиск Roblox",497,function()
            if busyCatalog or inflightCatalog>=2 or auditInFlight or os.clock()<nextCatalogAt then say("Дождитесь окончания запроса");return end
            sourceMode=sourceMode=="live" and "index" or "live"
            sourceButton.Text=sourceMode=="index" and "Источник · встроенная подборка" or "Источник · поиск Roblox"
            loadCatalog(false)
        end)
        local collections={
            {132826218450417,128622639915870,102885679494886},
            {125654140966022,104596972505864,14067692052},
            {126260658556002,15725455984,134098879368562},
            {8716143051,113936189730604,80763486814683},
            {120140193295012,123034377800010,70589979057853},
            {138139790200089,77095965830879,103109032949565},
            {131614997647252,101645356485171,127817873394509},
            {127189956586914,12734133101,101513264710419}
        }
        local selectedStyle=1
        local chooseStyle
        chooseStyle=ui.pair(catalog,535,styleNames[1],function()
            selectedStyle=selectedStyle%#styleNames+1;chooseStyle.Text=styleNames[selectedStyle]
        end,"На подиум · стиль",function()
            if not manifest then manifest=Bundle.ultraCatalogIndex() end
            local selection={rig=look.rig,base=look.base,colors=table.clone(look.colors),items={}}
            for _,id in ipairs(collections[selectedStyle]) do
                for _,entry in ipairs(manifest) do
                    if entry[1]==id then selection.items[#selection.items+1]={id=id,kind=entry[2]};break end
                end
            end
            if not core.cleanLook(selection) then say("Для одежды этой подборки нужен R15");return end
            look,showOriginal=selection,false;refreshPreview()
        end)
        local _,audit=ui.card("avatarstudio","Проверка подборки Roblox",195)
        fields.audit=ui.label(audit,"500 ID в подборке · ещё не проверены в этом сеансе",0,46)
        ui.button(audit,"Проверить все 500 через AvatarEditorService",48,auditManifest)
        fields.auditExport=ui.input(audit,"CSV после проверки · выделите, чтобы скопировать",87)
        fields.auditExport.MultiLine=true
        local _,save=ui.card("avatarstudio","Образы и переносимые коды",346)
        fields.saved=ui.label(save,"",0,26)
        fields.name=ui.input(save,"Имя образа",28)
        ui.pair(save,65,"Следующий слот",function()storageIndex=storageIndex%math.min(8,#c.profile().looks+1)+1;updateSaved()end,"Сохранить / имя",function()
            changeSaved(function(looks,slot)
                if busyPreview or not resolvedLook or not resolvedLook.base or resolvedRevision~=previewRevision then
                    say("Сначала соберите выбранный образ в 3D");return false
                end
                local name=fields.name.Text
                if #name==0 or #name>72 or not utf8.len(name) then say("Имя образа: 1–72 байта");return false end
                looks[storageIndex]={name=name,star=slot and slot.star or false,look=core.cleanLook(resolvedLook)}
                return true
            end)
        end)
        ui.pair(save,102,"Восстановить",function()
            local slot=c.profile().looks[storageIndex]
            if slot then look=core.cleanLook(slot.look);showOriginal=false;refreshPreview() end
        end,"Удалить",function()changeSaved(function(looks,slot)if not slot then return false end;table.remove(looks,storageIndex);return true end)end)
        ui.pair(save,139,"Избранный образ",function()changeSaved(function(_,slot)if not slot then return false end;slot.star=not slot.star;return true end)end,"Дублировать",function()
            changeSaved(function(looks,slot)if not slot or #looks>=8 then return false end;looks[#looks+1]=table.clone(slot);return true end)
        end)
        fields.code=ui.input(save,"Код TIMKA/2/AVATAR или прежний v1",176)
        ui.pair(save,213,"Создать код",function()
            if busyPreview or resolvedRevision~=previewRevision or not resolvedLook or not resolvedLook.base then
                say("Переносимый образ недоступен. Нужен собранный риг с публичными ресурсами");return end
            local code=core.writeCode(c.http,"AVATAR",resolvedLook)
            if code then fields.code.Text=code else say("Образ превышает лимит кода") end
        end,"Проверить код",function()
            local valid,why=core.readCode(c.http,"AVATAR",fields.code.Text)
            if not valid then say(why);return end
            fields.rigChosen=true;look,showOriginal=valid,false;refreshPreview()
        end)
        ui.label(save,"v2 переносит тело, одежду, аксессуары и цвета. Старый v1 применяется поверх вашего аватара.",253,45)
        local _,dance=ui.card("avatarstudio","Animation Studio · локальный риг",213)
        fields.asset=ui.input(dance,"Разрешённый ID анимации",0)
        fields.speed=ui.input(dance,"Скорость 0.25–2",37);fields.speed.Text="1"
        ui.pair(dance,75,"Предпросмотр",function()
            local id=tonumber(fields.asset.Text)
            if not model or not core.validID(id) then say("Требуется риг и ID анимации");return end
            local allowed=game:GetService("ReplicatedStorage"):FindFirstChild("TimkaUltraAnimations")
            local approved=allowed and allowed:FindFirstChild(tostring(id))
            if not approved or not approved:IsA("Animation") or approved.AnimationId~="rbxassetid://"..id then
                say("Добавьте разрешённый Animation в TimkaUltraAnimations");return
            end
            local hum=model:FindFirstChildOfClass("Humanoid")
            local animator=hum and (hum:FindFirstChildOfClass("Animator") or ui.make("Animator",hum,{}))
            if not animator then return end
            stopTrack();animation=Instance.new("Animation");animation.AnimationId="rbxassetid://"..id
            local requestedRig=approved:GetAttribute("RigType")
            if requestedRig and requestedRig~=(showOriginal and rig or look.rig) then stopTrack();say("Другой тип рига");return end
            local currentModel,currentAnim=model,animation
            local ok,newTrack=pcall(animator.LoadAnimation,animator,animation)
            if not opened or model~=currentModel or currentAnim~=animation then
                if ok and newTrack then newTrack:Destroy() end;return
            end
            if not ok then stopTrack();say("Клип недоступен в этом Viewport. Можно выбрать позу подиума");return end
            track=newTrack
            local played=pcall(function()
                track.Looped=true;track:Play(0.15,1,math.clamp(tonumber(fields.speed.Text) or 1,.25,2))
            end)
            if not played then stopTrack();say("Воспроизведение клипа недоступно") end
        end,"Остановить",function()stopTrack();runPose()end)
        ui.pair(dance,114,"Клип в избранное / убрать",function()
            local id=tonumber(fields.asset.Text)
            local approved=game:GetService("ReplicatedStorage"):FindFirstChild("TimkaUltraAnimations")
            local conf=core.cleanProfile(c.profile())
            local index=table.find(conf.clips,id)
            if index then table.remove(conf.clips,index)
            else
                local asset=core.validID(id) and approved and approved:FindFirstChild(tostring(id))
                if not asset or not asset:IsA("Animation") or asset.AnimationId~="rbxassetid://"..id or #conf.clips>=12 then
                    say("Нужен разрешённый клип и свободный слот");return end
                conf.clips[#conf.clips+1]=id
            end
            c.commit(conf)
        end,"Следующий избранный",function()
            local clips=c.profile().clips
            if #clips==0 then say("Избранных клипов нет");return end
            clipCursor=clipCursor%#clips+1;fields.asset.Text=tostring(clips[clipCursor])
        end)
        recolor();refreshRows();updateSaved();refreshEquipped()
    end
    function api.visible(value)
        if value==opened then return end
        opened=value
        if value then api.mount();updateSaved();refreshPreview()
        else
            catalogRevision+=1;busyCatalog=false
            if auditBusy then
                auditToken+=1;auditBusy=false
                fields.audit.Text="Аудит остановлен при закрытии · запустите повторно"
            end
            bump();queued=false;resolvedLook=nil;clearRig()
        end
    end
    function api.step(dt)
        if opened and effectCenter and c.profile().motion~="Instant" then
            fxPhase=(fxPhase+dt)%(2*math.pi)
            for i,part in ipairs(effects) do
                local angle=fxMode=="wings" and .08*math.sin(fxPhase*2) or fxPhase*.5
                part.CFrame=effectCenter*CFrame.Angles(0,angle,0)*positions[i]
                part.Transparency=.30+.12*math.sin(fxPhase*2+i)
            end
        end
        if opened and spin and model and c.profile().motion~="Instant" then yaw=(yaw+dt*.65)%(2*math.pi);updateAngles() end
    end
    local lastQuality
    function api.style()
        local quality=c.effectQuality()
        if quality~=lastQuality then
            lastQuality=quality;setDecorations()
            if fitting.active() then fitting.stop("Качество эффектов изменилось. Примерку можно включить снова") end
        end
    end
    ui.connect(player.CharacterAdded,function()
        fitting.stop();resolvedLook=nil;bump()
        clearOriginal()
        if opened then refreshPreview() end
    end)
    ui.cleanup(function()
        fitting.stop();api.visible(false)
        table.clear(records);table.clear(ordered);table.clear(tried);nextPage=nil;manifest=nil
        clearOriginal()
    end)
    return api
end

]===========]},
    {name="ultraUI", source=[===========[
function Bundle.ultraUI(c)
    local core,ui,extra=c.core,c.ui,c.extra
    local profile=c.profile
    local root=c.gui
    local player=c.player
    local world=game:GetService("Workspace")
    local input=game:GetService("UserInputService")
    local storage=game:GetService("ReplicatedStorage")
    local run=game:GetService("RunService")
    local log,history={},{}
    local alive=true
    local revision,editVersion,dirty=0,0,false
    local endpoint,reply,pending,nextRequest,timeOfRequest= nil,nil,nil,0,0
    local remoteCopy,remoteStatus=nil,"Сеанс · ожидаю сервер Ultra Max"
    local remoteNames="TimkaUltraProfilesV1"
    local status,dashboard,cloud,focusPage,avatar,mini,radial,photoMenu,toast
    local windowOpen,decorWasVisible=false,false
    local toastVersion=0
    local rebuildFavorites,styles,changeHUD,refreshDash,updateAvatar
    local restoreCamera,closePhoto
    local showRadial,hideIntro,audioNotice
    local draft,previous,readyImport
    local themeRepaints=setmetatable({}, {__mode="k"})
    local effective={royal={"0B0B10","17171E","D9AB46","F2D68A","F6F4EE","C9C0AC"},
        obsidian={"090B0D","15181C","B89A5A","E0C997","F1F1EF","C5C6C1"},
        white={"F7F5EF","FFFFFF","A98235","6F5321","242424","574C37"}}
    local palette, lastThemeKey
    local sound=ui.make("Sound",root,{Name="UltraSound",Looped=false})
    local lastSound=0
    local function signal(kind)
        if profile.mute or os.clock()-lastSound<.22 then return end
        local assetFolder=storage:FindFirstChild("TimkaVizualAssets")
        local uri=assetFolder and assetFolder:GetAttribute("TimkaUltraSound"..kind)
        if type(uri)~="string" or #uri>36 or not uri:match("^rbxassetid://[1-9]%d*$") then
            if audioNotice then audioNotice.Text="Для этого звука нужен разрешённый ID в TimkaVizualAssets" end
            return
        end
        lastSound=os.clock()
        sound:Stop(); sound.SoundId=uri; sound.Volume=profile.volume
        sound:Play()
    end
    local function notice(text,kind)
        if not alive then return end
        if log[#log]~=text then core.log(log,text) end
        if status then status.Text=text end
        if toast and windowOpen and not extra.ultraPhotoLock then
            toastVersion+=1
            local ticket=toastVersion
            toast.Visible=true;toast.Text=text
            task.delay(2.4,function()if alive and toastVersion==ticket then toast.Visible=false end end)
        end
        if kind then signal(kind) end
    end
    local function paintCloud()
        if cloud then cloud.Text=remoteStatus .. (dirty and " · есть несохранённые изменения" or "") end
    end
    local function overwrite(state)
        table.clear(profile)
        for k,v in pairs(state) do profile[k]=v end
    end
    local function commit(raw)
        local clean=core.cleanProfile(raw)
        if not clean then notice("Настройки за пределами допустимых значений","Error");return false end
        if clean.mode=="Micro" and profile.mode~="Micro" then extra.ultraReturnMode=profile.mode end
        overwrite(clean)
        editVersion+=1;dirty=true
        c.applyWindow()
        styles();changeHUD();paintCloud();refreshDash()
        if rebuildFavorites then rebuildFavorites() end
        if avatar then updateAvatar();avatar.style() end
        return true
    end
    local function change(name,value)
        if profile[name]==value then return true end
        local nextSet=core.cleanProfile(profile)
        nextSet[name]=value
        return commit(nextSet)
    end
    extra.ultraChanged=function()
        editVersion+=1;dirty=true;paintCloud()
    end
    local function setCloud(message)
        remoteStatus=message;paintCloud()
    end
    -- Each retry has a fresh request ID. PUT retries reuse exactly the original
    -- snapshot/revision and stop if the user has edited anything meanwhile.
    local maxTransientAttempts=5
    local function sendPending(action)
        if not alive or pending~=action then return end
        if not endpoint or endpoint~=action.endpoint or not endpoint.Parent then
            pending=nil;setCloud("Сервер Ultra Max отключился; повторите операцию")
            return
        end
        if action.verb=="put" and (editVersion~=action.edit or revision~=action.baseRevision) then
            pending=nil;setCloud("Настройки изменились; повторите сохранение для новой версии")
            return
        end
        nextRequest+=1
        local id=nextRequest
        action.id=id
        action.attempt+=1
        action.waiting=false
        timeOfRequest=os.clock()+(action.verb=="put" and 4 or 2)
        local suffix=action.attempt>1 and (" · попытка "..action.attempt.."/"..maxTransientAttempts) or ""
        setCloud((action.verb=="put" and "Сохранение…" or "Чтение…")..suffix)
        local ok=pcall(function()
            endpoint:FireServer(action.verb,id,action.baseRevision,action.upload,2)
        end)
        if not ok then
            pending=nil;setCloud("Не удалось отправить запрос Ultra Max")
            return
        end
        task.delay(10,function()
            if alive and pending==action and action.id==id and not action.waiting then
                pending=nil
                -- A timed-out PUT may already have reached DataStore: do not resend it blindly.
                setCloud("Нет подтверждения сервера; запросите профиль перед повтором")
                if action.verb=="put" then revision=nil;remoteCopy=nil end
            end
        end)
    end
    local function request(verb)
        if verb~="put" and verb~="get" then return end
        if not endpoint or not endpoint.Parent then setCloud("Сеанс · сервер Ultra Max отсутствует");return end
        if verb=="put" and endpoint:GetAttribute("UltraProfileFormat")~=2 then setCloud("Обновите сервер Ultra Max для записи нового формата");return end
        if pending or os.clock()<timeOfRequest then setCloud("Подождите перед следующим запросом");return end
        if verb=="put" and revision==nil then setCloud("Сначала запросите серверный профиль");return end
        local upload
        if verb=="put" then
            local cleaned=core.cleanProfile(profile)
            if not cleaned then setCloud("Профиль содержит некорректные данные");return end
            local ok,encoded=pcall(c.http.JSONEncode,c.http,cleaned)
            if not ok then setCloud("Не удалось подготовить профиль для записи");return end
            upload=encoded
        end
        if upload and #upload>98304 then setCloud("Профиль превышает лимит 96 КиБ");return end
        local action={id=0,edit=editVersion,verb=verb,attempt=0,baseRevision=revision,
            upload=upload,endpoint=endpoint,waiting=false}
        pending=action
        sendPending(action)
    end
    local function bindRemote(candidate)
        if candidate.Name~=remoteNames or not candidate:IsA("RemoteEvent") or candidate:GetAttribute("Schema")~=1 then return end
        if reply then reply:Disconnect() end
        endpoint,revision,pending,remoteCopy=candidate,nil,nil,nil
        reply=candidate.OnClientEvent:Connect(function(id,verb,version,text)
            if not alive or not pending or pending.id~=id then return end
            local action=pending
            if verb=="busy" or verb=="rate_limited" then
                if action.waiting then return end
                if action.attempt>=maxTransientAttempts then
                    pending=nil
                    setCloud("Сервер по-прежнему занят; попробуйте сохранить или прочитать позже")
                    return
                end
                if action.verb=="put" and editVersion~=action.edit then
                    pending=nil
                    setCloud("Настройки изменились; повторите сохранение")
                    return
                end
                local retryAfter=type(version)=="number" and version or .75
                if retryAfter~=retryAfter then retryAfter=.75 end
                local delay=math.clamp(retryAfter+.12,.25,7)
                action.waiting=true
                setCloud((verb=="busy" and "Сервер занят" or "Ограничение частоты")..
                    " · повтор "..(action.attempt+1).."/"..maxTransientAttempts)
                task.delay(delay,function()
                    if alive and pending==action and action.waiting and endpoint==action.endpoint then
                        action.waiting=false
                        sendPending(action)
                    end
                end)
                return
            end
            pending=nil
            if verb=="empty" then revision=0;remoteCopy=nil;setCloud("Пока нет сохранённого профиля Ultra Max");return end
            if verb~="saved" and verb~="profile" then
                if verb=="conflict" then revision=nil;remoteCopy=nil;setCloud("Конфликт. Прочитайте серверную копию")
                elseif verb=="requires_avatar_v2" or verb=="unsupported_format" then
                    revision=nil;remoteCopy=nil;setCloud("Для этого образа нужен клиент и сервер с поддержкой формата v2")
                else setCloud("Хранилище: "..tostring(verb)) end
                return
            end
            if not core.safeJSON(text,98304) or type(version)~="number" or version<0 or version>1e8 or version%1~=0 then
                setCloud("Ответ не прошёл проверку");return
            end
            local decoded,raw=pcall(c.http.JSONDecode,c.http,text)
            local clean=decoded and core.cleanProfile(raw)
            if not clean then setCloud("Ответ не прошёл проверку");return end
            revision=version
            if verb=="saved" then
                remoteCopy=nil
                if editVersion==action.edit then dirty=false end
                setCloud("Сервер подтвердил запись · ревизия "..version)
            elseif not dirty and editVersion==action.edit and not draft then
                remoteCopy=nil
                overwrite(clean);c.applyWindow();styles();changeHUD();refreshDash()
                if rebuildFavorites then rebuildFavorites() end
                if updateAvatar then updateAvatar() end
                setCloud("Серверный профиль применён · ревизия "..version)
            else
                remoteCopy={data=clean,revision=version}
                setCloud("Серверная копия получена. Применяется отдельной кнопкой")
            end
        end)
        request("get")
    end

    local function lightness(color) return color.R*.2126+color.G*.7152+color.B*.0722 end
    local function channel(v) return v<=.04045 and v/12.92 or ((v+.055)/1.055)^2.4 end
    local function ratio(a,b)
        local function l(v)return .2126*channel(v.R)+.7152*channel(v.G)+.0722*channel(v.B) end
        local x,y=l(a),l(b)
        return (math.max(x,y)+.05)/(math.min(x,y)+.05)
    end
    local function colorFor(object,property,base)
        if not palette or object.Name:match("Swatch") or object:IsDescendantOf(c.pages.avatarstudio) and object:IsA("ViewportFrame") then return base end
        if property=="Color" or property=="ScrollBarImageColor3" then return palette.accent end
        if property=="TextColor3" or property=="PlaceholderColor3" then
            if property=="PlaceholderColor3" then return palette.muted end
            local signalColor=base.G>.58 and base.R<.45 and base.B<.75 or base.R>.7 and base.G<.36
            if signalColor and ratio(base,palette.panel)>=4.5 then return base end
            if object.Name=="NeonEmblem" or object==c.openButton then return palette.ink end
            return object:IsA("TextButton") and palette.ink or base.G<.66 and palette.readable or palette.ink
        end
        if property=="BackgroundColor3" then
            local name=object.Name
            if name=="TimkaNeonBackdrop" or object==c.menu then return palette.base end
            if name:match("EnergyStreak") or name:match("PrismMark") or name=="CardNeonAccent" then return palette.accent end
            if name=="Nav_"..tostring(focusPage) or name=="SketchNav_"..tostring(focusPage) then return palette.active end
            if object:IsA("GuiButton") or object:IsA("TextBox") then return palette.control end
            return lightness(base)>.15 and palette.control or palette.panel
        end
        return base
    end
    local function recolor(object)
        if object.Name:match("^UltraHUD") or not object:IsDescendantOf(root) then return end
        local record=themeRepaints[object]
        if not record then record={};themeRepaints[object]=record end
        local properties={}
        if object:IsA("GuiObject") and not object:IsA("ViewportFrame") then properties[#properties+1]="BackgroundColor3" end
        if object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then properties[#properties+1]="TextColor3";properties[#properties+1]="Font" end
        if object:IsA("TextBox") then properties[#properties+1]="PlaceholderColor3" end
        if object:IsA("UICorner") then properties[#properties+1]="CornerRadius" end
        if object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then properties[#properties+1]="TextSize" end
        if object:IsA("UIStroke") then properties[#properties+1]="Color" end
        if object:IsA("ScrollingFrame") then properties[#properties+1]="ScrollBarImageColor3" end
        if object:IsA("UIGradient") and object.Parent and (object.Parent==c.header or object.Parent.Name=="TimkaNeonBackdrop") then properties[#properties+1]="Color" end
        for _,property in ipairs(properties) do
            local have=object[property]
            local entry=record[property]
            local base=entry and (have==entry.write and entry.base or have) or have
            local value=base
            if palette then
                if property=="Font" then value=Enum.Font[(draft or profile).font]
                elseif property=="CornerRadius" then
                    value=base.Scale==0 and base.Offset>=7 and UDim.new(0,(draft or profile).radius) or base
                elseif property=="TextSize" then value=math.floor(base*(draft or profile).scale+.5)
                elseif typeof(base)=="ColorSequence" then value=ColorSequence.new(palette.base,palette.panel)
                else value=colorFor(object,property,base) end
            end
            if value~=have then object[property]=value end
            record[property]={base=base,write=value}
        end
    end
    extra.ultraThemeColor=function(object,value)
        if palette and object:IsA("GuiObject") and object:IsDescendantOf(root) then return colorFor(object,"BackgroundColor3",value) end
        return value
    end
    local function makePalette(themed)
        local set=effective[themed.theme] or effective.royal
        local built={base=Color3.fromHex(set[1]),panel=Color3.fromHex(set[2]),accent=Color3.fromHex(themed.theme=="custom" and themed.accent or set[3]),
            readable=Color3.fromHex(themed.theme=="custom" and themed.secondary or set[4]),ink=Color3.fromHex(set[5]),muted=Color3.fromHex(set[6])}
        built.control=themed.theme=="white" and Color3.fromHex("EEE8D9") or built.panel:Lerp(built.accent,.09)
        built.active=built.control:Lerp(built.accent,.14)
        if ratio(built.ink,built.active)<4.5 then built.active=built.control end
        if ratio(built.readable,built.panel)<4.5 then built.readable=built.ink end
        return built
    end
    local decoration=ui.make("Frame",c.backdrop,{Name="UltraDecoration",Size=UDim2.fromScale(1,1),BorderSizePixel=0,BackgroundTransparency=1,ClipsDescendants=true})
    local marks={}
    for i=1,16 do
        marks[i]=ui.make("Frame",decoration,{Name="UltraMark",Visible=false,BackgroundColor3=Color3.fromRGB(209,168,88),BorderSizePixel=0})
    end
    local tint=ui.make("UIStroke",c.menu,{Name="UltraHologramStroke",Enabled=false,Thickness=1,Transparency=.48,Color=Color3.fromRGB(131,235,248)})
    function styles()
        local themed=draft or profile
        local key=table.concat({themed.theme,themed.accent,themed.secondary,themed.font,themed.radius,themed.scale},"/")
        local newPalette=themed.theme~="legacy" and makePalette(themed) or nil
        local themeChanged=key~=lastThemeKey
        if themeChanged then
            palette,lastThemeKey=newPalette,key
            for _,object in ipairs(root:GetDescendants()) do recolor(object) end
        end
        tint.Enabled=themed.hologram
        c.backdrop.BackgroundTransparency=themed.hologram and math.max(themed.transparent,.14) or themed.transparent
        if themed.quality=="Performance" or themed.motion=="Instant" then
            for _,mark in ipairs(marks) do mark.Visible=false end
        end
    end
    extra.ultraRefreshPalette=function()lastThemeKey=nil;styles()end
    ui.connect(root.DescendantAdded,function(node) if palette then recolor(node) end end)
    local function sceneSeason(value)
        if value~="auto" then return value end
        local month=os.date("!*t").month
        return month==12 and "newyear" or month<3 and "winter" or month<6 and "spring" or month<9 and "summer" or "autumn"
    end
    local wallColors={stars=Color3.fromRGB(186,187,255),gold=Color3.fromRGB(240,189,76),rain=Color3.fromRGB(138,196,231),
        city=Color3.fromRGB(209,138,253),wave=Color3.fromRGB(112,223,221)}
    local seasonal={spring="F7AFC8",summer="FFE7A6",autumn="DB924F",winter="D4EAFF",newyear="D0FFE9"}
    local function effectQuality()
        local tier=extra.qualityTier and extra.qualityTier() or 3
        if tier==1 then return "Performance" end
        if tier==2 and profile.quality=="Ultra MAX" then return "Balanced" end
        return profile.quality
    end
    local idleSince=os.clock()
    ui.connect(input.InputBegan,function()idleSince=os.clock()end)
    ui.connect(input.InputChanged,function()if windowOpen and profile.autoFold then idleSince=os.clock() end end)
    local function animateDecor(t)
        local themed=draft or profile
        t=t*themed.wallSpeed
        local weather=sceneSeason(themed.season)
        local season=seasonal[weather]
        local primary=themed.wallpaper
        local visible=windowOpen and not extra.ultraPhotoLock and (primary~="off" or season or themed.hologram)
            and effectQuality()~="Performance" and themed.motion~="Instant"
        if not visible and not decorWasVisible then return end
        decorWasVisible=not not visible
        local budget=effectQuality()=="Ultra MAX" and 16 or 9
        for i,mark in ipairs(marks) do
            mark.Visible=visible and i<=budget and (primary~="off" or themed.hologram or i%3==0) and (not season or i%3~=0 or i<=math.max(3,math.ceil(budget*themed.seasonDensity))) or false
            if mark.Visible then
                local isSeason=season and i%3==0
                local wall=primary~="off" and not isSeason
                local fall=isSeason or primary=="rain"
                local speed=wall and .07 or .045
                local x=primary=="city" and (i-.5)/budget or (i*.382+(fall and .03 or .12)*t)%1
                local y=primary=="city" and not isSeason and .93 or fall and (i*.191+t*speed)%1 or primary=="wave" and (.50+math.sin(i+t)*.22) or ((i*.127)%1)
                mark.Position=UDim2.fromScale(x,y)
                mark.Size=UDim2.fromOffset(primary=="city" and 11 or primary=="wave" and 25 or 2+i%3,primary=="rain" and 16 or primary=="city" and (5+i%6*4) or 2+i%4)
                mark.BackgroundColor3=isSeason and Color3.fromHex(season) or wallColors[primary] or Color3.fromHex("75CEE3")
                mark.BackgroundTransparency=.77+.16*math.cos(t+i)
                mark.Rotation=isSeason and weather=="autumn" and t*25+i*18 or fall and 18 or 0
            end
        end
    end

    local captions={ultra="Ultra Max",avatarstudio="Avatar Studio",visuals="Визуалы+",vizualspp="Vizual S++",themes="Темы",settings="Настройки",allfunctions="Все функции",performance="Производительность"}
    local registry={}
    for _,id in ipairs(core.commands) do registry[id]=function()c.navigate(id)end end
    registry.nextPreset=function()return extra.ultraPremium and extra.ultraPremium.runShortcut("next")end
    registry.compare=function()return extra.ultraPremium and extra.ultraPremium.runShortcut("compare")end
    local function command(id)
        local invoke=registry[id]
        if invoke then
            local ok,msg=pcall(invoke)
            if not ok then notice("Команда прервана: "..tostring(msg):sub(1,125),"Error");return end
            signal("Select")
        end
    end
    local favorites,miniButtons={},{ }
    function rebuildFavorites()
        for i=1,6 do
            local key=profile.favorites[i]
            if favorites[i] then favorites[i].Text=captions[key] or "";favorites[i].Visible=key~=nil end
            if miniButtons[i] then miniButtons[i].Text=captions[key] or "";miniButtons[i].Visible=key~=nil end
        end
    end
    local function fold(text)
        local out={}
        for _,point in utf8.codes(text) do
            if point==1025 then point=1105 elseif point>=1040 and point<=1071 then point+=32 end
            out[#out+1]=utf8.char(point)
        end
        return string.lower(table.concat(out))
    end
    local function normalize(text)
        if #text>130 or not utf8.len(text) then return nil end
        return fold(text:match("^%s*(.-)%s*$"))
    end
    local searchBox,results,searchTargets
    local searchIndex,searchTimer
    local function runSearch()
        local query=normalize(searchBox.Text)
        if not query then return end
        if not searchIndex then
            searchIndex={}
            for id,page in pairs(c.pages) do
                if id~="ultra" then
                    searchIndex[#searchIndex+1]={id=id,name=c.pageName(id),find=fold(c.pageName(id).." "..id)}
                    for _,obj in ipairs(page:GetDescendants()) do
                        if obj:IsA("TextButton") and #obj.Text>2 and #obj.Text<=240 and utf8.len(obj.Text) then
                            searchIndex[#searchIndex+1]={id=id,name=obj.Text,object=obj,find=fold(obj.Text)}
                        end
                    end
                end
            end
        end
        local found={}
        if query~="" then
            for _,item in ipairs(searchIndex) do
                if #found>=6 then break end
                if (not item.object or item.object.Parent) and item.find:find(query,1,true) then found[#found+1]=item end
            end
        end
        searchTargets=found
        for i,row in ipairs(results) do
            row.Visible=found[i]~=nil
            row.Text=found[i] and found[i].name or ""
        end
    end

    local _,dash=ui.card("ultra","Панель Ultra Max",433)
    toast=ui.make("TextLabel",root,{Name="UltraToast",AnchorPoint=Vector2.new(.5,1),Size=UDim2.new(.70,0,0,43),
        Position=UDim2.fromScale(.5,.97),TextColor3=Color3.fromHex("F6F4EE"),BackgroundColor3=Color3.fromHex("17171E"),
        TextSize=13,TextWrapped=true,Visible=false,ZIndex=31})
    ui.round(toast,10)
    dashboard=ui.label(dash,"",0,60)
    status=ui.label(dash,"Готово",59,38)
    for i=1,6 do favorites[i]=ui.button(dash,"",98+(i-1)*37,function()command(profile.favorites[i])end) end
    ui.pair(dash,323,"Круговое меню",function()showRadial()end,"Avatar Studio",function()command("avatarstudio")end)
    ui.pair(dash,360,"Следующий пресет S++",function()command("nextPreset")end,"Сравнить S++",function()command("compare")end)
    mini=ui.make("Frame",c.body,{Name="UltraMini",BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Visible=false})
    extra.ultraMini=mini
    for i=1,2 do miniButtons[i]=ui.inline(mini,"",i-1,3,function()command(profile.favorites[i]);c.setWindowMode("Normal")end) end
    ui.inline(mini,"Развернуть",2,3,function()c.setWindowMode("Normal")end)
    local _,find=ui.card("ultra","Поиск в меню",316)
    searchBox=ui.input(find,"Например дождь, неон, пресет…",0)
    results={}
    for i=1,6 do
        results[i]=ui.button(find,"",39+(i-1)*36,function()
            local found=searchTargets and searchTargets[i]
            if not found then return end
            c.navigate(found.id)
            if found.object and found.object.Parent then
                local page=c.pages[found.id]
                page.CanvasPosition=Vector2.new(0,math.max(0,page.CanvasPosition.Y+found.object.AbsolutePosition.Y-page.AbsolutePosition.Y-30))
            end
        end)
        results[i].Visible=false;results[i].TextTruncate=Enum.TextTruncate.AtEnd
    end
    ui.connect(searchBox:GetPropertyChangedSignal("Text"),function()
        if searchTimer then task.cancel(searchTimer) end
        searchTimer=task.delay(.2,function()searchTimer=nil;if alive then runSearch() end end)
    end)
    local _,windows=ui.card("ultra","Геометрия окна и быстрый доступ",465)
    for i=1,3 do
        local left,right=core.modes[i*2-1],core.modes[i*2]
        ui.pair(windows,(i-1)*39,left,function()c.setWindowMode(left)end,right,function()c.setWindowMode(right)end)
    end
    local dimensions=ui.input(windows,"Ширина × высота, например 850x500",117)
    ui.button(windows,"Применить размеры Custom",155,function()
        -- Lua pattern character classes are byte-oriented: normalize the
        -- multi-byte multiplication sign before matching the separator.
        local inputSize=dimensions.Text:gsub("×","x")
        local w,h=inputSize:match("^%s*(%d+)%s*[xX]%s*(%d+)%s*$")
        if not w then w,h=inputSize:match("^%s*(%d+)%s+(%d+)%s*$") end
        if not w then notice("Введите ширину и высоту через x или пробел","Error");return end
        c.setDimensions(tonumber(w),tonumber(h))
    end)
    local dock
    local sides={"off","left","right","top"}
    dock=ui.button(windows,"Прикрепить к краю",193,function()
        change("dock",sides[(table.find(sides,profile.dock) or 1)%#sides+1]);dock.Text="Край · "..profile.dock
    end)
    local fav=ui.input(windows,"ID: visuals, vizualspp, avatarstudio, themes, performance",231)
    local function favorite(edit)
        local id=normalize(fav.Text)
        if not table.find(core.commands,id) then notice("Введите ID доступной страницы","Error");return end
        local set=core.cleanProfile(profile)
        local where=table.find(set.favorites,id)
        if where then table.remove(set.favorites,where) end
        if edit then table.insert(set.favorites,1,id);if #set.favorites>6 then table.remove(set.favorites) end end
        commit(set)
    end
    ui.pair(windows,269,"Избранное вверх / добавить",function()favorite(true)end,"Убрать",function()favorite(false)end)
    local function resetInterface()
        local restored=core.newProfile()
        -- Cosmetic looks and favorite animation clips are not UI preferences.
        -- Keep them when resetting layout, theme and other interface settings.
        restored.theme,restored.looks,restored.clips,restored.intro=
            "legacy",profile.looks,profile.clips,false
        draft,readyImport=nil,nil
        if closePhoto then closePhoto() end
        if restoreCamera then restoreCamera() end
        if hideIntro then hideIntro() end
        c.resetWindow();commit(restored)
        notice("Интерфейс сброшен; образы и старые профили сохранены","Success")
    end
    ui.button(windows,"Сбросить только интерфейс",309,resetInterface)
    ui.label(windows,"Drag за шапку · ◢ меняет размер · в Micro окно открывает кнопка ◆.",349,29)

    ui.button(windows,"Автосворачивание у края · 45 с",383,function()
        change("autoFold",not profile.autoFold);idleSince=os.clock()
        notice(profile.autoFold and "Включено для закреплённого окна" or "Автосворачивание выключено")
    end)
    local _,theme=ui.card("ultra","GOLD · оформление и доступность",559)
    ui.pair(theme,0,"Royal Gold",function()draft=nil;change("theme","royal")end,"Obsidian Gold",function()draft=nil;change("theme","obsidian")end)
    ui.pair(theme,37,"White Gold",function()draft=nil;change("theme","white")end,"Прежняя тема",function()draft=nil;change("theme","legacy")end)
    local function beginThemeDraft()
        if not draft then draft=setmetatable(core.partition("THEME",profile),{__index=profile}) end
        return draft
    end
    local function editTheme(key,value)
        if draft and rawget(draft,key)~=nil then
            draft[key]=value;styles();refreshDash()
        else
            change(key,value)
        end
    end
    local function cycle(key,values)
        local value=(draft or profile)[key]
        local nextValue=values[(table.find(values,value) or 1)%#values+1]
        editTheme(key,nextValue)
        return nextValue
    end
    ui.pair(theme,74,"Голограмма",function()editTheme("hologram",not (draft or profile).hologram)end,
        "Меньше движения",function()change("motion",profile.motion=="Instant" and "Normal" or "Instant")end)
    local seasonButton,wallButton
    seasonButton,wallButton=ui.pair(theme,111,"Сезон",function()
        seasonButton.Text="Сезон · "..cycle("season",{"off","spring","summer","autumn","winter","newyear","auto"})
    end,"Обои",function()wallButton.Text="Обои · "..cycle("wallpaper",{"off","stars","gold","rain","city","wave"})end)
    local motionButton,qualityButton
    motionButton,qualityButton=ui.pair(theme,148,"Анимации",function()
        motionButton.Text="Анимации · "..cycle("motion",{"Instant","Fast","Normal","Smooth"})
    end,"Качество UI",function()qualityButton.Text="UI · "..cycle("quality",{"Performance","Balanced","Ultra MAX"})end)
    local colors=ui.input(theme,"Два HEX через пробел",185)
    local fontButton
    fontButton=ui.button(theme,"Шрифт предпросмотра",222,function()
        beginThemeDraft().theme="custom"
        fontButton.Text="Шрифт · "..cycle("font",{"Gotham","SourceSans","RobotoMono"})
    end)
    ui.button(theme,"Предпросмотр цветов",260,function()
        local a,b=colors.Text:match("^%s*(%x+)%s+(%x+)%s*$")
        if not core.hex(a) or not core.hex(b) then notice("Введите два цвета из шести HEX-символов","Error");return end
        local themeDraft=beginThemeDraft()
        themeDraft.theme,themeDraft.accent,themeDraft.secondary="custom",a,b
        styles();notice("Предпросмотр темы. Нажмите «Применить» или «Отмена».")
    end)
    ui.pair(theme,298,"Применить",function()
        if draft then
            local nextSet=core.cleanProfile(profile)
            for name,value in pairs(draft) do nextSet[name]=value end
            draft=nil;commit(nextSet)
        end
    end,
        "Отмена",function()draft=nil;styles();refreshDash()end)
    ui.pair(theme,335,"Меньше прозрачности",function()editTheme("transparent",math.max(0,(draft or profile).transparent-.04))end,
        "Больше прозрачности",function()editTheme("transparent",math.min(.24,(draft or profile).transparent+.04))end)
    ui.label(theme,"При слабом контрасте цвет текста подбирается автоматически.",372,23)
    ui.pair(theme,397,"Размер текста",function()change("scale",profile.scale>=1.2 and .9 or profile.scale+.1)end,
        "Скругление",function()local radius=(draft or profile).radius;editTheme("radius",radius>=20 and 6 or radius+2)end)
    ui.pair(theme,434,"Плотность карточек",function()change("density",profile.density>=16 and 4 or profile.density+4)end,
        "Сброс темы",function()
            draft=nil
            local nextSet=core.cleanProfile(profile)
            for name,value in pairs(core.partition("THEME",core.newProfile())) do nextSet[name]=value end
            commit(nextSet)
        end)

    ui.pair(theme,471,"Скорость обоев",function()cycle("wallSpeed",{.5,1,1.5,2})end,
        "Плотность сезона",function()cycle("seasonDensity",{.25,.5,.75,1})end)
    local _,persist=ui.card("ultra","Профили, облако и обмен кодами",563)
    cloud=ui.label(persist,"",0,41)
    ui.pair(persist,43,"Запросить профиль",function()request("get")end,"Сохранить в облаке",function()request("put")end)
    ui.button(persist,"Применить загруженную копию",81,function()
        if not remoteCopy or remoteCopy.revision~=revision then notice("Нет актуальной серверной копии");return end
        local clean=remoteCopy.data;remoteCopy=nil;draft=nil
        if commit(clean) then dirty=false;setCloud("Серверная копия применена · ревизия "..tostring(revision)) end
    end)
    local bundles={{"Игра","Balanced","Fast","off","Normal"},{"Красота","Ultra MAX","Smooth","gold","Ultra Expanded"},
        {"Производительность","Performance","Instant","off","Compact"}}
    local selected=1
    local profileButton
    profileButton=ui.button(persist,"Профиль · Игра",118,function()
        selected=selected%#bundles+1
        local pack=bundles[selected]
        profileButton.Text="Профиль · "..pack[1]
        notice(table.concat({pack[1],pack[2],pack[3],pack[5]}," · "))
    end)
    ui.pair(persist,155,"Применить профиль",function()
        local tpl=bundles[selected]
        local conf=core.cleanProfile(profile);previous=core.cleanProfile(profile)
        conf.quality,conf.motion,conf.wallpaper,conf.mode=tpl[2],tpl[3],tpl[4],tpl[5]
        commit(conf)
    end,"Отменить",function()
        if previous then local current=core.cleanProfile(profile)
            current.quality,current.motion,current.wallpaper,current.mode=previous.quality,previous.motion,previous.wallpaper,previous.mode
            previous=nil;commit(current)
        end
    end)
    local typeButton,codeKind=nil,"THEME"
    typeButton=ui.button(persist,"Тип кода · THEME",192,function()
        codeKind=codeKind=="THEME" and "HUD" or codeKind=="HUD" and "UI" or "THEME"
        typeButton.Text="Тип кода · "..codeKind;readyImport=nil
    end)
    local codeBox=ui.input(persist,"Вставить или выделить код",229)
    ui.pair(persist,267,"Выдать код",function()
        codeBox.Text=core.writeCode(c.http,codeKind,core.partition(codeKind,profile)) or ""
    end,"Проверить код",function()
        local checked,why=core.readCode(c.http,codeKind,codeBox.Text)
        readyImport=checked and {text=codeBox.Text,data=checked}
        if checked then
            local names={};for name in pairs(checked) do names[#names+1]=name end;table.sort(names)
            notice("Будут изменены: "..table.concat(names,", "):sub(1,145))
        else notice(why,"Error") end
    end)
    ui.button(persist,"Применить проверенный код",304,function()
        if not readyImport or codeBox.Text~=readyImport.text then notice("Сначала проверьте код","Error");return end
        local nextSet=core.cleanProfile(profile)
        for k,v in pairs(readyImport.data) do nextSet[k]=v end
        readyImport,draft=nil,nil;commit(nextSet)
    end)

    local customSlot=1
    local customName=ui.input(persist,"Имя быстрого профиля",342)
    local customInfo=ui.label(persist,"Пользовательский слот 1",379,29)
    local function showCustom()
        local entry=profile.quick[customSlot]
        customInfo.Text="Слот "..customSlot.." · "..(entry and table.concat({entry.name,entry.quality,entry.motion,entry.mode}," / ") or "пусто")
    end
    ui.pair(persist,411,"Следующий личный слот",function()
        customSlot=customSlot%math.min(#profile.quick+1,3)+1;showCustom()
    end,"Запомнить настройки",function()
        local conf=core.cleanProfile(profile)
        local index=math.min(customSlot,#conf.quick+1)
        conf.quick[index]={name=customName.Text,quality=profile.quality,motion=profile.motion,mode=profile.mode,wallpaper=profile.wallpaper}
        if commit(conf) then customSlot=index;showCustom() end
    end)
    ui.button(persist,"Применить личный профиль",449,function()
        local entry=profile.quick[customSlot]
        if not entry then notice("Слот пуст");return end
        previous=core.cleanProfile(profile);local conf=core.cleanProfile(profile)
        for _,k in ipairs({"mode","quality","motion","wallpaper"}) do conf[k]=entry[k] end
        commit(conf);showCustom()
    end)
    local widgetLabels,widgetSelection={},1
    local widgetTitles={"FPS","Часы","Графика","Качество UI","Локальные эффекты","Допуск арены"}
    local editHUD=false
    local drag,widgetInfo
    local function settingsFor(i)
        local name=core.widgetNames[i]
        return profile.widgets[name] or core.widgetDefaults(i,profile)
    end
    for i,name in ipairs(core.widgetNames) do
        local label=ui.make("TextLabel",root,{Name=i==1 and "UltraHUD" or "UltraHUD_"..name,AnchorPoint=Vector2.new(.5,.5),
            TextWrapped=true,Active=false,TextSize=13,BackgroundColor3=Color3.fromHex("17171E"),TextColor3=Color3.fromHex("F6F4EE"),ZIndex=32,Visible=false})
        ui.round(label,8);widgetLabels[i]=label
        ui.connect(label.InputBegan,function(event)
            local w=settingsFor(i)
            if drag or not editHUD or not windowOpen or w.pinned or not label.Visible then return end
            if event.UserInputType==Enum.UserInputType.MouseButton1 or event.UserInputType==Enum.UserInputType.Touch then
                drag={input=event,origin=label.Position,start=event.Position,i=i,portrait=root.AbsoluteSize.X<root.AbsoluteSize.Y}
            end
        end)
    end
    function changeHUD()
        local size=root.AbsoluteSize
        local portrait=size.X<size.Y
        for i,label in ipairs(widgetLabels) do
            local w=settingsFor(i)
            local scale=w.scale*profile.hudSize
            local width=math.min(math.max(1,size.X),math.floor((i==3 and 174 or 130)*scale))
            local height=math.min(math.max(1,size.Y),math.floor(30*scale))
            local x,y=core.place(size.X,size.Y,width,height,portrait and w.px or w.x,portrait and w.py or w.y,"off")
            label.Visible=profile.hud and w.on and not extra.ultraPhotoLock
            label.Size=UDim2.fromOffset(width,height);label.Position=UDim2.fromOffset(x,y)
            label.BackgroundTransparency=w.alpha;label.TextColor3=Color3.fromHex(w.color);label.TextSize=math.clamp(13*scale,9,24)
            label.Active=label.Visible and editHUD and windowOpen and not w.pinned
        end
        if widgetInfo then
            local w=settingsFor(widgetSelection)
            widgetInfo.Text=widgetTitles[widgetSelection].." · "..(w.on and "виден" or "скрыт").." · "..(w.pinned and "закреплён" or "свободен")
                ..(editHUD and " · перетаскивание включено" or "")
        end
    end
    ui.connect(input.InputChanged,function(event)
        if not drag then return end
        if not windowOpen or not editHUD or extra.ultraPhotoLock then drag=nil;return end
        local touch=drag.input.UserInputType==Enum.UserInputType.Touch
        if (touch and event~=drag.input) or (not touch and event.UserInputType~=Enum.UserInputType.MouseMovement) then return end
        local size=root.AbsoluteSize
        if drag.portrait~=(size.X<size.Y) then drag=nil;return end
        local w=settingsFor(drag.i)
        if w.pinned or not w.on then drag=nil;return end
        local delta=event.Position-drag.start
        w[drag.portrait and "px" or "x"]=math.clamp((drag.origin.X.Offset+delta.X)/math.max(1,size.X),0,1)
        w[drag.portrait and "py" or "y"]=math.clamp((drag.origin.Y.Offset+delta.Y)/math.max(1,size.Y),0,1)
        profile.widgets[core.widgetNames[drag.i]]=w
        if not drag.dirty then drag.dirty=true;extra.ultraChanged() end
        changeHUD()
    end)
    ui.connect(input.InputEnded,function(event)
        if drag and event==drag.input then drag=nil;extra.ultraChanged() end
    end)
    ui.connect(root:GetPropertyChangedSignal("AbsoluteSize"),function()drag=nil;changeHUD()end)
    local _,builder=ui.card("performance","Конструктор HUD",352)
    widgetInfo=ui.label(builder,"",0,34)
    local function editWidget(fn)
        local conf=core.cleanProfile(profile)
        local w=table.clone(settingsFor(widgetSelection))
        fn(w);conf.widgets[core.widgetNames[widgetSelection]]=w
        commit(conf)
    end
    ui.pair(builder,36,"Выбрать виджет",function()widgetSelection=widgetSelection%#widgetLabels+1;changeHUD()end,
        "Показать / скрыть",function()editWidget(function(w)w.on=not w.on end)end)
    ui.pair(builder,74,"Перемещать виджеты",function()editHUD=not editHUD;drag=nil;changeHUD()end,
        "Закрепить / открепить",function()editWidget(function(w)w.pinned=not w.pinned end)end)
    ui.pair(builder,112,"Уменьшить виджет",function()editWidget(function(w)w.scale=math.max(.7,w.scale-.1)end)end,
        "Увеличить виджет",function()editWidget(function(w)w.scale=math.min(1.6,w.scale+.1)end)end)
    local colorBox=ui.input(builder,"HEX текста выбранного виджета",150)
    ui.pair(builder,187,"Цвет виджета",function()
        if core.hex(colorBox.Text) then editWidget(function(w)w.color=colorBox.Text end) else notice("Введите шесть HEX-символов") end
    end,"Прозрачность фона",function()editWidget(function(w)w.alpha=w.alpha>=.8 and .1 or math.min(.9,w.alpha+.15)end)end)
    ui.button(builder,"Сбросить выбранный виджет",225,function()
        local conf=core.cleanProfile(profile);conf.widgets[core.widgetNames[widgetSelection]]=nil;commit(conf)
    end)
    ui.label(builder,"Включите HUD. Положение хранится отдельно для портретного и альбомного экрана.",263,46)
    local _,metrics=ui.card("performance","Монитор · фактические данные клиента",364)
    local stats=ui.label(metrics,"",0,68)
    local plot=ui.make("Frame",metrics,{Position=UDim2.fromOffset(0,72),Size=UDim2.new(1,0,0,68),BorderSizePixel=0,BackgroundTransparency=.7})
    local bars={}
    for i=1,24 do bars[i]=ui.make("Frame",plot,{AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale((i-1)/24,1),
        BorderSizePixel=0,Size=UDim2.fromScale(.029,0),BackgroundColor3=Color3.fromHex("D9AB46")}) end
    ui.pair(metrics,151,"История FPS вкл./выкл.",function()change("monitor",not profile.monitor);table.clear(history)end,
        "HUD вкл./выкл.",function()change("hud",not profile.hud)end)
    ui.pair(metrics,190,"− Масштаб HUD",function()change("hudSize",math.max(.8,profile.hudSize-.1))end,
        "+ Масштаб HUD",function()change("hudSize",math.min(1.5,profile.hudSize+.1))end)
    ui.pair(metrics,229,"S++ · Auto",function()
        if extra.ultraPremium then extra.ultraPremium.setQuality("Auto");notice("S++: штатная адаптация качества включена","Success") end
    end,"Штатное качество S++",function()command("vizualspp")end)
    ui.pair(metrics,268,"Показать последнее сообщение",function() notice(log[#log] or "Сообщений пока нет") end,
        "Часы в HUD",function()
            local conf=core.cleanProfile(profile);local w=settingsFor(2)
            conf.widgets.clock=table.clone(w);conf.widgets.clock.on=not w.on;conf.hudTime=not w.on;commit(conf)
        end)
    local latestFPS
    function refreshDash()
        local gfx=extra.ultraPremium
        local format=gfx and gfx.mode=="premium" and ("S++ · "..gfx.getQuality()) or (gfx and gfx.mode=="original" and "Roblox" or "Визуалы+")
        if gfx and gfx.mode=="premium" and gfx.qualityStatus then
            local tier,why=gfx.qualityStatus()
            format="S++ · "..tier.." · "..why
        end
        local fps=latestFPS and ("%.0f FPS · %.1f мс/кадр"):format(latestFPS,1000/latestFPS) or "FPS: измерение недоступно"
        local pbr=storage:FindFirstChild("TimkaVizualAssets") and "PBR · пакет найден" or "PBR · пакета нет"
        local arena=world:GetAttribute("TimkaArenaRetreatEnabled")==true and player:GetAttribute("TimkaRetreatParticipant")==true
        dashboard.Text=table.concat({format,(draft or profile).quality,fps}," · ").."\n"..pbr
            ..(arena and " · сервер разрешил способность" or " · уход требует допуска")
        if profile.hud then
            local texts={fps,os.date("%H:%M"),format,"UI · "..profile.quality,
                avatar and avatar.fitted() and "Примерка включена" or "Примерка выключена",arena and "Арена · допуск" or "Арена · без допуска"}
            for i,label in ipairs(widgetLabels) do if label.Visible then label.Text=texts[i] end end
        end
        stats.Text=("%s\nTween Ultra: %d · история: %d/24"):format(fps,extra.ultraTweens.count(),#history)
        plot.Visible=profile.monitor
        if profile.monitor then
            for i,bar in ipairs(bars) do bar.Size=UDim2.fromScale(.029,math.clamp((history[i] or 0)/120,0,1)) end
        end
    end
    ui.cleanup(extra.subscribeFPS(function(fps)
        latestFPS=fps and fps>0 and fps or nil
        if latestFPS and profile.monitor then
            if #history==24 then table.remove(history,1) end
            history[#history+1]=latestFPS
        end
        if windowOpen or profile.hud then refreshDash() end
        if avatar then avatar.style() end
    end))

    local _,soundPage=ui.card("ultra","Звуки и первый запуск",156)
    audioNotice=ui.label(soundPage,"Звук выключен по умолчанию",0,24)
    ui.pair(soundPage,26,"Вкл./выкл. звук",function()
        change("mute",not profile.mute)
        if profile.mute then sound:Stop();audioNotice.Text="Звук выключен" else signal("Select") end
    end,"Громкость +",function()change("volume",profile.volume>=.9 and .1 or math.min(1,profile.volume+.15));audioNotice.Text=("Громкость %.0f%%"):format(profile.volume*100)end)
    ui.button(soundPage,"Заставка при первом открытии",66,function()change("intro",not profile.intro);notice(profile.intro and "Заставка включена" or "Заставка выключена")end)
    local intro=ui.make("Frame",c.header,{Name="UltraIntro",Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromHex("17171E"),Visible=false,ZIndex=30})
    local logo=ui.make("TextLabel",intro,{Size=UDim2.new(1,-88,1,0),Text="♛  TIMKA GOLD",TextColor3=Color3.fromHex("F2D68A"),
        Font=Enum.Font.GothamBold,TextSize=17,BackgroundTransparency=1,ZIndex=31})
    local skip=ui.make("TextButton",intro,{Size=UDim2.fromOffset(75,32),Position=UDim2.new(1,-80,.5,-16),Text="Пропустить",ZIndex=32})
    ui.round(skip,8)
    hideIntro=function() intro.Visible=false end
    local openedOnce=false
    ui.connect(skip.Activated,hideIntro)
    extra.ultraVisibility=function(open)
        windowOpen=open;idleSince=os.clock()
        if not open then editHUD=false;drag=nil end
        changeHUD()
        if open and not openedOnce then
            openedOnce=true
            if profile.intro and profile.motion~="Instant" then
                intro.Visible=true;logo.TextTransparency=.7
                ui.tween(logo,.26,{TextTransparency=0});task.delay(1.15,function()if alive then hideIntro() end end)
            end
            signal("Open")
        end
        if not open then
            hideIntro();toast.Visible=false
            if radial then radial.Visible=false end
            if draft then draft=nil;styles() end
            if restoreCamera then restoreCamera() end
        end
        updateAvatar()
    end

    radial=ui.make("Frame",root,{Name="UltraRadial",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.51),
        Size=UDim2.fromOffset(290,270),BackgroundColor3=Color3.fromHex("17171E"),Visible=false,ZIndex=38})
    ui.round(radial,28)
    local exit=ui.make("TextButton",radial,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(85,37),Text="Закрыть",ZIndex=40})
    ui.round(exit,10);ui.connect(exit.Activated,function()radial.Visible=false end)
    local petals={}
    for i=1,6 do
        local angle=(i-1)*math.pi/3
        local petal=ui.make("TextButton",radial,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5+math.cos(angle)*.33,.5+math.sin(angle)*.38),
            Size=UDim2.fromOffset(81,40),TextSize=12,TextWrapped=true,ZIndex=39})
        petals[i]=petal;ui.round(petal,9)
        ui.connect(petal.Activated,function()radial.Visible=false;command(profile.favorites[i])end)
    end
    showRadial=function()
        local bounds=root.AbsoluteSize
        radial.Size=UDim2.fromOffset(math.clamp(bounds.X-12,1,290),math.clamp(bounds.Y-12,1,270))
        for i,petal in ipairs(petals) do local id=profile.favorites[i];petal.Visible=id~=nil;petal.Text=captions[id] or "" end
        radial.Visible=not radial.Visible
    end
    ui.connect(input.InputBegan,function(event,taken)
        if taken or input:GetFocusedTextBox() or (photoMenu and photoMenu.Visible) then return end
        if input:IsKeyDown(Enum.KeyCode.LeftAlt) then
            if event.KeyCode==Enum.KeyCode.U then showRadial()
            elseif event.KeyCode==Enum.KeyCode.Backspace then resetInterface();c.navigate("ultra") end
        end
    end)

    local _,cameraPage=ui.card("ultra","Cinematic Camera Pro и Photo Mode",238)
    local lease, photo=false,false
    local cameraYaw,cameraRange,cameraFov=.3,9,55
    local function acquire(camera)
        local old={ray=RaycastParams.new(),cam=camera,changed=camera.CameraType,subject=camera.CameraSubject,frame=camera.CFrame,focus=camera.Focus,fov=camera.FieldOfView,
            applied=nil,appliedFocus=nil,appliedFov=nil}
        old.ray.FilterType=Enum.RaycastFilterType.Exclude;old.ray.RespectCanCollide=true
        camera.CameraType=Enum.CameraType.Scriptable
        return old
    end
    restoreCamera=function(yieldOwnership)
        if not lease then return end
        local old=lease
        lease=false
        local camera=old.cam
        if not yieldOwnership and camera.Parent and camera.CameraType==Enum.CameraType.Scriptable then
            if old.applied and camera.CFrame==old.applied then camera.CFrame=old.frame end
            if camera.Focus==old.appliedFocus then camera.Focus=old.focus end
            if camera.FieldOfView==old.appliedFov then camera.FieldOfView=old.fov end
            camera.CameraType=old.changed
        end
    end
    local function orbit()
        if lease then restoreCamera();return end
        if world:GetAttribute("TimkaUltraCinematicAllowed")~=true then notice("Орбита доступна при разрешении сервера своего мира","Error");return end
        local camera=world.CurrentCamera
        if not camera or camera.CameraType==Enum.CameraType.Scriptable then notice("Камерой уже управляет другая система");return end
        lease=acquire(camera)
    end
    photoMenu=ui.make("Frame",root,{Visible=false,AnchorPoint=Vector2.new(.5,0),Position=UDim2.fromScale(.5,.03),Size=UDim2.fromOffset(250,40),
        BackgroundTransparency=1,ZIndex=45})
    local shotId,taking=0,false
    local filterEffect,photoFilter
    local deathWire
    local hiddenForPhoto={}
    local photoOwned=false
    closePhoto=function()
        if not photo then return end
        if deathWire then deathWire:Disconnect();deathWire=nil end
        shotId+=1;taking=false
        if filterEffect then filterEffect:Destroy();filterEffect=nil end
        photo=false;extra.ultraPhotoLock=nil;photoMenu.Visible=false
        for node,visible in pairs(hiddenForPhoto) do if node.Parent then node.Visible=visible end end
        table.clear(hiddenForPhoto)
        if photoOwned then restoreCamera();photoOwned=false end
        changeHUD();updateAvatar()
    end
    local showPhoto=function()
        if photo then closePhoto();return end
        photo=true;extra.ultraPhotoLock=true
        local hum=player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        if hum then deathWire=hum.Died:Connect(function()closePhoto();restoreCamera()end) end
        for _,node in ipairs(root:GetChildren()) do
            if node~=photoMenu and node:IsA("GuiObject") then hiddenForPhoto[node]=node.Visible;node.Visible=false end
        end
        if not lease and world.CurrentCamera and world:GetAttribute("TimkaUltraCinematicAllowed")==true
            and world.CurrentCamera.CameraType~=Enum.CameraType.Scriptable then lease=acquire(world.CurrentCamera);photoOwned=true end
        if photoFilter and world.CurrentCamera then
            filterEffect=Instance.new("ColorCorrectionEffect")
            filterEffect.Name="TimkaLocalPhotoFilter";filterEffect.TintColor=Color3.fromRGB(255,244,227)
            filterEffect.Contrast=.04;filterEffect.Saturation=-.05;filterEffect.Parent=world.CurrentCamera
        end
        photoMenu.Visible=true;updateAvatar()
    end
    ui.inline(photoMenu,"Вернуть UI",0,2,closePhoto).ZIndex=46
    ui.inline(photoMenu,"Снимок",1,2,function()
        if taking then return end
        local available,capture=pcall(game.GetService,game,"CaptureService")
        if not available or not capture then notice("Снимок недоступен на этом клиенте");return end
        taking=true;shotId+=1;local ticket=shotId;photoMenu.Visible=false
        task.spawn(function()
            run.RenderStepped:Wait()
            if not alive or not photo or shotId~=ticket then return end
            local ok=pcall(capture.CaptureScreenshot,capture,function(id)
                if not alive or shotId~=ticket or not taking then return end
                taking=false;photoMenu.Visible=photo
                if type(id)=="string" and #id>0 then pcall(capture.PromptSaveCapturesToGallery,capture,{id},function()end) end
            end)
            if not ok then taking=false;photoMenu.Visible=photo;notice("CaptureService недоступен. Композиция кадра сохранена на экране") end
            task.delay(6,function()if alive and taking and shotId==ticket then shotId+=1;taking=false;photoMenu.Visible=photo end end)
        end)
    end).ZIndex=46
    ui.pair(cameraPage,0,"Камера Pro",orbit,"Фото · скрыть TIMKA",showPhoto)
    ui.pair(cameraPage,38,"Повернуть ←",function()cameraYaw-=.42 end,"Повернуть →",function()cameraYaw+=.42 end)
    ui.pair(cameraPage,76,"Ближе / дальше",function()cameraRange=cameraRange>=12 and 6 or cameraRange+2 end,
        "Сменить FOV",function()cameraFov=cameraFov>=70 and 42 or cameraFov+7 end)
    ui.label(cameraPage,"Орбита следует за своим персонажем. Для неё требуется разрешение карты.",115,31)
    ui.button(cameraPage,"Тёплый фотофильтр вкл./выкл.",151,function()
        photoFilter=not photoFilter;notice(photoFilter and "Тёплый фильтр при следующем снимке" or "Естественный цвет снимка")
    end)
    ui.connect(player.CharacterRemoving,function()closePhoto();restoreCamera()end)
    ui.connect(world:GetPropertyChangedSignal("CurrentCamera"),function()closePhoto();restoreCamera()end)
    ui.connect(input.InputBegan,function(event,taken)
        if not taken and photo and event.KeyCode==Enum.KeyCode.Escape then closePhoto() end
    end)

    avatar=Bundle.ultraAvatar({core=core,ui=ui,player=player,http=c.http,profile=function()return profile end,effectQuality=effectQuality,commit=commit})
    function updateAvatar()
        if avatar and not alive then avatar.visible(false);return end
        if avatar then
            if focusPage=="avatarstudio" and windowOpen and not c.pages.avatarstudio:FindFirstChild("Card_1") then searchIndex=nil end
            avatar.visible(focusPage=="avatarstudio" and windowOpen and profile.mode~="Mini" and profile.mode~="Micro" and not photo)
        end
    end
    extra.ultraPage=function(id)
        focusPage=id
        if palette then for _,node in pairs(c.navButtons) do recolor(node) end end
        updateAvatar()
    end
    extra.ultraOldTheme=function()
        draft=nil
        if profile.theme~="legacy" then change("theme","legacy") else styles() end
    end
    local elapsed=0
    ui.connect(run.RenderStepped,function(dt)
        if lease then
            local camera=world.CurrentCamera
            if not camera or camera~=lease.cam or camera.CameraType~=Enum.CameraType.Scriptable
                or world:GetAttribute("TimkaUltraCinematicAllowed")~=true then
                restoreCamera()
            elseif camera.CameraSubject~=lease.subject or (lease.applied and (camera.CFrame~=lease.applied or camera.Focus~=lease.appliedFocus)) then
                restoreCamera(true)
            elseif lease.appliedFov and camera.FieldOfView~=lease.appliedFov then
                restoreCamera()
            elseif not photo then
                local char=player.Character
                local hrp=char and char:FindFirstChild("HumanoidRootPart")
                local hum=char and char:FindFirstChildOfClass("Humanoid")
                if not hum or hum.Health<=0 or not hrp then restoreCamera()
                else
                    local target=hrp.Position+Vector3.new(0,2,0)
                    local delta=Vector3.new(math.sin(cameraYaw)*cameraRange,2.1,math.cos(cameraYaw)*cameraRange)
                    if lease.char~=char then lease.ray.FilterDescendantsInstances={char};lease.char=char end
                    local result=world:Raycast(target,delta,lease.ray)
                    if result then delta=delta.Unit*math.max(.25,result.Distance-.45) end
                    local goal=CFrame.lookAt(target+delta,target)
                    camera.CFrame=camera.CFrame:Lerp(goal,profile.motion=="Instant" and 1 or 1-math.exp(-math.min(dt,.1)*12))
                    camera.Focus=CFrame.new(target);camera.FieldOfView=cameraFov
                    lease.applied,lease.appliedFov,lease.appliedFocus=camera.CFrame,camera.FieldOfView,camera.Focus
                end
            end
        end
        elapsed+=dt
        if elapsed>=.083 then
            if windowOpen and profile.autoFold and profile.dock~="off" and not photo and not lease and not draft and not editHUD and not input:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
                and not (avatar and avatar.fitted()) and not radial.Visible and focusPage~="avatarstudio" and not input:GetFocusedTextBox() and not input.OnScreenKeyboardVisible and os.clock()-idleSince>=45 then
                idleSince=os.clock();c.setWindowMode("Micro")
            end
            animateDecor(os.clock());avatar.step(math.min(elapsed,.18));elapsed=0
        end
    end)
    ui.connect(storage.ChildAdded,bindRemote)
    ui.connect(storage.ChildRemoved,function(node)
        if node==endpoint then
            if reply then reply:Disconnect();reply=nil end
            endpoint,pending,revision=nil,nil,nil
            setCloud("Сеанс · соединение закрыто")
        end
    end)
    ui.cleanup(function()
        alive=false
        if reply then reply:Disconnect() end
        if searchTimer then task.cancel(searchTimer);searchTimer=nil end
        closePhoto();restoreCamera();sound:Stop()
        extra.ultraPage,extra.ultraVisibility,extra.ultraOldTheme,extra.ultraThemeColor,extra.ultraRefreshPalette=nil,nil,nil,nil,nil
    end)
    local server=storage:FindFirstChild(remoteNames)
    if server then bindRemote(server) else setCloud("Сеанс · сервер Ultra Max отсутствует") end
    c.applyWindow();styles();changeHUD();rebuildFavorites();refreshDash()
end

]===========]},
}

local mainSource = [===========[
local shaderSchema = Bundle.profile()
local shaderLooks = Bundle.looks()
local shaderDynamics = Bundle.dynamics()
if game:GetService("RunService"):IsServer() then
    Bundle.arenaKnockback()
    Bundle.arenaRetreat()
    Bundle.ultraStorage(Bundle.ultraCore())
    Bundle.server(shaderSchema)
    return
end
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
local player = Players.LocalPlayer
if not player then
    local waited = 0
    while not Players.LocalPlayer and waited < 12 do
        task.wait(.25)
        waited += .25
    end
    player = Players.LocalPlayer
end
if not player then error("TIMKA: LocalPlayer недоступен") end
local playerGui = player:WaitForChild("PlayerGui", 20)
if not playerGui then error("TIMKA: PlayerGui не появился") end
updateStage("Игрок готов; подготавливаем основное меню")

-- REBUILD: do not destroy the previous working menu before the replacement is ready.
local oldGui = playerGui:FindFirstChild("CompactMenu")

local bootGui = Instance.new("ScreenGui")
bootGui.Name = "TimkaStartupMessage"
bootGui.ResetOnSpawn = false
bootGui.DisplayOrder = 10000
local staleBoot = playerGui:FindFirstChild(bootGui.Name)
if staleBoot then staleBoot:Destroy() end
bootGui.Parent = playerGui
local bootText = Instance.new("TextLabel")
bootText.Size = UDim2.new(0.8, 0, 0, 96)
bootText.Position = UDim2.new(0.1, 0, 0.5, -48)
bootText.BackgroundColor3 = Color3.fromRGB(12, 18, 34)
bootText.TextColor3 = Color3.fromRGB(65, 221, 255)
bootText.TextWrapped = true
bootText.TextSize = 16
bootText.Font = Enum.Font.GothamBold
bootText.Text = "ОТ ТИМКИ | Загрузка Neon UI..."
bootText.Parent = bootGui
Instance.new("UICorner", bootText).CornerRadius = UDim.new(0, 14)

local cleanupOnFailure
local ok, err = xpcall(function()
    -- Reduce register pressure without dropping any user-facing features.
    local __TIMKA_MAIN_F = {} -- helper-function registry
    local __TIMKA_MAIN_S = {} -- persistent per-session UI / gameplay state
    updateStage("Запускаем страницы и графические системы")
    local saveFileName = "timka_settings_v8.json"
    local defaults = {
        espEnabled = false, aimEnabled = false, infJumpEnabled = false,
        aim360 = true, autoReturn = false, espColor = {255, 255, 255},
        fovRadius = 150, smoothness = 0.15, customSpeed = 16,
        customJump = 50, customSize = 1, gazeESPEnabled = false,
        nearDistance = 60, preferVisible = true, preferLooking = true,
        ignoreFriends = true, distanceColors = true, greenFriends = true,
        spinEnabled = false, spinSpeed = 1500,
        hitboxEnabled = false, hitboxSize = 10,
        wallbangEnabled = false, antiFlingEnabled = false,
        theme = "cyan",
        menuWidth = 950, menuHeight = 515,
        espBoxes = true, espTracers = true, espHealth = true,
        espNames = true, espMeters = true, espFriendTag = true,
        espHighlight = false, espPaletteVersion = 0,
        menuTransparency = 0,
        flingAllSkipFriends = true, flingAllSkipWhitelist = true,
        popupEnabled = true, popupBehindWalls = false,
        popupHold = 0, popupRadius = 35, popupCenter = false,
        fpsOverlay = true,
        speedOverride = false, jumpOverride = false,
        cameraOverride = "game", silentWalk = false, stealthMode = false,
        stagedTP = true, tpStep = 20, tpDelay = 0.06, stealthRadius = 120,
        retreatDistance = 28, retreatFov = 100, retreatDiagnostics = false
    }
    -- Настройки нового раздела храним отдельно от старых опций.
    local visualDefaults = {
        trail = "off", trailColor = {45, 220, 255}, trailLength = 1,
        trailBrightness = 1, weather = "off", weatherPower = 0.5,
        weatherColor = {180, 220, 255}, sky = "default",
        light = "default", brightness = 2, contrast = 0,
        saturation = 0, aura = "off", auraColor = {115, 95, 255},
        fps = "off", cinematic = false, nightVision = false,
        magic = false, magicColor = {155, 100, 255},
        hd = "original", hdStrength = 0.6,
        jumpCircle = false, jumpColor = {165, 105, 255},
        jumpRadius = 3, jumpLife = 0.65,
        skinEnabled = false, skinOpacity = 0.45,
        skinColor = {165, 105, 255}, skinAll = false,
        auraBallEnabled = false, auraBallColor = {255, 90, 225},
        auraBallSize = 5, auraBallGlow = 0.75,
        auraRingEnabled = true, auraArcsEnabled = true,
        auraParticlesEnabled = true, auraSpin = 1.1,
        ambientEnabled = false, ambientStrength = 0.4,
        skyCycle = false, skyCycleMinutes = 10, particleDensity = 1
    }
    -- Единственная схема настроек. Старые JSON получают отсутствующие поля.
    defaults.shaders = shaderSchema.clean({}).shaders
    defaults.schemaVersion = 32
    __TIMKA_MAIN_F.settingsCopy = function(schema, data)
        local result = {}
        data = type(data) == "table" and data or {}
        for key, fallback in pairs(schema) do
            local value = data[key]
            if type(fallback) == "table" then
                result[key] = __TIMKA_MAIN_F.settingsCopy(fallback, value)
            elseif type(value) == type(fallback) then
                if type(value) ~= "number" or (value == value and math.abs(value) < math.huge) then
                    result[key] = value
                else
                    result[key] = fallback
                end
            else
                result[key] = fallback
            end
        end
        return result
    end
    __TIMKA_MAIN_F.readSettingsFile = function(path)
        if type(readfile) ~= "function" or type(isfile) ~= "function" then return nil end
        local success, data = pcall(function()
            if not isfile(path) then return nil end
            return HttpService:JSONDecode(readfile(path))
        end)
        if success and type(data) == "table" then return data end
        if not success then warn("TIMKA: ошибка чтения " .. path .. " • " .. tostring(data)) end
    end
    local loadedSettings = __TIMKA_MAIN_F.readSettingsFile(saveFileName)
        or __TIMKA_MAIN_F.readSettingsFile(saveFileName .. ".bak") or {}
    if not next(loadedSettings) then
        local session=player:GetAttribute("TimkaStudioVisualSession50")
        if type(session)=="string" and #session<=shaderSchema.maxJsonBytes then
            local valid,data=pcall(HttpService.JSONDecode,HttpService,session)
            if valid and type(data)=="table" then loadedSettings=data end
        end
    end
    local settings = __TIMKA_MAIN_F.settingsCopy(defaults, loadedSettings)
    if type(loadedSettings.interface)=="table" then
        local valid=shaderSchema.clean(loadedSettings).interface
        for key,value in pairs(valid) do settings[key]=value end
    end
    settings.visuals = __TIMKA_MAIN_F.settingsCopy(visualDefaults, loadedSettings.visuals)
    if type(loadedSettings.shaders) ~= "table" then
        local migrated = __TIMKA_MAIN_F.readSettingsFile("timka_shaders_v1.json")
        if not migrated then
            local legacy = player:GetAttribute("TimkaStudioShaderProfile3")
            if type(legacy) == "string" then
                local success, data = pcall(HttpService.JSONDecode, HttpService, legacy)
                if success and type(data) == "table" then migrated = data end
            end
        end
        if migrated then settings.shaders = __TIMKA_MAIN_F.settingsCopy(defaults.shaders, migrated) end
    end
    settings.schemaVersion = 50
    settings.premium = shaderSchema.cleanPremium(loadedSettings.premium)
    settings.shaders = shaderSchema.clean({schemaVersion=loadedSettings.schemaVersion or 32,
        shaders=loadedSettings.shaders or settings.shaders}).shaders
    local lastSavedSettings
    if next(loadedSettings) then
        local success, encoded = pcall(HttpService.JSONEncode, HttpService, loadedSettings)
        if success then lastSavedSettings = encoded end
    end
    -- Старый стандартный красный ESP обновляем до нового белого.
    -- Любой вручную настроенный цвет пользователя сохраняется.
    if (tonumber(settings.espPaletteVersion) or 0) < 1 then
        local old = settings.espColor
        if type(old) == "table" and tonumber(old[1]) == 255
            and tonumber(old[2]) == 65 and tonumber(old[3]) == 95 then
            settings.espColor = {255, 255, 255}
        end
        settings.espPaletteVersion = 1
    end
    for _, key in ipairs({"espColor"}) do
        local value = settings[key]
        if type(value) ~= "table" then value = defaults[key] end
        local safe = {}
        for i=1,3 do
            local number = tonumber(value[i])
            safe[i] = number and number == number
                and math.clamp(math.floor(number + 0.5), 0, 255) or defaults[key][i]
        end
        settings[key] = safe
    end
    for _, key in ipairs({"trailColor","weatherColor","auraColor","magicColor","jumpColor","skinColor","auraBallColor"}) do
        local value = settings.visuals[key]
        local fallback = visualDefaults[key]
        if type(value) ~= "table" then value = fallback end
        local safe = {}
        for i=1,3 do
            local number = tonumber(value[i])
            safe[i] = number and number == number
                and math.clamp(math.floor(number + 0.5), 0, 255) or fallback[i]
        end
        settings.visuals[key] = safe
    end
    local visuals = settings.visuals
    local amount = tonumber(visuals.particleDensity)
    visuals.particleDensity = amount and amount == amount
        and math.clamp(amount, 0, 1) or 1
    for key, range in pairs({
        brightness={0,5},contrast={-1,1},saturation={-1,1},hdStrength={0,1},
        ambientStrength={0,1},weatherPower={0.1,1},skyCycleMinutes={2,60},
        trailLength={0.2,3},trailBrightness={0.5,4},jumpRadius={1.5,8},jumpLife={0.25,1.5},
        skinOpacity={0,0.95},auraBallSize={2,12},auraBallGlow={0,1},auraSpin={0,5}
    }) do visuals[key] = math.clamp(visuals[key],range[1],range[2]) end
    for key, choices in pairs({
        light={"default","fullbright","warm","day","cave"},
        sky={"default","clear","sunrise","sunset","stars","space","anime","aurora","warmbox"},
        weather={"off","rain","heavy","snow","storm","fog"},
        hd={"original","hd","ultra","film"},fps={"off","beauty","balance","max"}
    }) do
        if not table.find(choices,visuals[key]) then visuals[key] = visualDefaults[key] end
    end
    local extrasAPI = {}  -- связи между интерфейсом и декоративными модулями
    extrasAPI.ultraCore = Bundle.ultraCore()
    extrasAPI.ultraState = extrasAPI.ultraCore.newProfile()
    extrasAPI.ultraState.mode = "Custom"
    extrasAPI.ultraState.width = math.clamp(tonumber(settings.menuWidth) or 950,240,1600)
    extrasAPI.ultraState.height = math.clamp(tonumber(settings.menuHeight) or 515,190,1100)
    extrasAPI.ultraTweens = Bundle.ultraTweens({service=TweenService,motion=function()return extrasAPI.ultraState.motion end})
    extrasAPI.particleRates = setmetatable({}, {__mode="k"})
    function extrasAPI.particleFactor()
        local quality = visuals.fps == "max" and 0.12 or (visuals.fps == "balance" and 0.55 or 1)
        local graphics=extrasAPI.graphics
        local D=settings.shaders
        if graphics and D.enabled and D.preset~="original" and not graphics.bypass and not graphics.premiumPaused then
            quality=math.min(quality,({.22,.42,.66,.85,1})[graphics.quality()])
        end
        return visuals.particleDensity * quality
    end
    function extrasAPI.setParticleRate(emitter, rate)
        extrasAPI.particleRates[emitter] = rate
        emitter.Rate = rate * extrasAPI.particleFactor()
    end
    function extrasAPI.refreshParticles()
        for emitter,rate in pairs(extrasAPI.particleRates) do
            if emitter.Parent then emitter.Rate = rate * extrasAPI.particleFactor()
            else extrasAPI.particleRates[emitter] = nil end
        end
    end
    function extrasAPI.qualityTier()
        local graphics=extrasAPI.graphics
        if graphics and settings.shaders.enabled and settings.shaders.preset~="original" and not graphics.bypass and not graphics.premiumPaused then
            return math.clamp(graphics.quality()-1,1,3)
        end
        if visuals.fps == "max" then return 1 end
        if visuals.fps == "balance" then return 2 end
        return 3
    end
    local active = true
    __TIMKA_MAIN_F.saveNotice = function(message)
        extrasAPI.saveMessage = message
        if extrasAPI.shaderSaveStatus and extrasAPI.shaderSaveStatus.Parent then extrasAPI.shaderSaveStatus.Text=message end
        if extrasAPI.settingsSaveStatus and extrasAPI.settingsSaveStatus.Parent then
            extrasAPI.settingsSaveStatus.Text = message
        end
    end
    local saveSettings
    local sendRemote=function() end
    __TIMKA_MAIN_F.scheduleSave = function(delay)
        if extrasAPI.saveScheduled then return end
        extrasAPI.saveScheduled = true
        task.delay(delay, function()
            extrasAPI.saveScheduled = false
            if active and extrasAPI.saveQueued then saveSettings(true) end
        end)
    end
    saveSettings = function(immediate)
        extrasAPI.saveQueued = true
        sendRemote()
        if type(writefile) ~= "function" then
            __TIMKA_MAIN_F.saveNotice("Настройки действуют в этом сеансе • запись файла недоступна")
            return
        end
        if not immediate then
            __TIMKA_MAIN_F.scheduleSave(0.7)
            return
        end
        local success, message = pcall(function()
            local data=table.clone(settings)
            data.shaders=extrasAPI.previewBase or settings.shaders
            local encoded = HttpService:JSONEncode(data)
            if lastSavedSettings and lastSavedSettings ~= encoded then
                writefile(saveFileName .. ".bak", lastSavedSettings)
            end
            writefile(saveFileName, encoded)
            lastSavedSettings = encoded
        end)
        if success then
            extrasAPI.saveQueued = false
            __TIMKA_MAIN_F.saveNotice("Настройки сохранены")
            if extrasAPI.premiumSaveRevision then extrasAPI.premiumStorageStatus="Пресеты сохранены в файле настроек" end
        else
            __TIMKA_MAIN_F.saveNotice("Ошибка сохранения • изменения ожидают повтора")
            warn("TIMKA: настройки не записаны • " .. tostring(message))
            if active then __TIMKA_MAIN_F.scheduleSave(3) end
        end
    end

    -- Одно и то же содержимое файла в серверном Script запускает хранилище.
    -- Если серверного Script нет, остаётся файловый механизм исходного проекта.
    do
        local replication=game:GetService("ReplicatedStorage")
        local request=HttpService:GenerateGUID(false)
        local remote,ready,loaded,serial=nil,false,false,0
        local pendingEncoded,sendScheduled=nil,false
        local premiumSerial,premiumRevision
        local function flushRemote()
            if not pendingEncoded or not ready or not remote or not remote.Parent then return end
            serial+=1
            if extrasAPI.premiumSaveRevision and remote:GetAttribute("TimkaPremiumRevision") == 1 then
                premiumSerial,premiumRevision=serial,extrasAPI.premiumSaveRevision
            end
            remote:FireServer("save",request,serial,pendingEncoded)
            pendingEncoded=nil
        end
        local function interfaceProfile()
            local values={}
            for key in pairs(shaderSchema.interfaceDefaults) do values[key]=settings[key] end
            return values
        end
        local baseline=shaderSchema.clean({schemaVersion=50,shaders=settings.shaders,visuals=settings.visuals,
            interface=interfaceProfile(),premium=settings.premium})
        local key="TimkaStudioVisualSession50"
        local remoteConnection,childConnection
        local function profile()
            return shaderSchema.clean({schemaVersion=50,shaders=extrasAPI.previewBase or settings.shaders,visuals=settings.visuals,
                interface=interfaceProfile(),premium=settings.premium})
        end
        sendRemote=function()
            local data=profile()
            local ok,encoded=pcall(HttpService.JSONEncode,HttpService,data)
            if not ok or #encoded>shaderSchema.maxJsonBytes then return end
            player:SetAttribute(key,encoded)
            pendingEncoded=encoded
            if not sendScheduled then
                sendScheduled=true
                task.delay(.65,function()
                    sendScheduled=false
                    if active then flushRemote() end
                end)
            end
        end
        local function accept(serverData)
            if loaded then return end
            loaded,ready=true,true
            local serverProfile=type(serverData)=="table" and shaderSchema.clean(serverData) or baseline
            local localProfile=profile()
            local merged=shaderSchema.clean(shaderSchema.merge(baseline,localProfile,serverProfile))
            -- Servers that predate keybindings may omit the field. Keep the client's last copy.
            if not extrasAPI.shortcutServerCompatible and not serverProfile.premium.shortcuts then
                merged.premium.shortcuts=localProfile.premium.shortcuts
            end
            local displayed=merged.shaders
            if extrasAPI.previewBase then
                displayed=shaderSchema.clean(shaderSchema.merge(baseline,
                    {schemaVersion=50,shaders=settings.shaders,visuals=settings.visuals,interface=interfaceProfile()},serverProfile)).shaders
                local prior=extrasAPI.previewBase
                table.clear(prior)
                for k,v in pairs(merged.shaders) do prior[k]=v end
            end
            for k in pairs(settings.shaders) do settings.shaders[k]=nil end
            for k,v in pairs(displayed) do settings.shaders[k]=v end
            for k in pairs(settings.visuals) do settings.visuals[k]=nil end
            for k,v in pairs(merged.visuals) do settings.visuals[k]=v end
            for key,value in pairs(merged.interface) do settings[key]=value end
            settings.premium=merged.premium
            if extrasAPI.reloadPremiumPresets then extrasAPI.reloadPremiumPresets(settings.premium) end
            if not extrasAPI.premiumSaveRevision and remote:GetAttribute("TimkaPremiumRevision") == 1 then
                extrasAPI.premiumStorageStatus="Облачные пресеты доступны"
            end
            player:SetAttribute(key,HttpService:JSONEncode(merged))
            extrasAPI.profileRefreshPending=true
            if extrasAPI.reloadDecorations then extrasAPI.reloadDecorations() end
            if not shaderSchema.equal(merged,serverProfile) then sendRemote()
            else pendingEncoded=nil end
            __TIMKA_MAIN_F.saveNotice("Настройки графики загружены")
        end
        local function attach(candidate)
            if remote or candidate.Name~="TimkaShaderSettingsEvent" or not candidate:IsA("RemoteEvent") then return end
            remote=candidate
            extrasAPI.premiumServerCompatible=remote:GetAttribute("TimkaPremiumRevision") == 1
            extrasAPI.shortcutServerCompatible=remote:GetAttribute("TimkaShortcutRevision") == 1
            if not extrasAPI.premiumServerCompatible then
                extrasAPI.premiumStorageStatus="Для облачных пресетов обнови серверный Script до 5.6"
            elseif extrasAPI.premiumSaveRevision then
                extrasAPI.premiumStorageStatus="Пресеты в сеансе · ждём сервер"
            end
            remoteConnection=remote.OnClientEvent:Connect(function(action,id,data)
                if not active or id~=request then return end
                if action=="profile" then accept(data)
                elseif action=="inactive" then
                    ready=false
                    if extrasAPI.premiumServerCompatible then
                        extrasAPI.premiumStorageStatus="Облачная сессия закрыта · экспортируй JSON"
                    end
                elseif action=="waiting" or action=="retrying" then
                    if extrasAPI.premiumServerCompatible then extrasAPI.premiumStorageStatus="Хранилище ждёт повтора · пресеты в сеансе" end
                elseif action=="saved" then
                    __TIMKA_MAIN_F.saveNotice("Графика сохранена")
                    if data == premiumSerial and premiumRevision == extrasAPI.premiumSaveRevision and premiumRevision then
                        extrasAPI.premiumStorageStatus=extrasAPI.shortcutServerCompatible and "Пресеты сохранены в облаке"
                            or "Пресеты сохранены · старый сервер не подтверждает сохранение клавиш"
                    end
                end
            end)
            remote:FireServer("load",request)
        end
        childConnection=replication.ChildAdded:Connect(attach)
        local existing=replication:FindFirstChild("TimkaShaderSettingsEvent")
        if existing then attach(existing) end
        -- Используем тот же список очистки, что и у исходного меню.
        extrasAPI.disconnectStorage=function()
            flushRemote()
            if remoteConnection then remoteConnection:Disconnect() end
            childConnection:Disconnect()
            sendRemote=function() end
        end
    end
    -- Состояния оригинального скрипта. Сохраняем совместимость.
    local connections, playerConnections, highlights = {}, {}, {}
    local cleanupTasks = {}
    local camera = Workspace.CurrentCamera
    __TIMKA_MAIN_S.espEnabled = settings.espEnabled
    __TIMKA_MAIN_S.aimEnabled = settings.aimEnabled
    __TIMKA_MAIN_S.infJumpEnabled = settings.infJumpEnabled
    __TIMKA_MAIN_S.aim360 = settings.aim360
    __TIMKA_MAIN_S.autoReturn = settings.autoReturn
    __TIMKA_MAIN_S.fovRadius, __TIMKA_MAIN_S.smoothness = settings.fovRadius, settings.smoothness
    __TIMKA_MAIN_S.customSpeed, __TIMKA_MAIN_S.customJump = settings.customSpeed, settings.customJump
    __TIMKA_MAIN_S.customSize = settings.customSize
    __TIMKA_MAIN_S.speedChanged = settings.speedOverride or __TIMKA_MAIN_S.customSpeed ~= 16
    __TIMKA_MAIN_S.jumpChanged = settings.jumpOverride or __TIMKA_MAIN_S.customJump ~= 50
    __TIMKA_MAIN_S.sizeChanged = __TIMKA_MAIN_S.customSize ~= 1
    __TIMKA_MAIN_S.spinEnabled, __TIMKA_MAIN_S.spinSpeed = settings.spinEnabled, settings.spinSpeed
    __TIMKA_MAIN_S.hitboxEnabled, __TIMKA_MAIN_S.hitboxSize = settings.hitboxEnabled, settings.hitboxSize
    __TIMKA_MAIN_S.wallbangEnabled = settings.wallbangEnabled
    __TIMKA_MAIN_S.antiFlingEnabled = settings.antiFlingEnabled
    __TIMKA_MAIN_S.originalHitboxes, __TIMKA_MAIN_S.savedWallCollisions = {}, {}
    __TIMKA_MAIN_S.whiteList, __TIMKA_MAIN_S.superPriorityTargets = {}, {}
    __TIMKA_MAIN_S.savedRoot, __TIMKA_MAIN_S.marker = nil, nil
    __TIMKA_MAIN_S.preAimRotation, __TIMKA_MAIN_S.returning = nil, false
    __TIMKA_MAIN_S.lastManualInput, __TIMKA_MAIN_S.lastJump = 0, 0
    __TIMKA_MAIN_S.cameraTouches = {}
    __TIMKA_MAIN_S.preferVisible = settings.preferVisible
    __TIMKA_MAIN_S.preferLooking = settings.preferLooking
    __TIMKA_MAIN_S.ignoreFriends = settings.ignoreFriends
    __TIMKA_MAIN_S.distanceColors, __TIMKA_MAIN_S.greenFriends = settings.distanceColors, settings.greenFriends
    __TIMKA_MAIN_S.gazeESPEnabled, __TIMKA_MAIN_S.nearDistance = settings.gazeESPEnabled, settings.nearDistance
    __TIMKA_MAIN_S.friendCache, __TIMKA_MAIN_S.friendPending, __TIMKA_MAIN_S.friendFailures = {}, {}, {}
    __TIMKA_MAIN_S.friendStatus, __TIMKA_MAIN_S.selectedTarget = nil, nil
    __TIMKA_MAIN_S.nextTargetScan = 0
    __TIMKA_MAIN_S.cyan = Color3.fromRGB(63, 215, 255)
    __TIMKA_MAIN_S.violet = Color3.fromRGB(149, 104, 255)
    __TIMKA_MAIN_S.farColor = Color3.fromRGB(140, 110, 255)
    __TIMKA_MAIN_S.friendColor = Color3.fromRGB(60, 245, 120)
    __TIMKA_MAIN_S.espColor = Color3.fromRGB(
        settings.espColor[1], settings.espColor[2], settings.espColor[3]
    )

    extrasAPI.themeElements = setmetatable({}, {__mode="k"})
    extrasAPI.themePalette = {__TIMKA_MAIN_S.cyan, __TIMKA_MAIN_S.violet}
    function extrasAPI.registerThemeObject(object)
        local property
        if object:IsA("UIStroke") then property = "Color"
        elseif object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then
            property = "TextColor3"
        elseif object:IsA("ScrollingFrame") then property = "ScrollBarImageColor3" end
        if not property then return end
        extrasAPI.themeElements[object] = property
        local color = object[property]
        if color == Color3.fromRGB(63,215,255) then object[property] = extrasAPI.themePalette[1]
        elseif color == Color3.fromRGB(149,104,255) then object[property] = extrasAPI.themePalette[2] end
    end
    function extrasAPI.applyThemePalette(primary, secondary)
        local old = extrasAPI.themePalette
        for object,property in pairs(extrasAPI.themeElements) do
            if object.Parent then
                local color = object[property]
                if color == old[1] then object[property] = primary
                elseif color == old[2] then object[property] = secondary end
            else
                extrasAPI.themeElements[object] = nil
            end
        end
        extrasAPI.themePalette = {primary, secondary}
    end

    -- Общая библиотека UI: все модули используют эти функции.
    __TIMKA_MAIN_F.connect = function(signal, callback)
        local connection = signal:Connect(callback)
        table.insert(connections, connection)
        return connection
    end
    __TIMKA_MAIN_F.new = function(className, parent, props)
        local object = Instance.new(className)
        for key, value in pairs(props or {}) do
            object[key] = value
        end
        object.Parent = parent
        extrasAPI.registerThemeObject(object)
        if className == "ParticleEmitter" then extrasAPI.setParticleRate(object, object.Rate) end
        return object
    end
    __TIMKA_MAIN_F.corner = function(object, radius)
        return __TIMKA_MAIN_F.new("UICorner", object, {
            CornerRadius = UDim.new(0, radius or 10)
        })
    end
    __TIMKA_MAIN_F.stroke = function(object, color, transparency, thickness)
        return __TIMKA_MAIN_F.new("UIStroke", object, {
            Color = color or __TIMKA_MAIN_S.cyan,
            Transparency = transparency or 0.35,
            Thickness = thickness or 1
        })
    end
    __TIMKA_MAIN_F.gradient = function(object, colorA, colorB, rotation)
        return __TIMKA_MAIN_F.new("UIGradient", object, {
            Color = ColorSequence.new(colorA, colorB),
            Rotation = rotation or 45
        })
    end
    __TIMKA_MAIN_F.registerCleanup = function(callback)
        table.insert(cleanupTasks, callback)
    end
    __TIMKA_MAIN_F.registerCleanup(extrasAPI.disconnectStorage)
    __TIMKA_MAIN_F.registerCleanup(extrasAPI.ultraTweens.clear)
    __TIMKA_MAIN_F.registerCleanup(function() table.clear(extrasAPI.themeElements) end)
    __TIMKA_MAIN_F.tween = function(object, time, values, style, direction)
        if object:IsA("GuiBase2d") or object:IsA("UIScale") or object:IsA("UIStroke") then
            if values.BackgroundColor3 and extrasAPI.ultraThemeColor then
                values.BackgroundColor3 = extrasAPI.ultraThemeColor(object,values.BackgroundColor3)
            end
            return extrasAPI.ultraTweens.play(object,time,values,style or Enum.EasingStyle.Quad,direction or Enum.EasingDirection.Out)
        end
        local animation = TweenService:Create(object, TweenInfo.new(
            time, style or Enum.EasingStyle.Quad,
            direction or Enum.EasingDirection.Out
        ), values)
        animation:Play()
        return animation
    end

    __TIMKA_MAIN_S.gui = __TIMKA_MAIN_F.new("ScreenGui", playerGui, {
        Name = "CompactMenu", ResetOnSpawn = false,
        IgnoreGuiInset = false, DisplayOrder = 50,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    })
    __TIMKA_MAIN_S.gui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
    __TIMKA_MAIN_S.shutdown = __TIMKA_MAIN_F.new("BindableEvent", __TIMKA_MAIN_S.gui, {Name = "TimkaShutdown"})
    __TIMKA_MAIN_F.cleanup = function()
        if not active then return end
        active = false
        if extrasAPI.resetExtras then extrasAPI.resetExtras() end
        extrasAPI.shaderPresentation = nil
        if extrasAPI.saveQueued then saveSettings(true) end
        for _, callback in ipairs(cleanupTasks) do
            pcall(callback)
        end
        for _, connection in ipairs(connections) do
            pcall(function() connection:Disconnect() end)
        end
        for _, bucket in pairs(playerConnections) do
            for _, connection in ipairs(bucket) do
                pcall(function() connection:Disconnect() end)
            end
        end
        for _, highlight in pairs(highlights) do
            if highlight.Parent then highlight:Destroy() end
        end
        if __TIMKA_MAIN_S.marker then __TIMKA_MAIN_S.marker:Destroy() end
        if __TIMKA_MAIN_S.gui.Parent then __TIMKA_MAIN_S.gui:Destroy() end
    end
    cleanupOnFailure = __TIMKA_MAIN_F.cleanup
    __TIMKA_MAIN_F.connect(__TIMKA_MAIN_S.shutdown.Event, __TIMKA_MAIN_F.cleanup)
    __TIMKA_MAIN_F.connect(__TIMKA_MAIN_S.gui.Destroying, __TIMKA_MAIN_F.cleanup)

    -- Дизайн: тёмное стекло + цианово-фиолетовый неон.
    -- Единая палитра всех страниц: фон насыщенный, текст контрастный.
    __TIMKA_MAIN_S.C = {
        base = Color3.fromRGB(3, 5, 22),
        panel = Color3.fromRGB(9, 11, 39),
        panelLight = Color3.fromRGB(20, 18, 64),
        muted = Color3.fromRGB(187, 201, 244),
        white = Color3.fromRGB(251, 251, 255),
        green = Color3.fromRGB(61, 240, 160),
        red = Color3.fromRGB(247, 70, 125)
    }
    __TIMKA_MAIN_S.openButton = __TIMKA_MAIN_F.new("TextButton", __TIMKA_MAIN_S.gui, {
        Name = "TimkaOpenButton",
        Size = UDim2.fromOffset(130, 39),
        Position = UDim2.fromOffset(12, 12),
        BackgroundColor3 = __TIMKA_MAIN_S.C.base,
        Text = "◆  ОТ ТИМКИ",
        TextColor3 = __TIMKA_MAIN_S.C.white,
        Font = Enum.Font.GothamBold,
        TextSize = 14, AutoButtonColor = false,
        ZIndex = 20
    })
    __TIMKA_MAIN_F.corner(__TIMKA_MAIN_S.openButton, 19)
    __TIMKA_MAIN_F.stroke(__TIMKA_MAIN_S.openButton, __TIMKA_MAIN_S.cyan, 0.04, 2)
    -- Не используем UIGradient на текстовой кнопке: иначе тускнеют буквы.
    __TIMKA_MAIN_S.openButton.BackgroundColor3 = __TIMKA_MAIN_S.C.panel
    __TIMKA_MAIN_S.openButton.TextColor3 = __TIMKA_MAIN_S.C.white
    __TIMKA_MAIN_S.openButton.TextStrokeTransparency = 0.72


    -- ===== ЧАСТЬ 2: NEON LANDSCAPE UI =====

    -- CanvasGroup + UIGradient затемнял всё окно вместе с текстом.
    -- Обычный Frame исключает групповое умножение цвета потомков.
    __TIMKA_MAIN_S.menu = __TIMKA_MAIN_F.new("Frame", __TIMKA_MAIN_S.gui, {
        Name = "NeonMainWindow",
        Size = UDim2.fromOffset(760, 330),
        Position = UDim2.fromOffset(20, 15),
        BackgroundColor3 = __TIMKA_MAIN_S.C.base,
        BackgroundTransparency = math.clamp(tonumber(settings.menuTransparency) or 0, 0, 0.30),
        BorderSizePixel = 0,
        Visible = false,
        Active = true,
        ClipsDescendants = false,
        ZIndex = 3
    })
    __TIMKA_MAIN_F.corner(__TIMKA_MAIN_S.menu, 19)
    __TIMKA_MAIN_S.menuStroke = __TIMKA_MAIN_F.stroke(__TIMKA_MAIN_S.menu, __TIMKA_MAIN_S.cyan, 0.012, 3.0)
    __TIMKA_MAIN_S.menuScale = __TIMKA_MAIN_F.new("UIScale", __TIMKA_MAIN_S.menu, {Scale = 0.92})

    -- Слой неонового фона делаем ОТДЕЛЬНО от текста.
    -- Градиент на Frame не окрашивает вложенные UI других слоёв.
    __TIMKA_MAIN_S.neonBackdrop = __TIMKA_MAIN_F.new("Frame", __TIMKA_MAIN_S.menu, {
        Name = "TimkaNeonBackdrop", Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = __TIMKA_MAIN_S.C.base, BorderSizePixel = 0, ZIndex = 1,
        ClipsDescendants = true
    })
    __TIMKA_MAIN_F.corner(__TIMKA_MAIN_S.neonBackdrop, 19)
    __TIMKA_MAIN_F.gradient(__TIMKA_MAIN_S.neonBackdrop, Color3.fromRGB(2, 6, 28),
        Color3.fromRGB(31, 5, 67), 25)
    -- Имитация светящихся диагональных полос (без внешних assets).
    for i = 1, 8 do
        local x = 0.07 + (i - 1) * 0.135
        local streak = __TIMKA_MAIN_F.new("Frame", __TIMKA_MAIN_S.neonBackdrop, {
            Name = "EnergyStreak" .. i,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(x, 0, 0.56, 0),
            Size = UDim2.new(0, i % 3 == 0 and 4 or 2, 1.65, 0),
            Rotation = 32,
            BackgroundColor3 = i % 2 == 0 and __TIMKA_MAIN_S.cyan or __TIMKA_MAIN_S.violet,
            BackgroundTransparency = i % 3 == 0 and 0.81 or 0.94,
            BorderSizePixel = 0, ZIndex = 1
        })
        __TIMKA_MAIN_F.new("UIGradient", streak, {
            Rotation = 90, Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.44, 0.03),
                NumberSequenceKeypoint.new(1, 1)
            })
        })
    end
    -- Два тонких светящихся контура вокруг окна.
    __TIMKA_MAIN_S.rim = __TIMKA_MAIN_F.new("Frame", __TIMKA_MAIN_S.menu, {
        Name = "NeonInnerRim", BackgroundTransparency = 1,
        Position = UDim2.fromOffset(3, 3),
        Size = UDim2.new(1, -6, 1, -6), ZIndex = 2
    })
    __TIMKA_MAIN_F.corner(__TIMKA_MAIN_S.rim, 16)
    __TIMKA_MAIN_F.stroke(__TIMKA_MAIN_S.rim, __TIMKA_MAIN_S.violet, 0.45, 1)
    __TIMKA_MAIN_S.halo = __TIMKA_MAIN_F.new("Frame", __TIMKA_MAIN_S.menu, {
        Name = "NeonOuterGlow", BackgroundTransparency = 1,
        Position = UDim2.fromOffset(-1, -1),
        Size = UDim2.new(1, 2, 1, 2), ZIndex = 2
    })
    __TIMKA_MAIN_F.corner(__TIMKA_MAIN_S.halo, 20)
    __TIMKA_MAIN_F.stroke(__TIMKA_MAIN_S.halo, Color3.fromRGB(207, 53, 255), 0.72, 6)

    -- Верхняя неоновая шапка.
    __TIMKA_MAIN_S.header = __TIMKA_MAIN_F.new("Frame", __TIMKA_MAIN_S.menu, {
        Name = "Header",
        Size = UDim2.new(1, 0, 0, 64),
        BackgroundColor3 = Color3.fromRGB(6, 6, 30),
        BorderSizePixel = 0,
        ZIndex = 5
    })
    __TIMKA_MAIN_F.gradient(__TIMKA_MAIN_S.header, Color3.fromRGB(5, 16, 51),
        Color3.fromRGB(58, 5, 81), 12)

    __TIMKA_MAIN_S.headerLine = __TIMKA_MAIN_F.new("Frame", __TIMKA_MAIN_S.header, {
        Size = UDim2.new(1, 0, 0, 2),
        Position = UDim2.new(0, 0, 1, -2),
        BackgroundColor3 = __TIMKA_MAIN_S.cyan,
        BorderSizePixel = 0
    })
    __TIMKA_MAIN_F.gradient(__TIMKA_MAIN_S.headerLine, __TIMKA_MAIN_S.cyan, __TIMKA_MAIN_S.violet, 0)

    __TIMKA_MAIN_S.headerEmblem = __TIMKA_MAIN_F.new("TextLabel", __TIMKA_MAIN_S.header, {
        Name = "NeonEmblem", Position = UDim2.fromOffset(12, 8),
        Size = UDim2.fromOffset(43, 43), BackgroundColor3 = __TIMKA_MAIN_S.C.base,
        Text = "◆", TextColor3 = __TIMKA_MAIN_S.cyan, TextSize = 29,
        TextStrokeColor3 = __TIMKA_MAIN_S.violet, TextStrokeTransparency = 0.18,
        Font = Enum.Font.GothamBold, ZIndex = 7
    })
    __TIMKA_MAIN_F.corner(__TIMKA_MAIN_S.headerEmblem, 12)
    __TIMKA_MAIN_F.stroke(__TIMKA_MAIN_S.headerEmblem, __TIMKA_MAIN_S.cyan, 0.02, 2)
    __TIMKA_MAIN_S.dragArea = __TIMKA_MAIN_F.new("TextLabel", __TIMKA_MAIN_S.header, {
        Name = "DragArea",
        Size = UDim2.new(1, -274, 1, 0),
        Position = UDim2.fromOffset(65, 0),
        BackgroundTransparency = 1,
        Text = "♛  ОТ ТИМКИ   |   NEON EDITION 3.2",
        TextColor3 = __TIMKA_MAIN_S.C.white,
        TextSize = 16,
        TextStrokeColor3 = Color3.fromRGB(43, 14, 79),
        TextStrokeTransparency = 0.6,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        Active = true, ZIndex = 8
    })

    extrasAPI.fpsLabel = __TIMKA_MAIN_F.new("TextLabel", __TIMKA_MAIN_S.header, {
        Name = "TimkaHeaderFPS",
        Size = UDim2.fromOffset(94, 31),
        Position = UDim2.new(1, -193, 0, 13),
        BackgroundColor3 = __TIMKA_MAIN_S.C.panelLight,
        Text = "-- FPS", TextColor3 = __TIMKA_MAIN_S.C.green,
        TextSize = 12, Font = Enum.Font.GothamBold,
        ZIndex = 6, BorderSizePixel = 0
    })
    __TIMKA_MAIN_F.corner(extrasAPI.fpsLabel, 8)
    __TIMKA_MAIN_S.minimizeButton = __TIMKA_MAIN_F.new("TextButton", __TIMKA_MAIN_S.header, {
        Size = UDim2.fromOffset(36, 32),
        Position = UDim2.new(1, -87, 0, 12),
        BackgroundColor3 = __TIMKA_MAIN_S.C.panelLight,
        Text = "−",
        TextColor3 = __TIMKA_MAIN_S.cyan,
        TextSize = 24,
        Font = Enum.Font.GothamBold
    })
    __TIMKA_MAIN_F.corner(__TIMKA_MAIN_S.minimizeButton, 8)
    __TIMKA_MAIN_F.stroke(__TIMKA_MAIN_S.minimizeButton, __TIMKA_MAIN_S.violet, 0.3)

    __TIMKA_MAIN_S.closeButton = __TIMKA_MAIN_F.new("TextButton", __TIMKA_MAIN_S.header, {
        Size = UDim2.fromOffset(36, 32),
        Position = UDim2.new(1, -44, 0, 12),
        BackgroundColor3 = Color3.fromRGB(68, 30, 69),
        Text = "×",
        TextColor3 = __TIMKA_MAIN_S.C.white,
        TextSize = 24,
        Font = Enum.Font.GothamBold
    })
    __TIMKA_MAIN_F.corner(__TIMKA_MAIN_S.closeButton, 8)
    __TIMKA_MAIN_F.stroke(__TIMKA_MAIN_S.closeButton, __TIMKA_MAIN_S.violet, 0.2)

    __TIMKA_MAIN_S.body = __TIMKA_MAIN_F.new("Frame", __TIMKA_MAIN_S.menu, {
        Position = UDim2.fromOffset(9, 88),
        Size = UDim2.new(1, -18, 1, -100),
        BackgroundTransparency = 1
    })

    -- Боковые вкладки прокручиваются независимо.
    __TIMKA_MAIN_S.sidebar = __TIMKA_MAIN_F.new("ScrollingFrame", __TIMKA_MAIN_S.body, {
        Name = "Navigation",
        Size = UDim2.new(0, 235, 1, 0),
        BackgroundColor3 = Color3.fromRGB(7, 7, 35),
        BackgroundTransparency = 0.025,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = __TIMKA_MAIN_S.violet,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.fromOffset(0, 0),
        ScrollingDirection = Enum.ScrollingDirection.Y
    })
    __TIMKA_MAIN_F.corner(__TIMKA_MAIN_S.sidebar, 12)
    __TIMKA_MAIN_F.stroke(__TIMKA_MAIN_S.sidebar, __TIMKA_MAIN_S.violet, 0.25, 1.6)

    __TIMKA_MAIN_F.new("UIListLayout", __TIMKA_MAIN_S.sidebar, {
        Padding = UDim.new(0, 7),
        SortOrder = Enum.SortOrder.LayoutOrder
    })
    __TIMKA_MAIN_F.new("UIPadding", __TIMKA_MAIN_S.sidebar, {
        PaddingTop = UDim.new(0, 7),
        PaddingBottom = UDim.new(0, 7),
        PaddingLeft = UDim.new(0, 6),
        PaddingRight = UDim.new(0, 7)
    })

    __TIMKA_MAIN_S.content = __TIMKA_MAIN_F.new("Frame", __TIMKA_MAIN_S.body, {
        Name = "Content",
        Position = UDim2.fromOffset(245, 0),
        Size = UDim2.new(1, -245, 1, 0),
        BackgroundTransparency = 1,
        ClipsDescendants = true
    })

    __TIMKA_MAIN_S.contentTitle = __TIMKA_MAIN_F.new("TextLabel", __TIMKA_MAIN_S.content, {
        Size = UDim2.new(1, 0, 0, 31),
        BackgroundTransparency = 1,
        Text = "ГЛАВНАЯ",
        TextColor3 = __TIMKA_MAIN_S.C.white,
        TextSize = 19,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    })

    __TIMKA_MAIN_S.pageHost = __TIMKA_MAIN_F.new("CanvasGroup", __TIMKA_MAIN_S.content, {
        GroupTransparency = 0,
        Position = UDim2.fromOffset(0, 36),
        Size = UDim2.new(1, 0, 1, -36),
        BackgroundTransparency = 1,
        ClipsDescendants = true
    })

    __TIMKA_MAIN_S.pages, __TIMKA_MAIN_S.navButtons = {}, {}
    __TIMKA_MAIN_S.currentPage = nil

    __TIMKA_MAIN_F.makePage = function(id)
        local page = __TIMKA_MAIN_F.new("ScrollingFrame", __TIMKA_MAIN_S.pageHost, {
            Name = "Page_" .. id,
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Visible = false,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = __TIMKA_MAIN_S.cyan,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.fromOffset(0, 0),
            ScrollingDirection = Enum.ScrollingDirection.Y
        })
        __TIMKA_MAIN_F.new("UIListLayout", page, {
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
        __TIMKA_MAIN_F.new("UIPadding", page, {
            PaddingTop = UDim.new(0, 4),
            PaddingBottom = UDim.new(0, 12),
            PaddingLeft = UDim.new(0, 2),
            PaddingRight = UDim.new(0, 8)
        })
        __TIMKA_MAIN_S.pages[id] = page
        return page
    end

    local navItems = {
        {"home", "⌂  Главная", "ГЛАВНАЯ"},
        {"esp", "⊕  ESP", "ESP"},
        {"visuals", "◉  Визуалы+", "ВИЗУАЛЫ+"},
        {"vizualspp", "◈  Vizual s++", "VIZUAL S++"},
        {"priority", "♙  Игроки", "ИГРОКИ"},
        {"aim", "◎  Aimbot", "AIMBOT"},
        {"flight", "✈  Полёт", "ПОЛЁТ"},
        {"themes", "◈  Темы", "ТЕМЫ"},
        {"settings", "⚙  Настройки", "НАСТРОЙКИ"},
        {"about", "ⓘ  О скрипте", "О СКРИПТЕ"}
    }
    __TIMKA_MAIN_F.setPage = function(id)
        if not __TIMKA_MAIN_S.pages[id] then return end
        __TIMKA_MAIN_S.currentPage = id
        for pageId, page in pairs(__TIMKA_MAIN_S.pages) do
            page.Visible = pageId == id
        end
        for pageId, object in pairs(__TIMKA_MAIN_S.navButtons) do
            local chosen = pageId == id
            object.BackgroundColor3 = chosen
                and Color3.fromRGB(83, 21, 141) or __TIMKA_MAIN_S.C.panel
            object.TextColor3 = chosen and __TIMKA_MAIN_S.C.white or __TIMKA_MAIN_S.C.muted
            local outline = object:FindFirstChildOfClass("UIStroke")
            if outline then
                outline.Color = chosen and Color3.fromRGB(255, 65, 229) or __TIMKA_MAIN_S.violet
                outline.Thickness = chosen and 2 or 1
                outline.Transparency = chosen and 0.05 or 0.6
            end
        end
        for _, item in ipairs(navItems) do
            if item[1] == id then
                __TIMKA_MAIN_S.contentTitle.Text = item[3]
                break
            end
        end
    end

    -- Скрытые из основной навигации страницы остаются рабочими:
    -- к ним ведут ярлыки в разделе «Настройки» и «Игроки».
    for _, hiddenPageId in ipairs({
        "protection", "character", "spawn", "camera",
        "whitelist", "playerpopup"
    }) do
        __TIMKA_MAIN_F.makePage(hiddenPageId)
    end

    for index, item in ipairs(navItems) do
        __TIMKA_MAIN_F.makePage(item[1])
        local nav = __TIMKA_MAIN_F.new("TextButton", __TIMKA_MAIN_S.sidebar, {
            Name = "Nav_" .. item[1],
            Size = UDim2.new(1, 0, 0, 41),
            BackgroundColor3 = __TIMKA_MAIN_S.C.panel,
            BorderSizePixel = 0,
            Text = item[2],
            TextColor3 = __TIMKA_MAIN_S.C.white,
            TextSize = 12,
            TextWrapped = true,
            Font = Enum.Font.GothamBold,
            TextXAlignment = Enum.TextXAlignment.Left,
            LayoutOrder = index,
            AutoButtonColor = false
        })
        __TIMKA_MAIN_F.corner(nav, 10)
        __TIMKA_MAIN_F.stroke(nav, __TIMKA_MAIN_S.violet, 0.62, 1)
        __TIMKA_MAIN_S.navButtons[item[1]] = nav
        __TIMKA_MAIN_F.connect(nav.Activated, function()
            __TIMKA_MAIN_F.setPage(item[1])
        end)
    end
    __TIMKA_MAIN_F.setPage("home")


    -- ===== ЧАСТЬ 3: NEON UI COMPONENTS =====
    -- Общие элементы для всех вкладок.

    local uiOrder = {}
    __TIMKA_MAIN_F.nextOrder = function(pageId)
        uiOrder[pageId] = (uiOrder[pageId] or 0) + 1
        return uiOrder[pageId]
    end

    __TIMKA_MAIN_F.uiCard = function(pageId, titleText, height)
        local page = __TIMKA_MAIN_S.pages[pageId]
        assert(page, "Unknown page: " .. tostring(pageId))

        local frame = __TIMKA_MAIN_F.new("Frame", page, {
            Name = "Card_" .. tostring(__TIMKA_MAIN_F.nextOrder(pageId)),
            Size = UDim2.new(1, -4, 0, height or 110),
            BackgroundColor3 = Color3.fromRGB(8, 9, 36),
            BackgroundTransparency = 0.025,
            BorderSizePixel = 0,
            LayoutOrder = uiOrder[pageId],
            ClipsDescendants = true
        })
        __TIMKA_MAIN_F.corner(frame, 12)
        __TIMKA_MAIN_F.stroke(frame, Color3.fromRGB(126, 79, 255), 0.17, 1.55)
        local topGlow = __TIMKA_MAIN_F.new("Frame", frame, {
            Name = "CardNeonAccent", Position = UDim2.fromOffset(10, 30),
            Size = UDim2.new(1, -20, 0, 1),
            BackgroundColor3 = __TIMKA_MAIN_S.cyan, BackgroundTransparency = 0.4,
            BorderSizePixel = 0
        })
        __TIMKA_MAIN_F.gradient(topGlow, __TIMKA_MAIN_S.cyan, Color3.fromRGB(245, 40, 240), 0)

        local titleLabel = __TIMKA_MAIN_F.new("TextLabel", frame, {
            Position = UDim2.fromOffset(12, 6),
            Size = UDim2.new(1, -24, 0, 24),
            BackgroundTransparency = 1,
            Text = titleText,
            TextColor3 = Color3.fromRGB(106, 231, 255),
            TextSize = 14,
            Font = Enum.Font.GothamBold,
            TextXAlignment = Enum.TextXAlignment.Left
        })

        local inside = __TIMKA_MAIN_F.new("Frame", frame, {
            Position = UDim2.fromOffset(10, 33),
            Size = UDim2.new(1, -20, 1, -40),
            BackgroundTransparency = 1
        })
        return frame, inside, titleLabel
    end

    __TIMKA_MAIN_F.uiRow = function(parent, y, height)
        return __TIMKA_MAIN_F.new("Frame", parent, {
            Position = UDim2.fromOffset(0, y),
            Size = UDim2.new(1, 0, 0, height or 34),
            BackgroundTransparency = 1,
            BorderSizePixel = 0
        })
    end

    __TIMKA_MAIN_F.uiLabel = function(parent, textValue, y, height)
        return __TIMKA_MAIN_F.new("TextLabel", parent, {
            Position = UDim2.fromOffset(5, y),
            Size = UDim2.new(1, -10, 0, height or 24),
            BackgroundTransparency = 1,
            Text = textValue,
            TextColor3 = __TIMKA_MAIN_S.C.muted,
            TextSize = 12,
            TextWrapped = true,
            Font = Enum.Font.Gotham,
            TextXAlignment = Enum.TextXAlignment.Left
        })
    end

    __TIMKA_MAIN_F.uiButton = function(parent, textValue, y, callback, color)
        local object = __TIMKA_MAIN_F.new("TextButton", parent, {
            Position = UDim2.fromOffset(0, y),
            Size = UDim2.new(1, 0, 0, 34),
            BackgroundColor3 = __TIMKA_MAIN_S.C.panelLight,
            BorderSizePixel = 0,
            Text = textValue,
            TextColor3 = __TIMKA_MAIN_S.C.white,
            TextSize = 13,
            Font = Enum.Font.GothamBold,
            AutoButtonColor = false
        })
        __TIMKA_MAIN_F.corner(object, 9)
        local outline = __TIMKA_MAIN_F.stroke(object, color or __TIMKA_MAIN_S.violet, 0.22, 1.2)
        local flash=0
        __TIMKA_MAIN_F.connect(object.Activated, function()
            flash+=1
            local ticket=flash
            __TIMKA_MAIN_F.tween(object, 0.08, {
                BackgroundColor3 = color or __TIMKA_MAIN_S.cyan
            })
            task.delay(0.12, function()
                if active and object.Parent and flash==ticket then
                    __TIMKA_MAIN_F.tween(object, 0.18, {
                        BackgroundColor3 = extrasAPI.buttonBase and extrasAPI.buttonBase[object]
                            and extrasAPI.buttonBase[object]() or __TIMKA_MAIN_S.C.panelLight
                    })
                end
            end)
            if callback then callback() end
        end)
        return object, outline
    end

    Bundle.profileControls({extras=extrasAPI,settings=settings,cleanup=__TIMKA_MAIN_F.registerCleanup})
    __TIMKA_MAIN_F.uiToggle = function(parent, textValue, y, initial, callback)
        local holder = __TIMKA_MAIN_F.uiRow(parent, y, 34)
        holder.BackgroundColor3 = Color3.fromRGB(11, 13, 47)
        holder.BackgroundTransparency = 0.08
        __TIMKA_MAIN_F.corner(holder, 10)
        __TIMKA_MAIN_F.stroke(holder, Color3.fromRGB(102, 85, 226), 0.34, 1.25)
        local caption = __TIMKA_MAIN_F.new("TextLabel", holder, {
            Position = UDim2.fromOffset(10, 0),
            Size = UDim2.new(1, -76, 1, 0),
            BackgroundTransparency = 1,
            Text = textValue,
            TextColor3 = __TIMKA_MAIN_S.C.white,
            TextSize = 12,
            TextWrapped = true,
            Font = Enum.Font.Gotham,
            TextXAlignment = Enum.TextXAlignment.Left
        })

        local state = initial == true
        local track = __TIMKA_MAIN_F.new("TextButton", holder, {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -8, 0.5, 0),
            Size = UDim2.fromOffset(46, 24),
            BackgroundColor3 = __TIMKA_MAIN_S.C.panelLight,
            Text = "",
            AutoButtonColor = false
        })
        __TIMKA_MAIN_F.corner(track, 12)
        local dot = __TIMKA_MAIN_F.new("Frame", track, {
            Size = UDim2.fromOffset(18, 18),
            Position = UDim2.fromOffset(3, 3),
            BackgroundColor3 = __TIMKA_MAIN_S.C.muted,
            BorderSizePixel = 0
        })
        __TIMKA_MAIN_F.corner(dot, 9)

        local function render(animated)
            local trackColor = state and Color3.fromRGB(170, 38, 229)
                or __TIMKA_MAIN_S.C.panelLight
            local dotColor = state and __TIMKA_MAIN_S.C.white or __TIMKA_MAIN_S.C.muted
            local dotPos = UDim2.fromOffset(state and 25 or 3, 3)
            if animated then
                __TIMKA_MAIN_F.tween(track, 0.18, {BackgroundColor3 = trackColor})
                __TIMKA_MAIN_F.tween(dot, 0.18, {
                    BackgroundColor3 = dotColor,
                    Position = dotPos
                }, Enum.EasingStyle.Back)
            else
                track.BackgroundColor3 = trackColor
                dot.BackgroundColor3 = dotColor
                dot.Position = dotPos
            end
        end
        render(false)
        extrasAPI.bindProfileControl(textValue,parent,function(value) state=value==true;render(false) end)

        __TIMKA_MAIN_F.connect(track.Activated, function()
            state = not state
            render(true)
            if callback then callback(state) end
        end)
        return holder, function() return state end, function(value, fireCallback)
            state = value == true
            render(true)
            if fireCallback and callback then callback(state) end
        end
    end

    __TIMKA_MAIN_F.uiStepper = function(parent, textValue, y, initial,
        minimum, maximum, step, decimals, callback)

        local value = initial
        local holder = __TIMKA_MAIN_F.uiRow(parent, y, 38)
        holder.BackgroundColor3 = Color3.fromRGB(14, 24, 54)
        holder.BackgroundTransparency = 0.10
        __TIMKA_MAIN_F.corner(holder, 9)
        __TIMKA_MAIN_F.stroke(holder, Color3.fromRGB(76, 70, 167), 0.62)
        local caption = __TIMKA_MAIN_F.new("TextLabel", holder, {
            Position = UDim2.fromOffset(10, 0),
            Size = UDim2.new(1, -138, 1, 0),
            BackgroundTransparency = 1,
            TextColor3 = __TIMKA_MAIN_S.C.white,
            TextSize = 12,
            TextWrapped = true,
            Font = Enum.Font.Gotham,
            TextXAlignment = Enum.TextXAlignment.Left
        })

        local function render()
            caption.Text = textValue .. ": " ..
                string.format("%." .. decimals .. "f", value)
        end

        for index, direction in ipairs({-1, 1}) do
            local object = __TIMKA_MAIN_F.new("TextButton", holder, {
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -((2 - index) * 51), 0.5, 0),
                Size = UDim2.fromOffset(43, 30),
                BackgroundColor3 = __TIMKA_MAIN_S.C.panelLight,
                Text = direction < 0 and "−" or "+",
                TextColor3 = __TIMKA_MAIN_S.cyan,
                TextSize = 20,
                Font = Enum.Font.GothamBold,
                AutoButtonColor = false
            })
            __TIMKA_MAIN_F.corner(object, 8)
            __TIMKA_MAIN_F.stroke(object, __TIMKA_MAIN_S.violet, 0.55)

            __TIMKA_MAIN_F.connect(object.Activated, function()
                local nextValue = value + direction * step
                value = math.clamp(
                    math.round(nextValue * 10000) / 10000,
                    minimum, maximum
                )
                render()
                if callback then callback(value) end
            end)
        end

        render()
        extrasAPI.bindProfileControl(textValue,parent,function(v) value=v;render() end)
        return holder, function(v) value=v;render() end
    end

    __TIMKA_MAIN_F.uiSeparator = function(parent, y)
        return __TIMKA_MAIN_F.new("Frame", parent, {
            Position = UDim2.fromOffset(0, y),
            Size = UDim2.new(1, 0, 0, 1),
            BackgroundColor3 = __TIMKA_MAIN_S.violet,
            BackgroundTransparency = 0.72,
            BorderSizePixel = 0
        })
    end

    __TIMKA_MAIN_F.uiStatus = function(parent, textValue, y)
        return __TIMKA_MAIN_F.new("TextLabel", parent, {
            Position = UDim2.fromOffset(0, y),
            Size = UDim2.new(1, 0, 0, 28),
            BackgroundTransparency = 1,
            Text = textValue,
            TextColor3 = Color3.fromRGB(192, 217, 249),
            TextSize = 12,
            Font = Enum.Font.Gotham,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left
        })
    end


    -- ===== ЧАСТЬ 4: HOME / SPAWN / CHARACTER =====
local status
do

    -- Статус и быстрые переходы.
    local homeCard, homeInside = __TIMKA_MAIN_F.uiCard(
        "home", "◆  ОТ ТИМКИ | NEON EDITION", 232
    )
    __TIMKA_MAIN_F.uiLabel(homeInside,
        "Мобильное меню для горизонтального экрана", 0, 24)
    __TIMKA_MAIN_F.uiLabel(homeInside,
        "Выбери раздел слева или открой его здесь.", 25, 24)
    __TIMKA_MAIN_F.uiSeparator(homeInside, 53)

    local homeStatus = __TIMKA_MAIN_F.uiStatus(
        homeInside, "Система готова к настройке", 61
    )
    status = function(message)
        if not active then return end
        if homeStatus and homeStatus.Parent then
            homeStatus.Text = tostring(message)
        end
    end

    local quickESP = __TIMKA_MAIN_F.uiButton(
        homeInside, "◉  Открыть ESP", 96,
        function() __TIMKA_MAIN_F.setPage("esp") end, __TIMKA_MAIN_S.cyan
    )
    quickESP.Size = UDim2.new(0.49, 0, 0, 34)

    local quickVisuals = __TIMKA_MAIN_F.uiButton(
        homeInside, "✧  ВИЗУАЛЫ+", 96,
        function() __TIMKA_MAIN_F.setPage("visuals") end, __TIMKA_MAIN_S.violet
    )
    quickVisuals.Position = UDim2.new(0.51, 0, 0, 96)
    quickVisuals.Size = UDim2.new(0.49, 0, 0, 34)

    local quickAim = __TIMKA_MAIN_F.uiButton(
        homeInside, "⊕  AIMBOT", 140,
        function() __TIMKA_MAIN_F.setPage("aim") end, __TIMKA_MAIN_S.violet
    )
    quickAim.Size = UDim2.new(0.49, 0, 0, 34)

    local quickCharacter = __TIMKA_MAIN_F.uiButton(
        homeInside, "♟  ПЕРСОНАЖ", 140,
        function() __TIMKA_MAIN_F.setPage("character") end, __TIMKA_MAIN_S.cyan
    )
    quickCharacter.Position = UDim2.new(0.51, 0, 0, 140)
    quickCharacter.Size = UDim2.new(0.49, 0, 0, 34)

    -- ===== ТОЧКА ВОЗРОЖДЕНИЯ =====
    local spawnCard, spawnInside = __TIMKA_MAIN_F.uiCard(
        "spawn", "◇  СОХРАНЕНИЕ ПОЗИЦИИ", 259
    )
    local pointStatus = __TIMKA_MAIN_F.uiStatus(
        spawnInside, "Точка пока не сохранена", 0
    )

    __TIMKA_MAIN_F.returnToPoint = function(character)
        if not __TIMKA_MAIN_S.savedRoot then
            return false, "Сначала сохрани точку"
        end
        if not character or character ~= player.Character then
            return false, "Персонаж ещё не готов"
        end
        local root = character:FindFirstChild("HumanoidRootPart")
        local hum = character:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health <= 0 then
            return false, "Дождись возрождения"
        end
        if hum.Sit then
            return false, "Сначала встань с сиденья"
        end

        if settings.stagedTP and extrasAPI.stagedMove then
            local started = extrasAPI.stagedMove(__TIMKA_MAIN_S.savedRoot.Position, function(success, message)
                pointStatus.Text = message
                status(message)
            end)
            return started, started and "Поэтапный возврат начат" or "Возврат недоступен"
        end
        local success = pcall(function()
            local offset = root.CFrame:ToObjectSpace(
                character:GetPivot()
            )
            character:PivotTo(__TIMKA_MAIN_S.savedRoot * offset)
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
        end)
        if success then
            return true, "Возврат к точке выполнен"
        end
        return false, "Не удалось переместиться"
    end

    __TIMKA_MAIN_F.savePoint = function()
        local character = player.Character
        local root = character and character:FindFirstChild(
            "HumanoidRootPart"
        )
        local hum = character and character:FindFirstChildOfClass(
            "Humanoid"
        )
        if not root or not hum or hum.Health <= 0 then
            pointStatus.Text = "Дождись появления персонажа"
            return
        end

        __TIMKA_MAIN_S.savedRoot = root.CFrame
        if __TIMKA_MAIN_S.marker then __TIMKA_MAIN_S.marker:Destroy(); __TIMKA_MAIN_S.marker = nil end
        __TIMKA_MAIN_S.marker = __TIMKA_MAIN_F.new("Part", Workspace, {
            Name = "TimkaSavedPoint",
            Shape = Enum.PartType.Cylinder,
            Size = Vector3.new(0.08, 3, 3),
            Anchored = true,
            CanCollide = false,
            CanTouch = false,
            CanQuery = false,
            Material = Enum.Material.Neon,
            Color = __TIMKA_MAIN_S.cyan,
            Transparency = 0.35,
            CFrame = CFrame.new(
                root.Position - Vector3.new(
                    0, hum.HipHeight + root.Size.Y * 0.5 - 0.04, 0
                )
            ) * CFrame.Angles(0, 0, math.rad(90))
        })
        local p = __TIMKA_MAIN_S.savedRoot.Position
        pointStatus.Text = string.format(
            "Сохранено: %.1f / %.1f / %.1f", p.X, p.Y, p.Z
        )
        status("Точка возрождения сохранена")
    end

    local savePointBtn = __TIMKA_MAIN_F.uiButton(
        spawnInside, "◇  Сохранить точку здесь", 38, __TIMKA_MAIN_F.savePoint, __TIMKA_MAIN_S.cyan
    )
    savePointBtn.Size = UDim2.new(0.49, 0, 0, 34)

    local returnPointBtn = __TIMKA_MAIN_F.uiButton(
        spawnInside, "➤  Вернуться к точке", 38,
        function()
            local success, message = __TIMKA_MAIN_F.returnToPoint(player.Character)
            pointStatus.Text = message
            status(message)
        end, __TIMKA_MAIN_S.violet
    )
    returnPointBtn.Position = UDim2.new(0.51, 0, 0, 38)
    returnPointBtn.Size = UDim2.new(0.49, 0, 0, 34)

    __TIMKA_MAIN_F.uiToggle(spawnInside,
        "Автовозврат после смерти", 87,
        __TIMKA_MAIN_S.autoReturn, function(value)
            __TIMKA_MAIN_S.autoReturn = value
            settings.autoReturn = value
            saveSettings()
            if value and not __TIMKA_MAIN_S.savedRoot then
                pointStatus.Text = "Сначала сохрани точку!"
            end
        end
    )

    __TIMKA_MAIN_F.uiButton(spawnInside,
        "Респавн персонажа", 131, function()
            local character = player.Character
            local hum = character and character:FindFirstChildOfClass(
                "Humanoid"
            )
            if hum and hum.Health > 0 then
                hum.Health = 0
                status("Запрошен респавн")
            end
        end, __TIMKA_MAIN_S.violet
    )

    __TIMKA_MAIN_F.uiButton(spawnInside,
        "Удалить сохранённую точку", 173, function()
            __TIMKA_MAIN_S.savedRoot = nil
            if __TIMKA_MAIN_S.marker then __TIMKA_MAIN_S.marker:Destroy(); __TIMKA_MAIN_S.marker = nil end
            pointStatus.Text = "Точка не сохранена"
            status("Точка удалена")
        end, __TIMKA_MAIN_S.C.red
    )

    -- ===== ПЕРСОНАЖ =====
    __TIMKA_MAIN_F.applyStats = function()
        local character = player.Character
        local hum = character and character:FindFirstChildOfClass(
            "Humanoid"
        )
        if not hum or hum.Health <= 0 then return end
        if __TIMKA_MAIN_S.speedChanged and math.abs(hum.WalkSpeed - __TIMKA_MAIN_S.customSpeed) > 0.01 then
            hum.WalkSpeed = __TIMKA_MAIN_S.customSpeed
        end
        if __TIMKA_MAIN_S.jumpChanged then
            if not hum.UseJumpPower then hum.UseJumpPower = true end
            if math.abs(hum.JumpPower - __TIMKA_MAIN_S.customJump) > 0.01 then
                hum.JumpPower = __TIMKA_MAIN_S.customJump
            end
        end
    end

    extrasAPI.repairStats = __TIMKA_MAIN_F.applyStats

    local scaleNames = {
        "BodyHeightScale", "BodyWidthScale",
        "BodyDepthScale", "HeadScale"
    }
    __TIMKA_MAIN_F.applySize = function()
        if not __TIMKA_MAIN_S.sizeChanged then return end
        local character = player.Character
        local hum = character and character:FindFirstChildOfClass(
            "Humanoid"
        )
        if not hum then return end
        for _, name in ipairs(scaleNames) do
            local value = hum:FindFirstChild(name)
            if value and value:IsA("NumberValue") then
                value.Value = __TIMKA_MAIN_S.customSize
            end
        end
    end

    local charCard, charInside = __TIMKA_MAIN_F.uiCard(
        "character", "♟  НАСТРОЙКИ ПЕРСОНАЖА", 252
    )
    __TIMKA_MAIN_F.uiStepper(charInside,
        "Скорость", 0, __TIMKA_MAIN_S.customSpeed, 16, 200, 5, 0,
        function(value)
            __TIMKA_MAIN_S.customSpeed = value
            __TIMKA_MAIN_S.speedChanged = value ~= 16
            settings.speedOverride = __TIMKA_MAIN_S.speedChanged
            settings.customSpeed = value
            if not __TIMKA_MAIN_S.speedChanged then
                local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum.WalkSpeed = value end
            end
            __TIMKA_MAIN_F.applyStats()
            saveSettings()
        end
    )
    __TIMKA_MAIN_F.uiStepper(charInside,
        "Сила прыжка", 43, __TIMKA_MAIN_S.customJump, 50, 300, 10, 0,
        function(value)
            __TIMKA_MAIN_S.customJump = value
            __TIMKA_MAIN_S.jumpChanged = value ~= 50
            settings.jumpOverride = __TIMKA_MAIN_S.jumpChanged
            settings.customJump = value
            if not __TIMKA_MAIN_S.jumpChanged then
                local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum.UseJumpPower = true; hum.JumpPower = value end
            end
            __TIMKA_MAIN_F.applyStats()
            saveSettings()
        end
    )
    __TIMKA_MAIN_F.uiStepper(charInside,
        "Размер R15", 86, __TIMKA_MAIN_S.customSize, 0.5, 3, 0.1, 1,
        function(value)
            __TIMKA_MAIN_S.customSize = value
            __TIMKA_MAIN_S.sizeChanged = true
            settings.customSize = value
            __TIMKA_MAIN_F.applySize()
            saveSettings()
        end
    )

    __TIMKA_MAIN_F.uiSeparator(charInside, 132)
    __TIMKA_MAIN_F.uiToggle(charInside,
        "Бесконечный прыжок", 144, __TIMKA_MAIN_S.infJumpEnabled,
        function(value)
            __TIMKA_MAIN_S.infJumpEnabled = value
            settings.infJumpEnabled = value
            saveSettings()
        end
    )
    __TIMKA_MAIN_F.uiButton(charInside, "Применить настройки", 183, function()
        __TIMKA_MAIN_F.applyStats()
        __TIMKA_MAIN_F.applySize()
        status("Параметры персонажа применены")
    end, __TIMKA_MAIN_S.cyan)

    __TIMKA_MAIN_F.connect(UIS.JumpRequest, function()
        if not active or not __TIMKA_MAIN_S.infJumpEnabled then return end
        if UIS:GetFocusedTextBox() then return end
        if os.clock() - __TIMKA_MAIN_S.lastJump < 0.12 then return end
        local character = player.Character
        local hum = character and character:FindFirstChildOfClass(
            "Humanoid"
        )
        if hum and hum.Health > 0 and not hum.Sit then
            __TIMKA_MAIN_S.lastJump = os.clock()
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end)

    __TIMKA_MAIN_F.connect(player.CharacterAdded, function(character)
        task.spawn(function()
            local root = character:WaitForChild("HumanoidRootPart", 10)
            local hum = character:WaitForChild("Humanoid", 10)
            if not active or not root or not hum then return end
            task.wait(0.8)
            if not active or player.Character ~= character then return end
            __TIMKA_MAIN_F.applyStats()
            __TIMKA_MAIN_F.applySize()
            if __TIMKA_MAIN_S.autoReturn and __TIMKA_MAIN_S.savedRoot then
                task.wait(0.2)
                if not active or not __TIMKA_MAIN_S.autoReturn then return end
                if player.Character ~= character then return end
                local _, message = __TIMKA_MAIN_F.returnToPoint(character)
                pointStatus.Text = message
            end
        end)
    end)
    task.defer(function()
        if active then __TIMKA_MAIN_F.applyStats(); __TIMKA_MAIN_F.applySize() end
    end)


    end
-- ===== ЧАСТЬ 5: ESP SYSTEM =====
do

    local gazeThreshold = math.cos(math.rad(25))
    local espTimer = 0
    local friendRefreshTime = 0
    local espSightParams = RaycastParams.new()
    espSightParams.FilterType = Enum.RaycastFilterType.Exclude
    espSightParams.IgnoreWater = true

    __TIMKA_MAIN_F.espVisible = function(origin, destination, targetChar)
        local myChar = player.Character
        local filter = {}
        if myChar then table.insert(filter, myChar) end
        espSightParams.FilterDescendantsInstances = filter
        local direction = destination - origin
        if direction.Magnitude < 0.001 then return true end
        local result = Workspace:Raycast(
            origin, direction, espSightParams
        )
        return not result
            or result.Instance:IsDescendantOf(targetChar)
    end

    __TIMKA_MAIN_F.clearESP = function(other)
        local highlight = highlights[other]
        if highlight then
            highlights[other] = nil
            pcall(function() highlight:Destroy() end)
        end
    end

    __TIMKA_MAIN_F.updateESP = function()
        if not active or not __TIMKA_MAIN_S.espEnabled then return end

        local myChar = player.Character
        local myRoot = myChar and myChar:FindFirstChild(
            "HumanoidRootPart"
        )
        local myHead = myChar and (
            myChar:FindFirstChild("Head") or myRoot
        )

        for other, highlight in pairs(highlights) do
            local targetChar = other.Character
            if not targetChar or not highlight.Parent then
                __TIMKA_MAIN_F.clearESP(other)
            else
                local targetRoot = targetChar:FindFirstChild(
                    "HumanoidRootPart"
                )
                local targetHead = targetChar:FindFirstChild(
                    "Head"
                ) or targetRoot

                local color = __TIMKA_MAIN_S.espColor
                local friend = __TIMKA_MAIN_S.friendCache[other] == true

                if __TIMKA_MAIN_S.gazeESPEnabled and myHead and targetHead then
                    local direction = myHead.Position
                        - targetHead.Position
                    local looking = false

                    if direction.Magnitude > 0.001 then
                        local dot = targetHead.CFrame.LookVector:Dot(
                            direction.Unit
                        )
                        looking = dot >= gazeThreshold
                    end

                    local canSee = __TIMKA_MAIN_F.espVisible(
                        targetHead.Position,
                        myHead.Position,
                        myChar or targetChar
                    )
                    color = looking and canSee
                        and Color3.fromRGB(255, 55, 75)
                        or Color3.fromRGB(30, 150, 255)

                elseif __TIMKA_MAIN_S.greenFriends and friend then
                    color = __TIMKA_MAIN_S.friendColor

                elseif __TIMKA_MAIN_S.distanceColors and myRoot and targetRoot then
                    local distance = (
                        myRoot.Position - targetRoot.Position
                    ).Magnitude
                    if distance > __TIMKA_MAIN_S.nearDistance then
                        color = __TIMKA_MAIN_S.farColor
                    end
                end

                highlight.FillColor = color
                highlight.OutlineColor = color
                highlight.Enabled = settings.espHighlight == true
            end
        end
    end

    __TIMKA_MAIN_F.addESP = function(other, character)
        __TIMKA_MAIN_F.clearESP(other)
        if not active or not __TIMKA_MAIN_S.espEnabled then return end
        if other == player or not character then return end

        local highlight = __TIMKA_MAIN_F.new("Highlight", character, {
            Name = "TimkaESP",
            Adornee = character,
            FillColor = __TIMKA_MAIN_S.espColor,
            OutlineColor = __TIMKA_MAIN_S.espColor,
            FillTransparency = 0.5,
            OutlineTransparency = 0.05,
            Enabled = settings.espHighlight == true,
            DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        })
        highlights[other] = highlight
    end

    __TIMKA_MAIN_F.refreshAllESP = function()
        for _, other in ipairs(Players:GetPlayers()) do
            if other ~= player then
                if __TIMKA_MAIN_S.espEnabled then
                    if not highlights[other]
                        or not highlights[other].Parent then
                        __TIMKA_MAIN_F.addESP(other, other.Character)
                    end
                else
                    __TIMKA_MAIN_F.clearESP(other)
                end
            end
        end
        __TIMKA_MAIN_F.updateESP()
    end

    __TIMKA_MAIN_F.checkFriend = function(other)
        if other == player or __TIMKA_MAIN_S.friendPending[other] then return end
        __TIMKA_MAIN_S.friendPending[other] = true
        task.spawn(function()
            for attempt = 1, 3 do
                if not active or other.Parent ~= Players then break end
                local success, result = pcall(function()
                    return player:IsFriendsWithAsync(other.UserId)
                end)
                if not active or other.Parent ~= Players then break end
                if success and type(result) == "boolean" then
                    __TIMKA_MAIN_S.friendCache[other] = result
                    __TIMKA_MAIN_S.friendFailures[other] = nil
                    __TIMKA_MAIN_S.friendPending[other] = nil
                    __TIMKA_MAIN_F.updateESP()
                    __TIMKA_MAIN_S.nextTargetScan = 0
                    return
                end
                if attempt < 3 then task.wait(2) end
            end
            __TIMKA_MAIN_S.friendPending[other] = nil
            if active and other.Parent == Players then
                __TIMKA_MAIN_S.friendFailures[other] = true
            end
        end)
    end

    __TIMKA_MAIN_F.watchESPPlayer = function(other)
        if other == player or playerConnections[other] then return end
        playerConnections[other] = {
            other.CharacterAdded:Connect(function(character)
                __TIMKA_MAIN_F.addESP(other, character)
            end),
            other.CharacterRemoving:Connect(function()
                __TIMKA_MAIN_F.clearESP(other)
            end)
        }
        __TIMKA_MAIN_F.checkFriend(other)
        __TIMKA_MAIN_F.addESP(other, other.Character)
    end

    __TIMKA_MAIN_F.connect(Players.PlayerAdded, __TIMKA_MAIN_F.watchESPPlayer)
    __TIMKA_MAIN_F.connect(Players.PlayerRemoving, function(other)
        __TIMKA_MAIN_F.clearESP(other)
        for _, connection in ipairs(
            playerConnections[other] or {}
        ) do
            connection:Disconnect()
        end
        playerConnections[other] = nil
        __TIMKA_MAIN_S.friendCache[other] = nil
        __TIMKA_MAIN_S.friendPending[other] = nil
        __TIMKA_MAIN_S.friendFailures[other] = nil
        __TIMKA_MAIN_S.nextTargetScan = 0
    end)

    for _, other in ipairs(Players:GetPlayers()) do
        __TIMKA_MAIN_F.watchESPPlayer(other)
    end

    __TIMKA_MAIN_F.connect(RunService.Heartbeat, function(dt)
        if not active then return end
        espTimer = espTimer + dt
        if espTimer >= 0.15 then
            espTimer = 0
            __TIMKA_MAIN_F.updateESP()
        end
    end)

    extrasAPI.setESPEnabled = function(value)
        __TIMKA_MAIN_S.espEnabled = value == true
        settings.espEnabled = __TIMKA_MAIN_S.espEnabled
        __TIMKA_MAIN_F.refreshAllESP()
        saveSettings()
    end
    extrasAPI.refreshESP = __TIMKA_MAIN_F.refreshAllESP

    -- ===== ESP MENU =====
    local espCard, espInside = __TIMKA_MAIN_F.uiCard(
        "esp", "◉  ПОДСВЕТКА ИГРОКОВ", 285
    )

    __TIMKA_MAIN_F.uiToggle(espInside, "Включить ESP", 0,
        __TIMKA_MAIN_S.espEnabled, function(value)
            __TIMKA_MAIN_S.espEnabled = value
            settings.espEnabled = value
            __TIMKA_MAIN_F.refreshAllESP()
            saveSettings()
        end)

    __TIMKA_MAIN_F.uiToggle(espInside, "Смотрит на меня", 37,
        __TIMKA_MAIN_S.gazeESPEnabled, function(value)
            __TIMKA_MAIN_S.gazeESPEnabled = value
            settings.gazeESPEnabled = value
            __TIMKA_MAIN_F.updateESP()
            saveSettings()
        end)

    __TIMKA_MAIN_F.uiToggle(espInside, "Цвет по расстоянию", 74,
        __TIMKA_MAIN_S.distanceColors, function(value)
            __TIMKA_MAIN_S.distanceColors = value
            settings.distanceColors = value
            __TIMKA_MAIN_F.updateESP()
            saveSettings()
        end)

    __TIMKA_MAIN_F.uiToggle(espInside, "Друзья зелёным", 111,
        __TIMKA_MAIN_S.greenFriends, function(value)
            __TIMKA_MAIN_S.greenFriends = value
            settings.greenFriends = value
            __TIMKA_MAIN_F.updateESP()
            saveSettings()
        end)

    __TIMKA_MAIN_F.uiStepper(espInside, "Близко (studs)", 148,
        __TIMKA_MAIN_S.nearDistance, 10, 300, 10, 0, function(value)
            __TIMKA_MAIN_S.nearDistance = value
            settings.nearDistance = value
            __TIMKA_MAIN_F.updateESP()
            saveSettings()
        end)

    __TIMKA_MAIN_F.uiButton(espInside, "Обновить игроков", 194,
        function()
            __TIMKA_MAIN_F.refreshAllESP()
            for _, other in ipairs(Players:GetPlayers()) do
                if other ~= player then __TIMKA_MAIN_F.checkFriend(other) end
            end
            status("ESP: список игроков обновлён")
        end, __TIMKA_MAIN_S.cyan)

    __TIMKA_MAIN_F.uiLabel(espInside,
        "Красный — смотрит на тебя, синий — нет", 232, 18)
end


    -- ===== ЧАСТЬ 5A: ESP 2D / BOXES / TRACERS / HEALTH =====
    -- Собственная реализация через ScreenGui. Не зависит от Drawing API.
    do
        local oldOverlay = playerGui:FindFirstChild("TimkaNeonESP2D")
        if oldOverlay then oldOverlay:Destroy() end
        local overlay = __TIMKA_MAIN_F.new("ScreenGui", playerGui, {
            Name = "TimkaNeonESP2D", ResetOnSpawn = false,
            DisplayOrder = 45, IgnoreGuiInset = false,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        })
        local surface = __TIMKA_MAIN_F.new("Frame", overlay, {
            Name = "ScreenLayer", Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1, BorderSizePixel = 0,
            Active = false
        })
        local overlays = {}
        local paintTimer = 0
        local function espBoxColor()
            local rgb = settings.espColor or {255, 255, 255}
            return Color3.fromRGB(
                math.clamp(math.floor((tonumber(rgb[1]) or 255) + 0.5), 0, 255),
                math.clamp(math.floor((tonumber(rgb[2]) or 255) + 0.5), 0, 255),
                math.clamp(math.floor((tonumber(rgb[3]) or 255) + 0.5), 0, 255)
            )
        end
        local function makeView(other)
            local group = __TIMKA_MAIN_F.new("Frame", surface, {
                Name = "ESP2D_" .. tostring(other.UserId),
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1, BorderSizePixel = 0,
                Visible = false, Active = false
            })
            local box = __TIMKA_MAIN_F.new("Frame", group, {
                BackgroundTransparency = 1, BorderSizePixel = 0,
                Size = UDim2.fromOffset(20, 50)
            })
            local outline = __TIMKA_MAIN_F.new("UIStroke", box, {
                Color = espBoxColor(), Thickness = 1.7,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            })
            local tracer = __TIMKA_MAIN_F.new("Frame", group, {
                Name = "Tracer", BackgroundColor3 = espBoxColor(),
                BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromOffset(1.5, 50)
            })
            local nameLabel = __TIMKA_MAIN_F.new("TextLabel", group, {
                Name = "PlayerName", BackgroundTransparency = 1,
                TextColor3 = __TIMKA_MAIN_S.C.white, TextStrokeColor3 = Color3.new(),
                TextStrokeTransparency = 0.05, Font = Enum.Font.GothamBold,
                TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd,
                Text = "", TextXAlignment = Enum.TextXAlignment.Center
            })
            local friendLabel = __TIMKA_MAIN_F.new("TextLabel", group, {
                Name = "FriendLabel", BackgroundTransparency = 1,
                TextColor3 = Color3.fromRGB(70, 255, 125),
                TextStrokeColor3 = Color3.new(),
                TextStrokeTransparency = 0.1,
                Font = Enum.Font.GothamBold, TextSize = 12,
                Text = "(Друг)", TextXAlignment = Enum.TextXAlignment.Center
            })
            local healthBg = __TIMKA_MAIN_F.new("Frame", group, {
                Name = "HealthBack", BackgroundColor3 = Color3.fromRGB(15, 17, 22),
                BorderSizePixel = 0, Size = UDim2.fromOffset(4, 50)
            })
            local healthFill = __TIMKA_MAIN_F.new("Frame", healthBg, {
                Name = "HealthFill", BackgroundColor3 = Color3.fromRGB(45, 235, 80),
                BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromScale(0, 1),
                Size = UDim2.fromScale(1, 1)
            })
            local record = {
                group = group, box = box, outline = outline, tracer = tracer,
                name = nameLabel, friend = friendLabel,
                health = healthBg, fill = healthFill
            }
            overlays[other] = record
            return record
        end
        local function removeView(other)
            local view = overlays[other]
            if view then
                overlays[other] = nil
                view.group:Destroy()
            end
        end
        -- Границы R6/R15 только по реальным частям тела.
        -- Accessory, Tool, оружие и прочие вложения не влияют на рамку.
        local bodyParts = {
            Head=true, Torso=true, UpperTorso=true, LowerTorso=true,
            ["Left Arm"]=true, ["Right Arm"]=true,
            ["Left Leg"]=true, ["Right Leg"]=true,
            LeftUpperArm=true, LeftLowerArm=true, LeftHand=true,
            RightUpperArm=true, RightLowerArm=true, RightHand=true,
            LeftUpperLeg=true, LeftLowerLeg=true, LeftFoot=true,
            RightUpperLeg=true, RightLowerLeg=true, RightFoot=true
        }
        -- Объединяем габариты частей тела в системе координат корня,
        -- после чего проецируем лишь 8 углов: это легче для телефона.
        local function projectBounds(cam, character)
            local root = character:FindFirstChild("HumanoidRootPart")
                or character:FindFirstChild("Torso")
                or character:FindFirstChild("Head")
            if not root or not root:IsA("BasePart") then return nil end
            local rootCF = root.CFrame
            local low = Vector3.new(math.huge, math.huge, math.huge)
            local high = Vector3.new(-math.huge, -math.huge, -math.huge)
            local count = 0
            for _, part in ipairs(character:GetChildren()) do
                if part:IsA("BasePart") and bodyParts[part.Name]
                    and part.Transparency < 0.98 then
                    count = count + 1
                    local relative = rootCF:ToObjectSpace(part.CFrame)
                    -- Не раздуваем рамку при изменении Hitbox.
                    local half = Vector3.new(
                        math.min(part.Size.X, 4.5),
                        math.min(part.Size.Y, 6),
                        math.min(part.Size.Z, 3.8)) * 0.5
                    local r, u, f = relative.RightVector,
                        relative.UpVector, relative.LookVector
                    local extent = Vector3.new(
                        math.abs(r.X)*half.X+math.abs(u.X)*half.Y+math.abs(f.X)*half.Z,
                        math.abs(r.Y)*half.X+math.abs(u.Y)*half.Y+math.abs(f.Y)*half.Z,
                        math.abs(r.Z)*half.X+math.abs(u.Z)*half.Y+math.abs(f.Z)*half.Z)
                    local p = relative.Position
                    low = Vector3.new(math.min(low.X,p.X-extent.X),
                        math.min(low.Y,p.Y-extent.Y),math.min(low.Z,p.Z-extent.Z))
                    high = Vector3.new(math.max(high.X,p.X+extent.X),
                        math.max(high.Y,p.Y+extent.Y),math.max(high.Z,p.Z+extent.Z))
                end
            end
            if count == 0 then
                -- Нестандартная модель: компактный запасной контур.
                local hum = character:FindFirstChildOfClass("Humanoid")
                local h = math.clamp(hum and hum.HipHeight*2+2 or 5,4,8)
                low,high = Vector3.new(-1.15,-h*0.5+0.5,-0.95),
                    Vector3.new(1.15,h*0.5+0.5,0.95)
            end
            local center,half = (low+high)*0.5,(high-low)*0.5
            local left,top = math.huge,math.huge
            local right,bottom = -math.huge,-math.huge
            for xi=-1,1,2 do
                for yi=-1,1,2 do
                    for zi=-1,1,2 do
                        local world = rootCF:PointToWorldSpace(center + Vector3.new(
                            xi*half.X,yi*half.Y,zi*half.Z))
                        local projected = cam:WorldToScreenPoint(world)
                        if projected.Z <= 0.15 then return nil end
                        left = math.min(left,projected.X)
                        top = math.min(top,projected.Y)
                        right = math.max(right,projected.X)
                        bottom = math.max(bottom,projected.Y)
                    end
                end
            end
            local width,height = right-left,bottom-top
            local viewSize = surface.AbsoluteSize
            if width < 3 or height < 7 or viewSize.X < 10 or viewSize.Y < 10 then
                return nil
            end
            if width > viewSize.X*0.82 or height > viewSize.Y*1.55 then
                return nil  -- слишком близко к камере, не закрываем весь экран
            end
            if right < 0 or bottom < 0 or left > viewSize.X
                or top > viewSize.Y then return nil end
            local padX = math.clamp(width*0.027,0.2,2.2)
            local padY = math.clamp(height*0.016,0.2,2.2)
            return left-padX,top-padY,right+padX,bottom+padY
        end
        local function drawView(other, cam, selfRoot)
            local view = overlays[other] or makeView(other)
            local character = other.Character
            local hum = character and character:FindFirstChildOfClass("Humanoid")
            local root = character and character:FindFirstChild("HumanoidRootPart")
            if not character or not hum or hum.Health <= 0
                or not root or not root:IsA("BasePart") then
                view.group.Visible = false
                return
            end
            local left, top, right, bottom = projectBounds(cam, character)
            if not left then view.group.Visible = false; return end
            local width, height = right - left, bottom - top
            local color = espBoxColor()
            view.group.Visible = true
            view.box.Visible = settings.espBoxes ~= false
            view.box.Position = UDim2.fromOffset(left, top)
            view.box.Size = UDim2.fromOffset(width, height)
            view.outline.Color = color

            local showName = settings.espNames ~= false
            local showMeters = settings.espMeters ~= false
            view.name.Visible = showName or showMeters
            local distanceMeters = selfRoot and math.floor(
                (selfRoot.Position - root.Position).Magnitude * 0.28 + 0.5) or 0
            local userLabel = showName and other.Name or ""
            local metersLabel = showMeters and ("[" .. distanceMeters .. "м]") or ""
            view.name.Text = userLabel .. (userLabel ~= "" and " " or "")
                .. metersLabel
            -- Белый ник с тёмным контуром читается при любом цвете рамок.
            view.name.TextColor3 = __TIMKA_MAIN_S.C.white
            local labelWidth = math.max(100, math.min(235, width + 105))
            local labelX = math.clamp((left + right - labelWidth)*0.5,
                0, math.max(0, surface.AbsoluteSize.X-labelWidth))
            view.name.Position = UDim2.fromOffset(labelX, top - 22)
            view.name.Size = UDim2.fromOffset(labelWidth, 20)

            view.friend.Visible = settings.espFriendTag ~= false
                and __TIMKA_MAIN_S.friendCache[other] == true
            view.friend.Position = UDim2.fromOffset(labelX, top - 39)
            view.friend.Size = UDim2.fromOffset(labelWidth, 18)

            local ratio = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
            view.health.Visible = settings.espHealth ~= false
            view.health.Position = UDim2.fromOffset(left - 9, top)
            view.health.Size = UDim2.fromOffset(5, height)
            view.fill.Size = UDim2.fromScale(1, ratio)
            view.fill.BackgroundColor3 = Color3.fromHSV(ratio / 3, 0.95, 1)

            local showTracer = settings.espTracers ~= false
            view.tracer.Visible = showTracer
            if showTracer then
                local viewSize = surface.AbsoluteSize
                local x1, y1 = viewSize.X * 0.5, viewSize.Y - 5
                local x2, y2 = (left + right) * 0.5, bottom
                local dx, dy = x2 - x1, y2 - y1
                local length = math.sqrt(dx * dx + dy * dy)
                view.tracer.Position = UDim2.fromOffset((x1 + x2) * 0.5,
                    (y1 + y2) * 0.5)
                view.tracer.Size = UDim2.fromOffset(length, 1.5)
                view.tracer.Rotation = math.deg(math.atan2(dy, dx))
                view.tracer.BackgroundColor3 = color
            end
        end
        local function redrawAll()
            local cam = Workspace.CurrentCamera
            if not active or not __TIMKA_MAIN_S.espEnabled or not cam then
                for _, view in pairs(overlays) do view.group.Visible = false end
                return
            end
            local char = player.Character
            local selfRoot = char and char:FindFirstChild("HumanoidRootPart")
            for _, other in ipairs(Players:GetPlayers()) do
                if other ~= player then drawView(other, cam, selfRoot) end
            end
        end
        __TIMKA_MAIN_F.connect(RunService.RenderStepped, function(dt)
            paintTimer = paintTimer + dt
            local interval = #Players:GetPlayers() > 18 and 0.12 or 0.065
            if paintTimer >= interval then
                paintTimer = 0
                redrawAll()
            end
        end)
        __TIMKA_MAIN_F.connect(Players.PlayerRemoving, removeView)
        __TIMKA_MAIN_F.registerCleanup(function()
            for other in pairs(overlays) do removeView(other) end
            if overlay.Parent then overlay:Destroy() end
        end)

        -- Управляем поверх старого ESP, не меняя его данные об игроках.
        local card, inside = __TIMKA_MAIN_F.uiCard("esp", "▣  ESP 2D / РАМКИ И ЗДОРОВЬЕ", 682)
        local toggles = {
            {"2D-рамка вокруг игрока", "espBoxes"},
            {"Линия от низа экрана", "espTracers"},
            {"Полоска здоровья слева", "espHealth"},
            {"Показывать ник", "espNames"},
            {"Расстояние в метрах", "espMeters"},
            {"Зелёная метка (Друг)", "espFriendTag"},
            {"Старая подсветка тела", "espHighlight"}
        }
        for index, item in ipairs(toggles) do
            local key = item[2]
            __TIMKA_MAIN_F.uiToggle(inside, item[1], (index-1)*36,
                settings[key] ~= false, function(value)
                    settings[key] = value
                    saveSettings()
                end)
        end
        __TIMKA_MAIN_F.uiLabel(inside, "Цвет 2D-рамки и линий", 257, 24)
        local swatches = {
            {"Белый", {255,255,255}}, {"Красный", {255,50,75}},
            {"Розовый", {255,49,221}}, {"Пурпур", {183,34,255}},
            {"Оранжевый", {255,135,35}}, {"Жёлтый", {255,220,52}},
            {"Зелёный", {57,241,100}}, {"Бирюза", {21,232,193}},
            {"Циан", {63,215,255}}, {"Синий", {52,95,255}}
        }
        local swatchButtons = {}
        local channelLabels = {}
        local channelTracks = {}
        local hexBox
        local preview = __TIMKA_MAIN_F.new("Frame", inside, {
            Position = UDim2.fromOffset(0, 294),
            Size = UDim2.new(1, 0, 0, 31),
            BackgroundColor3 = espBoxColor(), BorderSizePixel = 0
        })
        __TIMKA_MAIN_F.corner(preview, 8)
        __TIMKA_MAIN_F.stroke(preview, __TIMKA_MAIN_S.C.white, 0.18, 1)
        local previewLabel = __TIMKA_MAIN_F.new("TextLabel", preview, {
            Size = UDim2.fromScale(1,1), BackgroundTransparency = 1,
            Text = "#FFFFFF", TextColor3 = __TIMKA_MAIN_S.C.white,
            TextStrokeColor3 = Color3.new(0,0,0), TextStrokeTransparency = 0.12,
            TextSize = 14, Font = Enum.Font.GothamBold
        })
        local paletteRow = __TIMKA_MAIN_F.new("Frame", inside, {
            Position = UDim2.fromOffset(0, 332),
            Size = UDim2.new(1, 0, 0, 38), BackgroundTransparency = 1
        })
        local function getCurrentRGB()
            local t = settings.espColor
            if type(t) ~= "table" then t = {255,255,255} end
            local result = {}
            for i = 1, 3 do
                result[i] = math.clamp(math.floor((tonumber(t[i]) or 255)+0.5),0,255)
            end
            return result
        end
        local function updateColorUI()
            local rgb = getCurrentRGB()
            local chosen = Color3.fromRGB(rgb[1], rgb[2], rgb[3])
            preview.BackgroundColor3 = chosen
            local perceived = 0.299*rgb[1]+0.587*rgb[2]+0.114*rgb[3]
            previewLabel.TextColor3 = perceived > 150
                and Color3.fromRGB(17,24,42) or __TIMKA_MAIN_S.C.white
            local hex = string.format("#%02X%02X%02X", rgb[1], rgb[2], rgb[3])
            previewLabel.Text = hex
            if hexBox and not hexBox:IsFocused() then hexBox.Text = hex end
            for i, label in ipairs(channelLabels) do
                if label then label.Text = ({"R", "G", "B"})[i]..": "..rgb[i] end
            end
            for i, track in ipairs(channelTracks) do
                local fraction = rgb[i] / 255
                track.fill.Size = UDim2.fromScale(fraction, 1)
                track.thumb.Position = UDim2.new(fraction, 0, 0.5, 0)
            end
            for i, button in ipairs(swatchButtons) do
                local target = swatches[i][2]
                local chosenThis = rgb[1]==target[1] and rgb[2]==target[2]
                    and rgb[3]==target[3]
                button.Text = chosenThis and "✓" or ""
                button.BorderSizePixel = 0
                local border = button:FindFirstChildOfClass("UIStroke")
                if border then
                    border.Thickness = chosenThis and 3 or 1
                    border.Color = chosenThis and __TIMKA_MAIN_S.cyan or __TIMKA_MAIN_S.C.white
                end
            end
        end
        local function setRGB(rgb)
            settings.espColor = {
                math.clamp(math.floor((tonumber(rgb[1]) or 255)+0.5),0,255),
                math.clamp(math.floor((tonumber(rgb[2]) or 255)+0.5),0,255),
                math.clamp(math.floor((tonumber(rgb[3]) or 255)+0.5),0,255)
            }
            __TIMKA_MAIN_S.espColor = espBoxColor()  -- старый Highlight использует тот же цвет
            updateColorUI()
            saveSettings()
        end
        extrasAPI.setESPColor = setRGB
        extrasAPI.getESPColor = getCurrentRGB
        extrasAPI.updateESPColorUI = updateColorUI
        for i, item in ipairs(swatches) do
            local values = item[2]
            local tile = __TIMKA_MAIN_F.new("TextButton", paletteRow, {
                Position = UDim2.new((i-1)/#swatches, 3, 0, 1),
                Size = UDim2.new(1/#swatches, -6, 1, -2),
                BackgroundColor3 = Color3.fromRGB(values[1],values[2],values[3]),
                Text = "", TextSize = 19, Font = Enum.Font.GothamBold,
                TextColor3 = values[1]+values[2]+values[3] > 510
                    and Color3.new(0,0,0) or Color3.new(1,1,1),
                AutoButtonColor = false
            })
            __TIMKA_MAIN_F.corner(tile, 7)
            __TIMKA_MAIN_F.stroke(tile, __TIMKA_MAIN_S.C.white, 0.20, 1)
            swatchButtons[i] = tile
            __TIMKA_MAIN_F.connect(tile.Activated, function() setRGB(values) end)
        end
        __TIMKA_MAIN_F.uiLabel(inside, "RGB: двигай ползунок или жми − / +", 378, 20)
        for i = 1, 3 do
            local channel = i
            local row = __TIMKA_MAIN_F.uiRow(inside, 404 + (i-1)*41, 36)
            channelLabels[i] = __TIMKA_MAIN_F.new("TextLabel", row, {
                Position = UDim2.fromOffset(3, 0),
                Size = UDim2.fromOffset(88, 36),
                BackgroundTransparency = 1,
                TextColor3 = __TIMKA_MAIN_S.C.white, TextSize = 12,
                Font = Enum.Font.GothamBold,
                TextXAlignment = Enum.TextXAlignment.Left
            })
            local track = __TIMKA_MAIN_F.new("TextButton", row, {
                Name = "ESP_RGB_" .. channel,
                Position = UDim2.fromOffset(94, 12),
                Size = UDim2.new(1, -210, 0, 12),
                BackgroundColor3 = Color3.fromRGB(29, 39, 85),
                Text = "", AutoButtonColor = false, ZIndex = 2
            })
            __TIMKA_MAIN_F.corner(track, 6)
            local channelColor = ({Color3.fromRGB(255,49,105),
                Color3.fromRGB(43,236,150),
                Color3.fromRGB(64,156,255)})[channel]
            local fill = __TIMKA_MAIN_F.new("Frame", track, {
                Size = UDim2.fromScale(0, 1),
                BackgroundColor3 = channelColor,
                BorderSizePixel = 0, ZIndex = 3
            })
            __TIMKA_MAIN_F.corner(fill, 6)
            local thumb = __TIMKA_MAIN_F.new("Frame", track, {
                Size = UDim2.fromOffset(16, 19),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0, 0, 0.5, 0),
                BackgroundColor3 = __TIMKA_MAIN_S.C.white,
                BorderSizePixel = 0, ZIndex = 4
            })
            __TIMKA_MAIN_F.corner(thumb, 9)
            __TIMKA_MAIN_F.stroke(thumb, channelColor, 0, 1)
            channelTracks[channel] = {fill = fill, thumb = thumb}
            local heldInput = nil
            local function updateFromX(x)
                local width = math.max(track.AbsoluteSize.X, 1)
                local t = math.clamp((x-track.AbsolutePosition.X)/width, 0, 1)
                local rgb = getCurrentRGB()
                rgb[channel] = math.floor(t*255+0.5)
                setRGB(rgb)
            end
            __TIMKA_MAIN_F.connect(track.InputBegan, function(input)
                if input.UserInputType == Enum.UserInputType.Touch or
                    input.UserInputType == Enum.UserInputType.MouseButton1 then
                    heldInput = input
                    updateFromX(input.Position.X)
                end
            end)
            __TIMKA_MAIN_F.connect(UIS.InputChanged, function(input)
                if not heldInput then return end
                local touch = heldInput.UserInputType == Enum.UserInputType.Touch
                if (touch and input == heldInput) or
                    (not touch and input.UserInputType ==
                        Enum.UserInputType.MouseMovement) then
                    updateFromX(input.Position.X)
                end
            end)
            __TIMKA_MAIN_F.connect(UIS.InputEnded, function(input)
                if input == heldInput then heldInput = nil end
            end)
            for _, opt in ipairs({{direction=-1, right=57}, {direction=1, right=5}}) do
                local step = __TIMKA_MAIN_F.new("TextButton", row, {
                    Position = UDim2.new(1, -opt.right-42, 0, 2),
                    Size = UDim2.fromOffset(42, 31),
                    BackgroundColor3 = __TIMKA_MAIN_S.C.panelLight,
                    Text = opt.direction == -1 and "−" or "+",
                    TextColor3 = __TIMKA_MAIN_S.cyan, Font = Enum.Font.GothamBold,
                    TextSize = 19, AutoButtonColor = false
                })
                __TIMKA_MAIN_F.corner(step, 7)
                __TIMKA_MAIN_F.stroke(step, __TIMKA_MAIN_S.violet, 0.35)
                local delta = opt.direction
                __TIMKA_MAIN_F.connect(step.Activated, function()
                    local rgb = getCurrentRGB()
                    rgb[channel] = math.clamp(rgb[channel]+delta*5, 0, 255)
                    setRGB(rgb)
                end)
            end
        end
        __TIMKA_MAIN_F.uiLabel(inside, "Свой HEX (#RRGGBB или #RGB)", 533, 21)
        hexBox = __TIMKA_MAIN_F.new("TextBox", inside, {
            Position = UDim2.fromOffset(0, 559),
            Size = UDim2.new(1, 0, 0, 35),
            BackgroundColor3 = __TIMKA_MAIN_S.C.panelLight,
            Text = "#FFFFFF", TextColor3 = __TIMKA_MAIN_S.C.white,
            PlaceholderText = "#FFFFFF", PlaceholderColor3 = __TIMKA_MAIN_S.C.muted,
            Font = Enum.Font.Code, TextSize = 15,
            ClearTextOnFocus = false, BorderSizePixel = 0
        })
        __TIMKA_MAIN_F.corner(hexBox, 8)
        __TIMKA_MAIN_F.stroke(hexBox, __TIMKA_MAIN_S.violet, 0.22, 1)
        __TIMKA_MAIN_F.connect(hexBox.FocusLost, function()
            local h = hexBox.Text:match("^%s*#?([A-Fa-f0-9]+)%s*$")
            if not h or (#h ~= 3 and #h ~= 6) then
                updateColorUI()
                return
            end
            if #h == 3 then
                h = h:sub(1,1):rep(2)..h:sub(2,2):rep(2)..h:sub(3,3):rep(2)
            end
            setRGB({tonumber(h:sub(1,2),16), tonumber(h:sub(3,4),16),
                tonumber(h:sub(5,6),16)})
        end)
        __TIMKA_MAIN_F.uiLabel(inside, "По умолчанию белый. Цвет сохраняется автоматически.",
            607, 30)
        updateColorUI()
    end

    -- ===== ЧАСТЬ 6: AIMBOT / TARGET SELECTION =====
    -- СП > обычный приоритет > остальные игроки.
    -- Raycast ESP и аимбота намеренно разделены.
local priorityTargets = {}
do
    local priorityEnabled = true
    local aimSightParams = RaycastParams.new()
    aimSightParams.FilterType = Enum.RaycastFilterType.Exclude
    aimSightParams.IgnoreWater = true
    local aimGazeThreshold = math.cos(math.rad(25))

    __TIMKA_MAIN_F.targetLooksAtMe = function(targetCharacter, myPosition)
        local head = targetCharacter:FindFirstChild("Head")
            or targetCharacter:FindFirstChild("HumanoidRootPart")
        if not head or not head:IsA("BasePart") then return false end
        local direction = myPosition - head.Position
        if direction.Magnitude < 0.001 then return true end
        return head.CFrame.LookVector:Dot(direction.Unit)
            >= aimGazeThreshold
    end

    __TIMKA_MAIN_F.targetIsVisible = function(part, targetCharacter, origin)
        local direction = part.Position - origin
        if direction.Magnitude < 0.001 then return true end
        local result = Workspace:Raycast(origin, direction, aimSightParams)
        return result == nil
            or result.Instance:IsDescendantOf(targetCharacter)
    end

    -- Считаем ранг каждого кандидата только один раз за сканирование.
    __TIMKA_MAIN_F.getTarget = function()
        local cam = Workspace.CurrentCamera
        if not cam then return nil end
        local myCharacter = player.Character
        local root = myCharacter and myCharacter:FindFirstChild("HumanoidRootPart")
        local hum = myCharacter and myCharacter:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health <= 0 then return nil end
        local myHead = myCharacter:FindFirstChild("Head") or root
        local center = cam.ViewportSize * 0.5
        aimSightParams.FilterDescendantsInstances = {myCharacter}

        local bestPart = nil
        local bestGroup, bestVisible, bestLooking = -1, -1, -1
        local bestDistance = math.huge

        for _, other in ipairs(Players:GetPlayers()) do
            local allowed = other ~= player
                and not __TIMKA_MAIN_S.whiteList[other.UserId]
                and (not __TIMKA_MAIN_S.ignoreFriends or __TIMKA_MAIN_S.friendCache[other] ~= true)
            if allowed then
                local character = other.Character
                local targetHum = character
                    and character:FindFirstChildOfClass("Humanoid")
                local part = character and (
                    character:FindFirstChild("Head")
                    or character:FindFirstChild("HumanoidRootPart")
                )
                if targetHum and targetHum.Health > 0
                    and part and part:IsA("BasePart")
                    and part:IsDescendantOf(Workspace) then
                    local screenPoint, onScreen = cam:WorldToViewportPoint(
                        part.Position
                    )
                    local inFov = onScreen and (
                        Vector2.new(screenPoint.X, screenPoint.Y) - center
                    ).Magnitude <= __TIMKA_MAIN_S.fovRadius
                    if __TIMKA_MAIN_S.aim360 or inFov then
                        local group = 1
                        if __TIMKA_MAIN_S.superPriorityTargets[other.UserId] then
                            group = 3
                        elseif priorityEnabled
                            and priorityTargets[other.UserId] then
                            group = 2
                        end
                        local visible = __TIMKA_MAIN_F.targetIsVisible(
                            part, character, cam.CFrame.Position
                        )
                        local visibleRank = __TIMKA_MAIN_S.preferVisible
                            and (visible and 1 or 0) or 0
                        local lookingRank = __TIMKA_MAIN_S.preferLooking
                            and visible
                            and __TIMKA_MAIN_F.targetLooksAtMe(character, myHead.Position)
                            and 1 or 0
                        local distance = (part.Position - root.Position).Magnitude

                        local better = group > bestGroup
                            or (group == bestGroup
                                and visibleRank > bestVisible)
                            or (group == bestGroup
                                and visibleRank == bestVisible
                                and lookingRank > bestLooking)
                            or (group == bestGroup
                                and visibleRank == bestVisible
                                and lookingRank == bestLooking
                                and distance < bestDistance)
                        if better then
                            bestPart = part
                            bestGroup = group
                            bestVisible = visibleRank
                            bestLooking = lookingRank
                            bestDistance = distance
                        end
                    end
                end
            end
        end
        return bestPart
    end

    -- Временное отключение аима, если игрок сам крутит камеру.
    __TIMKA_MAIN_F.connect(UIS.InputBegan, function(input, processed)
        local cam = Workspace.CurrentCamera
        if not cam or processed then return end
        if input.UserInputType == Enum.UserInputType.Touch
            and input.Position.X > cam.ViewportSize.X * 0.45 then
            __TIMKA_MAIN_S.cameraTouches[input] = true
        end
    end)
    __TIMKA_MAIN_F.connect(UIS.InputChanged, function(input, processed)
        local isMouse = input.UserInputType
            == Enum.UserInputType.MouseMovement and not processed
        if isMouse or __TIMKA_MAIN_S.cameraTouches[input] then
            __TIMKA_MAIN_S.lastManualInput = os.clock()
            if __TIMKA_MAIN_S.returning then
                __TIMKA_MAIN_S.returning = false
                __TIMKA_MAIN_S.preAimRotation = nil
            end
        end
    end)
    __TIMKA_MAIN_F.connect(UIS.InputEnded, function(input)
        __TIMKA_MAIN_S.cameraTouches[input] = nil
    end)
    __TIMKA_MAIN_F.connect(UIS.WindowFocusReleased, function()
        table.clear(__TIMKA_MAIN_S.cameraTouches)
    end)

    __TIMKA_MAIN_F.connect(RunService.RenderStepped, function(dt)
        if not active then return end
        camera = Workspace.CurrentCamera
        if not camera then return end
        if __TIMKA_MAIN_S.returning and __TIMKA_MAIN_S.preAimRotation then
            local desired = CFrame.new(camera.CFrame.Position)
                * __TIMKA_MAIN_S.preAimRotation
            local factor = 1 - math.exp(-dt / 0.12)
            camera.CFrame = camera.CFrame:Lerp(desired, factor)
            if (camera.CFrame.LookVector - desired.LookVector).Magnitude
                < 0.01 then
                camera.CFrame = desired
                __TIMKA_MAIN_S.returning = false
                __TIMKA_MAIN_S.preAimRotation = nil
            end
            return
        end
        if not __TIMKA_MAIN_S.aimEnabled or os.clock() - __TIMKA_MAIN_S.lastManualInput < 0.35 then
            return
        end
        local now = os.clock()
        if now >= __TIMKA_MAIN_S.nextTargetScan then
            __TIMKA_MAIN_S.selectedTarget = __TIMKA_MAIN_F.getTarget()
            __TIMKA_MAIN_S.nextTargetScan = now + 0.1
        end
        local target = __TIMKA_MAIN_S.selectedTarget
        if not target or not target.Parent
            or not target:IsDescendantOf(Workspace) then return end
        if (target.Position - camera.CFrame.Position).Magnitude
            < 0.001 then return end
        if not __TIMKA_MAIN_S.preAimRotation then
            __TIMKA_MAIN_S.preAimRotation = camera.CFrame.Rotation
        end
        local desired = CFrame.lookAt(
            camera.CFrame.Position, target.Position
        )
        local factor = __TIMKA_MAIN_S.smoothness <= 0
            and 1 or math.clamp(dt / __TIMKA_MAIN_S.smoothness, 0, 1)
        camera.CFrame = camera.CFrame:Lerp(desired, factor)
    end)
    __TIMKA_MAIN_F.connect(player.CharacterAdded, function()
        __TIMKA_MAIN_S.selectedTarget, __TIMKA_MAIN_S.nextTargetScan = nil, 0
        __TIMKA_MAIN_S.preAimRotation, __TIMKA_MAIN_S.returning = nil, false
        table.clear(__TIMKA_MAIN_S.cameraTouches)
    end)

    -- ===== КАРТОЧКА AIMBOT =====
    local aimCard, aimInside = __TIMKA_MAIN_F.uiCard(
        "aim", "⊕  НАВЕДЕНИЕ И ПРИОРИТЕТЫ", 390
    )
    __TIMKA_MAIN_F.uiToggle(aimInside, "Автонаводка", 0,
        __TIMKA_MAIN_S.aimEnabled, function(value)
            local wasEnabled = __TIMKA_MAIN_S.aimEnabled
            __TIMKA_MAIN_S.aimEnabled = value
            settings.aimEnabled = value
            __TIMKA_MAIN_S.selectedTarget, __TIMKA_MAIN_S.nextTargetScan = nil, 0
            if value then
                __TIMKA_MAIN_S.preAimRotation, __TIMKA_MAIN_S.returning = nil, false
            else
                __TIMKA_MAIN_S.returning = wasEnabled and __TIMKA_MAIN_S.preAimRotation ~= nil
            end
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiToggle(aimInside, "Обзор 360°", 36,
        __TIMKA_MAIN_S.aim360, function(value)
            __TIMKA_MAIN_S.aim360 = value
            settings.aim360 = value
            __TIMKA_MAIN_S.selectedTarget, __TIMKA_MAIN_S.nextTargetScan = nil, 0
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiToggle(aimInside, "Приоритет без стен", 72,
        __TIMKA_MAIN_S.preferVisible, function(value)
            __TIMKA_MAIN_S.preferVisible = value
            settings.preferVisible = value
            __TIMKA_MAIN_S.nextTargetScan = 0
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiToggle(aimInside, "Приоритет: смотрит на меня", 108,
        __TIMKA_MAIN_S.preferLooking, function(value)
            __TIMKA_MAIN_S.preferLooking = value
            settings.preferLooking = value
            __TIMKA_MAIN_S.nextTargetScan = 0
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiToggle(aimInside, "Не целиться в друзей", 144,
        __TIMKA_MAIN_S.ignoreFriends, function(value)
            __TIMKA_MAIN_S.ignoreFriends = value
            settings.ignoreFriends = value
            __TIMKA_MAIN_S.selectedTarget, __TIMKA_MAIN_S.nextTargetScan = nil, 0
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiToggle(aimInside, "Приоритет выбранных игроков", 180,
        priorityEnabled, function(value)
            priorityEnabled = value
            __TIMKA_MAIN_S.selectedTarget, __TIMKA_MAIN_S.nextTargetScan = nil, 0
        end)
    __TIMKA_MAIN_F.uiStepper(aimInside, "FOV", 218,
        __TIMKA_MAIN_S.fovRadius, 20, 600, 10, 0, function(value)
            __TIMKA_MAIN_S.fovRadius = value
            settings.fovRadius = value
            __TIMKA_MAIN_S.nextTargetScan = 0
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiStepper(aimInside, "Плавность", 260,
        __TIMKA_MAIN_S.smoothness, 0, 1, 0.05, 2, function(value)
            __TIMKA_MAIN_S.smoothness = value
            settings.smoothness = value
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiLabel(aimInside,
        "СП > выбранные > остальные. Белый список исключён.",
        306, 33)
end

    -- ===== ЧАСТЬ 7: ИГРОКИ / СП / ТП / БЕЛЫЙ СПИСОК =====
    -- Используем таблицы из частей 1 и 6, НЕ создаём их повторно.
    local priorityRows, whiteRows = {}, {}
    local invalidateTarget

    local priorityCard, priorityInside = __TIMKA_MAIN_F.uiCard(
        "priority", "♛  ПРИОРИТЕТ ИГРОКОВ", 300
    )
    local prioritySummary = __TIMKA_MAIN_F.uiStatus(priorityInside, "Загрузка игроков...", 0)
    __TIMKA_MAIN_F.uiButton(priorityInside, "Снять все приоритеты", 32, function()
        table.clear(priorityTargets)
        table.clear(__TIMKA_MAIN_S.superPriorityTargets)
        invalidateTarget()
    end, __TIMKA_MAIN_S.violet)

    local whiteCard, whiteInside = __TIMKA_MAIN_F.uiCard(
        "whitelist", "♧  БЕЛЫЙ СПИСОК", 260
    )
    local whiteSummary = __TIMKA_MAIN_F.uiStatus(whiteInside, "Загрузка игроков...", 0)

    -- Прокручиваемые списки, чтобы не растягивать окно на сервере
    -- с большим количеством участников.
    __TIMKA_MAIN_F.makePlayerList = function(parent, y, height)
        local list = __TIMKA_MAIN_F.new("ScrollingFrame", parent, {
            Position = UDim2.fromOffset(0, y),
            Size = UDim2.new(1, 0, 0, height),
            BackgroundColor3 = __TIMKA_MAIN_S.C.base,
            BackgroundTransparency = 0.22,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = __TIMKA_MAIN_S.cyan,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.fromOffset(0, 0),
            ScrollingDirection = Enum.ScrollingDirection.Y
        })
        __TIMKA_MAIN_F.corner(list, 9)
        __TIMKA_MAIN_F.stroke(list, __TIMKA_MAIN_S.violet, 0.72)
        __TIMKA_MAIN_F.new("UIListLayout", list, {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 5)
        })
        __TIMKA_MAIN_F.new("UIPadding", list, {
            PaddingTop = UDim.new(0, 5),
            PaddingBottom = UDim.new(0, 5),
            PaddingLeft = UDim.new(0, 5),
            PaddingRight = UDim.new(0, 9)
        })
        return list
    end

    local priorityList = __TIMKA_MAIN_F.makePlayerList(priorityInside, 76, 154)
    __TIMKA_MAIN_F.uiLabel(priorityInside,
        "П — приоритет  |  СП — супер  |  Б — белый список", 235, 20)
    local whiteListFrame = __TIMKA_MAIN_F.makePlayerList(whiteInside, 32, 132)
    __TIMKA_MAIN_F.uiButton(whiteInside, "Очистить белый список", 174, function()
        table.clear(__TIMKA_MAIN_S.whiteList)
        invalidateTarget()
    end, __TIMKA_MAIN_S.C.red)

    -- Все кнопки создаются один раз на игрока.
    __TIMKA_MAIN_F.smallPlayerButton = function(parent, caption, x, width)
        local btn = __TIMKA_MAIN_F.new("TextButton", parent, {
            Position = UDim2.new(x, 2, 0, 3),
            Size = UDim2.new(width, -4, 1, -6),
            BackgroundColor3 = __TIMKA_MAIN_S.C.panelLight,
            Text = caption,
            TextColor3 = __TIMKA_MAIN_S.C.white,
            TextSize = 11,
            Font = Enum.Font.GothamBold,
            AutoButtonColor = false,
            TextWrapped = true
        })
        __TIMKA_MAIN_F.corner(btn, 7)
        __TIMKA_MAIN_F.stroke(btn, __TIMKA_MAIN_S.violet, 0.7)
        return btn
    end

    __TIMKA_MAIN_F.refreshSelections = function()
        if not active then return end
        local sorted = {}
        for other in pairs(priorityRows) do
            table.insert(sorted, other)
        end
        table.sort(sorted, function(a, b)
            return a.Name:lower() < b.Name:lower()
        end)

        local normalCount, superCount, whiteCount = 0, 0, 0
        for index, other in ipairs(sorted) do
            local id = other.UserId
            local normal = priorityTargets[id] == true
            local super = __TIMKA_MAIN_S.superPriorityTargets[id] == true
            local white = __TIMKA_MAIN_S.whiteList[id] == true
            if normal then normalCount = normalCount + 1 end
            if super then superCount = superCount + 1 end
            if white then whiteCount = whiteCount + 1 end

            local data = priorityRows[other]
            data.frame.LayoutOrder = index
            data.name.Text = other.DisplayName .. "\n@" .. other.Name
            data.normal.Text = normal and "П ✓" or "П"
            data.super.Text = super and "СП ✓" or "СП"
            data.white.Text = white and "Б ✓" or "Б"
            data.normal.BackgroundColor3 = normal and __TIMKA_MAIN_S.violet or __TIMKA_MAIN_S.C.panelLight
            data.super.BackgroundColor3 = super and __TIMKA_MAIN_S.C.red or __TIMKA_MAIN_S.C.panelLight
            data.white.BackgroundColor3 = white and __TIMKA_MAIN_S.C.green or __TIMKA_MAIN_S.C.panelLight

            local whiteData = whiteRows[other]
            if whiteData then
                whiteData.frame.LayoutOrder = index
                whiteData.button.Text = (white and "[✓]  " or "[ ]  ")
                    .. other.DisplayName .. "  @" .. other.Name
                whiteData.button.BackgroundColor3 = white
                    and Color3.fromRGB(27, 104, 101) or __TIMKA_MAIN_S.C.panelLight
            end
        end
        prioritySummary.Text = string.format(
            "Игроков: %d   |   П: %d   |   СП: %d",
            #sorted, normalCount, superCount
        )
        whiteSummary.Text = string.format(
            "В белом списке: %d   |   игроков: %d",
            whiteCount, #sorted
        )
    end

    invalidateTarget = function()
        __TIMKA_MAIN_S.selectedTarget = nil
        __TIMKA_MAIN_S.nextTargetScan = 0
        __TIMKA_MAIN_F.refreshSelections()
    end

    -- Безопасная попытка телепорта: персонажи могут исчезнуть
    -- или возродиться в момент нажатия кнопки.
    __TIMKA_MAIN_F.teleportToPlayer = function(other)
        if not active or other.Parent ~= Players then
            status("ТП: игрок уже вышел")
            return
        end
        local myChar = player.Character
        local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
        local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
        local targetChar = other.Character
        local targetRoot = targetChar and targetChar:FindFirstChild(
            "HumanoidRootPart"
        )
        local targetHum = targetChar and targetChar:FindFirstChildOfClass(
            "Humanoid"
        )
        if not myRoot or not myHum or myHum.Health <= 0 or myHum.Sit then
            status("ТП: дождись возрождения или встань")
            return
        end
        if not targetRoot or not targetHum or targetHum.Health <= 0
            or not targetRoot:IsDescendantOf(Workspace) then
            status("ТП: цель не загружена")
            return
        end
        if settings.stagedTP and extrasAPI.stagedMove then
            local started = extrasAPI.stagedMove(targetRoot.Position + targetRoot.CFrame.RightVector * 4,
                function(success, message)
                    status(message)
                    if success then invalidateTarget() end
                end)
            if not started then status("ТП: перемещение недоступно") end
            return
        end
        local success = pcall(function()
            local pivotOffset = myRoot.CFrame:ToObjectSpace(
                myChar:GetPivot()
            )
            local destination = targetRoot.CFrame * CFrame.new(4, 0, 0)
            myChar:PivotTo(destination * pivotOffset)
            myRoot.AssemblyLinearVelocity = Vector3.zero
            myRoot.AssemblyAngularVelocity = Vector3.zero
        end)
        status(success and ("Попытка ТП к @" .. other.Name)
            or "ТП: ошибка перемещения")
        if success then invalidateTarget() end
    end

    __TIMKA_MAIN_F.addListPlayer = function(other)
        if other == player or priorityRows[other] then return end
        local frame = __TIMKA_MAIN_F.new("Frame", priorityList, {
            Name = "Player_" .. other.UserId,
            Size = UDim2.new(1, 0, 0, 43),
            BackgroundColor3 = __TIMKA_MAIN_S.C.panel,
            BackgroundTransparency = 0.12,
            BorderSizePixel = 0
        })
        __TIMKA_MAIN_F.corner(frame, 8)
        local name = __TIMKA_MAIN_F.smallPlayerButton(frame, other.DisplayName, 0, 0.42)
        name.TextSize = 10
        name.TextXAlignment = Enum.TextXAlignment.Left
        local normal = __TIMKA_MAIN_F.smallPlayerButton(frame, "П", 0.42, 0.145)
        local super = __TIMKA_MAIN_F.smallPlayerButton(frame, "СП", 0.565, 0.145)
        local white = __TIMKA_MAIN_F.smallPlayerButton(frame, "Б", 0.71, 0.145)
        local tp = __TIMKA_MAIN_F.smallPlayerButton(frame, "ТП", 0.855, 0.145)
        priorityRows[other] = {
            frame = frame, name = name, normal = normal,
            super = super, white = white
        }
        __TIMKA_MAIN_F.connect(normal.Activated, function()
            priorityTargets[other.UserId] = not priorityTargets[other.UserId]
                or nil
            invalidateTarget()
        end)
        __TIMKA_MAIN_F.connect(super.Activated, function()
            __TIMKA_MAIN_S.superPriorityTargets[other.UserId] =
                not __TIMKA_MAIN_S.superPriorityTargets[other.UserId] or nil
            invalidateTarget()
        end)
        __TIMKA_MAIN_F.connect(white.Activated, function()
            __TIMKA_MAIN_S.whiteList[other.UserId] = not __TIMKA_MAIN_S.whiteList[other.UserId] or nil
            invalidateTarget()
        end)
        __TIMKA_MAIN_F.connect(tp.Activated, function() __TIMKA_MAIN_F.teleportToPlayer(other) end)
        __TIMKA_MAIN_F.connect(name.Activated, function()
            status("Выбран игрок: @" .. other.Name)
        end)

        local whiteFrame = __TIMKA_MAIN_F.new("Frame", whiteListFrame, {
            Size = UDim2.new(1, 0, 0, 34),
            BackgroundTransparency = 1
        })
        local whiteButton = __TIMKA_MAIN_F.smallPlayerButton(whiteFrame, "", 0, 1)
        whiteButton.TextXAlignment = Enum.TextXAlignment.Left
        whiteRows[other] = {frame = whiteFrame, button = whiteButton}
        __TIMKA_MAIN_F.connect(whiteButton.Activated, function()
            __TIMKA_MAIN_S.whiteList[other.UserId] = not __TIMKA_MAIN_S.whiteList[other.UserId] or nil
            invalidateTarget()
        end)
        __TIMKA_MAIN_F.refreshSelections()
    end

    __TIMKA_MAIN_F.connect(Players.PlayerAdded, __TIMKA_MAIN_F.addListPlayer)
    __TIMKA_MAIN_F.connect(Players.PlayerRemoving, function(other)
        local data, whiteData = priorityRows[other], whiteRows[other]
        if data then data.frame:Destroy(); priorityRows[other] = nil end
        if whiteData then
            whiteData.frame:Destroy()
            whiteRows[other] = nil
        end
        priorityTargets[other.UserId] = nil
        __TIMKA_MAIN_S.superPriorityTargets[other.UserId] = nil
        __TIMKA_MAIN_S.whiteList[other.UserId] = nil
        invalidateTarget()
    end)
    for _, other in ipairs(Players:GetPlayers()) do
        __TIMKA_MAIN_F.addListPlayer(other)
    end
    __TIMKA_MAIN_F.refreshSelections()


    -- ===== ЧАСТЬ 8: ЗАЩИТА / HITBOX / СТЕНЫ / КАМЕРА =====
do
    -- Все изменённые свойства восстанавливаем при выключении.
    local spinHumanoid, savedAutoRotate = nil, nil
    __TIMKA_MAIN_F.stopSpin = function()
        if spinHumanoid and spinHumanoid.Parent then
            pcall(function() spinHumanoid.AutoRotate = savedAutoRotate end)
        end
        spinHumanoid, savedAutoRotate = nil, nil
    end

    __TIMKA_MAIN_F.restoreHitbox = function(other)
        local data = __TIMKA_MAIN_S.originalHitboxes[other]
        if not data then return end
        __TIMKA_MAIN_S.originalHitboxes[other] = nil
        local root = data.root
        if root and root.Parent then
            pcall(function()
                root.Size = data.size
                root.Transparency = data.transparency
                root.CanCollide = data.canCollide
            end)
        end
    end

    __TIMKA_MAIN_F.updateHitboxes = function()
        for _, other in ipairs(Players:GetPlayers()) do
            if other ~= player then
                local char = other.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                local allowed = __TIMKA_MAIN_S.hitboxEnabled and not __TIMKA_MAIN_S.whiteList[other.UserId]
                    and root and root:IsA("BasePart")
                local previous = __TIMKA_MAIN_S.originalHitboxes[other]
                if previous and (not allowed or previous.root ~= root) then
                    __TIMKA_MAIN_F.restoreHitbox(other)
                end
                if allowed then
                    if not __TIMKA_MAIN_S.originalHitboxes[other] then
                        __TIMKA_MAIN_S.originalHitboxes[other] = {
                            root = root, size = root.Size,
                            transparency = root.Transparency,
                            canCollide = root.CanCollide
                        }
                    end
                    local targetSize = Vector3.new(
                        __TIMKA_MAIN_S.hitboxSize, __TIMKA_MAIN_S.hitboxSize, __TIMKA_MAIN_S.hitboxSize
                    )
                    if root.Size ~= targetSize then root.Size = targetSize end
                    if root.Transparency ~= 0.7 then root.Transparency = 0.7 end
                    if root.CanCollide then root.CanCollide = false end
                end
            end
        end
    end

    -- В старом скрипте «Wallbang» отключал коллизии объектов.
    -- Оставляем этот режим, но не обещаем пробитие пуль сервером.
    local wallGeneration = 0
    __TIMKA_MAIN_F.isWallPart = function(part)
        if not part:IsA("BasePart") or not part.CanCollide then
            return false
        end
        local name = part.Name:lower()
        -- Только достаточно вертикальные и тонкие перегородки.
        -- Горизонтальные платформы и пол никогда не отключаем.
        if part.Size.Y < 3 or math.min(part.Size.X, part.Size.Z) > 4 then
            return false
        end
        if name == "baseplate" or name == "floor"
            or name == "ground" or name == "humanoidrootpart"
            or name == "head" then return false end
        local ancestor = part.Parent
        while ancestor and ancestor ~= Workspace do
            if ancestor:IsA("Model")
                and ancestor:FindFirstChildOfClass("Humanoid") then
                return false
            end
            ancestor = ancestor.Parent
        end
        return true
    end
    __TIMKA_MAIN_F.changeWall = function(part)
        if not __TIMKA_MAIN_F.isWallPart(part) then return end
        if __TIMKA_MAIN_S.savedWallCollisions[part] ~= nil then return end
        __TIMKA_MAIN_S.savedWallCollisions[part] = part.CanCollide
        part.CanCollide = false
    end
    __TIMKA_MAIN_F.restoreWalls = function()
        wallGeneration = wallGeneration + 1
        for part, oldValue in pairs(__TIMKA_MAIN_S.savedWallCollisions) do
            if part and part.Parent then
                pcall(function() part.CanCollide = oldValue end)
            end
        end
        table.clear(__TIMKA_MAIN_S.savedWallCollisions)
    end
    __TIMKA_MAIN_F.setWallbang = function(enabled)
        __TIMKA_MAIN_S.wallbangEnabled = enabled
        wallGeneration = wallGeneration + 1
        if not enabled then __TIMKA_MAIN_F.restoreWalls(); return end
        local generation = wallGeneration
        task.spawn(function()
            for index, part in ipairs(Workspace:GetDescendants()) do
                if not active or not __TIMKA_MAIN_S.wallbangEnabled
                    or generation ~= wallGeneration then return end
                __TIMKA_MAIN_F.changeWall(part)
                if index % 120 == 0 then task.wait() end
            end
        end)
    end
    __TIMKA_MAIN_F.connect(Workspace.DescendantAdded, function(part)
        if not __TIMKA_MAIN_S.wallbangEnabled then return end
        task.defer(function()
            if active and __TIMKA_MAIN_S.wallbangEnabled and part.Parent then
                __TIMKA_MAIN_F.changeWall(part)
            end
        end)
    end)
    __TIMKA_MAIN_F.connect(Players.PlayerRemoving, __TIMKA_MAIN_F.restoreHitbox)

    local protectionTimer = 0
    __TIMKA_MAIN_F.connect(RunService.Heartbeat, function(dt)
        if not active then return end
        local char = player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if __TIMKA_MAIN_S.spinEnabled and root and hum and hum.Health > 0 then
            if spinHumanoid ~= hum then
                __TIMKA_MAIN_F.stopSpin()
                spinHumanoid, savedAutoRotate = hum, hum.AutoRotate
            end
            hum.AutoRotate = false
            root.CFrame = root.CFrame * CFrame.Angles(
                0, math.rad(__TIMKA_MAIN_S.spinSpeed * dt), 0
            )
        else
            __TIMKA_MAIN_F.stopSpin()
        end
        if __TIMKA_MAIN_S.antiFlingEnabled and root and hum and hum.Health > 0 then
            if root.AssemblyAngularVelocity.Magnitude > 100 then
                root.AssemblyAngularVelocity = Vector3.zero
            end
        end
        protectionTimer = protectionTimer + dt
        if protectionTimer >= 0.35 then
            protectionTimer = 0
            __TIMKA_MAIN_F.updateHitboxes()
        end
    end)

    local protectCard, protectInside = __TIMKA_MAIN_F.uiCard(
        "protection", "⬡  ЗАЩИТА И ЧИТЫ", 333
    )
    __TIMKA_MAIN_F.uiToggle(protectInside, "Anti-Fling", 0,
        __TIMKA_MAIN_S.antiFlingEnabled, function(value)
            __TIMKA_MAIN_S.antiFlingEnabled = value
            settings.antiFlingEnabled = value
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiToggle(protectInside, "Кручение персонажа", 38,
        __TIMKA_MAIN_S.spinEnabled, function(value)
            __TIMKA_MAIN_S.spinEnabled = value
            settings.spinEnabled = value
            if not value then __TIMKA_MAIN_F.stopSpin() end
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiStepper(protectInside, "Скорость вращения", 76,
        __TIMKA_MAIN_S.spinSpeed, 100, 5000, 100, 0, function(value)
            __TIMKA_MAIN_S.spinSpeed = value
            settings.spinSpeed = value
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiSeparator(protectInside, 117)
    __TIMKA_MAIN_F.uiToggle(protectInside, "Hitbox Expander", 127,
        __TIMKA_MAIN_S.hitboxEnabled, function(value)
            __TIMKA_MAIN_S.hitboxEnabled = value
            settings.hitboxEnabled = value
            __TIMKA_MAIN_F.updateHitboxes()
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiStepper(protectInside, "Размер Hitbox", 165,
        __TIMKA_MAIN_S.hitboxSize, 2, 50, 1, 0, function(value)
            __TIMKA_MAIN_S.hitboxSize = value
            settings.hitboxSize = value
            __TIMKA_MAIN_F.updateHitboxes()
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiSeparator(protectInside, 207)
    __TIMKA_MAIN_F.uiToggle(protectInside, "Стены без коллизий (локально)", 217,
        __TIMKA_MAIN_S.wallbangEnabled, function(value)
            __TIMKA_MAIN_F.setWallbang(value)
            settings.wallbangEnabled = value
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiLabel(protectInside,
        "Это старый режим Wallbang: он меняет коллизии, а не пули.",
        255, 27)

    -- Правильные свойства зума принадлежат Player, а не Camera.
    local originalCameraMode = player.CameraMode
    local originalMinZoom = player.CameraMinZoomDistance
    local originalMaxZoom = player.CameraMaxZoomDistance
    local cameraChanged = settings.cameraOverride == "third" or settings.cameraOverride == "first"
    local thirdPerson = settings.cameraOverride == "third"
    __TIMKA_MAIN_F.applyCamera = function()
        if not cameraChanged then return end
        if thirdPerson then
            if player.CameraMode ~= Enum.CameraMode.Classic then player.CameraMode = Enum.CameraMode.Classic end
            if player.CameraMaxZoomDistance ~= 20 then player.CameraMaxZoomDistance = 20 end
            if player.CameraMinZoomDistance ~= 10 then player.CameraMinZoomDistance = 10 end
        else
            if player.CameraMinZoomDistance ~= 0.5 then player.CameraMinZoomDistance = 0.5 end
            if player.CameraMaxZoomDistance ~= 0.5 then player.CameraMaxZoomDistance = 0.5 end
            if player.CameraMode ~= Enum.CameraMode.LockFirstPerson then player.CameraMode = Enum.CameraMode.LockFirstPerson end
        end
    end
    extrasAPI.repairCamera = __TIMKA_MAIN_F.applyCamera
    __TIMKA_MAIN_F.restoreCamera = function()
        if not cameraChanged then return end
        pcall(function()
            player.CameraMode = Enum.CameraMode.Classic
            player.CameraMinZoomDistance = 0.5
            player.CameraMaxZoomDistance = originalMaxZoom
            player.CameraMinZoomDistance = originalMinZoom
            player.CameraMode = originalCameraMode
        end)
        cameraChanged = false
    end
    local cameraCard, cameraInside = __TIMKA_MAIN_F.uiCard(
        "camera", "▣  НАСТРОЙКИ КАМЕРЫ", 170
    )
    local cameraStatus = __TIMKA_MAIN_F.uiStatus(
        cameraInside, cameraChanged and (thirdPerson and "Вид от третьего лица" or "Вид от первого лица") or "Используются настройки камеры игры", 0
    )
    local cameraButton
    cameraButton = __TIMKA_MAIN_F.uiButton(cameraInside, "Переключить вид камеры", 38,
        function()
            local oldChanged, oldThird = cameraChanged, thirdPerson
            thirdPerson = not thirdPerson
            cameraChanged = true
            local success = pcall(__TIMKA_MAIN_F.applyCamera)
            if success then
                settings.cameraOverride = thirdPerson and "third" or "first"
                saveSettings()
                cameraStatus.Text = thirdPerson
                    and "Вид от третьего лица" or "Вид от первого лица"
            else
                cameraChanged, thirdPerson = oldChanged, oldThird
                if oldChanged then pcall(__TIMKA_MAIN_F.applyCamera) else
                    cameraChanged = true
                    __TIMKA_MAIN_F.restoreCamera()
                end
                cameraStatus.Text = "Камера: игра ограничивает управление"
            end
        end, __TIMKA_MAIN_S.cyan)
    __TIMKA_MAIN_F.uiButton(cameraInside, "Вернуть камеру игры", 82, function()
        __TIMKA_MAIN_F.restoreCamera()
        thirdPerson = false
        settings.cameraOverride = "game"
        saveSettings()
        cameraStatus.Text = "Настройки камеры восстановлены"
    end, __TIMKA_MAIN_S.violet)

    __TIMKA_MAIN_F.registerCleanup(function()
        __TIMKA_MAIN_F.stopSpin()
        for other in pairs(__TIMKA_MAIN_S.originalHitboxes) do __TIMKA_MAIN_F.restoreHitbox(other) end
        __TIMKA_MAIN_F.restoreWalls()
        __TIMKA_MAIN_F.restoreCamera()
    end)
    if __TIMKA_MAIN_S.wallbangEnabled then __TIMKA_MAIN_F.setWallbang(true) end
    if __TIMKA_MAIN_S.hitboxEnabled then __TIMKA_MAIN_F.updateHitboxes() end
end


    -- ===== ЧАСТЬ 9: ПОЛЁТ И NOCLIP =====
    -- Управление: джойстик Roblox + отдельные кнопки высоты.
    do
        local flyEnabled, noclipEnabled = false, false
        extrasAPI.flightBusy = function() return flyEnabled or noclipEnabled end
        local flySpeed, failedRoot = 50, nil
        local flyRoot, flyHumanoid, originalAutoRotate
        local flyAttachment, flyVelocity, flyOrientation
        local verticalHeld, collisions = {}, {}
        local noclipCharacter, noclipDescConnection
        local collisionTimer, flyTextTimer = 0, 0
        -- Кнопки высоты появляются только при полёте.
        local flightPad = __TIMKA_MAIN_F.new("Frame", __TIMKA_MAIN_S.gui, {
            Name = "TimkaFlightControls",
            Size = UDim2.fromOffset(82, 130),
            Position = UDim2.new(1, -94, 0.5, -65),
            BackgroundTransparency = 1,
            Visible = false,
            ZIndex = 30
        })
        local function heightButton(textValue, offsetY, direction)
            local object = __TIMKA_MAIN_F.new("TextButton", flightPad, {
                Size = UDim2.fromOffset(80, 58),
                Position = UDim2.fromOffset(0, offsetY),
                BackgroundColor3 = __TIMKA_MAIN_S.C.panel,
                BackgroundTransparency = 0.08,
                Text = textValue, TextColor3 = __TIMKA_MAIN_S.C.white,
                TextSize = 12, Font = Enum.Font.GothamBold,
                AutoButtonColor = false, ZIndex = 31
            })
            __TIMKA_MAIN_F.corner(object, 12)
            __TIMKA_MAIN_F.stroke(object, direction > 0 and __TIMKA_MAIN_S.cyan or __TIMKA_MAIN_S.violet, 0.12, 2)
            __TIMKA_MAIN_F.connect(object.InputBegan, function(input)
                local t = input.UserInputType
                if t == Enum.UserInputType.Touch
                    or t == Enum.UserInputType.MouseButton1 then
                    verticalHeld[input] = direction
                end
            end)
            return object
        end
        heightButton("▲ ВВЕРХ", 0, 1)
        heightButton("▼ ВНИЗ", 70, -1)
        __TIMKA_MAIN_F.connect(UIS.InputEnded, function(input)
            verticalHeld[input] = nil
        end)
        __TIMKA_MAIN_F.connect(UIS.WindowFocusReleased, function()
            table.clear(verticalHeld)
        end)
        local function stopFlight()
            if flyVelocity then flyVelocity:Destroy() end
            if flyOrientation then flyOrientation:Destroy() end
            if flyAttachment then flyAttachment:Destroy() end
            flyVelocity, flyOrientation, flyAttachment = nil, nil, nil
            if flyHumanoid and flyHumanoid.Parent then
                if not __TIMKA_MAIN_S.spinEnabled and originalAutoRotate ~= nil then
                    flyHumanoid.AutoRotate = originalAutoRotate
                end
            end
            if flyRoot and flyRoot.Parent then
                flyRoot.AssemblyLinearVelocity = Vector3.zero
                flyRoot.AssemblyAngularVelocity = Vector3.zero
            end
            flyRoot, flyHumanoid, originalAutoRotate = nil, nil, nil
            table.clear(verticalHeld)
            flightPad.Visible = false
        end
        local function restoreCollisions()
            for part, original in pairs(collisions) do
                if part and part.Parent then
                    pcall(function() part.CanCollide = original end)
                end
            end
            table.clear(collisions)
        end
        local function trackNoclipPart(part)
            if not noclipEnabled or not part:IsA("BasePart") then return end
            if collisions[part] == nil then
                collisions[part] = part.CanCollide
            end
            part.CanCollide = false
        end
        local function watchNoclipCharacter(character)
            if noclipDescConnection then
                noclipDescConnection:Disconnect()
                noclipDescConnection = nil
            end
            noclipCharacter = character
            if not character then return end
            noclipDescConnection = character.DescendantAdded:Connect(
                function(part)
                    if active and noclipEnabled then
                        trackNoclipPart(part)
                    end
                end
            )
            if noclipEnabled then
                for _, part in ipairs(character:GetDescendants()) do
                    trackNoclipPart(part)
                end
            end
        end
        local function setNoclip(enabled)
            noclipEnabled = enabled
            if not enabled then
                restoreCollisions()
            elseif noclipCharacter then
                for _, part in ipairs(noclipCharacter:GetDescendants()) do
                    trackNoclipPart(part)
                end
            end
        end
        local function startFlight(root, humanoid)
            stopFlight()
            flyRoot, flyHumanoid = root, humanoid
            originalAutoRotate = humanoid.AutoRotate
            humanoid.AutoRotate = false
            flyAttachment = __TIMKA_MAIN_F.new("Attachment", root, {
                Name = "TimkaFlyAttachment"
            })
            flyVelocity = __TIMKA_MAIN_F.new("LinearVelocity", root, {
                Name = "TimkaFlyVelocity",
                Attachment0 = flyAttachment,
                RelativeTo = Enum.ActuatorRelativeTo.World,
                VelocityConstraintMode = Enum.VelocityConstraintMode.Vector,
                ForceLimitsEnabled = false,
                VectorVelocity = Vector3.zero
            })
            flyOrientation = __TIMKA_MAIN_F.new("AlignOrientation", root, {
                Name = "TimkaFlyOrientation",
                Attachment0 = flyAttachment,
                Mode = Enum.OrientationAlignmentMode.OneAttachment,
                MaxTorque = 1000000,
                Responsiveness = 25,
                CFrame = root.CFrame.Rotation
            })
            root.AssemblyLinearVelocity = Vector3.zero
            flightPad.Visible = UIS.TouchEnabled
        end
        -- Отдельная вкладка в горизонтальном меню.
        local flyCard, flyInside = __TIMKA_MAIN_F.uiCard(
            "flight", "➤  ПОЛЁТ / NOCLIP", 228
        )
        local flyStatus = __TIMKA_MAIN_F.uiStatus(flyInside, "Полёт выключен", 131)
        __TIMKA_MAIN_F.uiToggle(flyInside, "Включить полёт", 0, false, function(value)
            flyEnabled = value
            failedRoot = nil
            if not value then stopFlight() end
            flyStatus.Text = value and "Полёт включён" or "Полёт выключен"
        end)
        __TIMKA_MAIN_F.uiStepper(flyInside, "Скорость полёта", 42,
            flySpeed, 10, 150, 10, 0, function(value)
                flySpeed = value
            end)
        __TIMKA_MAIN_F.uiToggle(flyInside, "Noclip / сквозь стены", 87,
            false, function(value)
                setNoclip(value)
                status(value and "Noclip включён" or "Noclip выключен")
            end)
        __TIMKA_MAIN_F.uiLabel(flyInside,
            "Джойстик — движение, ▲ / ▼ — высота.", 163, 26)
        watchNoclipCharacter(player.Character)
        __TIMKA_MAIN_F.connect(player.CharacterAdded, function(character)
            failedRoot = nil
            restoreCollisions()
            watchNoclipCharacter(character)
        end)
        __TIMKA_MAIN_F.connect(player.CharacterRemoving, function()
            stopFlight()
            restoreCollisions()
            watchNoclipCharacter(nil)
            failedRoot = nil
        end)
        -- Обновляем коллизии без постоянного сканирования мира.
        __TIMKA_MAIN_F.connect(RunService.Stepped, function(_, dt)
            if not active or not noclipEnabled then return end
            collisionTimer = collisionTimer + dt
            if collisionTimer < 0.05 then return end
            collisionTimer = 0
            for part in pairs(collisions) do
                if part and part.Parent then
                    if part.CanCollide then
                        part.CanCollide = false
                    end
                else
                    collisions[part] = nil
                end
            end
        end)
        local function key(code)
            return UIS:IsKeyDown(code) and 1 or 0
        end
        __TIMKA_MAIN_F.connect(RunService.Heartbeat, function(dt)
            if not active or not flyEnabled then return end
            local character = player.Character
            local root = character and character:FindFirstChild(
                "HumanoidRootPart"
            )
            local hum = character and character:FindFirstChildOfClass(
                "Humanoid"
            )
            if not root or not hum or hum.Health <= 0
                or root.Anchored or hum.Sit then
                if flyRoot then stopFlight() end
                flyStatus.Text = "Полёт: ожидаю персонажа"
                return
            end
            if root == failedRoot then return end
            if root ~= flyRoot or not flyVelocity or not flyVelocity.Parent
                or not flyOrientation or not flyOrientation.Parent then
                local ok = pcall(startFlight, root, hum)
                if not ok then
                    stopFlight()
                    failedRoot = root
                    flyStatus.Text = "Полёт недоступен в этой игре"
                    return
                end
            end
            local cam = Workspace.CurrentCamera
            if not cam then
                flyVelocity.VectorVelocity = Vector3.zero
                return
            end
            local look = cam.CFrame.LookVector
            local forward = Vector3.new(look.X, 0, look.Z)
            if forward.Magnitude < 0.001 then
                local fallback = root.CFrame.LookVector
                forward = Vector3.new(fallback.X, 0, fallback.Z)
            end
            forward = forward.Magnitude > 0.001
                and forward.Unit or Vector3.new(0, 0, -1)
            local right = Vector3.new(-forward.Z, 0, forward.X)
            local movement = hum.MoveDirection
            movement = Vector3.new(movement.X, 0, movement.Z)
            local vertical = 0
            if not UIS:GetFocusedTextBox() then
                for _, direction in pairs(verticalHeld) do
                    vertical = vertical + direction
                end
                if UIS.KeyboardEnabled then
                    local x = key(Enum.KeyCode.D)
                        + key(Enum.KeyCode.Right)
                        - key(Enum.KeyCode.A)
                        - key(Enum.KeyCode.Left)
                    local z = key(Enum.KeyCode.W)
                        + key(Enum.KeyCode.Up)
                        - key(Enum.KeyCode.S)
                        - key(Enum.KeyCode.Down)
                    if x ~= 0 or z ~= 0 then
                        movement = right * x + forward * z
                    end
                    vertical = vertical + key(Enum.KeyCode.Space)
                        - math.max(key(Enum.KeyCode.LeftControl),
                            key(Enum.KeyCode.RightControl))
                end
            else
                movement = Vector3.zero
            end
            local desired = movement
                + Vector3.new(0, math.clamp(vertical, -1, 1), 0)
            if desired.Magnitude > 1 then desired = desired.Unit end
            flyVelocity.VectorVelocity = desired * flySpeed
            flyOrientation.CFrame = CFrame.lookAt(Vector3.zero, forward)
            hum.AutoRotate = false
            flyTextTimer = flyTextTimer + dt
            if flyTextTimer >= 0.25 then
                flyTextTimer = 0
                flyStatus.Text = "Полёт включён · " .. flySpeed
            end
        end)
        __TIMKA_MAIN_F.registerCleanup(function()
            flyEnabled, noclipEnabled = false, false
            stopFlight()
            restoreCollisions()
            if noclipDescConnection then
                noclipDescConnection:Disconnect()
            end
            noclipDescConnection, noclipCharacter = nil, nil
        end)
    end


    -- ===== ЧАСТЬ 10: НЕОНОВОЕ МИНИ-МЕНЮ ИГРОКА =====
do
    -- Одна система выбора: таблицы из частей 1, 6 и 7.
    local currentClickedPlayer = nil
    local clickRadius = math.clamp(tonumber(settings.popupRadius) or 35, 12, 90)
    local flingActive = false
    extrasAPI.flingBusy = function() return flingActive end
    local arenaRequest = {serial=0,finish=nil,remote=nil,connection=nil}
    local popupGeneration = 0

    -- Мини-меню в том же стиле, что большое: без группового градиента
    -- поверх текста, с непрозрачными карточками и RGB-неоном.
    -- SKETCH REPLICA: independent cyan/magenta neon mini-window.
    local clickMenu = __TIMKA_MAIN_F.new("Frame", __TIMKA_MAIN_S.gui, {
        Name = "TimkaPlayerPopup", Size = UDim2.fromOffset(330, 410),
        Position = UDim2.new(0.5, -165, 0.5, -205),
        BackgroundColor3 = Color3.fromRGB(3, 7, 31),
        BackgroundTransparency = 0.01, BorderSizePixel = 0,
        Visible = false, Active = true, ZIndex = 40
    })
    __TIMKA_MAIN_F.corner(clickMenu, 20)
    __TIMKA_MAIN_F.stroke(clickMenu, Color3.fromRGB(0, 230, 255), 0.01, 3)
    do
        local glow = __TIMKA_MAIN_F.new("Frame", clickMenu, {
            Name = "PopupSoftNeonGlow", BackgroundTransparency = 1,
            Position = UDim2.fromOffset(-2, -2),
            Size = UDim2.new(1, 4, 1, 4), ZIndex = 40
        })
        __TIMKA_MAIN_F.corner(glow, 21)
        __TIMKA_MAIN_F.stroke(glow, Color3.fromRGB(232, 28, 255), 0.73, 8)
    end
    local popupBackdrop = __TIMKA_MAIN_F.new("Frame", clickMenu, {
        Name = "SketchPopupBackdrop", Position = UDim2.fromOffset(3, 3),
        Size = UDim2.new(1, -6, 1, -6), BackgroundColor3 = __TIMKA_MAIN_S.C.base,
        BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 40
    })
    __TIMKA_MAIN_F.corner(popupBackdrop, 18)
    __TIMKA_MAIN_F.gradient(popupBackdrop, Color3.fromRGB(2, 11, 39),
        Color3.fromRGB(24, 3, 49), 28)
    for i = 1, 7 do
        __TIMKA_MAIN_F.new("Frame", popupBackdrop, {
            Position = UDim2.new(i/7, 0, .55, 0),
            AnchorPoint = Vector2.new(.5, .5),
            Size = UDim2.new(0, i%2==0 and 2 or 1, 1.7, 0),
            Rotation = 39, BackgroundColor3 = i%2==0 and __TIMKA_MAIN_S.cyan or __TIMKA_MAIN_S.violet,
            BackgroundTransparency = 0.91,
            BorderSizePixel = 0, ZIndex = 40
        })
    end
    local popupHead = __TIMKA_MAIN_F.new("Frame", clickMenu, {
        Name = "PopupCrownHeader", Size = UDim2.new(1, -6, 0, 47),
        Position = UDim2.fromOffset(3, 3),
        BackgroundColor3 = Color3.fromRGB(5, 9, 38),
        BorderSizePixel = 0, ZIndex = 41
    })
    __TIMKA_MAIN_F.corner(popupHead, 17)
    __TIMKA_MAIN_F.gradient(popupHead, Color3.fromRGB(4, 14, 47),
        Color3.fromRGB(34, 4, 58), 6)
    local popupBar = __TIMKA_MAIN_F.new("Frame", popupHead, {
        Position = UDim2.new(0, 7, 1, -2),
        Size = UDim2.new(1, -14, 0, 2),
        BackgroundColor3 = __TIMKA_MAIN_S.cyan, BorderSizePixel = 0, ZIndex = 42
    })
    __TIMKA_MAIN_F.gradient(popupBar, __TIMKA_MAIN_S.cyan, Color3.fromRGB(251, 43, 255), 0)
    local popupScale = __TIMKA_MAIN_F.new("UIScale", clickMenu, {Scale = 0.88})
    local popupCrown = __TIMKA_MAIN_F.new("TextLabel", popupHead, {
        Position = UDim2.fromOffset(8, 0),
        Size = UDim2.fromOffset(37, 44), BackgroundTransparency = 1,
        Text = "♙", Font = Enum.Font.GothamBold,
        TextColor3 = __TIMKA_MAIN_S.cyan, TextSize = 31,
        TextStrokeColor3 = __TIMKA_MAIN_S.violet, TextStrokeTransparency = .12, ZIndex = 43
    })
    local popupTitle = __TIMKA_MAIN_F.new("TextLabel", popupHead, {
        Position = UDim2.fromOffset(47, 0),
        Size = UDim2.new(1, -100, 1, -1),
        BackgroundTransparency = 1, Text = "ИГРОК",
        TextColor3 = __TIMKA_MAIN_S.C.white, TextSize = 17,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 43
    })
    local popupClose = __TIMKA_MAIN_F.new("TextButton", popupHead, {
        Size = UDim2.fromOffset(34, 34),
        Position = UDim2.new(1, -41, 0, 6),
        BackgroundColor3 = Color3.fromRGB(49, 6, 81),
        Text = "×", TextColor3 = __TIMKA_MAIN_S.C.white,
        TextSize = 25, Font = Enum.Font.GothamBold, ZIndex = 44
    })
    __TIMKA_MAIN_F.corner(popupClose, 10)
    __TIMKA_MAIN_F.stroke(popupClose, Color3.fromRGB(243, 55, 255), 0.02, 2)
    local avatar = __TIMKA_MAIN_F.new("ImageLabel", clickMenu, {
        Name = "SelectedAvatar", Position = UDim2.fromOffset(15, 60),
        Size = UDim2.fromOffset(62, 62), BackgroundColor3 = __TIMKA_MAIN_S.C.panel,
        BackgroundTransparency = 0, Image = "", ZIndex = 43
    })
    __TIMKA_MAIN_F.corner(avatar, 10)
    __TIMKA_MAIN_F.stroke(avatar, __TIMKA_MAIN_S.cyan, 0.01, 2.1)
    local popupSub = __TIMKA_MAIN_F.new("TextLabel", clickMenu, {
        Position = UDim2.fromOffset(90, 63),
        Size = UDim2.new(1, -102, 0, 30),
        BackgroundTransparency = 1, Text = "@username",
        TextColor3 = __TIMKA_MAIN_S.C.white, TextSize = 16,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 43
    })
    local popupDetail = __TIMKA_MAIN_F.new("TextLabel", clickMenu, {
        Position = UDim2.fromOffset(90, 88),
        Size = UDim2.new(1, -102, 0, 18),
        BackgroundTransparency = 1, Text = "ID: —",
        TextColor3 = Color3.fromRGB(198, 202, 220),
        TextSize = 11, Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 43
    })
    local popupOnline = __TIMKA_MAIN_F.new("TextLabel", clickMenu, {
        Position = UDim2.fromOffset(90, 107),
        Size = UDim2.new(1, -102, 0, 18),
        BackgroundTransparency = 1, Text = "● Онлайн",
        TextColor3 = Color3.fromRGB(52, 255, 128),
        TextSize = 11, Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 43
    })
    __TIMKA_MAIN_F.popupButton = function(caption, x, y, outlineColor)
        local object = __TIMKA_MAIN_F.new("TextButton", clickMenu, {
            Position = UDim2.fromOffset(x, y),
            Size = UDim2.fromOffset(146, 62),
            BackgroundColor3 = Color3.fromRGB(7, 15, 48),
            BackgroundTransparency = 0.01,
            Text = caption, TextColor3 = __TIMKA_MAIN_S.C.white,
            TextSize = 14, TextWrapped = true,
            Font = Enum.Font.GothamBold,
            AutoButtonColor = false, ZIndex = 43
        })
        __TIMKA_MAIN_F.corner(object, 11)
        __TIMKA_MAIN_F.stroke(object, outlineColor, 0.015, 2.1)
        local outer = __TIMKA_MAIN_F.new("Frame", object, {
            Name = "ButtonGlow", BackgroundTransparency = 1,
            Size = UDim2.new(1, 4, 1, 4),
            Position = UDim2.fromOffset(-2, -2), ZIndex = 42
        })
        __TIMKA_MAIN_F.corner(outer, 12)
        __TIMKA_MAIN_F.stroke(outer, outlineColor, 0.85, 5)
        return object
    end
    local flingClickBtn = __TIMKA_MAIN_F.popupButton("ϟ  ФЛИНГ", 13, 135,
        Color3.fromRGB(241, 44, 252))
    local spClickBtn = __TIMKA_MAIN_F.popupButton("♛  ПРИОРИТЕТ", 171, 135, __TIMKA_MAIN_S.cyan)
    local whiteClickBtn = __TIMKA_MAIN_F.popupButton("⬡  БЕЛЫЙ СПИСОК", 13, 208, __TIMKA_MAIN_S.cyan)
    local tpClickBtn = __TIMKA_MAIN_F.popupButton("➤  TP", 171, 208,
        Color3.fromRGB(177, 88, 255))
    local colorClickBtn = __TIMKA_MAIN_F.popupButton("◉  ЦВЕТ ESP", 13, 281,
        Color3.fromRGB(242, 59, 255))
    local moreClickBtn = __TIMKA_MAIN_F.popupButton("•••  ЕЩЁ", 171, 281, __TIMKA_MAIN_S.cyan)
    local popupActionStatus = __TIMKA_MAIN_F.new("TextLabel", clickMenu, {
        Position = UDim2.fromOffset(14, 351),
        Size = UDim2.new(1, -28, 0, 18),
        BackgroundTransparency = 1, Text = "Готов к действию",
        TextColor3 = Color3.fromRGB(113, 241, 255),
        Font = Enum.Font.Gotham, TextSize = 11,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 43
    })
    local stopClickBtn = __TIMKA_MAIN_F.new("TextButton", clickMenu, {
        Position = UDim2.fromOffset(13, 377),
        Size = UDim2.new(1, -26, 0, 22),
        BackgroundColor3 = Color3.fromRGB(40, 9, 67),
        Text = "■  Остановить Fling",
        TextColor3 = Color3.fromRGB(238, 221, 255),
        Font = Enum.Font.GothamBold, TextSize = 11,
        BorderSizePixel = 0, AutoButtonColor = false, ZIndex = 43
    })
    __TIMKA_MAIN_F.corner(stopClickBtn, 8)
    __TIMKA_MAIN_F.stroke(stopClickBtn, Color3.fromRGB(240, 69, 255), 0.19, 1.4)

    __TIMKA_MAIN_F.closePlayerPopup = function()
        currentClickedPlayer = nil
        popupGeneration = popupGeneration + 1
        local thisGeneration = popupGeneration
        if not clickMenu.Visible then return end
        __TIMKA_MAIN_F.tween(popupScale, 0.22, {Scale = 0.86},
            Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        __TIMKA_MAIN_F.tween(clickMenu, 0.22, {BackgroundTransparency = 0.35},
            Enum.EasingStyle.Sine)
        task.delay(0.24, function()
            if active and popupGeneration == thisGeneration then
                clickMenu.Visible = false
            end
        end)
    end
    __TIMKA_MAIN_F.refreshPopupButtons = function()
        local other = currentClickedPlayer
        if not other then return end
        local id = other.UserId
        local isSuper = __TIMKA_MAIN_S.superPriorityTargets[id] == true
        local isWhite = __TIMKA_MAIN_S.whiteList[id] == true
        spClickBtn.Text = isSuper and "♛  ПРИОРИТЕТ ✓" or "♛  ПРИОРИТЕТ"
        whiteClickBtn.Text = isWhite and "⬡  БЕЛЫЙ СПИСОК ✓"
            or "⬡  БЕЛЫЙ СПИСОК"
        spClickBtn.BackgroundColor3 = isSuper and
            Color3.fromRGB(82, 21, 113) or __TIMKA_MAIN_S.C.panelLight
        whiteClickBtn.BackgroundColor3 = isWhite and
            Color3.fromRGB(15, 81, 78) or __TIMKA_MAIN_S.C.panelLight
    end
    __TIMKA_MAIN_F.openPlayerPopup = function(other)
        if not active or other == player or other.Parent ~= Players then
            return
        end
        currentClickedPlayer = other
        popupSub.Text = "@" .. other.Name
        popupDetail.Text = "ID: " .. tostring(other.UserId)
        popupOnline.Text = "● Онлайн"
        avatar.Image = "rbxthumb://type=AvatarHeadShot&id=" ..
            tostring(other.UserId) .. "&w=150&h=150"
        popupActionStatus.Text = "Выбран игрок: " .. other.Name
        __TIMKA_MAIN_F.refreshPopupButtons()
        popupGeneration = popupGeneration + 1
        if not clickMenu.Visible then
            popupScale.Scale = 0.88
        end
        clickMenu.BackgroundTransparency = 0.02
        clickMenu.Visible = true
        local view = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize
            or Vector2.new(800, 360)
        local panelW, panelH = 330, 410
        local fitScale = math.clamp(math.min((view.X - 20)/panelW,
            (view.Y - 16)/panelH), 0.48, 1)
        local x = view.X - panelW * fitScale - 12
        local y = (view.Y - panelH * fitScale) / 2
        if view.X < panelW * fitScale + 28 then
            x = (view.X - panelW * fitScale) / 2
        end
        clickMenu.Position = UDim2.fromOffset(
            math.clamp(x, 4, math.max(4, view.X - panelW*fitScale - 4)),
            math.clamp(y, 4, math.max(4, view.Y - panelH*fitScale - 4)))
        __TIMKA_MAIN_F.tween(popupScale, 0.37, {Scale = fitScale}, Enum.EasingStyle.Back)
    end
    __TIMKA_MAIN_F.connect(popupClose.Activated, __TIMKA_MAIN_F.closePlayerPopup)
    __TIMKA_MAIN_F.connect(Players.PlayerRemoving, function(other)
        if currentClickedPlayer == other then __TIMKA_MAIN_F.closePlayerPopup() end
    end)

    -- The same menu actions request a server-authorized arena impulse.
    __TIMKA_MAIN_F.stopFling = function()
        arenaRequest.serial += 1
        arenaRequest.finish = nil
        flingActive = false
    end

    __TIMKA_MAIN_F.requestKnockback = function(action, target, onFinished)
        if not active or flingActive then
            if onFinished then onFinished(false) end
            return
        end
        local storage = game:GetService("ReplicatedStorage")
        local remote = storage:FindFirstChild("TimkaArenaKnockback")
        if Workspace:GetAttribute("TimkaArenaKnockbackEnabled") ~= true
            or not remote or not remote:IsA("RemoteEvent") then
            status("Отбрасывание доступно в настроенной арене.")
            if onFinished then onFinished(false) end
            return
        end
        if arenaRequest.remote ~= remote then
            if arenaRequest.connection then arenaRequest.connection:Disconnect() end
            arenaRequest.remote = remote
            arenaRequest.connection = remote.OnClientEvent:Connect(function(serial,count,reason)
                if serial == arenaRequest.serial and arenaRequest.finish then
                    arenaRequest.finish(type(count) == "number" and count > 0,reason)
                end
            end)
        end
        arenaRequest.serial += 1
        local serial = arenaRequest.serial
        flingActive = true
        arenaRequest.finish = function(success,reason)
            arenaRequest.finish = nil
            flingActive = false
            local message = success and "Импульс применён в арене" or
                ({cooldown="Подожди перед следующим импульсом",unavailable="Ты вне разрешённой арены",
                    timeout="Сервер не ответил на запрос"})[reason] or "Нет доступной цели рядом в арене"
            if active then status(message) end
            if onFinished then onFinished(success,message) end
        end
        local excluded
        if action == "area" then
            excluded = {}
            for _, other in ipairs(Players:GetPlayers()) do
                if (settings.flingAllSkipFriends and __TIMKA_MAIN_S.friendCache[other] == true)
                    or (settings.flingAllSkipWhitelist and __TIMKA_MAIN_S.whiteList[other.UserId]) then
                    excluded[#excluded+1] = other.UserId
                end
            end
        end
        remote:FireServer(serial,action,target and target.UserId,excluded)
        task.delay(2.5,function()
            if serial == arenaRequest.serial and arenaRequest.finish then arenaRequest.finish(false,"timeout") end
        end)
    end

    __TIMKA_MAIN_F.doFling = function(other, onFinished)
        if not other or other.Parent ~= Players then
            if onFinished then onFinished(false) end
            return
        end
        __TIMKA_MAIN_F.requestKnockback("single",other,onFinished)
    end

    __TIMKA_MAIN_F.registerCleanup(function()
        __TIMKA_MAIN_F.stopFling()
        if arenaRequest.connection then arenaRequest.connection:Disconnect(); arenaRequest.connection = nil end
    end)
    __TIMKA_MAIN_F.connect(flingClickBtn.Activated, function()
        local other = currentClickedPlayer
        if not other or other.Parent ~= Players then
            popupActionStatus.Text = "⚠ Сначала выбери игрока"
            return
        end
        if flingActive then
            popupActionStatus.Text = "Флинг уже выполняется — нажми Стоп"
            return
        end
        if __TIMKA_MAIN_S.spinEnabled then
            popupActionStatus.Text = "⚠ Выключи Spin перед флингом"
            return
        end
        popupActionStatus.Text = "⚡ Fling: " .. other.Name .. " (запуск...)"
        __TIMKA_MAIN_F.doFling(other,function(success,message)
            if active and clickMenu.Visible and currentClickedPlayer == other then
                popupActionStatus.Text = (success and "✓ " or "⚠ ") .. (message or "Импульс недоступен")
            end
        end)
    end)
    __TIMKA_MAIN_F.connect(stopClickBtn.Activated, function()
        __TIMKA_MAIN_F.stopFling()
        popupActionStatus.Text = "■ Fling остановлен"
    end)
    __TIMKA_MAIN_F.connect(spClickBtn.Activated, function()
        local other = currentClickedPlayer
        if not other or other.Parent ~= Players then return end
        local id = other.UserId
        __TIMKA_MAIN_S.superPriorityTargets[id] = not __TIMKA_MAIN_S.superPriorityTargets[id] or nil
        invalidateTarget()
        __TIMKA_MAIN_F.refreshPopupButtons()
    end)
    __TIMKA_MAIN_F.connect(whiteClickBtn.Activated, function()
        local other = currentClickedPlayer
        if not other or other.Parent ~= Players then return end
        local id = other.UserId
        __TIMKA_MAIN_S.whiteList[id] = not __TIMKA_MAIN_S.whiteList[id] or nil
        invalidateTarget()
        __TIMKA_MAIN_F.refreshPopupButtons()
    end)
    __TIMKA_MAIN_F.connect(colorClickBtn.Activated, function()
        __TIMKA_MAIN_F.closePlayerPopup()
        if extrasAPI.showMenu then extrasAPI.showMenu("esp") end
    end)
    __TIMKA_MAIN_F.connect(moreClickBtn.Activated, function()
        __TIMKA_MAIN_F.closePlayerPopup()
        if extrasAPI.showMenu then extrasAPI.showMenu("playerpopup") end
    end)
    __TIMKA_MAIN_F.connect(tpClickBtn.Activated, function()
        local other = currentClickedPlayer
        __TIMKA_MAIN_F.closePlayerPopup()
        if other then __TIMKA_MAIN_F.teleportToPlayer(other) end
    end)

    -- Мини-меню открываем по короткому тапу, а не по свайпу камеры.
    local tapBegins = {}
    __TIMKA_MAIN_F.getTappedPlayer = function(position)
        if settings.popupEnabled == false then return nil end
        local cam = Workspace.CurrentCamera
        if not cam then return nil end
        local best, bestDistance = nil, math.clamp(tonumber(settings.popupRadius) or clickRadius, 12, 90)
        local rayParams = RaycastParams.new()
        rayParams.FilterType = Enum.RaycastFilterType.Exclude
        rayParams.IgnoreWater = true
        rayParams.FilterDescendantsInstances = player.Character and {player.Character} or {}
        for _, other in ipairs(Players:GetPlayers()) do
            if other ~= player and other.Character then
                for _, partName in ipairs({"Head", "HumanoidRootPart", "UpperTorso", "Torso"}) do
                    local part = other.Character:FindFirstChild(partName)
                    if part and part:IsA("BasePart") then
                        local point, onScreen = cam:WorldToScreenPoint(
                            part.Position)
                        if onScreen then
                            local distance = (
                                Vector2.new(point.X, point.Y)
                                - Vector2.new(position.X, position.Y)
                            ).Magnitude
                            if distance < bestDistance then
                                local visible = true
                                if not settings.popupBehindWalls then
                                    local direction = part.Position - cam.CFrame.Position
                                    local hit = Workspace:Raycast(cam.CFrame.Position, direction, rayParams)
                                    visible = not hit or hit.Instance:IsDescendantOf(other.Character)
                                end
                                if visible then best, bestDistance = other, distance end
                            end
                        end
                    end
                end
            end
        end
        return best
    end
    __TIMKA_MAIN_F.connect(UIS.InputBegan, function(input, processed)
        if not active or __TIMKA_MAIN_S.menu.Visible or clickMenu.Visible or settings.popupEnabled == false then return end
        if processed and UIS:GetFocusedTextBox() then return end
        if input.UserInputType == Enum.UserInputType.Touch
            or input.UserInputType == Enum.UserInputType.MouseButton1 then
            tapBegins[input] = {pos = input.Position, time = os.clock()}
        end
    end)
    __TIMKA_MAIN_F.connect(UIS.InputEnded, function(input)
        local started = tapBegins[input]
        tapBegins[input] = nil
        if not started or not active or __TIMKA_MAIN_S.menu.Visible
            or settings.popupEnabled == false then return end
        if (input.Position - started.pos).Magnitude > 16 then return end
        local held = os.clock() - started.time
        if held < math.clamp(tonumber(settings.popupHold) or 0, 0, 1.5) then return end
        local target = __TIMKA_MAIN_F.getTappedPlayer(input.Position)
        if target then
            if not settings.popupCenter then
                local cam = Workspace.CurrentCamera
                local view = cam and cam.ViewportSize or Vector2.new(800, 360)
                local factor = math.clamp(math.min((view.X - 20)/330,
                    (view.Y - 16)/410), 0.48, 1)
                local x = math.clamp(input.Position.X - 165*factor, 4,
                    math.max(4, view.X - 330*factor - 4))
                local y = math.clamp(input.Position.Y - 205*factor, 4,
                    math.max(4, view.Y - 410*factor - 4))
                clickMenu.Position = UDim2.fromOffset(x, y)
            end
            __TIMKA_MAIN_F.openPlayerPopup(target)
        end
    end)
    __TIMKA_MAIN_F.connect(UIS.WindowFocusReleased, function()
        table.clear(tapBegins)
    end)
    extrasAPI.closePopup = __TIMKA_MAIN_F.closePlayerPopup
    __TIMKA_MAIN_F.registerCleanup(function()
        __TIMKA_MAIN_F.stopFling()
        table.clear(tapBegins)
        popupGeneration = popupGeneration + 1
    end)
    -- Group action targets eligible participants nearby in the same authored arena.
    __TIMKA_MAIN_F.stopFlingAll = function()
        __TIMKA_MAIN_F.stopFling()
    end
    __TIMKA_MAIN_F.startFlingAll = function()
        __TIMKA_MAIN_F.requestKnockback("area")
    end
    -- ===== FLING ВЫБРАННОГО ИГРОКА: ВСТРОЕН В НАШЕ МЕНЮ =====
    do
        local selectedPlayer = nil
        local flingSelectCard, selectInside = __TIMKA_MAIN_F.uiCard(
            "protection", "⚡  АРЕНА / ВЫБОР ИГРОКА", 343)
        local searchBox = __TIMKA_MAIN_F.new("TextBox", selectInside, {
            Name = "TimkaFlingPlayerSearch",
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.new(1, 0, 0, 32),
            BackgroundColor3 = __TIMKA_MAIN_S.C.panelLight,
            BorderSizePixel = 0, Text = "",
            PlaceholderText = "Имя или часть ника игрока...",
            PlaceholderColor3 = __TIMKA_MAIN_S.C.muted,
            ClearTextOnFocus = false,
            TextColor3 = __TIMKA_MAIN_S.C.white, TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
            Font = Enum.Font.Gotham
        })
        __TIMKA_MAIN_F.corner(searchBox, 9)
        __TIMKA_MAIN_F.stroke(searchBox, __TIMKA_MAIN_S.violet, 0.48)
        local selectedStatus = __TIMKA_MAIN_F.uiStatus(
            selectInside, "Выбери игрока из списка ниже", 37)

        local listSurface = __TIMKA_MAIN_F.new("CanvasGroup", selectInside, {
            Name = "TimkaFlingPlayerList",
            Position = UDim2.fromOffset(0, 74),
            Size = UDim2.new(1, 0, 0, 127),
            BackgroundColor3 = __TIMKA_MAIN_S.C.base,
            BackgroundTransparency = 0.48,
            GroupTransparency = 0,
            BorderSizePixel = 0, ClipsDescendants = true
        })
        __TIMKA_MAIN_F.corner(listSurface, 9)
        local results = __TIMKA_MAIN_F.new("ScrollingFrame", listSurface, {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = __TIMKA_MAIN_S.cyan,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.fromOffset(0, 0),
            ScrollingDirection = Enum.ScrollingDirection.Y
        })
        __TIMKA_MAIN_F.new("UIListLayout", results, {
            Padding = UDim.new(0, 4),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
        __TIMKA_MAIN_F.new("UIPadding", results, {
            PaddingTop = UDim.new(0, 5),
            PaddingBottom = UDim.new(0, 5),
            PaddingLeft = UDim.new(0, 5),
            PaddingRight = UDim.new(0, 9)
        })
        local renderedButtons = {}
        local function updateResults()
            if not active then return end
            for _, button in ipairs(renderedButtons) do
                if button.Parent then button:Destroy() end
            end
            table.clear(renderedButtons)
            local needle = string.lower(searchBox.Text)
            local candidates = {}
            for _, other in ipairs(Players:GetPlayers()) do
                if other ~= player and (
                    needle == ""
                    or string.find(string.lower(other.Name), needle, 1, true)
                    or string.find(string.lower(other.DisplayName), needle, 1, true)
                ) then
                    table.insert(candidates, other)
                end
            end
            table.sort(candidates, function(a,b) return a.Name < b.Name end)
            for index, other in ipairs(candidates) do
                local button = __TIMKA_MAIN_F.new("TextButton", results, {
                    Name = "Target_" .. other.UserId,
                    Size = UDim2.new(1, 0, 0, 29),
                    LayoutOrder = index,
                    BackgroundColor3 = selectedPlayer == other
                        and Color3.fromRGB(24, 101, 119) or __TIMKA_MAIN_S.C.panelLight,
                    Text = other.DisplayName .. " (@" .. other.Name .. ")",
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextColor3 = __TIMKA_MAIN_S.C.white,
                    TextSize = 12, Font = Enum.Font.Gotham,
                    BorderSizePixel = 0, AutoButtonColor = false
                })
                __TIMKA_MAIN_F.corner(button, 7)
                -- Destroy() автоматически отключает событие от старой кнопки.
                button.Activated:Connect(function()
                    if not active or other.Parent ~= Players then return end
                    selectedPlayer = other
                    selectedStatus.Text = "Выбран: " .. other.Name
                    for _, listed in ipairs(renderedButtons) do
                        if listed.Parent then
                            __TIMKA_MAIN_F.tween(listed, 0.19, {
                                BackgroundColor3 = listed == button
                                    and Color3.fromRGB(24, 101, 119)
                                    or __TIMKA_MAIN_S.C.panelLight
                            }, Enum.EasingStyle.Sine)
                        end
                    end
                end)
                table.insert(renderedButtons, button)
            end
            -- Переполнение списка не создаёт второго всплывающего окна.
            __TIMKA_MAIN_F.tween(listSurface, 0.19, {GroupTransparency = 0}, Enum.EasingStyle.Sine)
        end
        __TIMKA_MAIN_F.connect(searchBox:GetPropertyChangedSignal("Text"), function()
            if not active then return end
            listSurface.GroupTransparency = 0.17
            updateResults()
        end)
        __TIMKA_MAIN_F.connect(Players.PlayerAdded, updateResults)
        __TIMKA_MAIN_F.connect(Players.PlayerRemoving, function(other)
            if selectedPlayer == other then
                selectedPlayer = nil
                selectedStatus.Text = "Игрок вышел — выбери другого"
            end
            task.defer(updateResults)
        end)
        local selectFlingButton = __TIMKA_MAIN_F.uiButton(
            selectInside, "⚡ Флинг выбранного игрока", 214, function()
                local other = selectedPlayer
                if (not other or other.Parent ~= Players)
                    and searchBox.Text ~= "" then
                    local term = string.lower(searchBox.Text)
                    for _, candidate in ipairs(Players:GetPlayers()) do
                        if candidate ~= player and
                            string.sub(string.lower(candidate.Name), 1, #term) == term then
                            other = candidate
                            break
                        end
                    end
                end
                if not other or other.Parent ~= Players then
                    selectedStatus.Text = "Сначала выбери игрока!"
                    return
                end
                selectedPlayer = other
                selectedStatus.Text = "Цель импульса: " .. other.Name
                __TIMKA_MAIN_F.doFling(other)
            end, __TIMKA_MAIN_S.cyan)
        selectFlingButton.Size = UDim2.new(0.70, -3, 0, 35)
        local selectStopButton = __TIMKA_MAIN_F.uiButton(
            selectInside, "■ СТОП", 214, function()
                __TIMKA_MAIN_F.stopFling()
                selectedStatus.Text = "Fling остановлен"
            end, __TIMKA_MAIN_S.C.red)
        selectStopButton.Position = UDim2.new(0.71, 0, 0, 214)
        selectStopButton.Size = UDim2.new(0.29, 0, 0, 35)
        __TIMKA_MAIN_F.uiLabel(selectInside,
            "Никаких отдельных окон: список и кнопка внутри вкладки «Защита».",
            259, 28)
        updateResults()
    end

    local allCard, allInside = __TIMKA_MAIN_F.uiCard(
        "protection", "⚡  АРЕНА / ИМПУЛЬС ПО ОБЛАСТИ", 215)
    __TIMKA_MAIN_F.uiLabel(allInside,
        "Импульс действует на участников рядом внутри настроенной арены.",
        0, 35)
    __TIMKA_MAIN_F.uiToggle(allInside, "Пропускать друзей", 42,
        settings.flingAllSkipFriends ~= false, function(value)
            settings.flingAllSkipFriends = value
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiToggle(allInside, "Пропускать белый список", 78,
        settings.flingAllSkipWhitelist ~= false, function(value)
            settings.flingAllSkipWhitelist = value
            saveSettings()
        end)
    local flingAllButton = __TIMKA_MAIN_F.uiButton(
        allInside, "⚡ ИМПУЛЬС ПО АРЕНЕ", 118, __TIMKA_MAIN_F.startFlingAll, __TIMKA_MAIN_S.cyan)
    flingAllButton.Size = UDim2.new(0.6, -4, 0, 34)
    local stopAllButton = __TIMKA_MAIN_F.uiButton(
        allInside, "СТОП", 118, __TIMKA_MAIN_F.stopFlingAll, __TIMKA_MAIN_S.C.red)
    stopAllButton.Position = UDim2.new(0.61, 0, 0, 118)
    stopAllButton.Size = UDim2.new(0.39, 0, 0, 34)
    __TIMKA_MAIN_F.registerCleanup(__TIMKA_MAIN_F.stopFlingAll)

    end


    -- ===== ЧАСТЬ 11: ВИЗУАЛЫ+ / ОСВЕЩЕНИЕ =====
    -- Только локальная графика. Не меняем чужие игровые объекты.
    -- Остальные эффекты добавим отдельными частями.

    Bundle.controller({settings=settings,extras=extrasAPI,connect=__TIMKA_MAIN_F.connect,new=__TIMKA_MAIN_F.new,cleanup=__TIMKA_MAIN_F.registerCleanup,
        player=player,playerGui=playerGui,gui=__TIMKA_MAIN_S.gui,schema=shaderSchema,looks=shaderLooks,dynamics=shaderDynamics})
    __TIMKA_MAIN_F.applyVisualLighting = function()
        extrasAPI.graphics.update()
    end
    local lightNames = {default="Графика игры",fullbright="FullBright",warm="Тёплый свет",day="Яркий день",cave="Светлые пещеры"}

    -- ===== КАРТОЧКА 1: ПРЕСЕТЫ ОСВЕЩЕНИЯ =====
    local lightCard, lightInside = __TIMKA_MAIN_F.uiCard(
        "visuals", "☀  ВИЗУАЛЫ+  /  ОСВЕЩЕНИЕ", 300
    )
    local lightStatus = __TIMKA_MAIN_F.uiStatus(lightInside, "Режим: графика игры", 0)
    local lightButtons = {}
    __TIMKA_MAIN_F.updateLightStatus = function()
        lightStatus.Text = "Режим: "
            .. (lightNames[visuals.light] or "Графика игры")
        for mode, button in pairs(lightButtons) do
            button.BackgroundColor3 = extrasAPI.buttonBase[button]()
            button.TextColor3 = visuals.light == mode and __TIMKA_MAIN_S.cyan or __TIMKA_MAIN_S.C.white
        end
    end
    extrasAPI.refreshLightUI=__TIMKA_MAIN_F.updateLightStatus
    __TIMKA_MAIN_F.selectLightMode = function(mode)
        visuals.light = mode
        __TIMKA_MAIN_F.applyVisualLighting()
        __TIMKA_MAIN_F.updateLightStatus()
        saveSettings()
    end
    __TIMKA_MAIN_F.lightChoice = function(labelText, mode, y, right)
        local b = __TIMKA_MAIN_F.uiButton(lightInside, labelText, y,
            function() __TIMKA_MAIN_F.selectLightMode(mode) end,
            mode == "default" and __TIMKA_MAIN_S.violet or __TIMKA_MAIN_S.cyan)
        b.Size = UDim2.new(0.49, 0, 0, 34)
        if right then
            b.Position = UDim2.new(0.51, 0, 0, y)
        end
        lightButtons[mode] = b
        extrasAPI.buttonBase = extrasAPI.buttonBase or setmetatable({}, {__mode="k"})
        extrasAPI.buttonBase[b] = function()
            return visuals.light == mode and Color3.fromRGB(23,105,117) or __TIMKA_MAIN_S.C.panelLight
        end
        return b
    end
    __TIMKA_MAIN_F.lightChoice("Оригинал", "default", 32, false)
    __TIMKA_MAIN_F.lightChoice("FullBright", "fullbright", 32, true)
    __TIMKA_MAIN_F.lightChoice("Тёплый свет", "warm", 74, false)
    __TIMKA_MAIN_F.lightChoice("Яркий день", "day", 74, true)
    __TIMKA_MAIN_F.lightChoice("Светлые пещеры", "cave", 116, false)
    __TIMKA_MAIN_F.uiStepper(lightInside, "Яркость", 164,
        math.clamp(visuals.brightness, 0, 5),
        0, 5, 0.5, 1, function(value)
            visuals.brightness = value
            __TIMKA_MAIN_F.applyVisualLighting()
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiLabel(lightInside,
        "Освещение изменяется только у тебя. Игры могут его сбрасывать.",
        211, 35)

    -- ===== КАРТОЧКА 2: КИНО И НОЧНОЕ ЗРЕНИЕ =====
    local postCard, postInside = __TIMKA_MAIN_F.uiCard(
        "visuals", "✦  ЦВЕТ И ПОСТОБРАБОТКА", 270
    )
    __TIMKA_MAIN_F.uiToggle(postInside, "Кинематографический режим", 0,
        visuals.cinematic, function(value)
            visuals.cinematic = value
            __TIMKA_MAIN_F.applyVisualLighting()
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiToggle(postInside, "Ночное зрение", 38,
        visuals.nightVision, function(value)
            visuals.nightVision = value
            __TIMKA_MAIN_F.applyVisualLighting()
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiStepper(postInside, "Контраст", 79,
        math.clamp(visuals.contrast, -1, 1),
        -1, 1, 0.1, 1, function(value)
            visuals.contrast = value
            __TIMKA_MAIN_F.applyVisualLighting()
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiStepper(postInside, "Насыщенность", 121,
        math.clamp(visuals.saturation, -1, 1),
        -1, 1, 0.1, 1, function(value)
            visuals.saturation = value
            __TIMKA_MAIN_F.applyVisualLighting()
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiButton(postInside, "Повторно применить графику", 167,
        function()
            __TIMKA_MAIN_F.applyVisualLighting()
            status("ВИЗУАЛЫ+: освещение обновлено")
        end, __TIMKA_MAIN_S.cyan)
    __TIMKA_MAIN_F.uiLabel(postInside,
        "Эти эффекты отключаются вместе со скриптом.", 210, 20)

    -- Сохранённые параметры применяем один раз при запуске.
    __TIMKA_MAIN_F.updateLightStatus()
    __TIMKA_MAIN_F.applyVisualLighting()


    -- ===== ЧАСТЬ 12: ВИЗУАЛЫ+ / ПОГОДА =====
    -- Локальные частицы возле камеры, без изменения карты.
    local weatherModes = {
        off = "Выключено", rain = "Дождь", heavy = "Ливень",
        snow = "Снег", storm = "Гроза", fog = "Туман"
    }
    local weatherRandom = Random.new()
    local weatherHost = __TIMKA_MAIN_F.new("Part", Workspace, {
        Name = "TimkaLocalWeather", Size = Vector3.new(44, 1, 44),
        CFrame = CFrame.new(0, -10000, 0),
        Anchored = true, Transparency = 1, CastShadow = false,
        CanCollide = false, CanQuery = false, CanTouch = false
    })
    local weatherEmitter = __TIMKA_MAIN_F.new("ParticleEmitter", weatherHost, {
        Name = "TimkaWeatherParticles", Enabled = false, Rate = 0,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Bottom,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        LockedToPart = false, LightInfluence = 0,
        Speed = NumberRange.new(35, 50),
        Lifetime = NumberRange.new(1.1, 1.7),
        Size = NumberSequence.new(0.15),
        Transparency = NumberSequence.new(0.2)
    })
    local stormTimer = 0
    local stormDelay = weatherRandom:NextNumber(7, 13)
    local flashRemaining = 0

    local sheltered, roofElapsed = true, .3
    local premiumWeatherOwner = "legacy"
    local weatherFollow = function() end
    local weatherEffects = {production=shaderLooks.production, texture=nil, flashAge=0, flashPeak=0, watchers={}}
    __TIMKA_MAIN_F.applyWeather = function()
        if not active then return end
        local mode = visuals.weather
        if not weatherModes[mode] then
            mode = "off"
            visuals.weather = "off"
        end
        local intensity = math.clamp(
            tonumber(visuals.weatherPower) or 0.5, 0.1, 1
        )
        local rgb = visuals.weatherColor
        if type(rgb) ~= "table" then rgb = {180, 220, 255} end
        local color = Color3.fromRGB(
            math.clamp(tonumber(rgb[1]) or 180, 0, 255),
            math.clamp(tonumber(rgb[2]) or 220, 0, 255),
            math.clamp(tonumber(rgb[3]) or 255, 0, 255)
        )
        weatherEmitter.Enabled = false
        weatherEmitter:Clear()
        weatherEffects.flashAge, weatherEffects.flashPeak = 0,0
        extrasAPI.graphics.setFlash(0)
        flashRemaining, stormTimer = 0,0
        stormDelay = weatherRandom:NextNumber(7,15)
        __TIMKA_MAIN_F.applyVisualLighting()
        if not Bundle.premiumWeatherPolicy(premiumWeatherOwner, mode) then
            weatherEffects.texture = nil
            weatherFollow(false)
            if weatherEffects.present then weatherEffects.present() end
            return
        end
        weatherFollow(true)

        local snow = mode == "snow"
        local texture = weatherEffects.resources.ready(snow and "TimkaSnowTexture" or "TimkaRainTexture")
        local quality = extrasAPI.graphics.quality()
        local rateScale = ({.38,.55,.72,.90,1})[quality]
        local power = weatherEffects.production.rainPower(0,mode,intensity)
        weatherEffects.texture = texture
        weatherEmitter.Texture = texture or "rbxasset://textures/particles/sparkles_main.dds"
        weatherEmitter.Color = ColorSequence.new(snow and Color3.fromRGB(245,250,255) or color)
        weatherEffects.rate = snow and (9+intensity*17) or (32+power*90)
        weatherEffects.quality = quality
        extrasAPI.setParticleRate(weatherEmitter,weatherEffects.rate*rateScale)
        if snow then
            weatherEmitter.Orientation = Enum.ParticleOrientation.FacingCamera
            weatherEmitter.Speed,weatherEmitter.Lifetime = NumberRange.new(1.55,4.0),NumberRange.new(2.65,4.35)
            weatherEmitter.Acceleration = Vector3.new(.42+intensity*1.5,-1.62,.35)
            weatherEmitter.Drag,weatherEmitter.WindAffectsDrag = .26,true
            weatherEmitter.SpreadAngle = Vector2.new(16,21)
            weatherEmitter.Rotation, weatherEmitter.RotSpeed = NumberRange.new(-180,180),NumberRange.new(-51,48)
            weatherEmitter.Size = NumberSequence.new({NumberSequenceKeypoint.new(0,.26,.09),
                NumberSequenceKeypoint.new(.37,.45,.13),NumberSequenceKeypoint.new(1,.32,.08)})
            weatherEmitter.Squash = NumberSequence.new(0)
            weatherEmitter.LightInfluence, weatherEmitter.LightEmission = .57,.025
            weatherEmitter.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.14,.27),
                NumberSequenceKeypoint.new(.68,.34),NumberSequenceKeypoint.new(1,1),
            })
        else
            weatherEffects.production.rainEmitter(weatherEmitter,power,false)
            weatherEmitter.Rotation, weatherEmitter.RotSpeed = NumberRange.new(0),NumberRange.new(0)
            if not texture then
                weatherEmitter.Size, weatherEmitter.Squash = NumberSequence.new(.105),NumberSequence.new(.77)
            end
        end
        weatherEmitter.Enabled = not sheltered and visuals.particleDensity > 0
        if weatherEffects.present then weatherEffects.present() end
    end

    weatherEffects.resources = Bundle.premiumResources({cleanup=__TIMKA_MAIN_F.registerCleanup,changed=function()
        local mode = visuals.weather
        if active and Bundle.premiumWeatherPolicy(premiumWeatherOwner,mode)
            and weatherEffects.texture ~= weatherEffects.resources.ready(mode == "snow" and "TimkaSnowTexture" or "TimkaRainTexture") then
            __TIMKA_MAIN_F.applyWeather()
        end
    end})
    do
        local storage = game:GetService("ReplicatedStorage")
        local function refreshResources()
            for _, watcher in ipairs(weatherEffects.watchers) do watcher:Disconnect() end
            table.clear(weatherEffects.watchers)
            if not active then return end
            local root = weatherEffects.resources.root()
            if root then
                for _, key in ipairs({"TimkaRainTexture","TimkaSnowTexture"}) do
                    table.insert(weatherEffects.watchers,root:GetAttributeChangedSignal(key):Connect(__TIMKA_MAIN_F.applyWeather))
                end
            end
            if Bundle.premiumWeatherPolicy(premiumWeatherOwner,visuals.weather) then __TIMKA_MAIN_F.applyWeather() end
        end
        local function rootChanged(child)
            if child.Name == "TimkaVizualAssets" then task.defer(refreshResources) end
        end
        __TIMKA_MAIN_F.connect(storage.ChildAdded,rootChanged)
        __TIMKA_MAIN_F.connect(storage.ChildRemoved,rootChanged)
        __TIMKA_MAIN_F.registerCleanup(function()
            for _, watcher in ipairs(weatherEffects.watchers) do watcher:Disconnect() end
            table.clear(weatherEffects.watchers)
        end)
        refreshResources()
    end
    extrasAPI.applyWeather=__TIMKA_MAIN_F.applyWeather
    extrasAPI.setPremiumWeatherOwner=function(owner)
        if premiumWeatherOwner == owner then return end
        premiumWeatherOwner = owner
        sheltered, roofElapsed = true, .3
        __TIMKA_MAIN_F.applyWeather()
    end
    local roofParams = RaycastParams.new()
    roofParams.FilterType = Enum.RaycastFilterType.Exclude
    roofParams.IgnoreWater = true
    __TIMKA_MAIN_F.connect(player.CharacterAdded, function(character)
        roofParams.FilterDescendantsInstances = {character}
        sheltered, roofElapsed = true,.3
        weatherEmitter.Enabled = false
        weatherEmitter:Clear()
    end)
    roofParams.FilterDescendantsInstances = player.Character and {player.Character} or {}
    local weatherBinding="TimkaWeather53_"..HttpService:GenerateGUID(false)
    local weatherFollowing=false
    __TIMKA_MAIN_F.followWeather = function()
        if not active or not weatherEmitter.Enabled then return end
        local cam=Workspace.CurrentCamera
        if not cam then return end
        local frame=cam:GetRenderCFrame()
        local look=frame.LookVector
        local horizontal=Vector3.new(look.X,0,look.Z)
        local pos=frame.Position+horizontal*10+Vector3.new(0,visuals.weather=="snow" and 10 or 18,0)
        if weatherHost.Position~=pos then weatherHost.CFrame=CFrame.new(pos) end
    end
    weatherFollow = function(enabled)
        if enabled and not weatherFollowing then
            RunService:BindToRenderStep(weatherBinding,Enum.RenderPriority.Camera.Value+1,__TIMKA_MAIN_F.followWeather)
            weatherFollowing=true
        elseif not enabled and weatherFollowing then
            RunService:UnbindFromRenderStep(weatherBinding)
            weatherFollowing=false
        end
    end
    __TIMKA_MAIN_F.connect(RunService.Heartbeat,function(dt)
        if not active or not weatherFollowing then return end
        roofElapsed+=dt
        if roofElapsed<.3 then return end
        roofElapsed=0
        local quality=extrasAPI.graphics.quality()
        if weatherEffects.quality ~= quality and weatherEffects.rate then
            weatherEffects.quality = quality
            extrasAPI.setParticleRate(weatherEmitter,weatherEffects.rate*({.38,.55,.72,.90,1})[quality])
        end
        local cam=Workspace.CurrentCamera
        if not cam then weatherEmitter.Enabled=false;return end
        local pos=cam:GetRenderCFrame().Position
        local root=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        local probe=root and (root.Position-pos).Magnitude<32 and root.Position or pos
        local up=Vector3.new(0,160,0)
        local covered=Workspace:Raycast(probe,up,roofParams)~=nil
        if not covered and (probe-pos).Magnitude>4 then covered=Workspace:Raycast(pos,up,roofParams)~=nil end
        if covered and not sheltered then weatherEmitter:Clear() end
        sheltered=covered
        weatherEmitter.Enabled=not sheltered and visuals.particleDensity>0
    end)
    __TIMKA_MAIN_F.connect(Workspace:GetPropertyChangedSignal("CurrentCamera"),function()
        roofElapsed=.3
        __TIMKA_MAIN_F.followWeather()
    end)
    __TIMKA_MAIN_F.registerCleanup(function() weatherFollow(false) end)
    __TIMKA_MAIN_F.connect(RunService.Heartbeat, function(dt)
        if not active or extrasAPI.graphics.premiumPaused or premiumWeatherOwner ~= "legacy" then return end
        local graphics = extrasAPI.graphics
        if visuals.weather ~= "storm" or visuals.fps == "max" or sheltered then
            if flashRemaining > 0 or graphics.flash > 0 then
                flashRemaining = 0
                graphics.setFlash(0)
            end
            return
        end
        if flashRemaining > 0 then
            weatherEffects.flashAge += dt
            flashRemaining = math.max(0,.93-weatherEffects.flashAge)
            graphics.setFlash(weatherEffects.flashPeak*weatherEffects.production.lightning(weatherEffects.flashAge))
        end
        stormTimer += dt
        if stormTimer < stormDelay then return end
        stormTimer, stormDelay = 0,weatherRandom:NextNumber(7,15)
        weatherEffects.flashAge,weatherEffects.flashPeak = 0,.42+visuals.weatherPower*.36
        flashRemaining = .93
    end)

    __TIMKA_MAIN_F.registerCleanup(function()
        weatherEmitter.Enabled = false
        weatherEmitter:Clear()
        extrasAPI.graphics.flash = 0
        if weatherHost.Parent then weatherHost:Destroy() end
    end)

    -- ===== МЕНЮ ПОГОДЫ =====
    local weatherCard, weatherInside = __TIMKA_MAIN_F.uiCard(
        "visuals", "☁  ВИЗУАЛЫ+ / ПОГОДА", 329
    )
    local weatherStatus = __TIMKA_MAIN_F.uiStatus(weatherInside, "Погода выключена", 0)
    local weatherButtons = {}
    __TIMKA_MAIN_F.updateWeatherButtons = function()
        local mode = visuals.weather
        local fallback = Bundle.premiumWeatherPolicy(premiumWeatherOwner,mode) and not weatherEffects.texture
        weatherStatus.Text = "Погода: " .. weatherModes[mode] .. (fallback and " · базовые частицы" or "")
        for mode, button in pairs(weatherButtons) do
            button.BackgroundColor3 = extrasAPI.buttonBase[button]()
            button.TextColor3 = visuals.weather == mode and __TIMKA_MAIN_S.cyan or __TIMKA_MAIN_S.C.white
        end
    end
    weatherEffects.present = __TIMKA_MAIN_F.updateWeatherButtons
    __TIMKA_MAIN_F.weatherChoice = function(name, mode, y, right)
        local buttonObject = __TIMKA_MAIN_F.uiButton(weatherInside, name, y,
            function()
                visuals.weather = mode
                __TIMKA_MAIN_F.applyWeather()
                __TIMKA_MAIN_F.updateWeatherButtons()
                saveSettings()
            end, mode == "off" and __TIMKA_MAIN_S.violet or __TIMKA_MAIN_S.cyan)
        buttonObject.Size = UDim2.new(0.49, 0, 0, 34)
        if right then
            buttonObject.Position = UDim2.new(0.51, 0, 0, y)
        end
        weatherButtons[mode] = buttonObject
        extrasAPI.buttonBase = extrasAPI.buttonBase or setmetatable({}, {__mode="k"})
        extrasAPI.buttonBase[buttonObject] = function()
            return visuals.weather == mode and Color3.fromRGB(23,105,117) or __TIMKA_MAIN_S.C.panelLight
        end
    end
    __TIMKA_MAIN_F.weatherChoice("Выключить", "off", 32, false)
    __TIMKA_MAIN_F.weatherChoice("Дождь", "rain", 32, true)
    __TIMKA_MAIN_F.weatherChoice("Ливень", "heavy", 74, false)
    __TIMKA_MAIN_F.weatherChoice("Снег", "snow", 74, true)
    __TIMKA_MAIN_F.weatherChoice("Гроза ⚡", "storm", 116, false)
    __TIMKA_MAIN_F.weatherChoice("Туман", "fog", 116, true)
    __TIMKA_MAIN_F.uiStepper(weatherInside, "Интенсивность", 163,
        math.clamp(tonumber(visuals.weatherPower) or 0.5, 0.1, 1),
        0.1, 1, 0.1, 1, function(value)
            visuals.weatherPower = value
            __TIMKA_MAIN_F.applyWeather()
            saveSettings()
        end)
    __TIMKA_MAIN_F.uiLabel(weatherInside,
        "Локальная погода. Молнии — только вспышки света.", 210, 26)
    __TIMKA_MAIN_F.uiLabel(weatherInside,
        "Цвет осадков настроим в редакторе цветов.", 247, 22)
    extrasAPI.refreshWeatherUI=__TIMKA_MAIN_F.updateWeatherButtons
    __TIMKA_MAIN_F.applyWeather()
    __TIMKA_MAIN_F.updateWeatherButtons()


    local densityCard, densityInside = __TIMKA_MAIN_F.uiCard("visuals", "✧  ПЛОТНОСТЬ СВОИХ ЧАСТИЦ", 118)
    __TIMKA_MAIN_F.uiStepper(densityInside,"Плотность",0,visuals.particleDensity,0,1,0.1,1,function(value)
        visuals.particleDensity = value
        extrasAPI.refreshParticles()
        saveSettings()
    end)
    __TIMKA_MAIN_F.uiLabel(densityInside,"Регулирует осадки, Aura Ball и другие собственные эффекты.",43,35)

    -- ===== ЧАСТЬ 13: ВИЗУАЛЫ+ / НЕБО =====
do
    -- Без неизвестных asset ID: стандартные звёзды и цветокоррекция.
    local skyModes = {
        default = "Небо игры", clear = "Чистое небо",
        sunrise = "Рассвет", sunset = "Закат",
        stars = "Звёздная ночь", space = "Космос",
        anime = "Аниме", aurora = "Северное сияние",
        warmbox = "Тёплый Skybox"
    }
    local skyPresets = {
        warmbox = {
            time = 17.2, stars = 0, sun = 16, moon = 0,
            tint = Color3.fromRGB(255, 228, 199),
            brightness = 0.01, contrast = 0.10, saturation = 0.12
        },
        clear = {
            time = 12.7, stars = 0, sun = 18, moon = 0,
            tint = Color3.fromRGB(205, 230, 255),
            brightness = 0.02, contrast = 0.06, saturation = 0.12
        },
        sunrise = {
            time = 6.4, stars = 0, sun = 22, moon = 0,
            tint = Color3.fromRGB(255, 202, 174),
            brightness = 0.03, contrast = 0.08, saturation = 0.14
        },
        sunset = {
            time = 18.2, stars = 0, sun = 25, moon = 0,
            tint = Color3.fromRGB(255, 175, 150),
            brightness = -0.02, contrast = 0.15, saturation = 0.25
        },
        stars = {
            time = 0, stars = 3000, sun = 0, moon = 14,
            tint = Color3.fromRGB(172, 195, 255),
            brightness = -0.04, contrast = 0.14, saturation = 0.10
        },
        space = {
            time = 0, stars = 3000, sun = 0, moon = 0,
            tint = Color3.fromRGB(181, 151, 255),
            brightness = -0.08, contrast = 0.22, saturation = 0.22
        },
        anime = {
            time = 11.5, stars = 0, sun = 24, moon = 0,
            tint = Color3.fromRGB(255, 214, 248),
            brightness = 0.04, contrast = 0.10, saturation = 0.35
        },
        aurora = {
            time = 1, stars = 2600, sun = 0, moon = 9,
            tint = Color3.fromRGB(153, 255, 214),
            brightness = -0.05, contrast = 0.14, saturation = 0.28
        }
    }

    extrasAPI.skyPresets = skyPresets
    __TIMKA_MAIN_F.applySky = function() __TIMKA_MAIN_F.applyVisualLighting() end

    -- ===== МЕНЮ НЕБА =====
    local skyCard, skyInside = __TIMKA_MAIN_F.uiCard(
        "visuals", "✧  ВИЗУАЛЫ+ / НЕБО", 405
    )
    local skyStatus = __TIMKA_MAIN_F.uiStatus(skyInside, "Небо: игра", 0)
    local skyButtons = {}
    __TIMKA_MAIN_F.updateSkyButtons = function()
        for mode, object in pairs(skyButtons) do
            local chosen = visuals.sky == mode
            object.BackgroundColor3 = chosen
                and Color3.fromRGB(26, 102, 120) or __TIMKA_MAIN_S.C.panelLight
            object.TextColor3 = chosen and __TIMKA_MAIN_S.cyan or __TIMKA_MAIN_S.C.white
        end
        skyStatus.Text = "Небо: "
            .. (skyModes[visuals.sky] or "Небо игры")
    end
    __TIMKA_MAIN_F.setSkyMode = function(mode)
        visuals.sky = mode
        -- Сначала восстанавливаем базовую картинку освещения,
        -- затем поверх неё применяется выбранный пресет неба.
        __TIMKA_MAIN_F.applyVisualLighting()
        __TIMKA_MAIN_F.updateSkyButtons()
        saveSettings()
        status("ВИЗУАЛЫ+: " .. skyModes[mode])
    end
    __TIMKA_MAIN_F.skyChoice = function(caption, mode, y, right)
        local object = __TIMKA_MAIN_F.uiButton(skyInside, caption, y,
            function() __TIMKA_MAIN_F.setSkyMode(mode) end,
            mode == "default" and __TIMKA_MAIN_S.violet or __TIMKA_MAIN_S.cyan)
        object.Size = UDim2.new(0.49, 0, 0, 34)
        if right then
            object.Position = UDim2.new(0.51, 0, 0, y)
        end
        skyButtons[mode] = object
        extrasAPI.buttonBase = extrasAPI.buttonBase or setmetatable({}, {__mode = "k"})
        extrasAPI.buttonBase[object] = function()
            return visuals.sky == mode and Color3.fromRGB(26, 102, 120) or __TIMKA_MAIN_S.C.panelLight
        end
    end
    __TIMKA_MAIN_F.skyChoice("Оригинал", "default", 32, false)
    __TIMKA_MAIN_F.skyChoice("Чистое небо", "clear", 32, true)
    __TIMKA_MAIN_F.skyChoice("Рассвет", "sunrise", 74, false)
    __TIMKA_MAIN_F.skyChoice("Закат", "sunset", 74, true)
    __TIMKA_MAIN_F.skyChoice("Звёздная ночь", "stars", 116, false)
    __TIMKA_MAIN_F.skyChoice("Космос", "space", 116, true)
    __TIMKA_MAIN_F.skyChoice("Аниме", "anime", 158, false)
    __TIMKA_MAIN_F.skyChoice("Северное сияние", "aurora", 158, true)
    __TIMKA_MAIN_F.skyChoice("Тёплый Skybox HD", "warmbox", 200, false)
    __TIMKA_MAIN_F.uiButton(skyInside, "↺  Вернуть небо игры", 246, function()
        __TIMKA_MAIN_F.setSkyMode("default")
    end, __TIMKA_MAIN_S.violet)
    __TIMKA_MAIN_F.uiLabel(skyInside,
        "Тёплый Skybox — настоящий набор из 6 текстур Roblox.",
        293, 29)
    __TIMKA_MAIN_F.uiLabel(skyInside,
        "Остальные пресеты используют свет, время и звёзды.",
        325, 29)
    extrasAPI.refreshSkyUI=__TIMKA_MAIN_F.updateSkyButtons
    __TIMKA_MAIN_F.updateSkyButtons()
    __TIMKA_MAIN_F.applySky()
end

    -- ===== ЧАСТЬ 14: ВИЗУАЛЫ+ / СЛЕДЫ =====
    -- Локальные Trail и ParticleEmitter: без изменения карты.
    do
        local trailModes = {
            off = "Выключено", rainbow = "Радуга", fire = "Огонь",
            electric = "Электричество", neon = "Неон",
            particles = "Искры"
        }
        local trailCharacter, ribbon, sparks = nil, nil, nil
        local trailAttachments = {}
        local trailTimer, trailHue = 0, 0

        local function trailColor()
            local rgb = visuals.trailColor
            if type(rgb) ~= "table" then rgb = {45, 220, 255} end
            local function channel(index, fallback)
                return math.clamp(tonumber(rgb[index]) or fallback, 0, 255)
            end
            return Color3.fromRGB(
                channel(1, 45), channel(2, 220), channel(3, 255)
            )
        end

        local function clearTrail()
            if ribbon then
                ribbon.Enabled = false
                ribbon:Clear()
                ribbon:Destroy()
                ribbon = nil
            end
            if sparks then
                sparks.Enabled = false
                sparks:Clear()
                sparks:Destroy()
                sparks = nil
            end
            for _, attachment in ipairs(trailAttachments) do
                if attachment.Parent then attachment:Destroy() end
            end
            table.clear(trailAttachments)
            trailCharacter = nil
            trailTimer = 0
        end

        local function createTrail(character)
            clearTrail()
            if not active then return end
            local mode = visuals.trail
            if not trailModes[mode] or mode == "off" then return end
            if not character or character ~= player.Character then return end
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            local root = character:FindFirstChild("HumanoidRootPart")
            if not humanoid or humanoid.Health <= 0
                or not root or not root:IsA("BasePart") then return end

            local length = math.clamp(
                tonumber(visuals.trailLength) or 1, 0.2, 3
            )
            local brightness = math.clamp(
                tonumber(visuals.trailBrightness) or 1, 0.5, 4
            )
            local chosenColor = trailColor()
            local left = __TIMKA_MAIN_F.new("Attachment", root, {
                Name = "TimkaTrailLeft",
                Position = Vector3.new(-0.55, -0.4, 0.4)
            })
            local right = __TIMKA_MAIN_F.new("Attachment", root, {
                Name = "TimkaTrailRight",
                Position = Vector3.new(0.55, -0.4, 0.4)
            })
            table.insert(trailAttachments, left)
            table.insert(trailAttachments, right)
            trailCharacter = character

            if mode ~= "particles" then
                local initialColor = chosenColor
                if mode == "fire" then
                    initialColor = Color3.fromRGB(255, 125, 35)
                elseif mode == "electric" then
                    initialColor = Color3.fromRGB(95, 235, 255)
                end
                ribbon = __TIMKA_MAIN_F.new("Trail", root, {
                    Name = "TimkaVisualTrail",
                    Attachment0 = left, Attachment1 = right,
                    Enabled = true, FaceCamera = true,
                    Lifetime = length, MinLength = 0.05,
                    MaxLength = 35, Brightness = brightness,
                    LightEmission = 0.85, LightInfluence = 0,
                    Color = ColorSequence.new(initialColor),
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.12),
                        NumberSequenceKeypoint.new(0.65, 0.35),
                        NumberSequenceKeypoint.new(1, 1)
                    }),
                    WidthScale = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.9),
                        NumberSequenceKeypoint.new(1, 0)
                    })
                })
                if mode == "fire" then
                    ribbon.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 235, 85)),
                        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 90, 20)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(125, 25, 15))
                    })
                end
            end

            if mode == "fire" or mode == "electric"
                or mode == "particles" then
                local color = chosenColor
                if mode == "fire" then
                    color = Color3.fromRGB(255, 135, 40)
                elseif mode == "electric" then
                    color = Color3.fromRGB(90, 230, 255)
                end
                sparks = __TIMKA_MAIN_F.new("ParticleEmitter", left, {
                    Name = "TimkaTrailParticles",
                    Texture = "rbxasset://textures/particles/sparkles_main.dds",
                    Enabled = true,
                    Rate = mode == "particles" and 24 or 12,
                    Lifetime = NumberRange.new(0.3, 0.65),
                    Speed = NumberRange.new(1, 3),
                    SpreadAngle = Vector2.new(80, 80),
                    Color = ColorSequence.new(color),
                    Brightness = brightness,
                    LightEmission = 0.85, LightInfluence = 0,
                    LockedToPart = false,
                    Size = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.32),
                        NumberSequenceKeypoint.new(1, 0)
                    }),
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.12),
                        NumberSequenceKeypoint.new(1, 1)
                    })
                })
                if mode == "fire" then
                    sparks.Acceleration = Vector3.new(0, 8, 0)
                end
            end
        end

        local function refreshTrail()
            createTrail(player.Character)
        end
        __TIMKA_MAIN_F.connect(player.CharacterAdded, function(character)
            task.spawn(function()
                character:WaitForChild("HumanoidRootPart", 10)
                character:WaitForChild("Humanoid", 10)
                if active and character == player.Character then
                    createTrail(character)
                end
            end)
        end)
        __TIMKA_MAIN_F.connect(player.CharacterRemoving, function(character)
            if trailCharacter == character then clearTrail() end
        end)
        __TIMKA_MAIN_F.connect(RunService.Heartbeat, function(dt)
            if not active or not ribbon or not ribbon.Parent then return end
            local mode = visuals.trail
            if mode ~= "rainbow" and mode ~= "electric" then return end
            trailTimer = trailTimer + dt
            if trailTimer < (mode == "rainbow" and 0.04 or 0.12) then return end
            local elapsed = trailTimer
            trailTimer = 0
            if mode == "rainbow" then
                trailHue = (trailHue + elapsed * 0.3) % 1
                ribbon.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromHSV(trailHue, 1, 1)),
                    ColorSequenceKeypoint.new(0.5,
                        Color3.fromHSV((trailHue + 0.33) % 1, 1, 1)),
                    ColorSequenceKeypoint.new(1,
                        Color3.fromHSV((trailHue + 0.66) % 1, 1, 1))
                })
            elseif mode == "electric" then
                local flicker = math.random(65, 100) / 100
                ribbon.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1 - flicker),
                    NumberSequenceKeypoint.new(1, 1)
                })
            end
        end)
        __TIMKA_MAIN_F.registerCleanup(clearTrail)

        extrasAPI.reloadTrail=refreshTrail
        -- ===== КАРТОЧКА СЛЕДОВ =====
        local trailCard, trailInside = __TIMKA_MAIN_F.uiCard(
            "visuals", "🌈  ВИЗУАЛЫ+ / СЛЕДЫ", 327
        )
        local trailStatus = __TIMKA_MAIN_F.uiStatus(trailInside, "Следы выключены", 0)
        local trailButtons = {}
        local function updateTrailMenu()
            trailStatus.Text = "След: "
                .. (trailModes[visuals.trail] or "Выключено")
            for mode, object in pairs(trailButtons) do
                local selected = visuals.trail == mode
                object.BackgroundColor3 = selected
                    and Color3.fromRGB(23, 105, 117) or __TIMKA_MAIN_S.C.panelLight
                object.TextColor3 = selected and __TIMKA_MAIN_S.cyan or __TIMKA_MAIN_S.C.white
            end
        end
        local function trailChoice(caption, mode, y, right)
            local object = __TIMKA_MAIN_F.uiButton(trailInside, caption, y, function()
                visuals.trail = mode
                refreshTrail()
                updateTrailMenu()
                task.delay(0.16, function()
                    if active then updateTrailMenu() end
                end)
                saveSettings()
            end, mode == "off" and __TIMKA_MAIN_S.violet or __TIMKA_MAIN_S.cyan)
            object.Size = UDim2.new(0.49, 0, 0, 34)
            if right then
                object.Position = UDim2.new(0.51, 0, 0, y)
            end
            trailButtons[mode] = object
            extrasAPI.buttonBase = extrasAPI.buttonBase or setmetatable({}, {__mode = "k"})
            extrasAPI.buttonBase[object] = function()
                return visuals.trail == mode and Color3.fromRGB(23, 105, 117) or __TIMKA_MAIN_S.C.panelLight
            end
        end
        trailChoice("Выключить", "off", 32, false)
        trailChoice("🌈 Радуга", "rainbow", 32, true)
        trailChoice("🔥 Огонь", "fire", 74, false)
        trailChoice("⚡ Электро", "electric", 74, true)
        trailChoice("✧ Неон", "neon", 116, false)
        trailChoice("✦ Частицы", "particles", 116, true)
        __TIMKA_MAIN_F.uiStepper(trailInside, "Длина", 162,
            math.clamp(tonumber(visuals.trailLength) or 1, 0.2, 3),
            0.2, 3, 0.2, 1, function(value)
                visuals.trailLength = value
                if ribbon then ribbon.Lifetime = value end
                saveSettings()
            end)
        __TIMKA_MAIN_F.uiStepper(trailInside, "Яркость", 205,
            math.clamp(tonumber(visuals.trailBrightness) or 1, 0.5, 4),
            0.5, 4, 0.5, 1, function(value)
                visuals.trailBrightness = value
                if ribbon then ribbon.Brightness = value end
                if sparks then sparks.Brightness = value end
                saveSettings()
            end)
        __TIMKA_MAIN_F.uiLabel(trailInside,
            "Собственный цвет неона и искр зададим в редакторе цветов.",
            254, 30)
        extrasAPI.refreshTrailUI=updateTrailMenu
        updateTrailMenu()
        task.defer(function()
            if active then refreshTrail() end
        end)
    end


    -- ===== ЧАСТЬ 15: ВИЗУАЛЫ+ / АУРЫ И МАГИЯ =====
    -- Отдельный модуль: не вмешивается в следы из части 14.
    -- Ссылку используем в будущих редакторе цветов и FPS Boost.
    local refreshAuraVisuals
    do
        local auraModes = {
            off = "Выключено", glow = "Неоновая аура",
            sparks = "Искры", fireflies = "Светлячки",
            steps = "Искры при ходьбе", jumps = "Эффект прыжка"
        }
        local auraObjects, auraConnections = {}, {}
        local auraCharacter = nil
        local lastStep = 0

        local function rgbFromSaved(rgb, fallback)
            if type(rgb) ~= "table" then rgb = fallback end
            local r = math.clamp(tonumber(rgb[1]) or fallback[1], 0, 255)
            local g = math.clamp(tonumber(rgb[2]) or fallback[2], 0, 255)
            local b = math.clamp(tonumber(rgb[3]) or fallback[3], 0, 255)
            return Color3.fromRGB(r, g, b)
        end

        local function own(object)
            table.insert(auraObjects, object)
            return object
        end
        local function listen(signal, callback)
            local connection = signal:Connect(callback)
            table.insert(auraConnections, connection)
        end
        local function clearAura()
            for _, connection in ipairs(auraConnections) do
                connection:Disconnect()
            end
            table.clear(auraConnections)
            for _, object in ipairs(auraObjects) do
                if object and object.Parent then object:Destroy() end
            end
            table.clear(auraObjects)
            auraCharacter = nil
            lastStep = 0
        end

        local function makeEmitter(parent, name, color)
            return own(__TIMKA_MAIN_F.new("ParticleEmitter", parent, {
                Name = name,
                Texture = "rbxasset://textures/particles/sparkles_main.dds",
                Enabled = false, Rate = 0,
                Lifetime = NumberRange.new(0.55, 1.2),
                Speed = NumberRange.new(1, 3),
                SpreadAngle = Vector2.new(180, 180),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(-50, 50),
                Color = ColorSequence.new(color),
                LightEmission = 0.85, LightInfluence = 0,
                Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.27),
                    NumberSequenceKeypoint.new(1, 0)
                }),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.12),
                    NumberSequenceKeypoint.new(1, 1)
                })
            }))
        end

        local function buildAura(character)
            clearAura()
            if not active or character ~= player.Character then return end
            if not character then return end
            local root = character:FindFirstChild("HumanoidRootPart")
            local hum = character:FindFirstChildOfClass("Humanoid")
            if not root or not hum or hum.Health <= 0 then return end
            local mode = visuals.aura
            if not auraModes[mode] then
                mode = "off"
                visuals.aura = "off"
            end
            if mode == "off" and not visuals.magic then return end
            auraCharacter = character
            local auraColor = rgbFromSaved(
                visuals.auraColor, {115, 95, 255})
            local magicColor = rgbFromSaved(
                visuals.magicColor, {155, 100, 255})
            local attachment = own(__TIMKA_MAIN_F.new("Attachment", root, {
                Name = "TimkaAuraAttachment",
                Position = Vector3.new(0, -0.6, 0)
            }))
            local reduced = visuals.fps == "max"
            local emitter = nil

            if mode == "glow" then
                own(__TIMKA_MAIN_F.new("Highlight", character, {
                    Name = "TimkaAuraGlow", Adornee = character,
                    FillColor = auraColor, OutlineColor = auraColor,
                    FillTransparency = 0.78,
                    OutlineTransparency = 0.12,
                    DepthMode = Enum.HighlightDepthMode.Occluded
                }))
                own(__TIMKA_MAIN_F.new("PointLight", root, {
                    Name = "TimkaAuraLight", Color = auraColor,
                    Brightness = reduced and 0.5 or 1.2,
                    Range = reduced and 8 or 13,
                    Shadows = false
                }))
            elseif mode ~= "off" then
                emitter = makeEmitter(attachment, "TimkaAuraParticles", auraColor)
                if mode == "sparks" then
                    emitter.Enabled = true
                    extrasAPI.setParticleRate(emitter, 17)
                    emitter.Speed = NumberRange.new(1.5, 4)
                elseif mode == "fireflies" then
                    emitter.Enabled = true
                    extrasAPI.setParticleRate(emitter, 9)
                    emitter.Speed = NumberRange.new(0.2, 1.1)
                    emitter.Lifetime = NumberRange.new(2, 3.2)
                    emitter.Size = NumberSequence.new(0.18)
                    emitter.Acceleration = Vector3.new(0, 0.7, 0)
                elseif mode == "steps" then
                    emitter.Lifetime = NumberRange.new(0.3, 0.65)
                    listen(hum.Running, function(speed)
                        if not active or auraCharacter ~= character then return end
                        if speed < 3 or os.clock() - lastStep < 0.18 then return end
                        lastStep = os.clock()
                        emitter:Emit(math.round(3 * extrasAPI.particleFactor()))
                    end)
                elseif mode == "jumps" then
                    emitter.Lifetime = NumberRange.new(0.5, 1.2)
                    emitter.Speed = NumberRange.new(3, 7)
                    listen(hum.StateChanged, function(_, state)
                        if not active or auraCharacter ~= character then return end
                        if state == Enum.HumanoidStateType.Jumping then
                            emitter:Emit(math.round(18 * extrasAPI.particleFactor()))
                        end
                    end)
                end
            end

            if visuals.magic then
                local magicEmitter = makeEmitter(
                    attachment, "TimkaMagicAtmosphere", magicColor)
                magicEmitter.Enabled = true
                extrasAPI.setParticleRate(magicEmitter, 10)
                magicEmitter.Speed = NumberRange.new(0.35, 1.5)
                magicEmitter.Lifetime = NumberRange.new(1.6, 2.6)
                magicEmitter.Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.1),
                    NumberSequenceKeypoint.new(0.45, 0.4),
                    NumberSequenceKeypoint.new(1, 0)
                })
                magicEmitter.Acceleration = Vector3.new(0, 1.5, 0)
            end
        end

        extrasAPI.refreshAuraQuality=function()
            local tier=extrasAPI.qualityTier()
            for _,object in ipairs(auraObjects) do
                if object.Parent and object:IsA("PointLight") then object.Enabled=tier>1 end
            end
        end
        extrasAPI.tintAura = function(key, color)
            for _, object in ipairs(auraObjects) do
                if object.Parent then
                    if object:IsA("ParticleEmitter") then
                        local magic = object.Name == "TimkaMagicAtmosphere"
                        if magic == (key == "magicColor") then
                            object.Color = ColorSequence.new(color)
                        end
                    elseif key == "auraColor" then
                        if object:IsA("Highlight") then
                            object.FillColor, object.OutlineColor = color, color
                        elseif object:IsA("PointLight") then object.Color = color end
                    end
                end
            end
        end
        refreshAuraVisuals = function()
            if active then buildAura(player.Character);extrasAPI.refreshAuraQuality() end
        end
        extrasAPI.reloadAura=refreshAuraVisuals
        __TIMKA_MAIN_F.connect(player.CharacterAdded, function(character)
            task.spawn(function()
                local root = character:WaitForChild("HumanoidRootPart", 10)
                local hum = character:WaitForChild("Humanoid", 10)
                if active and root and hum
                    and character == player.Character then
                    buildAura(character)
                    extrasAPI.refreshAuraQuality()
                end
            end)
        end)
        __TIMKA_MAIN_F.connect(player.CharacterRemoving, function(character)
            if auraCharacter == character then clearAura() end
        end)
        __TIMKA_MAIN_F.registerCleanup(clearAura)

        -- ===== КАРТОЧКА АУР И МАГИИ =====
        local auraCard, auraInside = __TIMKA_MAIN_F.uiCard(
            "visuals", "✦  ВИЗУАЛЫ+ / АУРЫ И МАГИЯ", 339)
        local auraStatus = __TIMKA_MAIN_F.uiStatus(auraInside, "Аура выключена", 0)
        local auraButtons = {}
        local function refreshAuraButtons()
            auraStatus.Text = "Аура: "
                .. (auraModes[visuals.aura] or "Выключено")
            for mode, object in pairs(auraButtons) do
                local chosen = visuals.aura == mode
                object.BackgroundColor3 = chosen
                    and Color3.fromRGB(23, 105, 117) or __TIMKA_MAIN_S.C.panelLight
                object.TextColor3 = chosen and __TIMKA_MAIN_S.cyan or __TIMKA_MAIN_S.C.white
            end
        end
        local function auraChoice(caption, mode, y, right)
            local object = __TIMKA_MAIN_F.uiButton(auraInside, caption, y, function()
                visuals.aura = mode
                refreshAuraVisuals()
                saveSettings()
                task.delay(0.2, function()
                    if active then refreshAuraButtons() end
                end)
            end, mode == "off" and __TIMKA_MAIN_S.violet or __TIMKA_MAIN_S.cyan)
            object.Size = UDim2.new(0.49, 0, 0, 34)
            if right then
                object.Position = UDim2.new(0.51, 0, 0, y)
            end
            auraButtons[mode] = object
            extrasAPI.buttonBase = extrasAPI.buttonBase or setmetatable({}, {__mode = "k"})
            extrasAPI.buttonBase[object] = function()
                return visuals.aura == mode and Color3.fromRGB(23, 105, 117) or __TIMKA_MAIN_S.C.panelLight
            end
        end
        auraChoice("Выключить", "off", 32, false)
        auraChoice("Неоновая аура", "glow", 32, true)
        auraChoice("Искры", "sparks", 74, false)
        auraChoice("Светлячки", "fireflies", 74, true)
        auraChoice("Искры при ходьбе", "steps", 116, false)
        auraChoice("Эффект прыжка", "jumps", 116, true)
        __TIMKA_MAIN_F.uiToggle(auraInside, "Магическая атмосфера", 169,
            visuals.magic == true, function(value)
                visuals.magic = value
                refreshAuraVisuals()
                saveSettings()
            end)
        __TIMKA_MAIN_F.uiLabel(auraInside,
            "Магические частицы можно включить вместе с любой аурой.",
            217, 33)
        __TIMKA_MAIN_F.uiLabel(auraInside,
            "Цвет ауры и магии выберем в редакторе цветов.",
            255, 28)
        extrasAPI.refreshAuraUI=refreshAuraButtons
        refreshAuraButtons()
        task.defer(function()
            if active then refreshAuraVisuals() end
        end)
    end


    -- ===== ЧАСТЬ 16: FPS BOOST =====
    -- Локальная оптимизация графики.
    -- Все изменённые свойства запоминаются и восстанавливаются.

    Bundle.mapParticles({world=Workspace,owned=extrasAPI.particleRates,extras=extrasAPI,
        mode=function() return visuals.fps end,connect=__TIMKA_MAIN_F.connect,cleanup=__TIMKA_MAIN_F.registerCleanup,heartbeat=RunService.Heartbeat})
    local setFpsVisualMode
    do
        local fpsModes = {
            off = "Выключено",
            beauty = "Красота",
            balance = "Баланс",
            max = "Максимум FPS"
        }
        local fpsButtons = {}
        local fpsStatus, fpsCounterLabel
        local function refreshFpsButtons()
            for mode, buttonObject in pairs(fpsButtons) do
                local selected = visuals.fps == mode
                buttonObject.BackgroundColor3 = selected
                    and Color3.fromRGB(23, 105, 117)
                    or __TIMKA_MAIN_S.C.panelLight
                buttonObject.TextColor3 = selected and __TIMKA_MAIN_S.cyan or __TIMKA_MAIN_S.C.white
            end
            if fpsStatus then
                fpsStatus.Text = "Режим: "
                    .. (fpsModes[visuals.fps] or "Выключено")
            end
        end

        -- Единая точка переключения всех режимов.
        setFpsVisualMode = function(mode, persist)
            if not fpsModes[mode] then mode = "off" end
            visuals.fps = mode

            __TIMKA_MAIN_F.applyVisualLighting()
            __TIMKA_MAIN_F.applyWeather()

            if refreshAuraVisuals then
                refreshAuraVisuals()
            end
            extrasAPI.refreshParticles()
            if extrasAPI.tintOrb then extrasAPI.tintOrb() end
            refreshFpsButtons()
            if extrasAPI.refreshMapParticles then extrasAPI.refreshMapParticles() end
            if extrasAPI.refreshAuraQuality then extrasAPI.refreshAuraQuality() end

            if persist ~= false then
                saveSettings()
                status("FPS Boost: " .. fpsModes[mode])
            end
        end

        -- ===== МЕНЮ FPS BOOST =====
        local fpsCard, fpsInside = __TIMKA_MAIN_F.uiCard(
            "visuals", "🚀  ВИЗУАЛЫ+ / FPS BOOST", 306
        )
        fpsStatus = __TIMKA_MAIN_F.uiStatus(
            fpsInside, "Режим: выключено", 0
        )

        local function fpsChoice(caption, mode, y, right)
            local object = __TIMKA_MAIN_F.uiButton(fpsInside, caption, y,
                function()
                    setFpsVisualMode(mode, true)
                    task.delay(0.16, function()
                        if active then refreshFpsButtons() end
                    end)
                end, mode == "max" and __TIMKA_MAIN_S.violet or __TIMKA_MAIN_S.cyan)

            object.Size = UDim2.new(0.49, 0, 0, 34)
            if right then
                object.Position = UDim2.new(0.51, 0, 0, y)
            end
            fpsButtons[mode] = object
            extrasAPI.buttonBase = extrasAPI.buttonBase or setmetatable({}, {__mode = "k"})
            extrasAPI.buttonBase[object] = function()
                return visuals.fps == mode and Color3.fromRGB(23, 105, 117) or __TIMKA_MAIN_S.C.panelLight
            end
        end

        fpsChoice("Выключено", "off", 34, false)
        fpsChoice("✨ Красота", "beauty", 34, true)
        fpsChoice("⚖ Баланс", "balance", 77, false)
        fpsChoice("🚀 Максимум FPS", "max", 77, true)

        fpsCounterLabel = __TIMKA_MAIN_F.uiStatus(
            fpsInside, "Текущий FPS: измерение...", 125
        )
        __TIMKA_MAIN_F.uiLabel(fpsInside,
            "Баланс уменьшает частицы и тяжёлые эффекты.",
            162, 23
        )
        __TIMKA_MAIN_F.uiLabel(fpsInside,
            "Максимум FPS дополнительно отключает тени.",
            186, 23
        )
        __TIMKA_MAIN_F.uiButton(fpsInside, "↺  Восстановить графику", 218,
            function()
                setFpsVisualMode("off", true)
            end, __TIMKA_MAIN_S.violet
        )

        -- Единственное измерение FPS для интерфейса и адаптации шейдеров.
        local frameCount, frameElapsed = 0, 0
        local subscribers = {}
        extrasAPI.subscribeFPS = function(callback)
            local token = {}
            subscribers[token] = callback
            return function() subscribers[token] = nil end
        end
        local function publish(fps, elapsed)
            for _, callback in pairs(subscribers) do
                local success, message = pcall(callback, fps, elapsed)
                if not success then warn("TIMKA: обработчик FPS • " .. tostring(message)) end
            end
        end
        __TIMKA_MAIN_F.connect(RunService.RenderStepped, function(dt)
            if not active then return end
            if dt > 1 then
                frameCount, frameElapsed = 0, 0
                publish(nil, 0)
                return
            end
            frameCount = frameCount + 1
            frameElapsed = frameElapsed + dt
            if frameElapsed < 1 then return end
            local fps, elapsed = frameCount / frameElapsed, frameElapsed
            frameCount, frameElapsed = 0, 0
            local rounded = math.floor(fps + 0.5)
            if __TIMKA_MAIN_S.menu.Visible and __TIMKA_MAIN_S.pages.visuals.Visible then
                fpsCounterLabel.Text = "Текущий FPS: " .. rounded
            end
            if __TIMKA_MAIN_S.menu.Visible and extrasAPI.fpsLabel and extrasAPI.fpsLabel.Visible then
                extrasAPI.fpsLabel.Text = tostring(rounded) .. " FPS"
            end
            publish(fps, elapsed)
        end)
        __TIMKA_MAIN_F.registerCleanup(function() table.clear(subscribers) end)

        extrasAPI.refreshFpsUI=refreshFpsButtons
        setFpsVisualMode(visuals.fps, false)
    end


    -- ===== ЧАСТЬ 17: ВИЗУАЛЫ+ / РЕДАКТОР ЦВЕТОВ =====
    -- RGB 0-255, палитра, предпросмотр и сохранение.
    -- Не создаём новые эффекты: используем существующие.
    local refreshColorEditor
    do
        local colorDefaults = {
            weatherColor = {180, 220, 255},
            trailColor = {45, 220, 255},
            auraColor = {115, 95, 255},
            magicColor = {155, 100, 255},
            jumpColor = {165, 105, 255},
            auraBallColor = {255, 90, 225},
            skinColor = {165, 105, 255}
        }
        local colorTargets = {
            {"weatherColor", "Дождь"},
            {"trailColor", "Следы"},
            {"auraColor", "Аура"},
            {"magicColor", "Магия"},
            {"jumpColor", "Jump Circle"},
            {"auraBallColor", "Aura Ball"},
            {"skinColor", "Скин"}
        }
        local selectedColorKey = "trailColor"
        local targetButtons = {}
        local rgbLabels = {}

        local function getRGB(key)
            local fallback = colorDefaults[key]
            local rgb = visuals[key]
            if type(rgb) ~= "table" then
                rgb = table.clone(fallback)
                visuals[key] = rgb
            end
            for index = 1, 3 do
                rgb[index] = math.clamp(
                    math.floor((tonumber(rgb[index])
                        or fallback[index]) + 0.5), 0, 255
                )
            end
            return rgb
        end

        local function currentColor()
            local rgb = getRGB(selectedColorKey)
            return Color3.fromRGB(rgb[1], rgb[2], rgb[3])
        end

        -- Применяем новый цвет к уже включённым эффектам.
        local function applyEditedColor()
            local color = currentColor()
            if selectedColorKey == "weatherColor" then
                if visuals.weather ~= "snow" then weatherEmitter.Color = ColorSequence.new(color) end

            elseif selectedColorKey == "trailColor" then
                local character = player.Character
                if character then
                    local trail = character:FindFirstChild(
                        "TimkaVisualTrail", true
                    )
                    -- Радуга и огонь сохраняют свои специальные цвета.
                    if trail and trail:IsA("Trail")
                        and visuals.trail == "neon" then
                        trail.Color = ColorSequence.new(color)
                    end

                    local particles = character:FindFirstChild(
                        "TimkaTrailParticles", true
                    )
                    if particles and particles:IsA("ParticleEmitter")
                        and visuals.trail == "particles" then
                        particles.Color = ColorSequence.new(color)
                    end
                end

            elseif selectedColorKey == "auraColor"
                or selectedColorKey == "magicColor" then
                extrasAPI.tintAura(selectedColorKey, color)
            elseif selectedColorKey == "auraBallColor" then
                if extrasAPI.tintOrb then extrasAPI.tintOrb() end
            elseif selectedColorKey == "skinColor" then
                if extrasAPI.applySkin then extrasAPI.applySkin() end
            elseif selectedColorKey == "jumpColor" then
                -- Jump Circle берёт цвет при следующем прыжке.
            end
        end

        local colorCard, colorInside = __TIMKA_MAIN_F.uiCard(
            "visuals", "🎨  ВИЗУАЛЫ+ / РЕДАКТОР ЦВЕТОВ", 430
        )
        local colorStatus = __TIMKA_MAIN_F.uiStatus(
            colorInside, "Выбери эффект для изменения цвета", 0
        )

        local colorPreview = __TIMKA_MAIN_F.new("Frame", colorInside, {
            Position = UDim2.fromOffset(0, 205),
            Size = UDim2.new(1, 0, 0, 37),
            BackgroundColor3 = __TIMKA_MAIN_S.cyan,
            BorderSizePixel = 0
        })
        __TIMKA_MAIN_F.corner(colorPreview, 9)
        __TIMKA_MAIN_F.stroke(colorPreview, __TIMKA_MAIN_S.C.white, 0.4)

        local hexLabel = __TIMKA_MAIN_F.new("TextBox", colorPreview, {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Text = "#00FFFF", ClearTextOnFocus = false,
            TextColor3 = __TIMKA_MAIN_S.C.white,
            TextStrokeTransparency = 0.35,
            TextSize = 14,
            Font = Enum.Font.GothamBold
        })

        local function renderColorEditor()
            local rgb = getRGB(selectedColorKey)
            colorPreview.BackgroundColor3 = currentColor()
            hexLabel.Text = string.format(
                "#%02X%02X%02X", rgb[1], rgb[2], rgb[3]
            )
            for index, label in ipairs(rgbLabels) do
                local names = {"Красный", "Зелёный", "Синий"}
                label.Text = names[index] .. ": " .. rgb[index]
            end
            for key, object in pairs(targetButtons) do
                local selected = key == selectedColorKey
                object.BackgroundColor3 = selected
                    and Color3.fromRGB(24, 111, 125) or __TIMKA_MAIN_S.C.panelLight
                object.TextColor3 = selected and __TIMKA_MAIN_S.cyan or __TIMKA_MAIN_S.C.white
            end
            for _, target in ipairs(colorTargets) do
                if target[1] == selectedColorKey then
                    colorStatus.Text = "Редактируем: " .. target[2]
                    break
                end
            end
        end
        refreshColorEditor = renderColorEditor
        extrasAPI.colorEditor = renderColorEditor
        __TIMKA_MAIN_F.connect(hexLabel.FocusLost, function()
            local hex = hexLabel.Text:match("^%s*#?(%x%x%x%x%x%x)%s*$")
            if not hex then
                renderColorEditor()
                colorStatus.Text = "Формат цвета: #2DDCFF"
                return
            end
            visuals[selectedColorKey] = {
                tonumber(hex:sub(1,2),16), tonumber(hex:sub(3,4),16), tonumber(hex:sub(5,6),16)
            }
            renderColorEditor()
            applyEditedColor()
            saveSettings()
        end)

        local function changeColorChannel(index, direction)
            local rgb = getRGB(selectedColorKey)
            rgb[index] = math.clamp(
                rgb[index] + direction * 5, 0, 255
            )
            renderColorEditor()
            applyEditedColor()
            saveSettings()
        end

        -- Четыре кнопки выбора редактируемого эффекта.
        for index, target in ipairs(colorTargets) do
            local key, name = target[1], target[2]
            local column = (index - 1) % 2
            local rowIndex = math.floor((index - 1) / 2)
            local y = 28 + rowIndex * 41

            local object = __TIMKA_MAIN_F.uiButton(colorInside, name, y,
                function()
                    selectedColorKey = key
                    renderColorEditor()
                    task.delay(0.16, function()
                        if active then renderColorEditor() end
                    end)
                end, __TIMKA_MAIN_S.cyan)
            object.Size = UDim2.new(0.49, 0, 0, 34)
            object.Position = UDim2.new(
                column == 0 and 0 or 0.51, 0, 0, y
            )
            targetButtons[key] = object
        end

        -- Регуляторы RGB. При смене эффекта значения обновляются.
        local channelNames = {"R", "G", "B"}
        for index = 1, 3 do
            local y = 251 + (index - 1) * 39
            local holder = __TIMKA_MAIN_F.uiRow(colorInside, y, 35)

            local caption = __TIMKA_MAIN_F.new("TextLabel", holder, {
                Size = UDim2.new(1, -125, 1, 0),
                BackgroundTransparency = 1,
                TextColor3 = __TIMKA_MAIN_S.C.white,
                TextSize = 12,
                Font = Enum.Font.GothamBold,
                TextXAlignment = Enum.TextXAlignment.Left
            })
            rgbLabels[index] = caption

            for buttonIndex, direction in ipairs({-1, 1}) do
                local object = __TIMKA_MAIN_F.new("TextButton", holder, {
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(
                        1, -((2 - buttonIndex) * 50), 0.5, 0
                    ),
                    Size = UDim2.fromOffset(42, 29),
                    BackgroundColor3 = __TIMKA_MAIN_S.C.panelLight,
                    Text = direction < 0 and "−" or "+",
                    TextColor3 = __TIMKA_MAIN_S.cyan,
                    TextSize = 19,
                    Font = Enum.Font.GothamBold,
                    AutoButtonColor = false
                })
                __TIMKA_MAIN_F.corner(object, 8)
                __TIMKA_MAIN_F.stroke(object, __TIMKA_MAIN_S.violet, 0.45)

                local channel = index
                local delta = direction
                __TIMKA_MAIN_F.connect(object.Activated, function()
                    changeColorChannel(channel, delta)
                end)
            end
        end

        -- ===== ГОТОВАЯ ЦВЕТОВАЯ ПАЛИТРА =====
        local paletteCard, paletteInside = __TIMKA_MAIN_F.uiCard(
            "visuals", "◈  БЫСТРАЯ ПАЛИТРА", 238
        )
        local colorPresets = {
            {"Циан", {63, 215, 255}},
            {"Фиолет", {149, 104, 255}},
            {"Розовый", {255, 95, 178}},
            {"Красный", {255, 65, 95}},
            {"Зелёный", {60, 245, 120}},
            {"Золотой", {255, 202, 70}}
        }

        for index, preset in ipairs(colorPresets) do
            local name, values = preset[1], preset[2]
            local col = (index - 1) % 2
            local rowIndex = math.floor((index - 1) / 2)
            local y = rowIndex * 40

            local object = __TIMKA_MAIN_F.uiButton(paletteInside, name, y,
                function()
                    visuals[selectedColorKey] = table.clone(values)
                    renderColorEditor()
                    applyEditedColor()
                    saveSettings()
                    status("Цвет изменён: " .. name)
                end, Color3.fromRGB(
                    values[1], values[2], values[3]
                ))
            object.Size = UDim2.new(0.49, 0, 0, 33)
            object.Position = UDim2.new(
                col == 0 and 0 or 0.51, 0, 0, y
            )
        end

        __TIMKA_MAIN_F.uiButton(paletteInside, "↺  Стандартный цвет", 129,
            function()
                visuals[selectedColorKey] = table.clone(
                    colorDefaults[selectedColorKey]
                )
                renderColorEditor()
                applyEditedColor()
                saveSettings()
                status("Стандартный цвет восстановлен")
            end, __TIMKA_MAIN_S.violet)

        __TIMKA_MAIN_F.uiLabel(paletteInside,
            "Изменения сохраняются в JSON автоматически.",
            172, 21)

        -- При загрузке отображаем текущий сохранённый цвет.
        renderColorEditor()
    end


    -- ===== ЧАСТЬ 18: ГОРИЗОНТАЛЬНЫЙ UI / АНИМАЦИИ / ТЕМЫ =====
    -- Не создаём второе меню: используем объекты из части 2.
    do
        local transitionId = 0
        local menuTargetOpen = false
        local dragInput, dragStart, dragOrigin = nil, nil, nil
        local dragMoved = false
        local buttonInput, buttonStart, buttonOrigin = nil, nil, nil
        local buttonMoved = false
        local suppressButtonUntil = 0
        local layoutReady = false
        local profile = extrasAPI.ultraState
        local rememberedOrientation
        local function positionKey(bounds)
            local raw=__TIMKA_MAIN_S.gui.AbsoluteSize
            if raw.X>=100 and raw.Y>=100 then bounds=raw end
            return bounds.X<bounds.Y and "portrait" or "landscape"
        end

        -- ScreenGui может обновить размеры не сразу после запуска.
        local function screenSize()
            local size = __TIMKA_MAIN_S.gui.AbsoluteSize
            if size.X < 100 or size.Y < 100 then
                local cam = Workspace.CurrentCamera
                size = cam and cam.ViewportSize or Vector2.new(800, 360)
            end
            if UIS.OnScreenKeyboardVisible and UIS.OnScreenKeyboardSize.Y>48 then
                local inset=game:GetService("GuiService"):GetGuiInset()
                local top=UIS.OnScreenKeyboardPosition.Y-inset.Y
                if top>80 then size=Vector2.new(size.X,math.min(size.Y,top)) end
            end
            return size
        end

        local function clampWindow()
            local bounds = screenSize()
            local w = __TIMKA_MAIN_S.menu.Size.X.Offset
            local h = __TIMKA_MAIN_S.menu.Size.Y.Offset
            local halfW, halfH = w / 2, h / 2
            local x = __TIMKA_MAIN_S.menu.Position.X.Offset
            local y = __TIMKA_MAIN_S.menu.Position.Y.Offset
            x = math.clamp(x, halfW, math.max(halfW, bounds.X - halfW))
            y = math.clamp(y, halfH, math.max(halfH, bounds.Y - halfH))
            __TIMKA_MAIN_S.menu.Position = UDim2.fromOffset(x, y)
        end

        local function clampLaunchButton()
            local bounds = screenSize()
            local w, h = __TIMKA_MAIN_S.openButton.Size.X.Offset, __TIMKA_MAIN_S.openButton.Size.Y.Offset
            local x = math.clamp(__TIMKA_MAIN_S.openButton.Position.X.Offset,
                0, math.max(0, bounds.X - w))
            local y = math.clamp(__TIMKA_MAIN_S.openButton.Position.Y.Offset,
                0, math.max(0, bounds.Y - h))
            __TIMKA_MAIN_S.openButton.Position = UDim2.fromOffset(x, y)
        end

        local function fitLandscape()
            if not active then return end
            local bounds = screenSize()
            local orientation=positionKey(bounds)
            local desiredWidth=orientation=="portrait" and profile.portraitWidth or profile.width
            local desiredHeight=orientation=="portrait" and profile.portraitHeight or profile.height
            local width,height,compact=extrasAPI.ultraCore.geometry(profile.mode,bounds.X,bounds.Y,desiredWidth,desiredHeight)
            __TIMKA_MAIN_S.menu.Size = UDim2.fromOffset(width,height)
            local isMini=profile.mode=="Mini"
            local isMicro=profile.mode=="Micro"
            __TIMKA_MAIN_S.openButton.Size=UDim2.fromOffset(isMicro and 56 or 130,isMicro and 56 or 39)
            __TIMKA_MAIN_S.openButton.Text=isMicro and "◆" or "♛  TIMKA GOLD"
            local short=height<230
            local bodyTop=(isMini or short) and 64 or 88
            __TIMKA_MAIN_S.body.Position=UDim2.fromOffset(9,bodyTop)
            __TIMKA_MAIN_S.body.Size=UDim2.new(1,-18,1,-bodyTop-8)
            if extrasAPI.ultraMini then extrasAPI.ultraMini.Visible=isMini end
            __TIMKA_MAIN_S.sidebar.Visible,__TIMKA_MAIN_S.content.Visible=not isMini,not isMini
            local navWidth=width<780 and 172 or 235
            local navHeight=short and 41 or 49
            __TIMKA_MAIN_S.sidebar.Size=compact and UDim2.new(1,0,0,navHeight) or UDim2.new(0,navWidth,1,0)
            __TIMKA_MAIN_S.sidebar.ScrollingDirection=compact and Enum.ScrollingDirection.X or Enum.ScrollingDirection.Y
            __TIMKA_MAIN_S.sidebar.AutomaticCanvasSize=compact and Enum.AutomaticSize.X or Enum.AutomaticSize.Y
            local navLayout=__TIMKA_MAIN_S.sidebar:FindFirstChildOfClass("UIListLayout")
            navLayout.FillDirection=compact and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical
            for _,page in pairs(__TIMKA_MAIN_S.pages) do
                local list=page:FindFirstChildOfClass("UIListLayout")
                if list then list.Padding=UDim.new(0,profile.density) end
            end
            for _,button in pairs(__TIMKA_MAIN_S.navButtons) do
                button.Size=compact and UDim2.fromOffset(117,33) or UDim2.new(1,0,0,43)
            end
            __TIMKA_MAIN_S.content.Position=compact and UDim2.fromOffset(0,navHeight+4) or UDim2.fromOffset(navWidth+12,0)
            __TIMKA_MAIN_S.content.Size=compact and UDim2.new(1,0,1,-navHeight-4) or UDim2.new(1,-navWidth-12,1,0)
            for _,handleName in ipairs({"TimkaResizeGrip","TimkaResizeX","TimkaResizeY"}) do
                local grip=__TIMKA_MAIN_S.menu:FindFirstChild(handleName)
                if grip then grip.Visible=not isMini end
            end
            __TIMKA_MAIN_S.dragArea.TextSize=math.floor((width<580 and 12 or 16)*profile.scale)
            if width<440 then
                __TIMKA_MAIN_S.dragArea.Size=UDim2.new(1,-168,1,0)
                __TIMKA_MAIN_S.dragArea.Text="♛ TIMKA"
            else
                __TIMKA_MAIN_S.dragArea.Size=UDim2.new(1,-274,1,0)
                __TIMKA_MAIN_S.dragArea.Text="♛ TIMKA  |  ULTRA MAX"
            end
            if extrasAPI.fpsLabel then
                extrasAPI.fpsLabel.Visible = settings.fpsOverlay ~= false and width>=440
                extrasAPI.fpsLabel.Size = UDim2.fromOffset(
                    width < 580 and 56 or 94, 31)
                extrasAPI.fpsLabel.Position = UDim2.new(1,
                    width < 580 and -153 or -193, 0, 24)
            end
            if not layoutReady or orientation~=rememberedOrientation or (not dragInput and profile.dock~="off") then
                local x,y=extrasAPI.ultraCore.place(bounds.X,bounds.Y,width,height,profile[orientation.."X"],profile[orientation.."Y"],profile.dock)
                __TIMKA_MAIN_S.menu.Position=UDim2.fromOffset(x,y)
                layoutReady,rememberedOrientation=true,orientation
            end
            clampWindow()
            clampLaunchButton()
        end

        extrasAPI.setWindowSize=function(width,height,fromProfile)
            settings.menuWidth=math.clamp(width,230,1100)
            settings.menuHeight=math.clamp(height,175,950)
            settings.shaders.menuWidth,settings.shaders.menuHeight=settings.menuWidth,settings.menuHeight
            if not fromProfile or not extrasAPI.ultraInitialized then
                local vertical=positionKey(screenSize())=="portrait" and not fromProfile
                profile[vertical and "portraitWidth" or "width"]=math.clamp(width,240,1600)
                profile[vertical and "portraitHeight" or "height"]=math.clamp(height,190,1100)
                if not fromProfile then profile.mode="Custom" end
            end
            fitLandscape()
            if extrasAPI.syncWidth then extrasAPI.syncWidth(settings.menuWidth) end
            if extrasAPI.syncHeight then extrasAPI.syncHeight(settings.menuHeight) end
        end
        -- AnchorPoint = центр: окно не уползает при смене масштаба.
        __TIMKA_MAIN_S.menu.AnchorPoint = Vector2.new(0.5, 0.5)
        __TIMKA_MAIN_S.menu.Position = UDim2.fromOffset(400, 180)
        fitLandscape()
        __TIMKA_MAIN_F.connect(__TIMKA_MAIN_S.gui:GetPropertyChangedSignal("AbsoluteSize"), fitLandscape)
        local function keyboardLayout() layoutReady=false;fitLandscape() end
        __TIMKA_MAIN_F.connect(UIS:GetPropertyChangedSignal("OnScreenKeyboardVisible"),keyboardLayout)
        __TIMKA_MAIN_F.connect(UIS:GetPropertyChangedSignal("OnScreenKeyboardPosition"),keyboardLayout)
        __TIMKA_MAIN_F.connect(Workspace:GetPropertyChangedSignal("CurrentCamera"), function()
            task.defer(fitLandscape)
        end)

        -- Переключение меню отменяет старые анимации, чтобы не было рывка.
        local windowTweens = {}
        local function windowTween(object, time, values, style, direction)
            local animation = __TIMKA_MAIN_F.tween(object,time,values,style,direction)
            table.insert(windowTweens,animation)
            return animation
        end
        __TIMKA_MAIN_F.registerCleanup(function()
            for _, animation in ipairs(windowTweens) do animation:Cancel() end
        end)
        local function setMenuOpen(open)
            if not active or menuTargetOpen == open or extrasAPI.ultraPhotoLock then return end
            if open and profile.mode=="Micro" then profile.mode=extrasAPI.ultraReturnMode or "Normal" end
            menuTargetOpen = open
            for _, animation in ipairs(windowTweens) do animation:Cancel() end
            table.clear(windowTweens)
            transitionId = transitionId + 1
            local id = transitionId
            local baseTransparency = math.clamp(
                tonumber(settings.menuTransparency) or 0, 0, 0.30)
            if open then
                fitLandscape()
                if not __TIMKA_MAIN_S.menu.Visible then
                    __TIMKA_MAIN_S.menuScale.Scale = 0.95
                    __TIMKA_MAIN_S.menu.BackgroundTransparency = math.min(0.30, baseTransparency+0.15)
                    __TIMKA_MAIN_S.pageHost.GroupTransparency = 0.65
                end
                __TIMKA_MAIN_S.menu.Visible = true
                windowTween(__TIMKA_MAIN_S.menuScale, 0.25, {Scale=1}, Enum.EasingStyle.Quint)
                windowTween(__TIMKA_MAIN_S.menu, 0.35, {BackgroundTransparency=baseTransparency},
                    Enum.EasingStyle.Sine)
                windowTween(__TIMKA_MAIN_S.pageHost, 0.24, {GroupTransparency=0},
                    Enum.EasingStyle.Sine)
                windowTween(__TIMKA_MAIN_S.menuStroke, 0.39, {Transparency=0.04}, Enum.EasingStyle.Sine)
                windowTween(__TIMKA_MAIN_S.openButton, 0.2, {BackgroundTransparency=0.12})
            else
                dragInput = nil
                windowTween(__TIMKA_MAIN_S.menuScale, 0.29, {Scale=0.95},
                    Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                windowTween(__TIMKA_MAIN_S.menu, 0.29, {
                    BackgroundTransparency=math.min(0.30,baseTransparency+0.18)
                }, Enum.EasingStyle.Sine)
                windowTween(__TIMKA_MAIN_S.pageHost, 0.22, {GroupTransparency=0.88},
                    Enum.EasingStyle.Sine)
                windowTween(__TIMKA_MAIN_S.menuStroke, 0.29, {Transparency=0.65})
                windowTween(__TIMKA_MAIN_S.openButton, 0.22, {BackgroundTransparency=0})
                local delay=profile.motion=="Instant" and 0 or profile.motion=="Fast" and .22 or profile.motion=="Smooth" and .40 or .31
                task.delay(delay, function()
                    if active and transitionId==id and not menuTargetOpen then
                        __TIMKA_MAIN_S.menu.Visible = false
                    end
                end)
            end
            if extrasAPI.ultraVisibility then extrasAPI.ultraVisibility(open) end
        end

        extrasAPI.ultraWindow=function()
            layoutReady=false
            if profile.mode=="Micro" and menuTargetOpen then setMenuOpen(false) end
            fitLandscape()
        end
        extrasAPI.ultraMode=function(mode)
            if not table.find(extrasAPI.ultraCore.modes,mode) or profile.mode==mode then return end
            if mode=="Micro" then extrasAPI.ultraReturnMode=profile.mode end
            profile.mode=mode
            extrasAPI.ultraWindow()
            if extrasAPI.ultraChanged then extrasAPI.ultraChanged() end
            if extrasAPI.ultraPage then extrasAPI.ultraPage(__TIMKA_MAIN_S.currentPage) end
        end
        extrasAPI.ultraDimensions=function(w,h)
            extrasAPI.setWindowSize(w,h)
            layoutReady=false;fitLandscape()
            if extrasAPI.ultraChanged then extrasAPI.ultraChanged() end
        end
        extrasAPI.ultraResetWindow=function()
            extrasAPI.ultraReturnMode="Normal"
            __TIMKA_MAIN_S.openButton.Position=UDim2.fromOffset(12,12)
            layoutReady=false
        end
        extrasAPI.showMenu = function(pageId)
            if pageId and __TIMKA_MAIN_S.pages[pageId] then __TIMKA_MAIN_F.setPage(pageId) end
            setMenuOpen(true)
        end
        -- Маленькая кнопка двигается и открывает окно только по тапу.
        __TIMKA_MAIN_F.connect(__TIMKA_MAIN_S.openButton.InputBegan, function(input)
            if buttonInput then return end
            if input.UserInputType == Enum.UserInputType.Touch
                or input.UserInputType == Enum.UserInputType.MouseButton1 then
                buttonInput, buttonStart = input, input.Position
                buttonOrigin, buttonMoved = __TIMKA_MAIN_S.openButton.Position, false
            end
        end)
        __TIMKA_MAIN_F.connect(UIS.InputChanged, function(input)
            if not buttonInput then return end
            local touch = buttonInput.UserInputType == Enum.UserInputType.Touch
            if (touch and input ~= buttonInput)
                or (not touch and input.UserInputType
                    ~= Enum.UserInputType.MouseMovement) then return end
            local delta = input.Position - buttonStart
            if delta.Magnitude > 7 then buttonMoved = true end
            if buttonMoved then
                __TIMKA_MAIN_S.openButton.Position = UDim2.fromOffset(
                    buttonOrigin.X.Offset + delta.X,
                    buttonOrigin.Y.Offset + delta.Y)
                clampLaunchButton()
            end
        end)
        __TIMKA_MAIN_F.connect(UIS.InputEnded, function(input)
            if input ~= buttonInput then return end
            if (input.Position - buttonStart).Magnitude > 7 then
                buttonMoved = true
            end
            if buttonMoved then suppressButtonUntil = os.clock() + 0.3 end
            buttonInput, buttonStart, buttonOrigin = nil, nil, nil
            buttonMoved = false
            clampLaunchButton()
        end)
        __TIMKA_MAIN_F.connect(__TIMKA_MAIN_S.openButton.Activated, function()
            if buttonMoved or os.clock() < suppressButtonUntil then return end
            setMenuOpen(not menuTargetOpen)
        end)
        __TIMKA_MAIN_F.connect(__TIMKA_MAIN_S.closeButton.Activated, function() setMenuOpen(false) end)
        __TIMKA_MAIN_F.connect(__TIMKA_MAIN_S.minimizeButton.Activated, function() setMenuOpen(false) end)

        -- Перетаскивание окна только за шапку, чтобы не мешать скроллу.
        __TIMKA_MAIN_F.connect(__TIMKA_MAIN_S.dragArea.InputBegan, function(input)
            if dragInput then return end
            if input.UserInputType == Enum.UserInputType.Touch
                or input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragInput, dragStart = input, input.Position
                dragOrigin = __TIMKA_MAIN_S.menu.Position
                dragMoved = false
            end
        end)
        __TIMKA_MAIN_F.connect(UIS.InputChanged, function(input)
            if not dragInput or not menuTargetOpen then return end
            local touch = dragInput.UserInputType == Enum.UserInputType.Touch
            if (touch and input ~= dragInput)
                or (not touch and input.UserInputType
                    ~= Enum.UserInputType.MouseMovement) then return end
            local delta = input.Position - dragStart
            if delta.Magnitude > 5 then dragMoved = true end
            if dragMoved then
                profile.dock="off"
                __TIMKA_MAIN_S.menu.Position = UDim2.fromOffset(
                    dragOrigin.X.Offset + delta.X,
                    dragOrigin.Y.Offset + delta.Y)
                clampWindow()
            end
        end)
        __TIMKA_MAIN_F.connect(UIS.InputEnded, function(input)
            if input == dragInput then
                if dragMoved then
                    local bounds=screenSize();local face=positionKey(bounds)
                    profile[face.."X"]=math.clamp(__TIMKA_MAIN_S.menu.Position.X.Offset/bounds.X,0,1)
                    profile[face.."Y"]=math.clamp(__TIMKA_MAIN_S.menu.Position.Y.Offset/bounds.Y,0,1)
                    if extrasAPI.ultraChanged then extrasAPI.ultraChanged() end
                end
                dragInput, dragStart, dragOrigin = nil, nil, nil
                dragMoved = false
            end
        end)
        __TIMKA_MAIN_F.connect(UIS.WindowFocusReleased, function()
            dragInput, buttonInput = nil, nil
            dragMoved, buttonMoved = false, false
        end)

        -- Потяни правый нижний угол: размер сохраняется между запусками.
        do
            local grip = __TIMKA_MAIN_F.new("TextButton", __TIMKA_MAIN_S.menu, {
                Name = "TimkaResizeGrip", Size = UDim2.fromOffset(43, 43),
                AnchorPoint = Vector2.new(1, 1),
                Position = UDim2.new(1, 1, 1, 1),
                BackgroundTransparency = 1, Text = "◢",
                TextColor3 = Color3.fromRGB(241, 75, 255),
                TextSize = 31, Font = Enum.Font.GothamBold,
                AutoButtonColor = false, ZIndex = 35
            })
            local movingInput, movingOrigin, movingSize, movingCenter
            local resizeAxis
            local function beginResize(input,axis)
                local typ=input.UserInputType
                if movingInput or (typ~=Enum.UserInputType.Touch and typ~=Enum.UserInputType.MouseButton1) then return end
                movingInput,movingOrigin,movingSize,movingCenter,resizeAxis=input,input.Position,__TIMKA_MAIN_S.menu.AbsoluteSize,__TIMKA_MAIN_S.menu.Position,axis
                profile.dock="off"
            end
            __TIMKA_MAIN_F.connect(grip.InputBegan,function(input)beginResize(input,"both")end)
            local xHandle=__TIMKA_MAIN_F.new("Frame",__TIMKA_MAIN_S.menu,{Name="TimkaResizeX",Active=true,AnchorPoint=Vector2.new(1,.5),
                Position=UDim2.fromScale(1,.5),Size=UDim2.fromOffset(10,58),BackgroundColor3=__TIMKA_MAIN_S.cyan,BackgroundTransparency=.7,BorderSizePixel=0,ZIndex=31})
            local yHandle=__TIMKA_MAIN_F.new("Frame",__TIMKA_MAIN_S.menu,{Name="TimkaResizeY",Active=true,AnchorPoint=Vector2.new(.5,1),
                Position=UDim2.fromScale(.5,1),Size=UDim2.fromOffset(58,10),BackgroundColor3=__TIMKA_MAIN_S.cyan,BackgroundTransparency=.7,BorderSizePixel=0,ZIndex=31})
            __TIMKA_MAIN_F.connect(xHandle.InputBegan,function(input)beginResize(input,"x")end)
            __TIMKA_MAIN_F.connect(yHandle.InputBegan,function(input)beginResize(input,"y")end)
            __TIMKA_MAIN_F.connect(UIS.InputChanged, function(input)
                if not movingInput then return end
                local touch = movingInput.UserInputType == Enum.UserInputType.Touch
                if (touch and input ~= movingInput) or (not touch and
                    input.UserInputType ~= Enum.UserInputType.MouseMovement) then
                    return
                end
                local delta = input.Position - movingOrigin
                local bounds = screenSize()
                local minW = math.min(430, math.max(230, bounds.X-18))
                local minH = math.min(275, math.max(175, bounds.Y-16))
                local w = resizeAxis=="y" and movingSize.X or math.clamp(movingSize.X+delta.X,minW,math.max(minW,bounds.X-18))
                local h = resizeAxis=="x" and movingSize.Y or math.clamp(movingSize.Y+delta.Y,minH,math.max(minH,bounds.Y-16))
                settings.menuWidth, settings.menuHeight = w, h
                __TIMKA_MAIN_S.menu.Position = UDim2.fromOffset(
                    movingCenter.X.Offset + (w-movingSize.X)/2,
                    movingCenter.Y.Offset + (h-movingSize.Y)/2)
                extrasAPI.setWindowSize(w,h)
            end)
            __TIMKA_MAIN_F.connect(UIS.InputEnded, function(input)
                if input ~= movingInput then return end
                movingInput = nil
                local bounds=screenSize();local face=positionKey(bounds)
                profile[face.."X"]=math.clamp(__TIMKA_MAIN_S.menu.Position.X.Offset/bounds.X,0,1)
                profile[face.."Y"]=math.clamp(__TIMKA_MAIN_S.menu.Position.Y.Offset/bounds.Y,0,1)
                if extrasAPI.ultraChanged then extrasAPI.ultraChanged() end
                saveSettings()
            end)
            local themePage = __TIMKA_MAIN_S.pages.themes
            if themePage then
                local card, inner = __TIMKA_MAIN_F.uiCard("themes", "▣  РАЗМЕР ОКНА", 125)
                __TIMKA_MAIN_F.uiLabel(inner, "Потяни ◢ в правом нижнем углу окна", 0, 27)
                __TIMKA_MAIN_F.uiButton(inner, "↺  Стандартный размер", 33, function()
                    extrasAPI.setWindowSize(950,515)
                    saveSettings()
                end, __TIMKA_MAIN_S.cyan)
            end
        end

        -- Переключаем вкладки через плавный fade-out и fade-in.
        local pageScale = __TIMKA_MAIN_F.new("UIScale", __TIMKA_MAIN_S.pageHost, {Scale = 1})
        local oldSetPage = __TIMKA_MAIN_F.setPage
        local pageFade, pageZoom
        __TIMKA_MAIN_F.setPage = function(id)
            if not __TIMKA_MAIN_S.pages[id] then return end
            if pageFade then pageFade:Cancel() end
            if pageZoom then pageZoom:Cancel() end
            local changed = __TIMKA_MAIN_S.currentPage ~= id
            oldSetPage(id)
            if changed and __TIMKA_MAIN_S.menu.Visible then
                __TIMKA_MAIN_S.pageHost.GroupTransparency = __TIMKA_MAIN_S.menu.Visible and 0.2 or 0
                pageScale.Scale = 0.985
                pageFade = __TIMKA_MAIN_F.tween(__TIMKA_MAIN_S.pageHost, 0.22, {GroupTransparency = 0}, Enum.EasingStyle.Sine)
                pageZoom = __TIMKA_MAIN_F.tween(pageScale, 0.22, {Scale = 1}, Enum.EasingStyle.Quint)
            else
                __TIMKA_MAIN_S.pageHost.GroupTransparency = 0
                pageScale.Scale = 1
            end
            if extrasAPI.ultraPage then extrasAPI.ultraPage(id) end
        end

        -- ===== ТЕМЫ ОФОРМЛЕНИЯ =====
        local themePresets = {
            cyan = {"Голубой неон", Color3.fromRGB(63, 215, 255),
                Color3.fromRGB(149, 104, 255)},
            purple = {"Фиолетовый", Color3.fromRGB(195, 130, 255),
                Color3.fromRGB(255, 100, 190)},
            green = {"Изумрудный", Color3.fromRGB(75, 245, 145),
                Color3.fromRGB(36, 190, 200)}
        }
        local themeCard, themeInside = __TIMKA_MAIN_F.uiCard(
            "themes", "◈  ТЕМА МЕНЮ", 304)
        local themeStatus = __TIMKA_MAIN_F.uiStatus(themeInside, "Тема: голубой неон", 0)
        local themeButtons = {}
        local function applyTheme(name)
            local preset = themePresets[name] or themePresets.cyan
            __TIMKA_MAIN_S.cyan, __TIMKA_MAIN_S.violet = preset[2], preset[3]
            extrasAPI.applyThemePalette(__TIMKA_MAIN_S.cyan, __TIMKA_MAIN_S.violet)
            local headerGradient = __TIMKA_MAIN_S.headerLine:FindFirstChildOfClass("UIGradient")
            if headerGradient then
                headerGradient.Color = ColorSequence.new(__TIMKA_MAIN_S.cyan, __TIMKA_MAIN_S.violet)
            end
            themeStatus.Text = "Тема: " .. preset[1]
            settings.theme = name
            for key, object in pairs(themeButtons) do
                object.BackgroundColor3 = key == name
                    and Color3.fromRGB(24, 103, 120) or __TIMKA_MAIN_S.C.panelLight
            end
            __TIMKA_MAIN_F.setPage(__TIMKA_MAIN_S.currentPage)
        end
        for index, item in ipairs({
            {"cyan", "Голубой неон"},
            {"purple", "Фиолетовый"},
            {"green", "Изумрудный"}
        }) do
            local key, caption = item[1], item[2]
            local object = __TIMKA_MAIN_F.uiButton(themeInside, caption,
                33 + (index - 1) * 44, function()
                    if extrasAPI.ultraOldTheme then extrasAPI.ultraOldTheme() end
                    applyTheme(key)
                    saveSettings()
                end, themePresets[key][2])
            themeButtons[key] = object
        end
        __TIMKA_MAIN_F.uiLabel(themeInside,
            "По умолчанию непрозрачное меню с ярким текстом.",
            172, 30)
        __TIMKA_MAIN_F.uiStepper(themeInside, "Прозрачность фона", 209,
            math.clamp(tonumber(settings.menuTransparency) or 0, 0, 0.30),
            0, 0.30, 0.05, 2, function(value)
                settings.menuTransparency = value
                __TIMKA_MAIN_S.menu.BackgroundTransparency = value
                saveSettings()
            end)
        extrasAPI.reloadInterface=function()
            applyTheme(settings.theme)
            __TIMKA_MAIN_S.menu.BackgroundTransparency=math.clamp(settings.menuTransparency,0,.3)
            extrasAPI.setWindowSize(settings.menuWidth,settings.menuHeight,true)
            if extrasAPI.ultraRefreshPalette then extrasAPI.ultraRefreshPalette() end
            if settings.popupEnabled==false and extrasAPI.closePopup then extrasAPI.closePopup() end
        end
        extrasAPI.reloadInterface()
    end


    -- ===== ЧАСТЬ 20: УПРАВЛЕНИЕ МИНИ-МЕНЮ И FPS =====
    do
        local c, inside = __TIMKA_MAIN_F.uiCard("playerpopup", "◎  НАСТРОЙКИ МИНИ-МЕНЮ ИГРОКА", 349)
        __TIMKA_MAIN_F.uiToggle(inside, "Включить мини-меню игрока", 2,
            settings.popupEnabled ~= false, function(value)
                settings.popupEnabled = value
                if not value and extrasAPI.closePopup then extrasAPI.closePopup() end
                saveSettings()
            end)
        __TIMKA_MAIN_F.uiToggle(inside, "Выбор игрока через стены", 41,
            settings.popupBehindWalls == true, function(value)
                settings.popupBehindWalls = value
                saveSettings()
            end)
        __TIMKA_MAIN_F.uiToggle(inside, "Открывать по центру экрана", 80,
            settings.popupCenter == true, function(value)
                settings.popupCenter = value
                saveSettings()
            end)
        __TIMKA_MAIN_F.uiStepper(inside, "Удержание (сек)", 125,
            math.clamp(tonumber(settings.popupHold) or 0, 0, 1.5),
            0, 1.5, 0.1, 1, function(value)
                settings.popupHold = value
                saveSettings()
            end)
        __TIMKA_MAIN_F.uiStepper(inside, "Радиус выбора (px)", 170,
            math.clamp(tonumber(settings.popupRadius) or 35, 12, 90),
            15, 90, 5, 0, function(value)
                settings.popupRadius = value
                saveSettings()
            end)
        __TIMKA_MAIN_F.uiLabel(inside, "0 сек = короткое касание; чем больше радиус, тем легче выбрать цель.", 216, 46)
        __TIMKA_MAIN_F.uiLabel(inside, "Через стены: только персонажи, загруженные твоим клиентом.", 259, 37)

        local fpsC, fpsIn = __TIMKA_MAIN_F.uiCard("home", "◉  СЧЁТЧИК FPS", 115)
        __TIMKA_MAIN_F.uiToggle(fpsIn, "Показывать FPS в шапке меню", 0,
            settings.fpsOverlay ~= false, function(value)
                settings.fpsOverlay = value
                if extrasAPI.fpsLabel then extrasAPI.fpsLabel.Visible = value end
                saveSettings()
            end)
        __TIMKA_MAIN_F.uiLabel(fpsIn, "Показания берутся из существующего счётчика, без лишнего цикла.", 40, 34)
        if extrasAPI.fpsLabel then
            extrasAPI.fpsLabel.Visible = settings.fpsOverlay ~= false
        end
    end

    -- ===== ЧАСТЬ 22: JUMP CIRCLE (НЕОНОВОЕ КОЛЬЦО) =====
    do
        local pool, live = {}, {}
        local poolLimit = 40
        local jumpHumanoidConnection = nil
        local lastJumpCircle = -math.huge
        local function circleColor()
            local t = visuals.jumpColor or {165, 105, 255}
            return Color3.fromRGB(math.clamp(tonumber(t[1]) or 165, 0, 255),
                math.clamp(tonumber(t[2]) or 105, 0, 255),
                math.clamp(tonumber(t[3]) or 255, 0, 255))
        end
        local function clearCircles()
            for part,animation in pairs(live) do
                animation:Cancel()
                animation:Destroy()
                part:Destroy()
            end
            for _,part in ipairs(pool) do part:Destroy() end
            table.clear(live)
            table.clear(pool)
        end
        local function ringPart()
            return table.remove(pool) or __TIMKA_MAIN_F.new("Part", nil, {
                Name = "TimkaJumpCirclePart", Anchored = true,
                CanCollide = false, CanTouch = false, CanQuery = false,
                CastShadow = false, Material = Enum.Material.Neon
            })
        end
        local function spawnCircle(force)
            if not active or (not force and not visuals.jumpCircle)
                or os.clock()-lastJumpCircle < 0.4 then return end
            local char = player.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if not root then return end
            lastJumpCircle = os.clock()
            local r = math.clamp(tonumber(visuals.jumpRadius) or 3, 1.5, 8)
            local life = math.clamp(tonumber(visuals.jumpLife) or 0.65, 0.25, 1.5)
            local origin = root.Position - Vector3.new(0, 2.8, 0)
            local params = RaycastParams.new()
            params.FilterType = Enum.RaycastFilterType.Exclude
            params.FilterDescendantsInstances = {char}
            local hit = Workspace:Raycast(root.Position, Vector3.new(0, -10, 0), params)
            if hit then origin = hit.Position + Vector3.new(0, 0.1, 0) end
            local steps = (visuals.fps == "max" and 10 or 20)
            local color = circleColor()
            local chord = 2 * math.pi * r / steps
            local batch = {}
            for n=1, steps do
                local a = 2*math.pi*n/steps
                local direction = Vector3.new(math.cos(a), 0, math.sin(a))
                local tangent = Vector3.new(-math.sin(a), 0, math.cos(a))
                local p = ringPart()
                p.Color, p.Transparency = color, 0.06
                p.Size = Vector3.new(0.11, 0.07, chord * 0.91)
                p.CFrame = CFrame.lookAt(origin + direction*r, origin + direction*r + tangent)
                p.Parent = Workspace
                batch[n] = p
                local destination = origin + direction*(r*1.30)
                live[p] = __TIMKA_MAIN_F.tween(p, life, {
                    CFrame = CFrame.lookAt(destination,
                        destination + tangent), Transparency = 1,
                    Size = Vector3.new(0.035, 0.035, chord)
                }, Enum.EasingStyle.Sine)
            end
            task.delay(life + 0.05, function()
                if not active then return end
                for _,p in ipairs(batch) do
                    local animation = live[p]
                    if animation then
                        animation:Destroy()
                        live[p] = nil
                        if #pool < poolLimit and p.Parent == Workspace then
                            p.Parent = nil
                            pool[#pool+1] = p
                        else
                            p:Destroy()
                        end
                    end
                end
            end)
        end
        extrasAPI.resetJump = clearCircles
        local function watchJump(char)
            if jumpHumanoidConnection then
                jumpHumanoidConnection:Disconnect()
                jumpHumanoidConnection = nil
            end
            task.spawn(function()
                local hum = char:WaitForChild("Humanoid", 10)
                if not active or not hum or char ~= player.Character then return end
                jumpHumanoidConnection = hum.StateChanged:Connect(function(_, state)
                    if state == Enum.HumanoidStateType.Jumping then
                        spawnCircle()
                    end
                end)
            end)
        end
        __TIMKA_MAIN_F.connect(player.CharacterAdded, watchJump)
        if player.Character then watchJump(player.Character) end
        local jc, ji = __TIMKA_MAIN_F.uiCard("visuals", "◎  JUMP CIRCLE", 241)
        __TIMKA_MAIN_F.uiToggle(ji, "Круг при прыжке", 0, visuals.jumpCircle == true,
            function(v) visuals.jumpCircle = v; saveSettings() end)
        __TIMKA_MAIN_F.uiStepper(ji, "Размер кольца", 41,
            math.clamp(tonumber(visuals.jumpRadius) or 3, 1.5, 8),
            1.5, 8, 0.5, 1, function(v)
                visuals.jumpRadius = v; saveSettings()
            end)
        __TIMKA_MAIN_F.uiStepper(ji, "Время свечения", 84,
            math.clamp(tonumber(visuals.jumpLife) or 0.65, 0.25, 1.5),
            0.25, 1.5, 0.05, 2, function(v)
                visuals.jumpLife = v; saveSettings()
            end)
        __TIMKA_MAIN_F.uiButton(ji, "◎  Проверить кольцо", 128, function() spawnCircle(true) end, __TIMKA_MAIN_S.cyan)
        __TIMKA_MAIN_F.uiLabel(ji, "Цвет Jump Circle доступен в редакторе RGB.", 171, 25)
        __TIMKA_MAIN_F.registerCleanup(function()
            if jumpHumanoidConnection then jumpHumanoidConnection:Disconnect() end
            clearCircles()
        end)
    end
    -- ===== ЧАСТЬ 23: HD / ULTRA HD / АТМОСФЕРА / ВРЕМЯ =====
    do
        local hdNames = {original = "Оригинал", hd = "HD",
            ultra = "Ultra HD", film = "Кино"}
        extrasAPI.hdNames = hdNames
        local function applyHD() __TIMKA_MAIN_F.applyVisualLighting() end
        extrasAPI.refreshHD = applyHD
        extrasAPI.resetHD = function() extrasAPI.graphics.reset() end

        local gCard, gInside = __TIMKA_MAIN_F.uiCard("visuals", "✦  HD И ULTRA HD", 312)
        extrasAPI.hdStatus = __TIMKA_MAIN_F.uiStatus(gInside, "Графика: Оригинал", 0)
        local function graphicsChoice(title, mode, y, right)
            local button = __TIMKA_MAIN_F.uiButton(gInside, title, y, function()
                visuals.hd = mode
                __TIMKA_MAIN_F.applyVisualLighting()
                __TIMKA_MAIN_F.applyWeather()
                saveSettings()
            end, mode == "ultra" and __TIMKA_MAIN_S.violet or __TIMKA_MAIN_S.cyan)
            button.Size = UDim2.new(0.49, 0, 0, 34)
            if right then button.Position = UDim2.new(0.51, 0, 0, y) end
        end
        graphicsChoice("Оригинал", "original", 34, false)
        graphicsChoice("HD", "hd", 34, true)
        graphicsChoice("Ultra HD", "ultra", 76, false)
        graphicsChoice("Кино", "film", 76, true)
        __TIMKA_MAIN_F.uiStepper(gInside, "Сила улучшений", 120,
            math.clamp(tonumber(visuals.hdStrength) or 0.6, 0, 1),
            0, 1, 0.1, 1, function(v)
                visuals.hdStrength = v
                applyHD(); saveSettings()
            end)
        __TIMKA_MAIN_F.uiLabel(gInside, "Это локальная постобработка, не новые HD-текстуры.", 164, 37)
        __TIMKA_MAIN_F.uiLabel(gInside, "При максимальном FPS HD временно подавляется.", 213, 35)

        local aCard, aInside = __TIMKA_MAIN_F.uiCard("visuals", "☀  ЖИВАЯ АТМОСФЕРА", 260)
        __TIMKA_MAIN_F.uiToggle(aInside, "Атмосферная дымка", 0,
            visuals.ambientEnabled == true, function(v)
                visuals.ambientEnabled = v
                __TIMKA_MAIN_F.applyVisualLighting(); __TIMKA_MAIN_F.applyWeather(); saveSettings()
            end)
        __TIMKA_MAIN_F.uiStepper(aInside, "Сила атмосферы", 43,
            math.clamp(tonumber(visuals.ambientStrength) or 0.4,0,1),
            0, 1, 0.1, 1, function(v)
                visuals.ambientStrength = v
                __TIMKA_MAIN_F.applyVisualLighting(); __TIMKA_MAIN_F.applyWeather(); saveSettings()
            end)
        __TIMKA_MAIN_F.uiToggle(aInside, "Плавная смена дня и ночи", 86,
            visuals.skyCycle == true, function(v)
                visuals.skyCycle = v
                __TIMKA_MAIN_F.applyVisualLighting()
                saveSettings()
            end)
        __TIMKA_MAIN_F.uiStepper(aInside, "Цикл (мин)", 129,
            math.clamp(tonumber(visuals.skyCycleMinutes) or 10,2,60),
            2, 60, 2, 0, function(v)
                visuals.skyCycleMinutes = v
                saveSettings()
            end)
        __TIMKA_MAIN_F.uiLabel(aInside, "Время плавно меняется только локально. Игра может его переопределять.", 176, 38)
        applyHD()
    end

    -- ===== ЧАСТЬ 24: ПОЛУПРОЗРАЧНЫЙ ПЕРСОНАЖ =====
    do
        local originalParts = {}
        local removeConnection
        local descConnection = nil
        local function colorFromSettings()
            local rgb = visuals.skinColor or {165,105,255}
            return Color3.fromRGB(math.clamp(tonumber(rgb[1]) or 165,0,255),
                math.clamp(tonumber(rgb[2]) or 105,0,255),
                math.clamp(tonumber(rgb[3]) or 255,0,255))
        end
        local function isTargetPart(part)
            if not part:IsA("BasePart") or part.Name == "HumanoidRootPart" then
                return false
            end
            local char = player.Character
            if not char or not part:IsDescendantOf(char) then return false end
            if part.Parent == char then return true end
            return visuals.skinAll and part.Parent and part.Parent:IsA("Accessory")
        end
        local function restorePart(part,old)
            if part.Color==old.lastColor then part.Color=old.color end
            if part.LocalTransparencyModifier==old.lastOpacity then
                part.LocalTransparencyModifier=old.transparency
            end
            originalParts[part]=nil
        end
        local function resetSkin()
            for part, old in pairs(originalParts) do
                if part and part.Parent then
                    pcall(function()
                        restorePart(part,old)
                    end)
                end
                originalParts[part] = nil
            end
        end
        local function paintPart(part,color,opacity)
            local old=originalParts[part]
            if not old then
                old={color=part.Color, transparency=part.LocalTransparencyModifier}
                originalParts[part]=old
            end
            if old.lastColor and part.Color ~= old.lastColor then old.color = part.Color end
            if old.lastOpacity and part.LocalTransparencyModifier ~= old.lastOpacity then
                old.transparency = part.LocalTransparencyModifier
            end
            if part.Color ~= color then part.Color = color end
            if part.LocalTransparencyModifier ~= opacity then part.LocalTransparencyModifier = opacity end
            old.lastColor,old.lastOpacity=part.Color,part.LocalTransparencyModifier
        end
        local function applySkin()
            local char=player.Character
            if not active or not visuals.skinEnabled or not char then resetSkin(); return end
            for part,old in pairs(originalParts) do
                if not isTargetPart(part) then restorePart(part,old) end
            end
            local color=colorFromSettings()
            for _,part in ipairs(char:GetDescendants()) do
                if isTargetPart(part) then paintPart(part,color,visuals.skinOpacity) end
            end
        end

        extrasAPI.applySkin = applySkin
        extrasAPI.resetSkin = resetSkin
        local function watchSkin(char)
            resetSkin()
            if descConnection then descConnection:Disconnect(); descConnection = nil end
            if removeConnection then removeConnection:Disconnect() end
            removeConnection=char.DescendantRemoving:Connect(function(part)
                local old=originalParts[part]
                if old then restorePart(part,old) end
            end)
            descConnection = char.DescendantAdded:Connect(function(object)
                if active and visuals.skinEnabled and isTargetPart(object) then
                    paintPart(object, colorFromSettings(), visuals.skinOpacity)
                end
            end)
            task.defer(function()
                if active and player.Character == char then applySkin() end
            end)
        end
        __TIMKA_MAIN_F.connect(player.CharacterAdded, watchSkin)
        if player.Character then watchSkin(player.Character) end
        local sCard, sInside = __TIMKA_MAIN_F.uiCard("visuals", "◐  ПРОЗРАЧНЫЙ СКИН", 226)
        local _, _, setSkinToggle = __TIMKA_MAIN_F.uiToggle(sInside, "Полупрозрачный персонаж", 0,
            visuals.skinEnabled == true, function(v)
                visuals.skinEnabled = v
                applySkin(); saveSettings()
            end)
        __TIMKA_MAIN_F.uiToggle(sInside, "Включить аксессуары", 40,
            visuals.skinAll == true, function(v)
                visuals.skinAll = v
                applySkin(); saveSettings()
            end)
        __TIMKA_MAIN_F.uiStepper(sInside, "Прозрачность", 81,
            math.clamp(tonumber(visuals.skinOpacity) or 0.45,0,0.95),
            0,0.95,0.05,2, function(v)
                visuals.skinOpacity = v
                applySkin(); saveSettings()
            end)
        __TIMKA_MAIN_F.uiButton(sInside, "↺ Восстановить скин", 128, function()
            visuals.skinEnabled = false
            resetSkin(); saveSettings()
            setSkinToggle(false, false)
            status("Скин восстановлен.")
        end, __TIMKA_MAIN_S.violet)
        __TIMKA_MAIN_F.uiLabel(sInside, "RGB-цвет кожи/аксессуаров — в редакторе цветов.", 170, 27)
        __TIMKA_MAIN_F.registerCleanup(function()
            if descConnection then descConnection:Disconnect() end
            if removeConnection then removeConnection:Disconnect() end
            resetSkin()
        end)
    end

    -- Aura Ball. Два контура из Beam вращаются вместе с одним якорем.
    -- Положение узлов, цвет и размер изменяются только при смене настроек.
    do
        local orb,light,sparks,motion
        local nodes,beams={},{}
        local owner,root,angle
        local function deleteOrb()
            if motion then motion:Disconnect(); motion=nil end
            if orb then orb:Destroy() end
            orb,light,sparks,owner,root=nil,nil,nil,nil,nil
            table.clear(nodes)
            table.clear(beams)
        end
        local function restyle()
            if not orb then return end
            local qualityTier = extrasAPI.qualityTier()
            local r,g=visuals.auraBallSize,visuals.auraBallGlow
            local color=Color3.fromRGB(unpack(visuals.auraBallColor))
            local seq=ColorSequence.new(color)
            orb.Color,orb.Size,orb.Transparency=color,Vector3.new(r,r,r),0.91-g*0.21
            light.Color,light.Range,light.Brightness=color,r*2,g*1.5
            light.Enabled=qualityTier>1
            if sparks then sparks.Color=seq end
            for _,node in ipairs(nodes) do
                node.att.Position=node.unit*r+node.offset
                node.att.Axis=node.axis
            end
            for _,item in ipairs(beams) do
                local b=item.beam
                b.Color=seq
                b.Width0,b.Width1=0.07+g*0.08,0.07+g*0.08
                b.CurveSize0,b.CurveSize1=item.handle*r,item.handle*r
                b.Segments=({3,5,8})[qualityTier]
            end
        end
        local function contour(tilt,height)
            local basis=CFrame.Angles(tilt,0,0)
            local points={}
            local radius=0.69
            for i=0,3 do
                local a=i*math.pi/2
                local att=__TIMKA_MAIN_F.new("Attachment",orb,{})
                nodes[#nodes+1]={att=att,unit=basis:VectorToWorldSpace(Vector3.new(math.cos(a),0,math.sin(a))*radius),
                    axis=basis:VectorToWorldSpace(Vector3.new(-math.sin(a),0,math.cos(a))),offset=Vector3.new(0,height,0)}
                points[i+1]=att
            end
            for i=1,4 do
                local b=__TIMKA_MAIN_F.new("Beam",orb,{Attachment0=points[i],Attachment1=points[i%4+1],
                    FaceCamera=true,LightEmission=1,LightInfluence=0,Transparency=NumberSequence.new(0.15)})
                beams[#beams+1]={beam=b,handle=radius*4/3*math.tan(math.pi/8)}
            end
        end
        local function refreshOrb()
            deleteOrb()
            if not active or not visuals.auraBallEnabled then return end
            owner=player.Character
            root=owner and owner:FindFirstChild("HumanoidRootPart")
            if not root then return end
            angle=0
            orb=__TIMKA_MAIN_F.new("Part",Workspace,{Name="TimkaAuraSphere",Shape=Enum.PartType.Ball,Material=Enum.Material.ForceField,
                Anchored=true,CanCollide=false,CanTouch=false,CanQuery=false,CastShadow=false,CFrame=CFrame.new(root.Position)})
            light=__TIMKA_MAIN_F.new("PointLight",orb,{Shadows=false})
            if visuals.auraRingEnabled then contour(0,-2.55) end
            if visuals.auraArcsEnabled then contour(math.rad(57),0) end
            if visuals.auraParticlesEnabled then
                local att=__TIMKA_MAIN_F.new("Attachment",orb,{})
                sparks=__TIMKA_MAIN_F.new("ParticleEmitter",att,{Name="TimkaOrbSparkles",Rate=12,LightEmission=1,
                    Texture="rbxasset://textures/particles/sparkles_main.dds",Speed=NumberRange.new(0.5,2),
                    Lifetime=NumberRange.new(0.6,1.5),SpreadAngle=Vector2.new(180,180),
                    Size=NumberSequence.new(0.22,0),Transparency=NumberSequence.new(0.1,1)})
            end
            restyle()
            motion=RunService.RenderStepped:Connect(function(dt)
                if root.Parent~=owner then deleteOrb(); return end
                angle=(angle+dt*visuals.auraSpin)%(2*math.pi)
                orb.CFrame=CFrame.new(root.Position)*CFrame.Angles(0,angle,0)
            end)
        end
        extrasAPI.reloadOrb=refreshOrb
        extrasAPI.tintOrb=restyle
        extrasAPI.resetAuraFX=deleteOrb
        __TIMKA_MAIN_F.connect(player.CharacterRemoving,function(char) if owner==char then deleteOrb() end end)
        local function watch(char)
            task.spawn(function()
                char:WaitForChild("HumanoidRootPart",10)
                if active and player.Character==char then refreshOrb() end
            end)
        end
        __TIMKA_MAIN_F.connect(player.CharacterAdded,watch)
        if player.Character then watch(player.Character) end

        local bc, bi = __TIMKA_MAIN_F.uiCard("visuals", "✦  AURA BALL / МАГИЧЕСКИЕ КОЛЬЦА", 414)
        local _, _, setOrbToggle = __TIMKA_MAIN_F.uiToggle(bi, "Включить Aura Ball", 0,
            visuals.auraBallEnabled == true, function(v)
                visuals.auraBallEnabled = v
                refreshOrb(); saveSettings()
            end)
        __TIMKA_MAIN_F.uiToggle(bi, "Круги под ногами", 39,
            visuals.auraRingEnabled ~= false, function(v)
                visuals.auraRingEnabled = v
                refreshOrb(); saveSettings()
            end)
        __TIMKA_MAIN_F.uiToggle(bi, "Вращающиеся световые ленты", 78,
            visuals.auraArcsEnabled ~= false, function(v)
                visuals.auraArcsEnabled = v
                refreshOrb(); saveSettings()
            end)
        __TIMKA_MAIN_F.uiToggle(bi, "Звёзды и частицы", 117,
            visuals.auraParticlesEnabled ~= false, function(v)
                visuals.auraParticlesEnabled = v
                refreshOrb(); saveSettings()
            end)
        __TIMKA_MAIN_F.uiStepper(bi, "Размер", 156,
            math.clamp(tonumber(visuals.auraBallSize) or 5,2,12),
            2,12,1,0,function(v)
                visuals.auraBallSize = v; restyle(); saveSettings()
            end)
        __TIMKA_MAIN_F.uiStepper(bi, "Свечение", 198,
            math.clamp(tonumber(visuals.auraBallGlow) or 0.75,0,1),
            0,1,0.1,1,function(v)
                visuals.auraBallGlow = v; restyle(); saveSettings()
            end)
        __TIMKA_MAIN_F.uiButton(bi, "✧ Белая энергия", 242, function()
            visuals.auraBallColor = {240,248,255}
            visuals.auraBallEnabled = true
            setOrbToggle(true, false)
            if orb then restyle() else refreshOrb() end
            if extrasAPI.colorEditor then extrasAPI.colorEditor() end
            saveSettings()
        end, __TIMKA_MAIN_S.cyan)
        __TIMKA_MAIN_F.uiButton(bi, "✦ Розовая магия", 281, function()
            visuals.auraBallColor = {255,80,225}
            visuals.auraBallEnabled = true
            setOrbToggle(true, false)
            if orb then restyle() else refreshOrb() end
            if extrasAPI.colorEditor then extrasAPI.colorEditor() end
            saveSettings()
        end, __TIMKA_MAIN_S.violet)
        __TIMKA_MAIN_F.uiStepper(bi,"Вращение",323,visuals.auraSpin,0,5,0.1,1,function(v)
            visuals.auraSpin=v
            saveSettings()
        end)
        __TIMKA_MAIN_F.registerCleanup(deleteOrb)
    end
    -- ===== ЧАСТЬ 26: ЕДИНЫЙ СБРОС НОВЫХ ЭФФЕКТОВ =====
    do
        extrasAPI.resetExtras = function()
            for _, name in ipairs({"resetSkin","resetAuraFX","resetJump","resetHD"}) do
                local callback = extrasAPI[name]
                if callback then
                    local success, message = pcall(callback)
                    if not success then warn("TIMKA: сброс эффекта • " .. name .. " • " .. tostring(message)) end
                end
            end
        end
    end

    ;(function()
        local HOT = Color3.fromRGB(247, 31, 252)
        local ICE = Color3.fromRGB(0, 229, 255)
        local BLUE = Color3.fromRGB(64, 84, 255)
        local WHITE = Color3.fromRGB(252, 249, 255)
        local BACK = Color3.fromRGB(3, 5, 27)
        local TILE = Color3.fromRGB(7, 9, 39)
        local SILVER = Color3.fromRGB(198, 202, 247)
        local renderActive = true
        local function makeLabel(parent, text, position, size, color, font, textSize, z)
            return __TIMKA_MAIN_F.new("TextLabel", parent, {
                Position = position, Size = size, BackgroundTransparency = 1,
                Text = text, TextColor3 = color or WHITE,
                Font = font or Enum.Font.GothamBold, TextSize = textSize or 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                ZIndex = z or 13
            })
        end
        local function edge(object, col, fade, thick)
            return __TIMKA_MAIN_F.stroke(object, col or ICE, fade or 0.06, thick or 1.9)
        end
        local function glass(parent, position, size, col, z)
            local f = __TIMKA_MAIN_F.new("Frame", parent, {
                Position = position, Size = size,
                BackgroundColor3 = col or TILE, BorderSizePixel = 0,
                BackgroundTransparency = 0.02, ZIndex = z or 12,
                ClipsDescendants = false
            })
            __TIMKA_MAIN_F.corner(f, 12)
            edge(f, Color3.fromRGB(99, 90, 255), 0.13, 1.45)
            return f
        end
        local function hotGlow(object, color, radius)
            local haloFrame = __TIMKA_MAIN_F.new("Frame", object, {
                Name = "SketchHalo", Position = UDim2.fromOffset(-2, -2),
                Size = UDim2.new(1, 4, 1, 4),
                BackgroundTransparency = 1, BorderSizePixel = 0,
                ZIndex = math.max(1, (object.ZIndex or 5) - 1)
            })
            __TIMKA_MAIN_F.corner(haloFrame, radius or 12)
            edge(haloFrame, color, 0.86, 6)
            return haloFrame
        end
        -- Заголовок из эскиза: два оттенка, корона, яркое стекло.
        __TIMKA_MAIN_S.header.Size = UDim2.new(1, 0, 0, 80)
        __TIMKA_MAIN_S.header.BackgroundColor3 = BACK
        __TIMKA_MAIN_S.menu.BackgroundColor3 = BACK
        __TIMKA_MAIN_S.menuStroke.Color = ICE
        __TIMKA_MAIN_S.menuStroke.Thickness = 3
        __TIMKA_MAIN_S.neonBackdrop.BackgroundColor3 = BACK
        __TIMKA_MAIN_S.headerEmblem.Text = "♛"
        __TIMKA_MAIN_S.headerEmblem.TextSize = 29
        __TIMKA_MAIN_S.headerEmblem.BackgroundColor3 = Color3.fromRGB(9, 4, 42)
        __TIMKA_MAIN_S.headerEmblem.TextColor3 = ICE
        __TIMKA_MAIN_S.headerEmblem.Position = UDim2.fromOffset(13, 17)
        __TIMKA_MAIN_S.headerEmblem.Size = UDim2.fromOffset(48, 48)
        __TIMKA_MAIN_S.dragArea.Text = "◆  ОТ ТИМКИ  |"
        __TIMKA_MAIN_S.dragArea.TextColor3 = WHITE
        __TIMKA_MAIN_S.dragArea.TextStrokeColor3 = HOT
        __TIMKA_MAIN_S.dragArea.TextStrokeTransparency = 0.56
        __TIMKA_MAIN_S.dragArea.Position = UDim2.fromOffset(72, 0)
        __TIMKA_MAIN_S.dragArea.Size = UDim2.fromOffset(171, 80)
        __TIMKA_MAIN_S.dragArea.TextSize = 20
        hotGlow(__TIMKA_MAIN_S.headerEmblem, ICE, 14)
        local edition = makeLabel(__TIMKA_MAIN_S.header, "NEON EDITION",
            UDim2.fromOffset(243, 20), UDim2.fromOffset(240, 39),
            HOT, Enum.Font.GothamBold, 19, 10)
        edition.Text = "NEON EDITION 6.0.1 ULTRA MAX"
        edition.TextStrokeColor3 = HOT
        edition.TextStrokeTransparency = .58
        local logoLightning = makeLabel(__TIMKA_MAIN_S.header, "◢",
            UDim2.fromOffset(48, 44), UDim2.fromOffset(24, 25),
            ICE, Enum.Font.GothamBold, 20, 11)
        local crown = makeLabel(__TIMKA_MAIN_S.header, "♛",
            UDim2.fromOffset(81, 5), UDim2.fromOffset(41, 26),
            HOT, Enum.Font.GothamBold, 20, 11)
        crown.TextStrokeColor3 = ICE
        crown.TextStrokeTransparency = .54
        local fpsOutline = edge(extrasAPI.fpsLabel, HOT, 0.09, 1.5)
        extrasAPI.fpsLabel.Position = UDim2.new(1, -193, 0, 24)
        extrasAPI.fpsLabel.TextColor3 = ICE
        extrasAPI.fpsLabel.BackgroundColor3 = Color3.fromRGB(8, 6, 38)
        __TIMKA_MAIN_S.minimizeButton.Position = UDim2.new(1, -87, 0, 22)
        __TIMKA_MAIN_S.closeButton.Position = UDim2.new(1, -44, 0, 22)
        __TIMKA_MAIN_S.minimizeButton.BackgroundColor3 = Color3.fromRGB(11, 7, 48)
        __TIMKA_MAIN_S.closeButton.BackgroundColor3 = Color3.fromRGB(30, 5, 54)
        edge(__TIMKA_MAIN_S.minimizeButton, HOT, 0.05, 1.5)
        edge(__TIMKA_MAIN_S.closeButton, HOT, 0.04, 1.6)
        hotGlow(__TIMKA_MAIN_S.closeButton, HOT, 10)

        -- Отдельные слои свечения: только на фоне, чтобы не затемнять текст.
        local topNeon = __TIMKA_MAIN_F.new("Frame", __TIMKA_MAIN_S.menu, {
            Name = "SketchTopNeon", Position = UDim2.fromOffset(7, 0),
            Size = UDim2.new(1, -14, 0, 3), BackgroundColor3 = HOT,
            BorderSizePixel = 0, ZIndex = 4
        })
        __TIMKA_MAIN_F.gradient(topNeon, HOT, ICE, 0)
        local botNeon = __TIMKA_MAIN_F.new("Frame", __TIMKA_MAIN_S.menu, {
            Name = "SketchBottomNeon", Position = UDim2.new(0, 9, 1, -3),
            Size = UDim2.new(1, -18, 0, 2), BackgroundColor3 = ICE,
            BorderSizePixel = 0, ZIndex = 4
        })
        __TIMKA_MAIN_F.gradient(botNeon, ICE, HOT, 0)
        for i = 1, 8 do
            local beam = __TIMKA_MAIN_F.new("Frame", __TIMKA_MAIN_S.neonBackdrop, {
                Name = "SketchEnergyBeam"..i,
                AnchorPoint = Vector2.new(0.5,0.5),
                Position = UDim2.new((i - 1) / 7, 0, .51, 0),
                Size = UDim2.new(0, i%3==0 and 10 or 3, 1.55, 0),
                BackgroundColor3 = i%2 == 0 and HOT or ICE,
                BackgroundTransparency = i%3==0 and .955 or .91,
                Rotation = 39, BorderSizePixel = 0, ZIndex = 1
            })
            __TIMKA_MAIN_F.new("UIGradient", beam, {
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0,1),
                    NumberSequenceKeypoint.new(.35,.45),
                    NumberSequenceKeypoint.new(.63,.15),
                    NumberSequenceKeypoint.new(1,1)
                })
            })
        end
        -- Боковая полоса и карточки: RGB-рамки и чёткий контраст.
        __TIMKA_MAIN_S.sidebar.BackgroundColor3 = Color3.fromRGB(5, 6, 29)
        __TIMKA_MAIN_S.sidebar.ScrollBarImageColor3 = HOT
        local sidebarOutline = __TIMKA_MAIN_S.sidebar:FindFirstChildOfClass("UIStroke")
        if sidebarOutline then sidebarOutline.Color = HOT; sidebarOutline.Transparency = .30 end
        for pageId, nav in pairs(__TIMKA_MAIN_S.navButtons) do
            nav.TextColor3 = WHITE
            nav.Font = Enum.Font.GothamBold
            nav.TextSize = 13
            nav.TextXAlignment = Enum.TextXAlignment.Left
            nav.BackgroundColor3 = Color3.fromRGB(8, 7, 40)
            local outline = nav:FindFirstChildOfClass("UIStroke")
            if outline then
                outline.Color = BLUE
                outline.Thickness = 1.35
                outline.Transparency = 0.20
            end
            local shine = __TIMKA_MAIN_F.new("Frame", nav, {
                Name = "NeonNavShine", Position = UDim2.fromOffset(2, 3),
                Size = UDim2.new(0, 3, 1, -6),
                BackgroundColor3 = pageId=="esp" and HOT or ICE,
                BackgroundTransparency = .34, BorderSizePixel = 0
            })
            __TIMKA_MAIN_F.corner(shine, 2)
        end
        __TIMKA_MAIN_S.contentTitle.Font = Enum.Font.GothamBold
        __TIMKA_MAIN_S.contentTitle.TextColor3 = WHITE
        __TIMKA_MAIN_S.contentTitle.TextSize = 23
        local pageHeaderLine = __TIMKA_MAIN_F.new("Frame", __TIMKA_MAIN_S.content, {
            Name = "SketchSectionUnderline", Position = UDim2.fromOffset(0, 33),
            Size = UDim2.new(1, -5, 0, 2),
            BackgroundColor3 = ICE, BorderSizePixel = 0, ZIndex = 5
        })
        __TIMKA_MAIN_F.gradient(pageHeaderLine, ICE, HOT, 0)
        for _, page in pairs(__TIMKA_MAIN_S.pages) do
            page.ScrollBarImageColor3 = HOT
            for _, card in ipairs(page:GetChildren()) do
                if card:IsA("Frame") and card.Name:match("^Card_") then
                    card.BackgroundColor3 = Color3.fromRGB(5, 8, 36)
                    local outline = card:FindFirstChildOfClass("UIStroke")
                    if outline then
                        outline.Color = Color3.fromRGB(129, 95, 255)
                        outline.Transparency = .21
                        outline.Thickness = 1.5
                    end
                    local accent = card:FindFirstChild("CardNeonAccent")
                    if accent then accent.BackgroundTransparency = .12 end
                    for _, field in ipairs(card:GetDescendants()) do
                        if field:IsA("TextButton") then
                            field.Font = Enum.Font.GothamBold
                            field.TextColor3 = WHITE
                            local s = field:FindFirstChildOfClass("UIStroke")
                            if s and s.Transparency > .35 then
                                s.Transparency = .25
                            end
                        elseif field:IsA("TextBox") then
                            field.TextColor3 = WHITE
                        end
                    end
                end
            end
        end
        -- Resize bar and title respond to the same landscape window.
        local function updateHeadSize()
            if not active then return end
            local width = __TIMKA_MAIN_S.menu.AbsoluteSize.X
            local small = width < 610
            edition.Visible = not small
            crown.Visible = not small
            __TIMKA_MAIN_S.dragArea.TextSize = width < 540 and 14 or (width < 720 and 17 or 20)
            __TIMKA_MAIN_S.dragArea.Size = UDim2.fromOffset(small and (width-232) or 174, 80)
            __TIMKA_MAIN_S.headerEmblem.Visible = width >= 400
            if width < 420 then
                __TIMKA_MAIN_S.dragArea.Position = UDim2.fromOffset(19,0)
            else
                __TIMKA_MAIN_S.dragArea.Position = UDim2.fromOffset(71,0)
            end
        end
        __TIMKA_MAIN_F.connect(__TIMKA_MAIN_S.menu:GetPropertyChangedSignal("AbsoluteSize"), updateHeadSize)
        task.defer(updateHeadSize)

        -- Полный ESP-экран по эскизу: слева настройки, справа палитра.
        -- Существующие более подробные настройки открываются через кнопку.
        local dash = __TIMKA_MAIN_F.new("Frame", __TIMKA_MAIN_S.content, {
            Name = "SketchESPPage", Position = UDim2.fromOffset(0,0),
            Size = UDim2.fromScale(1,1), BackgroundColor3 = BACK,
            BackgroundTransparency = .03, BorderSizePixel = 0,
            Visible = false, ClipsDescendants = true, ZIndex = 12
        })
        __TIMKA_MAIN_F.corner(dash, 12)
        local dashTitle = makeLabel(dash, "⊕  ESP",
            UDim2.fromOffset(8,1), UDim2.new(.48,0,0,35),
            WHITE, Enum.Font.GothamBold, 25, 14)
        makeLabel(dash, "Настройка отображения игроков",
            UDim2.fromOffset(12,36), UDim2.new(.70,0,0,18),
            SILVER, Enum.Font.Gotham, 11, 14)
        local dashboardTopToggle = __TIMKA_MAIN_F.new("TextButton", dash, {
            Name="SketchMainESPSwitch",
            AnchorPoint = Vector2.new(1,0),
            Position = UDim2.new(1,-10,0,10),
            Size = UDim2.fromOffset(132,34),
            BackgroundColor3 = Color3.fromRGB(46, 11, 81),
            TextColor3 = WHITE, Font = Enum.Font.GothamBold,
            TextSize = 12, AutoButtonColor = false, ZIndex = 14
        })
        __TIMKA_MAIN_F.corner(dashboardTopToggle, 14)
        edge(dashboardTopToggle,HOT,.05,1.8)
        local underHeader = __TIMKA_MAIN_F.new("Frame",dash,{
            Position = UDim2.fromOffset(8,59),
            Size = UDim2.new(1,-16,0,2),
            BackgroundColor3=ICE, BorderSizePixel=0, ZIndex=14
        })
        __TIMKA_MAIN_F.gradient(underHeader,ICE,HOT,0)
        local dashScroller = __TIMKA_MAIN_F.new("ScrollingFrame",dash,{
            Name="SketchESPScroll", Position=UDim2.fromOffset(6,65),
            Size=UDim2.new(1,-12,1,-70),
            BackgroundTransparency=1, BorderSizePixel=0,
            ScrollBarThickness=3, ScrollBarImageColor3=HOT,
            CanvasSize=UDim2.fromOffset(0,397),
            ScrollingDirection=Enum.ScrollingDirection.Y, ZIndex=13
        })
        local lPane = glass(dashScroller,UDim2.fromOffset(4,4),
            UDim2.new(.51,-8,0,283),TILE,14)
        local rPane = glass(dashScroller,UDim2.new(.53,0,0,4),
            UDim2.new(.47,-7,0,283),TILE,14)
        local lTitle = makeLabel(lPane,"ИГРОКИ",
            UDim2.fromOffset(13,6),UDim2.new(1,-26,0,24),
            ICE,Enum.Font.GothamBold,13,16)
        local rTitle = makeLabel(rPane,"▣  ЦВЕТ ОБВОДКИ (ESP)",
            UDim2.fromOffset(10,6),UDim2.new(1,-20,0,24),
            WHITE,Enum.Font.GothamBold,13,16)
        local renderRows = {}
        local function setESP2D(key, value)
            if key == "espEnabled" then
                if extrasAPI.setESPEnabled then extrasAPI.setESPEnabled(value) end
            else
                settings[key] = value
                saveSettings()
            end
        end
        local function makeSwitch(y, symbol, name, sub, key)
            local row = glass(lPane,UDim2.fromOffset(7,y),
                UDim2.new(1,-14,0,49),Color3.fromRGB(6,13,43),15)
            row.Name = "SketchESPOption_" .. key
            local outline = row:FindFirstChildOfClass("UIStroke")
            if outline then outline.Color=Color3.fromRGB(66,100,230); outline.Transparency=.16 end
            local sig = __TIMKA_MAIN_F.new("TextLabel",row,{
                Position=UDim2.fromOffset(6,5), Size=UDim2.fromOffset(40,40),
                BackgroundColor3=Color3.fromRGB(10,7,44), Text=symbol,
                TextColor3=ICE, Font=Enum.Font.GothamBold,TextSize=22,ZIndex=17
            })
            __TIMKA_MAIN_F.corner(sig,10)
            edge(sig,ICE,.19,1.35)
            makeLabel(row,name,UDim2.fromOffset(51,5),
                UDim2.new(1,-110,0,22),WHITE,Enum.Font.GothamBold,12,17)
            makeLabel(row,sub,UDim2.fromOffset(51,27),
                UDim2.new(1,-112,0,16),SILVER,Enum.Font.Gotham,9,17)
            local sw = __TIMKA_MAIN_F.new("TextButton",row,{
                AnchorPoint=Vector2.new(1,.5),
                Position=UDim2.new(1,-9,.5,0),
                Size=UDim2.fromOffset(49,26),
                BackgroundColor3=Color3.fromRGB(37,36,83),
                Text="",AutoButtonColor=false,ZIndex=18
            })
            __TIMKA_MAIN_F.corner(sw,14)
            edge(sw,HOT,.24,1)
            local thumb = __TIMKA_MAIN_F.new("Frame",sw,{
                Size=UDim2.fromOffset(20,20),
                Position=UDim2.fromOffset(3,3),
                BackgroundColor3=WHITE,BorderSizePixel=0,ZIndex=19
            })
            __TIMKA_MAIN_F.corner(thumb,11)
            local function render(animate)
                local enabled = settings[key] == true
                if key ~= "espEnabled" then enabled = settings[key] ~= false end
                local pos=UDim2.fromOffset(enabled and 26 or 3,3)
                local bg=enabled and HOT or Color3.fromRGB(37,36,83)
                if animate then
                    __TIMKA_MAIN_F.tween(sw,.18,{BackgroundColor3=bg})
                    __TIMKA_MAIN_F.tween(thumb,.2,{Position=pos},Enum.EasingStyle.Back)
                else
                    sw.BackgroundColor3=bg
                    thumb.Position=pos
                end
            end
            __TIMKA_MAIN_F.connect(sw.Activated,function()
                local state=(key == "espEnabled") and settings[key]==true
                    or (key ~= "espEnabled" and settings[key]~=false)
                setESP2D(key,not state)
                render(true)
            end)
            renderRows[key]=render
            render(false)
        end
        makeSwitch(36,"▣","ESP 2D (рамки)","Контур игроков","espBoxes")
        makeSwitch(91,"╱","Линии","Линии к игрокам","espTracers")
        makeSwitch(146,"♡","HP (здоровье)","Полоска здоровья","espHealth")
        makeSwitch(201,"Aa","Ники","Имена игроков","espNames")
        local palette = {
            {255,255,255},{255,42,65},{255,20,216},{255,105,24},{255,227,25},
            {25,245,63},{0,227,186},{0,223,255},{23,87,254},{158,20,241}
        }
        local swatchButtons={}
        local colorChannels={}
        local hexField
        local colorPreview
        local function getRgb()
            if extrasAPI.getESPColor then return extrasAPI.getESPColor() end
            return settings.espColor or {255,255,255}
        end
        local function setRgb(rgb)
            if extrasAPI.setESPColor then extrasAPI.setESPColor(rgb) end
            if renderActive and hexField and hexField.Parent then
                local arr=getRgb()
                local value=string.format("#%02X%02X%02X",arr[1],arr[2],arr[3])
                if not hexField:IsFocused() then hexField.Text=value end
                if colorPreview then
                    colorPreview.BackgroundColor3=Color3.fromRGB(arr[1],arr[2],arr[3])
                end
                for index,item in ipairs(colorChannels) do
                    item.label.Text=({"R","G","B"})[index].."  "..arr[index]
                    item.fill.Size=UDim2.fromScale(arr[index]/255,1)
                    item.thumb.Position=UDim2.new(arr[index]/255,0,.5,0)
                end
                for i,btn in ipairs(swatchButtons) do
                    local rgb0=palette[i]
                    local selected=arr[1]==rgb0[1] and arr[2]==rgb0[2] and arr[3]==rgb0[3]
                    local border=btn:FindFirstChildOfClass("UIStroke")
                    if border then border.Thickness=selected and 3 or 1 end
                end
            end
        end
        for i,rgb in ipairs(palette) do
            local col=(i-1)%4
            local row=math.floor((i-1)/4)
            local sw = __TIMKA_MAIN_F.new("TextButton",rPane,{
                Name="SketchESPColorSwatch_" .. tostring(i),
                Position=UDim2.new(col*.245,7,0,36+row*34),
                Size=UDim2.new(.245,-10,0,29),
                BackgroundColor3=Color3.fromRGB(rgb[1],rgb[2],rgb[3]),
                Text="",BorderSizePixel=0,AutoButtonColor=false,ZIndex=18
            })
            __TIMKA_MAIN_F.corner(sw,7)
            edge(sw,WHITE,.3,1)
            swatchButtons[i]=sw
            __TIMKA_MAIN_F.connect(sw.Activated,function() setRgb(rgb) end)
        end
        colorPreview = __TIMKA_MAIN_F.new("Frame",rPane,{
            Position=UDim2.fromOffset(10,139),Size=UDim2.fromOffset(29,26),
            BackgroundColor3=WHITE,BorderSizePixel=0,ZIndex=16
        })
        __TIMKA_MAIN_F.corner(colorPreview,6)
        edge(colorPreview,ICE,.1,1.5)
        hexField = __TIMKA_MAIN_F.new("TextBox",rPane,{
            Position=UDim2.new(0,45,0,139),
            Size=UDim2.new(1,-55,0,26),
            BackgroundColor3=Color3.fromRGB(5,6,31),
            Text="#FFFFFF",TextColor3=WHITE,PlaceholderText="#FFFFFF",
            ClearTextOnFocus=false,Font=Enum.Font.Code,TextSize=13,
            BorderSizePixel=0,ZIndex=18
        })
        __TIMKA_MAIN_F.corner(hexField,6)
        edge(hexField,HOT,.14,1.4)
        __TIMKA_MAIN_F.connect(hexField.FocusLost,function()
            local raw=hexField.Text:match("^%s*#?([%x]+)%s*$")
            if raw and #raw==3 then
                raw=raw:sub(1,1):rep(2)..raw:sub(2,2):rep(2)..raw:sub(3,3):rep(2)
            end
            if raw and #raw==6 then
                setRgb({tonumber(raw:sub(1,2),16),
                    tonumber(raw:sub(3,4),16), tonumber(raw:sub(5,6),16)})
            else
                setRgb(getRgb())
            end
        end)
        for index=1,3 do
            local y=174+(index-1)*34
            local row = __TIMKA_MAIN_F.new("Frame",rPane,{
                Position=UDim2.fromOffset(9,y),
                Size=UDim2.new(1,-18,0,29),BackgroundTransparency=1,ZIndex=16
            })
            local label=makeLabel(row,"R  255",UDim2.fromOffset(2,1),
                UDim2.fromOffset(48,26),WHITE,Enum.Font.GothamBold,11,17)
            local track=__TIMKA_MAIN_F.new("TextButton",row,{
                Position=UDim2.fromOffset(50,10),
                Size=UDim2.new(1,-58,0,10),
                BackgroundColor3=Color3.fromRGB(27,25,82),
                Text="",AutoButtonColor=false,ZIndex=18
            })
            __TIMKA_MAIN_F.corner(track,6)
            local fill = __TIMKA_MAIN_F.new("Frame",track,{
                Size=UDim2.fromScale(1,1),BorderSizePixel=0,
                BackgroundColor3=({HOT,ICE,BLUE})[index],ZIndex=18
            })
            __TIMKA_MAIN_F.corner(fill,6)
            __TIMKA_MAIN_F.gradient(fill,({HOT,ICE,BLUE})[index],WHITE,0)
            local thumb=__TIMKA_MAIN_F.new("Frame",track,{
                AnchorPoint=Vector2.new(.5,.5),
                Position=UDim2.new(1,0,.5,0),
                Size=UDim2.fromOffset(13,17),
                BackgroundColor3=WHITE,BorderSizePixel=0,ZIndex=19
            })
            __TIMKA_MAIN_F.corner(thumb,7)
            colorChannels[index]={label=label,fill=fill,thumb=thumb}
            local held
            local function setByX(px)
                local fraction=math.clamp((px-track.AbsolutePosition.X)/
                    math.max(track.AbsoluteSize.X,1),0,1)
                local arr=getRgb()
                arr[index]=math.floor(fraction*255+.5)
                setRgb(arr)
            end
            __TIMKA_MAIN_F.connect(track.InputBegan,function(inp)
                if inp.UserInputType==Enum.UserInputType.Touch
                    or inp.UserInputType==Enum.UserInputType.MouseButton1 then
                    held=inp
                    setByX(inp.Position.X)
                end
            end)
            __TIMKA_MAIN_F.connect(UIS.InputChanged,function(inp)
                if not held then return end
                local touch=held.UserInputType==Enum.UserInputType.Touch
                if (touch and inp==held) or (not touch and
                    inp.UserInputType==Enum.UserInputType.MouseMovement) then
                    setByX(inp.Position.X)
                end
            end)
            __TIMKA_MAIN_F.connect(UIS.InputEnded,function(inp)
                if held==inp then held=nil end
            end)
        end
        local resetESP=__TIMKA_MAIN_F.new("TextButton",dashScroller,{
            Position=UDim2.fromOffset(4,300),
            Size=UDim2.new(.52,-8,0,39),
            BackgroundColor3=Color3.fromRGB(30,5,77),
            Text="↺  СБРОСИТЬ ESP",TextColor3=WHITE,
            TextSize=13,Font=Enum.Font.GothamBold,
            AutoButtonColor=false,ZIndex=16
        })
        __TIMKA_MAIN_F.corner(resetESP,12)
        edge(resetESP,HOT,.02,2)
        hotGlow(resetESP,HOT,12)
        local advancedBtn=__TIMKA_MAIN_F.new("TextButton",dashScroller,{
            Position=UDim2.new(.53,0,0,300),
            Size=UDim2.new(.47,-7,0,39),
            BackgroundColor3=Color3.fromRGB(3,22,65),
            Text="⚙  ВСЕ НАСТРОЙКИ ESP",TextColor3=WHITE,
            TextSize=11,Font=Enum.Font.GothamBold,
            TextWrapped=true,AutoButtonColor=false,ZIndex=16
        })
        __TIMKA_MAIN_F.corner(advancedBtn,12)
        edge(advancedBtn,ICE,.02,2)
        local statusLine=makeLabel(dashScroller,"●  Готов к работе   ◈  NEON EDITION",
            UDim2.fromOffset(8,354),UDim2.new(1,-16,0,19),
            Color3.fromRGB(65,247,142),Enum.Font.Gotham,11,16)
        local advanced=false
        local function renderDash()
            for _,render in pairs(renderRows) do render(false) end
            dashboardTopToggle.Text=settings.espEnabled and "●  ESP ВКЛ" or "○  Включить ESP"
            dashboardTopToggle.BackgroundColor3=settings.espEnabled and
                Color3.fromRGB(113,15,164) or Color3.fromRGB(32,13,59)
            setRgb(getRgb())
        end
        __TIMKA_MAIN_F.connect(dashboardTopToggle.Activated,function()
            setESP2D("espEnabled",not (settings.espEnabled==true))
            renderDash()
            statusLine.Text=settings.espEnabled and "●  ESP включён"
                or "○  ESP выключен"
        end)
        __TIMKA_MAIN_F.connect(resetESP.Activated,function()
            for _,key in ipairs({"espBoxes","espTracers","espHealth","espNames"}) do
                settings[key]=true
            end
            setESP2D("espEnabled",false)
            setRgb({255,255,255})
            renderDash()
            saveSettings()
            statusLine.Text="↺  Настройки ESP восстановлены"
        end)
        local oldPageHandler=__TIMKA_MAIN_F.setPage
        local function applyDashboard(pageId)
            local show=(pageId=="esp" and not advanced)
            dash.Visible=show
            __TIMKA_MAIN_S.pageHost.Visible=not show
            __TIMKA_MAIN_S.contentTitle.Visible=not show
            pageHeaderLine.Visible=not show
            if show then renderDash() end
        end
        extrasAPI.openAdvancedESP = function()
            __TIMKA_MAIN_F.setPage("esp")
            advanced=true
            dash.Visible=false
            __TIMKA_MAIN_S.pageHost.Visible=true
            __TIMKA_MAIN_S.contentTitle.Visible=true
            pageHeaderLine.Visible=true
            status("Открыты расширенные настройки ESP")
        end
        __TIMKA_MAIN_F.connect(advancedBtn.Activated, extrasAPI.openAdvancedESP)
        __TIMKA_MAIN_F.setPage=function(id)
            if id~="esp" then advanced=false end
            if id=="esp" and __TIMKA_MAIN_S.currentPage~="esp" then advanced=false end
            oldPageHandler(id)
            applyDashboard(id)
        end
        -- Исходная выбранная страница может сохраниться при редизайне.
        applyDashboard(__TIMKA_MAIN_S.currentPage)
        -- Подстройка обеих колонок под ширину окна.
        local function fitDashboard()
            local width=__TIMKA_MAIN_S.content.AbsoluteSize.X
            local narrow=width<420
            if narrow then
                lPane.Position=UDim2.fromOffset(4,4)
                lPane.Size=UDim2.new(1,-12,0,283)
                rPane.Position=UDim2.fromOffset(4,296)
                rPane.Size=UDim2.new(1,-12,0,283)
                resetESP.Position=UDim2.fromOffset(4,591)
                resetESP.Size=UDim2.new(1,-12,0,39)
                advancedBtn.Position=UDim2.fromOffset(4,638)
                advancedBtn.Size=UDim2.new(1,-12,0,39)
                statusLine.Position=UDim2.fromOffset(8,693)
                dashScroller.CanvasSize=UDim2.fromOffset(0,724)
            else
                lPane.Position=UDim2.fromOffset(4,4)
                lPane.Size=UDim2.new(.51,-8,0,306)
                rPane.Position=UDim2.new(.53,0,0,4)
                rPane.Size=UDim2.new(.47,-7,0,306)
                resetESP.Position=UDim2.fromOffset(4,323)
                resetESP.Size=UDim2.new(.52,-8,0,39)
                advancedBtn.Position=UDim2.new(.53,0,0,323)
                advancedBtn.Size=UDim2.new(.47,-7,0,39)
                statusLine.Position=UDim2.fromOffset(8,377)
                dashScroller.CanvasSize=UDim2.fromOffset(0,414)
            end
            renderDash()
        end
        __TIMKA_MAIN_F.connect(__TIMKA_MAIN_S.content:GetPropertyChangedSignal("AbsoluteSize"),fitDashboard)
        task.defer(fitDashboard)
        __TIMKA_MAIN_F.registerCleanup(function() renderActive=false end)
    end)()


    -- ===== 2.8: ПРЯМАЯ НАВИГАЦИЯ ПО ВСЕМ РАЗДЕЛАМ =====
    do
        -- Все разделы доступны напрямую, без перехода через настройки.
        __TIMKA_MAIN_F.makePage("allfunctions")
        __TIMKA_MAIN_F.makePage("stealth")
        __TIMKA_MAIN_F.makePage("ultra")
        __TIMKA_MAIN_F.makePage("avatarstudio")
        __TIMKA_MAIN_F.makePage("performance")
        for _, oldButton in pairs(__TIMKA_MAIN_S.navButtons) do
            if oldButton and oldButton.Parent then oldButton:Destroy() end
        end
        __TIMKA_MAIN_S.navButtons = {}

        local sketchNav = {
            {"ultra", "♛  Ultra Max", "ULTRA MAX"},
            {"avatarstudio", "◇  Avatar Studio", "AVATAR STUDIO"},
            {"performance", "◉  Производительность", "ПРОИЗВОДИТЕЛЬНОСТЬ"},
            {"home", "⌂  Главная", "ГЛАВНАЯ"},
            {"allfunctions", "▤  Все функции", "ВСЕ ФУНКЦИИ"},
            {"character", "♟  Персонаж", "ПЕРСОНАЖ"},
            {"camera", "▣  Камера", "КАМЕРА"},
            {"stealth", "◐  Скрытность", "СКРЫТНОСТЬ / ТП"},
            {"esp", "⊕  ESP", "ESP"},
            {"visuals", "◉  Визуалы+", "ВИЗУАЛЫ+"},
            {"vizualspp", "◈  Vizual s++", "VIZUAL S++"},
            {"priority", "♙  Игроки", "ИГРОКИ"},
            {"aim", "◎  Aimbot", "AIMBOT"},
            {"flight", "✈  Полёт", "ПОЛЁТ"},
            {"protection", "ϟ  Флинг / защита", "ФЛИНГ И ЗАЩИТА"},
            {"spawn", "⌖  Возрождение", "ВОЗРОЖДЕНИЕ"},
            {"whitelist", "⬡  Белый список", "БЕЛЫЙ СПИСОК"},
            {"playerpopup", "♛  Мини-меню", "МИНИ-МЕНЮ ИГРОКА"},
            {"themes", "◈  Темы", "ТЕМЫ"},
            {"settings", "⚙  Настройки", "НАСТРОЙКИ"},
            {"about", "ⓘ  О скрипте", "О СКРИПТЕ"}
        }
        navItems = sketchNav

        for index, item in ipairs(sketchNav) do
            local nav = __TIMKA_MAIN_F.new("TextButton", __TIMKA_MAIN_S.sidebar, {
                Name = "SketchNav_" .. item[1],
                Size = UDim2.new(1, 0, 0, 43),
                BackgroundColor3 = Color3.fromRGB(8, 7, 40),
                BorderSizePixel = 0,
                Text = item[2],
                TextColor3 = Color3.fromRGB(250, 248, 255),
                TextSize = 13,
                TextWrapped = true,
                Font = Enum.Font.GothamBold,
                TextXAlignment = Enum.TextXAlignment.Left,
                LayoutOrder = index,
                AutoButtonColor = false
            })
            __TIMKA_MAIN_F.corner(nav, 11)
            local outline = __TIMKA_MAIN_F.stroke(nav, Color3.fromRGB(63, 92, 255), 0.22, 1.5)
            local accent = __TIMKA_MAIN_F.new("Frame", nav, {
                Name = "SketchNavAccent",
                Position = UDim2.fromOffset(3, 4),
                Size = UDim2.new(0, 3, 1, -8),
                BackgroundColor3 = index % 2 == 0
                    and Color3.fromRGB(0, 226, 255)
                    or Color3.fromRGB(245, 40, 247),
                BorderSizePixel = 0
            })
            __TIMKA_MAIN_F.corner(accent, 3)
            __TIMKA_MAIN_S.navButtons[item[1]] = nav
            __TIMKA_MAIN_F.connect(nav.Activated, function()
                __TIMKA_MAIN_F.setPage(item[1])
            end)
        end

        -- Настройки: ярлыки к ранее существовавшим разделам, не вошедшим
        -- в девять основных пунктов макета.
        local settingsCard, settingsInside = __TIMKA_MAIN_F.uiCard("settings",
            "⚙  ДОПОЛНИТЕЛЬНЫЕ ИНСТРУМЕНТЫ", 330)
        __TIMKA_MAIN_F.uiLabel(settingsInside,
            "Резервные ярлыки: все разделы также доступны слева.", 0, 25)
        local extraLinks = {
            {"♟  Персонаж", "character"},
            {"⌖  Возрождение", "spawn"},
            {"▣  Камера", "camera"},
            {"⬡  Белый список", "whitelist"},
            {"♛  Мини-меню игрока", "playerpopup"},
            {"ϟ  Флинг и защита", "protection"}
        }
        for i, item in ipairs(extraLinks) do
            __TIMKA_MAIN_F.uiButton(settingsInside, item[1], 29 + (i - 1) * 43,
                function() __TIMKA_MAIN_F.setPage(item[2]) end,
                i % 2 == 0 and Color3.fromRGB(0, 224, 255)
                    or Color3.fromRGB(236, 44, 246))
        end

        local aboutCard, aboutInside = __TIMKA_MAIN_F.uiCard("about",
            "◆  ОТ ТИМКИ | NEON EDITION 6.0.1 ULTRA MAX", 190)
        __TIMKA_MAIN_F.uiLabel(aboutInside,
            "Игровая панель с тёмным фоном и голубо-фиолетовым неоном.", 0, 30)
        __TIMKA_MAIN_F.uiLabel(aboutInside,
            "Версия интерфейса: 3.2 — исходное меню и шейдеры.", 34, 24)
        __TIMKA_MAIN_F.uiLabel(aboutInside,
            "Функциональная основа: 2.7 FIXED. Существующие инструменты перенесены из 2.7.",
            62, 42)
        __TIMKA_MAIN_F.uiLabel(aboutInside,
            "Новые: каталог, восстановление, Silent Walk, скрытность и пошаговый ТП.",
            108, 42)

        local playersCard, playersInside = __TIMKA_MAIN_F.uiCard("priority",
            "♙  УПРАВЛЕНИЕ ИГРОКАМИ", 225)
        __TIMKA_MAIN_F.uiLabel(playersInside,
            "Списки и дополнительные действия доступны напрямую слева.", 0, 28)
        __TIMKA_MAIN_F.uiButton(playersInside, "⬡  Открыть белый список", 34,
            function() __TIMKA_MAIN_F.setPage("whitelist") end, Color3.fromRGB(0, 224, 255))
        __TIMKA_MAIN_F.uiButton(playersInside, "♛  Страница мини-меню", 76,
            function() __TIMKA_MAIN_F.setPage("playerpopup") end, Color3.fromRGB(236, 44, 246))
        __TIMKA_MAIN_F.uiButton(playersInside, "ϟ  Флинг и защита", 118,
            function() __TIMKA_MAIN_F.setPage("protection") end, Color3.fromRGB(0, 224, 255))

        -- Согласуем активный пункт с обновлённым набором навигации.
        if not __TIMKA_MAIN_S.pages[__TIMKA_MAIN_S.currentPage] then
            __TIMKA_MAIN_F.setPage("home")
        else
            __TIMKA_MAIN_F.setPage(__TIMKA_MAIN_S.currentPage)
        end
    end

    -- ===== 2.8: ВОССТАНОВЛЕНИЕ, ПЕРЕМЕЩЕНИЕ, SILENT WALK =====
    do
        local function characterParts()
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if not hum or not root or hum.Health <= 0 or root.Anchored then return nil end
            return char, hum, root
        end
        local function busy()
            return (extrasAPI.flightBusy and extrasAPI.flightBusy())
                or (extrasAPI.flingBusy and extrasAPI.flingBusy()) or __TIMKA_MAIN_S.spinEnabled
        end
        local function repair()
            if not active then return end
            if extrasAPI.repairStats then pcall(extrasAPI.repairStats) end
            if extrasAPI.repairCamera then pcall(extrasAPI.repairCamera) end
        end
        local function rayParams(exclude)
            local params = RaycastParams.new()
            params.FilterType = Enum.RaycastFilterType.Exclude
            params.FilterDescendantsInstances = exclude
            params.IgnoreWater = true
            params.RespectCanCollide = true
            return params
        end
        local function geometry(char, hum, root)
            local exclude = {char}
            for _, other in ipairs(Players:GetPlayers()) do
                if other.Character and other.Character ~= char then
                    table.insert(exclude, other.Character)
                end
            end
            local floor = rayParams(exclude)
            local collision = rayParams({char})
            local overlap = OverlapParams.new()
            overlap.FilterType = Enum.RaycastFilterType.Exclude
            overlap.FilterDescendantsInstances = {char}
            overlap.RespectCanCollide = true
            overlap.MaxParts = 1
            local groundDistance = root.Size.Y / 2 + math.max(0, hum.HipHeight)
            if hum.RigType == Enum.HumanoidRigType.R6 then
                local leg = char:FindFirstChild("Left Leg")
                groundDistance = groundDistance + (leg and leg.Size.Y or 2)
            end
            local width = math.max(root.Size.X, root.Size.Z, 1.8)
            local head = char:FindFirstChild("Head")
            local top = root.Size.Y * 0.75
            if head and head:IsA("BasePart") then
                top = math.max(top, head.Position.Y - root.Position.Y + head.Size.Y / 2)
            end
            local bodyHeight = math.max(2.8, groundDistance + top - 0.20)
            local box = Vector3.new(width, bodyHeight, width)
            local offset = Vector3.new(0, 0.20 + bodyHeight/2 - groundDistance, 0)
            return floor, collision, overlap, groundDistance, box, offset
        end
        local function standAt(pos, floor, overlap, height, box, offset)
            local hit = Workspace:Raycast(pos + Vector3.new(0, 5, 0), Vector3.new(0, -14, 0), floor)
            if not hit or hit.Normal.Y < 0.60 then return nil end
            local result = hit.Position + Vector3.new(0, height + 0.06, 0)
            if math.abs(result.Y - pos.Y) > 7 then return nil end
            if result.Y < Workspace.FallenPartsDestroyHeight + 12 then return nil end
            if #Workspace:GetPartBoundsInBox(CFrame.new(result + offset), box, overlap) > 0 then return nil end
            return result
        end
        local moving, moveToken = false, 0
        local stopRetreat
        local function stopMove()
            moveToken = moveToken + 1
            moving = false
        end
        local function stagedMove(destination, onDone)
            if not active or moving or busy() or typeof(destination) ~= "Vector3" then return false end
            local char, hum, root = characterParts()
            if not char or hum.Sit then return false end
            if (destination - root.Position).Magnitude > 1500 then return false end
            moving = true
            if stopRetreat then stopRetreat() end
            moveToken = moveToken + 1
            local token = moveToken
            task.defer(function()
                local success, result, message = pcall(function()
                    local floor, collision, overlap, height, box, offset = geometry(char, hum, root)
                    local start = root.Position
                    local step = math.clamp(tonumber(settings.tpStep) or 20, 5, 30)
                    local delay = math.clamp(tonumber(settings.tpDelay) or 0.06, 0.03, 0.3)
                    local total = (destination - start).Magnitude
                    local count = math.max(1, math.ceil(total / step))
                    for i = 1, count do
                        if not active or moveToken ~= token or player.Character ~= char
                            or hum.Health <= 0 or root.Anchored or hum.Sit or busy() then
                            return false, "ТП остановлен"
                        end
                        local current = root.Position
                        local fraction = total > 0 and math.min(i * step / total, 1) or 1
                        local nominal = start:Lerp(destination, fraction)
                        local target = standAt(nominal, floor, overlap, height, box, offset)
                        if not target then return false, "ТП остановлен: нет безопасной опоры" end
                        local delta = target - current
                        -- Проверяем промежуточную опору, чтобы не перескочить край карты.
                        local samples = math.max(1, math.ceil(delta.Magnitude / 5))
                        for j = 1, samples - 1 do
                            local sample = current:Lerp(target, j / samples)
                            if not standAt(sample, floor, overlap, height, box, offset) then
                                return false, "ТП остановлен: препятствие или разрыв пола"
                            end
                        end
                        if delta.Magnitude > 0.03 and Workspace:Blockcast(
                            CFrame.new(current + offset), box, delta, collision) then
                            return false, "ТП остановлен: препятствие"
                        end
                        local pivotOffset = root.CFrame:ToObjectSpace(char:GetPivot())
                        local orientation = root.CFrame.Rotation
                        char:PivotTo(CFrame.new(target) * orientation * pivotOffset)
                        root.AssemblyLinearVelocity = Vector3.zero
                        root.AssemblyAngularVelocity = Vector3.zero
                        if i < count then task.wait(delay) end
                    end
                    return true, "Поэтапное ТП завершено"
                end)
                if moveToken ~= token then return end
                moving = false
                if onDone then
                    pcall(onDone, success and result == true,
                        success and message or "ТП: ошибка проверки геометрии")
                end
            end)
            return true
        end
        extrasAPI.stagedMove = stagedMove

        -- SILENT WALK: не переписываем управление или вертикальную скорость.
        local silentChar, silentHum, baseHip, appliedHip, soundConnection
        local muted = {}
        local function muteSound(obj)
            if not obj:IsA("Sound") then return end
            local name = string.lower(obj.Name)
            if name ~= "running" and not name:find("footstep", 1, true)
                and not name:find("foot_step", 1, true) and name ~= "walk" and name ~= "walking" then return end
            if muted[obj] == nil then muted[obj] = obj.Volume end
            if obj.Volume ~= 0 then obj.Volume = 0 end
        end
        local function restoreSilent()
            if soundConnection then soundConnection:Disconnect(); soundConnection = nil end
            for sound, original in pairs(muted) do
                if sound.Parent then pcall(function() sound.Volume = original end) end
            end
            table.clear(muted)
            if silentHum and silentHum.Parent and baseHip and appliedHip then
                pcall(function()
                    if math.abs(silentHum.HipHeight - appliedHip) < 0.001 then silentHum.HipHeight = baseHip end
                end)
            end
            silentChar, silentHum, baseHip, appliedHip = nil, nil, nil, nil
        end
        local function updateSilent()
            if not settings.silentWalk or busy() then
                if silentChar then restoreSilent() end
                return
            end
            local char, hum = characterParts()
            if not char then if silentChar then restoreSilent() end; return end
            if silentChar ~= char or silentHum ~= hum then
                restoreSilent()
                silentChar, silentHum = char, hum
                soundConnection = char.DescendantAdded:Connect(function(obj)
                    if active and settings.silentWalk then pcall(muteSound, obj) end
                end)
                for _, obj in ipairs(char:GetDescendants()) do muteSound(obj) end
            end
            for obj, volume in pairs(muted) do
                if not obj.Parent then muted[obj] = nil
                elseif obj.Volume ~= 0 then muted[obj] = obj.Volume; obj.Volume = 0 end
            end
            -- HipHeight + 0.01 — малое смещение, не постоянные CFrame-телепорты.
            -- На прыжке возвращаем исходную высоту, не вмешиваясь в сам прыжок.
            local grounded = hum.FloorMaterial ~= Enum.Material.Air and not hum.Sit
            if grounded then
                if not appliedHip or math.abs(hum.HipHeight - appliedHip) > 0.001 then
                    baseHip = hum.HipHeight
                    appliedHip = baseHip + 0.01
                    hum.HipHeight = appliedHip
                end
            elseif appliedHip then
                if math.abs(hum.HipHeight - appliedHip) < 0.001 then hum.HipHeight = baseHip end
                appliedHip, baseHip = nil, nil
            end
        end

        local retreatStatus, retreatPauseUntil = nil,0
        local reasons = {
            ready="готово",checking="проверка обзора",searching="поиск опоры",validating="финальная проверка",
            no_character="персонаж не на опоре",character_changed="персонаж сменился",outside_arena="вне разрешённой арены",
            not_authorized="сервер не разрешил способность",not_seen="противник не видит персонажа",
            occluded="обзор закрыт препятствием",session_capacity="все серверные сессии заняты",
            server_timeout="сервер не подтвердил подключение",update_server="обновите серверную копию TIMKA до 6.0.1",
            no_observers="нет допущенных наблюдателей",too_many_observers="слишком много наблюдателей",
            no_position="нет безопасной точки",destination_changed="позиция стала небезопасной",
            geometry_error="ошибка геометрии, проверка продолжится",cooldown="восстановление",moved="персонаж ушёл из обзора",
            waiting="ожидание ответа сервера",disabled="выключено",busy="перемещение приостановлено",
        }
        local function paintRetreat(stage,reason)
            local message = reasons[reason] or reasons.ready
            retreatStatus.Text = settings.retreatDiagnostics and ("[%s] %s"):format(stage,message) or ("Скрытность · "..message)
        end
        local retreat = Bundle.retreatClient({paint=paintRetreat,clock=os.clock,nextSerial=function()
            local serial = (player:GetAttribute("TimkaRetreatClientSerial") or 0)+1
            player:SetAttribute("TimkaRetreatClientSerial",serial)
            return serial
        end})
        stopRetreat = function() retreat:stop() end
        local function syncRetreat()
            local now = os.clock()
            if not active or not settings.stealthMode or moving or busy() or now<retreatPauseUntil then
                stopRetreat()
                retreat:show("Idle",settings.stealthMode and "busy" or "disabled")
                return
            end
            local remote = game:GetService("ReplicatedStorage"):FindFirstChild("TimkaArenaRetreat")
            if not remote or not remote:IsA("RemoteEvent") or Workspace:GetAttribute("TimkaArenaRetreatEnabled") ~= true
                or player:GetAttribute("TimkaRetreatParticipant") ~= true then
                stopRetreat()
                retreat:show("Idle","not_authorized")
                return
            end
            if remote:GetAttribute("TimkaRetreatProtocol") ~= 2 then
                stopRetreat()
                retreat:show("Idle","update_server")
                return
            end
            local distance = math.clamp(tonumber(settings.retreatDistance) or 28,8,56)
            local fov = math.clamp(tonumber(settings.retreatFov) or 100,45,155)
            local sight = math.clamp(tonumber(settings.stealthRadius) or 120,24,180)
            retreat:sync(remote,distance,fov,sight,now)
        end

        local sCard, sInside = __TIMKA_MAIN_F.uiCard("stealth", "◐  SILENT WALK / СКРЫТНОСТЬ", 354)
        retreatStatus = __TIMKA_MAIN_F.uiStatus(sInside,"Скрытность · ожидание",84)
        __TIMKA_MAIN_F.uiToggle(sInside, "Silent Walk — тихие шаги", 0, settings.silentWalk, function(value)
            settings.silentWalk = value
            if value then pcall(updateSilent) else restoreSilent() end
            saveSettings()
        end)
        __TIMKA_MAIN_F.uiToggle(sInside, "Уход из поля зрения противника", 42, settings.stealthMode, function(value)
            settings.stealthMode = value
            retreatPauseUntil = 0
            syncRetreat()
            saveSettings()
        end)
        __TIMKA_MAIN_F.uiStepper(sInside, "Радиус обзора", 127, math.clamp(tonumber(settings.stealthRadius) or 120,24,180),
            24,180,6,0,function(value) settings.stealthRadius=value; syncRetreat(); saveSettings() end)
        __TIMKA_MAIN_F.uiStepper(sInside, "Макс. перемещение", 169, math.clamp(tonumber(settings.retreatDistance) or 28,8,56),
            8,56,4,0,function(value) settings.retreatDistance=value; syncRetreat(); saveSettings() end)
        __TIMKA_MAIN_F.uiStepper(sInside, "Угол обзора", 211, math.clamp(tonumber(settings.retreatFov) or 100,45,155),
            45,155,5,0,function(value) settings.retreatFov=value; syncRetreat(); saveSettings() end)
        __TIMKA_MAIN_F.uiToggle(sInside, "Диагностика скрытности", 253, settings.retreatDiagnostics, function(value)
            settings.retreatDiagnostics = value
            paintRetreat(retreat.stage,retreat.reason)
            saveSettings()
        end)
        __TIMKA_MAIN_F.uiLabel(sInside,"Способность включается сервером на настроенной арене. Обзор определяется по направлению модели.",295,38)
        local tCard, tInside = __TIMKA_MAIN_F.uiCard("stealth", "◇  ПОЭТАПНАЯ ТЕЛЕПОРТАЦИЯ", 241)
        __TIMKA_MAIN_F.uiToggle(tInside, "Поэтапный ручной ТП / возврат", 0, settings.stagedTP, function(value)
            settings.stagedTP = value; saveSettings()
        end)
        __TIMKA_MAIN_F.uiStepper(tInside, "Шаг ТП (studs)", 42, math.clamp(tonumber(settings.tpStep) or 20,5,30),
            5, 30, 5, 0, function(value) settings.tpStep=value; saveSettings() end)
        __TIMKA_MAIN_F.uiStepper(tInside, "Пауза (сек)", 85, math.clamp(tonumber(settings.tpDelay) or 0.06,0.03,0.3),
            0.03, 0.3, 0.01, 2, function(value) settings.tpDelay=value; saveSettings() end)
        __TIMKA_MAIN_F.uiButton(tInside, "■  Остановить перемещение", 130, function()
            stopMove()
            retreatPauseUntil = os.clock()+2
            stopRetreat()
            retreat:show("Idle","busy")
            status("ТП остановлен")
        end, __TIMKA_MAIN_S.C.red)
        __TIMKA_MAIN_F.uiLabel(tInside, "ТП проверяет опору и препятствия. Полёт и флинг приостанавливают режим.", 167, 31)

        __TIMKA_MAIN_F.connect(player.CharacterRemoving,function() stopMove();restoreSilent();stopRetreat() end)
        __TIMKA_MAIN_F.connect(player.CharacterAdded, function(char)
            task.defer(function()
                if active and char == player.Character then repair(); pcall(updateSilent) end
            end)
        end)
        -- Один таймер, без трёх Heartbeat-подписок и без обхода Workspace.
        task.spawn(function()
            while active do
                repair()
                if settings.silentWalk or silentChar then pcall(updateSilent) end
                if settings.stealthMode then syncRetreat() end
                task.wait(0.3)
            end
        end)
        __TIMKA_MAIN_F.registerCleanup(function() stopMove();restoreSilent();stopRetreat() end)
    end

    Bundle.editor({settings=settings,extras=extrasAPI,connect=__TIMKA_MAIN_F.connect,new=__TIMKA_MAIN_F.new,cleanup=__TIMKA_MAIN_F.registerCleanup,
        player=player,playerGui=playerGui,gui=__TIMKA_MAIN_S.gui,schema=shaderSchema,looks=shaderLooks,dynamics=shaderDynamics,
        card=__TIMKA_MAIN_F.uiCard,row=__TIMKA_MAIN_F.uiRow,label=__TIMKA_MAIN_F.uiLabel,button=__TIMKA_MAIN_F.uiButton,toggle=__TIMKA_MAIN_F.uiToggle,stepper=__TIMKA_MAIN_F.uiStepper,statusLabel=__TIMKA_MAIN_F.uiStatus,
        corner=__TIMKA_MAIN_F.corner,stroke=__TIMKA_MAIN_F.stroke,gradient=__TIMKA_MAIN_F.gradient,tween=__TIMKA_MAIN_F.tween,save=saveSettings,status=status,
        menu=__TIMKA_MAIN_S.menu,C=__TIMKA_MAIN_S.C,cyan=__TIMKA_MAIN_S.cyan,violet=__TIMKA_MAIN_S.violet,page=__TIMKA_MAIN_S.pages.visuals})

    do
        local premium = Bundle.premiumGraphics({
            player=player,cleanup=__TIMKA_MAIN_F.registerCleanup,subscribeFPS=extrasAPI.subscribeFPS,resources=weatherEffects.resources,
            stored=settings.premium, mergePresets=shaderSchema.merge,
            savePresets=function(book)
                if shaderSchema.equal(settings.premium,book) then return end
                settings.premium=book
                extrasAPI.premiumSaveRevision=(extrasAPI.premiumSaveRevision or 0)+1
                extrasAPI.premiumStorageStatus=extrasAPI.premiumServerCompatible
                    and "Пресеты в сеансе · ждём сохранения" or "Пресеты в сеансе · для копии экспортируй JSON"
                saveSettings()
            end,
            fpsMode=function() return visuals.fps end,
            weatherMode=function() return visuals.weather end,
            weatherPower=function() return visuals.weatherPower end,
            setWeatherOwner=extrasAPI.setPremiumWeatherOwner,
            takeLegacy=function(hold)
                if extrasAPI.graphics.setPremiumOwnership(hold) then
                    if hold and extrasAPI.releaseLegacyWet then extrasAPI.releaseLegacyWet() end
                    __TIMKA_MAIN_F.applyWeather()
                end
            end,
        })
        extrasAPI.buttonBase = extrasAPI.buttonBase or setmetatable({}, {__mode="k"})
        extrasAPI.ultraPremium=premium
        local refreshPremiumMenu = Bundle.premiumMenu({premium=premium, card=__TIMKA_MAIN_F.uiCard, button=__TIMKA_MAIN_F.uiButton, label=__TIMKA_MAIN_F.uiLabel,
            toggle=__TIMKA_MAIN_F.uiToggle, stepper=__TIMKA_MAIN_F.uiStepper, buttonBases=extrasAPI.buttonBase, colors=__TIMKA_MAIN_S.C,
            accent=__TIMKA_MAIN_S.cyan, subscribeFPS=extrasAPI.subscribeFPS, page=__TIMKA_MAIN_S.pages.vizualspp, cleanup=__TIMKA_MAIN_F.registerCleanup,
            connect=__TIMKA_MAIN_F.connect, new=__TIMKA_MAIN_F.new, storageStatus=function()
                return extrasAPI.premiumStorageStatus or "Сохранение в сеансе · для копии экспортируй JSON"
            end})
        extrasAPI.reloadPremiumPresets=function(data)
            premium.reloadPresets(data)
            refreshPremiumMenu()
        end
        local _, visualLink = __TIMKA_MAIN_F.uiCard("visuals", "◈  Управление графикой", 84)
        __TIMKA_MAIN_F.uiButton(visualLink, "Активировать Визуалы+", 0, function()
            premium.setMode("legacy")
            status("Визуалы+ управляют графикой")
        end, __TIMKA_MAIN_S.cyan)
    end

    -- ===== 2.8: КАТАЛОГ И НОВЫЕ ТЕКСТУРЫ =====
    do
        local catalogOrder = {"character", "camera", "stealth", "aim", "esp", "flight",
            "protection", "priority", "spawn", "whitelist", "playerpopup", "visuals", "vizualspp", "home", "themes", "settings", "about"}
        local pageNames = {}
        for _, item in ipairs(navItems) do pageNames[item[1]] = item[3] end
        local intro, inner = __TIMKA_MAIN_F.uiCard("allfunctions", "◆  ЦЕНТР УПРАВЛЕНИЯ 6.0.1", 118)
        __TIMKA_MAIN_F.uiLabel(inner, "Сначала движение и игровые инструменты, затем визуалы и оформление.", 0, 34)
        __TIMKA_MAIN_F.uiLabel(inner, "Нажми на карточку, чтобы открыть оригинальные настройки.", 38, 30)
        for index, pageId in ipairs(catalogOrder) do
            local sourcePage = __TIMKA_MAIN_S.pages[pageId]
            local cards = {}
            for _, card in ipairs(sourcePage:GetChildren()) do
                if card:IsA("Frame") and (card.Name:match("^Card_")
                    or card.Name == "TimkaShaderCard") then
                    for _, child in ipairs(card:GetChildren()) do
                        if child:IsA("TextLabel") then
                            table.insert(cards, {frame = card, title = child.Text})
                            break
                        end
                    end
                end
            end
            table.sort(cards, function(a,b) return a.frame.LayoutOrder < b.frame.LayoutOrder end)
            local listing, bodyInside = __TIMKA_MAIN_F.uiCard("allfunctions", string.format("%02d  %s", index, pageNames[pageId]),
                40 + math.max(1,#cards) * 40)
            if #cards == 0 then
                __TIMKA_MAIN_F.uiButton(bodyInside, "Открыть раздел", 0, function() __TIMKA_MAIN_F.setPage(pageId) end, __TIMKA_MAIN_S.cyan)
            else
                for n, entry in ipairs(cards) do
                    local button = __TIMKA_MAIN_F.uiButton(bodyInside, entry.title, (n-1)*40, function()
                        if pageId == "esp" and extrasAPI.openAdvancedESP then extrasAPI.openAdvancedESP()
                        else __TIMKA_MAIN_F.setPage(pageId) end
                        task.delay(0.25, function()
                            if not active or __TIMKA_MAIN_S.currentPage ~= pageId or not sourcePage.Visible then return end
                            local y = 4
                            for _, preceding in ipairs(cards) do
                                if preceding.frame == entry.frame then break end
                                y = y + preceding.frame.Size.Y.Offset + 8
                            end
                            sourcePage.CanvasPosition = Vector2.new(0, math.max(0, y - 4))
                        end)
                    end, index < 10 and __TIMKA_MAIN_S.cyan or __TIMKA_MAIN_S.violet)
                    button.TextWrapped = true
                    button.TextSize = 12
                end
            end
        end
        -- Дополнительный объём фона, без внешних текстур и анимации на каждый кадр.
        for i=1,6 do
            local beam = __TIMKA_MAIN_F.new("Frame", __TIMKA_MAIN_S.neonBackdrop, {
                Name = "PrismTrace_"..i, AnchorPoint = Vector2.new(0.5,0.5),
                Position = UDim2.new((i-1)/5,0,0.5,0), Size = UDim2.new(0,2,1.64,0),
                Rotation = 38, BackgroundColor3 = i%2==0 and __TIMKA_MAIN_S.cyan or __TIMKA_MAIN_S.violet,
                BackgroundTransparency = 0.85, BorderSizePixel = 0, ZIndex=1
            })
            __TIMKA_MAIN_F.new("UIGradient", beam, {Rotation = 90, Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0,1), NumberSequenceKeypoint.new(.35,.8),
                NumberSequenceKeypoint.new(.65,.1), NumberSequenceKeypoint.new(1,1)})})
        end
        for _, page in pairs(__TIMKA_MAIN_S.pages) do
            for _, card in ipairs(page:GetChildren()) do
                if card:IsA("Frame") and card.Name:match("^Card_") then
                    card.BackgroundColor3 = Color3.fromRGB(7,10,40)
                    local strip = card:FindFirstChild("CardNeonAccent")
                    if strip then strip.BackgroundTransparency = 0.18 end
                    -- Узкая фактура в заголовке, исключаем область кнопок.
                    for i=1,2 do
                        local line = __TIMKA_MAIN_F.new("Frame", card, {
                            Name="PrismMark"..i, AnchorPoint=Vector2.new(1,0),
                            Position=UDim2.new(1,-(5+i*5),0,4), Size=UDim2.fromOffset(2,20),
                            Rotation=25, BackgroundColor3=i==2 and __TIMKA_MAIN_S.violet or __TIMKA_MAIN_S.cyan,
                            BackgroundTransparency=.65, BorderSizePixel=0
                        })
                        __TIMKA_MAIN_F.corner(line,1)
                    end
                end
            end
        end
        __TIMKA_MAIN_F.setPage("home")
    end

    do
        local saveCard, inside = __TIMKA_MAIN_F.uiCard("settings", "▣  СОХРАНЕНИЕ НАСТРОЕК", 139)
        extrasAPI.settingsSaveStatus = __TIMKA_MAIN_F.uiStatus(inside,
            extrasAPI.saveMessage or (type(writefile) == "function"
                and "Автосохранение включено" or "Настройки действуют в этом сеансе"), 0)
        __TIMKA_MAIN_F.uiButton(inside, "Повторить сохранение", 42, function() saveSettings(true) end, __TIMKA_MAIN_S.cyan)
    end

    -- The Ultra intro shares the existing menu lifecycle and skips background work until the first opening.
    do
        local function compactButton(parent,text,callback)
            local object=__TIMKA_MAIN_F.new("TextButton",parent,{Text=text,TextColor3=__TIMKA_MAIN_S.C.white,TextSize=12,TextWrapped=true,
                Font=Enum.Font.GothamBold,BackgroundColor3=__TIMKA_MAIN_S.C.panelLight,BorderSizePixel=0,AutoButtonColor=true})
            __TIMKA_MAIN_F.corner(object,8);__TIMKA_MAIN_F.stroke(object,__TIMKA_MAIN_S.cyan,.55,1)
            __TIMKA_MAIN_F.connect(object.Activated,callback)
            return object
        end
        local ui={make=__TIMKA_MAIN_F.new,connect=__TIMKA_MAIN_F.connect,cleanup=__TIMKA_MAIN_F.registerCleanup,tween=__TIMKA_MAIN_F.tween,round=__TIMKA_MAIN_F.corner,
            card=__TIMKA_MAIN_F.uiCard,button=__TIMKA_MAIN_F.uiButton,label=__TIMKA_MAIN_F.uiLabel}
        function ui.inline(parent,text,column,count,callback)
            local object=compactButton(parent,text,callback)
            object.Position=UDim2.new(column/count,2,0,1)
            object.Size=UDim2.new(1/count,-4,0,34)
            return object
        end
        function ui.pair(parent,y,textA,fnA,textB,fnB)
            local a,b=ui.inline(parent,textA,0,2,fnA),ui.inline(parent,textB,1,2,fnB)
            a.Position,b.Position=UDim2.fromOffset(2,y),UDim2.new(.5,2,0,y)
            return a,b
        end
        function ui.input(parent,hint,y)
            local box=__TIMKA_MAIN_F.new("TextBox",parent,{PlaceholderText=hint,ClearTextOnFocus=false,Text="",TextSize=13,
                TextColor3=__TIMKA_MAIN_S.C.white,PlaceholderColor3=__TIMKA_MAIN_S.C.muted,Font=Enum.Font.Gotham,BackgroundColor3=__TIMKA_MAIN_S.C.panelLight,
                Position=UDim2.fromOffset(0,y),Size=UDim2.new(1,0,0,33),BorderSizePixel=0,TextTruncate=Enum.TextTruncate.AtEnd})
            __TIMKA_MAIN_F.corner(box,8);__TIMKA_MAIN_F.stroke(box,__TIMKA_MAIN_S.cyan,.65,1)
            return box
        end
        updateStage("Подключаем ULTRA MAX и Avatar Studio")
        Bundle.ultraUI({core=extrasAPI.ultraCore,profile=extrasAPI.ultraState,ui=ui,extra=extrasAPI,gui=__TIMKA_MAIN_S.gui,player=player,http=HttpService,
            menu=__TIMKA_MAIN_S.menu,header=__TIMKA_MAIN_S.header,body=__TIMKA_MAIN_S.body,openButton=__TIMKA_MAIN_S.openButton,backdrop=__TIMKA_MAIN_S.neonBackdrop,navButtons=__TIMKA_MAIN_S.navButtons,pages=__TIMKA_MAIN_S.pages,
            applyWindow=extrasAPI.ultraWindow,setWindowMode=extrasAPI.ultraMode,setDimensions=extrasAPI.ultraDimensions,
            resetWindow=extrasAPI.ultraResetWindow,navigate=extrasAPI.showMenu,pageName=function(id)
                for _,item in ipairs(navItems) do if item[1]==id then return item[3] end end
                return id
            end,
        })
        extrasAPI.ultraInitialized=true
        __TIMKA_MAIN_F.setPage("ultra")
    end

    -- Самопроверка после создания всех страниц и элементов интерфейса.
    -- Проверяем ссылки и обязательные элементы утверждённого эскиза.
    __TIMKA_MAIN_F.checkInterface = function()
        assert(__TIMKA_MAIN_S.gui and __TIMKA_MAIN_S.gui.Parent == playerGui,
            "Главный ScreenGui не подключён к PlayerGui")
        assert(__TIMKA_MAIN_S.menu and __TIMKA_MAIN_S.menu.Parent == __TIMKA_MAIN_S.gui,
            "Главное окно не создано")
        assert(__TIMKA_MAIN_S.body and __TIMKA_MAIN_S.body.Parent == __TIMKA_MAIN_S.menu,
            "Контейнер главного окна отсутствует")
        assert(__TIMKA_MAIN_S.sidebar and __TIMKA_MAIN_S.sidebar.Parent == __TIMKA_MAIN_S.body,
            "Левая панель навигации отсутствует")
        assert(__TIMKA_MAIN_S.content and __TIMKA_MAIN_S.content.Parent == __TIMKA_MAIN_S.body,
            "Область страниц отсутствует")
        assert(__TIMKA_MAIN_S.pageHost and __TIMKA_MAIN_S.pageHost.Parent == __TIMKA_MAIN_S.content,
            "Контейнер страниц отсутствует")

        local requiredPages = {
            "home", "allfunctions", "character", "camera", "stealth",
            "esp", "visuals", "vizualspp", "priority", "aim", "flight", "protection",
            "spawn", "whitelist", "playerpopup", "themes", "settings", "about"
        }
        for _, pageId in ipairs(requiredPages) do
            local page = __TIMKA_MAIN_S.pages[pageId]
            local nav = __TIMKA_MAIN_S.navButtons[pageId]
            assert(page and page.Parent == __TIMKA_MAIN_S.pageHost,
                "Не создана страница: " .. pageId)
            assert(nav and nav.Parent == __TIMKA_MAIN_S.sidebar,
                "Не создана кнопка навигации: " .. pageId)
        end

        local popup = __TIMKA_MAIN_S.gui:FindFirstChild("TimkaPlayerPopup")
        assert(popup and popup:IsA("Frame"),
            "Мини-меню игрока не создано")
        local dashboard = __TIMKA_MAIN_S.content:FindFirstChild("SketchESPPage")
        assert(dashboard and dashboard:IsA("Frame"),
            "Панель ESP по эскизу не создана")
        local espScroller = dashboard:FindFirstChild("SketchESPScroll")
        assert(espScroller and espScroller:IsA("ScrollingFrame"),
            "Область настроек ESP отсутствует")

        local optionCount, paletteCount = 0, 0
        for _, object in ipairs(dashboard:GetDescendants()) do
            if object.Name:match("^SketchESPOption_") then
                optionCount = optionCount + 1
            elseif object.Name:match("^SketchESPColorSwatch_") then
                paletteCount = paletteCount + 1
            end
        end
        assert(optionCount == 4,
            "В панели ESP должно быть 4 основных переключателя")
        assert(paletteCount == 10,
            "В палитре ESP должно быть 10 цветов")

        local actionTokens = {
            "ФЛИНГ", "ПРИОРИТЕТ", "БЕЛЫЙ СПИСОК", "TP", "ЦВЕТ ESP", "ЕЩЁ"
        }
        local foundActions = {}
        for _, object in ipairs(popup:GetDescendants()) do
            if object:IsA("TextButton") then
                local buttonText = string.upper(object.Text or "")
                for _, token in ipairs(actionTokens) do
                    if string.find(buttonText, token, 1, true) then
                        foundActions[token] = true
                    end
                end
            end
        end
        for _, token in ipairs(actionTokens) do
            assert(foundActions[token],
                "В мини-меню игрока отсутствует действие: " .. token)
        end
        return true
    end

    extrasAPI.reloadDecorations=function()
        if not active then return end
        extrasAPI.profileRefreshPending=false
        extrasAPI.graphics.tier=settings.shaders.quality
        for _,name in ipairs({"reloadInterface","reloadTrail","reloadAura","applyWeather","applySkin","reloadOrb","resetJump",
            "refreshMapParticles","refreshParticles","refreshAuraQuality","refreshLightUI","refreshSkyUI",
            "refreshWeatherUI","refreshTrailUI","refreshAuraUI","refreshFpsUI","colorEditor","refreshShaderUI"}) do
            local callback=extrasAPI[name]
            if callback then callback() end
        end
        if extrasAPI.refreshProfileControls then extrasAPI.refreshProfileControls() end
        extrasAPI.graphics.update()
    end
    if extrasAPI.profileRefreshPending then extrasAPI.reloadDecorations() end
    updateStage("Проверяем главное меню")
    local selfOK, selfErr = pcall(__TIMKA_MAIN_F.checkInterface)
    if not selfOK then
        warn("[TIMKA ULTRA MAX] Проверка необязательных элементов: " .. tostring(selfErr))
    end
    print("ОТ ТИМКИ | NEON EDITION 6.0.1 ULTRA MAX: загрузка завершена")

-- Закрываем xpcall(function() из ЧАСТИ 1.
end, function(message)
    if debug and debug.traceback then
        return debug.traceback(tostring(message), 2)
    end
    return tostring(message)
end)

-- Сообщение загрузки не должно исчезать при ошибке.
if ok then
    if oldGui and oldGui.Parent then
        local oldShutdown = oldGui:FindFirstChild("TimkaShutdown")
        if oldShutdown and oldShutdown:IsA("BindableEvent") then
            pcall(function() oldShutdown:Fire() end)
        end
        if oldGui.Parent then oldGui:Destroy() end
    end
    if bootGui.Parent then bootGui:Destroy() end
else
    if cleanupOnFailure then pcall(cleanupOnFailure) end
    warn("ОТ ТИМКИ | NEON EDITION: " .. tostring(err))
    if bootGui.Parent and bootText.Parent then
        bootText.TextColor3 = Color3.fromRGB(255, 125, 135)
        bootText.Text = "ОШИБКА ЗАПУСКА\n\n"
            .. string.sub(tostring(err), 1, 950)
            .. "\n\nПришли скриншот этой ошибки."
    end
    error("TIMKA: ошибка запуска основного интерфейса: " .. tostring(err), 0)
end
]===========]
local Bundle = {}
local function traceback(message)
    if debug and type(debug.traceback)=="function" then
        return debug.traceback(tostring(message),2)
    end
    return tostring(message)
end
local compiledCount = 0
for index, part in ipairs(sources) do
    if not RunService:IsServer() and index%2 == 1 then
        stage("Модуль "..index.."/"..#sources.." · "..part.name, "Подготовка функций. Ни один модуль не пропускается.")
        task.wait()
    end
    local definition = "return function(Bundle)\n"..part.source.."\nend"
    local safe, scriptFunction, reason = pcall(compiler, definition, "TIMKA_MODULE_"..part.name)
    definition = nil
    if not safe or type(scriptFunction) ~= "function" then
        failure("компиляция "..part.name, reason or scriptFunction)
        return
    end
    local ok, initializer=xpcall(scriptFunction, traceback)
    if not ok or type(initializer) ~= "function" then
        failure("сборка "..part.name, initializer)
        return
    end
    local applied, cause=xpcall(function() initializer(Bundle) end, traceback)
    if not applied then
        failure("инициализация "..part.name, cause)
        return
    end
    if type(Bundle[part.name]) ~= "function" then
        failure("модуль "..part.name, "Не зарегистрирована функция Bundle."..part.name)
        return
    end
    compiledCount += 1
    part.source = nil
end
sources = nil
stage("30/30 модулей готовы", "Все функции зарегистрированы. Компилируем клиентскую часть.")
task.wait()
local code = "return function(Bundle, updateStage)\n"..mainSource.."\nend"
mainSource = nil
local safe, compiled, reason = pcall(compiler, code, "TIMKA_MAIN")
code = nil
if not safe or type(compiled)~="function" then
    failure("компиляция главного меню", reason or compiled)
    return
end
local ok, launch=xpcall(compiled, traceback)
if not ok or type(launch)~="function" then
    failure("создание точки входа", launch)
    return
end
stage("Запускаем TIMKA", "Создаём меню и подключаем системы.")
task.wait()
local started, problem=xpcall(function() launch(Bundle,stage) end, traceback)
if not started then
    failure("запуск основного меню", problem)
    return
end
local mainGui = not RunService:IsServer() and client and client:FindFirstChild("PlayerGui")
local menu = mainGui and mainGui:FindFirstChild("CompactMenu")
if not RunService:IsServer() and not menu then
    failure("интерфейс отсутствует", "Инициализация завершилась, но CompactMenu не появился в PlayerGui. Есть несовместимость с конкретной игрой.")
    return
end
stage("TIMKA ULTRA MAX загружена", "Все 30 модулей + главное меню. Прошло "..math.floor(os.clock()-bootStart).." с.")
if bootScreen then
    task.delay(3,function()
        if bootScreen and bootScreen.Parent then bootScreen:Destroy() end
    end)
end
