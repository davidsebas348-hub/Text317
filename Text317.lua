-- =========================
-- TOGGLE ROUND TIMER VISIBLE
-- =========================

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local existingGui = playerGui:FindFirstChild("RoundTimerGUI")

-- Si ya existe → solo cambiar Visible
if existingGui then
	existingGui.Enabled = not existingGui.Enabled
	print("Round Timer Visible:", existingGui.Enabled)
	return
end

-- =========================
-- CREAR GUI (PRIMERA VEZ)
-- =========================

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "RoundTimerGUI"
screenGui.ResetOnSpawn = false
screenGui.DisplayOrder = 999
screenGui.IgnoreGuiInset = true
screenGui.Parent = playerGui

local timerLabel = Instance.new("TextLabel")
timerLabel.Size = UDim2.new(0, 110, 0, 60)
timerLabel.Position = UDim2.new(0.5, -50, 0, 10)
timerLabel.BackgroundTransparency = 1
timerLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
timerLabel.Font = Enum.Font.SourceSansBold
timerLabel.TextScaled = true
timerLabel.TextStrokeTransparency = 0
timerLabel.TextStrokeColor3 = Color3.fromRGB(0,0,0)
timerLabel.Text = "0"
timerLabel.Parent = screenGui

-- =========================
-- ACTUALIZAR TIEMPO
-- =========================

local function actualizarTiempo()

	if not screenGui.Enabled then
		return
	end

	local roundPart = Workspace:FindFirstChild("RoundTimerPart")
	if not roundPart then return end

	local timeValue = roundPart:GetAttribute("Time") or -1

	if timeValue == -1 then
		timerLabel.Text = "0"
	else
		timerLabel.Text = tostring(math.floor(timeValue))
	end
end

RunService.RenderStepped:Connect(actualizarTiempo)
