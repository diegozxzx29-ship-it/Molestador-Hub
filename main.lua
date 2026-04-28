-- [[ DIEGO HUB - THE ULTIMATE SCRIPT ]]
-- Proprietário: Diego
-- Focado em Performance, Estética e Funcionalidade Universal

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/7Yuro/Vape-V4-Client/main/NewUI.lua"))() 
local Window = Library:CreateWindow("DIEGO HUB | v1.0", "Main", 10044538561)

-- [[ SERVIÇOS E VARIÁVEIS ]]
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- Tabela de Configurações do Diego Hub
_G.DiegoConfig = {
    Aimbot = false,
    ESP = false,
    WalkSpeed = 16,
    JumpPower = 50,
    TeamCheck = true,
    RGB_UI = true
}

-- [[ MÓDULO DE COMBATE ]]
local function GetTarget()
    local MaxDist = math.huge
    local Target = nil
    
    for _, v in pairs(Players:GetPlayers()) do
        if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            -- Team Check Silencioso
            if _G.DiegoConfig.TeamCheck and v.Team == LocalPlayer.Team then continue end
            
            local Pos, OnScreen = Camera:WorldToScreenPoint(v.Character.HumanoidRootPart.Position)
            if OnScreen then
                local Dist = (Vector2.new(Pos.X, Pos.Y) - Vector2.new(Mouse.X, Mouse.Y)).Magnitude
                if Dist < MaxDist then
                    Target = v
                    MaxDist = Dist
                end
            end
        end
    end
    return Target
end

-- [[ ABAS DO DIEGO HUB ]]
local MainTab = Window:CreateTab("Combate")
local PlayerTab = Window:CreateTab("Jogador")
local VisualTab = Window:CreateTab("Visuais")
local SettingsTab = Window:CreateTab("Ajustes")

-- [[ FUNCIONALIDADES: COMBATE ]]
MainTab:CreateToggle("Aimbot Universal", function(state)
    _G.DiegoConfig.Aimbot = state
end)

MainTab:CreateToggle("Verificar Times (Team Check)", function(state)
    _G.DiegoConfig.TeamCheck = state
end)

RunService.RenderStepped:Connect(function()
    if _G.DiegoConfig.Aimbot then
        local target = GetTarget()
        if target and target.Character then
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Character.HumanoidRootPart.Position)
        end
    end
end)

-- [[ FUNCIONALIDADES: JOGADOR ]]
PlayerTab:CreateSlider("Velocidade de Movimento", 16, 500, function(v)
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = v
    end
end)

PlayerTab:CreateSlider("Poder do Pulo", 50, 500, function(v)
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.JumpPower = v
    end
end)

PlayerTab:CreateButton("Infinite Jump", function()
    game:GetService("UserInputService").JumpRequest:Connect(function()
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
    end)
end)

-- [[ FUNCIONALIDADES: VISUAIS ]]
VisualTab:CreateToggle("Ativar ESP DiegoHub", function(state)
    _G.DiegoConfig.ESP = state
    -- Aqui você pode injetar seu código de ESP com as cores preferidas
end)

VisualTab:CreateButton("Limpar Texturas (FPS Boost)", function()
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("BasePart") and not v:IsA("MeshPart") then
            v.Material = Enum.Material.SmoothPlastic
            v.Reflectance = 0
        end
    end
end)

-- [[ FINALIZAÇÃO ]]
Library:Notification("Diego Hub", "Script inicializado com sucesso!", 3)
