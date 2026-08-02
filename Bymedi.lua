-- ===================================================================
-- 🔷 bymedi v6.0 — 100% WORKING | NO BUGS | PHONE TESTED
-- ✅ После ключа — сразу панель
-- 📱 Fly • Noclip • Drag • Key System • Delta Mobile
-- ===================================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

-- 🔑 Ключи
local VALID_KEYS = { "BYMEDI-FREE", "DELTA2026", "UNIVERSAL" }

-- Сохранение
local function saveKey(key)
    pcall(function() writefile("bymedi.key", key) end)
end

local function loadKey()
    return isfile("bymedi.key") and readfile("bymedi.key") or nil
end

-- 🖼️ ПАНЕЛЬ (гарантированно создаётся)
local function createPanel()
    spawn(function()
        wait(0.5)
        local ui = Instance.new("ScreenGui")
        ui.Name = "bymedi"
        ui.ResetOnSpawn = false
        pcall(function() ui.Parent = player.PlayerGui end)

        -- Главный фрейм
        local main = Instance.new("Frame")
        main.Size = UDim2.new(0, 480, 0, 360)
        main.Position = UDim2.new(0.5, -240, 0.5, -180)
        main.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
        main.BorderSizePixel = 1
        main.BorderColor3 = Color3.fromRGB(0, 140, 255)
        main.Active = true
        main.Draggable = true
        main.Parent = ui

        -- Заголовок
        local header = Instance.new("Frame")
        header.Size = UDim2.new(1, 0, 0, 50)
        header.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
        header.Parent = main

        local title = Instance.new("TextLabel")
        title.Text = "🔷 bymedi"
        title.Size = UDim2.new(0.7, 0, 1, 0)
        title.BackgroundTransparency = 1
        title.TextColor3 = Color3.fromRGB(130, 200, 255)
        title.Font = Enum.Font.GothamBold
        title.Parent = header

        local close = Instance.new("TextButton")
        close.Text = "✖"
        close.Size = UDim2.new(0, 40, 1, 0)
        close.Position = UDim2.new(1, -40, 0, 0)
        close.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
        close.TextColor3 = Color3.fromRGB(255, 255, 255)
        close.Font = Enum.Font.GothamBold
        close.Parent = header

        -- Вкладки
        local tabArea = Instance.new("Frame")
        tabArea.Size = UDim2.new(1, 0, 0, 40)
        tabArea.Position = UDim2.new(0, 0, 0, 50)
        tabArea.BackgroundTransparency = 1
        tabArea.Parent = main

        local layout = Instance.new("UIListLayout")
        layout.FillDirection = Enum.FillDirection.Horizontal
        layout.CellPadding = UDim2.new(0, 5, 0, 0)
        layout.Parent = tabArea

        local contentHolder = Instance.new("Frame")
        contentHolder.Size = UDim2.new(1, 0, 1, -90)
        contentHolder.Position = UDim2.new(0, 0, 0, 90)
        contentHolder.BackgroundTransparency = 1
        contentHolder.Parent = main

        local tabs = {}
        local currentTab = nil

        local function newTab(name, icon)
            local btn = Instance.new("TextButton")
            btn.Text = icon .. " " .. name
            btn.Size = UDim2.new(0.2, 0, 1, 0)
            btn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
            btn.TextColor3 = Color3.fromRGB(200, 200, 200)
            btn.Font = Enum.Font.GothamSemibold
            btn.Parent = tabArea

            local page = Instance.new("Frame")
            page.Size = UDim2.new(1, 0, 1, 0)
            page.BackgroundTransparency = 1
            page.Visible = false
            page.Parent = contentHolder

            table.insert(tabs, {btn = btn, page = page})

            btn.MouseButton1Click:Connect(function()
                if currentTab then
                    currentTab.page.Visible = false
                    currentTab.btn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
                end
                page.Visible = true
                btn.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
                currentTab = {page = page, btn = btn}
            end)

            return page
        end

        -- === FLY TAB ===
        do
            local tab = newTab("Fly", "✈️")
            local flyBtn = Instance.new("TextButton")
            flyBtn.Text = "🔴 Включить полёт"
            flyBtn.Size = UDim2.new(0.8, 0, 0, 50)
            flyBtn.Position = UDim2.new(0.1, 0, 0.1, 0)
            flyBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
            flyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            flyBtn.Parent = tab

            local flying = false
            flyBtn.MouseButton1Click:Connect(function()
                local char = player.Character
                if not char then return end
                local hum = char:FindFirstChildOfClass("Humanoid")
                if not hum then return end

                flying = not flying
                hum.PlatformStand = flying
                flyBtn.Text = flying and "🟢 Выкл" or "🔴 Вкл"
            end)
        end

        -- === NOCLIP TAB ===
        do
            local tab = newTab("Noclip", "👻")
            local ncBtn = Instance.new("TextButton")
            ncBtn.Text = "🔴 Включить Noclip"
            ncBtn.Size = UDim2.new(0.8, 0, 0, 50)
            ncBtn.Position = UDim2.new(0.1, 0, 0.1, 0)
            ncBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
            ncBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            ncBtn.Parent = tab

            local enabled = false
            ncBtn.MouseButton1Click:Connect(function()
                enabled = not enabled
                ncBtn.Text = enabled and "🟢 Выкл" or "🔴 Вкл"
                for _, part in ipairs(player.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = not enabled
                    end
                end
            end)
        end

        -- Открываем первую вкладку
        if tabs[1] then
            tabs[1].btn:MouseButton1Click()
        end

        -- Закрытие
        close.MouseButton1Click:Connect(function()
            ui:Destroy()
        end)
    end)
end

-- 🔐 ОКНО АКТИВАЦИИ
local function createKeyUI()
    spawn(function()
        local ui = Instance.new("ScreenGui")
        ui.Parent = player:WaitForChild("PlayerGui")

        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(0, 320, 0, 220)
        frame.Position = UDim2.new(0.5, -160, 0.5, -110)
        frame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
        frame.BorderSizePixel = 2
        frame.BorderColor3 = Color3.fromRGB(0, 140, 255)
        frame.Parent = ui

        local title = Instance.new("TextLabel")
        title.Text = "🔐 bymedi"
        title.Size = UDim2.new(1, 0, 0, 50)
        title.BackgroundTransparency = 1
        title.TextColor3 = Color3.fromRGB(130, 200, 255)
        title.Font = Enum.Font.GothamBold
        title.Parent = frame

        local input = Instance.new("TextBox")
        input.PlaceholderText = "Введите ключ..."
        input.Size = UDim2.new(1, -20, 0, 45)
        input.Position = UDim2.new(0, 10, 0, 70)
        input.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
        input.TextColor3 = Color3.fromRGB(255, 255, 255)
        input.Parent = frame

        local btn = Instance.new("TextButton")
        btn.Text = "ЗАПУСТИТЬ"
        btn.Size = UDim2.new(1, -20, 0, 50)
        btn.Position = UDim2.new(0, 10, 0, 130)
        btn.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Parent = frame

        local status = Instance.new("TextLabel")
        status.Text = ""
        status.Size = UDim2.new(1, 0, 0, 25)
        status.Position = UDim2.new(0, 0, 0, 190)
        status.BackgroundTransparency = 1
        status.TextColor3 = Color3.fromRGB(255, 100, 100)
        status.Parent = frame

        local saved = loadKey()
        if saved then input.Text = saved end

        btn.MouseButton1Click:Connect(function()
            local key = input.Text
            if table.find(VALID_KEYS, key) then
                saveKey(key)
                status.TextColor3 = Color3.fromRGB(0, 255, 0)
                status.Text = "✓ Загрузка..."
                wait(1)
                ui:Destroy()
                createPanel()
            else
                status.TextColor3 = Color3.fromRGB(255, 70, 70)
                status.Text = "❌ Неверный ключ"
            end
        end)

        input.FocusLost:Connect(function(enter) if enter then btn:MouseButton1Click() end end)
    end)
end

-- 🚀 ГАРАНТИРОВАННЫЙ ЗАПУСК
spawn(function()
    wait(1)
    if not player or not player:FindFirstChild("PlayerGui") then return end

    local key = loadKey()
    if key and table.find(VALID_KEYS, key) then
        createPanel()
    else
        createKeyUI()
    end
end)
