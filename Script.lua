-- [[ FANTOM ANALYZER FOR DELTA MOBILE (UI LIB EDITION) ]] --
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")

-- Скачиваем стабильную библиотеку интерфейса для мобильных
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Venyx/Venyx-UI-Library/master/source.lua"))()
local UI = Library.new("Fantom Analyzer", "Custom")

-- Создаем вкладку и секцию
local MainTab = UI:addPage("Сканер", "rbxassetid://3944680095")
local LogSection = MainTab:addSection("Найденные промпты одежды:")

-- Функция, которая будет красиво выводить инфу в меню
local function LogObject(modelName, promptAction, promptObject)
    local text = "Модель: " .. modelName .. " | Текст: " .. promptAction .. " [" .. promptObject .. "]"
    LogSection:addButton(text, function()
        -- При нажатии на кнопку в меню скопируем инфу в буфер обмена (если Delta поддерживает)
        if setclipboard then setclipboard(text) end
    end)
end

-- Переменная для подсчета
local found = 0

-- Запуск сканирования всего Workspace
for _, obj in pairs(Workspace:GetDescendants()) do
    if obj:IsA("ProximityPrompt") then
        local parent = obj.Parent
        if parent then
            found = found + 1
            -- Передаем имя модели, текст действия (например, "Купить") и имя объекта (например, "Одежда")
            LogObject(parent.Name, obj.ActionText, obj.ObjectText)
        end
    end
end

if found == 0 then
    LogSection:addButton("❌ Промпты не найдены. Бегайте по карте!", function() end)
end

-- Авто-добавление новых объектов, если они спавнятся
Workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("ProximityPrompt") then
        task.wait(0.5)
        local parent = obj.Parent
        if parent then
            LogObject(parent.Name, obj.ActionText, obj.ObjectText)
        end
    end
end)
