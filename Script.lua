-- LocalScript (colocar em StarterGui)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DH_Scripts"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Main frame (estiloso simples)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 300, 0, 120)
mainFrame.Position = UDim2.new(0.5, -150, 0.2, 0)
mainFrame.AnchorPoint = Vector2.new(0.5, 0)
mainFrame.BackgroundTransparency = 0
mainFrame.BackgroundColor3 = Color3.fromRGB(30,30,30)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui
mainFrame.ClipsDescendants = true

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 36)
title.BackgroundTransparency = 1
title.Text = "DH Scripts"
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.TextColor3 = Color3.fromRGB(255,255,255)
title.Parent = mainFrame

-- STEAL button
local stealBtn = Instance.new("TextButton")
stealBtn.Name = "StealButton"
stealBtn.Size = UDim2.new(0.9, 0, 0, 40)
stealBtn.Position = UDim2.new(0.05, 0, 0.4, 0)
stealBtn.BackgroundColor3 = Color3.fromRGB(60,60,60)
stealBtn.BorderSizePixel = 0
stealBtn.Font = Enum.Font.GothamSemibold
stealBtn.TextSize = 18
stealBtn.TextColor3 = Color3.fromRGB(255,255,255)
stealBtn.Text = "STEAL (TESTE)"
stealBtn.Parent = mainFrame

-- Small status label (console-like)
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -10, 0, 28)
status.Position = UDim2.new(0, 5, 1, -34)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Code
status.TextSize = 14
status.TextColor3 = Color3.fromRGB(200,200,200)
status.Text = "Pronto."
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = mainFrame

-- Helper: safe print to output + status
local function logMessage(msg)
    print("[DH_Scripts] " .. msg) -- imprime no Output do Roblox Studio
    status.Text = msg
end

-- Teleport function: teleporta o jogador para a parte "TestBase" no Workspace
local function teleportToTestBase()
    local success, err = pcall(function()
        local character = player.Character or player.CharacterAdded:Wait()
        local hrp = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
        if not hrp then
            error("Não foi possível encontrar o HumanoidRootPart do personagem.")
        end

        local target = workspace:FindFirstChild("TestBase")
        if not target or not target:IsA("BasePart") then
            error("Crie uma BasePart chamada 'TestBase' no Workspace para onde quer teletransportar (só para testes).")
        end

        -- Teleport 5 studs acima para evitar prender dentro da parte
        local targetCFrame = target.CFrame + Vector3.new(0, 5, 0)
        hrp.CFrame = targetCFrame
        logMessage("Teleporte concluído para TestBase.")
    end)
    if not success then
        logMessage("Erro: " .. tostring(err))
    end
end

-- Conecta o botão
stealBtn.MouseButton1Click:Connect(function()
    logMessage("Executando ação STEAL (teste)...")
    teleportToTestBase()
end)

-- Entrada extra: atalho por tecla (opcional)
local UserInputService = game:GetService("UserInputService")
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.T then -- pressione T para teleporte de teste
        logMessage("Atalho T pressionado — teleporte (teste).")
        teleportToTestBase()
    end
end)

-- Informativo inicial
logMessage("Interface pronta. Crie 'TestBase' no Workspace e clique STEAL (TESTE).")
