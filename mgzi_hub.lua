-- LocalScript em StarterPlayerScripts
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Player = game.Players.LocalPlayer

-- GUI Principal
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = Player:WaitForChild("PlayerGui")

-- Botão Menu
local CloudButton = Instance.new("TextButton")
CloudButton.Size = UDim2.new(0, 120, 0, 40)
CloudButton.Position = UDim2.new(1, -130, 0, 10)
CloudButton.Text = "☁ Menu"
CloudButton.BackgroundColor3 = Color3.fromRGB(50, 50, 200)
CloudButton.TextColor3 = Color3.new(1, 1, 1)
CloudButton.Font = Enum.Font.GothamBold
CloudButton.TextSize = 18
CloudButton.Parent = ScreenGui
Instance.new("UICorner", CloudButton).CornerRadius = UDim.new(1, 0)

-- Frame Menu
local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 280, 0, 420)
Frame.Position = UDim2.new(1, 0, 0, 60)
Frame.BackgroundColor3 = Color3.fromRGB(255,0,0)
Frame.Parent = ScreenGui
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 15)

-- Título
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 0, 40)
Title.Text = "@mgzi.x7"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.BackgroundTransparency = 1
Title.Parent = Frame

-- 🌈 Efeito RGB no fundo
local hue = 0
game:GetService("RunService").RenderStepped:Connect(function()
	hue = (hue + 0.002) % 1
	Frame.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
end)

-- Criar abas
local TabsFrame = Instance.new("Frame")
TabsFrame.Size = UDim2.new(1, -20, 0, 35)
TabsFrame.Position = UDim2.new(0, 10, 0, 40)
TabsFrame.BackgroundTransparency = 1
TabsFrame.Parent = Frame

local TabsLayout = Instance.new("UIListLayout")
TabsLayout.FillDirection = Enum.FillDirection.Horizontal
TabsLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
TabsLayout.Padding = UDim.new(0, 10)
TabsLayout.Parent = TabsFrame

local Pages = Instance.new("Folder")
Pages.Name = "Pages"
Pages.Parent = Frame

-- Função de criar aba
local function createTab(tabName)
	local Button = Instance.new("TextButton")
	Button.Size = UDim2.new(0, 90, 1, 0)
	Button.Text = tabName
	Button.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	Button.TextColor3 = Color3.new(1, 1, 1)
	Button.Font = Enum.Font.GothamBold
	Button.TextSize = 14
	Button.Parent = TabsFrame
	Instance.new("UICorner", Button).CornerRadius = UDim.new(0, 10)

	local Page = Instance.new("Frame")
	Page.Size = UDim2.new(1, -20, 1, -90)
	Page.Position = UDim2.new(0, 10, 0, 80)
	Page.BackgroundTransparency = 1
	Page.Visible = false
	Page.Parent = Pages

	local Layout = Instance.new("UIListLayout")
	Layout.Padding = UDim.new(0, 10)
	Layout.Parent = Page

	Button.MouseButton1Click:Connect(function()
		for _, p in pairs(Pages:GetChildren()) do
			p.Visible = false
		end
		Page.Visible = true
	end)

	return Page
end

-- Criar abas
local MovimentoPage = createTab("⚡ Movimento")
local UtilidadesPage = createTab("🛠 Utilidades")
local OutrosPage = createTab("🎨 Outros")

-- Mostrar a primeira aba por padrão
MovimentoPage.Visible = true

-- Funções auxiliares
local function setInvisible(char, state)
	for _, part in pairs(char:GetDescendants()) do
		if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
			part.Transparency = state and 1 or 0
		end
	end
end

local function resetStats(humanoid, char)
	humanoid.WalkSpeed = 16
	humanoid.JumpPower = 50
	humanoid.JumpHeight = 7.2
	setInvisible(char, false)
end

-- Criar botões
local function makeButton(text, callback, parent)
	local Button = Instance.new("TextButton")
	Button.Size = UDim2.new(1, -20, 0, 35)
	Button.Text = text
	Button.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	Button.TextColor3 = Color3.new(1, 1, 1)
	Button.Font = Enum.Font.Gotham
	Button.TextSize = 16
	Button.AutoButtonColor = false
	Button.Parent = parent
	Instance.new("UICorner", Button).CornerRadius = UDim.new(0, 10)

	Button.MouseEnter:Connect(function()
		TweenService:Create(Button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60,60,60)}):Play()
	end)
	Button.MouseLeave:Connect(function()
		TweenService:Create(Button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(40,40,40)}):Play()
	end)

	Button.Activated:Connect(callback)
	return Button
end

-- Variáveis player
local Char, Humanoid, HRP
local function updateCharacter(char)
	Char = char
	Humanoid = Char:WaitForChild("Humanoid")
	HRP = Char:WaitForChild("HumanoidRootPart")
end
updateCharacter(Player.Character or Player.CharacterAdded:Wait())
Player.CharacterAdded:Connect(updateCharacter)

local selectedPosition
local function setJump(humanoid, powerValue, heightValue)
	if humanoid.UseJumpPower then
		humanoid.JumpPower = powerValue
	else
		humanoid.JumpHeight = heightValue
	end
end

-- Botões na aba Movimento
makeButton("⚡ WalkSpeed Max", function() if Humanoid then Humanoid.WalkSpeed = 50 end end, MovimentoPage)
makeButton("🦘 Super Jump", function() if Humanoid then Humanoid.UseJumpPower = true setJump(Humanoid, 120, 12) end end, MovimentoPage)
makeButton("🚀 JumpPower Max", function() if Humanoid then Humanoid.UseJumpPower = true setJump(Humanoid, 300, 25) end end, MovimentoPage)

-- Botões na aba Utilidades
makeButton("👻 Invisibilidade", function() if Char then setInvisible(Char, true) end end, UtilidadesPage)
makeButton("📍 Selecionar Lugar", function() if HRP then selectedPosition = HRP.Position end end, UtilidadesPage)

-- 🌀 Teleporte Instantâneo com efeito e som
makeButton("🌀 Teleporte", function()
    if HRP and selectedPosition then
        -- Criar efeito visual no ponto do teleporte
        local effect = Instance.new("Part")
        effect.Size = Vector3.new(2, 2, 2)
        effect.Shape = Enum.PartType.Ball
        effect.Anchored = true
        effect.CanCollide = false
        effect.Material = Enum.Material.Neon
        effect.Color = Color3.fromRGB(0, 255, 255)
        effect.CFrame = CFrame.new(selectedPosition)
        effect.Parent = workspace

        game:GetService("Debris"):AddItem(effect, 1)

        -- Animação de expansão
        local tween = TweenService:Create(effect, TweenInfo.new(0.5), {
            Size = Vector3.new(6, 6, 6),
            Transparency = 1
        })
        tween:Play()

        -- Teleporte mantendo rotação
        HRP.CFrame = CFrame.new(selectedPosition, selectedPosition + HRP.CFrame.LookVector)

        -- Som de teleporte
        local sound = Instance.new("Sound", HRP)
        sound.SoundId = "rbxassetid://12222124"
        sound.Volume = 1
        sound:Play()
        game:GetService("Debris"):AddItem(sound, 2)
    end
end, UtilidadesPage)

makeButton("🔄 Resetar", function() if Humanoid and Char then resetStats(Humanoid, Char) end end, UtilidadesPage)
makeButton("♻ Recarregar Personagem", function() Player:LoadCharacter() end, UtilidadesPage)

-- Aba Outros
makeButton("✨ Futuro Recurso", function() print("Em breve!") end, OutrosPage)

makeButton("📜 Créditos", function()
    local msg = Instance.new("TextLabel")
    msg.Size = UDim2.new(0, 350, 0, 50)
    msg.Position = UDim2.new(0.5, -175, 0.5, -25)
    msg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    msg.BackgroundTransparency = 0.3
    msg.TextColor3 = Color3.new(1, 1, 1)
    msg.Font = Enum.Font.GothamBold
    msg.TextSize = 18
    msg.TextTransparency = 1
    msg.Text = "✨ Script Hub criado por @mgzi.x7 🚀"
    msg.Parent = ScreenGui
    Instance.new("UICorner", msg).CornerRadius = UDim.new(0, 12)

    local tweenIn = TweenService:Create(msg, TweenInfo.new(0.6), {TextTransparency = 0})
    tweenIn:Play()

    task.delay(4, function()
        local tweenOut = TweenService:Create(msg, TweenInfo.new(1), {
            TextTransparency = 1,
            BackgroundTransparency = 1
        })
        tweenOut:Play()
        game:GetService("Debris"):AddItem(msg, 1.2)
    end)
end, OutrosPage)

-- Mensagem automática ao entrar
task.delay(2, function()
    local msg = Instance.new("TextLabel")
    msg.Size = UDim2.new(0, 350, 0, 50)
    msg.Position = UDim2.new(0.5, -175, 0.5, -25)
    msg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    msg.BackgroundTransparency = 0.3
    msg.TextColor3 = Color3.new(1, 1, 1)
    msg.Font = Enum.Font.GothamBold
    msg.TextSize = 18
    msg.TextTransparency = 1
    msg.Text = "✨ Bem-vindo! Hub criado por @mgzi.x7 🚀"
    msg.Parent = ScreenGui
    Instance.new("UICorner", msg).CornerRadius = UDim.new(0, 12)

    local tweenIn = TweenService:Create(msg, TweenInfo.new(0.6), {TextTransparency = 0})
    tweenIn:Play()

    task.delay(4, function()
        local tweenOut = TweenService:Create(msg, TweenInfo.new(1), {
            TextTransparency = 1,
            BackgroundTransparency = 1
        })
        tweenOut:Play()
        game:GetService("Debris"):AddItem(msg, 1.2)
    end)
end)

-- Animação abrir/fechar
local aberto = false
local fechadoPos = UDim2.new(1, 0, 0, 60)
local abertoPos = UDim2.new(1, -300, 0, 60)
CloudButton.MouseButton1Click:Connect(function()
	aberto = not aberto
	local goal = {Position = aberto and abertoPos or fechadoPos}
	TweenService:Create(Frame, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), goal):Play()
end)

-- Sistema arrastar
local dragging, dragStart, startPos
local function startDrag(input)
	dragging = true
	dragStart = input.Position
	startPos = Frame.Position
	input.Changed:Connect(function()
		if input.UserInputState == Enum.UserInputState.End then
			dragging = false
		end
	end)
end
local function updateDrag(input)
	if dragging then
		local delta = input.Position - dragStart
		Frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end
Frame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then startDrag(input) end
end)
UserInputService.TouchStarted:Connect(function(input) startDrag(input) end)
UserInputService.TouchMoved:Connect(function(input) updateDrag(input) end)
UserInputService.TouchEnded:Connect(function() dragging = false end)
