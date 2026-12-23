--[[
    ╔══════════════════════════════════════════════╗
    ║         ✦  N O V A   H U B  ✦  v1.0          ║
    ║   Hub universal · Volcano / Delta / Codex    ║
    ║   Sin key · Compatible con cualquier juego   ║
    ╚══════════════════════════════════════════════╝
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")

local Jugador = Players.LocalPlayer
local HUB_VERSION = "1.0"
local ARCHIVO_CONF = "NovaHub_Config.json"

-- ═══════════════ CAPA DE COMPATIBILIDAD ═══════════════
local function detectarExecutor()
    if identifyexecutor then
        local ok, n = pcall(identifyexecutor)
        if ok and n then return n end
    end
    return "Desconocido"
end

local function contenedorGUI()
    if gethui then
        local ok, c = pcall(gethui)
        if ok and c then return c end
    end
    return Jugador:WaitForChild("PlayerGui")
end

-- ═══════════════ PALETA (estilo Solar: dorado/oscuro) ═══════════════
local C = {
    Fondo     = Color3.fromRGB(20, 22, 18),
    Sidebar   = Color3.fromRGB(28, 30, 24),
    Tarjeta   = Color3.fromRGB(38, 40, 32),
    Tarjeta2  = Color3.fromRGB(48, 50, 40),
    Acento    = Color3.fromRGB(212, 175, 55),   -- dorado Solar
    Activo    = Color3.fromRGB(96, 190, 120),
    Texto     = Color3.fromRGB(240, 238, 225),
    Suave     = Color3.fromRGB(150, 148, 135),
    Peligro   = Color3.fromRGB(200, 70, 70),
}

local function crear(clase, props, hijos)
    local o = Instance.new(clase)
    for k, v in pairs(props or {}) do o[k] = v end
    for _, h in pairs(hijos or {}) do h.Parent = o end
    return o
end

local function animar(o, t, p)
    TweenService:Create(o, TweenInfo.new(t), p):Play()
end

-- ═══════════════ NOTIFICACIONES ═══════════════
local function notificar(titulo, texto)
    local n = crear("Frame", {
        Size = UDim2.new(0, 250, 0, 62), Position = UDim2.new(1, 270, 1, -80),
        BackgroundColor3 = C.Tarjeta, BorderSizePixel = 0,
        Parent = contenedorGUI(), ZIndex = 999,
    }, {crear("UICorner", {CornerRadius = UDim2.new(0, 10, 0, 10)})})

    crear("Frame", {
        Size = UDim2.new(0, 4, 1, -16), Position = UDim2.new(0, 8, 0, 8),
        BackgroundColor3 = C.Acento, BorderSizePixel = 0, Parent = n, ZIndex = 1000,
    }, {crear("UICorner", {CornerRadius = UDim2.new(1, 0, 1, 0)})})

    crear("TextLabel", {
        Size = UDim2.new(1, -30, 0, 22), Position = UDim2.new(0, 22, 0, 8),
        BackgroundTransparency = 1, Text = titulo, TextColor3 = C.Texto,
        Font = Enum.Font.GothamBold, TextSize = 14, ZIndex = 1000,
        TextXAlignment = Enum.TextXAlignment.Left, Parent = n,
    })
    crear("TextLabel", {
        Size = UDim2.new(1, -30, 0, 26), Position = UDim2.new(0, 22, 0, 30),
        BackgroundTransparency = 1, Text = texto, TextColor3 = C.Suave,
        Font = Enum.Font.Gotham, TextSize = 12, ZIndex = 1000, TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left, Parent = n,
    })

    animar(n, 0.3, {Position = UDim2.new(1, -270, 1, -80)})
    task.delay(3, function()
        animar(n, 0.3, {Position = UDim2.new(1, 270, 1, -80)})
        task.delay(0.35, function() n:Destroy() end)
    end)
end

-- ═══════════════ VENTANA PRINCIPAL ═══════════════
local gui = crear("ScreenGui", {
    Name = "NovaHub", ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
gui.Parent = contenedorGUI()

local principal = crear("Frame", {
    Size = UDim2.new(0, 620, 0, 440), Position = UDim2.new(0.5, -310, 0.5, -220),
    BackgroundColor3 = C.Fondo, BorderSizePixel = 0,
    Active = true, Draggable = true, Parent = gui,
}, {
    crear("UICorner", {CornerRadius = UDim2.new(0, 12, 0, 12)}),
    crear("UIStroke", {Color = C.Acento, Thickness = 1, Transparency = 0.5}),
})

-- Barra superior
local topBar = crear("Frame", {
    Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = C.Sidebar,
    BorderSizePixel = 0, Parent = principal,
}, {crear("UICorner", {CornerRadius = UDim2.new(0, 12, 0, 12)})})

crear("TextLabel", {
    Size = UDim2.new(1, -110, 1, 0), Position = UDim2.new(0, 16, 0, 0),
    BackgroundTransparency = 1, Text = "✦ Nova Hub", TextColor3 = C.Acento,
    Font = Enum.Font.GothamBold, TextSize = 17, ZIndex = 2,
    TextXAlignment = Enum.TextXAlignment.Left, Parent = topBar,
})
crear("TextLabel", {
    Size = UDim2.new(0, 70, 0, 14), Position = UDim2.new(1, -88, 0, 5),
    BackgroundTransparency = 1, Text = "v" .. HUB_VERSION, TextColor3 = C.Suave,
    Font = Enum.Font.Gotham, TextSize = 10, ZIndex = 2,
    TextXAlignment = Enum.TextXAlignment.Right, Parent = topBar,
})

local btnCerrar = crear("TextButton", {
    Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(1, -38, 0, 8),
    BackgroundColor3 = C.Peligro, Text = "✕", AutoButtonColor = false, ZIndex = 2,
    TextColor3 = C.Texto, Font = Enum.Font.GothamBold, TextSize = 13, Parent = topBar,
}, {crear("UICorner", {CornerRadius = UDim2.new(0, 7, 0, 7)})})

local btnMin = crear("TextButton", {
    Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(1, -74, 0, 8),
    BackgroundColor3 = C.Acento, Text = "—", AutoButtonColor = false, ZIndex = 2,
    TextColor3 = C.Fondo, Font = Enum.Font.GothamBold, TextSize = 13, Parent = topBar,
}, {crear("UICorner", {CornerRadius = UDim2.new(0, 7, 0, 7)})})

-- ═══════════════ SIDEBAR ═══════════════
local sidebar = crear("Frame", {
    Size = UDim2.new(0, 150, 1, -44), Position = UDim2.new(0, 0, 0, 44),
    BackgroundColor3 = C.Sidebar, BorderSizePixel = 0, Parent = principal,
})

local listaTabs = crear("Frame", {
    Size = UDim2.new(1, -16, 1, -16), Position = UDim2.new(0, 8, 0, 8),
    BackgroundTransparency = 1, Parent = sidebar,
}, {crear("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim2.new(0, 0, 0, 4)})})

-- ═══════════════ ÁREA DE CONTENIDO ═══════════════
local contenido = crear("Frame", {
    Size = UDim2.new(1, -166, 1, -60), Position = UDim2.new(0, 158, 0, 52),
    BackgroundTransparency = 1, Parent = principal,
})

-- ═══════════════ CÍRCULO FLOTANTE ═══════════════
local circulo = crear("TextButton", {
    Size = UDim2.new(0, 50, 0, 50), Position = principal.Position,
    BackgroundColor3 = C.Acento, Text = "✦", AutoButtonColor = false,
    TextColor3 = C.Fondo, Font = Enum.Font.GothamBold, TextSize = 20,
    Visible = false, Active = true, Parent = gui,
}, {crear("UICorner", {CornerRadius = UDim2.new(0.5, 0, 0.5, 0)})})

-- ═══════════════ ARRASTRAR (GUI + círculo) ═══════════════
local function arrastrable(objetivo, zona)
    zona = zona or objetivo
    local arrastrando, inputActivo, inicio, posIni
    zona.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1
        or i.UserInputType == Enum.UserInputType.Touch then
            arrastrando = true
            inicio = i.Position
            posIni = objetivo.Position
            inputActivo = i
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if i == inputActivo and arrastrando then
            local d = i.Position - inicio
            objetivo.Position = UDim2.new(posIni.X.Scale, posIni.X.Offset + d.X,
                posIni.Y.Scale, posIni.Y.Offset + d.Y)
        end
    end)
    UserInputService.InputEnded:Connect(function(i)
        if i == inputActivo then arrastrando = false end
    end)
end

arrastrable(principal, topBar)
arrastrable(circulo, circulo)

btnMin.MouseButton1Click:Connect(function()
    principal.Visible = false
    circulo.Visible = true
end)
circulo.MouseButton1Click:Connect(function()
    circulo.Visible = false
    principal.Visible = true
end)
btnCerrar.MouseButton1Click:Connect(function()
    animar(principal, 0.2, {Size = UDim2.new(0, 0, 0, 0)})
    task.delay(0.2, function() gui:Destroy() end)
end)

-- ═══════════════ SISTEMA DE PESTAÑAS ═══════════════
local Pestanas = {}

local function nuevaPestania(nombre, icono, orden)
    local page = crear("ScrollingFrame", {
        Name = nombre, Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false,
        ScrollBarThickness = 3, ScrollBarImageColor3 = C.Acento,
        AutomaticCanvasSize = Enum.AutomaticSize.Y, Parent = contenido,
    }, {
        crear("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim2.new(0, 0, 0, 6)}),
        crear("UIPadding", {PaddingRight = UDim2.new(0, 8, 0, 8)}),
    })

    local btn = crear("TextButton", {
        Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = C.Tarjeta,
        Text = "", AutoButtonColor = false, LayoutOrder = orden or 1, Parent = listaTabs,
    }, {crear("UICorner", {CornerRadius = UDim2.new(0, 8, 0, 8)})})

    crear("TextLabel", {
        Size = UDim2.new(1, -14, 1, 0), Position = UDim2.new(0, 12, 0, 0),
        BackgroundTransparency = 1, Text = icono .. "  " .. nombre, Name = "Label",
        TextColor3 = C.Suave, Font = Enum.Font.GothamMedium, TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left, Parent = btn,
    })

    btn.MouseButton1Click:Connect(function()
        for _, t in pairs(listaTabs:GetChildren()) do
            if t:IsA("TextButton") and t:FindFirstChild("Label") then
                t.BackgroundColor3 = C.Tarjeta
                t.Label.TextColor3 = C.Suave
            end
        end
        for _, p in pairs(contenido:GetChildren()) do
            if p:IsA("ScrollingFrame") then p.Visible = false end
        end
        btn.BackgroundColor3 = C.Acento
        btn.Label.TextColor3 = C.Fondo
        page.Visible = true
    end)

    Pestanas[nombre] = page
    return page
end

-- ═══════════════ COMPONENTES REUTILIZABLES ═══════════════

-- Botón simple
local function boton(page, texto, callback)
    local b = crear("TextButton", {
        Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = C.Tarjeta, Text = texto,
        AutoButtonColor = false, TextColor3 = C.Texto,
        Font = Enum.Font.GothamMedium, TextSize = 13, Parent = page,
    }, {crear("UICorner", {CornerRadius = UDim2.new(0, 8, 0, 8)})})

    b.MouseButton1Click:Connect(function()
        animar(b, 0.1, {BackgroundColor3 = C.Acento})
        task.delay(0.1, function() animar(b, 0.2, {BackgroundColor3 = C.Tarjeta}) end)
        if callback then callback() end
    end)
    return b
end

-- Interruptor con callback
local function toggle(page, texto, estadoInicial, callback)
    local valor = estadoInicial or false

    local marco = crear("Frame", {
        Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = C.Tarjeta, Parent = page,
    }, {crear("UICorner", {CornerRadius = UDim2.new(0, 8, 0, 8)})})

    crear("TextLabel", {
        Size = UDim2.new(1, -70, 1, 0), Position = UDim2.new(0, 14, 0, 0),
        BackgroundTransparency = 1, Text = texto, TextColor3 = C.Texto,
        Font = Enum.Font.GothamMedium, TextSize = 13, ZIndex = 2,
        TextXAlignment = Enum.TextXAlignment.Left, Parent = marco,
    })

    local click = crear("TextButton", {
        Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
        Text = "", AutoButtonColor = false, Parent = marco,
    })

    local sw = crear("Frame", {
        Size = UDim2.new(0, 40, 0, 20), Position = UDim2.new(1, -52, 0, 10),
        BackgroundColor3 = valor and C.Activo or C.Tarjeta2, Parent = marco,
    }, {crear("UICorner", {CornerRadius = UDim2.new(1, 0, 1, 0)})})

    local punto = crear("Frame", {
        Size = UDim2.new(0, 14, 0, 14),
        Position = valor and UDim2.new(1, -17, 0, 3) or UDim2.new(0, 3, 0, 3),
        BackgroundColor3 = C.Texto, Parent = sw,
    }, {crear("UICorner", {CornerRadius = UDim2.new(0.5, 0, 0.5, 0)})})

    local function setActive(nuevo)
        valor = nuevo
        animar(sw, 0.2, {BackgroundColor3 = valor and C.Activo or C.Tarjeta2})
        animar(punto, 0.2, {Position = valor and UDim2.new(1, -17, 0, 3) or UDim2.new(0, 3, 0, 3)})
        if callback then callback(valor) end
    end

    click.MouseButton1Click:Connect(function() setActive(not valor) end)
    if valor and callback then callback(valor) end

    return {Set = setActive, Get = function() return valor end}
end

-- Tarjeta de información (como las de tu screenshot: "Estado: ✕")
local function tarjetaInfo(page, titulo, orden)
    local t = crear("Frame", {
        Size = UDim2.new(1, 0, 0, 52), BackgroundColor3 = C.Tarjeta,
        LayoutOrder = orden or 1, Parent = page,
    }, {crear("UICorner", {CornerRadius = UDim2.new(0, 8, 0, 8)})})

    crear("TextLabel", {
        Size = UDim2.new(1, -24, 0, 22), Position = UDim2.new(0, 12, 0, 7),
        BackgroundTransparency = 1, Text = titulo, TextColor3 = C.Texto,
        Font = Enum.Font.GothamBold, TextSize = 13, ZIndex = 2,
        TextXAlignment = Enum.TextXAlignment.Left, Parent = t,
    })

    local valor = crear("TextLabel", {
        Size = UDim2.new(1, -24, 0, 18), Position = UDim2.new(0, 12, 0, 29),
        BackgroundTransparency = 1, Text = "—", TextColor3 = C.Suave,
        Font = Enum.Font.Gotham, TextSize = 11, ZIndex = 2,
        TextXAlignment = Enum.TextXAlignment.Left, Name = "Valor", Parent = t,
    })

    return {Frame = t, Set = function(texto) valor.Text = texto end}
end

-- Encabezado de sección dentro de una pestaña
local function separador(page, texto)
    return crear("TextLabel", {
        Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1,
        Text = "──  " .. texto .. "  ──", TextColor3 = C.Acento,
        Font = Enum.Font.GothamBold, TextSize = 11, Parent = page,
    })
end

-- ═══════════════ LÓGICA DEL JUGADOR ═══════════════
local Config = {Velocidad = 60, Salto = 120}

local function hum()
    local c = Jugador.Character or Jugador.CharacterAdded:Wait()
    return c:WaitForChild("Humanoid")
end

local conexionVuelo = nil
local function setVuelo(activo)
    if conexionVuelo then
        conexionVuelo:Disconnect()
        conexionVuelo = nil
    end
    if activo then
        conexionVuelo = RunService.Heartbeat:Connect(function()
            local c = Jugador.Character
            local r = c and c:FindFirstChild("HumanoidRootPart")
            if not r then return end
            local dir = Vector3.zero
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + r.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - r.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - r.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + r.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0, 1, 0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0, 1, 0) end
            if dir.Magnitude > 0 then
                r.AssemblyLinearVelocity = dir.Unit * 60
            end
        end)
    end
end

local conexionNoClip = nil
local function setNoClip(activo)
    if conexionNoClip then
        conexionNoClip:Disconnect()
        conexionNoClip = nil
    end
    if activo then
        conexionNoClip = RunService.Heartbeat:Connect(function()
            local c = Jugador.Character
            if not c then return end
            for _, p in pairs(c:GetChildren()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end)
    else
        local c = Jugador.Character
        if c then
            for _, p in pairs(c:GetChildren()) do
                if p:IsA("BasePart") then p.CanCollide = true end
            end
        end
    end
end

-- ═══════════════ PESTAÑA: INFO Y STATUS ═══════════════
local infoPage = nuevaPestania("Info y Status", "⚙", 1)

local tInfoJugador = tarjetaInfo(infoPage, "Jugador")
tInfoJugador.Set(Jugador.Name)

local tInfoEjecutor = tarjetaInfo(infoPage, "Executor")
tInfoEjecutor.Set(detectarExecutor())

local tInfoHora = tarjetaInfo(infoPage, "Hora de juego")
task.spawn(function()
    while tInfoHora.Frame.Parent do
        local h = math.floor(os.clock() / 3600)
        local m = math.floor((os.clock() % 3600) / 60)
        local s = math.floor(os.clock() % 60)
        tInfoHora.Set(string.format("%d h  %d m  %d s", h, m, s))
        task.wait(1)
    end
end)

local tInfoVel = tarjetaInfo(infoPage, "Velocidad actual")
task.spawn(function()
    while tInfoVel.Frame.Parent do
        local ok, h = pcall(hum)
        if ok then tInfoVel.Set("WalkSpeed: " .. h.WalkSpeed .. "  |  JumpPower: " .. h.JumpPower) end
        task.wait(1)
    end
end)

-- ═══════════════ PESTAÑA: MOVIMIENTO ═══════════════
local movPage = nuevaPestania("Movimiento", "🏃", 2)

separador(movPage, "Velocidad y salto")

local slVel = crear("Frame", {
    Size = UDim2.new(1, 0, 0, 56), BackgroundColor3 = C.Tarjeta, Parent = movPage,
}, {crear("UICorner", {CornerRadius = UDim2.new(0, 8, 0, 8)})})

crear("TextLabel", {
    Size = UDim2.new(1, -80, 0, 20), Position = UDim2.new(0, 14, 0, 6),
    BackgroundTransparency = 1, Text = "Velocidad (16 - 250)", TextColor3 = C.Texto,
    Font = Enum.Font.GothamMedium, TextSize = 12, ZIndex = 2,
    TextXAlignment = Enum.TextXAlignment.Left, Parent = slVel,
})
local lblVel = crear("TextLabel", {
    Size = UDim2.new(0, 60, 0, 20), Position = UDim2.new(1, -74, 0, 6),
    BackgroundTransparency = 1, Text = "60", TextColor3 = C.Acento,
    Font = Enum.Font.GothamBold, TextSize = 12, ZIndex = 2,
    TextXAlignment = Enum.TextXAlignment.Right, Parent = slVel,
})
local barraVel = crear("Frame", {
    Size = UDim2.new(1, -28, 0, 6), Position = UDim2.new(0, 14, 0, 36),
    BackgroundColor3 = C.Tarjeta2, Parent = slVel,
}, {crear("UICorner", {CornerRadius = UDim2.new(1, 0, 1, 0)})})
local rellenoVel = crear("Frame", {
    Size = UDim2.new(0.18, 0, 1, 0), BackgroundColor3 = C.Acento, Parent = barraVel,
}, {crear("UICorner", {CornerRadius = UDim2.new(1, 0, 1, 0)})})

local arrastrandoVel = false
local function actualizarVel(input)
    local alfa = math.clamp((input.Position.X - barraVel.AbsolutePosition.X) / barraVel.AbsoluteSize.X, 0, 1)
    local v = math.floor(16 + (250 - 16) * alfa)
    Config.Velocidad = v
    rellenoVel.Size = UDim2.new(alfa, 0, 1, 0)
    lblVel.Text = tostring(v)
    local ok, h = pcall(hum)
    if ok then h.WalkSpeed = v end
end
barraVel.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        arrastrandoVel = true
        actualizarVel(i)
    end
end)
UserInputService.InputChanged:Connect(function(i)
    if arrastrandoVel and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        actualizarVel(i)
    end
end)
UserInputService.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        arrastrandoVel = false
    end
end)

toggle(movPage, "🕊️  Modo vuelo (WASD + Espacio/Shift)", false, setVuelo)
toggle(movPage, "👻  NoClip (atravesar paredes)", false, setNoClip)
toggle(movPage, "🪶  Caída suave", true, function(v)
    if v then
        if not _G.NovaCaida then
            _G.NovaCaida = RunService.Heartbeat:Connect(function()
                local c = Jugador.Character
                local r = c and c:FindFirstChild("HumanoidRootPart")
                if r and r.AssemblyLinearVelocity.Y < -50 then
                    local vel = r.AssemblyLinearVelocity
                    r.AssemblyLinearVelocity = Vector3.new(vel.X, -15, vel.Z)
                end
            end)
        end
    elseif _G.NovaCaida then
        _G.NovaCaida:Disconnect()
        _G.NovaCaida = nil
    end
end)

-- ═══════════════ PESTAÑA: JUGADOR ═══════════════
local jugPage = nuevaPestania("Jugador", "👤", 3)

separador(jugPage, "Ajustes rápidos")

boton(jugPage, "🐇 Velocidad rápida (100)", function()
    Config.Velocidad = 100
    local ok, h = pcall(hum)
    if ok then h.WalkSpeed = 100 end
    notificar("Velocidad", "Establecida a 100")
end)

boton(jugPage, "🐌 Velocidad normal (16)", function()
    Config.Velocidad = 16
    local ok, h = pcall(hum)
    if ok then h.WalkSpeed = 16 end
    notificar("Velocidad", "Restaurada a 16")
end)

boton(jugPage, "🦘 Salto alto (150)", function()
    local ok, h = pcall(hum)
    if ok then
        h.UseJumpPower = true
        h.JumpPower = 150
    end
    notificar("Salto", "JumpPower: 150")
end)

toggle(jugPage, "💚 Infinita salud", false, function(v)
    local ok, h = pcall(hum)
    if not ok then return end
    h.Health = math.huge
    notificar("Salud", v and "Infinita activada" or "Desactivada")
end)

-- ═══════════════ PESTAÑA: VISUAL ═══════════════
local visPage = nuevaPestania("Visual", "👁", 4)

separador(visPage, "Mejoras visuales")

toggle(visPage, "🌕 Fullbright (todo brillante)", false, function(v)
    Lighting.Brightness = v and 2 or 1
    Lighting.ClockTime = v and 14 or 14
    notificar("Visual", v and "Fullbright activado" or "Fullbright desactivado")
end)

toggle(visPage, "✨ ESP Jugadores (resaltado)", false, function(v)
    local carpeta = workspace:FindFirstChild("NovaESP") or crear("Folder", {Name = "NovaESP", Parent = workspace})
    for _, pl in pairs(Players:GetPlayers()) do
        if pl ~= Jugador and pl.Character then
            local hl = carpeta:FindFirstChild(pl.Name)
            if v and not hl then
                hl = crear("Highlight", {
                    Name = pl.Name, FillColor = C.Acento, OutlineColor = C.Acento,
                    Parent = carpeta,
                })
                hl.Adornee = pl.Character
            elseif not v and hl then
                hl:Destroy()
            end
        end
    end
    notificar("ESP", v and "Jugadores resaltados" or "ESP desactivado")
end)

-- ═══════════════ PESTAÑA: TELEPORTE ═══════════════
local tpPage = nuevaPestania("Teleporte", "🌀", 5)

separador(tpPage, "Ir a un punto del mapa")

boton(tpPage, "🔍 Escanear lugares (Workspace)", function()
    local encontrados = {}
    for _, d in pairs(workspace:GetDescendants()) do
        if (d:IsA("Part") or d:IsA("MeshPart")) and #encontrados < 10 then
            if d.Name:lower():find("spawn") or d.Name:lower():find("teleport")
            or d.Name:lower():find("island") or d.Name:lower():find("tp") then
                table.insert(encontrados, d.Name)
            end
        end
    end
    notificar("Escaner", #encontrados > 0 and table.concat(encontrados, ", ") or "No se encontraron puntos obvios")
end)

boton(tpPage, "⬆️ Subir al aire", function()
    local c = Jugador.Character
    local r = c and c:FindFirstChild("HumanoidRootPart")
    if r then
        r.CFrame = r.CFrame + Vector3.new(0, 100, 0)
        notificar("Teleporte", "Elevado 100 studs")
    end
end)

boton(tpPage, "🎯 Teleporte al centro del mapa", function()
    local c = Jugador.Character
    local r = c and c:FindFirstChild("HumanoidRootPart")
    if r then
        r.CFrame = CFrame.new(0, 50, 0)
        notificar("Teleporte", "Centro (0, 50, 0)")
    end
end)

-- ═══════════════ PESTAÑA: CONFIG ═══════════════
local cfgPage = nuevaPestania("Config", "💾", 6)

boton(cfgPage, "💾  Guardar configuración", function()
    local ok = pcall(function()
        if writefile then
            writefile(ARCHIVO_CONF, HttpService:JSONEncode(Config))
        end
    end)
    notificar("Config", ok and "Guardada" or "Executor sin soporte de archivos")
end)

boton(cfgPage, "📂  Cargar configuración", function()
    local ok, datos = pcall(function()
        if readfile and isfile and isfile(ARCHIVO_CONF) then
            return readfile(ARCHIVO_CONF)
        end
        return nil
    end)
    if ok and datos then
        local dec = pcall(function()
            local d = HttpService:JSONDecode(datos)
            for k, v in pairs(d) do Config[k] = v end
        end)
        notificar("Config", dec and "Cargada" or "Error al leer")
    else
        notificar("Config", "No hay configuración guardada")
    end
end)

tarjetaInfo(cfgPage, "Versión del hub"):Set("Nova Hub v" .. HUB_VERSION .. " · Sin key")
tarjetaInfo(cfgPage, "Executor detectado"):Set(detectarExecutor())

-- ═══════════════ REAPLICAR AL RESPAWNEAR ═══════════════
Jugador.CharacterAdded:Connect(function()
    task.wait(1)
    local ok, h = pcall(hum)
    if ok then
        h.WalkSpeed = Config.Velocidad
        h.UseJumpPower = true
        h.JumpPower = Config.Salto
    end
end)

-- ═══════════════ ACTIVAR PRIMERA PESTAÑA + AVISO ═══════════════
for _, t in pairs(listaTabs:GetChildren()) do
    if t:IsA("TextButton") then
        t.BackgroundColor3 = C.Tarjeta
        break
    end
end
local primeraBtn = listaTabs:GetChildren()[1]
if primeraBtn and primeraBtn:IsA("TextButton") then
    primeraBtn.BackgroundColor3 = C.Acento
    primeraBtn.Label.TextColor3 = C.Fondo
end
infoPage.Visible = true

notificar("✦ Nova Hub", "Cargado correctamente · v" .. HUB_VERSION .. " · Sin key")
print("✦ Nova Hub v" .. HUB_VERSION .. " ejecutado")
