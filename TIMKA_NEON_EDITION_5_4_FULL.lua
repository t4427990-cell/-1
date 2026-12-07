-- TIMKA NEON EDITION 5.4 FULL. Исходная архитектура и интерфейс 3.2.
-- Один исходник для LocalScript. Для облачного сохранения та же версия исходника
-- должна запускаться серверным Script в ServerScriptService. При локальном запуске
-- без серверного Script сохраняются исходные клиентские файловые настройки 3.2.
--[[
Сверка 5.4 с приложенным оригиналом 3.2
• Исходные меню, ESP, выбор целей, персонаж, камера, полёт, перемещение,
  защита и игровые действия сохранены. Их серверное поведение определяется игрой.
• Небо, следы, ауры, магия, Jump Circle, HD, оформление тела, Aura Ball,
  темы и управление основным окном сохранены в исходной структуре 3.2.
• Контроллер графики и редактор SHADERS 3.0 заменены полными компонентами 5.2.
  Коллекция включает 24 пресета. Редактор находится на исходной странице визуалов.
• Источник осадков перемещается после обновления камеры каждый кадр.
  Проверка укрытия выполняется с отдельным интервалом 0.3 секунды.
• Сохранение исходных настроек в файл поддержано при наличии исходных файловых API.
  Без них графический профиль остаётся в атрибуте текущего клиентского сеанса.
  Для облачного сохранения нужна серверная копия исходника в ServerScriptService.
  Используется один серверный Script TIMKA и прежний протокол DataStore 5.0.
• Предпросмотр, отмена и поздняя загрузка профиля учитываются при сохранении.
Проверка предоставляемой сборки
Официальный компилятор Luau 0.749 и компилятор внутри Lune приняли полный файл.
В модели проверены запуск клиента и сервера, 120 сочетаний пресета и качества,
2880 расчётов смешивания, 132 кнопки редактора, предпросмотр, сохранение,
смена камеры, два респавна и отключение эффектов с восстановлением графики карты.
Реальный рендер Roblox Studio, поведение игровых действий в сетевой игре,
производительность на телефоне и облачная запись Roblox в этой среде не проверены.
]]
--[[
Исправления 5.4 FULL STABLE относительно 5.3 (9876 строк)
1. Облачный профиль применяется после готовности всех декоративных модулей.
   При позднем ответе сервера обновляются созданные эффекты и их органы управления.
   Локальные изменения и временный предпросмотр сохраняют приоритет по прежним правилам.
2. refreshAuraQuality определена в модуле ауры и обновляет её свет без пересоздания.
3. Размер окна задаёт исходная fitLandscape через единый setWindowSize.
   Изменение за угол, числовые настройки, импорт и загрузка профиля используют этот путь.
4. Дополнительная проверяемая секция interface сохраняет тему, размеры, прозрачность,
   FPS в шапке и настройки мини-меню. Старые облачные профили мигрируют при чтении.
5. FPS Boost уменьшает Rate эмиттеров карты в режимах balance (.55) и max (.12).
   Обычный режим и выгрузка возвращают исходные Rate. Изменения Rate, сделанные картой,
   сохраняются при восстановлении. Enabled эмиттеров остаётся под управлением карты.
   Эмиттеры TIMKA и персонажей исключены из этой оптимизации.
   После первого включения обход карты заменяется обработкой событий добавления/удаления.
   Запись Rate ограничена 32 объектами на кадр.
Подключение сохраняет схему версии 5.3. Обновите клиентскую копию. При использовании
облачного DataStore обновите и единственную серверную копию этим же исходником.
Проверки 5.4 выполнены компилятором Luau и в модели API. Для визуальной оценки,
проверки FPS на устройствах и облачного DataStore необходим запуск Roblox Studio.
]]
local Bundle = {}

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
        return {schemaVersion=50, shaders=shader, visuals=visuals,interface=interface}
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
    local function tuned(id,profile,sceneClock)
        local preset = presets[id]
        local result = {}
        for key,value in pairs(preset) do result[key] = typeof(value) == "table" and table.clone(value) or value end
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
        for _, key in ipairs({"cc","light","atm","bloom","rays","dof","sky"}) do look[key] = group(look[key],other[key],w) end
        for _, key in ipairs({"vignette","shadows","tape","wet","focus","hazeWeight","motion","aurora","moon","water","mono"}) do
            look[key] = blend(look[key] or 0,other[key] or 0,w)
        end
        look.edge = blend(look.edge,other.edge,w)
        look.clock,look.useClock = clockMix(look.clock,other.clock,w),look.useClock or other.useClock
        look.power = total
        return look
    end
    looks.presets,looks.grade,looks.light,looks.fog = presets,grade,light,fog
    looks.bloom,looks.rays,looks.lens,looks.sky,looks.mix,looks.clockMix = bloom,rays,lens,sky,blend,clockMix
    return looks
end

function Bundle.dynamics()
    local dynamics = {}
    local rgb = Color3.fromRGB
    local function smooth(a,b,t)
        local x = math.clamp((t-a)/(b-a),0,1)
        return x*x*(3-2*x)
    end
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
            local day = smooth(-.09,.27,sunY)
            local twilight = (1-smooth(.015,.40,math.abs(sunY)))*smooth(-.23,-.025,sunY)
            local lookState = self.solarTime
            if not lookState then lookState={}; self.solarTime=lookState end
            lookState.sun,lookState.day,lookState.twilight = sunY,day,twilight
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
                exposure = (.32+.19*day)*self.occlusion-.13*day*(1-self.occlusion)+cloud*.37
            else
                self.occlusion = 0
            end
            self.exposureGoal = exposure
            local speed = exposure < self.adapt and 4.3 or 2.1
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
            local day, dusk = time.day,time.twilight
            local mist = weather=="fog" and .38 or (weather=="storm" and .32 or (weather=="heavy" and .18 or (weather=="rain" and .07 or 0)))
            if class == "Lighting" then
                if key == "ExposureCompensation" then
                    return math.clamp(value+profile.exposure*self.adapt+.10*dusk*strength,-3,3)
                elseif key == "Ambient" or key == "OutdoorAmbient" then
                    local target = rgb(91,113,177):Lerp(rgb(183,141,120),dusk):Lerp(rgb(166,186,212),day*.58)
                    return value:Lerp(target,(key=="Ambient" and .24 or .26)*strength)
                elseif key == "ColorShift_Top" then
                    return value:Lerp(rgb(146,164,231):Lerp(rgb(255,166,108),dusk):Lerp(rgb(255,240,217),day*.63),.28*strength)
                elseif key == "Brightness" then
                    return value*(1+(.11*day-.21*(1-day))*strength)
                end
            elseif class == "Atmosphere" then
                if key == "Density" then return math.clamp(value+profile.haze*strength*((1-day)*.033+dusk*.045+mist*.12*weatherPower),0,.76) end
                if key == "Haze" then return math.clamp(value+profile.haze*strength*(dusk*.59+(1-day)*.12+mist*weatherPower),0,7) end
                if key == "Glare" then return value*(1+(.18*dusk-.63*(1-day))*strength) end
                if key == "Color" then
                    return value:Lerp(rgb(116,141,197):Lerp(rgb(250,177,142),dusk):Lerp(rgb(191,222,247),day*.62),
                        .21*strength*profile.haze)
                end
            elseif class == "SunRaysEffect" and key == "Intensity" then
                return value*math.clamp(.12+.88*day+.68*dusk-.52*mist,0,1.30)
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

function Bundle.mapParticles(c)
    local world=c.world
    local registry=c.owned
    local leases=setmetatable({}, {__mode="k"})
    local tracked=setmetatable({}, {__mode="k"})
    local queue,cursor={},1
    local factor=1
    local closed=false
    local function eligible(object)
        if not object:IsA("ParticleEmitter") or registry[object]~=nil or not object:IsDescendantOf(world) then return false end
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
        if object:IsA("ParticleEmitter") then
            tracked[object]=true
            queue[#queue+1]=object
        end
    end
    local initialized=false
    local function refresh()
        if closed then return end
        local mode=c.mode()
        local nextFactor=mode=="max" and .12 or (mode=="balance" and .55 or 1)
        if factor==nextFactor then return end
        factor=nextFactor
        table.clear(queue);cursor=1
        if factor==1 then
            -- Возвращаем принадлежащие менеджеру значения при выключении режима.
            for object in pairs(leases) do release(object) end
        elseif not initialized then
            initialized=true
            -- Один обход при первом включении. Записи в движок ограничены по кадрам.
            for _,object in ipairs(world:GetDescendants()) do append(object) end
        else
            for object in pairs(tracked) do queue[#queue+1]=object end
        end
    end
    c.connect(world.DescendantAdded,function(object)
        if initialized then append(object) end
    end)
    c.connect(world.DescendantRemoving,function(object)
        if tracked[object] or leases[object] then
            release(object)
            tracked[object]=nil
        end
    end)
    c.connect(c.heartbeat,function()
        if closed or cursor>#queue then return end
        for i=cursor,math.min(cursor+31,#queue) do apply(queue[i]) end
        cursor+=32
        if cursor>#queue then table.clear(queue);cursor=1 end
    end)
    c.cleanup(function()
        closed=true
        for object in pairs(leases) do release(object) end
        table.clear(queue);table.clear(tracked);table.clear(leases)
    end)
    c.extras.refreshMapParticles=refresh
    refresh()
end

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
            local controller = {flash=0,tier=5,bypass=false}
            extrasAPI.graphics = controller
            local D = settings.shaders
            local current, owned, tracked = {}, {}, {}
            local running, queued, closed, initialized = nil, false, false, false
            local zeros={vignette=0,edge=rgb(15,18,24),tape=0,wet=0,focus=0,motion=0,
                exposure=0,haze=0,aurora=0,auroraDay=0,moon=0}
            local shown=table.clone(zeros)
            local stable
            local optics=dynamics.new(Workspace,Lighting)
            local clockWriting=false
            local cycleTime, cycleElapsed = nil, 0
            local unflashed, flashOnly, particleTier
            local cameraScope=scope()
            local catalog
            local faces = {SkyboxBk="162001887",SkyboxDn="161998893",SkyboxFt="162001897",
                SkyboxLf="162001904",SkyboxRt="162001919",SkyboxUp="162001926"}
            local neutral = {
                ColorCorrectionEffect=grade(0,0,0,white),
                BloomEffect=bloom(0,24,1.3),
                SunRaysEffect=rays(0,.70),
                DepthOfFieldEffect=lens(0,0,55,34),
                Atmosphere={Density=0,Offset=0,Haze=0,Glare=0,Color=white,Decay=rgb(110,130,165)},
                Sky={StarCount=0,SunAngularSize=11,MoonAngularSize=9,CelestialBodiesShown=true},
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
                    existing.Parent = Lighting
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
                if controller.bypass then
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
                local air = visuals.weatherPower
                local shaderHaze = p and p.hazeWeight > 0
                if shaderHaze or storm or mist or visuals.ambientEnabled then
                    local object = node("Atmosphere",true)
                    if visuals.ambientEnabled then
                        local a = visuals.ambientStrength
                        fogPlan = fog(.12+.22*a,.08,.3+2*a,.08+.16*a,rgb(189,204,245),rgb(105,130,180))
                    end
                    if shaderHaze then
                        blendGroup(fogPlan,p.atm,strength*p.hazeWeight,object)
                    end
                    if storm or mist then
                        fogPlan.Density = math.max(fogPlan.Density or baseValue(object,"Density"),mist and .30+.20*air or .20+.10*air)
                        fogPlan.Haze = math.max(fogPlan.Haze or baseValue(object,"Haze"),mist and 1.5+1.5*air or 1+air)
                        fogPlan.Glare = math.min(fogPlan.Glare or baseValue(object,"Glare"),.12)
                        local dark = mist and rgb(177,192,209) or rgb(105,120,155)
                        fogPlan.Color = (fogPlan.Color or baseValue(object,"Color")):Lerp(dark,mist and .48 or .54)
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
                            WaterColor=mix(baseValue(terrain,"WaterColor"),rgb(30,151,177),power),
                            WaterReflectance=mix(baseValue(terrain,"WaterReflectance"),.52,power),
                            WaterTransparency=mix(baseValue(terrain,"WaterTransparency"),.48,power),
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
            function controller.update(immediate,quick)
                if not active or closed then return end
                local plan,appearance = buildPlan()
                local option=D.enabled and (D.profiles[D.preset] or (D.custom[D.preset] or {}).option)
                local particleQuality=not controller.bypass and option and (option.power>0 or option.mixAmount>0) and controller.quality() or 0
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
            function controller.setFlash(value)
                controller.flash = controller.bypass and 0 or value
                if controller.bypass then return end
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
                if closed or not active then return end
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
                cameraScope:close()
                for class in pairs(current) do forget(class) end
                for object in pairs(tracked) do restore(object) end
            end
            registerCleanup(controller.reset)
        end

end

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
                if option and D.enabled and (option.power>0 or option.mixAmount>0) and D.auto and not controller.bypass then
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

local shaderSchema = Bundle.profile()
local shaderLooks = Bundle.looks()
local shaderDynamics = Bundle.dynamics()
if game:GetService("RunService"):IsServer() then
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
if not player then return end
local playerGui = player:WaitForChild("PlayerGui", 10)
if not playerGui then return end

-- Закрываем предыдущую копию, чтобы не копились события.
local oldGui = playerGui:FindFirstChild("CompactMenu")
if oldGui then
    local oldShutdown = oldGui:FindFirstChild("TimkaShutdown")
    if oldShutdown and oldShutdown:IsA("BindableEvent") then
        oldShutdown:Fire()
    end
    if oldGui.Parent then oldGui:Destroy() end
end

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
        stagedTP = true, tpStep = 20, tpDelay = 0.06, stealthRadius = 120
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
    local function settingsCopy(schema, data)
        local result = {}
        data = type(data) == "table" and data or {}
        for key, fallback in pairs(schema) do
            local value = data[key]
            if type(fallback) == "table" then
                result[key] = settingsCopy(fallback, value)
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
    local function readSettingsFile(path)
        if type(readfile) ~= "function" or type(isfile) ~= "function" then return nil end
        local success, data = pcall(function()
            if not isfile(path) then return nil end
            return HttpService:JSONDecode(readfile(path))
        end)
        if success and type(data) == "table" then return data end
        if not success then warn("TIMKA: ошибка чтения " .. path .. " • " .. tostring(data)) end
    end
    local loadedSettings = readSettingsFile(saveFileName)
        or readSettingsFile(saveFileName .. ".bak") or {}
    if not next(loadedSettings) then
        local session=player:GetAttribute("TimkaStudioVisualSession50")
        if type(session)=="string" and #session<=shaderSchema.maxJsonBytes then
            local valid,data=pcall(HttpService.JSONDecode,HttpService,session)
            if valid and type(data)=="table" then loadedSettings=data end
        end
    end
    local settings = settingsCopy(defaults, loadedSettings)
    if type(loadedSettings.interface)=="table" then
        local valid=shaderSchema.clean(loadedSettings).interface
        for key,value in pairs(valid) do settings[key]=value end
    end
    settings.visuals = settingsCopy(visualDefaults, loadedSettings.visuals)
    if type(loadedSettings.shaders) ~= "table" then
        local migrated = readSettingsFile("timka_shaders_v1.json")
        if not migrated then
            local legacy = player:GetAttribute("TimkaStudioShaderProfile3")
            if type(legacy) == "string" then
                local success, data = pcall(HttpService.JSONDecode, HttpService, legacy)
                if success and type(data) == "table" then migrated = data end
            end
        end
        if migrated then settings.shaders = settingsCopy(defaults.shaders, migrated) end
    end
    settings.schemaVersion = 50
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
    extrasAPI.particleRates = setmetatable({}, {__mode="k"})
    function extrasAPI.particleFactor()
        local quality = visuals.fps == "max" and 0.12 or (visuals.fps == "balance" and 0.55 or 1)
        local graphics=extrasAPI.graphics
        local D=settings.shaders
        if graphics and D.enabled and D.preset~="original" and not graphics.bypass then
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
        if graphics and settings.shaders.enabled and settings.shaders.preset~="original" and not graphics.bypass then
            return math.clamp(graphics.quality()-1,1,3)
        end
        if visuals.fps == "max" then return 1 end
        if visuals.fps == "balance" then return 2 end
        return 3
    end
    local active = true
    local function saveNotice(message)
        extrasAPI.saveMessage = message
        if extrasAPI.shaderSaveStatus and extrasAPI.shaderSaveStatus.Parent then extrasAPI.shaderSaveStatus.Text=message end
        if extrasAPI.settingsSaveStatus and extrasAPI.settingsSaveStatus.Parent then
            extrasAPI.settingsSaveStatus.Text = message
        end
    end
    local saveSettings
    local sendRemote=function() end
    local function scheduleSave(delay)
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
            saveNotice("Настройки действуют в этом сеансе • запись файла недоступна")
            return
        end
        if not immediate then
            scheduleSave(0.7)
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
            saveNotice("Настройки сохранены")
        else
            saveNotice("Ошибка сохранения • изменения ожидают повтора")
            warn("TIMKA: настройки не записаны • " .. tostring(message))
            if active then scheduleSave(3) end
        end
    end

    -- Одно и то же содержимое файла в серверном Script запускает хранилище.
    -- Если серверного Script нет, остаётся файловый механизм исходного проекта.
    do
        local replication=game:GetService("ReplicatedStorage")
        local request=HttpService:GenerateGUID(false)
        local remote,ready,loaded,serial=nil,false,false,0
        local pendingEncoded,sendScheduled=nil,false
        local function flushRemote()
            if not pendingEncoded or not ready or not remote or not remote.Parent then return end
            serial+=1
            remote:FireServer("save",request,serial,pendingEncoded)
            pendingEncoded=nil
        end
        local function interfaceProfile()
            local values={}
            for key in pairs(shaderSchema.interfaceDefaults) do values[key]=settings[key] end
            return values
        end
        local baseline=shaderSchema.clean({schemaVersion=50,shaders=settings.shaders,visuals=settings.visuals,interface=interfaceProfile()})
        local key="TimkaStudioVisualSession50"
        local remoteConnection,childConnection
        local function profile()
            return shaderSchema.clean({schemaVersion=50,shaders=extrasAPI.previewBase or settings.shaders,visuals=settings.visuals,interface=interfaceProfile()})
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
            local merged=shaderSchema.clean(shaderSchema.merge(baseline,profile(),serverProfile))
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
            extrasAPI.profileRefreshPending=true
            if extrasAPI.reloadDecorations then extrasAPI.reloadDecorations() end
            if not shaderSchema.equal(merged,serverProfile) then sendRemote()
            else pendingEncoded=nil end
            saveNotice("Настройки графики загружены")
        end
        local function attach(candidate)
            if remote or candidate.Name~="TimkaShaderSettingsEvent" or not candidate:IsA("RemoteEvent") then return end
            remote=candidate
            remoteConnection=remote.OnClientEvent:Connect(function(action,id,data)
                if not active or id~=request then return end
                if action=="profile" then accept(data)
                elseif action=="inactive" then ready=false
                elseif action=="saved" then saveNotice("Графика сохранена") end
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
    local espEnabled = settings.espEnabled
    local aimEnabled = settings.aimEnabled
    local infJumpEnabled = settings.infJumpEnabled
    local aim360 = settings.aim360
    local autoReturn = settings.autoReturn
    local fovRadius, smoothness = settings.fovRadius, settings.smoothness
    local customSpeed, customJump = settings.customSpeed, settings.customJump
    local customSize = settings.customSize
    local speedChanged = settings.speedOverride or customSpeed ~= 16
    local jumpChanged = settings.jumpOverride or customJump ~= 50
    local sizeChanged = customSize ~= 1
    local spinEnabled, spinSpeed = settings.spinEnabled, settings.spinSpeed
    local hitboxEnabled, hitboxSize = settings.hitboxEnabled, settings.hitboxSize
    local wallbangEnabled = settings.wallbangEnabled
    local antiFlingEnabled = settings.antiFlingEnabled
    local originalHitboxes, savedWallCollisions = {}, {}
    local whiteList, superPriorityTargets = {}, {}
    local savedRoot, marker = nil, nil
    local preAimRotation, returning = nil, false
    local lastManualInput, lastJump = 0, 0
    local cameraTouches = {}
    local preferVisible = settings.preferVisible
    local preferLooking = settings.preferLooking
    local ignoreFriends = settings.ignoreFriends
    local distanceColors, greenFriends = settings.distanceColors, settings.greenFriends
    local gazeESPEnabled, nearDistance = settings.gazeESPEnabled, settings.nearDistance
    local friendCache, friendPending, friendFailures = {}, {}, {}
    local friendStatus, selectedTarget = nil, nil
    local nextTargetScan = 0
    local cyan = Color3.fromRGB(63, 215, 255)
    local violet = Color3.fromRGB(149, 104, 255)
    local farColor = Color3.fromRGB(140, 110, 255)
    local friendColor = Color3.fromRGB(60, 245, 120)
    local espColor = Color3.fromRGB(
        settings.espColor[1], settings.espColor[2], settings.espColor[3]
    )

    extrasAPI.themeElements = setmetatable({}, {__mode="k"})
    extrasAPI.themePalette = {cyan, violet}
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
    local function connect(signal, callback)
        local connection = signal:Connect(callback)
        table.insert(connections, connection)
        return connection
    end
    local function new(className, parent, props)
        local object = Instance.new(className)
        for key, value in pairs(props or {}) do
            object[key] = value
        end
        object.Parent = parent
        extrasAPI.registerThemeObject(object)
        if className == "ParticleEmitter" then extrasAPI.setParticleRate(object, object.Rate) end
        return object
    end
    local function corner(object, radius)
        return new("UICorner", object, {
            CornerRadius = UDim.new(0, radius or 10)
        })
    end
    local function stroke(object, color, transparency, thickness)
        return new("UIStroke", object, {
            Color = color or cyan,
            Transparency = transparency or 0.35,
            Thickness = thickness or 1
        })
    end
    local function gradient(object, colorA, colorB, rotation)
        return new("UIGradient", object, {
            Color = ColorSequence.new(colorA, colorB),
            Rotation = rotation or 45
        })
    end
    local function registerCleanup(callback)
        table.insert(cleanupTasks, callback)
    end
    registerCleanup(extrasAPI.disconnectStorage)
    registerCleanup(function() table.clear(extrasAPI.themeElements) end)
    local function tween(object, time, values, style, direction)
        local animation = TweenService:Create(object, TweenInfo.new(
            time, style or Enum.EasingStyle.Quad,
            direction or Enum.EasingDirection.Out
        ), values)
        animation:Play()
        return animation
    end

    local gui = new("ScreenGui", playerGui, {
        Name = "CompactMenu", ResetOnSpawn = false,
        IgnoreGuiInset = false, DisplayOrder = 50,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    })
    local shutdown = new("BindableEvent", gui, {Name = "TimkaShutdown"})
    local function cleanup()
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
        if marker then marker:Destroy() end
        if gui.Parent then gui:Destroy() end
    end
    cleanupOnFailure = cleanup
    connect(shutdown.Event, cleanup)
    connect(gui.Destroying, cleanup)

    -- Дизайн: тёмное стекло + цианово-фиолетовый неон.
    -- Единая палитра всех страниц: фон насыщенный, текст контрастный.
    local C = {
        base = Color3.fromRGB(3, 5, 22),
        panel = Color3.fromRGB(9, 11, 39),
        panelLight = Color3.fromRGB(20, 18, 64),
        muted = Color3.fromRGB(187, 201, 244),
        white = Color3.fromRGB(251, 251, 255),
        green = Color3.fromRGB(61, 240, 160),
        red = Color3.fromRGB(247, 70, 125)
    }
    local openButton = new("TextButton", gui, {
        Name = "TimkaOpenButton",
        Size = UDim2.fromOffset(130, 39),
        Position = UDim2.fromOffset(12, 12),
        BackgroundColor3 = C.base,
        Text = "◆  ОТ ТИМКИ",
        TextColor3 = C.white,
        Font = Enum.Font.GothamBold,
        TextSize = 14, AutoButtonColor = false,
        ZIndex = 20
    })
    corner(openButton, 19)
    stroke(openButton, cyan, 0.04, 2)
    -- Не используем UIGradient на текстовой кнопке: иначе тускнеют буквы.
    openButton.BackgroundColor3 = C.panel
    openButton.TextColor3 = C.white
    openButton.TextStrokeTransparency = 0.72


    -- ===== ЧАСТЬ 2: NEON LANDSCAPE UI =====

    -- CanvasGroup + UIGradient затемнял всё окно вместе с текстом.
    -- Обычный Frame исключает групповое умножение цвета потомков.
    local menu = new("Frame", gui, {
        Name = "NeonMainWindow",
        Size = UDim2.fromOffset(760, 330),
        Position = UDim2.fromOffset(20, 15),
        BackgroundColor3 = C.base,
        BackgroundTransparency = math.clamp(tonumber(settings.menuTransparency) or 0, 0, 0.30),
        BorderSizePixel = 0,
        Visible = false,
        Active = true,
        ClipsDescendants = false,
        ZIndex = 3
    })
    corner(menu, 19)
    local menuStroke = stroke(menu, cyan, 0.012, 3.0)
    local menuScale = new("UIScale", menu, {Scale = 0.92})

    -- Слой неонового фона делаем ОТДЕЛЬНО от текста.
    -- Градиент на Frame не окрашивает вложенные UI других слоёв.
    local neonBackdrop = new("Frame", menu, {
        Name = "TimkaNeonBackdrop", Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = C.base, BorderSizePixel = 0, ZIndex = 1,
        ClipsDescendants = true
    })
    corner(neonBackdrop, 19)
    gradient(neonBackdrop, Color3.fromRGB(2, 6, 28),
        Color3.fromRGB(31, 5, 67), 25)
    -- Имитация светящихся диагональных полос (без внешних assets).
    for i = 1, 8 do
        local x = 0.07 + (i - 1) * 0.135
        local streak = new("Frame", neonBackdrop, {
            Name = "EnergyStreak" .. i,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(x, 0, 0.56, 0),
            Size = UDim2.new(0, i % 3 == 0 and 4 or 2, 1.65, 0),
            Rotation = 32,
            BackgroundColor3 = i % 2 == 0 and cyan or violet,
            BackgroundTransparency = i % 3 == 0 and 0.81 or 0.94,
            BorderSizePixel = 0, ZIndex = 1
        })
        new("UIGradient", streak, {
            Rotation = 90, Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.44, 0.03),
                NumberSequenceKeypoint.new(1, 1)
            })
        })
    end
    -- Два тонких светящихся контура вокруг окна.
    local rim = new("Frame", menu, {
        Name = "NeonInnerRim", BackgroundTransparency = 1,
        Position = UDim2.fromOffset(3, 3),
        Size = UDim2.new(1, -6, 1, -6), ZIndex = 2
    })
    corner(rim, 16)
    stroke(rim, violet, 0.45, 1)
    local halo = new("Frame", menu, {
        Name = "NeonOuterGlow", BackgroundTransparency = 1,
        Position = UDim2.fromOffset(-1, -1),
        Size = UDim2.new(1, 2, 1, 2), ZIndex = 2
    })
    corner(halo, 20)
    stroke(halo, Color3.fromRGB(207, 53, 255), 0.72, 6)

    -- Верхняя неоновая шапка.
    local header = new("Frame", menu, {
        Name = "Header",
        Size = UDim2.new(1, 0, 0, 64),
        BackgroundColor3 = Color3.fromRGB(6, 6, 30),
        BorderSizePixel = 0,
        ZIndex = 5
    })
    gradient(header, Color3.fromRGB(5, 16, 51),
        Color3.fromRGB(58, 5, 81), 12)

    local headerLine = new("Frame", header, {
        Size = UDim2.new(1, 0, 0, 2),
        Position = UDim2.new(0, 0, 1, -2),
        BackgroundColor3 = cyan,
        BorderSizePixel = 0
    })
    gradient(headerLine, cyan, violet, 0)

    local headerEmblem = new("TextLabel", header, {
        Name = "NeonEmblem", Position = UDim2.fromOffset(12, 8),
        Size = UDim2.fromOffset(43, 43), BackgroundColor3 = C.base,
        Text = "◆", TextColor3 = cyan, TextSize = 29,
        TextStrokeColor3 = violet, TextStrokeTransparency = 0.18,
        Font = Enum.Font.GothamBold, ZIndex = 7
    })
    corner(headerEmblem, 12)
    stroke(headerEmblem, cyan, 0.02, 2)
    local dragArea = new("TextLabel", header, {
        Name = "DragArea",
        Size = UDim2.new(1, -274, 1, 0),
        Position = UDim2.fromOffset(65, 0),
        BackgroundTransparency = 1,
        Text = "♛  ОТ ТИМКИ   |   NEON EDITION 3.2",
        TextColor3 = C.white,
        TextSize = 16,
        TextStrokeColor3 = Color3.fromRGB(43, 14, 79),
        TextStrokeTransparency = 0.6,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        Active = true, ZIndex = 8
    })

    extrasAPI.fpsLabel = new("TextLabel", header, {
        Name = "TimkaHeaderFPS",
        Size = UDim2.fromOffset(94, 31),
        Position = UDim2.new(1, -193, 0, 13),
        BackgroundColor3 = C.panelLight,
        Text = "-- FPS", TextColor3 = C.green,
        TextSize = 12, Font = Enum.Font.GothamBold,
        ZIndex = 6, BorderSizePixel = 0
    })
    corner(extrasAPI.fpsLabel, 8)
    local minimizeButton = new("TextButton", header, {
        Size = UDim2.fromOffset(36, 32),
        Position = UDim2.new(1, -87, 0, 12),
        BackgroundColor3 = C.panelLight,
        Text = "−",
        TextColor3 = cyan,
        TextSize = 24,
        Font = Enum.Font.GothamBold
    })
    corner(minimizeButton, 8)
    stroke(minimizeButton, violet, 0.3)

    local closeButton = new("TextButton", header, {
        Size = UDim2.fromOffset(36, 32),
        Position = UDim2.new(1, -44, 0, 12),
        BackgroundColor3 = Color3.fromRGB(68, 30, 69),
        Text = "×",
        TextColor3 = C.white,
        TextSize = 24,
        Font = Enum.Font.GothamBold
    })
    corner(closeButton, 8)
    stroke(closeButton, violet, 0.2)

    local body = new("Frame", menu, {
        Position = UDim2.fromOffset(9, 88),
        Size = UDim2.new(1, -18, 1, -100),
        BackgroundTransparency = 1
    })

    -- Боковые вкладки прокручиваются независимо.
    local sidebar = new("ScrollingFrame", body, {
        Name = "Navigation",
        Size = UDim2.new(0, 235, 1, 0),
        BackgroundColor3 = Color3.fromRGB(7, 7, 35),
        BackgroundTransparency = 0.025,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = violet,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.fromOffset(0, 0),
        ScrollingDirection = Enum.ScrollingDirection.Y
    })
    corner(sidebar, 12)
    stroke(sidebar, violet, 0.25, 1.6)

    new("UIListLayout", sidebar, {
        Padding = UDim.new(0, 7),
        SortOrder = Enum.SortOrder.LayoutOrder
    })
    new("UIPadding", sidebar, {
        PaddingTop = UDim.new(0, 7),
        PaddingBottom = UDim.new(0, 7),
        PaddingLeft = UDim.new(0, 6),
        PaddingRight = UDim.new(0, 7)
    })

    local content = new("Frame", body, {
        Name = "Content",
        Position = UDim2.fromOffset(245, 0),
        Size = UDim2.new(1, -245, 1, 0),
        BackgroundTransparency = 1,
        ClipsDescendants = true
    })

    local contentTitle = new("TextLabel", content, {
        Size = UDim2.new(1, 0, 0, 31),
        BackgroundTransparency = 1,
        Text = "ГЛАВНАЯ",
        TextColor3 = C.white,
        TextSize = 19,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    })

    local pageHost = new("CanvasGroup", content, {
        GroupTransparency = 0,
        Position = UDim2.fromOffset(0, 36),
        Size = UDim2.new(1, 0, 1, -36),
        BackgroundTransparency = 1,
        ClipsDescendants = true
    })

    local pages, navButtons = {}, {}
    local currentPage = nil

    local function makePage(id)
        local page = new("ScrollingFrame", pageHost, {
            Name = "Page_" .. id,
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Visible = false,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = cyan,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.fromOffset(0, 0),
            ScrollingDirection = Enum.ScrollingDirection.Y
        })
        new("UIListLayout", page, {
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
        new("UIPadding", page, {
            PaddingTop = UDim.new(0, 4),
            PaddingBottom = UDim.new(0, 12),
            PaddingLeft = UDim.new(0, 2),
            PaddingRight = UDim.new(0, 8)
        })
        pages[id] = page
        return page
    end

    local navItems = {
        {"home", "⌂  Главная", "ГЛАВНАЯ"},
        {"esp", "⊕  ESP", "ESP"},
        {"visuals", "◉  Визуалы+", "ВИЗУАЛЫ+"},
        {"priority", "♙  Игроки", "ИГРОКИ"},
        {"aim", "◎  Aimbot", "AIMBOT"},
        {"flight", "✈  Полёт", "ПОЛЁТ"},
        {"themes", "◈  Темы", "ТЕМЫ"},
        {"settings", "⚙  Настройки", "НАСТРОЙКИ"},
        {"about", "ⓘ  О скрипте", "О СКРИПТЕ"}
    }
    local function setPage(id)
        if not pages[id] then return end
        currentPage = id
        for pageId, page in pairs(pages) do
            page.Visible = pageId == id
        end
        for pageId, object in pairs(navButtons) do
            local chosen = pageId == id
            object.BackgroundColor3 = chosen
                and Color3.fromRGB(83, 21, 141) or C.panel
            object.TextColor3 = chosen and C.white or C.muted
            local outline = object:FindFirstChildOfClass("UIStroke")
            if outline then
                outline.Color = chosen and Color3.fromRGB(255, 65, 229) or violet
                outline.Thickness = chosen and 2 or 1
                outline.Transparency = chosen and 0.05 or 0.6
            end
        end
        for _, item in ipairs(navItems) do
            if item[1] == id then
                contentTitle.Text = item[3]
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
        makePage(hiddenPageId)
    end

    for index, item in ipairs(navItems) do
        makePage(item[1])
        local nav = new("TextButton", sidebar, {
            Name = "Nav_" .. item[1],
            Size = UDim2.new(1, 0, 0, 41),
            BackgroundColor3 = C.panel,
            BorderSizePixel = 0,
            Text = item[2],
            TextColor3 = C.white,
            TextSize = 12,
            TextWrapped = true,
            Font = Enum.Font.GothamBold,
            TextXAlignment = Enum.TextXAlignment.Left,
            LayoutOrder = index,
            AutoButtonColor = false
        })
        corner(nav, 10)
        stroke(nav, violet, 0.62, 1)
        navButtons[item[1]] = nav
        connect(nav.Activated, function()
            setPage(item[1])
        end)
    end
    setPage("home")


    -- ===== ЧАСТЬ 3: NEON UI COMPONENTS =====
    -- Общие элементы для всех вкладок.

    local uiOrder = {}
    local function nextOrder(pageId)
        uiOrder[pageId] = (uiOrder[pageId] or 0) + 1
        return uiOrder[pageId]
    end

    local function uiCard(pageId, titleText, height)
        local page = pages[pageId]
        assert(page, "Unknown page: " .. tostring(pageId))

        local frame = new("Frame", page, {
            Name = "Card_" .. tostring(nextOrder(pageId)),
            Size = UDim2.new(1, -4, 0, height or 110),
            BackgroundColor3 = Color3.fromRGB(8, 9, 36),
            BackgroundTransparency = 0.025,
            BorderSizePixel = 0,
            LayoutOrder = uiOrder[pageId],
            ClipsDescendants = true
        })
        corner(frame, 12)
        stroke(frame, Color3.fromRGB(126, 79, 255), 0.17, 1.55)
        local topGlow = new("Frame", frame, {
            Name = "CardNeonAccent", Position = UDim2.fromOffset(10, 30),
            Size = UDim2.new(1, -20, 0, 1),
            BackgroundColor3 = cyan, BackgroundTransparency = 0.4,
            BorderSizePixel = 0
        })
        gradient(topGlow, cyan, Color3.fromRGB(245, 40, 240), 0)

        local titleLabel = new("TextLabel", frame, {
            Position = UDim2.fromOffset(12, 6),
            Size = UDim2.new(1, -24, 0, 24),
            BackgroundTransparency = 1,
            Text = titleText,
            TextColor3 = Color3.fromRGB(106, 231, 255),
            TextSize = 14,
            Font = Enum.Font.GothamBold,
            TextXAlignment = Enum.TextXAlignment.Left
        })

        local inside = new("Frame", frame, {
            Position = UDim2.fromOffset(10, 33),
            Size = UDim2.new(1, -20, 1, -40),
            BackgroundTransparency = 1
        })
        return frame, inside, titleLabel
    end

    local function uiRow(parent, y, height)
        return new("Frame", parent, {
            Position = UDim2.fromOffset(0, y),
            Size = UDim2.new(1, 0, 0, height or 34),
            BackgroundTransparency = 1,
            BorderSizePixel = 0
        })
    end

    local function uiLabel(parent, textValue, y, height)
        return new("TextLabel", parent, {
            Position = UDim2.fromOffset(5, y),
            Size = UDim2.new(1, -10, 0, height or 24),
            BackgroundTransparency = 1,
            Text = textValue,
            TextColor3 = C.muted,
            TextSize = 12,
            TextWrapped = true,
            Font = Enum.Font.Gotham,
            TextXAlignment = Enum.TextXAlignment.Left
        })
    end

    local function uiButton(parent, textValue, y, callback, color)
        local object = new("TextButton", parent, {
            Position = UDim2.fromOffset(0, y),
            Size = UDim2.new(1, 0, 0, 34),
            BackgroundColor3 = C.panelLight,
            BorderSizePixel = 0,
            Text = textValue,
            TextColor3 = C.white,
            TextSize = 13,
            Font = Enum.Font.GothamBold,
            AutoButtonColor = false
        })
        corner(object, 9)
        local outline = stroke(object, color or violet, 0.22, 1.2)
        connect(object.Activated, function()
            tween(object, 0.08, {
                BackgroundColor3 = color or cyan
            })
            task.delay(0.12, function()
                if active and object.Parent then
                    tween(object, 0.18, {
                        BackgroundColor3 = extrasAPI.buttonBase and extrasAPI.buttonBase[object]
                            and extrasAPI.buttonBase[object]() or C.panelLight
                    })
                end
            end)
            if callback then callback() end
        end)
        return object, outline
    end

    Bundle.profileControls({extras=extrasAPI,settings=settings,cleanup=registerCleanup})
    local function uiToggle(parent, textValue, y, initial, callback)
        local holder = uiRow(parent, y, 34)
        holder.BackgroundColor3 = Color3.fromRGB(11, 13, 47)
        holder.BackgroundTransparency = 0.08
        corner(holder, 10)
        stroke(holder, Color3.fromRGB(102, 85, 226), 0.34, 1.25)
        local caption = new("TextLabel", holder, {
            Position = UDim2.fromOffset(10, 0),
            Size = UDim2.new(1, -76, 1, 0),
            BackgroundTransparency = 1,
            Text = textValue,
            TextColor3 = C.white,
            TextSize = 12,
            TextWrapped = true,
            Font = Enum.Font.Gotham,
            TextXAlignment = Enum.TextXAlignment.Left
        })

        local state = initial == true
        local track = new("TextButton", holder, {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -8, 0.5, 0),
            Size = UDim2.fromOffset(46, 24),
            BackgroundColor3 = C.panelLight,
            Text = "",
            AutoButtonColor = false
        })
        corner(track, 12)
        local dot = new("Frame", track, {
            Size = UDim2.fromOffset(18, 18),
            Position = UDim2.fromOffset(3, 3),
            BackgroundColor3 = C.muted,
            BorderSizePixel = 0
        })
        corner(dot, 9)

        local function render(animated)
            local trackColor = state and Color3.fromRGB(170, 38, 229)
                or C.panelLight
            local dotColor = state and C.white or C.muted
            local dotPos = UDim2.fromOffset(state and 25 or 3, 3)
            if animated then
                tween(track, 0.18, {BackgroundColor3 = trackColor})
                tween(dot, 0.18, {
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

        connect(track.Activated, function()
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

    local function uiStepper(parent, textValue, y, initial,
        minimum, maximum, step, decimals, callback)

        local value = initial
        local holder = uiRow(parent, y, 38)
        holder.BackgroundColor3 = Color3.fromRGB(14, 24, 54)
        holder.BackgroundTransparency = 0.10
        corner(holder, 9)
        stroke(holder, Color3.fromRGB(76, 70, 167), 0.62)
        local caption = new("TextLabel", holder, {
            Position = UDim2.fromOffset(10, 0),
            Size = UDim2.new(1, -138, 1, 0),
            BackgroundTransparency = 1,
            TextColor3 = C.white,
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
            local object = new("TextButton", holder, {
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -((2 - index) * 51), 0.5, 0),
                Size = UDim2.fromOffset(43, 30),
                BackgroundColor3 = C.panelLight,
                Text = direction < 0 and "−" or "+",
                TextColor3 = cyan,
                TextSize = 20,
                Font = Enum.Font.GothamBold,
                AutoButtonColor = false
            })
            corner(object, 8)
            stroke(object, violet, 0.55)

            connect(object.Activated, function()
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

    local function uiSeparator(parent, y)
        return new("Frame", parent, {
            Position = UDim2.fromOffset(0, y),
            Size = UDim2.new(1, 0, 0, 1),
            BackgroundColor3 = violet,
            BackgroundTransparency = 0.72,
            BorderSizePixel = 0
        })
    end

    local function uiStatus(parent, textValue, y)
        return new("TextLabel", parent, {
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
    local homeCard, homeInside = uiCard(
        "home", "◆  ОТ ТИМКИ | NEON EDITION", 232
    )
    uiLabel(homeInside,
        "Мобильное меню для горизонтального экрана", 0, 24)
    uiLabel(homeInside,
        "Выбери раздел слева или открой его здесь.", 25, 24)
    uiSeparator(homeInside, 53)

    local homeStatus = uiStatus(
        homeInside, "Система готова к настройке", 61
    )
    status = function(message)
        if not active then return end
        if homeStatus and homeStatus.Parent then
            homeStatus.Text = tostring(message)
        end
    end

    local quickESP = uiButton(
        homeInside, "◉  Открыть ESP", 96,
        function() setPage("esp") end, cyan
    )
    quickESP.Size = UDim2.new(0.49, 0, 0, 34)

    local quickVisuals = uiButton(
        homeInside, "✧  ВИЗУАЛЫ+", 96,
        function() setPage("visuals") end, violet
    )
    quickVisuals.Position = UDim2.new(0.51, 0, 0, 96)
    quickVisuals.Size = UDim2.new(0.49, 0, 0, 34)

    local quickAim = uiButton(
        homeInside, "⊕  AIMBOT", 140,
        function() setPage("aim") end, violet
    )
    quickAim.Size = UDim2.new(0.49, 0, 0, 34)

    local quickCharacter = uiButton(
        homeInside, "♟  ПЕРСОНАЖ", 140,
        function() setPage("character") end, cyan
    )
    quickCharacter.Position = UDim2.new(0.51, 0, 0, 140)
    quickCharacter.Size = UDim2.new(0.49, 0, 0, 34)

    -- ===== ТОЧКА ВОЗРОЖДЕНИЯ =====
    local spawnCard, spawnInside = uiCard(
        "spawn", "◇  СОХРАНЕНИЕ ПОЗИЦИИ", 259
    )
    local pointStatus = uiStatus(
        spawnInside, "Точка пока не сохранена", 0
    )

    local function returnToPoint(character)
        if not savedRoot then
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
            local started = extrasAPI.stagedMove(savedRoot.Position, function(success, message)
                pointStatus.Text = message
                status(message)
            end)
            return started, started and "Поэтапный возврат начат" or "Возврат недоступен"
        end
        local success = pcall(function()
            local offset = root.CFrame:ToObjectSpace(
                character:GetPivot()
            )
            character:PivotTo(savedRoot * offset)
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
        end)
        if success then
            return true, "Возврат к точке выполнен"
        end
        return false, "Не удалось переместиться"
    end

    local function savePoint()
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

        savedRoot = root.CFrame
        if marker then marker:Destroy(); marker = nil end
        marker = new("Part", Workspace, {
            Name = "TimkaSavedPoint",
            Shape = Enum.PartType.Cylinder,
            Size = Vector3.new(0.08, 3, 3),
            Anchored = true,
            CanCollide = false,
            CanTouch = false,
            CanQuery = false,
            Material = Enum.Material.Neon,
            Color = cyan,
            Transparency = 0.35,
            CFrame = CFrame.new(
                root.Position - Vector3.new(
                    0, hum.HipHeight + root.Size.Y * 0.5 - 0.04, 0
                )
            ) * CFrame.Angles(0, 0, math.rad(90))
        })
        local p = savedRoot.Position
        pointStatus.Text = string.format(
            "Сохранено: %.1f / %.1f / %.1f", p.X, p.Y, p.Z
        )
        status("Точка возрождения сохранена")
    end

    local savePointBtn = uiButton(
        spawnInside, "◇  Сохранить точку здесь", 38, savePoint, cyan
    )
    savePointBtn.Size = UDim2.new(0.49, 0, 0, 34)

    local returnPointBtn = uiButton(
        spawnInside, "➤  Вернуться к точке", 38,
        function()
            local success, message = returnToPoint(player.Character)
            pointStatus.Text = message
            status(message)
        end, violet
    )
    returnPointBtn.Position = UDim2.new(0.51, 0, 0, 38)
    returnPointBtn.Size = UDim2.new(0.49, 0, 0, 34)

    uiToggle(spawnInside,
        "Автовозврат после смерти", 87,
        autoReturn, function(value)
            autoReturn = value
            settings.autoReturn = value
            saveSettings()
            if value and not savedRoot then
                pointStatus.Text = "Сначала сохрани точку!"
            end
        end
    )

    uiButton(spawnInside,
        "Респавн персонажа", 131, function()
            local character = player.Character
            local hum = character and character:FindFirstChildOfClass(
                "Humanoid"
            )
            if hum and hum.Health > 0 then
                hum.Health = 0
                status("Запрошен респавн")
            end
        end, violet
    )

    uiButton(spawnInside,
        "Удалить сохранённую точку", 173, function()
            savedRoot = nil
            if marker then marker:Destroy(); marker = nil end
            pointStatus.Text = "Точка не сохранена"
            status("Точка удалена")
        end, C.red
    )

    -- ===== ПЕРСОНАЖ =====
    local function applyStats()
        local character = player.Character
        local hum = character and character:FindFirstChildOfClass(
            "Humanoid"
        )
        if not hum or hum.Health <= 0 then return end
        if speedChanged and math.abs(hum.WalkSpeed - customSpeed) > 0.01 then
            hum.WalkSpeed = customSpeed
        end
        if jumpChanged then
            if not hum.UseJumpPower then hum.UseJumpPower = true end
            if math.abs(hum.JumpPower - customJump) > 0.01 then
                hum.JumpPower = customJump
            end
        end
    end

    extrasAPI.repairStats = applyStats

    local scaleNames = {
        "BodyHeightScale", "BodyWidthScale",
        "BodyDepthScale", "HeadScale"
    }
    local function applySize()
        if not sizeChanged then return end
        local character = player.Character
        local hum = character and character:FindFirstChildOfClass(
            "Humanoid"
        )
        if not hum then return end
        for _, name in ipairs(scaleNames) do
            local value = hum:FindFirstChild(name)
            if value and value:IsA("NumberValue") then
                value.Value = customSize
            end
        end
    end

    local charCard, charInside = uiCard(
        "character", "♟  НАСТРОЙКИ ПЕРСОНАЖА", 252
    )
    uiStepper(charInside,
        "Скорость", 0, customSpeed, 16, 200, 5, 0,
        function(value)
            customSpeed = value
            speedChanged = value ~= 16
            settings.speedOverride = speedChanged
            settings.customSpeed = value
            if not speedChanged then
                local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum.WalkSpeed = value end
            end
            applyStats()
            saveSettings()
        end
    )
    uiStepper(charInside,
        "Сила прыжка", 43, customJump, 50, 300, 10, 0,
        function(value)
            customJump = value
            jumpChanged = value ~= 50
            settings.jumpOverride = jumpChanged
            settings.customJump = value
            if not jumpChanged then
                local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum.UseJumpPower = true; hum.JumpPower = value end
            end
            applyStats()
            saveSettings()
        end
    )
    uiStepper(charInside,
        "Размер R15", 86, customSize, 0.5, 3, 0.1, 1,
        function(value)
            customSize = value
            sizeChanged = true
            settings.customSize = value
            applySize()
            saveSettings()
        end
    )

    uiSeparator(charInside, 132)
    uiToggle(charInside,
        "Бесконечный прыжок", 144, infJumpEnabled,
        function(value)
            infJumpEnabled = value
            settings.infJumpEnabled = value
            saveSettings()
        end
    )
    uiButton(charInside, "Применить настройки", 183, function()
        applyStats()
        applySize()
        status("Параметры персонажа применены")
    end, cyan)

    connect(UIS.JumpRequest, function()
        if not active or not infJumpEnabled then return end
        if UIS:GetFocusedTextBox() then return end
        if os.clock() - lastJump < 0.12 then return end
        local character = player.Character
        local hum = character and character:FindFirstChildOfClass(
            "Humanoid"
        )
        if hum and hum.Health > 0 and not hum.Sit then
            lastJump = os.clock()
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end)

    connect(player.CharacterAdded, function(character)
        task.spawn(function()
            local root = character:WaitForChild("HumanoidRootPart", 10)
            local hum = character:WaitForChild("Humanoid", 10)
            if not active or not root or not hum then return end
            task.wait(0.8)
            if not active or player.Character ~= character then return end
            applyStats()
            applySize()
            if autoReturn and savedRoot then
                task.wait(0.2)
                if not active or not autoReturn then return end
                if player.Character ~= character then return end
                local _, message = returnToPoint(character)
                pointStatus.Text = message
            end
        end)
    end)
    task.defer(function()
        if active then applyStats(); applySize() end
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

    local function espVisible(origin, destination, targetChar)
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

    local function clearESP(other)
        local highlight = highlights[other]
        if highlight then
            highlights[other] = nil
            pcall(function() highlight:Destroy() end)
        end
    end

    local function updateESP()
        if not active or not espEnabled then return end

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
                clearESP(other)
            else
                local targetRoot = targetChar:FindFirstChild(
                    "HumanoidRootPart"
                )
                local targetHead = targetChar:FindFirstChild(
                    "Head"
                ) or targetRoot

                local color = espColor
                local friend = friendCache[other] == true

                if gazeESPEnabled and myHead and targetHead then
                    local direction = myHead.Position
                        - targetHead.Position
                    local looking = false

                    if direction.Magnitude > 0.001 then
                        local dot = targetHead.CFrame.LookVector:Dot(
                            direction.Unit
                        )
                        looking = dot >= gazeThreshold
                    end

                    local canSee = espVisible(
                        targetHead.Position,
                        myHead.Position,
                        myChar or targetChar
                    )
                    color = looking and canSee
                        and Color3.fromRGB(255, 55, 75)
                        or Color3.fromRGB(30, 150, 255)

                elseif greenFriends and friend then
                    color = friendColor

                elseif distanceColors and myRoot and targetRoot then
                    local distance = (
                        myRoot.Position - targetRoot.Position
                    ).Magnitude
                    if distance > nearDistance then
                        color = farColor
                    end
                end

                highlight.FillColor = color
                highlight.OutlineColor = color
                highlight.Enabled = settings.espHighlight == true
            end
        end
    end

    local function addESP(other, character)
        clearESP(other)
        if not active or not espEnabled then return end
        if other == player or not character then return end

        local highlight = new("Highlight", character, {
            Name = "TimkaESP",
            Adornee = character,
            FillColor = espColor,
            OutlineColor = espColor,
            FillTransparency = 0.5,
            OutlineTransparency = 0.05,
            Enabled = settings.espHighlight == true,
            DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        })
        highlights[other] = highlight
    end

    local function refreshAllESP()
        for _, other in ipairs(Players:GetPlayers()) do
            if other ~= player then
                if espEnabled then
                    if not highlights[other]
                        or not highlights[other].Parent then
                        addESP(other, other.Character)
                    end
                else
                    clearESP(other)
                end
            end
        end
        updateESP()
    end

    local function checkFriend(other)
        if other == player or friendPending[other] then return end
        friendPending[other] = true
        task.spawn(function()
            for attempt = 1, 3 do
                if not active or other.Parent ~= Players then break end
                local success, result = pcall(function()
                    return player:IsFriendsWithAsync(other.UserId)
                end)
                if not active or other.Parent ~= Players then break end
                if success and type(result) == "boolean" then
                    friendCache[other] = result
                    friendFailures[other] = nil
                    friendPending[other] = nil
                    updateESP()
                    nextTargetScan = 0
                    return
                end
                if attempt < 3 then task.wait(2) end
            end
            friendPending[other] = nil
            if active and other.Parent == Players then
                friendFailures[other] = true
            end
        end)
    end

    local function watchESPPlayer(other)
        if other == player or playerConnections[other] then return end
        playerConnections[other] = {
            other.CharacterAdded:Connect(function(character)
                addESP(other, character)
            end),
            other.CharacterRemoving:Connect(function()
                clearESP(other)
            end)
        }
        checkFriend(other)
        addESP(other, other.Character)
    end

    connect(Players.PlayerAdded, watchESPPlayer)
    connect(Players.PlayerRemoving, function(other)
        clearESP(other)
        for _, connection in ipairs(
            playerConnections[other] or {}
        ) do
            connection:Disconnect()
        end
        playerConnections[other] = nil
        friendCache[other] = nil
        friendPending[other] = nil
        friendFailures[other] = nil
        nextTargetScan = 0
    end)

    for _, other in ipairs(Players:GetPlayers()) do
        watchESPPlayer(other)
    end

    connect(RunService.Heartbeat, function(dt)
        if not active then return end
        espTimer = espTimer + dt
        if espTimer >= 0.15 then
            espTimer = 0
            updateESP()
        end
    end)

    extrasAPI.setESPEnabled = function(value)
        espEnabled = value == true
        settings.espEnabled = espEnabled
        refreshAllESP()
        saveSettings()
    end
    extrasAPI.refreshESP = refreshAllESP

    -- ===== ESP MENU =====
    local espCard, espInside = uiCard(
        "esp", "◉  ПОДСВЕТКА ИГРОКОВ", 285
    )

    uiToggle(espInside, "Включить ESP", 0,
        espEnabled, function(value)
            espEnabled = value
            settings.espEnabled = value
            refreshAllESP()
            saveSettings()
        end)

    uiToggle(espInside, "Смотрит на меня", 37,
        gazeESPEnabled, function(value)
            gazeESPEnabled = value
            settings.gazeESPEnabled = value
            updateESP()
            saveSettings()
        end)

    uiToggle(espInside, "Цвет по расстоянию", 74,
        distanceColors, function(value)
            distanceColors = value
            settings.distanceColors = value
            updateESP()
            saveSettings()
        end)

    uiToggle(espInside, "Друзья зелёным", 111,
        greenFriends, function(value)
            greenFriends = value
            settings.greenFriends = value
            updateESP()
            saveSettings()
        end)

    uiStepper(espInside, "Близко (studs)", 148,
        nearDistance, 10, 300, 10, 0, function(value)
            nearDistance = value
            settings.nearDistance = value
            updateESP()
            saveSettings()
        end)

    uiButton(espInside, "Обновить игроков", 194,
        function()
            refreshAllESP()
            for _, other in ipairs(Players:GetPlayers()) do
                if other ~= player then checkFriend(other) end
            end
            status("ESP: список игроков обновлён")
        end, cyan)

    uiLabel(espInside,
        "Красный — смотрит на тебя, синий — нет", 232, 18)
end


    -- ===== ЧАСТЬ 5A: ESP 2D / BOXES / TRACERS / HEALTH =====
    -- Собственная реализация через ScreenGui. Не зависит от Drawing API.
    do
        local oldOverlay = playerGui:FindFirstChild("TimkaNeonESP2D")
        if oldOverlay then oldOverlay:Destroy() end
        local overlay = new("ScreenGui", playerGui, {
            Name = "TimkaNeonESP2D", ResetOnSpawn = false,
            DisplayOrder = 45, IgnoreGuiInset = false,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        })
        local surface = new("Frame", overlay, {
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
            local group = new("Frame", surface, {
                Name = "ESP2D_" .. tostring(other.UserId),
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1, BorderSizePixel = 0,
                Visible = false, Active = false
            })
            local box = new("Frame", group, {
                BackgroundTransparency = 1, BorderSizePixel = 0,
                Size = UDim2.fromOffset(20, 50)
            })
            local outline = new("UIStroke", box, {
                Color = espBoxColor(), Thickness = 1.7,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            })
            local tracer = new("Frame", group, {
                Name = "Tracer", BackgroundColor3 = espBoxColor(),
                BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromOffset(1.5, 50)
            })
            local nameLabel = new("TextLabel", group, {
                Name = "PlayerName", BackgroundTransparency = 1,
                TextColor3 = C.white, TextStrokeColor3 = Color3.new(),
                TextStrokeTransparency = 0.05, Font = Enum.Font.GothamBold,
                TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd,
                Text = "", TextXAlignment = Enum.TextXAlignment.Center
            })
            local friendLabel = new("TextLabel", group, {
                Name = "FriendLabel", BackgroundTransparency = 1,
                TextColor3 = Color3.fromRGB(70, 255, 125),
                TextStrokeColor3 = Color3.new(),
                TextStrokeTransparency = 0.1,
                Font = Enum.Font.GothamBold, TextSize = 12,
                Text = "(Друг)", TextXAlignment = Enum.TextXAlignment.Center
            })
            local healthBg = new("Frame", group, {
                Name = "HealthBack", BackgroundColor3 = Color3.fromRGB(15, 17, 22),
                BorderSizePixel = 0, Size = UDim2.fromOffset(4, 50)
            })
            local healthFill = new("Frame", healthBg, {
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
            view.name.TextColor3 = C.white
            local labelWidth = math.max(100, math.min(235, width + 105))
            local labelX = math.clamp((left + right - labelWidth)*0.5,
                0, math.max(0, surface.AbsoluteSize.X-labelWidth))
            view.name.Position = UDim2.fromOffset(labelX, top - 22)
            view.name.Size = UDim2.fromOffset(labelWidth, 20)

            view.friend.Visible = settings.espFriendTag ~= false
                and friendCache[other] == true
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
            if not active or not espEnabled or not cam then
                for _, view in pairs(overlays) do view.group.Visible = false end
                return
            end
            local char = player.Character
            local selfRoot = char and char:FindFirstChild("HumanoidRootPart")
            for _, other in ipairs(Players:GetPlayers()) do
                if other ~= player then drawView(other, cam, selfRoot) end
            end
        end
        connect(RunService.RenderStepped, function(dt)
            paintTimer = paintTimer + dt
            local interval = #Players:GetPlayers() > 18 and 0.12 or 0.065
            if paintTimer >= interval then
                paintTimer = 0
                redrawAll()
            end
        end)
        connect(Players.PlayerRemoving, removeView)
        registerCleanup(function()
            for other in pairs(overlays) do removeView(other) end
            if overlay.Parent then overlay:Destroy() end
        end)

        -- Управляем поверх старого ESP, не меняя его данные об игроках.
        local card, inside = uiCard("esp", "▣  ESP 2D / РАМКИ И ЗДОРОВЬЕ", 682)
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
            uiToggle(inside, item[1], (index-1)*36,
                settings[key] ~= false, function(value)
                    settings[key] = value
                    saveSettings()
                end)
        end
        uiLabel(inside, "Цвет 2D-рамки и линий", 257, 24)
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
        local preview = new("Frame", inside, {
            Position = UDim2.fromOffset(0, 294),
            Size = UDim2.new(1, 0, 0, 31),
            BackgroundColor3 = espBoxColor(), BorderSizePixel = 0
        })
        corner(preview, 8)
        stroke(preview, C.white, 0.18, 1)
        local previewLabel = new("TextLabel", preview, {
            Size = UDim2.fromScale(1,1), BackgroundTransparency = 1,
            Text = "#FFFFFF", TextColor3 = C.white,
            TextStrokeColor3 = Color3.new(0,0,0), TextStrokeTransparency = 0.12,
            TextSize = 14, Font = Enum.Font.GothamBold
        })
        local paletteRow = new("Frame", inside, {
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
                and Color3.fromRGB(17,24,42) or C.white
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
                    border.Color = chosenThis and cyan or C.white
                end
            end
        end
        local function setRGB(rgb)
            settings.espColor = {
                math.clamp(math.floor((tonumber(rgb[1]) or 255)+0.5),0,255),
                math.clamp(math.floor((tonumber(rgb[2]) or 255)+0.5),0,255),
                math.clamp(math.floor((tonumber(rgb[3]) or 255)+0.5),0,255)
            }
            espColor = espBoxColor()  -- старый Highlight использует тот же цвет
            updateColorUI()
            saveSettings()
        end
        extrasAPI.setESPColor = setRGB
        extrasAPI.getESPColor = getCurrentRGB
        extrasAPI.updateESPColorUI = updateColorUI
        for i, item in ipairs(swatches) do
            local values = item[2]
            local tile = new("TextButton", paletteRow, {
                Position = UDim2.new((i-1)/#swatches, 3, 0, 1),
                Size = UDim2.new(1/#swatches, -6, 1, -2),
                BackgroundColor3 = Color3.fromRGB(values[1],values[2],values[3]),
                Text = "", TextSize = 19, Font = Enum.Font.GothamBold,
                TextColor3 = values[1]+values[2]+values[3] > 510
                    and Color3.new(0,0,0) or Color3.new(1,1,1),
                AutoButtonColor = false
            })
            corner(tile, 7)
            stroke(tile, C.white, 0.20, 1)
            swatchButtons[i] = tile
            connect(tile.Activated, function() setRGB(values) end)
        end
        uiLabel(inside, "RGB: двигай ползунок или жми − / +", 378, 20)
        for i = 1, 3 do
            local channel = i
            local row = uiRow(inside, 404 + (i-1)*41, 36)
            channelLabels[i] = new("TextLabel", row, {
                Position = UDim2.fromOffset(3, 0),
                Size = UDim2.fromOffset(88, 36),
                BackgroundTransparency = 1,
                TextColor3 = C.white, TextSize = 12,
                Font = Enum.Font.GothamBold,
                TextXAlignment = Enum.TextXAlignment.Left
            })
            local track = new("TextButton", row, {
                Name = "ESP_RGB_" .. channel,
                Position = UDim2.fromOffset(94, 12),
                Size = UDim2.new(1, -210, 0, 12),
                BackgroundColor3 = Color3.fromRGB(29, 39, 85),
                Text = "", AutoButtonColor = false, ZIndex = 2
            })
            corner(track, 6)
            local channelColor = ({Color3.fromRGB(255,49,105),
                Color3.fromRGB(43,236,150),
                Color3.fromRGB(64,156,255)})[channel]
            local fill = new("Frame", track, {
                Size = UDim2.fromScale(0, 1),
                BackgroundColor3 = channelColor,
                BorderSizePixel = 0, ZIndex = 3
            })
            corner(fill, 6)
            local thumb = new("Frame", track, {
                Size = UDim2.fromOffset(16, 19),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0, 0, 0.5, 0),
                BackgroundColor3 = C.white,
                BorderSizePixel = 0, ZIndex = 4
            })
            corner(thumb, 9)
            stroke(thumb, channelColor, 0, 1)
            channelTracks[channel] = {fill = fill, thumb = thumb}
            local heldInput = nil
            local function updateFromX(x)
                local width = math.max(track.AbsoluteSize.X, 1)
                local t = math.clamp((x-track.AbsolutePosition.X)/width, 0, 1)
                local rgb = getCurrentRGB()
                rgb[channel] = math.floor(t*255+0.5)
                setRGB(rgb)
            end
            connect(track.InputBegan, function(input)
                if input.UserInputType == Enum.UserInputType.Touch or
                    input.UserInputType == Enum.UserInputType.MouseButton1 then
                    heldInput = input
                    updateFromX(input.Position.X)
                end
            end)
            connect(UIS.InputChanged, function(input)
                if not heldInput then return end
                local touch = heldInput.UserInputType == Enum.UserInputType.Touch
                if (touch and input == heldInput) or
                    (not touch and input.UserInputType ==
                        Enum.UserInputType.MouseMovement) then
                    updateFromX(input.Position.X)
                end
            end)
            connect(UIS.InputEnded, function(input)
                if input == heldInput then heldInput = nil end
            end)
            for _, opt in ipairs({{direction=-1, right=57}, {direction=1, right=5}}) do
                local step = new("TextButton", row, {
                    Position = UDim2.new(1, -opt.right-42, 0, 2),
                    Size = UDim2.fromOffset(42, 31),
                    BackgroundColor3 = C.panelLight,
                    Text = opt.direction == -1 and "−" or "+",
                    TextColor3 = cyan, Font = Enum.Font.GothamBold,
                    TextSize = 19, AutoButtonColor = false
                })
                corner(step, 7)
                stroke(step, violet, 0.35)
                local delta = opt.direction
                connect(step.Activated, function()
                    local rgb = getCurrentRGB()
                    rgb[channel] = math.clamp(rgb[channel]+delta*5, 0, 255)
                    setRGB(rgb)
                end)
            end
        end
        uiLabel(inside, "Свой HEX (#RRGGBB или #RGB)", 533, 21)
        hexBox = new("TextBox", inside, {
            Position = UDim2.fromOffset(0, 559),
            Size = UDim2.new(1, 0, 0, 35),
            BackgroundColor3 = C.panelLight,
            Text = "#FFFFFF", TextColor3 = C.white,
            PlaceholderText = "#FFFFFF", PlaceholderColor3 = C.muted,
            Font = Enum.Font.Code, TextSize = 15,
            ClearTextOnFocus = false, BorderSizePixel = 0
        })
        corner(hexBox, 8)
        stroke(hexBox, violet, 0.22, 1)
        connect(hexBox.FocusLost, function()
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
        uiLabel(inside, "По умолчанию белый. Цвет сохраняется автоматически.",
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

    local function targetLooksAtMe(targetCharacter, myPosition)
        local head = targetCharacter:FindFirstChild("Head")
            or targetCharacter:FindFirstChild("HumanoidRootPart")
        if not head or not head:IsA("BasePart") then return false end
        local direction = myPosition - head.Position
        if direction.Magnitude < 0.001 then return true end
        return head.CFrame.LookVector:Dot(direction.Unit)
            >= aimGazeThreshold
    end

    local function targetIsVisible(part, targetCharacter, origin)
        local direction = part.Position - origin
        if direction.Magnitude < 0.001 then return true end
        local result = Workspace:Raycast(origin, direction, aimSightParams)
        return result == nil
            or result.Instance:IsDescendantOf(targetCharacter)
    end

    -- Считаем ранг каждого кандидата только один раз за сканирование.
    local function getTarget()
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
                and not whiteList[other.UserId]
                and (not ignoreFriends or friendCache[other] ~= true)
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
                    ).Magnitude <= fovRadius
                    if aim360 or inFov then
                        local group = 1
                        if superPriorityTargets[other.UserId] then
                            group = 3
                        elseif priorityEnabled
                            and priorityTargets[other.UserId] then
                            group = 2
                        end
                        local visible = targetIsVisible(
                            part, character, cam.CFrame.Position
                        )
                        local visibleRank = preferVisible
                            and (visible and 1 or 0) or 0
                        local lookingRank = preferLooking
                            and visible
                            and targetLooksAtMe(character, myHead.Position)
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
    connect(UIS.InputBegan, function(input, processed)
        local cam = Workspace.CurrentCamera
        if not cam or processed then return end
        if input.UserInputType == Enum.UserInputType.Touch
            and input.Position.X > cam.ViewportSize.X * 0.45 then
            cameraTouches[input] = true
        end
    end)
    connect(UIS.InputChanged, function(input, processed)
        local isMouse = input.UserInputType
            == Enum.UserInputType.MouseMovement and not processed
        if isMouse or cameraTouches[input] then
            lastManualInput = os.clock()
            if returning then
                returning = false
                preAimRotation = nil
            end
        end
    end)
    connect(UIS.InputEnded, function(input)
        cameraTouches[input] = nil
    end)
    connect(UIS.WindowFocusReleased, function()
        table.clear(cameraTouches)
    end)

    connect(RunService.RenderStepped, function(dt)
        if not active then return end
        camera = Workspace.CurrentCamera
        if not camera then return end
        if returning and preAimRotation then
            local desired = CFrame.new(camera.CFrame.Position)
                * preAimRotation
            local factor = 1 - math.exp(-dt / 0.12)
            camera.CFrame = camera.CFrame:Lerp(desired, factor)
            if (camera.CFrame.LookVector - desired.LookVector).Magnitude
                < 0.01 then
                camera.CFrame = desired
                returning = false
                preAimRotation = nil
            end
            return
        end
        if not aimEnabled or os.clock() - lastManualInput < 0.35 then
            return
        end
        local now = os.clock()
        if now >= nextTargetScan then
            selectedTarget = getTarget()
            nextTargetScan = now + 0.1
        end
        local target = selectedTarget
        if not target or not target.Parent
            or not target:IsDescendantOf(Workspace) then return end
        if (target.Position - camera.CFrame.Position).Magnitude
            < 0.001 then return end
        if not preAimRotation then
            preAimRotation = camera.CFrame.Rotation
        end
        local desired = CFrame.lookAt(
            camera.CFrame.Position, target.Position
        )
        local factor = smoothness <= 0
            and 1 or math.clamp(dt / smoothness, 0, 1)
        camera.CFrame = camera.CFrame:Lerp(desired, factor)
    end)
    connect(player.CharacterAdded, function()
        selectedTarget, nextTargetScan = nil, 0
        preAimRotation, returning = nil, false
        table.clear(cameraTouches)
    end)

    -- ===== КАРТОЧКА AIMBOT =====
    local aimCard, aimInside = uiCard(
        "aim", "⊕  НАВЕДЕНИЕ И ПРИОРИТЕТЫ", 390
    )
    uiToggle(aimInside, "Автонаводка", 0,
        aimEnabled, function(value)
            local wasEnabled = aimEnabled
            aimEnabled = value
            settings.aimEnabled = value
            selectedTarget, nextTargetScan = nil, 0
            if value then
                preAimRotation, returning = nil, false
            else
                returning = wasEnabled and preAimRotation ~= nil
            end
            saveSettings()
        end)
    uiToggle(aimInside, "Обзор 360°", 36,
        aim360, function(value)
            aim360 = value
            settings.aim360 = value
            selectedTarget, nextTargetScan = nil, 0
            saveSettings()
        end)
    uiToggle(aimInside, "Приоритет без стен", 72,
        preferVisible, function(value)
            preferVisible = value
            settings.preferVisible = value
            nextTargetScan = 0
            saveSettings()
        end)
    uiToggle(aimInside, "Приоритет: смотрит на меня", 108,
        preferLooking, function(value)
            preferLooking = value
            settings.preferLooking = value
            nextTargetScan = 0
            saveSettings()
        end)
    uiToggle(aimInside, "Не целиться в друзей", 144,
        ignoreFriends, function(value)
            ignoreFriends = value
            settings.ignoreFriends = value
            selectedTarget, nextTargetScan = nil, 0
            saveSettings()
        end)
    uiToggle(aimInside, "Приоритет выбранных игроков", 180,
        priorityEnabled, function(value)
            priorityEnabled = value
            selectedTarget, nextTargetScan = nil, 0
        end)
    uiStepper(aimInside, "FOV", 218,
        fovRadius, 20, 600, 10, 0, function(value)
            fovRadius = value
            settings.fovRadius = value
            nextTargetScan = 0
            saveSettings()
        end)
    uiStepper(aimInside, "Плавность", 260,
        smoothness, 0, 1, 0.05, 2, function(value)
            smoothness = value
            settings.smoothness = value
            saveSettings()
        end)
    uiLabel(aimInside,
        "СП > выбранные > остальные. Белый список исключён.",
        306, 33)
end

    -- ===== ЧАСТЬ 7: ИГРОКИ / СП / ТП / БЕЛЫЙ СПИСОК =====
    -- Используем таблицы из частей 1 и 6, НЕ создаём их повторно.
    local priorityRows, whiteRows = {}, {}
    local invalidateTarget

    local priorityCard, priorityInside = uiCard(
        "priority", "♛  ПРИОРИТЕТ ИГРОКОВ", 300
    )
    local prioritySummary = uiStatus(priorityInside, "Загрузка игроков...", 0)
    uiButton(priorityInside, "Снять все приоритеты", 32, function()
        table.clear(priorityTargets)
        table.clear(superPriorityTargets)
        invalidateTarget()
    end, violet)

    local whiteCard, whiteInside = uiCard(
        "whitelist", "♧  БЕЛЫЙ СПИСОК", 260
    )
    local whiteSummary = uiStatus(whiteInside, "Загрузка игроков...", 0)

    -- Прокручиваемые списки, чтобы не растягивать окно на сервере
    -- с большим количеством участников.
    local function makePlayerList(parent, y, height)
        local list = new("ScrollingFrame", parent, {
            Position = UDim2.fromOffset(0, y),
            Size = UDim2.new(1, 0, 0, height),
            BackgroundColor3 = C.base,
            BackgroundTransparency = 0.22,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = cyan,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.fromOffset(0, 0),
            ScrollingDirection = Enum.ScrollingDirection.Y
        })
        corner(list, 9)
        stroke(list, violet, 0.72)
        new("UIListLayout", list, {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 5)
        })
        new("UIPadding", list, {
            PaddingTop = UDim.new(0, 5),
            PaddingBottom = UDim.new(0, 5),
            PaddingLeft = UDim.new(0, 5),
            PaddingRight = UDim.new(0, 9)
        })
        return list
    end

    local priorityList = makePlayerList(priorityInside, 76, 154)
    uiLabel(priorityInside,
        "П — приоритет  |  СП — супер  |  Б — белый список", 235, 20)
    local whiteListFrame = makePlayerList(whiteInside, 32, 132)
    uiButton(whiteInside, "Очистить белый список", 174, function()
        table.clear(whiteList)
        invalidateTarget()
    end, C.red)

    -- Все кнопки создаются один раз на игрока.
    local function smallPlayerButton(parent, caption, x, width)
        local btn = new("TextButton", parent, {
            Position = UDim2.new(x, 2, 0, 3),
            Size = UDim2.new(width, -4, 1, -6),
            BackgroundColor3 = C.panelLight,
            Text = caption,
            TextColor3 = C.white,
            TextSize = 11,
            Font = Enum.Font.GothamBold,
            AutoButtonColor = false,
            TextWrapped = true
        })
        corner(btn, 7)
        stroke(btn, violet, 0.7)
        return btn
    end

    local function refreshSelections()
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
            local super = superPriorityTargets[id] == true
            local white = whiteList[id] == true
            if normal then normalCount = normalCount + 1 end
            if super then superCount = superCount + 1 end
            if white then whiteCount = whiteCount + 1 end

            local data = priorityRows[other]
            data.frame.LayoutOrder = index
            data.name.Text = other.DisplayName .. "\n@" .. other.Name
            data.normal.Text = normal and "П ✓" or "П"
            data.super.Text = super and "СП ✓" or "СП"
            data.white.Text = white and "Б ✓" or "Б"
            data.normal.BackgroundColor3 = normal and violet or C.panelLight
            data.super.BackgroundColor3 = super and C.red or C.panelLight
            data.white.BackgroundColor3 = white and C.green or C.panelLight

            local whiteData = whiteRows[other]
            if whiteData then
                whiteData.frame.LayoutOrder = index
                whiteData.button.Text = (white and "[✓]  " or "[ ]  ")
                    .. other.DisplayName .. "  @" .. other.Name
                whiteData.button.BackgroundColor3 = white
                    and Color3.fromRGB(27, 104, 101) or C.panelLight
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
        selectedTarget = nil
        nextTargetScan = 0
        refreshSelections()
    end

    -- Безопасная попытка телепорта: персонажи могут исчезнуть
    -- или возродиться в момент нажатия кнопки.
    local function teleportToPlayer(other)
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

    local function addListPlayer(other)
        if other == player or priorityRows[other] then return end
        local frame = new("Frame", priorityList, {
            Name = "Player_" .. other.UserId,
            Size = UDim2.new(1, 0, 0, 43),
            BackgroundColor3 = C.panel,
            BackgroundTransparency = 0.12,
            BorderSizePixel = 0
        })
        corner(frame, 8)
        local name = smallPlayerButton(frame, other.DisplayName, 0, 0.42)
        name.TextSize = 10
        name.TextXAlignment = Enum.TextXAlignment.Left
        local normal = smallPlayerButton(frame, "П", 0.42, 0.145)
        local super = smallPlayerButton(frame, "СП", 0.565, 0.145)
        local white = smallPlayerButton(frame, "Б", 0.71, 0.145)
        local tp = smallPlayerButton(frame, "ТП", 0.855, 0.145)
        priorityRows[other] = {
            frame = frame, name = name, normal = normal,
            super = super, white = white
        }
        connect(normal.Activated, function()
            priorityTargets[other.UserId] = not priorityTargets[other.UserId]
                or nil
            invalidateTarget()
        end)
        connect(super.Activated, function()
            superPriorityTargets[other.UserId] =
                not superPriorityTargets[other.UserId] or nil
            invalidateTarget()
        end)
        connect(white.Activated, function()
            whiteList[other.UserId] = not whiteList[other.UserId] or nil
            invalidateTarget()
        end)
        connect(tp.Activated, function() teleportToPlayer(other) end)
        connect(name.Activated, function()
            status("Выбран игрок: @" .. other.Name)
        end)

        local whiteFrame = new("Frame", whiteListFrame, {
            Size = UDim2.new(1, 0, 0, 34),
            BackgroundTransparency = 1
        })
        local whiteButton = smallPlayerButton(whiteFrame, "", 0, 1)
        whiteButton.TextXAlignment = Enum.TextXAlignment.Left
        whiteRows[other] = {frame = whiteFrame, button = whiteButton}
        connect(whiteButton.Activated, function()
            whiteList[other.UserId] = not whiteList[other.UserId] or nil
            invalidateTarget()
        end)
        refreshSelections()
    end

    connect(Players.PlayerAdded, addListPlayer)
    connect(Players.PlayerRemoving, function(other)
        local data, whiteData = priorityRows[other], whiteRows[other]
        if data then data.frame:Destroy(); priorityRows[other] = nil end
        if whiteData then
            whiteData.frame:Destroy()
            whiteRows[other] = nil
        end
        priorityTargets[other.UserId] = nil
        superPriorityTargets[other.UserId] = nil
        whiteList[other.UserId] = nil
        invalidateTarget()
    end)
    for _, other in ipairs(Players:GetPlayers()) do
        addListPlayer(other)
    end
    refreshSelections()


    -- ===== ЧАСТЬ 8: ЗАЩИТА / HITBOX / СТЕНЫ / КАМЕРА =====
do
    -- Все изменённые свойства восстанавливаем при выключении.
    local spinHumanoid, savedAutoRotate = nil, nil
    local function stopSpin()
        if spinHumanoid and spinHumanoid.Parent then
            pcall(function() spinHumanoid.AutoRotate = savedAutoRotate end)
        end
        spinHumanoid, savedAutoRotate = nil, nil
    end

    local function restoreHitbox(other)
        local data = originalHitboxes[other]
        if not data then return end
        originalHitboxes[other] = nil
        local root = data.root
        if root and root.Parent then
            pcall(function()
                root.Size = data.size
                root.Transparency = data.transparency
                root.CanCollide = data.canCollide
            end)
        end
    end

    local function updateHitboxes()
        for _, other in ipairs(Players:GetPlayers()) do
            if other ~= player then
                local char = other.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                local allowed = hitboxEnabled and not whiteList[other.UserId]
                    and root and root:IsA("BasePart")
                local previous = originalHitboxes[other]
                if previous and (not allowed or previous.root ~= root) then
                    restoreHitbox(other)
                end
                if allowed then
                    if not originalHitboxes[other] then
                        originalHitboxes[other] = {
                            root = root, size = root.Size,
                            transparency = root.Transparency,
                            canCollide = root.CanCollide
                        }
                    end
                    local targetSize = Vector3.new(
                        hitboxSize, hitboxSize, hitboxSize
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
    local function isWallPart(part)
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
    local function changeWall(part)
        if not isWallPart(part) then return end
        if savedWallCollisions[part] ~= nil then return end
        savedWallCollisions[part] = part.CanCollide
        part.CanCollide = false
    end
    local function restoreWalls()
        wallGeneration = wallGeneration + 1
        for part, oldValue in pairs(savedWallCollisions) do
            if part and part.Parent then
                pcall(function() part.CanCollide = oldValue end)
            end
        end
        table.clear(savedWallCollisions)
    end
    local function setWallbang(enabled)
        wallbangEnabled = enabled
        wallGeneration = wallGeneration + 1
        if not enabled then restoreWalls(); return end
        local generation = wallGeneration
        task.spawn(function()
            for index, part in ipairs(Workspace:GetDescendants()) do
                if not active or not wallbangEnabled
                    or generation ~= wallGeneration then return end
                changeWall(part)
                if index % 120 == 0 then task.wait() end
            end
        end)
    end
    connect(Workspace.DescendantAdded, function(part)
        if not wallbangEnabled then return end
        task.defer(function()
            if active and wallbangEnabled and part.Parent then
                changeWall(part)
            end
        end)
    end)
    connect(Players.PlayerRemoving, restoreHitbox)

    local protectionTimer = 0
    connect(RunService.Heartbeat, function(dt)
        if not active then return end
        local char = player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if spinEnabled and root and hum and hum.Health > 0 then
            if spinHumanoid ~= hum then
                stopSpin()
                spinHumanoid, savedAutoRotate = hum, hum.AutoRotate
            end
            hum.AutoRotate = false
            root.CFrame = root.CFrame * CFrame.Angles(
                0, math.rad(spinSpeed * dt), 0
            )
        else
            stopSpin()
        end
        if antiFlingEnabled and root and hum and hum.Health > 0 then
            if root.AssemblyAngularVelocity.Magnitude > 100 then
                root.AssemblyAngularVelocity = Vector3.zero
            end
        end
        protectionTimer = protectionTimer + dt
        if protectionTimer >= 0.35 then
            protectionTimer = 0
            updateHitboxes()
        end
    end)

    local protectCard, protectInside = uiCard(
        "protection", "⬡  ЗАЩИТА И ЧИТЫ", 333
    )
    uiToggle(protectInside, "Anti-Fling", 0,
        antiFlingEnabled, function(value)
            antiFlingEnabled = value
            settings.antiFlingEnabled = value
            saveSettings()
        end)
    uiToggle(protectInside, "Кручение персонажа", 38,
        spinEnabled, function(value)
            spinEnabled = value
            settings.spinEnabled = value
            if not value then stopSpin() end
            saveSettings()
        end)
    uiStepper(protectInside, "Скорость вращения", 76,
        spinSpeed, 100, 5000, 100, 0, function(value)
            spinSpeed = value
            settings.spinSpeed = value
            saveSettings()
        end)
    uiSeparator(protectInside, 117)
    uiToggle(protectInside, "Hitbox Expander", 127,
        hitboxEnabled, function(value)
            hitboxEnabled = value
            settings.hitboxEnabled = value
            updateHitboxes()
            saveSettings()
        end)
    uiStepper(protectInside, "Размер Hitbox", 165,
        hitboxSize, 2, 50, 1, 0, function(value)
            hitboxSize = value
            settings.hitboxSize = value
            updateHitboxes()
            saveSettings()
        end)
    uiSeparator(protectInside, 207)
    uiToggle(protectInside, "Стены без коллизий (локально)", 217,
        wallbangEnabled, function(value)
            setWallbang(value)
            settings.wallbangEnabled = value
            saveSettings()
        end)
    uiLabel(protectInside,
        "Это старый режим Wallbang: он меняет коллизии, а не пули.",
        255, 27)

    -- Правильные свойства зума принадлежат Player, а не Camera.
    local originalCameraMode = player.CameraMode
    local originalMinZoom = player.CameraMinZoomDistance
    local originalMaxZoom = player.CameraMaxZoomDistance
    local cameraChanged = settings.cameraOverride == "third" or settings.cameraOverride == "first"
    local thirdPerson = settings.cameraOverride == "third"
    local function applyCamera()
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
    extrasAPI.repairCamera = applyCamera
    local function restoreCamera()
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
    local cameraCard, cameraInside = uiCard(
        "camera", "▣  НАСТРОЙКИ КАМЕРЫ", 170
    )
    local cameraStatus = uiStatus(
        cameraInside, cameraChanged and (thirdPerson and "Вид от третьего лица" or "Вид от первого лица") or "Используются настройки камеры игры", 0
    )
    local cameraButton
    cameraButton = uiButton(cameraInside, "Переключить вид камеры", 38,
        function()
            local oldChanged, oldThird = cameraChanged, thirdPerson
            thirdPerson = not thirdPerson
            cameraChanged = true
            local success = pcall(applyCamera)
            if success then
                settings.cameraOverride = thirdPerson and "third" or "first"
                saveSettings()
                cameraStatus.Text = thirdPerson
                    and "Вид от третьего лица" or "Вид от первого лица"
            else
                cameraChanged, thirdPerson = oldChanged, oldThird
                if oldChanged then pcall(applyCamera) else
                    cameraChanged = true
                    restoreCamera()
                end
                cameraStatus.Text = "Камера: игра ограничивает управление"
            end
        end, cyan)
    uiButton(cameraInside, "Вернуть камеру игры", 82, function()
        restoreCamera()
        thirdPerson = false
        settings.cameraOverride = "game"
        saveSettings()
        cameraStatus.Text = "Настройки камеры восстановлены"
    end, violet)

    registerCleanup(function()
        stopSpin()
        for other in pairs(originalHitboxes) do restoreHitbox(other) end
        restoreWalls()
        restoreCamera()
    end)
    if wallbangEnabled then setWallbang(true) end
    if hitboxEnabled then updateHitboxes() end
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
        local flightPad = new("Frame", gui, {
            Name = "TimkaFlightControls",
            Size = UDim2.fromOffset(82, 130),
            Position = UDim2.new(1, -94, 0.5, -65),
            BackgroundTransparency = 1,
            Visible = false,
            ZIndex = 30
        })
        local function heightButton(textValue, offsetY, direction)
            local object = new("TextButton", flightPad, {
                Size = UDim2.fromOffset(80, 58),
                Position = UDim2.fromOffset(0, offsetY),
                BackgroundColor3 = C.panel,
                BackgroundTransparency = 0.08,
                Text = textValue, TextColor3 = C.white,
                TextSize = 12, Font = Enum.Font.GothamBold,
                AutoButtonColor = false, ZIndex = 31
            })
            corner(object, 12)
            stroke(object, direction > 0 and cyan or violet, 0.12, 2)
            connect(object.InputBegan, function(input)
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
        connect(UIS.InputEnded, function(input)
            verticalHeld[input] = nil
        end)
        connect(UIS.WindowFocusReleased, function()
            table.clear(verticalHeld)
        end)
        local function stopFlight()
            if flyVelocity then flyVelocity:Destroy() end
            if flyOrientation then flyOrientation:Destroy() end
            if flyAttachment then flyAttachment:Destroy() end
            flyVelocity, flyOrientation, flyAttachment = nil, nil, nil
            if flyHumanoid and flyHumanoid.Parent then
                if not spinEnabled and originalAutoRotate ~= nil then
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
            flyAttachment = new("Attachment", root, {
                Name = "TimkaFlyAttachment"
            })
            flyVelocity = new("LinearVelocity", root, {
                Name = "TimkaFlyVelocity",
                Attachment0 = flyAttachment,
                RelativeTo = Enum.ActuatorRelativeTo.World,
                VelocityConstraintMode = Enum.VelocityConstraintMode.Vector,
                ForceLimitsEnabled = false,
                VectorVelocity = Vector3.zero
            })
            flyOrientation = new("AlignOrientation", root, {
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
        local flyCard, flyInside = uiCard(
            "flight", "➤  ПОЛЁТ / NOCLIP", 228
        )
        local flyStatus = uiStatus(flyInside, "Полёт выключен", 131)
        uiToggle(flyInside, "Включить полёт", 0, false, function(value)
            flyEnabled = value
            failedRoot = nil
            if not value then stopFlight() end
            flyStatus.Text = value and "Полёт включён" or "Полёт выключен"
        end)
        uiStepper(flyInside, "Скорость полёта", 42,
            flySpeed, 10, 150, 10, 0, function(value)
                flySpeed = value
            end)
        uiToggle(flyInside, "Noclip / сквозь стены", 87,
            false, function(value)
                setNoclip(value)
                status(value and "Noclip включён" or "Noclip выключен")
            end)
        uiLabel(flyInside,
            "Джойстик — движение, ▲ / ▼ — высота.", 163, 26)
        watchNoclipCharacter(player.Character)
        connect(player.CharacterAdded, function(character)
            failedRoot = nil
            restoreCollisions()
            watchNoclipCharacter(character)
        end)
        connect(player.CharacterRemoving, function()
            stopFlight()
            restoreCollisions()
            watchNoclipCharacter(nil)
            failedRoot = nil
        end)
        -- Обновляем коллизии без постоянного сканирования мира.
        connect(RunService.Stepped, function(_, dt)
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
        connect(RunService.Heartbeat, function(dt)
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
        registerCleanup(function()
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
    local flingSpin = nil
    local flingGeneration = 0
    local flingRoot, flingCharacter, flingOldPivot = nil, nil, nil
    local priorAntiFling = nil
    local popupGeneration = 0

    -- Мини-меню в том же стиле, что большое: без группового градиента
    -- поверх текста, с непрозрачными карточками и RGB-неоном.
    -- SKETCH REPLICA: independent cyan/magenta neon mini-window.
    local clickMenu = new("Frame", gui, {
        Name = "TimkaPlayerPopup", Size = UDim2.fromOffset(330, 410),
        Position = UDim2.new(0.5, -165, 0.5, -205),
        BackgroundColor3 = Color3.fromRGB(3, 7, 31),
        BackgroundTransparency = 0.01, BorderSizePixel = 0,
        Visible = false, Active = true, ZIndex = 40
    })
    corner(clickMenu, 20)
    stroke(clickMenu, Color3.fromRGB(0, 230, 255), 0.01, 3)
    do
        local glow = new("Frame", clickMenu, {
            Name = "PopupSoftNeonGlow", BackgroundTransparency = 1,
            Position = UDim2.fromOffset(-2, -2),
            Size = UDim2.new(1, 4, 1, 4), ZIndex = 40
        })
        corner(glow, 21)
        stroke(glow, Color3.fromRGB(232, 28, 255), 0.73, 8)
    end
    local popupBackdrop = new("Frame", clickMenu, {
        Name = "SketchPopupBackdrop", Position = UDim2.fromOffset(3, 3),
        Size = UDim2.new(1, -6, 1, -6), BackgroundColor3 = C.base,
        BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 40
    })
    corner(popupBackdrop, 18)
    gradient(popupBackdrop, Color3.fromRGB(2, 11, 39),
        Color3.fromRGB(24, 3, 49), 28)
    for i = 1, 7 do
        new("Frame", popupBackdrop, {
            Position = UDim2.new(i/7, 0, .55, 0),
            AnchorPoint = Vector2.new(.5, .5),
            Size = UDim2.new(0, i%2==0 and 2 or 1, 1.7, 0),
            Rotation = 39, BackgroundColor3 = i%2==0 and cyan or violet,
            BackgroundTransparency = 0.91,
            BorderSizePixel = 0, ZIndex = 40
        })
    end
    local popupHead = new("Frame", clickMenu, {
        Name = "PopupCrownHeader", Size = UDim2.new(1, -6, 0, 47),
        Position = UDim2.fromOffset(3, 3),
        BackgroundColor3 = Color3.fromRGB(5, 9, 38),
        BorderSizePixel = 0, ZIndex = 41
    })
    corner(popupHead, 17)
    gradient(popupHead, Color3.fromRGB(4, 14, 47),
        Color3.fromRGB(34, 4, 58), 6)
    local popupBar = new("Frame", popupHead, {
        Position = UDim2.new(0, 7, 1, -2),
        Size = UDim2.new(1, -14, 0, 2),
        BackgroundColor3 = cyan, BorderSizePixel = 0, ZIndex = 42
    })
    gradient(popupBar, cyan, Color3.fromRGB(251, 43, 255), 0)
    local popupScale = new("UIScale", clickMenu, {Scale = 0.88})
    local popupCrown = new("TextLabel", popupHead, {
        Position = UDim2.fromOffset(8, 0),
        Size = UDim2.fromOffset(37, 44), BackgroundTransparency = 1,
        Text = "♙", Font = Enum.Font.GothamBold,
        TextColor3 = cyan, TextSize = 31,
        TextStrokeColor3 = violet, TextStrokeTransparency = .12, ZIndex = 43
    })
    local popupTitle = new("TextLabel", popupHead, {
        Position = UDim2.fromOffset(47, 0),
        Size = UDim2.new(1, -100, 1, -1),
        BackgroundTransparency = 1, Text = "ИГРОК",
        TextColor3 = C.white, TextSize = 17,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 43
    })
    local popupClose = new("TextButton", popupHead, {
        Size = UDim2.fromOffset(34, 34),
        Position = UDim2.new(1, -41, 0, 6),
        BackgroundColor3 = Color3.fromRGB(49, 6, 81),
        Text = "×", TextColor3 = C.white,
        TextSize = 25, Font = Enum.Font.GothamBold, ZIndex = 44
    })
    corner(popupClose, 10)
    stroke(popupClose, Color3.fromRGB(243, 55, 255), 0.02, 2)
    local avatar = new("ImageLabel", clickMenu, {
        Name = "SelectedAvatar", Position = UDim2.fromOffset(15, 60),
        Size = UDim2.fromOffset(62, 62), BackgroundColor3 = C.panel,
        BackgroundTransparency = 0, Image = "", ZIndex = 43
    })
    corner(avatar, 10)
    stroke(avatar, cyan, 0.01, 2.1)
    local popupSub = new("TextLabel", clickMenu, {
        Position = UDim2.fromOffset(90, 63),
        Size = UDim2.new(1, -102, 0, 30),
        BackgroundTransparency = 1, Text = "@username",
        TextColor3 = C.white, TextSize = 16,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 43
    })
    local popupDetail = new("TextLabel", clickMenu, {
        Position = UDim2.fromOffset(90, 88),
        Size = UDim2.new(1, -102, 0, 18),
        BackgroundTransparency = 1, Text = "ID: —",
        TextColor3 = Color3.fromRGB(198, 202, 220),
        TextSize = 11, Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 43
    })
    local popupOnline = new("TextLabel", clickMenu, {
        Position = UDim2.fromOffset(90, 107),
        Size = UDim2.new(1, -102, 0, 18),
        BackgroundTransparency = 1, Text = "● Онлайн",
        TextColor3 = Color3.fromRGB(52, 255, 128),
        TextSize = 11, Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 43
    })
    local function popupButton(caption, x, y, outlineColor)
        local object = new("TextButton", clickMenu, {
            Position = UDim2.fromOffset(x, y),
            Size = UDim2.fromOffset(146, 62),
            BackgroundColor3 = Color3.fromRGB(7, 15, 48),
            BackgroundTransparency = 0.01,
            Text = caption, TextColor3 = C.white,
            TextSize = 14, TextWrapped = true,
            Font = Enum.Font.GothamBold,
            AutoButtonColor = false, ZIndex = 43
        })
        corner(object, 11)
        stroke(object, outlineColor, 0.015, 2.1)
        local outer = new("Frame", object, {
            Name = "ButtonGlow", BackgroundTransparency = 1,
            Size = UDim2.new(1, 4, 1, 4),
            Position = UDim2.fromOffset(-2, -2), ZIndex = 42
        })
        corner(outer, 12)
        stroke(outer, outlineColor, 0.85, 5)
        return object
    end
    local flingClickBtn = popupButton("ϟ  ФЛИНГ", 13, 135,
        Color3.fromRGB(241, 44, 252))
    local spClickBtn = popupButton("♛  ПРИОРИТЕТ", 171, 135, cyan)
    local whiteClickBtn = popupButton("⬡  БЕЛЫЙ СПИСОК", 13, 208, cyan)
    local tpClickBtn = popupButton("➤  TP", 171, 208,
        Color3.fromRGB(177, 88, 255))
    local colorClickBtn = popupButton("◉  ЦВЕТ ESP", 13, 281,
        Color3.fromRGB(242, 59, 255))
    local moreClickBtn = popupButton("•••  ЕЩЁ", 171, 281, cyan)
    local popupActionStatus = new("TextLabel", clickMenu, {
        Position = UDim2.fromOffset(14, 351),
        Size = UDim2.new(1, -28, 0, 18),
        BackgroundTransparency = 1, Text = "Готов к действию",
        TextColor3 = Color3.fromRGB(113, 241, 255),
        Font = Enum.Font.Gotham, TextSize = 11,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 43
    })
    local stopClickBtn = new("TextButton", clickMenu, {
        Position = UDim2.fromOffset(13, 377),
        Size = UDim2.new(1, -26, 0, 22),
        BackgroundColor3 = Color3.fromRGB(40, 9, 67),
        Text = "■  Остановить Fling",
        TextColor3 = Color3.fromRGB(238, 221, 255),
        Font = Enum.Font.GothamBold, TextSize = 11,
        BorderSizePixel = 0, AutoButtonColor = false, ZIndex = 43
    })
    corner(stopClickBtn, 8)
    stroke(stopClickBtn, Color3.fromRGB(240, 69, 255), 0.19, 1.4)

    local function closePlayerPopup()
        currentClickedPlayer = nil
        popupGeneration = popupGeneration + 1
        local thisGeneration = popupGeneration
        if not clickMenu.Visible then return end
        tween(popupScale, 0.22, {Scale = 0.86},
            Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        tween(clickMenu, 0.22, {BackgroundTransparency = 0.35},
            Enum.EasingStyle.Sine)
        task.delay(0.24, function()
            if active and popupGeneration == thisGeneration then
                clickMenu.Visible = false
            end
        end)
    end
    local function refreshPopupButtons()
        local other = currentClickedPlayer
        if not other then return end
        local id = other.UserId
        local isSuper = superPriorityTargets[id] == true
        local isWhite = whiteList[id] == true
        spClickBtn.Text = isSuper and "♛  ПРИОРИТЕТ ✓" or "♛  ПРИОРИТЕТ"
        whiteClickBtn.Text = isWhite and "⬡  БЕЛЫЙ СПИСОК ✓"
            or "⬡  БЕЛЫЙ СПИСОК"
        spClickBtn.BackgroundColor3 = isSuper and
            Color3.fromRGB(82, 21, 113) or C.panelLight
        whiteClickBtn.BackgroundColor3 = isWhite and
            Color3.fromRGB(15, 81, 78) or C.panelLight
    end
    local function openPlayerPopup(other)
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
        refreshPopupButtons()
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
        tween(popupScale, 0.37, {Scale = fitScale}, Enum.EasingStyle.Back)
    end
    connect(popupClose.Activated, closePlayerPopup)
    connect(Players.PlayerRemoving, function(other)
        if currentClickedPlayer == other then closePlayerPopup() end
    end)

    -- ===== FLING ИЗ SYNT FLING PANEL =====
    -- Источник: rawscripts.net/raw/Universal-Script-Synt-Fling-Panel-46669
    -- Основа оригинала: BodyAngularVelocity + CFrame цели со смещением.
    -- Адаптация: таймер, отмена, возврат позиции и общие обработчики.
    local function stopFling()
        flingGeneration = flingGeneration + 1
        flingActive = false
        if flingSpin then
            pcall(function() flingSpin:Destroy() end)
            flingSpin = nil
        end
        if flingRoot and flingRoot.Parent then
            pcall(function()
                flingRoot.AssemblyAngularVelocity = Vector3.zero
                flingRoot.AssemblyLinearVelocity = Vector3.zero
                if flingCharacter == player.Character and flingOldPivot then
                    flingCharacter:PivotTo(flingOldPivot)
                end
            end)
        end
        flingRoot, flingCharacter, flingOldPivot = nil, nil, nil
        if priorAntiFling ~= nil then
            antiFlingEnabled, priorAntiFling = priorAntiFling, nil
        end
    end

    local function doFling(other, onFinished)
        if flingActive then
            status("Флинг уже выполняется")
            if onFinished then pcall(onFinished, false) end
            return
        end
        if not active or not other or other.Parent ~= Players then
            if onFinished then pcall(onFinished, false) end
            return
        end
        if spinEnabled then
            status("Перед флингом выключи Spin")
            if onFinished then pcall(onFinished, false) end
            return
        end
        local myChar, targetChar = player.Character, other.Character
        local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
        local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
        local targetHum = targetChar and targetChar:FindFirstChildOfClass("Humanoid")
        local targetRoot = targetChar and targetChar:FindFirstChild("HumanoidRootPart")
        if not myHum or myHum.Health <= 0 or not myRoot or myRoot.Anchored
            or not targetHum or targetHum.Health <= 0 or not targetRoot then
            status("Флинг: персонаж или цель не готовы")
            if onFinished then pcall(onFinished, false) end
            return
        end

        flingGeneration = flingGeneration + 1
        local token = flingGeneration
        flingActive = true
        priorAntiFling = antiFlingEnabled
        antiFlingEnabled = false
        flingRoot, flingCharacter = myRoot, myChar
        flingOldPivot = myChar:GetPivot()

        -- Значения перенесены из Synt.t startFling() с ограничением времени.
        local spinOK, spinError = pcall(function()
            flingSpin = Instance.new("BodyAngularVelocity")
            flingSpin.Name = "TimkaSyntFlingSpin"
            flingSpin.AngularVelocity = Vector3.new(0, 999999, 0)
            flingSpin.MaxTorque = Vector3.new(999999, 999999, 999999)
            flingSpin.P = 10000
            flingSpin.Parent = myRoot
        end)
        if not spinOK then
            stopFling()
            status("Флинг: не удалось включить вращение — " .. tostring(spinError))
            if onFinished then pcall(onFinished, false) end
            return
        end

        task.spawn(function()
            local success, message = pcall(function()
                local began = os.clock()
                local lastTeleport = -math.huge
                while active and flingActive and token == flingGeneration
                    and os.clock() - began < 1.55 do
                    if myChar ~= player.Character or not myRoot.Parent
                        or not targetRoot.Parent or targetHum.Health <= 0 then
                        break
                    end
                    -- Приближаем корень к цели по локальным координатам.
                    -- Серверная физика/защита игры всё равно могут отменить Fling.
                    if os.clock() - lastTeleport >= 0.075 then
                        local phase = math.floor((os.clock()-began)/0.075) % 4
                        local x = phase < 2 and 0.32 or -0.32
                        local z = phase % 2 == 0 and 0.36 or -0.36
                        myRoot.CFrame = targetRoot.CFrame *
                            CFrame.new(x, 0, z)
                        myRoot.AssemblyAngularVelocity =
                            Vector3.new(0, 180, 0)
                        lastTeleport = os.clock()
                    end
                    RunService.Heartbeat:Wait()
                end
            end)
            local completedNormally = token == flingGeneration
            if completedNormally then stopFling() end
            if onFinished then pcall(onFinished, completedNormally and success) end
            if active and completedNormally then
                status(success and "Synt Fling завершён (зависит от игры)"
                    or ("Ошибка Synt Fling: " .. tostring(message)))
            end
        end)
    end
    connect(flingClickBtn.Activated, function()
        local other = currentClickedPlayer
        if not other or other.Parent ~= Players then
            popupActionStatus.Text = "⚠ Сначала выбери игрока"
            return
        end
        if flingActive then
            popupActionStatus.Text = "Флинг уже выполняется — нажми Стоп"
            return
        end
        if spinEnabled then
            popupActionStatus.Text = "⚠ Выключи Spin перед флингом"
            return
        end
        popupActionStatus.Text = "⚡ Fling: " .. other.Name .. " (запуск...)"
        doFling(other, function(success)
            if active and clickMenu.Visible and currentClickedPlayer == other then
                popupActionStatus.Text = success
                    and "✓ Попытка завершена (зависит от сервера)"
                    or "⚠ Не удалось завершить Fling"
            end
        end)
    end)
    connect(stopClickBtn.Activated, function()
        stopFling()
        popupActionStatus.Text = "■ Fling остановлен"
    end)
    connect(spClickBtn.Activated, function()
        local other = currentClickedPlayer
        if not other or other.Parent ~= Players then return end
        local id = other.UserId
        superPriorityTargets[id] = not superPriorityTargets[id] or nil
        invalidateTarget()
        refreshPopupButtons()
    end)
    connect(whiteClickBtn.Activated, function()
        local other = currentClickedPlayer
        if not other or other.Parent ~= Players then return end
        local id = other.UserId
        whiteList[id] = not whiteList[id] or nil
        invalidateTarget()
        refreshPopupButtons()
    end)
    connect(colorClickBtn.Activated, function()
        closePlayerPopup()
        if extrasAPI.showMenu then extrasAPI.showMenu("esp") end
    end)
    connect(moreClickBtn.Activated, function()
        closePlayerPopup()
        if extrasAPI.showMenu then extrasAPI.showMenu("playerpopup") end
    end)
    connect(tpClickBtn.Activated, function()
        local other = currentClickedPlayer
        closePlayerPopup()
        if other then teleportToPlayer(other) end
    end)

    -- Мини-меню открываем по короткому тапу, а не по свайпу камеры.
    local tapBegins = {}
    local function getTappedPlayer(position)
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
    connect(UIS.InputBegan, function(input, processed)
        if not active or menu.Visible or clickMenu.Visible or settings.popupEnabled == false then return end
        if processed and UIS:GetFocusedTextBox() then return end
        if input.UserInputType == Enum.UserInputType.Touch
            or input.UserInputType == Enum.UserInputType.MouseButton1 then
            tapBegins[input] = {pos = input.Position, time = os.clock()}
        end
    end)
    connect(UIS.InputEnded, function(input)
        local started = tapBegins[input]
        tapBegins[input] = nil
        if not started or not active or menu.Visible
            or settings.popupEnabled == false then return end
        if (input.Position - started.pos).Magnitude > 16 then return end
        local held = os.clock() - started.time
        if held < math.clamp(tonumber(settings.popupHold) or 0, 0, 1.5) then return end
        local target = getTappedPlayer(input.Position)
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
            openPlayerPopup(target)
        end
    end)
    connect(UIS.WindowFocusReleased, function()
        table.clear(tapBegins)
    end)
    extrasAPI.closePopup = closePlayerPopup
    registerCleanup(function()
        stopFling()
        table.clear(tapBegins)
        popupGeneration = popupGeneration + 1
    end)
    -- ===== FLING TP (ALL PLAYERS): ПО ОДНОЙ ЦЕЛИ =====
    -- Независимая очередь. Остановить можно одной кнопкой.
    local flingAllRunning = false
    local flingAllTicket = 0
    local function stopFlingAll()
        flingAllTicket = flingAllTicket + 1
        flingAllRunning = false
        stopFling()
    end
    local function startFlingAll()
        if flingAllRunning or flingActive then
            status("Fling TP: дождись завершения предыдущего действия")
            return
        end
        if spinEnabled then
            status("Fling TP: сначала выключи Spin")
            return
        end
        local targets = {}
        for _, other in ipairs(Players:GetPlayers()) do
            if other ~= player
                and (not settings.flingAllSkipFriends
                    or friendCache[other] ~= true)
                and (not settings.flingAllSkipWhitelist
                    or not whiteList[other.UserId]) then
                table.insert(targets, other)
            end
        end
        if #targets == 0 then
            status("Fling TP: нет подходящих игроков")
            return
        end
        flingAllRunning = true
        flingAllTicket = flingAllTicket + 1
        local ticket = flingAllTicket
        status("Fling TP: очередь из " .. #targets .. " игроков")
        task.spawn(function()
            for index, other in ipairs(targets) do
                if not active or not flingAllRunning
                    or ticket ~= flingAllTicket then break end
                if other.Parent == Players then
                    local finished = false
                    status("Fling TP: " .. index .. "/" .. #targets
                        .. " — " .. other.Name)
                    doFling(other, function()
                        finished = true
                    end)
                    local deadline = os.clock() + 2.2
                    while active and flingAllRunning
                        and ticket == flingAllTicket
                        and not finished and os.clock() < deadline do
                        task.wait(0.05)
                    end
                    if not finished and flingActive then stopFling() end
                    task.wait(0.12)
                end
            end
            if active and ticket == flingAllTicket then
                flingAllRunning = false
                status("Fling TP: очередь завершена (результат зависит от игры)")
            end
        end)
    end
    -- ===== FLING ВЫБРАННОГО ИГРОКА: ВСТРОЕН В НАШЕ МЕНЮ =====
    -- Принцип поиска по части ника из Synt findTarget().
    do
        local selectedPlayer = nil
        local flingSelectCard, selectInside = uiCard(
            "protection", "⚡  SYNT FLING / ВЫБОР ИГРОКА", 343)
        local searchBox = new("TextBox", selectInside, {
            Name = "TimkaFlingPlayerSearch",
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.new(1, 0, 0, 32),
            BackgroundColor3 = C.panelLight,
            BorderSizePixel = 0, Text = "",
            PlaceholderText = "Имя или часть ника игрока...",
            PlaceholderColor3 = C.muted,
            ClearTextOnFocus = false,
            TextColor3 = C.white, TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
            Font = Enum.Font.Gotham
        })
        corner(searchBox, 9)
        stroke(searchBox, violet, 0.48)
        local selectedStatus = uiStatus(
            selectInside, "Выбери игрока из списка ниже", 37)

        local listSurface = new("CanvasGroup", selectInside, {
            Name = "TimkaFlingPlayerList",
            Position = UDim2.fromOffset(0, 74),
            Size = UDim2.new(1, 0, 0, 127),
            BackgroundColor3 = C.base,
            BackgroundTransparency = 0.48,
            GroupTransparency = 0,
            BorderSizePixel = 0, ClipsDescendants = true
        })
        corner(listSurface, 9)
        local results = new("ScrollingFrame", listSurface, {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = cyan,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.fromOffset(0, 0),
            ScrollingDirection = Enum.ScrollingDirection.Y
        })
        new("UIListLayout", results, {
            Padding = UDim.new(0, 4),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
        new("UIPadding", results, {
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
                local button = new("TextButton", results, {
                    Name = "Target_" .. other.UserId,
                    Size = UDim2.new(1, 0, 0, 29),
                    LayoutOrder = index,
                    BackgroundColor3 = selectedPlayer == other
                        and Color3.fromRGB(24, 101, 119) or C.panelLight,
                    Text = other.DisplayName .. " (@" .. other.Name .. ")",
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextColor3 = C.white,
                    TextSize = 12, Font = Enum.Font.Gotham,
                    BorderSizePixel = 0, AutoButtonColor = false
                })
                corner(button, 7)
                -- Destroy() автоматически отключает событие от старой кнопки.
                button.Activated:Connect(function()
                    if not active or other.Parent ~= Players then return end
                    selectedPlayer = other
                    selectedStatus.Text = "Выбран: " .. other.Name
                    for _, listed in ipairs(renderedButtons) do
                        if listed.Parent then
                            tween(listed, 0.19, {
                                BackgroundColor3 = listed == button
                                    and Color3.fromRGB(24, 101, 119)
                                    or C.panelLight
                            }, Enum.EasingStyle.Sine)
                        end
                    end
                end)
                table.insert(renderedButtons, button)
            end
            -- Переполнение списка не создаёт второго всплывающего окна.
            tween(listSurface, 0.19, {GroupTransparency = 0}, Enum.EasingStyle.Sine)
        end
        connect(searchBox:GetPropertyChangedSignal("Text"), function()
            if not active then return end
            listSurface.GroupTransparency = 0.17
            updateResults()
        end)
        connect(Players.PlayerAdded, updateResults)
        connect(Players.PlayerRemoving, function(other)
            if selectedPlayer == other then
                selectedPlayer = nil
                selectedStatus.Text = "Игрок вышел — выбери другого"
            end
            task.defer(updateResults)
        end)
        local selectFlingButton = uiButton(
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
                selectedStatus.Text = "Fling: " .. other.Name
                doFling(other)
            end, cyan)
        selectFlingButton.Size = UDim2.new(0.70, -3, 0, 35)
        local selectStopButton = uiButton(
            selectInside, "■ СТОП", 214, function()
                stopFling()
                selectedStatus.Text = "Fling остановлен"
            end, C.red)
        selectStopButton.Position = UDim2.new(0.71, 0, 0, 214)
        selectStopButton.Size = UDim2.new(0.29, 0, 0, 35)
        uiLabel(selectInside,
            "Никаких отдельных окон: список и кнопка внутри вкладки «Защита».",
            259, 28)
        updateResults()
    end

    local allCard, allInside = uiCard(
        "protection", "⚡  FLING TP / ВСЕ ИГРОКИ", 215)
    uiLabel(allInside,
        "Обходит цели по очереди. Способ срабатывает не во всех играх.",
        0, 35)
    uiToggle(allInside, "Пропускать друзей", 42,
        settings.flingAllSkipFriends ~= false, function(value)
            settings.flingAllSkipFriends = value
            saveSettings()
        end)
    uiToggle(allInside, "Пропускать белый список", 78,
        settings.flingAllSkipWhitelist ~= false, function(value)
            settings.flingAllSkipWhitelist = value
            saveSettings()
        end)
    local flingAllButton = uiButton(
        allInside, "⚡ FLING TP (ALL PLAYERS)", 118, startFlingAll, cyan)
    flingAllButton.Size = UDim2.new(0.6, -4, 0, 34)
    local stopAllButton = uiButton(
        allInside, "СТОП", 118, stopFlingAll, C.red)
    stopAllButton.Position = UDim2.new(0.61, 0, 0, 118)
    stopAllButton.Size = UDim2.new(0.39, 0, 0, 34)
    registerCleanup(stopFlingAll)

    end


    -- ===== ЧАСТЬ 11: ВИЗУАЛЫ+ / ОСВЕЩЕНИЕ =====
    -- Только локальная графика. Не меняем чужие игровые объекты.
    -- Остальные эффекты добавим отдельными частями.

    Bundle.controller({settings=settings,extras=extrasAPI,connect=connect,new=new,cleanup=registerCleanup,
        player=player,playerGui=playerGui,gui=gui,schema=shaderSchema,looks=shaderLooks,dynamics=shaderDynamics})
    local function applyVisualLighting()
        extrasAPI.graphics.update()
    end
    local lightNames = {default="Графика игры",fullbright="FullBright",warm="Тёплый свет",day="Яркий день",cave="Светлые пещеры"}

    -- ===== КАРТОЧКА 1: ПРЕСЕТЫ ОСВЕЩЕНИЯ =====
    local lightCard, lightInside = uiCard(
        "visuals", "☀  ВИЗУАЛЫ+  /  ОСВЕЩЕНИЕ", 300
    )
    local lightStatus = uiStatus(lightInside, "Режим: графика игры", 0)
    local lightButtons = {}
    local function updateLightStatus()
        lightStatus.Text = "Режим: "
            .. (lightNames[visuals.light] or "Графика игры")
        for mode, button in pairs(lightButtons) do
            button.BackgroundColor3 = extrasAPI.buttonBase[button]()
            button.TextColor3 = visuals.light == mode and cyan or C.white
        end
    end
    extrasAPI.refreshLightUI=updateLightStatus
    local function selectLightMode(mode)
        visuals.light = mode
        applyVisualLighting()
        updateLightStatus()
        saveSettings()
    end
    local function lightChoice(labelText, mode, y, right)
        local b = uiButton(lightInside, labelText, y,
            function() selectLightMode(mode) end,
            mode == "default" and violet or cyan)
        b.Size = UDim2.new(0.49, 0, 0, 34)
        if right then
            b.Position = UDim2.new(0.51, 0, 0, y)
        end
        lightButtons[mode] = b
        extrasAPI.buttonBase = extrasAPI.buttonBase or setmetatable({}, {__mode="k"})
        extrasAPI.buttonBase[b] = function()
            return visuals.light == mode and Color3.fromRGB(23,105,117) or C.panelLight
        end
        return b
    end
    lightChoice("Оригинал", "default", 32, false)
    lightChoice("FullBright", "fullbright", 32, true)
    lightChoice("Тёплый свет", "warm", 74, false)
    lightChoice("Яркий день", "day", 74, true)
    lightChoice("Светлые пещеры", "cave", 116, false)
    uiStepper(lightInside, "Яркость", 164,
        math.clamp(visuals.brightness, 0, 5),
        0, 5, 0.5, 1, function(value)
            visuals.brightness = value
            applyVisualLighting()
            saveSettings()
        end)
    uiLabel(lightInside,
        "Освещение изменяется только у тебя. Игры могут его сбрасывать.",
        211, 35)

    -- ===== КАРТОЧКА 2: КИНО И НОЧНОЕ ЗРЕНИЕ =====
    local postCard, postInside = uiCard(
        "visuals", "✦  ЦВЕТ И ПОСТОБРАБОТКА", 270
    )
    uiToggle(postInside, "Кинематографический режим", 0,
        visuals.cinematic, function(value)
            visuals.cinematic = value
            applyVisualLighting()
            saveSettings()
        end)
    uiToggle(postInside, "Ночное зрение", 38,
        visuals.nightVision, function(value)
            visuals.nightVision = value
            applyVisualLighting()
            saveSettings()
        end)
    uiStepper(postInside, "Контраст", 79,
        math.clamp(visuals.contrast, -1, 1),
        -1, 1, 0.1, 1, function(value)
            visuals.contrast = value
            applyVisualLighting()
            saveSettings()
        end)
    uiStepper(postInside, "Насыщенность", 121,
        math.clamp(visuals.saturation, -1, 1),
        -1, 1, 0.1, 1, function(value)
            visuals.saturation = value
            applyVisualLighting()
            saveSettings()
        end)
    uiButton(postInside, "Повторно применить графику", 167,
        function()
            applyVisualLighting()
            status("ВИЗУАЛЫ+: освещение обновлено")
        end, cyan)
    uiLabel(postInside,
        "Эти эффекты отключаются вместе со скриптом.", 210, 20)

    -- Сохранённые параметры применяем один раз при запуске.
    updateLightStatus()
    applyVisualLighting()


    -- ===== ЧАСТЬ 12: ВИЗУАЛЫ+ / ПОГОДА =====
    -- Локальные частицы возле камеры, без изменения карты.
    local weatherModes = {
        off = "Выключено", rain = "Дождь", heavy = "Ливень",
        snow = "Снег", storm = "Гроза", fog = "Туман"
    }
    local weatherRandom = Random.new()
    local weatherHost = new("Part", Workspace, {
        Name = "TimkaLocalWeather", Size = Vector3.new(44, 1, 44),
        CFrame = CFrame.new(0, -10000, 0),
        Anchored = true, Transparency = 1, CastShadow = false,
        CanCollide = false, CanQuery = false, CanTouch = false
    })
    local weatherEmitter = new("ParticleEmitter", weatherHost, {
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

    local sheltered, roofElapsed = false, 0
    local weatherFollow = function() end
    local function applyWeather()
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
        extrasAPI.graphics.flash = 0
        flashRemaining, stormTimer = 0, 0
        stormDelay = weatherRandom:NextNumber(7, 13)
        applyVisualLighting()
        if mode == "off" or mode == "fog" then weatherFollow(false); return end
        weatherFollow(true)

        local snow = mode == "snow"
        weatherEmitter.Color = ColorSequence.new(
            snow and Color3.fromRGB(245, 250, 255) or color
        )
        extrasAPI.setParticleRate(weatherEmitter, snow and (12 + intensity * 25)
            or (mode == "rain" and (25 + intensity * 35)
            or (45 + intensity * 50)))
        weatherEmitter.Size = NumberSequence.new(
            snow and 0.38 or 0.12
        )
        weatherEmitter.Squash = NumberSequence.new(
            snow and 0 or 0.78
        )
        weatherEmitter.Speed = snow
            and NumberRange.new(4, 7)
            or NumberRange.new(42, 57)
        weatherEmitter.Lifetime = snow
            and NumberRange.new(3, 4.5)
            or NumberRange.new(1.1, 1.7)
        weatherEmitter.Acceleration = snow
            and Vector3.new(2, -3, 0)
            or Vector3.new(0, -24, 0)
        weatherEmitter.SpreadAngle = snow
            and Vector2.new(18, 18)
            or Vector2.new(5, 5)
        weatherEmitter.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.24),
            NumberSequenceKeypoint.new(0.7, 0.32),
            NumberSequenceKeypoint.new(1, 1)
        })
        weatherEmitter.Enabled = not sheltered and visuals.particleDensity > 0
    end

    extrasAPI.applyWeather=applyWeather
    local roofParams = RaycastParams.new()
    roofParams.FilterType = Enum.RaycastFilterType.Exclude
    roofParams.IgnoreWater = true
    connect(player.CharacterAdded, function(character)
        roofParams.FilterDescendantsInstances = {character}
    end)
    roofParams.FilterDescendantsInstances = player.Character and {player.Character} or {}
    local weatherBinding="TimkaWeather53_"..HttpService:GenerateGUID(false)
    local weatherFollowing=false
    local function followWeather()
        if not active or not weatherEmitter.Enabled then return end
        local cam=Workspace.CurrentCamera
        if not cam then return end
        local frame=cam:GetRenderCFrame()
        local pos=frame.Position+frame.LookVector*12+Vector3.new(0,18,0)
        if weatherHost.Position~=pos then weatherHost.CFrame=CFrame.new(pos) end
    end
    weatherFollow = function(enabled)
        if enabled and not weatherFollowing then
            RunService:BindToRenderStep(weatherBinding,Enum.RenderPriority.Camera.Value+1,followWeather)
            weatherFollowing=true
        elseif not enabled and weatherFollowing then
            RunService:UnbindFromRenderStep(weatherBinding)
            weatherFollowing=false
        end
    end
    connect(RunService.Heartbeat,function(dt)
        if not active or not weatherFollowing then return end
        roofElapsed+=dt
        if roofElapsed<.3 then return end
        roofElapsed=0
        local cam=Workspace.CurrentCamera
        if not cam then weatherEmitter.Enabled=false;return end
        local pos=cam:GetRenderCFrame().Position
        local root=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        local probe=root and (root.Position-pos).Magnitude<32 and root.Position or pos
        local covered=Workspace:Raycast(probe,Vector3.new(0,160,0),roofParams)~=nil
        if covered and not sheltered then weatherEmitter:Clear() end
        sheltered=covered
        weatherEmitter.Enabled=not sheltered and visuals.particleDensity>0
    end)
    connect(Workspace:GetPropertyChangedSignal("CurrentCamera"),function()
        roofElapsed=.3
        followWeather()
    end)
    registerCleanup(function() weatherFollow(false) end)
    connect(RunService.Heartbeat, function(dt)
        if not active then return end
        if visuals.fps == "max" then
            if flashRemaining > 0 or extrasAPI.graphics.flash > 0 then
                flashRemaining = 0
                extrasAPI.graphics.flash = 0
                applyVisualLighting()
            end
            return
        end
        if flashRemaining > 0 then
            flashRemaining = flashRemaining - dt
            if flashRemaining <= 0 or sheltered then
                flashRemaining = 0
                extrasAPI.graphics.flash = 0
                applyVisualLighting()
            end
        end
        if visuals.weather ~= "storm" or sheltered then return end
        stormTimer = stormTimer + dt
        if stormTimer < stormDelay then return end
        stormTimer = 0
        stormDelay = weatherRandom:NextNumber(7, 13)
        extrasAPI.graphics.flash = weatherRandom:NextNumber(0.18, 0.38)
        applyVisualLighting()
        flashRemaining = 0.10
    end)

    registerCleanup(function()
        weatherEmitter.Enabled = false
        weatherEmitter:Clear()
        extrasAPI.graphics.flash = 0
        if weatherHost.Parent then weatherHost:Destroy() end
    end)

    -- ===== МЕНЮ ПОГОДЫ =====
    local weatherCard, weatherInside = uiCard(
        "visuals", "☁  ВИЗУАЛЫ+ / ПОГОДА", 329
    )
    local weatherStatus = uiStatus(weatherInside, "Погода выключена", 0)
    local weatherButtons = {}
    local function updateWeatherButtons()
        weatherStatus.Text = "Погода: " .. weatherModes[visuals.weather]
        for mode, button in pairs(weatherButtons) do
            button.BackgroundColor3 = extrasAPI.buttonBase[button]()
            button.TextColor3 = visuals.weather == mode and cyan or C.white
        end
    end
    local function weatherChoice(name, mode, y, right)
        local buttonObject = uiButton(weatherInside, name, y,
            function()
                visuals.weather = mode
                applyWeather()
                updateWeatherButtons()
                saveSettings()
            end, mode == "off" and violet or cyan)
        buttonObject.Size = UDim2.new(0.49, 0, 0, 34)
        if right then
            buttonObject.Position = UDim2.new(0.51, 0, 0, y)
        end
        weatherButtons[mode] = buttonObject
        extrasAPI.buttonBase = extrasAPI.buttonBase or setmetatable({}, {__mode="k"})
        extrasAPI.buttonBase[buttonObject] = function()
            return visuals.weather == mode and Color3.fromRGB(23,105,117) or C.panelLight
        end
    end
    weatherChoice("Выключить", "off", 32, false)
    weatherChoice("Дождь", "rain", 32, true)
    weatherChoice("Ливень", "heavy", 74, false)
    weatherChoice("Снег", "snow", 74, true)
    weatherChoice("Гроза ⚡", "storm", 116, false)
    weatherChoice("Туман", "fog", 116, true)
    uiStepper(weatherInside, "Интенсивность", 163,
        math.clamp(tonumber(visuals.weatherPower) or 0.5, 0.1, 1),
        0.1, 1, 0.1, 1, function(value)
            visuals.weatherPower = value
            applyWeather()
            saveSettings()
        end)
    uiLabel(weatherInside,
        "Локальная погода. Молнии — только вспышки света.", 210, 26)
    uiLabel(weatherInside,
        "Цвет осадков настроим в редакторе цветов.", 247, 22)
    extrasAPI.refreshWeatherUI=updateWeatherButtons
    applyWeather()
    updateWeatherButtons()


    local densityCard, densityInside = uiCard("visuals", "✧  ПЛОТНОСТЬ СВОИХ ЧАСТИЦ", 118)
    uiStepper(densityInside,"Плотность",0,visuals.particleDensity,0,1,0.1,1,function(value)
        visuals.particleDensity = value
        extrasAPI.refreshParticles()
        saveSettings()
    end)
    uiLabel(densityInside,"Регулирует осадки, Aura Ball и другие собственные эффекты.",43,35)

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
    local function applySky() applyVisualLighting() end

    -- ===== МЕНЮ НЕБА =====
    local skyCard, skyInside = uiCard(
        "visuals", "✧  ВИЗУАЛЫ+ / НЕБО", 405
    )
    local skyStatus = uiStatus(skyInside, "Небо: игра", 0)
    local skyButtons = {}
    local function updateSkyButtons()
        for mode, object in pairs(skyButtons) do
            local chosen = visuals.sky == mode
            object.BackgroundColor3 = chosen
                and Color3.fromRGB(26, 102, 120) or C.panelLight
            object.TextColor3 = chosen and cyan or C.white
        end
        skyStatus.Text = "Небо: "
            .. (skyModes[visuals.sky] or "Небо игры")
    end
    local function setSkyMode(mode)
        visuals.sky = mode
        -- Сначала восстанавливаем базовую картинку освещения,
        -- затем поверх неё применяется выбранный пресет неба.
        applyVisualLighting()
        updateSkyButtons()
        saveSettings()
        status("ВИЗУАЛЫ+: " .. skyModes[mode])
    end
    local function skyChoice(caption, mode, y, right)
        local object = uiButton(skyInside, caption, y,
            function() setSkyMode(mode) end,
            mode == "default" and violet or cyan)
        object.Size = UDim2.new(0.49, 0, 0, 34)
        if right then
            object.Position = UDim2.new(0.51, 0, 0, y)
        end
        skyButtons[mode] = object
        extrasAPI.buttonBase = extrasAPI.buttonBase or setmetatable({}, {__mode = "k"})
        extrasAPI.buttonBase[object] = function()
            return visuals.sky == mode and Color3.fromRGB(26, 102, 120) or C.panelLight
        end
    end
    skyChoice("Оригинал", "default", 32, false)
    skyChoice("Чистое небо", "clear", 32, true)
    skyChoice("Рассвет", "sunrise", 74, false)
    skyChoice("Закат", "sunset", 74, true)
    skyChoice("Звёздная ночь", "stars", 116, false)
    skyChoice("Космос", "space", 116, true)
    skyChoice("Аниме", "anime", 158, false)
    skyChoice("Северное сияние", "aurora", 158, true)
    skyChoice("Тёплый Skybox HD", "warmbox", 200, false)
    uiButton(skyInside, "↺  Вернуть небо игры", 246, function()
        setSkyMode("default")
    end, violet)
    uiLabel(skyInside,
        "Тёплый Skybox — настоящий набор из 6 текстур Roblox.",
        293, 29)
    uiLabel(skyInside,
        "Остальные пресеты используют свет, время и звёзды.",
        325, 29)
    extrasAPI.refreshSkyUI=updateSkyButtons
    updateSkyButtons()
    applySky()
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
            local left = new("Attachment", root, {
                Name = "TimkaTrailLeft",
                Position = Vector3.new(-0.55, -0.4, 0.4)
            })
            local right = new("Attachment", root, {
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
                ribbon = new("Trail", root, {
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
                sparks = new("ParticleEmitter", left, {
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
        connect(player.CharacterAdded, function(character)
            task.spawn(function()
                character:WaitForChild("HumanoidRootPart", 10)
                character:WaitForChild("Humanoid", 10)
                if active and character == player.Character then
                    createTrail(character)
                end
            end)
        end)
        connect(player.CharacterRemoving, function(character)
            if trailCharacter == character then clearTrail() end
        end)
        connect(RunService.Heartbeat, function(dt)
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
        registerCleanup(clearTrail)

        extrasAPI.reloadTrail=refreshTrail
        -- ===== КАРТОЧКА СЛЕДОВ =====
        local trailCard, trailInside = uiCard(
            "visuals", "🌈  ВИЗУАЛЫ+ / СЛЕДЫ", 327
        )
        local trailStatus = uiStatus(trailInside, "Следы выключены", 0)
        local trailButtons = {}
        local function updateTrailMenu()
            trailStatus.Text = "След: "
                .. (trailModes[visuals.trail] or "Выключено")
            for mode, object in pairs(trailButtons) do
                local selected = visuals.trail == mode
                object.BackgroundColor3 = selected
                    and Color3.fromRGB(23, 105, 117) or C.panelLight
                object.TextColor3 = selected and cyan or C.white
            end
        end
        local function trailChoice(caption, mode, y, right)
            local object = uiButton(trailInside, caption, y, function()
                visuals.trail = mode
                refreshTrail()
                updateTrailMenu()
                task.delay(0.16, function()
                    if active then updateTrailMenu() end
                end)
                saveSettings()
            end, mode == "off" and violet or cyan)
            object.Size = UDim2.new(0.49, 0, 0, 34)
            if right then
                object.Position = UDim2.new(0.51, 0, 0, y)
            end
            trailButtons[mode] = object
            extrasAPI.buttonBase = extrasAPI.buttonBase or setmetatable({}, {__mode = "k"})
            extrasAPI.buttonBase[object] = function()
                return visuals.trail == mode and Color3.fromRGB(23, 105, 117) or C.panelLight
            end
        end
        trailChoice("Выключить", "off", 32, false)
        trailChoice("🌈 Радуга", "rainbow", 32, true)
        trailChoice("🔥 Огонь", "fire", 74, false)
        trailChoice("⚡ Электро", "electric", 74, true)
        trailChoice("✧ Неон", "neon", 116, false)
        trailChoice("✦ Частицы", "particles", 116, true)
        uiStepper(trailInside, "Длина", 162,
            math.clamp(tonumber(visuals.trailLength) or 1, 0.2, 3),
            0.2, 3, 0.2, 1, function(value)
                visuals.trailLength = value
                if ribbon then ribbon.Lifetime = value end
                saveSettings()
            end)
        uiStepper(trailInside, "Яркость", 205,
            math.clamp(tonumber(visuals.trailBrightness) or 1, 0.5, 4),
            0.5, 4, 0.5, 1, function(value)
                visuals.trailBrightness = value
                if ribbon then ribbon.Brightness = value end
                if sparks then sparks.Brightness = value end
                saveSettings()
            end)
        uiLabel(trailInside,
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
            return own(new("ParticleEmitter", parent, {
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
            local attachment = own(new("Attachment", root, {
                Name = "TimkaAuraAttachment",
                Position = Vector3.new(0, -0.6, 0)
            }))
            local reduced = visuals.fps == "max"
            local emitter = nil

            if mode == "glow" then
                own(new("Highlight", character, {
                    Name = "TimkaAuraGlow", Adornee = character,
                    FillColor = auraColor, OutlineColor = auraColor,
                    FillTransparency = 0.78,
                    OutlineTransparency = 0.12,
                    DepthMode = Enum.HighlightDepthMode.Occluded
                }))
                own(new("PointLight", root, {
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
        connect(player.CharacterAdded, function(character)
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
        connect(player.CharacterRemoving, function(character)
            if auraCharacter == character then clearAura() end
        end)
        registerCleanup(clearAura)

        -- ===== КАРТОЧКА АУР И МАГИИ =====
        local auraCard, auraInside = uiCard(
            "visuals", "✦  ВИЗУАЛЫ+ / АУРЫ И МАГИЯ", 339)
        local auraStatus = uiStatus(auraInside, "Аура выключена", 0)
        local auraButtons = {}
        local function refreshAuraButtons()
            auraStatus.Text = "Аура: "
                .. (auraModes[visuals.aura] or "Выключено")
            for mode, object in pairs(auraButtons) do
                local chosen = visuals.aura == mode
                object.BackgroundColor3 = chosen
                    and Color3.fromRGB(23, 105, 117) or C.panelLight
                object.TextColor3 = chosen and cyan or C.white
            end
        end
        local function auraChoice(caption, mode, y, right)
            local object = uiButton(auraInside, caption, y, function()
                visuals.aura = mode
                refreshAuraVisuals()
                saveSettings()
                task.delay(0.2, function()
                    if active then refreshAuraButtons() end
                end)
            end, mode == "off" and violet or cyan)
            object.Size = UDim2.new(0.49, 0, 0, 34)
            if right then
                object.Position = UDim2.new(0.51, 0, 0, y)
            end
            auraButtons[mode] = object
            extrasAPI.buttonBase = extrasAPI.buttonBase or setmetatable({}, {__mode = "k"})
            extrasAPI.buttonBase[object] = function()
                return visuals.aura == mode and Color3.fromRGB(23, 105, 117) or C.panelLight
            end
        end
        auraChoice("Выключить", "off", 32, false)
        auraChoice("Неоновая аура", "glow", 32, true)
        auraChoice("Искры", "sparks", 74, false)
        auraChoice("Светлячки", "fireflies", 74, true)
        auraChoice("Искры при ходьбе", "steps", 116, false)
        auraChoice("Эффект прыжка", "jumps", 116, true)
        uiToggle(auraInside, "Магическая атмосфера", 169,
            visuals.magic == true, function(value)
                visuals.magic = value
                refreshAuraVisuals()
                saveSettings()
            end)
        uiLabel(auraInside,
            "Магические частицы можно включить вместе с любой аурой.",
            217, 33)
        uiLabel(auraInside,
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
        mode=function() return visuals.fps end,connect=connect,cleanup=registerCleanup,heartbeat=RunService.Heartbeat})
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
                    or C.panelLight
                buttonObject.TextColor3 = selected and cyan or C.white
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

            applyVisualLighting()
            applyWeather()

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
        local fpsCard, fpsInside = uiCard(
            "visuals", "🚀  ВИЗУАЛЫ+ / FPS BOOST", 306
        )
        fpsStatus = uiStatus(
            fpsInside, "Режим: выключено", 0
        )

        local function fpsChoice(caption, mode, y, right)
            local object = uiButton(fpsInside, caption, y,
                function()
                    setFpsVisualMode(mode, true)
                    task.delay(0.16, function()
                        if active then refreshFpsButtons() end
                    end)
                end, mode == "max" and violet or cyan)

            object.Size = UDim2.new(0.49, 0, 0, 34)
            if right then
                object.Position = UDim2.new(0.51, 0, 0, y)
            end
            fpsButtons[mode] = object
            extrasAPI.buttonBase = extrasAPI.buttonBase or setmetatable({}, {__mode = "k"})
            extrasAPI.buttonBase[object] = function()
                return visuals.fps == mode and Color3.fromRGB(23, 105, 117) or C.panelLight
            end
        end

        fpsChoice("Выключено", "off", 34, false)
        fpsChoice("✨ Красота", "beauty", 34, true)
        fpsChoice("⚖ Баланс", "balance", 77, false)
        fpsChoice("🚀 Максимум FPS", "max", 77, true)

        fpsCounterLabel = uiStatus(
            fpsInside, "Текущий FPS: измерение...", 125
        )
        uiLabel(fpsInside,
            "Баланс уменьшает частицы и тяжёлые эффекты.",
            162, 23
        )
        uiLabel(fpsInside,
            "Максимум FPS дополнительно отключает тени.",
            186, 23
        )
        uiButton(fpsInside, "↺  Восстановить графику", 218,
            function()
                setFpsVisualMode("off", true)
            end, violet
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
        connect(RunService.RenderStepped, function(dt)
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
            if menu.Visible and pages.visuals.Visible then
                fpsCounterLabel.Text = "Текущий FPS: " .. rounded
            end
            if menu.Visible and extrasAPI.fpsLabel and extrasAPI.fpsLabel.Visible then
                extrasAPI.fpsLabel.Text = tostring(rounded) .. " FPS"
            end
            publish(fps, elapsed)
        end)
        registerCleanup(function() table.clear(subscribers) end)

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

        local colorCard, colorInside = uiCard(
            "visuals", "🎨  ВИЗУАЛЫ+ / РЕДАКТОР ЦВЕТОВ", 430
        )
        local colorStatus = uiStatus(
            colorInside, "Выбери эффект для изменения цвета", 0
        )

        local colorPreview = new("Frame", colorInside, {
            Position = UDim2.fromOffset(0, 205),
            Size = UDim2.new(1, 0, 0, 37),
            BackgroundColor3 = cyan,
            BorderSizePixel = 0
        })
        corner(colorPreview, 9)
        stroke(colorPreview, C.white, 0.4)

        local hexLabel = new("TextBox", colorPreview, {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Text = "#00FFFF", ClearTextOnFocus = false,
            TextColor3 = C.white,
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
                    and Color3.fromRGB(24, 111, 125) or C.panelLight
                object.TextColor3 = selected and cyan or C.white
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
        connect(hexLabel.FocusLost, function()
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

            local object = uiButton(colorInside, name, y,
                function()
                    selectedColorKey = key
                    renderColorEditor()
                    task.delay(0.16, function()
                        if active then renderColorEditor() end
                    end)
                end, cyan)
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
            local holder = uiRow(colorInside, y, 35)

            local caption = new("TextLabel", holder, {
                Size = UDim2.new(1, -125, 1, 0),
                BackgroundTransparency = 1,
                TextColor3 = C.white,
                TextSize = 12,
                Font = Enum.Font.GothamBold,
                TextXAlignment = Enum.TextXAlignment.Left
            })
            rgbLabels[index] = caption

            for buttonIndex, direction in ipairs({-1, 1}) do
                local object = new("TextButton", holder, {
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(
                        1, -((2 - buttonIndex) * 50), 0.5, 0
                    ),
                    Size = UDim2.fromOffset(42, 29),
                    BackgroundColor3 = C.panelLight,
                    Text = direction < 0 and "−" or "+",
                    TextColor3 = cyan,
                    TextSize = 19,
                    Font = Enum.Font.GothamBold,
                    AutoButtonColor = false
                })
                corner(object, 8)
                stroke(object, violet, 0.45)

                local channel = index
                local delta = direction
                connect(object.Activated, function()
                    changeColorChannel(channel, delta)
                end)
            end
        end

        -- ===== ГОТОВАЯ ЦВЕТОВАЯ ПАЛИТРА =====
        local paletteCard, paletteInside = uiCard(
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

            local object = uiButton(paletteInside, name, y,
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

        uiButton(paletteInside, "↺  Стандартный цвет", 129,
            function()
                visuals[selectedColorKey] = table.clone(
                    colorDefaults[selectedColorKey]
                )
                renderColorEditor()
                applyEditedColor()
                saveSettings()
                status("Стандартный цвет восстановлен")
            end, violet)

        uiLabel(paletteInside,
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

        -- ScreenGui может обновить размеры не сразу после запуска.
        local function screenSize()
            local size = gui.AbsoluteSize
            if size.X < 100 or size.Y < 100 then
                local cam = Workspace.CurrentCamera
                size = cam and cam.ViewportSize or Vector2.new(800, 360)
            end
            return size
        end

        local function clampWindow()
            local bounds = screenSize()
            local w = menu.Size.X.Offset
            local h = menu.Size.Y.Offset
            local halfW, halfH = w / 2, h / 2
            local x = menu.Position.X.Offset
            local y = menu.Position.Y.Offset
            x = math.clamp(x, halfW, math.max(halfW, bounds.X - halfW))
            y = math.clamp(y, halfH, math.max(halfH, bounds.Y - halfH))
            menu.Position = UDim2.fromOffset(x, y)
        end

        local function clampLaunchButton()
            local bounds = screenSize()
            local w, h = openButton.Size.X.Offset, openButton.Size.Y.Offset
            local x = math.clamp(openButton.Position.X.Offset,
                0, math.max(0, bounds.X - w))
            local y = math.clamp(openButton.Position.Y.Offset,
                0, math.max(0, bounds.Y - h))
            openButton.Position = UDim2.fromOffset(x, y)
        end

        local function fitLandscape()
            if not active then return end
            local bounds = screenSize()
            local minW = math.min(430, math.max(230, bounds.X - 18))
            local minH = math.min(275, math.max(175, bounds.Y - 16))
            local maxW = math.max(minW, bounds.X - 18)
            local maxH = math.max(minH, bounds.Y - 16)
            local width = math.clamp(tonumber(settings.menuWidth) or 950,
                minW, maxW)
            local height = math.clamp(tonumber(settings.menuHeight) or 515,
                minH, maxH)
            menu.Size = UDim2.fromOffset(width, height)
            local navWidth = width < 550 and 132 or
                (width < 780 and 188 or 235)
            sidebar.Size = UDim2.new(0, navWidth, 1, 0)
            content.Position = UDim2.fromOffset(navWidth + 12, 0)
            content.Size = UDim2.new(1, -(navWidth + 12), 1, 0)
            dragArea.TextSize = width < 580 and 12 or
                (width < 860 and 14 or 17)
            if extrasAPI.fpsLabel then
                extrasAPI.fpsLabel.Visible = settings.fpsOverlay ~= false
                extrasAPI.fpsLabel.Size = UDim2.fromOffset(
                    width < 580 and 56 or 94, 31)
                extrasAPI.fpsLabel.Position = UDim2.new(1,
                    width < 580 and -153 or -193, 0, 24)
            end
            if not layoutReady then
                menu.Position = UDim2.fromOffset(
                    math.floor(bounds.X / 2), math.floor(bounds.Y / 2))
                layoutReady = true
            end
            clampWindow()
            clampLaunchButton()
        end

        extrasAPI.setWindowSize=function(width,height)
            settings.menuWidth=math.clamp(width,230,1100)
            settings.menuHeight=math.clamp(height,175,950)
            settings.shaders.menuWidth,settings.shaders.menuHeight=settings.menuWidth,settings.menuHeight
            fitLandscape()
            if extrasAPI.syncWidth then extrasAPI.syncWidth(settings.menuWidth) end
            if extrasAPI.syncHeight then extrasAPI.syncHeight(settings.menuHeight) end
        end
        -- AnchorPoint = центр: окно не уползает при смене масштаба.
        menu.AnchorPoint = Vector2.new(0.5, 0.5)
        menu.Position = UDim2.fromOffset(400, 180)
        fitLandscape()
        connect(gui:GetPropertyChangedSignal("AbsoluteSize"), fitLandscape)
        connect(Workspace:GetPropertyChangedSignal("CurrentCamera"), function()
            task.defer(fitLandscape)
        end)

        -- Переключение меню отменяет старые анимации, чтобы не было рывка.
        local windowTweens = {}
        local function windowTween(object, time, values, style, direction)
            local animation = tween(object,time,values,style,direction)
            table.insert(windowTweens,animation)
            return animation
        end
        registerCleanup(function()
            for _, animation in ipairs(windowTweens) do animation:Cancel() end
        end)
        local function setMenuOpen(open)
            if not active or menuTargetOpen == open then return end
            menuTargetOpen = open
            for _, animation in ipairs(windowTweens) do animation:Cancel() end
            table.clear(windowTweens)
            transitionId = transitionId + 1
            local id = transitionId
            local baseTransparency = math.clamp(
                tonumber(settings.menuTransparency) or 0, 0, 0.30)
            if open then
                fitLandscape()
                if not menu.Visible then
                    menuScale.Scale = 0.95
                    menu.BackgroundTransparency = math.min(0.30, baseTransparency+0.15)
                    pageHost.GroupTransparency = 0.65
                end
                menu.Visible = true
                windowTween(menuScale, 0.25, {Scale=1}, Enum.EasingStyle.Quint)
                windowTween(menu, 0.35, {BackgroundTransparency=baseTransparency},
                    Enum.EasingStyle.Sine)
                windowTween(pageHost, 0.24, {GroupTransparency=0},
                    Enum.EasingStyle.Sine)
                windowTween(menuStroke, 0.39, {Transparency=0.04}, Enum.EasingStyle.Sine)
                windowTween(openButton, 0.2, {BackgroundTransparency=0.12})
            else
                dragInput = nil
                windowTween(menuScale, 0.29, {Scale=0.95},
                    Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                windowTween(menu, 0.29, {
                    BackgroundTransparency=math.min(0.30,baseTransparency+0.18)
                }, Enum.EasingStyle.Sine)
                windowTween(pageHost, 0.22, {GroupTransparency=0.88},
                    Enum.EasingStyle.Sine)
                windowTween(menuStroke, 0.29, {Transparency=0.65})
                windowTween(openButton, 0.22, {BackgroundTransparency=0})
                task.delay(0.31, function()
                    if active and transitionId==id and not menuTargetOpen then
                        menu.Visible = false
                    end
                end)
            end
        end

        extrasAPI.showMenu = function(pageId)
            if pageId and pages[pageId] then setPage(pageId) end
            setMenuOpen(true)
        end
        -- Маленькая кнопка двигается и открывает окно только по тапу.
        connect(openButton.InputBegan, function(input)
            if buttonInput then return end
            if input.UserInputType == Enum.UserInputType.Touch
                or input.UserInputType == Enum.UserInputType.MouseButton1 then
                buttonInput, buttonStart = input, input.Position
                buttonOrigin, buttonMoved = openButton.Position, false
            end
        end)
        connect(UIS.InputChanged, function(input)
            if not buttonInput then return end
            local touch = buttonInput.UserInputType == Enum.UserInputType.Touch
            if (touch and input ~= buttonInput)
                or (not touch and input.UserInputType
                    ~= Enum.UserInputType.MouseMovement) then return end
            local delta = input.Position - buttonStart
            if delta.Magnitude > 7 then buttonMoved = true end
            if buttonMoved then
                openButton.Position = UDim2.fromOffset(
                    buttonOrigin.X.Offset + delta.X,
                    buttonOrigin.Y.Offset + delta.Y)
                clampLaunchButton()
            end
        end)
        connect(UIS.InputEnded, function(input)
            if input ~= buttonInput then return end
            if (input.Position - buttonStart).Magnitude > 7 then
                buttonMoved = true
            end
            if buttonMoved then suppressButtonUntil = os.clock() + 0.3 end
            buttonInput, buttonStart, buttonOrigin = nil, nil, nil
            buttonMoved = false
            clampLaunchButton()
        end)
        connect(openButton.Activated, function()
            if buttonMoved or os.clock() < suppressButtonUntil then return end
            setMenuOpen(not menuTargetOpen)
        end)
        connect(closeButton.Activated, function() setMenuOpen(false) end)
        connect(minimizeButton.Activated, function() setMenuOpen(false) end)

        -- Перетаскивание окна только за шапку, чтобы не мешать скроллу.
        connect(dragArea.InputBegan, function(input)
            if dragInput then return end
            if input.UserInputType == Enum.UserInputType.Touch
                or input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragInput, dragStart = input, input.Position
                dragOrigin = menu.Position
                dragMoved = false
            end
        end)
        connect(UIS.InputChanged, function(input)
            if not dragInput or not menuTargetOpen then return end
            local touch = dragInput.UserInputType == Enum.UserInputType.Touch
            if (touch and input ~= dragInput)
                or (not touch and input.UserInputType
                    ~= Enum.UserInputType.MouseMovement) then return end
            local delta = input.Position - dragStart
            if delta.Magnitude > 5 then dragMoved = true end
            if dragMoved then
                menu.Position = UDim2.fromOffset(
                    dragOrigin.X.Offset + delta.X,
                    dragOrigin.Y.Offset + delta.Y)
                clampWindow()
            end
        end)
        connect(UIS.InputEnded, function(input)
            if input == dragInput then
                dragInput, dragStart, dragOrigin = nil, nil, nil
                dragMoved = false
            end
        end)
        connect(UIS.WindowFocusReleased, function()
            dragInput, buttonInput = nil, nil
            dragMoved, buttonMoved = false, false
        end)

        -- Потяни правый нижний угол: размер сохраняется между запусками.
        do
            local grip = new("TextButton", menu, {
                Name = "TimkaResizeGrip", Size = UDim2.fromOffset(43, 43),
                AnchorPoint = Vector2.new(1, 1),
                Position = UDim2.new(1, 1, 1, 1),
                BackgroundTransparency = 1, Text = "◢",
                TextColor3 = Color3.fromRGB(241, 75, 255),
                TextSize = 31, Font = Enum.Font.GothamBold,
                AutoButtonColor = false, ZIndex = 35
            })
            local movingInput, movingOrigin, movingSize, movingCenter
            connect(grip.InputBegan, function(input)
                local typ = input.UserInputType
                if typ ~= Enum.UserInputType.Touch and
                    typ ~= Enum.UserInputType.MouseButton1 then return end
                movingInput, movingOrigin = input, input.Position
                movingSize, movingCenter = menu.AbsoluteSize, menu.Position
            end)
            connect(UIS.InputChanged, function(input)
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
                local w = math.clamp(movingSize.X + delta.X,
                    minW, math.max(minW, bounds.X-18))
                local h = math.clamp(movingSize.Y + delta.Y,
                    minH, math.max(minH, bounds.Y-16))
                settings.menuWidth, settings.menuHeight = w, h
                menu.Position = UDim2.fromOffset(
                    movingCenter.X.Offset + (w-movingSize.X)/2,
                    movingCenter.Y.Offset + (h-movingSize.Y)/2)
                extrasAPI.setWindowSize(w,h)
            end)
            connect(UIS.InputEnded, function(input)
                if input ~= movingInput then return end
                movingInput = nil
                saveSettings()
            end)
            local themePage = pages.themes
            if themePage then
                local card, inner = uiCard("themes", "▣  РАЗМЕР ОКНА", 125)
                uiLabel(inner, "Потяни ◢ в правом нижнем углу окна", 0, 27)
                uiButton(inner, "↺  Стандартный размер", 33, function()
                    extrasAPI.setWindowSize(950,515)
                    saveSettings()
                end, cyan)
            end
        end

        -- Переключаем вкладки через плавный fade-out и fade-in.
        local pageScale = new("UIScale", pageHost, {Scale = 1})
        local oldSetPage = setPage
        local pageFade, pageZoom
        setPage = function(id)
            if not pages[id] then return end
            if pageFade then pageFade:Cancel() end
            if pageZoom then pageZoom:Cancel() end
            local changed = currentPage ~= id
            oldSetPage(id)
            if changed and menu.Visible then
                pageHost.GroupTransparency = menu.Visible and 0.2 or 0
                pageScale.Scale = 0.985
                pageFade = tween(pageHost, 0.22, {GroupTransparency = 0}, Enum.EasingStyle.Sine)
                pageZoom = tween(pageScale, 0.22, {Scale = 1}, Enum.EasingStyle.Quint)
            else
                pageHost.GroupTransparency = 0
                pageScale.Scale = 1
            end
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
        local themeCard, themeInside = uiCard(
            "themes", "◈  ТЕМА МЕНЮ", 304)
        local themeStatus = uiStatus(themeInside, "Тема: голубой неон", 0)
        local themeButtons = {}
        local function applyTheme(name)
            local preset = themePresets[name] or themePresets.cyan
            cyan, violet = preset[2], preset[3]
            extrasAPI.applyThemePalette(cyan, violet)
            local headerGradient = headerLine:FindFirstChildOfClass("UIGradient")
            if headerGradient then
                headerGradient.Color = ColorSequence.new(cyan, violet)
            end
            themeStatus.Text = "Тема: " .. preset[1]
            settings.theme = name
            for key, object in pairs(themeButtons) do
                object.BackgroundColor3 = key == name
                    and Color3.fromRGB(24, 103, 120) or C.panelLight
            end
            setPage(currentPage)
        end
        for index, item in ipairs({
            {"cyan", "Голубой неон"},
            {"purple", "Фиолетовый"},
            {"green", "Изумрудный"}
        }) do
            local key, caption = item[1], item[2]
            local object = uiButton(themeInside, caption,
                33 + (index - 1) * 44, function()
                    applyTheme(key)
                    saveSettings()
                end, themePresets[key][2])
            themeButtons[key] = object
        end
        uiLabel(themeInside,
            "По умолчанию непрозрачное меню с ярким текстом.",
            172, 30)
        uiStepper(themeInside, "Прозрачность фона", 209,
            math.clamp(tonumber(settings.menuTransparency) or 0, 0, 0.30),
            0, 0.30, 0.05, 2, function(value)
                settings.menuTransparency = value
                menu.BackgroundTransparency = value
                saveSettings()
            end)
        extrasAPI.reloadInterface=function()
            applyTheme(settings.theme)
            menu.BackgroundTransparency=math.clamp(settings.menuTransparency,0,.3)
            extrasAPI.setWindowSize(settings.menuWidth,settings.menuHeight)
            if settings.popupEnabled==false and extrasAPI.closePopup then extrasAPI.closePopup() end
        end
        extrasAPI.reloadInterface()
    end


    -- ===== ЧАСТЬ 20: УПРАВЛЕНИЕ МИНИ-МЕНЮ И FPS =====
    do
        local c, inside = uiCard("playerpopup", "◎  НАСТРОЙКИ МИНИ-МЕНЮ ИГРОКА", 349)
        uiToggle(inside, "Включить мини-меню игрока", 2,
            settings.popupEnabled ~= false, function(value)
                settings.popupEnabled = value
                if not value and extrasAPI.closePopup then extrasAPI.closePopup() end
                saveSettings()
            end)
        uiToggle(inside, "Выбор игрока через стены", 41,
            settings.popupBehindWalls == true, function(value)
                settings.popupBehindWalls = value
                saveSettings()
            end)
        uiToggle(inside, "Открывать по центру экрана", 80,
            settings.popupCenter == true, function(value)
                settings.popupCenter = value
                saveSettings()
            end)
        uiStepper(inside, "Удержание (сек)", 125,
            math.clamp(tonumber(settings.popupHold) or 0, 0, 1.5),
            0, 1.5, 0.1, 1, function(value)
                settings.popupHold = value
                saveSettings()
            end)
        uiStepper(inside, "Радиус выбора (px)", 170,
            math.clamp(tonumber(settings.popupRadius) or 35, 12, 90),
            15, 90, 5, 0, function(value)
                settings.popupRadius = value
                saveSettings()
            end)
        uiLabel(inside, "0 сек = короткое касание; чем больше радиус, тем легче выбрать цель.", 216, 46)
        uiLabel(inside, "Через стены: только персонажи, загруженные твоим клиентом.", 259, 37)

        local fpsC, fpsIn = uiCard("home", "◉  СЧЁТЧИК FPS", 115)
        uiToggle(fpsIn, "Показывать FPS в шапке меню", 0,
            settings.fpsOverlay ~= false, function(value)
                settings.fpsOverlay = value
                if extrasAPI.fpsLabel then extrasAPI.fpsLabel.Visible = value end
                saveSettings()
            end)
        uiLabel(fpsIn, "Показания берутся из существующего счётчика, без лишнего цикла.", 40, 34)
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
            return table.remove(pool) or new("Part", nil, {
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
                live[p] = tween(p, life, {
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
        connect(player.CharacterAdded, watchJump)
        if player.Character then watchJump(player.Character) end
        local jc, ji = uiCard("visuals", "◎  JUMP CIRCLE", 241)
        uiToggle(ji, "Круг при прыжке", 0, visuals.jumpCircle == true,
            function(v) visuals.jumpCircle = v; saveSettings() end)
        uiStepper(ji, "Размер кольца", 41,
            math.clamp(tonumber(visuals.jumpRadius) or 3, 1.5, 8),
            1.5, 8, 0.5, 1, function(v)
                visuals.jumpRadius = v; saveSettings()
            end)
        uiStepper(ji, "Время свечения", 84,
            math.clamp(tonumber(visuals.jumpLife) or 0.65, 0.25, 1.5),
            0.25, 1.5, 0.05, 2, function(v)
                visuals.jumpLife = v; saveSettings()
            end)
        uiButton(ji, "◎  Проверить кольцо", 128, function() spawnCircle(true) end, cyan)
        uiLabel(ji, "Цвет Jump Circle доступен в редакторе RGB.", 171, 25)
        registerCleanup(function()
            if jumpHumanoidConnection then jumpHumanoidConnection:Disconnect() end
            clearCircles()
        end)
    end
    -- ===== ЧАСТЬ 23: HD / ULTRA HD / АТМОСФЕРА / ВРЕМЯ =====
    do
        local hdNames = {original = "Оригинал", hd = "HD",
            ultra = "Ultra HD", film = "Кино"}
        extrasAPI.hdNames = hdNames
        local function applyHD() applyVisualLighting() end
        extrasAPI.refreshHD = applyHD
        extrasAPI.resetHD = function() extrasAPI.graphics.reset() end

        local gCard, gInside = uiCard("visuals", "✦  HD И ULTRA HD", 312)
        extrasAPI.hdStatus = uiStatus(gInside, "Графика: Оригинал", 0)
        local function graphicsChoice(title, mode, y, right)
            local button = uiButton(gInside, title, y, function()
                visuals.hd = mode
                applyVisualLighting()
                applyWeather()
                saveSettings()
            end, mode == "ultra" and violet or cyan)
            button.Size = UDim2.new(0.49, 0, 0, 34)
            if right then button.Position = UDim2.new(0.51, 0, 0, y) end
        end
        graphicsChoice("Оригинал", "original", 34, false)
        graphicsChoice("HD", "hd", 34, true)
        graphicsChoice("Ultra HD", "ultra", 76, false)
        graphicsChoice("Кино", "film", 76, true)
        uiStepper(gInside, "Сила улучшений", 120,
            math.clamp(tonumber(visuals.hdStrength) or 0.6, 0, 1),
            0, 1, 0.1, 1, function(v)
                visuals.hdStrength = v
                applyHD(); saveSettings()
            end)
        uiLabel(gInside, "Это локальная постобработка, не новые HD-текстуры.", 164, 37)
        uiLabel(gInside, "При максимальном FPS HD временно подавляется.", 213, 35)

        local aCard, aInside = uiCard("visuals", "☀  ЖИВАЯ АТМОСФЕРА", 260)
        uiToggle(aInside, "Атмосферная дымка", 0,
            visuals.ambientEnabled == true, function(v)
                visuals.ambientEnabled = v
                applyVisualLighting(); applyWeather(); saveSettings()
            end)
        uiStepper(aInside, "Сила атмосферы", 43,
            math.clamp(tonumber(visuals.ambientStrength) or 0.4,0,1),
            0, 1, 0.1, 1, function(v)
                visuals.ambientStrength = v
                applyVisualLighting(); applyWeather(); saveSettings()
            end)
        uiToggle(aInside, "Плавная смена дня и ночи", 86,
            visuals.skyCycle == true, function(v)
                visuals.skyCycle = v
                applyVisualLighting()
                saveSettings()
            end)
        uiStepper(aInside, "Цикл (мин)", 129,
            math.clamp(tonumber(visuals.skyCycleMinutes) or 10,2,60),
            2, 60, 2, 0, function(v)
                visuals.skyCycleMinutes = v
                saveSettings()
            end)
        uiLabel(aInside, "Время плавно меняется только локально. Игра может его переопределять.", 176, 38)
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
        connect(player.CharacterAdded, watchSkin)
        if player.Character then watchSkin(player.Character) end
        local sCard, sInside = uiCard("visuals", "◐  ПРОЗРАЧНЫЙ СКИН", 226)
        local _, _, setSkinToggle = uiToggle(sInside, "Полупрозрачный персонаж", 0,
            visuals.skinEnabled == true, function(v)
                visuals.skinEnabled = v
                applySkin(); saveSettings()
            end)
        uiToggle(sInside, "Включить аксессуары", 40,
            visuals.skinAll == true, function(v)
                visuals.skinAll = v
                applySkin(); saveSettings()
            end)
        uiStepper(sInside, "Прозрачность", 81,
            math.clamp(tonumber(visuals.skinOpacity) or 0.45,0,0.95),
            0,0.95,0.05,2, function(v)
                visuals.skinOpacity = v
                applySkin(); saveSettings()
            end)
        uiButton(sInside, "↺ Восстановить скин", 128, function()
            visuals.skinEnabled = false
            resetSkin(); saveSettings()
            setSkinToggle(false, false)
            status("Скин восстановлен.")
        end, violet)
        uiLabel(sInside, "RGB-цвет кожи/аксессуаров — в редакторе цветов.", 170, 27)
        registerCleanup(function()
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
                local att=new("Attachment",orb,{})
                nodes[#nodes+1]={att=att,unit=basis:VectorToWorldSpace(Vector3.new(math.cos(a),0,math.sin(a))*radius),
                    axis=basis:VectorToWorldSpace(Vector3.new(-math.sin(a),0,math.cos(a))),offset=Vector3.new(0,height,0)}
                points[i+1]=att
            end
            for i=1,4 do
                local b=new("Beam",orb,{Attachment0=points[i],Attachment1=points[i%4+1],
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
            orb=new("Part",Workspace,{Name="TimkaAuraSphere",Shape=Enum.PartType.Ball,Material=Enum.Material.ForceField,
                Anchored=true,CanCollide=false,CanTouch=false,CanQuery=false,CastShadow=false,CFrame=CFrame.new(root.Position)})
            light=new("PointLight",orb,{Shadows=false})
            if visuals.auraRingEnabled then contour(0,-2.55) end
            if visuals.auraArcsEnabled then contour(math.rad(57),0) end
            if visuals.auraParticlesEnabled then
                local att=new("Attachment",orb,{})
                sparks=new("ParticleEmitter",att,{Name="TimkaOrbSparkles",Rate=12,LightEmission=1,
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
        connect(player.CharacterRemoving,function(char) if owner==char then deleteOrb() end end)
        local function watch(char)
            task.spawn(function()
                char:WaitForChild("HumanoidRootPart",10)
                if active and player.Character==char then refreshOrb() end
            end)
        end
        connect(player.CharacterAdded,watch)
        if player.Character then watch(player.Character) end

        local bc, bi = uiCard("visuals", "✦  AURA BALL / МАГИЧЕСКИЕ КОЛЬЦА", 414)
        local _, _, setOrbToggle = uiToggle(bi, "Включить Aura Ball", 0,
            visuals.auraBallEnabled == true, function(v)
                visuals.auraBallEnabled = v
                refreshOrb(); saveSettings()
            end)
        uiToggle(bi, "Круги под ногами", 39,
            visuals.auraRingEnabled ~= false, function(v)
                visuals.auraRingEnabled = v
                refreshOrb(); saveSettings()
            end)
        uiToggle(bi, "Вращающиеся световые ленты", 78,
            visuals.auraArcsEnabled ~= false, function(v)
                visuals.auraArcsEnabled = v
                refreshOrb(); saveSettings()
            end)
        uiToggle(bi, "Звёзды и частицы", 117,
            visuals.auraParticlesEnabled ~= false, function(v)
                visuals.auraParticlesEnabled = v
                refreshOrb(); saveSettings()
            end)
        uiStepper(bi, "Размер", 156,
            math.clamp(tonumber(visuals.auraBallSize) or 5,2,12),
            2,12,1,0,function(v)
                visuals.auraBallSize = v; restyle(); saveSettings()
            end)
        uiStepper(bi, "Свечение", 198,
            math.clamp(tonumber(visuals.auraBallGlow) or 0.75,0,1),
            0,1,0.1,1,function(v)
                visuals.auraBallGlow = v; restyle(); saveSettings()
            end)
        uiButton(bi, "✧ Белая энергия", 242, function()
            visuals.auraBallColor = {240,248,255}
            visuals.auraBallEnabled = true
            setOrbToggle(true, false)
            if orb then restyle() else refreshOrb() end
            if extrasAPI.colorEditor then extrasAPI.colorEditor() end
            saveSettings()
        end, cyan)
        uiButton(bi, "✦ Розовая магия", 281, function()
            visuals.auraBallColor = {255,80,225}
            visuals.auraBallEnabled = true
            setOrbToggle(true, false)
            if orb then restyle() else refreshOrb() end
            if extrasAPI.colorEditor then extrasAPI.colorEditor() end
            saveSettings()
        end, violet)
        uiStepper(bi,"Вращение",323,visuals.auraSpin,0,5,0.1,1,function(v)
            visuals.auraSpin=v
            saveSettings()
        end)
        registerCleanup(deleteOrb)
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
            return new("TextLabel", parent, {
                Position = position, Size = size, BackgroundTransparency = 1,
                Text = text, TextColor3 = color or WHITE,
                Font = font or Enum.Font.GothamBold, TextSize = textSize or 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                ZIndex = z or 13
            })
        end
        local function edge(object, col, fade, thick)
            return stroke(object, col or ICE, fade or 0.06, thick or 1.9)
        end
        local function glass(parent, position, size, col, z)
            local f = new("Frame", parent, {
                Position = position, Size = size,
                BackgroundColor3 = col or TILE, BorderSizePixel = 0,
                BackgroundTransparency = 0.02, ZIndex = z or 12,
                ClipsDescendants = false
            })
            corner(f, 12)
            edge(f, Color3.fromRGB(99, 90, 255), 0.13, 1.45)
            return f
        end
        local function hotGlow(object, color, radius)
            local haloFrame = new("Frame", object, {
                Name = "SketchHalo", Position = UDim2.fromOffset(-2, -2),
                Size = UDim2.new(1, 4, 1, 4),
                BackgroundTransparency = 1, BorderSizePixel = 0,
                ZIndex = math.max(1, (object.ZIndex or 5) - 1)
            })
            corner(haloFrame, radius or 12)
            edge(haloFrame, color, 0.86, 6)
            return haloFrame
        end
        -- Заголовок из эскиза: два оттенка, корона, яркое стекло.
        header.Size = UDim2.new(1, 0, 0, 80)
        header.BackgroundColor3 = BACK
        menu.BackgroundColor3 = BACK
        menuStroke.Color = ICE
        menuStroke.Thickness = 3
        neonBackdrop.BackgroundColor3 = BACK
        headerEmblem.Text = "♛"
        headerEmblem.TextSize = 29
        headerEmblem.BackgroundColor3 = Color3.fromRGB(9, 4, 42)
        headerEmblem.TextColor3 = ICE
        headerEmblem.Position = UDim2.fromOffset(13, 17)
        headerEmblem.Size = UDim2.fromOffset(48, 48)
        dragArea.Text = "◆  ОТ ТИМКИ  |"
        dragArea.TextColor3 = WHITE
        dragArea.TextStrokeColor3 = HOT
        dragArea.TextStrokeTransparency = 0.56
        dragArea.Position = UDim2.fromOffset(72, 0)
        dragArea.Size = UDim2.fromOffset(171, 80)
        dragArea.TextSize = 20
        hotGlow(headerEmblem, ICE, 14)
        local edition = makeLabel(header, "NEON EDITION",
            UDim2.fromOffset(243, 20), UDim2.fromOffset(240, 39),
            HOT, Enum.Font.GothamBold, 19, 10)
        edition.Text = "NEON EDITION 5.4"
        edition.TextStrokeColor3 = HOT
        edition.TextStrokeTransparency = .58
        local logoLightning = makeLabel(header, "◢",
            UDim2.fromOffset(48, 44), UDim2.fromOffset(24, 25),
            ICE, Enum.Font.GothamBold, 20, 11)
        local crown = makeLabel(header, "♛",
            UDim2.fromOffset(81, 5), UDim2.fromOffset(41, 26),
            HOT, Enum.Font.GothamBold, 20, 11)
        crown.TextStrokeColor3 = ICE
        crown.TextStrokeTransparency = .54
        local fpsOutline = edge(extrasAPI.fpsLabel, HOT, 0.09, 1.5)
        extrasAPI.fpsLabel.Position = UDim2.new(1, -193, 0, 24)
        extrasAPI.fpsLabel.TextColor3 = ICE
        extrasAPI.fpsLabel.BackgroundColor3 = Color3.fromRGB(8, 6, 38)
        minimizeButton.Position = UDim2.new(1, -87, 0, 22)
        closeButton.Position = UDim2.new(1, -44, 0, 22)
        minimizeButton.BackgroundColor3 = Color3.fromRGB(11, 7, 48)
        closeButton.BackgroundColor3 = Color3.fromRGB(30, 5, 54)
        edge(minimizeButton, HOT, 0.05, 1.5)
        edge(closeButton, HOT, 0.04, 1.6)
        hotGlow(closeButton, HOT, 10)

        -- Отдельные слои свечения: только на фоне, чтобы не затемнять текст.
        local topNeon = new("Frame", menu, {
            Name = "SketchTopNeon", Position = UDim2.fromOffset(7, 0),
            Size = UDim2.new(1, -14, 0, 3), BackgroundColor3 = HOT,
            BorderSizePixel = 0, ZIndex = 4
        })
        gradient(topNeon, HOT, ICE, 0)
        local botNeon = new("Frame", menu, {
            Name = "SketchBottomNeon", Position = UDim2.new(0, 9, 1, -3),
            Size = UDim2.new(1, -18, 0, 2), BackgroundColor3 = ICE,
            BorderSizePixel = 0, ZIndex = 4
        })
        gradient(botNeon, ICE, HOT, 0)
        for i = 1, 8 do
            local beam = new("Frame", neonBackdrop, {
                Name = "SketchEnergyBeam"..i,
                AnchorPoint = Vector2.new(0.5,0.5),
                Position = UDim2.new((i - 1) / 7, 0, .51, 0),
                Size = UDim2.new(0, i%3==0 and 10 or 3, 1.55, 0),
                BackgroundColor3 = i%2 == 0 and HOT or ICE,
                BackgroundTransparency = i%3==0 and .955 or .91,
                Rotation = 39, BorderSizePixel = 0, ZIndex = 1
            })
            new("UIGradient", beam, {
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0,1),
                    NumberSequenceKeypoint.new(.35,.45),
                    NumberSequenceKeypoint.new(.63,.15),
                    NumberSequenceKeypoint.new(1,1)
                })
            })
        end
        -- Боковая полоса и карточки: RGB-рамки и чёткий контраст.
        sidebar.BackgroundColor3 = Color3.fromRGB(5, 6, 29)
        sidebar.ScrollBarImageColor3 = HOT
        local sidebarOutline = sidebar:FindFirstChildOfClass("UIStroke")
        if sidebarOutline then sidebarOutline.Color = HOT; sidebarOutline.Transparency = .30 end
        for pageId, nav in pairs(navButtons) do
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
            local shine = new("Frame", nav, {
                Name = "NeonNavShine", Position = UDim2.fromOffset(2, 3),
                Size = UDim2.new(0, 3, 1, -6),
                BackgroundColor3 = pageId=="esp" and HOT or ICE,
                BackgroundTransparency = .34, BorderSizePixel = 0
            })
            corner(shine, 2)
        end
        contentTitle.Font = Enum.Font.GothamBold
        contentTitle.TextColor3 = WHITE
        contentTitle.TextSize = 23
        local pageHeaderLine = new("Frame", content, {
            Name = "SketchSectionUnderline", Position = UDim2.fromOffset(0, 33),
            Size = UDim2.new(1, -5, 0, 2),
            BackgroundColor3 = ICE, BorderSizePixel = 0, ZIndex = 5
        })
        gradient(pageHeaderLine, ICE, HOT, 0)
        for _, page in pairs(pages) do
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
            local width = menu.AbsoluteSize.X
            local small = width < 610
            edition.Visible = not small
            crown.Visible = not small
            dragArea.TextSize = width < 540 and 14 or (width < 720 and 17 or 20)
            dragArea.Size = UDim2.fromOffset(small and (width-232) or 174, 80)
            headerEmblem.Visible = width >= 400
            if width < 420 then
                dragArea.Position = UDim2.fromOffset(19,0)
            else
                dragArea.Position = UDim2.fromOffset(71,0)
            end
        end
        connect(menu:GetPropertyChangedSignal("AbsoluteSize"), updateHeadSize)
        task.defer(updateHeadSize)

        -- Полный ESP-экран по эскизу: слева настройки, справа палитра.
        -- Существующие более подробные настройки открываются через кнопку.
        local dash = new("Frame", content, {
            Name = "SketchESPPage", Position = UDim2.fromOffset(0,0),
            Size = UDim2.fromScale(1,1), BackgroundColor3 = BACK,
            BackgroundTransparency = .03, BorderSizePixel = 0,
            Visible = false, ClipsDescendants = true, ZIndex = 12
        })
        corner(dash, 12)
        local dashTitle = makeLabel(dash, "⊕  ESP",
            UDim2.fromOffset(8,1), UDim2.new(.48,0,0,35),
            WHITE, Enum.Font.GothamBold, 25, 14)
        makeLabel(dash, "Настройка отображения игроков",
            UDim2.fromOffset(12,36), UDim2.new(.70,0,0,18),
            SILVER, Enum.Font.Gotham, 11, 14)
        local dashboardTopToggle = new("TextButton", dash, {
            Name="SketchMainESPSwitch",
            AnchorPoint = Vector2.new(1,0),
            Position = UDim2.new(1,-10,0,10),
            Size = UDim2.fromOffset(132,34),
            BackgroundColor3 = Color3.fromRGB(46, 11, 81),
            TextColor3 = WHITE, Font = Enum.Font.GothamBold,
            TextSize = 12, AutoButtonColor = false, ZIndex = 14
        })
        corner(dashboardTopToggle, 14)
        edge(dashboardTopToggle,HOT,.05,1.8)
        local underHeader = new("Frame",dash,{
            Position = UDim2.fromOffset(8,59),
            Size = UDim2.new(1,-16,0,2),
            BackgroundColor3=ICE, BorderSizePixel=0, ZIndex=14
        })
        gradient(underHeader,ICE,HOT,0)
        local dashScroller = new("ScrollingFrame",dash,{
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
            local sig = new("TextLabel",row,{
                Position=UDim2.fromOffset(6,5), Size=UDim2.fromOffset(40,40),
                BackgroundColor3=Color3.fromRGB(10,7,44), Text=symbol,
                TextColor3=ICE, Font=Enum.Font.GothamBold,TextSize=22,ZIndex=17
            })
            corner(sig,10)
            edge(sig,ICE,.19,1.35)
            makeLabel(row,name,UDim2.fromOffset(51,5),
                UDim2.new(1,-110,0,22),WHITE,Enum.Font.GothamBold,12,17)
            makeLabel(row,sub,UDim2.fromOffset(51,27),
                UDim2.new(1,-112,0,16),SILVER,Enum.Font.Gotham,9,17)
            local sw = new("TextButton",row,{
                AnchorPoint=Vector2.new(1,.5),
                Position=UDim2.new(1,-9,.5,0),
                Size=UDim2.fromOffset(49,26),
                BackgroundColor3=Color3.fromRGB(37,36,83),
                Text="",AutoButtonColor=false,ZIndex=18
            })
            corner(sw,14)
            edge(sw,HOT,.24,1)
            local thumb = new("Frame",sw,{
                Size=UDim2.fromOffset(20,20),
                Position=UDim2.fromOffset(3,3),
                BackgroundColor3=WHITE,BorderSizePixel=0,ZIndex=19
            })
            corner(thumb,11)
            local function render(animate)
                local enabled = settings[key] == true
                if key ~= "espEnabled" then enabled = settings[key] ~= false end
                local pos=UDim2.fromOffset(enabled and 26 or 3,3)
                local bg=enabled and HOT or Color3.fromRGB(37,36,83)
                if animate then
                    tween(sw,.18,{BackgroundColor3=bg})
                    tween(thumb,.2,{Position=pos},Enum.EasingStyle.Back)
                else
                    sw.BackgroundColor3=bg
                    thumb.Position=pos
                end
            end
            connect(sw.Activated,function()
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
            local sw = new("TextButton",rPane,{
                Name="SketchESPColorSwatch_" .. tostring(i),
                Position=UDim2.new(col*.245,7,0,36+row*34),
                Size=UDim2.new(.245,-10,0,29),
                BackgroundColor3=Color3.fromRGB(rgb[1],rgb[2],rgb[3]),
                Text="",BorderSizePixel=0,AutoButtonColor=false,ZIndex=18
            })
            corner(sw,7)
            edge(sw,WHITE,.3,1)
            swatchButtons[i]=sw
            connect(sw.Activated,function() setRgb(rgb) end)
        end
        colorPreview = new("Frame",rPane,{
            Position=UDim2.fromOffset(10,139),Size=UDim2.fromOffset(29,26),
            BackgroundColor3=WHITE,BorderSizePixel=0,ZIndex=16
        })
        corner(colorPreview,6)
        edge(colorPreview,ICE,.1,1.5)
        hexField = new("TextBox",rPane,{
            Position=UDim2.new(0,45,0,139),
            Size=UDim2.new(1,-55,0,26),
            BackgroundColor3=Color3.fromRGB(5,6,31),
            Text="#FFFFFF",TextColor3=WHITE,PlaceholderText="#FFFFFF",
            ClearTextOnFocus=false,Font=Enum.Font.Code,TextSize=13,
            BorderSizePixel=0,ZIndex=18
        })
        corner(hexField,6)
        edge(hexField,HOT,.14,1.4)
        connect(hexField.FocusLost,function()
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
            local row = new("Frame",rPane,{
                Position=UDim2.fromOffset(9,y),
                Size=UDim2.new(1,-18,0,29),BackgroundTransparency=1,ZIndex=16
            })
            local label=makeLabel(row,"R  255",UDim2.fromOffset(2,1),
                UDim2.fromOffset(48,26),WHITE,Enum.Font.GothamBold,11,17)
            local track=new("TextButton",row,{
                Position=UDim2.fromOffset(50,10),
                Size=UDim2.new(1,-58,0,10),
                BackgroundColor3=Color3.fromRGB(27,25,82),
                Text="",AutoButtonColor=false,ZIndex=18
            })
            corner(track,6)
            local fill = new("Frame",track,{
                Size=UDim2.fromScale(1,1),BorderSizePixel=0,
                BackgroundColor3=({HOT,ICE,BLUE})[index],ZIndex=18
            })
            corner(fill,6)
            gradient(fill,({HOT,ICE,BLUE})[index],WHITE,0)
            local thumb=new("Frame",track,{
                AnchorPoint=Vector2.new(.5,.5),
                Position=UDim2.new(1,0,.5,0),
                Size=UDim2.fromOffset(13,17),
                BackgroundColor3=WHITE,BorderSizePixel=0,ZIndex=19
            })
            corner(thumb,7)
            colorChannels[index]={label=label,fill=fill,thumb=thumb}
            local held
            local function setByX(px)
                local fraction=math.clamp((px-track.AbsolutePosition.X)/
                    math.max(track.AbsoluteSize.X,1),0,1)
                local arr=getRgb()
                arr[index]=math.floor(fraction*255+.5)
                setRgb(arr)
            end
            connect(track.InputBegan,function(inp)
                if inp.UserInputType==Enum.UserInputType.Touch
                    or inp.UserInputType==Enum.UserInputType.MouseButton1 then
                    held=inp
                    setByX(inp.Position.X)
                end
            end)
            connect(UIS.InputChanged,function(inp)
                if not held then return end
                local touch=held.UserInputType==Enum.UserInputType.Touch
                if (touch and inp==held) or (not touch and
                    inp.UserInputType==Enum.UserInputType.MouseMovement) then
                    setByX(inp.Position.X)
                end
            end)
            connect(UIS.InputEnded,function(inp)
                if held==inp then held=nil end
            end)
        end
        local resetESP=new("TextButton",dashScroller,{
            Position=UDim2.fromOffset(4,300),
            Size=UDim2.new(.52,-8,0,39),
            BackgroundColor3=Color3.fromRGB(30,5,77),
            Text="↺  СБРОСИТЬ ESP",TextColor3=WHITE,
            TextSize=13,Font=Enum.Font.GothamBold,
            AutoButtonColor=false,ZIndex=16
        })
        corner(resetESP,12)
        edge(resetESP,HOT,.02,2)
        hotGlow(resetESP,HOT,12)
        local advancedBtn=new("TextButton",dashScroller,{
            Position=UDim2.new(.53,0,0,300),
            Size=UDim2.new(.47,-7,0,39),
            BackgroundColor3=Color3.fromRGB(3,22,65),
            Text="⚙  ВСЕ НАСТРОЙКИ ESP",TextColor3=WHITE,
            TextSize=11,Font=Enum.Font.GothamBold,
            TextWrapped=true,AutoButtonColor=false,ZIndex=16
        })
        corner(advancedBtn,12)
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
        connect(dashboardTopToggle.Activated,function()
            setESP2D("espEnabled",not (settings.espEnabled==true))
            renderDash()
            statusLine.Text=settings.espEnabled and "●  ESP включён"
                or "○  ESP выключен"
        end)
        connect(resetESP.Activated,function()
            for _,key in ipairs({"espBoxes","espTracers","espHealth","espNames"}) do
                settings[key]=true
            end
            setESP2D("espEnabled",false)
            setRgb({255,255,255})
            renderDash()
            saveSettings()
            statusLine.Text="↺  Настройки ESP восстановлены"
        end)
        local oldPageHandler=setPage
        local function applyDashboard(pageId)
            local show=(pageId=="esp" and not advanced)
            dash.Visible=show
            pageHost.Visible=not show
            contentTitle.Visible=not show
            pageHeaderLine.Visible=not show
            if show then renderDash() end
        end
        extrasAPI.openAdvancedESP = function()
            setPage("esp")
            advanced=true
            dash.Visible=false
            pageHost.Visible=true
            contentTitle.Visible=true
            pageHeaderLine.Visible=true
            status("Открыты расширенные настройки ESP")
        end
        connect(advancedBtn.Activated, extrasAPI.openAdvancedESP)
        setPage=function(id)
            if id~="esp" then advanced=false end
            if id=="esp" and currentPage~="esp" then advanced=false end
            oldPageHandler(id)
            applyDashboard(id)
        end
        -- Исходная выбранная страница может сохраниться при редизайне.
        applyDashboard(currentPage)
        -- Подстройка обеих колонок под ширину окна.
        local function fitDashboard()
            local width=content.AbsoluteSize.X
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
        connect(content:GetPropertyChangedSignal("AbsoluteSize"),fitDashboard)
        task.defer(fitDashboard)
        registerCleanup(function() renderActive=false end)
    end)()


    -- ===== 2.8: ПРЯМАЯ НАВИГАЦИЯ ПО ВСЕМ РАЗДЕЛАМ =====
    do
        -- Все разделы доступны напрямую, без перехода через настройки.
        makePage("allfunctions")
        makePage("stealth")
        for _, oldButton in pairs(navButtons) do
            if oldButton and oldButton.Parent then oldButton:Destroy() end
        end
        navButtons = {}

        local sketchNav = {
            {"home", "⌂  Главная", "ГЛАВНАЯ"},
            {"allfunctions", "▤  Все функции", "ВСЕ ФУНКЦИИ"},
            {"character", "♟  Персонаж", "ПЕРСОНАЖ"},
            {"camera", "▣  Камера", "КАМЕРА"},
            {"stealth", "◐  Скрытность", "СКРЫТНОСТЬ / ТП"},
            {"esp", "⊕  ESP", "ESP"},
            {"visuals", "◉  Визуалы+", "ВИЗУАЛЫ+"},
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
            local nav = new("TextButton", sidebar, {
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
            corner(nav, 11)
            local outline = stroke(nav, Color3.fromRGB(63, 92, 255), 0.22, 1.5)
            local accent = new("Frame", nav, {
                Name = "SketchNavAccent",
                Position = UDim2.fromOffset(3, 4),
                Size = UDim2.new(0, 3, 1, -8),
                BackgroundColor3 = index % 2 == 0
                    and Color3.fromRGB(0, 226, 255)
                    or Color3.fromRGB(245, 40, 247),
                BorderSizePixel = 0
            })
            corner(accent, 3)
            navButtons[item[1]] = nav
            connect(nav.Activated, function()
                setPage(item[1])
            end)
        end

        -- Настройки: ярлыки к ранее существовавшим разделам, не вошедшим
        -- в девять основных пунктов макета.
        local settingsCard, settingsInside = uiCard("settings",
            "⚙  ДОПОЛНИТЕЛЬНЫЕ ИНСТРУМЕНТЫ", 330)
        uiLabel(settingsInside,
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
            uiButton(settingsInside, item[1], 29 + (i - 1) * 43,
                function() setPage(item[2]) end,
                i % 2 == 0 and Color3.fromRGB(0, 224, 255)
                    or Color3.fromRGB(236, 44, 246))
        end

        local aboutCard, aboutInside = uiCard("about",
            "◆  ОТ ТИМКИ | NEON EDITION 5.4", 190)
        uiLabel(aboutInside,
            "Игровая панель с тёмным фоном и голубо-фиолетовым неоном.", 0, 30)
        uiLabel(aboutInside,
            "Версия интерфейса: 3.2 — исходное меню и шейдеры.", 34, 24)
        uiLabel(aboutInside,
            "Функциональная основа: 2.7 FIXED. Существующие инструменты перенесены из 2.7.",
            62, 42)
        uiLabel(aboutInside,
            "Новые: каталог, восстановление, Silent Walk, скрытность и пошаговый ТП.",
            108, 42)

        local playersCard, playersInside = uiCard("priority",
            "♙  УПРАВЛЕНИЕ ИГРОКАМИ", 225)
        uiLabel(playersInside,
            "Списки и дополнительные действия доступны напрямую слева.", 0, 28)
        uiButton(playersInside, "⬡  Открыть белый список", 34,
            function() setPage("whitelist") end, Color3.fromRGB(0, 224, 255))
        uiButton(playersInside, "♛  Страница мини-меню", 76,
            function() setPage("playerpopup") end, Color3.fromRGB(236, 44, 246))
        uiButton(playersInside, "ϟ  Флинг и защита", 118,
            function() setPage("protection") end, Color3.fromRGB(0, 224, 255))

        -- Согласуем активный пункт с обновлённым набором навигации.
        if not pages[currentPage] then
            setPage("home")
        else
            setPage(currentPage)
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
                or (extrasAPI.flingBusy and extrasAPI.flingBusy()) or spinEnabled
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

        -- STEALTH: доступно только приближение по направлению головы/тела,
        -- реальная камера другого клиента не реплицируется.
        local function facingAt(observer, position)
            local eye = observer.eye
            local delta = position - eye.Position
            if delta.Magnitude < 0.05 then return true end
            if eye.CFrame.LookVector:Dot(delta.Unit) < 0.45 then return false end
            local hit = Workspace:Raycast(eye.Position, delta, observer.params)
            return not hit
        end
        local stealthStatus
        local lastStealth = 0
        local function updateStealth()
            if not settings.stealthMode or moving or busy() then return end
            local char, hum, root = characterParts()
            if not char or hum.Sit or hum.FloorMaterial == Enum.Material.Air then return end
            if os.clock() - lastStealth < 0.22 then return end
            lastStealth = os.clock()
            local radius = math.clamp(tonumber(settings.stealthRadius) or 120, 20, 180)
            local nearby = {}
            for _, other in ipairs(Players:GetPlayers()) do
                local otherChar = other.Character
                local otherHum = otherChar and otherChar:FindFirstChildOfClass("Humanoid")
                local otherRoot = otherChar and otherChar:FindFirstChild("HumanoidRootPart")
                if other ~= player and otherRoot and otherHum and otherHum.Health > 0 then
                    local distance = (otherRoot.Position - root.Position).Magnitude
                    if distance <= radius then
                        table.insert(nearby, {root = otherRoot, eye = otherChar:FindFirstChild("Head") or otherRoot,
                            params = rayParams({otherChar, char}), distance = distance})
                    end
                end
            end
            table.sort(nearby, function(a,b) return a.distance < b.distance end)
            local seen = false
            for _, observer in ipairs(nearby) do
                observer.watching = facingAt(observer, root.Position)
                if observer.watching then seen = true end
            end
            if not seen then stealthStatus.Text = "● Скрытность: позиция не в секторе взгляда"; return end
            local floor, _, overlap, height, box, offset = geometry(char, hum, root)
            local best, bestScore
            for i = 1, math.min(#nearby, 6) do
                local target = nearby[i].root
                local behind = Vector3.new(target.CFrame.LookVector.X, 0, target.CFrame.LookVector.Z)
                if behind.Magnitude > 0.05 then
                    behind = behind.Unit
                    for _, distance in ipairs({6, 10}) do
                        local candidate = standAt(target.Position - behind * distance, floor, overlap, height, box, offset)
                        if candidate then
                            local hidden = true
                            for _, observer in ipairs(nearby) do
                                if facingAt(observer, candidate) then hidden = false; break end
                            end
                            local d = (candidate - root.Position).Magnitude
                            local score = d + (nearby[i].watching and radius or 0)
                            if hidden and d > 3 and (not bestScore or score < bestScore) then
                                best, bestScore = candidate, score
                            end
                        end
                    end
                end
            end
            if not best then stealthStatus.Text = "○ Нет безопасной скрытой позиции"; return end
            stealthStatus.Text = "◈ Поэтапная смена позиции…"
            stagedMove(best, function(ok, message)
                if active and settings.stealthMode then stealthStatus.Text = message end
            end)
        end

        local sCard, sInside = uiCard("stealth", "◐  SILENT WALK / STEALTH", 251)
        stealthStatus = uiStatus(sInside, "Скрытность: ожидание", 80)
        uiToggle(sInside, "Silent Walk — тихие шаги", 0, settings.silentWalk, function(value)
            settings.silentWalk = value
            if value then pcall(updateSilent) else restoreSilent() end
            saveSettings()
        end)
        uiToggle(sInside, "Автоматическая скрытность", 40, settings.stealthMode, function(value)
            settings.stealthMode = value
            if not value then stopMove() end
            stealthStatus.Text = value and "● Скрытность включена" or "○ Скрытность выключена"
            saveSettings()
        end)
        uiStepper(sInside, "Радиус игроков", 116, math.clamp(tonumber(settings.stealthRadius) or 120,20,180),
            20, 180, 10, 0, function(value) settings.stealthRadius=value; saveSettings() end)
        uiLabel(sInside, "Оценка взгляда по голове и телу. Реальная камера игроков недоступна.", 162, 43)
        local tCard, tInside = uiCard("stealth", "◇  ПОЭТАПНАЯ ТЕЛЕПОРТАЦИЯ", 241)
        uiToggle(tInside, "Поэтапный ручной ТП / возврат", 0, settings.stagedTP, function(value)
            settings.stagedTP = value; saveSettings()
        end)
        uiStepper(tInside, "Шаг ТП (studs)", 42, math.clamp(tonumber(settings.tpStep) or 20,5,30),
            5, 30, 5, 0, function(value) settings.tpStep=value; saveSettings() end)
        uiStepper(tInside, "Пауза (сек)", 85, math.clamp(tonumber(settings.tpDelay) or 0.06,0.03,0.3),
            0.03, 0.3, 0.01, 2, function(value) settings.tpDelay=value; saveSettings() end)
        uiButton(tInside, "■  Остановить перемещение", 130, function()
            stopMove(); status("ТП остановлен"); stealthStatus.Text = "Перемещение остановлено"
            lastStealth = os.clock() + 2
        end, C.red)
        uiLabel(tInside, "ТП проверяет опору и препятствия. Полёт и флинг приостанавливают режим.", 167, 31)

        connect(player.CharacterRemoving, function() stopMove(); restoreSilent() end)
        connect(player.CharacterAdded, function(char)
            task.defer(function()
                if active and char == player.Character then repair(); pcall(updateSilent) end
            end)
        end)
        -- Один таймер, без трёх Heartbeat-подписок и без обхода Workspace.
        task.spawn(function()
            while active do
                repair()
                if settings.silentWalk or silentChar then pcall(updateSilent) end
                if settings.stealthMode then pcall(updateStealth) end
                task.wait(0.3)
            end
        end)
        registerCleanup(function() stopMove(); restoreSilent() end)
    end

    Bundle.editor({settings=settings,extras=extrasAPI,connect=connect,new=new,cleanup=registerCleanup,
        player=player,playerGui=playerGui,gui=gui,schema=shaderSchema,looks=shaderLooks,dynamics=shaderDynamics,
        card=uiCard,row=uiRow,label=uiLabel,button=uiButton,toggle=uiToggle,stepper=uiStepper,statusLabel=uiStatus,
        corner=corner,stroke=stroke,gradient=gradient,tween=tween,save=saveSettings,status=status,
        menu=menu,C=C,cyan=cyan,violet=violet,page=pages.visuals})

    -- ===== 2.8: КАТАЛОГ И НОВЫЕ ТЕКСТУРЫ =====
    do
        local catalogOrder = {"character", "camera", "stealth", "aim", "esp", "flight",
            "protection", "priority", "spawn", "whitelist", "playerpopup", "visuals", "home", "themes", "settings", "about"}
        local pageNames = {}
        for _, item in ipairs(navItems) do pageNames[item[1]] = item[3] end
        local intro, inner = uiCard("allfunctions", "◆  ЦЕНТР УПРАВЛЕНИЯ 5.4", 118)
        uiLabel(inner, "Сначала движение и игровые инструменты, затем визуалы и оформление.", 0, 34)
        uiLabel(inner, "Нажми на карточку, чтобы открыть оригинальные настройки.", 38, 30)
        for index, pageId in ipairs(catalogOrder) do
            local sourcePage = pages[pageId]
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
            local listing, bodyInside = uiCard("allfunctions", string.format("%02d  %s", index, pageNames[pageId]),
                40 + math.max(1,#cards) * 40)
            if #cards == 0 then
                uiButton(bodyInside, "Открыть раздел", 0, function() setPage(pageId) end, cyan)
            else
                for n, entry in ipairs(cards) do
                    local button = uiButton(bodyInside, entry.title, (n-1)*40, function()
                        if pageId == "esp" and extrasAPI.openAdvancedESP then extrasAPI.openAdvancedESP()
                        else setPage(pageId) end
                        task.delay(0.25, function()
                            if not active or currentPage ~= pageId or not sourcePage.Visible then return end
                            local y = 4
                            for _, preceding in ipairs(cards) do
                                if preceding.frame == entry.frame then break end
                                y = y + preceding.frame.Size.Y.Offset + 8
                            end
                            sourcePage.CanvasPosition = Vector2.new(0, math.max(0, y - 4))
                        end)
                    end, index < 10 and cyan or violet)
                    button.TextWrapped = true
                    button.TextSize = 12
                end
            end
        end
        -- Дополнительный объём фона, без внешних текстур и анимации на каждый кадр.
        for i=1,6 do
            local beam = new("Frame", neonBackdrop, {
                Name = "PrismTrace_"..i, AnchorPoint = Vector2.new(0.5,0.5),
                Position = UDim2.new((i-1)/5,0,0.5,0), Size = UDim2.new(0,2,1.64,0),
                Rotation = 38, BackgroundColor3 = i%2==0 and cyan or violet,
                BackgroundTransparency = 0.85, BorderSizePixel = 0, ZIndex=1
            })
            new("UIGradient", beam, {Rotation = 90, Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0,1), NumberSequenceKeypoint.new(.35,.8),
                NumberSequenceKeypoint.new(.65,.1), NumberSequenceKeypoint.new(1,1)})})
        end
        for _, page in pairs(pages) do
            for _, card in ipairs(page:GetChildren()) do
                if card:IsA("Frame") and card.Name:match("^Card_") then
                    card.BackgroundColor3 = Color3.fromRGB(7,10,40)
                    local strip = card:FindFirstChild("CardNeonAccent")
                    if strip then strip.BackgroundTransparency = 0.18 end
                    -- Узкая фактура в заголовке, исключаем область кнопок.
                    for i=1,2 do
                        local line = new("Frame", card, {
                            Name="PrismMark"..i, AnchorPoint=Vector2.new(1,0),
                            Position=UDim2.new(1,-(5+i*5),0,4), Size=UDim2.fromOffset(2,20),
                            Rotation=25, BackgroundColor3=i==2 and violet or cyan,
                            BackgroundTransparency=.65, BorderSizePixel=0
                        })
                        corner(line,1)
                    end
                end
            end
        end
        setPage("home")
    end

    do
        local saveCard, inside = uiCard("settings", "▣  СОХРАНЕНИЕ НАСТРОЕК", 139)
        extrasAPI.settingsSaveStatus = uiStatus(inside,
            extrasAPI.saveMessage or (type(writefile) == "function"
                and "Автосохранение включено" or "Настройки действуют в этом сеансе"), 0)
        uiButton(inside, "Повторить сохранение", 42, function() saveSettings(true) end, cyan)
    end

    -- ===== КРАТКАЯ ЗАСТАВКА ПОСЛЕ ЗАГРУЗКИ =====
    local splash = new("TextLabel", gui, {
        Name = "TimkaNeonSplash",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(0.78, 0, 0, 76),
        BackgroundColor3 = C.base,
        BackgroundTransparency = 1,
        Text = "◆  ОТ ТИМКИ  |  NEON EDITION",
        TextColor3 = cyan,
        TextTransparency = 1,
        TextScaled = true,
        Font = Enum.Font.GothamBold,
        ZIndex = 60
    })
    new("UISizeConstraint", splash, {
        MaxSize = Vector2.new(400, 76)
    })
    corner(splash, 14)
    local splashOutline = stroke(splash, violet, 1, 2)
    task.spawn(function()
        task.wait(0.15)
        if not active or not splash.Parent then return end
        tween(splash, 0.25, {
            TextTransparency = 0, BackgroundTransparency = 0.08
        })
        tween(splashOutline, 0.25, {Transparency = 0.1})
        task.wait(1.1)
        if not active or not splash.Parent then return end
        tween(splash, 0.3, {
            TextTransparency = 1, BackgroundTransparency = 1
        })
        tween(splashOutline, 0.3, {Transparency = 1})
        task.wait(0.35)
        if splash.Parent then splash:Destroy() end
    end)

    -- Самопроверка после создания всех страниц и элементов интерфейса.
    -- Проверяем ссылки и обязательные элементы утверждённого эскиза.
    local function checkInterface()
        assert(gui and gui.Parent == playerGui,
            "Главный ScreenGui не подключён к PlayerGui")
        assert(menu and menu.Parent == gui,
            "Главное окно не создано")
        assert(body and body.Parent == menu,
            "Контейнер главного окна отсутствует")
        assert(sidebar and sidebar.Parent == body,
            "Левая панель навигации отсутствует")
        assert(content and content.Parent == body,
            "Область страниц отсутствует")
        assert(pageHost and pageHost.Parent == content,
            "Контейнер страниц отсутствует")

        local requiredPages = {
            "home", "allfunctions", "character", "camera", "stealth",
            "esp", "visuals", "priority", "aim", "flight", "protection",
            "spawn", "whitelist", "playerpopup", "themes", "settings", "about"
        }
        for _, pageId in ipairs(requiredPages) do
            local page = pages[pageId]
            local nav = navButtons[pageId]
            assert(page and page.Parent == pageHost,
                "Не создана страница: " .. pageId)
            assert(nav and nav.Parent == sidebar,
                "Не создана кнопка навигации: " .. pageId)
        end

        local popup = gui:FindFirstChild("TimkaPlayerPopup")
        assert(popup and popup:IsA("Frame"),
            "Мини-меню игрока не создано")
        local dashboard = content:FindFirstChild("SketchESPPage")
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
    assert(checkInterface(), "Проверка интерфейса не пройдена")
    print("ОТ ТИМКИ | NEON EDITION 5.4: загрузка завершена")

-- Закрываем xpcall(function() из ЧАСТИ 1.
end, function(message)
    if debug and debug.traceback then
        return debug.traceback(tostring(message), 2)
    end
    return tostring(message)
end)

-- Сообщение загрузки не должно исчезать при ошибке.
if ok then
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
end
