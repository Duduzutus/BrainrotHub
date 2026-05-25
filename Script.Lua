local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Sistema de regeneração: deletar GUI antiga se existir
local oldGui = playerGui:FindFirstChild("AutoBuyGui")
if oldGui then
	oldGui:Destroy()
	print("✓ Interface anterior deletada")
end

-- Criar ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AutoBuyGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Criar Frame preto transparente (painel principal)
local mainPanel = Instance.new("Frame")
mainPanel.Name = "MainPanel"
mainPanel.Size = UDim2.new(0, 250, 0, 230)
mainPanel.Position = UDim2.new(0.5, -125, 0.5, -115) -- Centro da tela
mainPanel.BackgroundColor3 = Color3.fromRGB(20, 20, 20) -- Preto
mainPanel.BackgroundTransparency = 0.3 -- 30% transparência
mainPanel.BorderSizePixel = 0
mainPanel.Parent = screenGui

-- Adicionar corner radius
local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 12)
panelCorner.Parent = mainPanel

-- Adicionar borda colorida animada (stroke)
local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(255, 0, 0) -- Cor inicial vermelha
panelStroke.Thickness = 3
panelStroke.Parent = mainPanel

-- Cores para animação da borda (arco-íris bonito)
local rainbowColors = {
	Color3.fromRGB(255, 0, 0),      -- Vermelho
	Color3.fromRGB(255, 127, 0),    -- Laranja
	Color3.fromRGB(255, 255, 0),    -- Amarelo
	Color3.fromRGB(0, 255, 0),      -- Verde
	Color3.fromRGB(0, 127, 255),    -- Azul claro
	Color3.fromRGB(75, 0, 130),     -- Indigo
	Color3.fromRGB(148, 0, 211)     -- Violeta
}

-- Criar Label de título
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, 0, 0, 30)
titleLabel.Position = UDim2.new(0, 0, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.TextColor3 = Color3.fromRGB(255, 50, 50) -- Vermelho bonito
titleLabel.TextSize = 18
titleLabel.Font = Enum.Font.GothamBlack
titleLabel.Text = "Brainrot Hub"
titleLabel.Parent = mainPanel

-- ===== LABEL PARA BOTÃO 1 (Em cima) =====
local label1 = Instance.new("TextLabel")
label1.Name = "Label1"
label1.Size = UDim2.new(0, 180, 0, 20)
label1.Position = UDim2.new(0.5, -90, 0, 40) -- Acima do botão
label1.BackgroundTransparency = 1
label1.TextColor3 = Color3.fromRGB(255, 255, 0) -- Amarelo
label1.TextSize = 13
label1.Font = Enum.Font.GothamBold
label1.Text = "Auto Defender"
label1.Parent = mainPanel

-- ===== PRIMEIRO BOTÃO =====
local button1 = Instance.new("TextButton")
button1.Name = "AutoDefenderButton"
button1.Size = UDim2.new(0, 180, 0, 40)
button1.Position = UDim2.new(0.5, -90, 0, 60) -- Abaixo da label
button1.BackgroundColor3 = Color3.fromRGB(255, 0, 0) -- Vermelho inicial (desativado)
button1.TextColor3 = Color3.fromRGB(255, 255, 255)
button1.TextSize = 0 -- Sem texto no botão
button1.Font = Enum.Font.GothamBold
button1.Text = ""
button1.Parent = mainPanel

local buttonCorner1 = Instance.new("UICorner")
buttonCorner1.CornerRadius = UDim.new(0, 8)
buttonCorner1.Parent = button1

-- ===== LABEL PARA BOTÃO 2 (Em cima) =====
local label2 = Instance.new("TextLabel")
label2.Name = "Label2"
label2.Size = UDim2.new(0, 180, 0, 20)
label2.Position = UDim2.new(0.5, -90, 0, 110) -- Acima do botão
label2.BackgroundTransparency = 1
label2.TextColor3 = Color3.fromRGB(0, 150, 255) -- Azul
label2.TextSize = 13
label2.Font = Enum.Font.GothamBold
label2.Text = "Auto Gear"
label2.Parent = mainPanel

-- ===== SEGUNDO BOTÃO =====
local button2 = Instance.new("TextButton")
button2.Name = "AutoGearButton"
button2.Size = UDim2.new(0, 180, 0, 40)
button2.Position = UDim2.new(0.5, -90, 0, 130) -- Abaixo da label
button2.BackgroundColor3 = Color3.fromRGB(255, 0, 0) -- Vermelho inicial (desativado)
button2.TextColor3 = Color3.fromRGB(255, 255, 255)
button2.TextSize = 0 -- Sem texto no botão
button2.Font = Enum.Font.GothamBold
button2.Text = ""
button2.Parent = mainPanel

local buttonCorner2 = Instance.new("UICorner")
buttonCorner2.CornerRadius = UDim.new(0, 8)
buttonCorner2.Parent = button2

-- ===== VARIÁVEIS DE ESTADO =====
local isActive1 = false
local isActive2 = false

-- Items para cada botão
local buyItems1 = {
	{shop = "DefenderShop", item = 10},
	{shop = "DefenderShop", item = 9}
}

local buyItems2 = {
	{shop = "GearShop", item = 6},
	{shop = "GearShop", item = 5},
	{shop = "GearShop", item = 4}
}

-- ===== FUNÇÃO PARA COMPRAR =====
local function buyItemsFunction(itemsList)
	for _, itemData in ipairs(itemsList) do
		local args = {itemData.shop, itemData.item}
		pcall(function()
			game:GetService("ReplicatedStorage"):WaitForChild("SharedModules"):WaitForChild("Network"):WaitForChild("BuyItemShopItem"):InvokeServer(unpack(args))
		end)
	end
end

-- ===== FUNÇÃO PARA ALTERNAR ESTADO DO BOTÃO 1 =====
local function toggleButton1()
	isActive1 = not isActive1
	
	if isActive1 then
		button1.BackgroundColor3 = Color3.fromRGB(0, 255, 0) -- Verde (ativado)
	else
		button1.BackgroundColor3 = Color3.fromRGB(255, 0, 0) -- Vermelho (desativado)
	end
end

-- ===== FUNÇÃO PARA ALTERNAR ESTADO DO BOTÃO 2 =====
local function toggleButton2()
	isActive2 = not isActive2
	
	if isActive2 then
		button2.BackgroundColor3 = Color3.fromRGB(0, 255, 0) -- Verde (ativado)
	else
		button2.BackgroundColor3 = Color3.fromRGB(255, 0, 0) -- Vermelho (desativado)
	end
end

-- ===== EVENTOS DE CLIQUE =====
button1.MouseButton1Click:Connect(function()
	toggleButton1()
end)

button2.MouseButton1Click:Connect(function()
	toggleButton2()
end)

-- ===== LOOP PARA EXECUTAR COMPRAS A CADA SEGUNDO + ANIMAR BORDA =====
local lastBuyTime1 = 0
local lastBuyTime2 = 0
local colorIndex = 1
local colorChangeTimer = 0

local buyLoop = RunService.RenderStepped:Connect(function()
	local currentTime = tick()
	
	-- Botão 1 - Executa a cada 1 segundo
	if isActive1 and (currentTime - lastBuyTime1) >= 1 then
		buyItemsFunction(buyItems1)
		lastBuyTime1 = currentTime
	end
	
	-- Botão 2 - Executa a cada 1 segundo
	if isActive2 and (currentTime - lastBuyTime2) >= 1 then
		buyItemsFunction(buyItems2)
		lastBuyTime2 = currentTime
	end
	
	-- ===== ANIMAR BORDA =====
	colorChangeTimer = colorChangeTimer + 0.016 -- Aproximadamente 60 FPS
	
	if colorChangeTimer >= 0.1 then -- Muda de cor a cada 0.1 segundos
		colorIndex = colorIndex + 1
		if colorIndex > #rainbowColors then
			colorIndex = 1
		end
		panelStroke.Color = rainbowColors[colorIndex]
		colorChangeTimer = 0
	end
end)

-- ===== SISTEMA DE DRAG DO PAINEL =====
local dragStart, startPos, isDragging = nil, nil, false

mainPanel.InputBegan:Connect(function(input, gameProcessed)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		-- Verificar se não está clicando nos botões
		local mousePos = UserInputService:GetMouseLocation()
		
		local button1AbsPos = button1.AbsolutePosition
		local button1Size = button1.AbsoluteSize
		local isClickingButton1 = mousePos.X >= button1AbsPos.X and 
								  mousePos.X <= button1AbsPos.X + button1Size.X and
								  mousePos.Y >= button1AbsPos.Y and 
								  mousePos.Y <= button1AbsPos.Y + button1Size.Y
		
		local button2AbsPos = button2.AbsolutePosition
		local button2Size = button2.AbsoluteSize
		local isClickingButton2 = mousePos.X >= button2AbsPos.X and 
								  mousePos.X <= button2AbsPos.X + button2Size.X and
								  mousePos.Y >= button2AbsPos.Y and 
								  mousePos.Y <= button2AbsPos.Y + button2Size.Y
		
		if not isClickingButton1 and not isClickingButton2 then
			isDragging = true
			dragStart = mousePos
			startPos = mainPanel.Position
		end
	end
end)

mainPanel.InputChanged:Connect(function(input, gameProcessed)
	if input.UserInputType == Enum.UserInputType.MouseMovement then
		if isDragging and dragStart then
			local mousePos = UserInputService:GetMouseLocation()
			local delta = mousePos - dragStart
			mainPanel.Position = UDim2.new(
				startPos.X.Scale, startPos.X.Offset + delta.X,
				startPos.Y.Scale, startPos.Y.Offset + delta.Y
			)
		end
	end
end)

mainPanel.InputEnded:Connect(function(input, gameProcessed)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		isDragging = false
		dragStart = nil
	end
end)

-- ===== LIMPEZA =====
local function cleanup()
	if buyLoop then
		buyLoop:Disconnect()
	end
	if screenGui and screenGui.Parent then
		screenGui:Destroy()
	end
end

game:BindToClose(cleanup)

print("✓ Brainrot Hub ativado!")
print("Auto Defender: DefenderShop (10, 9)")
print("Auto Gear: GearShop (6, 5, 4)")
print("Vermelho = Desativado | Verde = Ativado")
print("Executa automaticamente a cada 1 segundo quando ativado")
print("Arraste o painel para mover")
