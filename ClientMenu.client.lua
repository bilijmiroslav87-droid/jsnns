-- LocalScript -> StarterPlayer > StarterPlayerScripts
-- Открыть меню: RightShift или кнопка "M" (телефон)
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local RS = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

local lp = Players.LocalPlayer
local cam = workspace.CurrentCamera
local BG, CARD = Color3.fromRGB(12,12,14), Color3.fromRGB(24,24,28)
local WHITE, GRAY = Color3.fromRGB(245,245,245), Color3.fromRGB(130,130,138)

local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props) do o[k] = v end
	o.Parent = parent
	return o
end
local function round(o, r) new("UICorner", {CornerRadius = UDim.new(0, r or 8)}, o) end
local function stroke(o) new("UIStroke", {Color = WHITE, Transparency = 0.85, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, o) end
local function tween(o, t, p) TS:Create(o, TweenInfo.new(t, Enum.EasingStyle.Quint), p):Play() end

local gui = new("ScreenGui", {Name = "ClientMenu", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, lp:WaitForChild("PlayerGui"))
local scales = {}
local function panel(props)
	props.BackgroundColor3 = props.BackgroundColor3 or BG
	props.BorderSizePixel = 0
	local f = new("Frame", props, gui)
	round(f, 10) stroke(f)
	table.insert(scales, new("UIScale", {}, f))
	return f
end
local function label(parent, text, pos, size, color, ts)
	return new("TextLabel", {Text = text, Position = pos, Size = size, BackgroundTransparency = 1,
		TextColor3 = color or WHITE, Font = Enum.Font.MontserratMedium, TextSize = ts or 14,
		TextXAlignment = Enum.TextXAlignment.Left}, parent)
end
local function draggable(handle, frame)
	local active, start, origin
	handle.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			active, start, origin = i, i.Position, frame.Position
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if active and (i == active or i.UserInputType == Enum.UserInputType.MouseMovement) then
			local d = i.Position - start
			frame.Position = UDim2.new(origin.X.Scale, origin.X.Offset + d.X, origin.Y.Scale, origin.Y.Offset + d.Y)
		end
	end)
	UIS.InputEnded:Connect(function(i)
		if i == active or i.UserInputType == Enum.UserInputType.MouseButton1 then active = nil end
	end)
end

-- HUD
local mark = panel({Position = UDim2.fromOffset(12, 8), Size = UDim2.fromOffset(300, 34), Visible = false})
local logo = new("TextLabel", {Position = UDim2.fromOffset(0, 0), Size = UDim2.fromOffset(52, 34), Text = "luna",
	Font = Enum.Font.MontserratBlack, TextSize = 15, TextColor3 = BG, BackgroundColor3 = WHITE}, mark)
round(logo, 10)
local markText = label(mark, "", UDim2.fromOffset(62, 0), UDim2.new(1, -64, 1, 0), WHITE, 12)
markText.RichText = true
draggable(mark, mark)

local list = new("Frame", {AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 60),
	Size = UDim2.fromOffset(160, 300), BackgroundTransparency = 1, Visible = false}, gui)
new("UIListLayout", {Padding = UDim.new(0, 1), SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Right}, list)

local thud = panel({AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.62, 0),
	Size = UDim2.fromOffset(250, 76), Visible = false})
local face = new("ImageLabel", {Position = UDim2.fromOffset(10, 10), Size = UDim2.fromOffset(56, 56), BackgroundColor3 = CARD}, thud)
round(face, 6)
local tName = label(thud, "", UDim2.fromOffset(76, 10), UDim2.fromOffset(165, 20), WHITE, 16)
tName.Font, tName.TextTruncate = Enum.Font.MontserratBold, Enum.TextTruncate.AtEnd
local tHp = label(thud, "", UDim2.fromOffset(76, 31), UDim2.fromOffset(165, 16), GRAY, 12)
local barBg = new("Frame", {Position = UDim2.fromOffset(76, 57), Size = UDim2.fromOffset(162, 4), BackgroundColor3 = CARD, BorderSizePixel = 0}, thud)
local ghost = new("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(255, 90, 90), BorderSizePixel = 0}, barBg)
local bar = new("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = WHITE, BorderSizePixel = 0}, barBg)
round(barBg, 5) round(ghost, 5) round(bar, 5)
draggable(thud, thud)

local cross = new("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(6, 6), BackgroundColor3 = WHITE, Visible = false}, gui)
round(cross, 3)

-- МЕНЮ
local menu = panel({AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(560, 330), Visible = false, ZIndex = 5})
local head = new("Frame", {Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1}, menu)
label(head, "LUNA CLIENT", UDim2.fromOffset(16, 0), UDim2.new(1, -16, 1, 0), WHITE, 16)
draggable(head, menu)

local sideBar = new("Frame", {Position = UDim2.fromOffset(6, 40), Size = UDim2.new(0, 118, 1, -46),
	BackgroundColor3 = CARD, BackgroundTransparency = 0.6, BorderSizePixel = 0}, menu)
round(sideBar)
new("Frame", {Position = UDim2.fromOffset(16, 36), Size = UDim2.new(1, -32, 0, 1), BackgroundColor3 = WHITE,
	BackgroundTransparency = 0.85, BorderSizePixel = 0}, menu)

local function button(parent, text, size, pos)
	local b = new("TextButton", {Text = text, Size = size, Position = pos or UDim2.new(), BackgroundColor3 = CARD,
		TextColor3 = GRAY, Font = Enum.Font.MontserratMedium, TextSize = 14, AutoButtonColor = false, BorderSizePixel = 0}, parent)
	round(b)
	return b
end

local pages, tabs, enabled = {}, {}, {}
local function openTab(name)
	for n, p in pairs(pages) do
		p.Visible = n == name
		if n == name then
			p.Position = UDim2.fromOffset(170, 46)
			tween(p, 0.35, {Position = UDim2.fromOffset(130, 46)})
		end
		tween(tabs[n], 0.2, {BackgroundTransparency = n == name and 0 or 1, TextColor3 = n == name and WHITE or GRAY})
	end
end
for i, name in ipairs({"Визуалы", "HUD", "Косметика", "Движение", "Погода"}) do
	tabs[name] = button(menu, name, UDim2.fromOffset(110, 36), UDim2.fromOffset(10, 46 + (i - 1) * 42))
	pages[name] = new("ScrollingFrame", {Position = UDim2.fromOffset(130, 46), Size = UDim2.new(1, -140, 1, -56),
		BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y}, menu)
	new("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, pages[name])
	tabs[name].Activated:Connect(function() openTab(name) end)
end

local toasts = new("Frame", {AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -10, 1, -90),
	Size = UDim2.fromOffset(230, 250), BackgroundTransparency = 1}, gui)
new("UIListLayout", {Padding = UDim.new(0, 6), VerticalAlignment = Enum.VerticalAlignment.Bottom}, toasts)
local function notify(text)
	local holder = new("Frame", {Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1}, toasts)
	local card = new("Frame", {Position = UDim2.fromScale(1.2, 0), Size = UDim2.fromScale(1, 1), BackgroundColor3 = BG}, holder)
	round(card) stroke(card)
	label(card, text, UDim2.fromOffset(12, 0), UDim2.new(1, -12, 1, 0), WHITE, 13)
	local line = new("Frame", {Position = UDim2.new(0, 8, 1, -3), Size = UDim2.new(1, -16, 0, 2), BackgroundColor3 = WHITE, BorderSizePixel = 0}, card)
	tween(card, 0.4, {Position = UDim2.new()})
	TS:Create(line, TweenInfo.new(2, Enum.EasingStyle.Linear), {Size = UDim2.fromOffset(0, 2)}):Play()
	task.delay(2, function()
		tween(card, 0.4, {Position = UDim2.fromScale(1.2, 0)})
		task.wait(0.4)
		holder:Destroy()
	end)
end

local modules, count = {}, 0
local function module(tab, name, on, off)
	local b = button(pages[tab], "   " .. name, UDim2.new(1, -6, 0, 38))
	b.TextXAlignment = Enum.TextXAlignment.Left
	local pill = new("Frame", {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0),
		Size = UDim2.fromOffset(34, 18), BackgroundColor3 = BG, BorderSizePixel = 0}, b)
	round(pill, 9) stroke(pill)
	local dot = new("Frame", {Position = UDim2.fromOffset(3, 3), Size = UDim2.fromOffset(12, 12), BackgroundColor3 = GRAY}, pill)
	round(dot, 6)
	count += 1
	b.LayoutOrder = count * 10
	local m = {on = on, off = off, row = b, tab = tab}
	modules[name] = m
	local function flip()
		enabled[name] = not enabled[name]
		local s = enabled[name]
		notify(name .. (s and "  •  вкл" or "  •  выкл"))
		tween(b, 0.2, {TextColor3 = s and WHITE or GRAY})
		tween(dot, 0.2, {BackgroundColor3 = s and BG or GRAY, Position = UDim2.fromOffset(s and 19 or 3, 3)})
		tween(pill, 0.2, {BackgroundColor3 = s and WHITE or BG})
		if s then
			m.tag = new("TextLabel", {Text = " " .. name .. " ", AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.fromOffset(0, 16), BackgroundColor3 = BG, BackgroundTransparency = 0.25, BorderSizePixel = 0,
				TextColor3 = WHITE, Font = Enum.Font.MontserratMedium, TextSize = 11,
				Visible = tab ~= "HUD" and not name:find("^ESP "), LayoutOrder = -#name}, list)
			new("Frame", {Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0, 2, 1, 0), BorderSizePixel = 0, BackgroundColor3 = WHITE}, m.tag)
			if m.on then m.on() end
		else
			m.tag:Destroy()
			if m.off then m.off() end
		end
	end
	m.flip = flip
	b.Activated:Connect(flip)
end

local function hum() return lp.Character and lp.Character:FindFirstChildOfClass("Humanoid") end
local function root() return lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") end

-- ВИЗУАЛЫ (ESP не видно сквозь стены)
local espObjects = {}
local function clearEsp()
	for _, o in pairs(espObjects) do o:Destroy() end
	table.clear(espObjects)
end
module("Визуалы", "ESP подсветка", nil, clearEsp)
module("Визуалы", "Прицел", function() cross.Visible = true end, function() cross.Visible = false end)
module("Визуалы", "Широкий FOV", function() tween(cam, 0.4, {FieldOfView = 95}) end,
	function() tween(cam, 0.4, {FieldOfView = 70}) end)
local oldTime, oldAmbient, cc
module("Визуалы", "Лунная ночь", function()
	oldTime, oldAmbient = Lighting.ClockTime, Lighting.OutdoorAmbient
	Lighting.ClockTime, Lighting.OutdoorAmbient = 0, Color3.fromRGB(110, 110, 140)
	cc = new("ColorCorrectionEffect", {Saturation = -0.3, Contrast = 0.15}, Lighting)
end, function()
	Lighting.ClockTime, Lighting.OutdoorAmbient = oldTime, oldAmbient
	cc:Destroy()
end)

-- HUD
module("HUD", "Ватермарка", function() mark.Visible = true end, function() mark.Visible = false end)
module("HUD", "Список функций", function() list.Visible = true end, function() list.Visible = false end)
module("HUD", "Таргет HUD")

-- КОСМЕТИКА
module("Косметика", "Круги при прыжке")
local function jumpCircle()
	local r = root()
	if not (enabled["Круги при прыжке"] and r) then return end
	local ring = new("CylinderHandleAdornment", {Adornee = workspace.Terrain, Height = 0.05, Radius = 1, InnerRadius = 0.8,
		Color3 = WHITE, CFrame = CFrame.new(r.Position - Vector3.new(0, 2.8, 0)) * CFrame.Angles(math.rad(90), 0, 0)}, gui)
	tween(ring, 0.8, {Radius = 6, InnerRadius = 5.8, Transparency = 1})
	task.delay(0.8, function() ring:Destroy() end)
end

-- ИГРОК
module("Движение", "Авто спринт", function() if hum() then hum().WalkSpeed = 26 end end,
	function() if hum() then hum().WalkSpeed = 16 end end)

local function onCharacter(char)
	char:WaitForChild("HumanoidRootPart")
	char:WaitForChild("Humanoid").StateChanged:Connect(function(_, s)
		if s == Enum.HumanoidStateType.Jumping then jumpCircle() end
	end)
	for _, n in ipairs({"Трейл", "Аура", "Авто спринт"}) do
		if enabled[n] then modules[n].off() modules[n].on() end
	end
end
lp.CharacterAdded:Connect(onCharacter)
if lp.Character then task.spawn(onCharacter, lp.Character) end

-- ОТКРЫТИЕ И МАСШТАБ
local function fit()
	local v = cam.ViewportSize
	return math.clamp(math.min(v.X / 800, v.Y / 440), 0.55, 1)
end
local function menuFit()
	local v = cam.ViewportSize
	return math.min(1, v.X / 770, v.Y / 370)
end
local shown = false
local function toggle()
	shown = not shown
	local sc = menu:FindFirstChildOfClass("UIScale")
	local full = menuFit()
	if shown then
		menu.Visible, sc.Scale = true, full * 0.7
		TS:Create(sc, TweenInfo.new(0.45, Enum.EasingStyle.Back), {Scale = full}):Play()
		menu.Position = UDim2.new(0.5, -89, 0.56, 0)
		tween(menu, 0.5, {Position = UDim2.new(0.5, -89, 0.5, 0)})
	else
		tween(sc, 0.2, {Scale = 0})
		task.delay(0.2, function() if not shown then menu.Visible = false end end)
	end
end
local open = button(gui, "M", UDim2.fromOffset(44, 44), UDim2.new(0, 12, 0.4, 0))
open.TextColor3 = WHITE
stroke(open)
open.Activated:Connect(function() if not open:GetAttribute("moved") then toggle() end end)
UIS.InputBegan:Connect(function(i, typing)
	if not typing and i.KeyCode == Enum.KeyCode.RightShift then toggle() end
end)
openTab("Визуалы")
local close = button(head, "×", UDim2.fromOffset(28, 28), UDim2.new(1, -34, 0, 6))
close.TextSize = 20
close.Activated:Connect(toggle)

menu.Position = UDim2.new(0.5, -89, 0.5, 0)
for _, o in ipairs({list, toasts, open}) do table.insert(scales, new("UIScale", {}, o)) end
local function rescale()
	for _, sc in ipairs(scales) do sc.Scale = fit() end
	menu:FindFirstChildOfClass("UIScale").Scale = menuFit()
end
cam:GetPropertyChangedSignal("ViewportSize"):Connect(rescale)
rescale()

-- ОБНОВЛЕНИЕ
local function visible(char)
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = {lp.Character, char}
	local from = cam.CFrame.Position
	return workspace:Raycast(from, char.HumanoidRootPart.Position - from, params) == nil
end

local frames, timer = 0, 0
RS.RenderStepped:Connect(function(dt)
	frames += 1
	timer += dt
	if timer < 0.2 then return end
	markText.Text = string.format("%s   <font color='#82828a'>%d fps · %d ms</font>", lp.Name,
		math.floor(frames / timer), math.floor(lp:GetNetworkPing() * 1000))
	frames, timer = 0, 0

	local best, bestDist = nil, 180
	for _, p in ipairs(Players:GetPlayers()) do
		local c = p.Character
		local h = c and c:FindFirstChildOfClass("Humanoid")
		local r = c and c:FindFirstChild("HumanoidRootPart")
		if p ~= lp and h and r then
			if enabled["ESP подсветка"] and (not espObjects[p] or espObjects[p].Adornee ~= c) then
				if espObjects[p] then espObjects[p]:Destroy() end
				espObjects[p] = new("Highlight", {Adornee = c, FillTransparency = 0.8, FillColor = WHITE,
					OutlineColor = WHITE, DepthMode = Enum.HighlightDepthMode.Occluded}, gui)
			end
			local sp, onScreen = cam:WorldToViewportPoint(r.Position)
			local d = (Vector2.new(sp.X, sp.Y) - cam.ViewportSize / 2).Magnitude
			if onScreen and h.Health > 0 and d < bestDist and visible(c) then
				best, bestDist = p, d
			end
		end
	end

	if not (best and best.Character) and hum() then best = lp end
	thud.Visible = enabled["Таргет HUD"] == true and best ~= nil
	if thud.Visible then
		local h = best.Character:FindFirstChildOfClass("Humanoid")
		face.Image = "rbxthumb://type=AvatarHeadShot&id=" .. best.UserId .. "&w=150&h=150"
		tName.Text = best.DisplayName
		local far = root() and (best.Character.HumanoidRootPart.Position - root().Position).Magnitude or 0
		tHp.Text = string.format("%d HP  ·  %d studs", h.Health, far)
		local hpRatio = math.clamp(h.Health / h.MaxHealth, 0, 1)
		
		TS:Create(ghost, TweenInfo.new(0.8), {Size = UDim2.fromScale(hpRatio, 1)}):Play()
		tween(bar, 0.2, {Size = UDim2.fromScale(math.clamp(h.Health / h.MaxHealth, 0, 1), 1)})
	end
end)

-- ДОП. ВИЗУАЛЫ
local function effect(name, class, props)
	local e
	module("Визуалы", name, function() e = new(class, props, Lighting) end, function() e:Destroy() end)
end
effect("Свечение (Bloom)", "BloomEffect", {Intensity = 0.8, Size = 30, Threshold = 1})
effect("Чёрно-белый мир", "ColorCorrectionEffect", {Saturation = -1, Contrast = 0.2})
effect("Тёплый закат", "ColorCorrectionEffect", {TintColor = Color3.fromRGB(255, 205, 170), Saturation = 0.2})
effect("Размытие вдаль", "DepthOfFieldEffect", {FocusDistance = 20, InFocusRadius = 30, FarIntensity = 0.5})
module("Визуалы", "Motion Blur")
local blur = new("BlurEffect", {Size = 0}, Lighting)
module("Визуалы", "Крутящийся прицел")
local spin = new("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(26, 26), BackgroundTransparency = 1, Visible = false}, gui)
for _, q in ipairs({{0.5, 0, 2, 8}, {0.5, 1, 2, 8}, {0, 0.5, 8, 2}, {1, 0.5, 8, 2}}) do
	new("Frame", {AnchorPoint = Vector2.new(q[1], q[2]), Position = UDim2.fromScale(q[1], q[2]),
		Size = UDim2.fromOffset(q[3], q[4]), BackgroundColor3 = WHITE, BorderSizePixel = 0}, spin)
end


RS.RenderStepped:Connect(function(dt)
	local t, r = os.clock(), root()
	local color = enabled["Радужный режим"] and Color3.fromHSV(t * 0.15 % 1, 0.6, 1) or WHITE
	markText.TextColor3 = color
	spin.Visible = enabled["Крутящийся прицел"] == true
	spin.Rotation = (spin.Rotation + dt * 180) % 360
	local look = cam.CFrame.LookVector
	local turn = blur:GetAttribute("last") or look
	blur.Size = enabled["Motion Blur"] and math.min((look - turn).Magnitude * 150, 14) or 0
	blur:SetAttribute("last", look)
end)

-- ЛОГОТИП: своя картинка (Decal "Logo" в ReplicatedStorage) или полумесяц
local function logoMark(parent, size, pos, color, back)
	local holder = new("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = pos, Size = UDim2.fromOffset(size, size),
		BackgroundTransparency = 1}, parent)
	local own = game:GetService("ReplicatedStorage"):FindFirstChild("Logo")
	if own and own:IsA("Decal") then
		new("ImageLabel", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = own.Texture}, holder)
		return holder
	end
	local function disc(x, y, d, c)
		local f = new("Frame", {Position = UDim2.fromScale(x, y), Size = UDim2.fromScale(d, d), BackgroundColor3 = c, BorderSizePixel = 0}, holder)
		new("UICorner", {CornerRadius = UDim.new(1, 0)}, f)
	end
	disc(0, 0, 1, color)
	disc(0.3, -0.08, 0.86, back)
	return holder
end

-- ИНТРО
do
	local screen = new("ScreenGui", {Name = "Intro", ResetOnSpawn = false, DisplayOrder = 50, ScreenInsets = Enum.ScreenInsets.None,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, gui.Parent)
	local black = new("CanvasGroup", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(), BorderSizePixel = 0}, screen)
	local moon_ = logoMark(black, 0, UDim2.fromScale(0.5, 0.42), WHITE, Color3.new())
	local word = new("TextLabel", {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0.56), Size = UDim2.fromOffset(300, 34),
		BackgroundTransparency = 1, Font = Enum.Font.MontserratBlack, TextSize = 28, TextColor3 = WHITE, Text = "L  U  N  A",
		MaxVisibleGraphemes = 0}, black)
	local line_ = new("Frame", {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.56, 42), Size = UDim2.fromOffset(0, 1),
		BackgroundColor3 = WHITE, BorderSizePixel = 0}, black)
	TS:Create(moon_, TweenInfo.new(0.8, Enum.EasingStyle.Quint), {Size = UDim2.fromOffset(72, 72)}):Play()
	task.delay(0.4, function()
		TS:Create(word, TweenInfo.new(0.7, Enum.EasingStyle.Linear), {MaxVisibleGraphemes = 10}):Play()
		tween(line_, 0.9, {Size = UDim2.fromOffset(150, 1)})
	end)
	task.delay(2, function()
		tween(black, 0.6, {GroupTransparency = 1})
		task.wait(0.6)
		screen:Destroy()
	end)
end

print("LUNA загружена")

-- КОСМЕТИКА ИЗ TOOLBOX: положи Accessory в ReplicatedStorage > Cosmetics
local folder = game:GetService("ReplicatedStorage"):FindFirstChild("Cosmetics")
for _, item in ipairs(folder and folder:GetChildren() or {}) do
	if item:IsA("Accessory") and item:FindFirstChild("Handle") then
		local worn
		local function wear()
			local char = lp.Character
			if not char then return end
			worn = item:Clone()
			local h = worn.Handle
			h.CanCollide, h.Massless, h.Anchored = false, true, false
			local a = h:FindFirstChildOfClass("Attachment")
			local target = a and char:FindFirstChild(a.Name, true)
			local part = target and target.Parent or char:FindFirstChild("Head")
			local old = h:FindFirstChild("AccessoryWeld")
			if old then old:Destroy() end
			new("Weld", {Part0 = part, Part1 = h, C0 = target and target.CFrame or CFrame.new(),
				C1 = a and a.CFrame or CFrame.new()}, h)
			worn.Parent = char
		end
		local function takeOff() if worn then worn:Destroy() end end
		module("Косметика", item.Name, wear, takeOff)
		lp.CharacterAdded:Connect(function(c)
			c:WaitForChild("Head")
			task.wait(0.5)
			if enabled[item.Name] then takeOff() wear() end
		end)
	end
end

-- ESP: один и тот же оверлей в мире и в превью
local function overlay(parent)
	local f = new("Frame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1}, parent)
	local b = new("Frame", {Position = UDim2.fromScale(0.15, 0.12), Size = UDim2.fromScale(0.7, 0.82), BackgroundTransparency = 1}, f)
	for _, x in ipairs({0, 1}) do
		for _, y in ipairs({0, 1}) do
			for _, flat in ipairs({true, false}) do
				local c = new("Frame", {Name = "Corner", AnchorPoint = Vector2.new(x, y), Position = UDim2.fromScale(x, y),
					Size = flat and UDim2.new(0.25, 0, 0, 2) or UDim2.new(0, 2, 0.18, 0), BackgroundColor3 = WHITE, BorderSizePixel = 0}, b)
				c:SetAttribute("flat", flat)
			end
		end
	end
	local nick = new("TextLabel", {Size = UDim2.fromScale(1, 0.1), BackgroundTransparency = 1, TextScaled = true,
		Font = Enum.Font.MontserratBold, TextColor3 = WHITE, TextStrokeTransparency = 0.3}, f)
	local hpBg = new("Frame", {Position = UDim2.fromScale(0.08, 0.12), Size = UDim2.fromScale(0.035, 0.82),
		BackgroundColor3 = BG, BorderSizePixel = 0}, f)
	local hp = new("Frame", {AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.fromRGB(90, 230, 130), BorderSizePixel = 0}, hpBg)
	return function(name, ratio)
		b.Visible = enabled["ESP рамка"] == true
		hp.BackgroundColor3 = Color3.fromHSV(math.clamp(ratio, 0, 1) * 0.33, 0.7, 1)
		nick.Visible, nick.Text = enabled["ESP ник"] == true, name
		hpBg.Visible = enabled["ESP здоровье"] == true
		hp.Size = UDim2.fromScale(1, math.clamp(ratio, 0, 1))
	end
end
for _, n in ipairs({"ESP рамка", "ESP ник", "ESP здоровье"}) do module("Визуалы", n) end

local side = new("Frame", {Position = UDim2.new(1, 8, 0, 0), Size = UDim2.new(0, 170, 1, 0),
	BackgroundColor3 = BG, BorderSizePixel = 0}, menu)
round(side, 10) stroke(side)
side.ClipsDescendants = true
label(side, "Превью ESP", UDim2.fromOffset(12, 0), UDim2.fromOffset(150, 34), GRAY, 13)
local view = new("ViewportFrame", {Position = UDim2.fromOffset(5, 40), Size = UDim2.fromOffset(160, 250),
	BackgroundTransparency = 1, Ambient = Color3.fromRGB(180, 180, 180)}, side)
local world = new("WorldModel", {}, view)
local vcam = new("Camera", {FieldOfView = 40, CFrame = CFrame.lookAt(Vector3.new(0, 0, -11), Vector3.zero)}, view)
view.CurrentCamera = vcam
local preview = overlay(new("Frame", {Position = view.Position, Size = view.Size, BackgroundTransparency = 1, ZIndex = 2}, side))
local doll, colors = nil, {}
local function refreshDoll()
	local char = lp.Character
	if not char then return end
	char.Archivable = true
	if doll then doll:Destroy() end
	doll = char:Clone()
	table.clear(colors)
	for _, d in ipairs(doll:GetDescendants()) do
		if d:IsA("LuaSourceContainer") then d:Destroy()
		elseif d:IsA("BasePart") then colors[d] = d.Color end
	end
	doll.Parent = world
	doll:PivotTo(CFrame.new())
	local cf, size = doll:GetBoundingBox()
	local need = math.max(size.Y * 1.35, Vector2.new(size.X, size.Z).Magnitude * 1.2 / 0.64)
	vcam.CFrame = CFrame.lookAt(cf.Position + Vector3.new(0, 0, -need / (2 * math.tan(math.rad(20)))), cf.Position)
end

local overlays, wait = {}, 0
RS.RenderStepped:Connect(function(dt)
	wait -= dt
	if not menu.Visible then wait = 0 end
	if menu.Visible then
		if wait <= 0 or not doll then wait = math.huge refreshDoll() end
		if doll then
			doll:PivotTo(CFrame.Angles(0, math.sin(os.clock()) * 0.8, 0))
			for part, c in pairs(colors) do
				part.Color = enabled["ESP подсветка"] and c:Lerp(WHITE, 0.7) or c
			end
		end
		preview(lp.DisplayName, 0.75)
	end
	local any = enabled["ESP рамка"] or enabled["ESP ник"] or enabled["ESP здоровье"]
	for _, p in ipairs(Players:GetPlayers()) do
		local c = p.Character
		local r, h = c and c:FindFirstChild("HumanoidRootPart"), c and c:FindFirstChildOfClass("Humanoid")
		if p ~= lp and r and h then
			local o = overlays[p]
			if not o then
				local bb = new("BillboardGui", {Size = UDim2.fromScale(4.6, 6.6), StudsOffset = Vector3.new(0, 0, 2),
					AlwaysOnTop = false, ResetOnSpawn = false}, gui.Parent)
				o = {bb = bb, draw = overlay(bb)}
				overlays[p] = o
			end
			o.bb.Adornee, o.bb.Enabled = r, any == true
			o.draw(p.DisplayName, h.Health / h.MaxHealth)
		end
	end
end)
Players.PlayerRemoving:Connect(function(p)
	if overlays[p] then overlays[p].bb:Destroy() overlays[p] = nil end
end)

-- НАСТРОЙКИ (кнопка ••• у функции)
local cfg = {}
local function slider(mod, key, title, lo, hi, def)
	cfg[key] = def
	local m = modules[mod]
	if not m.box then
		m.box = new("Frame", {Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
			Visible = false, LayoutOrder = m.row.LayoutOrder + 1}, pages[m.tab])
		new("UIListLayout", {Padding = UDim.new(0, 4)}, m.box)
		local gear = button(m.row, "•••", UDim2.fromOffset(34, 30), UDim2.new(1, -86, 0, 4))
		gear.BackgroundTransparency = 1
		gear.Activated:Connect(function() m.box.Visible = not m.box.Visible end)
	end
	local row = button(m.box, "", UDim2.new(1, 0, 0, 40))
	local text = label(row, "", UDim2.fromOffset(12, 3), UDim2.new(1, -24, 0, 18), GRAY, 12)
	local line = new("Frame", {Position = UDim2.new(0, 12, 0, 27), Size = UDim2.new(1, -24, 0, 5), BackgroundColor3 = BG, BorderSizePixel = 0}, row)
	local fill = new("Frame", {BackgroundColor3 = WHITE, BorderSizePixel = 0}, line)
	local function set(v)
		cfg[key] = v
		text.Text = title .. ": " .. v
		fill.Size = UDim2.fromScale((v - lo) / (hi - lo), 1)
	end
	set(def)
	local held
	local function move(x)
		set(math.floor(lo + (hi - lo) * math.clamp((x - line.AbsolutePosition.X) / line.AbsoluteSize.X, 0, 1) + 0.5))
	end
	row.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then held = i move(i.Position.X) end
	end)
	UIS.InputChanged:Connect(function(i)
		if held and (i == held or i.UserInputType == Enum.UserInputType.MouseMovement) then move(i.Position.X) end
	end)
	UIS.InputEnded:Connect(function(i)
		if i == held or i.UserInputType == Enum.UserInputType.MouseButton1 then held = nil end
	end)
end
local function floating(b)
	b.BackgroundColor3, b.BackgroundTransparency, b.Font, b.TextSize = BG, 0.2, Enum.Font.MontserratBold, 11
	b:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(1, 0)
	local ring = b:FindFirstChildOfClass("UIStroke")
	ring.Color, ring.Thickness, ring.Transparency = WHITE, 1, 0.7
	draggable(b, b)
	local from
	b.InputBegan:Connect(function(i) from = i.Position b:SetAttribute("moved", false) end)
	b.InputChanged:Connect(function(i) if from and (i.Position - from).Magnitude > 10 then b:SetAttribute("moved", true) end end)
end
local function actionButton(text, y, key, fn)
	local b = button(gui, text, UDim2.fromOffset(54, 54), UDim2.new(1, -160, 1, y))
	b.TextColor3, b.Visible = WHITE, false
	stroke(b)
	floating(b)
	b.Activated:Connect(function() if not b:GetAttribute("moved") then fn() end end)
	UIS.InputBegan:Connect(function(i, typing)
		if not typing and b.Visible and i.KeyCode == key then fn() end
	end)
	return b
end

-- ДВИЖЕНИЕ
module("Движение", "Банихоп")
local jumps = 0
module("Движение", "Двойной прыжок")
UIS.JumpRequest:Connect(function()
	local h = hum()
	if not (h and enabled["Двойной прыжок"]) then return end
	if h.FloorMaterial == Enum.Material.Air and jumps < cfg.jumps and root().AssemblyLinearVelocity.Y < 20 then
		jumps += 1
		h:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end)
local dashAt = 0
local dashBtn = actionButton("DASH", -200, Enum.KeyCode.Q, function()
	local r = root()
	if r and os.clock() - dashAt > 1 then
		dashAt = os.clock()
		r.AssemblyLinearVelocity = r.CFrame.LookVector * cfg.dash + Vector3.new(0, 12, 0)
	end
end)
module("Движение", "Рывок (Q)", function() dashBtn.Visible = true end, function() dashBtn.Visible = false end)

-- НОЖ (косметика): модель из Toolbox с именем Knife в ReplicatedStorage
local knife, grip, spinAt = nil, nil, -10
local arm, glove
local vm, ringPos, equipAt, swingAt = nil, Vector3.zero, 0, -10
local function removeKnife()
	if knife then knife:Destroy() knife = nil end
	if vm then vm:Destroy() vm = nil end
	if arm then arm:Destroy() arm = nil end
	if glove then glove:Destroy() glove = nil end
	grip = nil
end
local function giveKnife()
	removeKnife()
	local char = lp.Character
	local hand = char and (char:FindFirstChild("RightHand") or char:FindFirstChild("Right Arm"))
	if not hand then return end
	knife = new("Model", {Name = "Knife"}, nil)
	local src = game:GetService("ReplicatedStorage"):FindFirstChild("Knife")
	if src then
		src:Clone().Parent = knife
	else
		new("Part", {Name = "Handle", Size = Vector3.one * 0.05, Transparency = 1}, knife)
		local function wedge(cf, size, color, mat)
			new("WedgePart", {Anchored = true, CFrame = cf, Size = size, Color = color, Material = mat, Reflectance = 0.1}, knife)
		end
		local function tri(a, b, c, th, color, mat)
			local ab, ac, bc = b - a, c - a, c - b
			local x, y, z = ab:Dot(ab), ac:Dot(ac), bc:Dot(bc)
			if x > y and x > z then c, a = a, c elseif y > z and y > x then a, b = b, a end
			ab, ac, bc = b - a, c - a, c - b
			local right = ac:Cross(ab).Unit
			local up, back = bc:Cross(right).Unit, bc.Unit
			local hgt = math.abs(ab:Dot(up))
			wedge(CFrame.fromMatrix((a + b) / 2, right, up, back), Vector3.new(th, hgt, math.abs(ab:Dot(back))), color, mat)
			wedge(CFrame.fromMatrix((a + c) / 2, -right, up, -back), Vector3.new(th, hgt, math.abs(ac:Dot(back))), color, mat)
		end
		local function v(p) return Vector3.new(0, p[2], p[1]) end
		local function strip(top, bot, th, color, mat)
			for i = 1, #top - 1 do
				tri(v(top[i]), v(bot[i]), v(top[i + 1]), th, color, mat)
				tri(v(bot[i]), v(bot[i + 1]), v(top[i + 1]), th, color, mat)
			end
		end
		local top, bot = {}, {}
		for i = 0, 10 do
			local t = i / 10
			local a = math.rad(t * 105)
			local inner = 0.74 + 0.275 * t ^ 1.6
			top[i + 1] = {-0.45 - 1.02 * math.sin(a), -0.85 + 1.02 * math.cos(a)}
			bot[i + 1] = {-0.45 - inner * math.sin(a), -0.85 + inner * math.cos(a)}
		end
		local mid = {}
		for i = 1, #top do mid[i] = {(top[i][1] + bot[i][1]) / 2, (top[i][2] + bot[i][2]) / 2} end
		strip(top, mid, 0.09, Color3.fromRGB(95, 100, 112), Enum.Material.Metal)
		strip(mid, bot, 0.05, Color3.fromRGB(215, 225, 240), Enum.Material.Metal)
		strip({{-0.45, 0.19}, {-0.1, 0.21}, {0.25, 0.2}, {0.55, 0.13}}, {{-0.45, -0.19}, {-0.1, -0.1}, {0.25, -0.12}, {0.52, -0.17}},
			0.17, Color3.fromRGB(25, 25, 30), Enum.Material.SmoothPlastic)
		local out, inn = {}, {}
		for i = 0, 16 do
			local an = i / 16 * math.pi * 2
			out[i + 1] = {0.73 + math.cos(an) * 0.23, -0.03 + math.sin(an) * 0.23}
			inn[i + 1] = {0.73 + math.cos(an) * 0.13, -0.03 + math.sin(an) * 0.13}
		end
		strip(out, inn, 0.14, Color3.fromRGB(150, 155, 170), Enum.Material.Metal)
		local edge = {}
		for i, q in ipairs(bot) do edge[i] = {q[1] + 0.012, q[2] + 0.035} end
		strip(edge, bot, 0.065, Color3.fromRGB(230, 235, 245), Enum.Material.Metal)
		for i = 0, 2 do -- насечки на обухе
			local z = -0.55 - i * 0.13
			tri(v({z, 0.19}), v({z - 0.09, 0.2}), v({z - 0.02, 0.27}), 0.08, Color3.fromRGB(60, 64, 74), Enum.Material.Metal)
		end
		strip({{-0.5, 0.25}, {-0.4, 0.23}}, {{-0.5, -0.25}, {-0.4, -0.23}}, 0.22, Color3.fromRGB(190, 160, 90), Enum.Material.Metal)
		for i, z in ipairs({-0.22, 0.12, 0.42}) do
			wedge(CFrame.new(0, 0.04, z), Vector3.new(0.19, 0.03, 0.2), Color3.fromRGB(95, 100, 112), Enum.Material.Neon)
			local screw = new("Part", {Shape = Enum.PartType.Cylinder, Anchored = true, Size = Vector3.new(0.21, 0.09, 0.09),
				CFrame = CFrame.new(0, 0.11, z), Color = Color3.fromRGB(215, 185, 110), Material = Enum.Material.Metal}, knife)
		end
	end
	local ext = knife:GetExtentsSize()
	knife:ScaleTo((cfg.ksize or 22) / 10 / math.max(ext.X, ext.Y, ext.Z))
	local main = knife:FindFirstChild("Handle", true) or knife:FindFirstChildWhichIsA("BasePart", true)
	if not main then return end
	for _, d in ipairs(knife:GetDescendants()) do
		if d:IsA("LuaSourceContainer") or d:IsA("JointInstance") or d:IsA("WeldConstraint") then
			d:Destroy()
		elseif d:IsA("BasePart") then
			d.Anchored, d.CanCollide, d.CanTouch, d.Massless = false, false, false, true
			if d ~= main then new("Weld", {Part0 = main, Part1 = d, C0 = main.CFrame:ToObjectSpace(d.CFrame)}, main) end
		end
	end
	knife.PrimaryPart = main
	ringPos = main.CFrame:PointToObjectSpace(main.Position + Vector3.new(0, -0.03, 0.73) * knife:GetScale())
	vm = knife:Clone()
	for _, d in ipairs(vm:GetDescendants()) do
		if d:IsA("Weld") then d:Destroy() elseif d:IsA("BasePart") then d.Anchored, d.CastShadow = true, false end
	end
	arm, glove = new("Model", {}, nil), new("Model", {}, nil)
	local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
	local dark = Color3.fromRGB(32, 33, 38)
	local function piece(model, shape, size, cf, color)
		return new("Part", {Shape = shape, Anchored = true, CanCollide = false, CanQuery = false, CastShadow = false,
			Size = size, CFrame = cf, Color = color, Material = Enum.Material.SmoothPlastic}, model)
	end
	for _, model in ipairs({arm, glove}) do
		local anchor = piece(model, Enum.PartType.Block, Vector3.one * 0.05, CFrame.new(), dark)
		anchor.Transparency, model.PrimaryPart = 1, anchor
	end
	local ball, rod = Enum.PartType.Ball, Enum.PartType.Cylinder
	local block = Enum.PartType.Block
	piece(arm, block, Vector3.new(0.38, 0.38, 0.85), CFrame.new(0, 0, 0.25), hand.Color)
	piece(arm, block, Vector3.new(0.4, 0.4, 2), CFrame.new(0, 0, 1.67), torso and torso.Color or CARD)
	equipAt = os.clock()
	grip = new("Weld", {Part0 = hand, Part1 = main}, main)
	knife.Parent = char
end
local look = actionButton("ОСМОТР", -250, Enum.KeyCode.F, function() spinAt = os.clock() end)
module("Косметика", "Нож", function() giveKnife() look.Visible = true end, function() removeKnife() look.Visible = false end)
lp.CharacterAdded:Connect(function(c)
	c:WaitForChild("Humanoid")
	task.wait(0.5)
	if enabled["Нож"] then giveKnife() end
end)

slider("Нож", "kx", "Поворот по X", -180, 180, 0)
slider("Нож", "ky", "Поворот по Y", -180, 180, 0)
slider("Авто спринт", "speed", "Скорость", 16, 40, 26)
slider("Рывок (Q)", "dash", "Сила рывка", 30, 120, 70)
slider("Широкий FOV", "fov", "Угол обзора", 70, 120, 95)
slider("ESP подсветка", "hue", "Цвет (0 = белый)", 0, 360, 0)
slider("ESP подсветка", "fill", "Прозрачность %", 0, 100, 80)
slider("ESP рамка", "thick", "Толщина", 1, 5, 2)

RS.RenderStepped:Connect(function()
	local h = hum()
	if h then
		if h.FloorMaterial ~= Enum.Material.Air then
			jumps = 0
			if enabled["Банихоп"] and h.MoveDirection.Magnitude > 0 then h.Jump = true end
		end
		if enabled["Авто спринт"] then h.WalkSpeed = cfg.speed end
	end
	if enabled["Широкий FOV"] and not cam:GetAttribute("Zoom") then cam.FieldOfView = cfg.fov end
	local color = cfg.hue == 0 and WHITE or Color3.fromHSV(cfg.hue / 360, 0.7, 1)
	for _, e in pairs(espObjects) do
		e.FillColor, e.OutlineColor, e.FillTransparency = color, color, cfg.fill / 100
	end
	local boxes = {menu}
	for _, o in pairs(overlays) do table.insert(boxes, o.bb) end
	for _, holder in ipairs(os.clock() % 0.25 < 0.02 and boxes or {}) do
		for _, d in ipairs(holder:GetDescendants()) do
			if d.Name == "Corner" then
				d.BackgroundColor3 = color
				d.Size = d:GetAttribute("flat") and UDim2.new(0.25, 0, 0, cfg.thick) or UDim2.new(0, cfg.thick, 0.18, 0)
			end
		end
	end
end)

slider("Нож", "ksize", "Размер", 10, 40, 22)

-- CHINA HAT (гладкий конус с ободком)
local cone = new("ConeHandleAdornment", {Height = 0.8, Color3 = WHITE, Transparency = 0.4, Visible = false}, gui)
local rim = new("CylinderHandleAdornment", {Height = 0.04, Color3 = WHITE, Visible = false}, gui)
module("Визуалы", "China Hat")
slider("China Hat", "hat", "Радиус x10", 10, 30, 17)

local backdrop = new("BlurEffect", {Size = 0}, Lighting)

RS.RenderStepped:Connect(function(dt)
	backdrop.Size += ((menu.Visible and 14 or 0) - backdrop.Size) * math.min(dt * 8, 1)
	local head = lp.Character and lp.Character:FindFirstChild("Head")
	local on = enabled["China Hat"] == true and head ~= nil
	cone.Visible, rim.Visible, cone.Adornee, rim.Adornee = on, on, head, head
	if on then
		local color = enabled["Радужный режим"] and Color3.fromHSV(os.clock() * 0.15 % 1, 0.6, 1) or WHITE
		local up = head.Size.Y / 2 + 0.15
		cone.Radius, rim.Radius, rim.InnerRadius = cfg.hat / 10, cfg.hat / 10, cfg.hat / 10 - 0.08
		cone.Color3, rim.Color3 = color, WHITE
		cone.CFrame = CFrame.new(0, up, 0) * CFrame.Angles(math.rad(90), 0, 0)
		rim.CFrame = cone.CFrame
	end
end)

-- плавное нажатие на все кнопки меню
for _, b in ipairs(menu:GetDescendants()) do
	if b:IsA("TextButton") then
		local sc = new("UIScale", {}, b)
		b.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then tween(sc, 0.15, {Scale = 0.95}) end
		end)
		b.InputEnded:Connect(function() tween(sc, 0.35, {Scale = 1}) end)
	end
end

-- ПОГОДА
local cloud = new("Part", {Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false, Transparency = 1,
	Size = Vector3.new(120, 1, 120)}, cam)
local function emitter(props)
	props.Enabled, props.EmissionDirection, props.LightInfluence = false, Enum.NormalId.Bottom, 0.3
	return new("ParticleEmitter", props, cloud)
end
local snow = emitter({Rate = 450, Lifetime = NumberRange.new(6, 8), Speed = NumberRange.new(6, 10), SpreadAngle = Vector2.new(15, 15),
	Size = NumberSequence.new(0.22), Texture = "rbxasset://textures/particles/sparkles_main.dds"})
local rain = emitter({Rate = 600, Lifetime = NumberRange.new(1.2), Speed = NumberRange.new(60, 70),
	Size = NumberSequence.new(0.25), Squash = NumberSequence.new(2.5), Color = ColorSequence.new(Color3.fromRGB(150, 180, 230)),
	Transparency = NumberSequence.new(0.3), Orientation = Enum.ParticleOrientation.FacingCameraWorldUp})
module("Погода", "Снегопад", function() snow.Enabled = true end, function() snow.Enabled = false snow:Clear() end)
module("Погода", "Дождь", function() rain.Enabled = true end, function() rain.Enabled = false rain:Clear() end)

local layer, snowStart, lastScan = {}, 0, 0
local layerFolder = new("Folder", {Name = "SnowLayer"}, cam)
module("Погода", "Сугробы", function() snowStart, lastScan = os.clock(), 0 end, function()
	layerFolder:ClearAllChildren()
	table.clear(layer)
end)
slider("Сугробы", "delay", "Начнут через, сек", 0, 30, 5)

local function scan()
	local r = root()
	if not r then return end
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = {lp.Character, layerFolder, cloud}
	local list = workspace:GetPartBoundsInRadius(r.Position, 180)
	for _, part in ipairs(list) do
		if #layerFolder:GetChildren() >= 700 then break end
		if not layer[part] and part:IsA("Part") and part.Shape == Enum.PartType.Block and part.Anchored
			and part.Transparency < 0.5 and part.CFrame.UpVector.Y > 0.98 then
			local top = part.CFrame * CFrame.new(0, part.Size.Y / 2, 0)
			if not workspace:Raycast(top.Position + Vector3.new(0, 0.1, 0), Vector3.new(0, 60, 0), params) then
				layer[part] = new("Part", {Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false,
					Material = Enum.Material.Snow, Color = Color3.fromRGB(240, 245, 255), Transparency = 1,
					Size = Vector3.new(part.Size.X, 0.05, part.Size.Z), CFrame = top}, layerFolder)
			end
		end
	end
end

local winterFx = {}
module("Погода", "Зимняя атмосфера", function()
	winterFx = {
		new("Atmosphere", {Density = 0.35, Haze = 2, Color = Color3.fromRGB(200, 215, 240), Decay = Color3.fromRGB(120, 140, 190)}, Lighting),
		new("ColorCorrectionEffect", {TintColor = Color3.fromRGB(215, 230, 255), Saturation = -0.15, Brightness = 0.02}, Lighting),
	}
end, function() for _, o in ipairs(winterFx) do o:Destroy() end end)


RS.RenderStepped:Connect(function()
	cloud.CFrame = CFrame.new(cam.CFrame.Position + Vector3.new(0, 35, 0))
	local head = lp.Character and lp.Character:FindFirstChild("Head")
	if not enabled["Сугробы"] then return end
	local age = os.clock() - snowStart - cfg.delay
	if age < 0 then return end
	if os.clock() - lastScan > 2 then lastScan = os.clock() scan() end
	local depth = math.clamp(age / 25, 0.02, 1) * (cfg.depth or 45) / 100
	for part, cover in pairs(layer) do
		cover.Transparency = math.max(0, 1 - age / 4)
		cover.Size = Vector3.new(part.Size.X, depth, part.Size.Z)
		cover.CFrame = part.CFrame * CFrame.new(0, part.Size.Y / 2 + depth / 2, 0)
	end
end)

floating(open)
-- прицел строго по центру экрана (без отступа верхней панели)
local center = new("ScreenGui", {Name = "Center", ResetOnSpawn = false, ScreenInsets = Enum.ScreenInsets.None}, gui.Parent)
cross.Parent, spin.Parent = center, center

-- НОЖ: первое лицо и анимации
local function ang(x, y, z) return CFrame.Angles(math.rad(x), math.rad(y), math.rad(z)) end
local reverse = ang(-90, 0, 0)
local FIST = CFrame.fromMatrix(Vector3.zero, Vector3.new(0, 0, -1), Vector3.new(0, -1, 0), Vector3.new(-1, 0, 0))
slider("Нож", "vx", "1-е лицо: вправо x10", -15, 25, 4)
slider("Нож", "vy", "1-е лицо: вниз x10", 0, 15, 6)
slider("Нож", "vyaw", "1-е лицо: поворот", -90, 90, 20)
slider("Нож", "vroll", "1-е лицо: наклон", -90, 90, 15)
-- время, x, y, z, тангаж, поворот, наклон (смещения от стойки)
local K = {
	{0, 0, 0, 0, 0, 0, 0},
	{0.45, -0.45, 0.3, 0.15, 10, -12, 28},
	{1.2, -0.5, 0.33, 0.18, 16, -20, 36},
	{1.7, -0.3, 0.2, 0.1, 0, 0, 5},
	{2.7, -0.3, 0.22, 0.1, 0, 5, 0},
	{3.25, -0.5, 0.35, 0.15, -55, 25, -25},
	{4.1, -0.45, 0.33, 0.15, -70, 32, -32},
	{4.8, 0, 0, 0, 0, 0, 0},
}
local function sample(t)
	local out = {0, 0, 0, 0, 0, 0}
	for i = 1, #K - 1 do
		local a, b = K[i], K[i + 1]
		if t >= a[1] and t < b[1] then
			local p0, p3 = K[math.max(i - 1, 1)], K[math.min(i + 2, #K)]
			local u = (t - a[1]) / (b[1] - a[1])
			for j = 2, 7 do -- Catmull-Rom: движение без остановок на кадрах
				out[j - 1] = 0.5 * (2 * a[j] + (b[j] - p0[j]) * u + (2 * p0[j] - 5 * a[j] + 4 * b[j] - p3[j]) * u * u
					+ (3 * a[j] - p0[j] - 3 * b[j] + p3[j]) * u * u * u)
			end
		end
	end
	return out
end
local function ease(x) return x * x * x * (x * (x * 6 - 15) + 10) end
UIS.InputBegan:Connect(function(i, typing)
	if not typing and i.UserInputType == Enum.UserInputType.MouseButton1 then swingAt = os.clock() end
end)
local tilt = 0
RS:BindToRenderStep("LunaView", Enum.RenderPriority.Camera.Value + 1, function(dt)
	local now, h, r = os.clock(), hum(), root()
	if enabled["Наклон камеры"] and h then
		local side = cam.CFrame:VectorToObjectSpace(h.MoveDirection).X
		tilt += (-side * 2.5 - tilt) * math.min(dt * 8, 1)
		cam.CFrame *= CFrame.Angles(0, 0, math.rad(tilt))
	end
	if not (grip and vm) then return end
	local t = now - spinAt
	local k = sample(t)
	local spinning = math.clamp((t - 1.7) / 1.1, 0, 1)
	local turns = ease(spinning) * 2
	local grabbed = math.sin(spinning * math.pi)
	local pose = CFrame.new(cfg.vx / 10 + k[1], -cfg.vy / 10 + k[2], -1.9 + k[3])
		* ang(k[4], cfg.vyaw + k[5], cfg.vroll + k[6]) * FIST
	local drawn = math.clamp((now - equipAt) / 0.7, 0, 1)
	local turn = (turns + (1 - ease(drawn)) * 2) * math.pi * 2
	local pivot = CFrame.new(ringPos)
	local spun = pivot * CFrame.Angles(turn, 0, 0) * pivot:Inverse()
	grip.C0 = CFrame.new(0, grip.Part0.Name == "Right Arm" and -1 or -0.15, -0.2)
		* CFrame.Angles(math.rad(cfg.kx), math.rad(cfg.ky), 0) * ang(0, 180, 0) * reverse * spun
	local head = lp.Character and lp.Character:FindFirstChild("Head")
	local first = head and (cam.CFrame.Position - head.Position).Magnitude < 1.5
	vm.Parent = first and cam or nil
	arm.Parent, glove.Parent = vm.Parent, vm.Parent
	if not first then return end
	local speed = r and math.min(r.AssemblyLinearVelocity.Magnitude / 16, 1.5) or 0
	local bob = CFrame.new(math.cos(now * 6) * 0.03 * speed, math.abs(math.sin(now * 6)) * 0.05 * speed + math.sin(now * 1.8) * 0.015, 0)
	local draw = 1 - math.clamp((now - equipAt) / 0.6, 0, 1)
	local hit = math.clamp((now - swingAt) / 0.35, 0, 1)
	local arc = math.sin(hit * math.pi)
	local base = cam.CFrame * bob * CFrame.new(-arc * 1.1, -draw * draw * 1.6 + arc * 0.3, -arc * 0.5)
		* pose * ang(-arc * 25, arc * 30, arc * 55)
	vm:PivotTo(base * spun)
	local slide = Vector3.zero:Lerp(ringPos, grabbed * 0.8)
	glove:PivotTo(base * CFrame.new(slide))
	local palm = base * (slide + Vector3.new(0, 0.02, 0.03))
	local shoulder = cam.CFrame * Vector3.new(1.25, -2.4 - draw, -1.1)
	arm:PivotTo(CFrame.lookAt(palm, shoulder, cam.CFrame.UpVector) * CFrame.Angles(0, math.pi, 0))
end)

-- ЕЩЁ ФУНКЦИИ
local old = {}
module("Визуалы", "Яркость", function()
	old.b, old.a = Lighting.Brightness, Lighting.Ambient
	Lighting.Brightness, Lighting.Ambient = 3, Color3.fromRGB(170, 170, 170)
end, function() Lighting.Brightness, Lighting.Ambient = old.b, old.a end)
module("Визуалы", "Без теней (FPS)", function() Lighting.GlobalShadows = false end, function() Lighting.GlobalShadows = true end)
module("Визуалы", "Наклон камеры")
module("Движение", "Первое лицо", function() lp.CameraMode = Enum.CameraMode.LockFirstPerson end,
	function() lp.CameraMode = Enum.CameraMode.Classic end)
local zoomed = false
local zoomBtn = actionButton("ZOOM", -310, Enum.KeyCode.C, function()
	zoomed = not zoomed
	cam:SetAttribute("Zoom", zoomed)
	tween(cam, 0.35, {FieldOfView = zoomed and 30 or 70})
end)
module("Движение", "Зум (C)", function() zoomBtn.Visible = true end, function()
	zoomBtn.Visible, zoomed = false, false
	cam:SetAttribute("Zoom", false)
	tween(cam, 0.35, {FieldOfView = 70})
end)
-- всплытие таргет HUD
thud:GetPropertyChangedSignal("Visible"):Connect(function()
	if thud.Visible then
		local sc = thud:FindFirstChildOfClass("UIScale")
		local full = sc.Scale > 0.5 and fit() or 1
		sc.Scale = full * 0.7
		TS:Create(sc, TweenInfo.new(0.35, Enum.EasingStyle.Back), {Scale = full}):Play()
	end
end)

-- СКАЙБОКСЫ
local weather = {}
local function setSky(look)
	if not weather.saved then
		weather.saved, weather.time, weather.fx = {}, Lighting.ClockTime, {}
		for _, o in ipairs(Lighting:GetChildren()) do
			if o:IsA("Sky") or o:IsA("Atmosphere") then table.insert(weather.saved, o) o.Parent = nil end
		end
	end
	for _, o in ipairs(weather.fx) do o:Destroy() end
	table.clear(weather.fx)
	if not look then
		for _, o in ipairs(weather.saved) do pcall(function() o.Parent = Lighting end) end
		Lighting.ClockTime = weather.time
		weather.saved = nil
		return
	end
	Lighting.ClockTime = look.time
	if look.sky then table.insert(weather.fx, look.sky()) end
	if look.air then
		table.insert(weather.fx, new("Atmosphere", {Density = look.density, Haze = 2, Color = look.air, Decay = look.air}, Lighting))
	end
	if look.cover and workspace:FindFirstChildOfClass("Terrain") then
		table.insert(weather.fx, new("Clouds", {Cover = look.cover, Density = 0.7, Color = look.cloud}, workspace.Terrain))
	end
end
local function stars() return new("Sky", {StarCount = 5000, SkyboxBk = "", SkyboxDn = "", SkyboxFt = "",
	SkyboxLf = "", SkyboxRt = "", SkyboxUp = ""}, Lighting) end
local skies = {
	["Небо: облака"] = {time = 13, cover = 0.85, cloud = Color3.fromRGB(205, 210, 220), air = Color3.fromRGB(185, 195, 210), density = 0.3},
	["Небо: закат"] = {time = 17.7, cover = 0.55, cloud = Color3.fromRGB(255, 190, 150), air = Color3.fromRGB(255, 170, 120), density = 0.3},
	["Небо: звёзды"] = {time = 0, sky = stars},
}
local custom = game:GetService("ReplicatedStorage"):FindFirstChild("Skyboxes")
for _, o in ipairs(custom and custom:GetChildren() or {}) do
	if o:IsA("Sky") then
		skies[o.Name] = {time = 14, sky = function() local c = o:Clone() c.Parent = Lighting return c end}
	end
end
local chosen
local function refreshSky()
	local look = chosen and skies[chosen] or (enabled["Снегопад"] and skies["Небо: облака"])
	if look or weather.saved then setSky(look) end
end
for name in pairs(skies) do
	module("Погода", name, function()
		if chosen and chosen ~= name then modules[chosen].flip() end
		chosen = name
		refreshSky()
	end, function()
		if chosen == name then chosen = nil end
		refreshSky()
	end)
end
local snowOn, snowOff = modules["Снегопад"].on, modules["Снегопад"].off
modules["Снегопад"].on = function() snowOn() refreshSky() end
modules["Снегопад"].off = function() snowOff() refreshSky() end

-- БАНИХОП как в КС: стрейфы, сохранение инерции, отскок от стен
slider("Банихоп", "bmax", "Макс. скорость", 20, 200, 100)
slider("Банихоп", "bgain", "Разгон", 1, 10, 4)
slider("Банихоп", "bwall", "Сила отскока", 0, 100, 50)
local vel, lastYaw, ground, bounceAt = Vector3.zero, 0, 0, 0
RS.Heartbeat:Connect(function(dt)
	local h, r = hum(), root()
	local look = cam.CFrame.LookVector
	local yaw = math.atan2(look.X, look.Z)
	local turn = math.abs((yaw - lastYaw + math.pi) % (math.pi * 2) - math.pi)
	lastYaw = yaw
	if not (h and r and enabled["Банихоп"]) or enabled["Полёт"] then vel = Vector3.zero return end
	local move, v = h.MoveDirection, r.AssemblyLinearVelocity
	local air = h.FloorMaterial == Enum.Material.Air
	ground = air and 0 or ground + dt
	if ground > 0.18 or (move.Magnitude < 0.1 and not air) then
		vel = move * h.WalkSpeed
		return
	end
	h.Jump = true
	if vel.Magnitude < 1 then vel = Vector3.new(v.X, 0, v.Z) end
	if move.Magnitude > 0.1 then
		local wish = move.Unit
		local add = math.clamp(4 - vel:Dot(wish), 0, 60 * dt * cfg.bgain) -- air accelerate
		vel += wish * add
		if air then
			local speed = math.min(vel.Magnitude + math.min(turn, 0.15) * cfg.bgain * 4, cfg.bmax)
			local dir = vel.Magnitude > 0 and vel.Unit:Lerp(wish, math.min(dt * 5, 1)) or wish
			vel = dir.Magnitude > 0.1 and dir.Unit * speed or wish * speed
		end
	end
	if vel.Magnitude > cfg.bmax then vel = vel.Unit * cfg.bmax end
	local up = v.Y
	local params = RaycastParams.new()
	params.FilterDescendantsInstances = {lp.Character}
	params.RespectCanCollide = true
	if vel.Magnitude > 1 then
		local hit = workspace:Raycast(r.Position, vel.Unit * (vel.Magnitude * dt + 2.2), params)
		if hit and math.abs(hit.Normal.Y) < 0.6 then
			local n = Vector3.new(hit.Normal.X, 0, hit.Normal.Z).Unit
			local speed = vel.Magnitude
			vel -= n * (2 * vel:Dot(n)) -- отражаем от стены
			if speed > h.WalkSpeed * 1.6 and os.clock() - bounceAt > 0.2 then
				bounceAt = os.clock()
				up = cfg.bwall * math.min(speed / 60, 1.5)
				h:ChangeState(Enum.HumanoidStateType.Freefall)
			end
		end
	end
	r.AssemblyLinearVelocity = Vector3.new(vel.X, up, vel.Z)
end)

-- НОВАЯ ВАТЕРМАРКА: отдельные плашки
mark.BackgroundTransparency, logo.Visible, markText.Visible = 1, false, false
mark:FindFirstChildOfClass("UIStroke").Enabled = false
mark.Size = UDim2.fromOffset(420, 28)
new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, mark)
local function chip(order, parent)
	local c = new("TextLabel", {LayoutOrder = order, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 28),
		BackgroundColor3 = BG, BackgroundTransparency = 0.15, TextColor3 = WHITE, Font = Enum.Font.MontserratMedium,
		TextSize = 12, RichText = true, BorderSizePixel = 0, Text = ""}, parent or mark)
	new("UIPadding", {PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9)}, c)
	round(c, 6)
	return c
end
local moon = new("Frame", {Size = UDim2.fromOffset(28, 28), BackgroundColor3 = BG, BorderSizePixel = 0, LayoutOrder = 1}, mark)
round(moon, 6)
round(new("Frame", {Position = UDim2.fromOffset(6, 6), Size = UDim2.fromOffset(16, 16), BackgroundColor3 = WHITE}, moon), 8)
round(new("Frame", {Position = UDim2.fromOffset(11, 3), Size = UDim2.fromOffset(15, 15), BackgroundColor3 = BG, BorderSizePixel = 0}, moon), 8)
local c1, c2, c3 = chip(2), chip(3), chip(4)
c1.Text = "<b>LUNA</b>  <font color='#82828a'>" .. lp.Name .. "</font>"

-- таргет HUD: компактная карточка
thud.Size = UDim2.fromOffset(220, 58)
face.Position, face.Size = UDim2.fromOffset(6, 6), UDim2.fromOffset(46, 46)
tName.Position, tName.TextSize = UDim2.fromOffset(60, 7), 14
tHp.Position = UDim2.fromOffset(60, 25)
barBg.Position, barBg.Size = UDim2.fromOffset(60, 45), UDim2.fromOffset(152, 5)

-- КОМПАС и КУЛДАУН
local compass = chip(0, gui)
compass.AnchorPoint, compass.Position, compass.Visible = Vector2.new(0.5, 0), UDim2.new(0.5, 0, 0, 6), false
module("HUD", "Компас", function() compass.Visible = true end, function() compass.Visible = false end)
local cool = new("Frame", {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.5, 22), BackgroundColor3 = WHITE,
	BorderSizePixel = 0, Size = UDim2.fromOffset(0, 3)}, gui)

local slow = 0
RS.RenderStepped:Connect(function(dt)
	local left = enabled["Рывок (Q)"] and math.max(0, 1 - (os.clock() - dashAt)) or 0
	cool.Size = UDim2.fromOffset(50 * left, 3)
	local lv = cam.CFrame.LookVector
	local deg = math.floor(math.deg(math.atan2(lv.X, -lv.Z))) % 360
	compass.Text = ({"С", "СВ", "В", "ЮВ", "Ю", "ЮЗ", "З", "СЗ"})[math.floor((deg + 22.5) / 45) % 8 + 1] .. "  " .. deg .. "°"
	slow += dt
	if slow < 0.25 then return end
	local r = root()
	local v = r and r.AssemblyLinearVelocity or Vector3.zero
	c2.Text = string.format("%d fps  %d ms", math.floor(1 / dt), lp:GetNetworkPing() * 1000)
	c3.Text = string.format("%.0f st/s  %s", Vector3.new(v.X, 0, v.Z).Magnitude, os.date("%H:%M"))
	slow = 0
end)

-- МУЗЫКА И СЛОВА: папка ReplicatedStorage > Music, внутри Sound;
-- в Sound лежит StringValue "Lyrics" со строками вида [00:12] текст
local musicFolder = game:GetService("ReplicatedStorage"):FindFirstChild("Music")
local player = panel({Position = UDim2.new(0, 12, 0, 46), Size = UDim2.fromOffset(200, 122), Visible = false})
draggable(player, player)
local title = label(player, "Нет треков", UDim2.fromOffset(10, 4), UDim2.new(1, -20, 0, 18), WHITE, 12)
title.TextTruncate = Enum.TextTruncate.AtEnd
local progress = new("Frame", {Position = UDim2.fromOffset(10, 26), Size = UDim2.fromOffset(0, 3), BackgroundColor3 = WHITE, BorderSizePixel = 0}, player)
local words = new("BillboardGui", {Size = UDim2.fromOffset(200, 60), StudsOffset = Vector3.new(3.5, 1, 0), Enabled = false,
	ResetOnSpawn = false}, gui.Parent)
local line = new("TextLabel", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, TextColor3 = WHITE, TextWrapped = true,
	Font = Enum.Font.MontserratBold, TextSize = 18, TextStrokeTransparency = 0.4, Text = ""}, words)
local tracks, index, sound, lyrics, current = {}, 1, nil, {}, nil
for _, o in ipairs(musicFolder and musicFolder:GetChildren() or {}) do
	if o:IsA("Sound") then table.insert(tracks, o) end
end
local function play(i)
	if #tracks == 0 then return end
	index = (i - 1) % #tracks + 1
	if sound then sound:Destroy() end
	sound = tracks[index]:Clone()
	sound.Parent = gui
	sound:Play()
	local this = sound
	task.delay(6, function()
		if sound == this and this.TimeLength == 0 then title.Text = "Не загрузился: нет доступа к этому ID" end
	end)
	title.Text, lyrics, current = sound.Name, {}, nil
	local text = sound:FindFirstChild("Lyrics")
	for m, sec, words_ in string.gmatch(text and text.Value or "", "%[(%d+):([%d%.]+)%]([^\n%[]*)") do
		table.insert(lyrics, {tonumber(m) * 60 + tonumber(sec), words_})
	end
	sound.Ended:Connect(function() play(index + 1) end)
end
for i, b in ipairs({{"<<", function() play(index - 1) end}, {"II", function()
	if sound then if sound.IsPlaying then sound:Pause() else sound:Resume() end end
end}, {">>", function() play(index + 1) end}}) do
	button(player, b[1], UDim2.fromOffset(56, 22), UDim2.fromOffset(10 + (i - 1) * 62, 35)).Activated:Connect(b[2])
end
local function field(y, hint)
	local b = new("TextBox", {Position = UDim2.fromOffset(10, y), Size = UDim2.fromOffset(180, 24), BackgroundColor3 = CARD,
		BorderSizePixel = 0, TextColor3 = WHITE, PlaceholderText = hint, PlaceholderColor3 = GRAY, Text = "",
		ClearTextOnFocus = false, TextSize = 11, Font = Enum.Font.Montserrat, ClipsDescendants = true}, player)
	round(b, 6)
	return b
end
local textBox = field(62, "вставь: [00:05] слова [00:09] ещё")
local syncAt
local sync = button(player, "СТАРТ СЛОВ (вместе с песней)", UDim2.fromOffset(180, 24), UDim2.fromOffset(10, 90))
sync.TextSize = 11
sync.Activated:Connect(function()
	if sound then sound:Destroy() sound = nil end
	syncAt, current = os.clock(), nil
	title.Text = "Слова идут по таймеру"
end)
textBox.FocusLost:Connect(function()
	lyrics, current = {}, nil
	for m, sec, w in string.gmatch(textBox.Text, "%[(%d+):([%d%.]+)%]([^\n%[]*)") do
		table.insert(lyrics, {tonumber(m) * 60 + tonumber(sec), w})
	end
end)
module("HUD", "Плеер и слова", function() player.Visible, words.Enabled = true, true play(index) end, function()
	player.Visible, words.Enabled = false, false
	if sound then sound:Destroy() sound = nil end
end)
RS.RenderStepped:Connect(function()
	if not (sound or (syncAt and words.Enabled)) then return end
	local at = sound and sound.TimePosition or os.clock() - syncAt
	words.Adornee = root()
	local length = sound and sound.TimeLength or (lyrics[#lyrics] and lyrics[#lyrics][1] or 1)
	progress.Size = UDim2.fromOffset(180 * math.clamp(at / math.max(length, 1), 0, 1), 3)
	local now
	for _, l in ipairs(lyrics) do
		if at >= l[1] then now = l[2] end
	end
	if #lyrics == 0 then line.Text, line.MaxVisibleGraphemes, current = "добавь текст в плеере", -1, nil return end
	if now ~= current then
		current, line.Text = now, now or ""
		line.MaxVisibleGraphemes, line.TextTransparency = 0, 0.6
		TS:Create(line, TweenInfo.new(0.7), {MaxVisibleGraphemes = utf8.len(line.Text), TextTransparency = 0}):Play()
	end
end)

-- МЕНЮ: профиль и бегунок вкладок
local me = chip(1, menu)
me.Position, me.Size = UDim2.fromOffset(10, 258), UDim2.fromOffset(0, 32)
me.Text, me.TextTruncate = lp.DisplayName, Enum.TextTruncate.AtEnd
me.AutomaticSize, me.Size = Enum.AutomaticSize.None, UDim2.fromOffset(110, 32)
local marker = new("Frame", {Position = UDim2.fromOffset(2, 54), Size = UDim2.fromOffset(3, 20), BackgroundColor3 = WHITE, BorderSizePixel = 0}, menu)
round(marker, 2)
for _, tab in pairs(tabs) do
	tab.Activated:Connect(function() tween(marker, 0.35, {Position = UDim2.fromOffset(2, tab.Position.Y.Offset + 8)}) end)
end

-- ЕЩЁ ЭФФЕКТЫ
-- ЭФФЕКТЫ ИЗ TOOLBOX: ReplicatedStorage > Effects (ауры, светлячки, трейлы)
do
	local source = game:GetService("ReplicatedStorage"):FindFirstChild("Effects")
	local function kind(o)
		return o:IsA("ParticleEmitter") or o:IsA("Attachment") or o:IsA("Trail") or o:IsA("Beam") or o:IsA("Light")
	end
	for _, item in ipairs(source and source:GetChildren() or {}) do
		local worn = {}
		local function takeOff()
			for _, o in ipairs(worn) do o:Destroy() end
			table.clear(worn)
		end
		local function wear()
			takeOff()
			local char, r = lp.Character, root()
			if not (char and r) then return end
			local copy = item:Clone()
			for _, d in ipairs(copy:GetDescendants()) do
				if d:IsA("LuaSourceContainer") then d:Destroy() end -- чужие скрипты не берём
			end
			if kind(copy) then
				copy.Parent = r
				table.insert(worn, copy)
				return
			end
			local parts = copy:GetDescendants()
			table.insert(parts, copy)
			for _, part in ipairs(parts) do
				if part:IsA("BasePart") then
					local target = char:FindFirstChild(part.Name) or r
					for _, child in ipairs(part:GetChildren()) do
						if kind(child) then
							child.Parent = target
							table.insert(worn, child)
						end
					end
				end
			end
			copy:Destroy()
		end
		module("Косметика", item.Name, wear, takeOff)
		lp.CharacterAdded:Connect(function(c)
			c:WaitForChild("HumanoidRootPart")
			task.wait(0.5)
			if enabled[item.Name] then wear() end
		end)
	end
end

-- HUD 3.0
do
	for _, o in ipairs(mark:GetChildren()) do
		if o:IsA("UIListLayout") then o:Destroy()
		elseif o:IsA("GuiObject") then o.Visible = false end
	end
	mark.Size, mark.BackgroundTransparency = UDim2.fromOffset(300, 44), 0.08
	mark:FindFirstChildOfClass("UIStroke").Enabled = true
	mark:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0, 12)
	local icon = new("Frame", {Position = UDim2.fromOffset(6, 6), Size = UDim2.fromOffset(32, 32), BorderSizePixel = 0}, mark)
	round(icon, 9)
	round(new("Frame", {Position = UDim2.fromOffset(7, 7), Size = UDim2.fromOffset(18, 18), BackgroundColor3 = BG, BorderSizePixel = 0}, icon), 9)
	local bite = new("Frame", {Position = UDim2.fromOffset(13, 4), Size = UDim2.fromOffset(16, 16), BorderSizePixel = 0}, icon)
	round(bite, 8)
	local function text(t, x, y, w, size, color, font)
		local l = label(mark, t, UDim2.fromOffset(x, y), UDim2.fromOffset(w, 16), color, size)
		l.Font = font or Enum.Font.MontserratMedium
		return l
	end
	text("LUNA", 46, 6, 100, 16, WHITE, Enum.Font.MontserratBlack)
	local nick = text(lp.DisplayName, 46, 23, 100, 12, GRAY)
	nick.TextTruncate = Enum.TextTruncate.AtEnd
	local stats = {}
	for i, caption in ipairs({"FPS", "PING", "ВРЕМЯ"}) do
		local x = 154 + (i - 1) * 48
		stats[i] = text("0", x, 6, 46, 15, WHITE, Enum.Font.MontserratBold)
		text(caption, x, 23, 46, 10, GRAY)
	end

	thud.Size = UDim2.fromOffset(240, 68)
	thud:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0, 14)
	face.Position, face.Size = UDim2.fromOffset(8, 8), UDim2.fromOffset(52, 52)
	tName.Position, tName.Size = UDim2.fromOffset(70, 10), UDim2.fromOffset(112, 18)
	tHp.Position, tHp.Size = UDim2.fromOffset(70, 30), UDim2.fromOffset(112, 14)
	barBg.Position, barBg.Size = UDim2.fromOffset(70, 52), UDim2.fromOffset(160, 6)
	local big = label(thud, "", UDim2.fromOffset(180, 10), UDim2.fromOffset(50, 34), WHITE, 28)
	big.Font, big.TextXAlignment = Enum.Font.MontserratBlack, Enum.TextXAlignment.Right

	list.ChildAdded:Connect(function(o)
		if o:IsA("TextLabel") then
			o.Size, o.TextSize = UDim2.fromOffset(0, 20), 13
			o.BackgroundTransparency = 0.08
			round(o, 5)
		end
	end)

	slider("Ватермарка", "accent", "Цвет темы (0 = белый)", 0, 360, 210)
	local timer, frames = 0, 0
	RS.RenderStepped:Connect(function(dt)
		timer += dt
		frames += 1
		local color = cfg.accent == 0 and WHITE or Color3.fromHSV(cfg.accent / 360, 0.45, 1)
		icon.BackgroundColor3, bite.BackgroundColor3 = color, color
		marker.BackgroundColor3, progress.BackgroundColor3, cool.BackgroundColor3 = color, color, color
		menu:FindFirstChildOfClass("UIStroke").Color = color
		if thud.Visible then
			big.Text, big.TextColor3 = tHp.Text:match("^%d+") or "", bar.BackgroundColor3
		end
		if timer >= 0.5 then
			stats[1].Text = tostring(math.floor(frames / timer))
			stats[2].Text = tostring(math.floor(lp:GetNetworkPing() * 1000))
			stats[3].Text = os.date("%H:%M")
			timer, frames = 0, 0
		end
	end)
end

-- УЛУЧШЕНИЯ ФУНКЦИЙ
do
	local function accent()
		local a = cfg.accent or 210
		return a == 0 and WHITE or Color3.fromHSV(a / 360, 0.45, 1)
	end
	local function wave(pos, radius, time_)
		local r = new("CylinderHandleAdornment", {Adornee = workspace.Terrain, Height = 0.04, Radius = 0.4, InnerRadius = 0.25,
			Color3 = accent(), CFrame = CFrame.new(pos) * CFrame.Angles(math.rad(90), 0, 0)}, gui)
		tween(r, time_, {Radius = radius, InnerRadius = radius - 0.08, Transparency = 1})
		task.delay(time_, function() r:Destroy() end)
	end
	slider("Круги при прыжке", "wave", "Размер", 3, 12, 6)
	jumpCircle = function()
		local r = root()
		if not (r and enabled["Круги при прыжке"]) then return end
		local pos = r.Position - Vector3.new(0, 2.85, 0)
		wave(pos, cfg.wave, 0.7)
		task.delay(0.1, wave, pos, cfg.wave * 0.65, 0.6)
	end

	slider("Прицел", "gap", "Зазор", 2, 16, 5)
	slider("Прицел", "len", "Длина", 3, 18, 7)
	local lines = {}
	for i, d in ipairs({Vector2.new(1, 0), Vector2.new(-1, 0), Vector2.new(0, 1), Vector2.new(0, -1)}) do
		local f = new("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = WHITE, BorderSizePixel = 0}, center)
		new("UIStroke", {Thickness = 1, Transparency = 0.5}, f)
		lines[i] = {f, d}
	end
	local spread = 0

	slider("Снегопад", "snow", "Густота", 100, 900, 450)
	slider("Снегопад", "wind", "Ветер", -10, 10, 3)
	slider("Дождь", "rain", "Густота", 200, 1200, 700)
	local flash = new("ColorCorrectionEffect", {Name = "Flash"}, Lighting)
	local nextBolt, splashAt = os.clock() + 8, 0
	local lastDash, lastJumps = dashAt, 0

	local function ghost()
		local char = lp.Character
		if not char then return end
		for _, part in ipairs(char:GetChildren()) do
			if part:IsA("BasePart") and part.Transparency < 1 then
				local g = new("BoxHandleAdornment", {Adornee = workspace.Terrain, Size = part.Size * 0.95, CFrame = part.CFrame,
					Color3 = accent(), Transparency = 0.5}, gui)
				tween(g, 0.4, {Transparency = 1})
				task.delay(0.4, function() g:Destroy() end)
			end
		end
	end

	RS.RenderStepped:Connect(function(dt)
		local r, now = root(), os.clock()
		local speed = r and r.AssemblyLinearVelocity.Magnitude or 0
		spread += (math.min(speed * 0.4, 12) - spread) * math.min(dt * 10, 1)
		cross.Visible = false
		for _, l in ipairs(lines) do
			local f, d = l[1], l[2]
			f.Visible = enabled["Прицел"] == true
			local off = cfg.gap + cfg.len / 2 + spread
			f.Position = UDim2.new(0.5, d.X * off, 0.5, d.Y * off)
			f.Size = UDim2.fromOffset(d.X ~= 0 and cfg.len or 2, d.Y ~= 0 and cfg.len or 2)
		end
		snow.Rate, snow.Acceleration, rain.Rate = cfg.snow, Vector3.new(cfg.wind, 0, cfg.wind / 2), cfg.rain
		flash.Brightness = math.max(0, flash.Brightness - dt * 2.5)
		if enabled["Дождь"] and r then
			if now > nextBolt then nextBolt, flash.Brightness = now + math.random(6, 15), 0.7 end
			if now > splashAt then
				splashAt = now + 0.05
				local from = r.Position + Vector3.new(math.random(-25, 25), 30, math.random(-25, 25))
				local hit = workspace:Raycast(from, Vector3.new(0, -60, 0))
				if hit then wave(hit.Position + Vector3.new(0, 0.05, 0), 0.9, 0.3) end
			end
		end
		if dashAt ~= lastDash then
			lastDash = dashAt
			for i = 0, 4 do task.delay(i * 0.05, ghost) end
			local fov = cam.FieldOfView
			cam.FieldOfView = fov + 15
			tween(cam, 0.45, {FieldOfView = fov})
		end
		if jumps > lastJumps and r then wave(r.Position - Vector3.new(0, 2.8, 0), 4, 0.5) end
		lastJumps = jumps
	end)
end

-- ЭФФЕКТЫ СМЕРТИ (свои и чужие)
do
	module("Визуалы", "Эффект смерти")
	slider("Эффект смерти", "style", "1 молния, 2 душа, 3 взрыв", 1, 3, 1)
	local function fade(o, time_, goal)
		goal.Transparency = 1
		tween(o, time_, goal)
		task.delay(time_, function() o:Destroy() end)
	end
	local function box(size, cf, color)
		return new("BoxHandleAdornment", {Adornee = workspace.Terrain, Size = size, CFrame = cf, Color3 = color, Transparency = 0.15}, gui)
	end
	local function play(char)
		local r = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
		if not (r and enabled["Эффект смерти"]) then return end
		local pos, color = r.Position, Color3.fromRGB(190, 225, 255)
		local ring = new("CylinderHandleAdornment", {Adornee = workspace.Terrain, Height = 0.05, Radius = 0.5, InnerRadius = 0.2,
			Color3 = color, CFrame = CFrame.new(pos - Vector3.new(0, 2.8, 0)) * CFrame.Angles(math.rad(90), 0, 0)}, gui)
		fade(ring, 0.9, {Radius = 9, InnerRadius = 8.7})
		if cfg.style == 1 then
			local top = pos + Vector3.new(0, 30, 0)
			for i = 1, 10 do
				local nextPoint = pos + Vector3.new(0, 30 - i * 3, 0)
				if i < 10 then nextPoint += Vector3.new(math.random(-20, 20) / 10, 0, math.random(-20, 20) / 10) end
				fade(box(Vector3.new(0.25, 0.25, (nextPoint - top).Magnitude), CFrame.lookAt((top + nextPoint) / 2, nextPoint), color), 0.6, {})
				top = nextPoint
			end
		elseif cfg.style == 2 then
			for _, part in ipairs(char:GetChildren()) do
				if part:IsA("BasePart") and part.Transparency < 1 then
					fade(box(part.Size, part.CFrame, color), 1.8, {CFrame = part.CFrame + Vector3.new(0, 9, 0)})
				end
			end
		else
			for _ = 1, 40 do
				local dir = Vector3.new(math.random(-10, 10), math.random(-4, 10), math.random(-10, 10))
				fade(box(Vector3.one * 0.35, CFrame.new(pos), color), 0.8, {CFrame = CFrame.new(pos + dir * 0.8) * CFrame.Angles(dir.X, dir.Y, 0)})
			end
		end
		if char == lp.Character then
			local gray = new("ColorCorrectionEffect", {}, Lighting)
			tween(gray, 0.4, {Saturation = -1, Contrast = 0.3})
			task.delay(2.5, function() gray:Destroy() end)
		end
	end
	local function watch(player_)
		local function hook(char)
			local h = char:WaitForChild("Humanoid", 10)
			if h then h.Died:Connect(function() play(char) end) end
		end
		player_.CharacterAdded:Connect(hook)
		if player_.Character then task.spawn(hook, player_.Character) end
	end
	for _, o in ipairs(Players:GetPlayers()) do watch(o) end
	Players.PlayerAdded:Connect(watch)
end

-- НОВЫЕ НАСТРОЙКИ И ФУНКЦИИ
do
	slider("Двойной прыжок", "jumps", "Доп. прыжков", 1, 5, 1)
	slider("Свечение (Bloom)", "bloom", "Сила x10", 1, 30, 8)
	slider("Размытие вдаль", "dof", "Дальность резкости", 10, 100, 30)
	slider("China Hat", "hatHue", "Цвет (0 = белый)", 0, 360, 0)
	slider("China Hat", "hatH", "Высота x10", 3, 20, 8)
	slider("Прицел", "crossHue", "Цвет (0 = белый)", 0, 360, 0)
	slider("Сугробы", "depth", "Толщина x100", 10, 120, 45)
	slider("Таргет HUD", "thudY", "Высота на экране %", 10, 85, 62)

	module("Движение", "Полёт")
	slider("Полёт", "fly", "Скорость", 20, 200, 60)
	module("Движение", "Подкат")
	slider("Подкат", "slide", "Сила", 30, 120, 65)
	module("Косметика", "Кольцо под ногами")
	slider("Кольцо под ногами", "ringR", "Радиус x10", 15, 80, 30)
	slider("Кольцо под ногами", "ringHue", "Цвет (0 = белый)", 0, 360, 210)

	local function color(h) return h == 0 and WHITE or Color3.fromHSV(h / 360, 0.6, 1) end
	local ring = new("CylinderHandleAdornment", {Adornee = workspace.Terrain, Height = 0.04, Color3 = WHITE, Visible = false}, gui)
	local slideAt, flying = -10, false
	local slideBtn = actionButton("ПОДКАТ", -130, Enum.KeyCode.X, function()
		if os.clock() - slideAt > 1 then slideAt = os.clock() cam:SetAttribute("slideAt", slideAt) end
	end)
	local oldOn, oldOff = modules["Подкат"].on, modules["Подкат"].off
	modules["Подкат"].on = function() slideBtn.Visible = true end
	modules["Подкат"].off = function() slideBtn.Visible = false end

	RS.RenderStepped:Connect(function()
		local r, h = root(), hum()
		if enabled["Полёт"] and r and h then
			flying = true
			local move, look = h.MoveDirection, cam.CFrame.LookVector
			local flat = Vector3.new(look.X, 0, look.Z)
			local forward = flat.Magnitude > 0 and move:Dot(flat.Unit) or 0
			local up = look.Y * forward + ((h.Jump or UIS:IsKeyDown(Enum.KeyCode.Space)) and 1 or 0)
				- (UIS:IsKeyDown(Enum.KeyCode.LeftControl) and 1 or 0)
			r.AssemblyLinearVelocity = (move + Vector3.new(0, up, 0)) * cfg.fly
		elseif flying then
			flying = false
			if r then r.AssemblyLinearVelocity = Vector3.zero end
		end
		if r and h and os.clock() - slideAt < 0.5 then
			local v = r.CFrame.LookVector * cfg.slide * (1 - (os.clock() - slideAt))
			r.AssemblyLinearVelocity = Vector3.new(v.X, r.AssemblyLinearVelocity.Y, v.Z)
		end
		if h then h.CameraOffset = h.CameraOffset:Lerp(Vector3.new(0, os.clock() - slideAt < 0.5 and -1.5 or 0, 0), 0.2) end

		ring.Visible = enabled["Кольцо под ногами"] == true and r ~= nil
		if ring.Visible then
			local radius = cfg.ringR / 10 + math.sin(os.clock() * 3) * 0.15
			ring.Radius, ring.InnerRadius, ring.Color3 = radius, radius - 0.1, color(cfg.ringHue)
			ring.CFrame = CFrame.new(r.Position - Vector3.new(0, 2.85, 0)) * CFrame.Angles(math.rad(90), 0, 0)
		end
		for _, o in ipairs(Lighting:GetChildren()) do
			if o:IsA("BloomEffect") then o.Intensity = cfg.bloom / 10
			elseif o:IsA("DepthOfFieldEffect") then o.InFocusRadius = cfg.dof end
		end
		for _, o in ipairs(center:GetChildren()) do
			if o:IsA("Frame") and o:FindFirstChildOfClass("UIStroke") then o.BackgroundColor3 = color(cfg.crossHue) end
		end
		thud.Position = UDim2.new(thud.Position.X.Scale, thud.Position.X.Offset, cfg.thudY / 100, 0)
	end)

	local oldCone = gui:FindFirstChildWhichIsA("ConeHandleAdornment")
	RS:BindToRenderStep("LunaHat", Enum.RenderPriority.Last.Value, function()
		if oldCone and enabled["China Hat"] then
			oldCone.Height, oldCone.Color3 = cfg.hatH / 10, color(cfg.hatHue)
		end
	end)
end

local binds, pins = {}, {}

-- HUD 4.0
do
	for _, o in ipairs(mark:GetChildren()) do
		if o:IsA("GuiObject") then o.Visible = false end
	end
	mark.Size = UDim2.fromOffset(0, 32)
	mark.AutomaticSize = Enum.AutomaticSize.X
	new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center,
		Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder}, mark)
	new("UIPadding", {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 14)}, mark)
	local function item(order, text, font, color)
		return new("TextLabel", {LayoutOrder = order, Text = text, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 20),
			BackgroundTransparency = 1, Font = font or Enum.Font.MontserratMedium, TextSize = 12, TextColor3 = color or WHITE}, mark)
	end
	local dot = new("Frame", {LayoutOrder = 1, Size = UDim2.fromOffset(8, 8), BorderSizePixel = 0}, mark)
	round(dot, 4)
	item(2, "luna", Enum.Font.MontserratBlack).TextSize = 15
	item(3, lp.DisplayName, nil, Color3.fromRGB(175, 178, 190))
	local fps, ping, clock = item(4, ""), item(5, ""), item(6, "")

	thud.Size = UDim2.fromOffset(236, 64)
	for _, o in ipairs(thud:GetChildren()) do
		if o == barBg or (o:IsA("TextLabel") and o.TextSize == 28) or o == tHp then o.Visible = false end
	end
	face.Position, face.Size = UDim2.fromOffset(7, 7), UDim2.fromOffset(50, 50)
	face.BackgroundTransparency = 0.6
	tName.Position, tName.Size = UDim2.fromOffset(66, 10), UDim2.fromOffset(120, 18)
	local number = label(thud, "", UDim2.fromOffset(176, 10), UDim2.fromOffset(50, 18), WHITE, 15)
	number.Font, number.TextXAlignment = Enum.Font.MontserratBold, Enum.TextXAlignment.Right
	local cells = {}
	for i = 1, 12 do
		cells[i] = new("Frame", {Position = UDim2.fromOffset(66 + (i - 1) * 13.5, 37), Size = UDim2.fromOffset(10, 16),
			BorderSizePixel = 0, BackgroundColor3 = WHITE}, thud)
		round(cells[i], 3)
	end

	list.ChildAdded:Connect(function(o)
		if o:IsA("TextLabel") then
			task.defer(function()
				o.BackgroundTransparency, o.TextStrokeTransparency = 1, 0.4
				o.Font, o.TextSize = Enum.Font.MontserratBold, 13
			end)
		end
	end)

	local t, frames = 1, 0
	RS.RenderStepped:Connect(function(dt)
		t += dt
		frames += 1
		local color = cfg.accent == 0 and WHITE or Color3.fromHSV(cfg.accent / 360, 0.45, 1)
		dot.BackgroundColor3 = color
		if thud.Visible then
			local hp = tonumber(tHp.Text:match("^%d+")) or 0
			local ratio = bar.Size.X.Scale
			number.Text = tostring(hp)
			for i, c in ipairs(cells) do
				c.BackgroundTransparency = i <= math.ceil(ratio * 12 - 0.01) and 0 or 0.85
				c.BackgroundColor3 = ratio < 0.35 and Color3.fromRGB(255, 90, 90) or color
			end
		end
		if t >= 0.5 then
			fps.Text = math.floor(frames / t) .. " fps"
			ping.Text = math.floor(lp:GetNetworkPing() * 1000) .. " ms"
			clock.Text = os.date("%H:%M")
			t, frames = 0, 0
		end
	end)
end

-- HUD 5.0: карточки в одном стиле и новая ватермарка
do
	local accents, cards = {}, {}
	local function accent(o, prop)
		table.insert(accents, {o, prop or "BackgroundColor3"})
		return o
	end
	local function box(parent, x, y, w, h, alpha)
		local f = new("Frame", {Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), BackgroundColor3 = BG,
			BackgroundTransparency = alpha or 0.12, BorderSizePixel = 0}, parent)
		round(f, 10)
		return f
	end
	local function text(parent, x, y, w, size, color, value)
		local l = label(parent, value or "", UDim2.fromOffset(x, y), UDim2.fromOffset(w, size + 4), color, size)
		l.Font = Enum.Font.MontserratBold
		return l
	end

	-- ватермарка
	for _, o in ipairs(mark:GetChildren()) do
		if o:IsA("UIListLayout") or o:IsA("UIPadding") then o:Destroy()
		elseif o:IsA("GuiObject") then o.Visible = false end
	end
	mark.AutomaticSize, mark.Size = Enum.AutomaticSize.None, UDim2.fromOffset(336, 40)
	local logo_ = accent(box(mark, 0, 0, 40, 40, 0))
	round(new("Frame", {Position = UDim2.fromOffset(10, 10), Size = UDim2.fromOffset(20, 20), BackgroundColor3 = BG, BorderSizePixel = 0}, logo_), 10)
	accent(new("Frame", {Position = UDim2.fromOffset(17, 7), Size = UDim2.fromOffset(17, 17), BorderSizePixel = 0}, logo_))
	round(logo_:GetChildren()[3], 9)
	local name = box(mark, 45, 0, 108, 40)
	text(name, 10, 5, 90, 15, WHITE, "LUNA")
	text(name, 10, 22, 92, 10, GRAY, lp.DisplayName).TextTruncate = Enum.TextTruncate.AtEnd
	local values = {}
	for i, caption in ipairs({"FPS", "PING", "TIME"}) do
		local pill = box(mark, 158 + (i - 1) * 60, 0, 55, 40)
		values[i] = text(pill, 0, 5, 55, 14, WHITE, "-")
		local c = accent(text(pill, 0, 23, 55, 9, WHITE, caption), "TextColor3")
		values[i].TextXAlignment, c.TextXAlignment = Enum.TextXAlignment.Center, Enum.TextXAlignment.Center
	end

	-- общая карточка с заголовком; включается во вкладке HUD
	local function card(title, x, y, w, h)
		local f = panel({Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), Visible = false,
			BackgroundTransparency = 0.12})
		accent(box(f, 10, 9, 3, 12, 0))
		text(f, 19, 7, w - 24, 12, WHITE, title)
		draggable(f, f)
		module("HUD", title, function() f.Visible = true end, function() f.Visible = false end)
		cards[title] = f
		return f
	end

	local graph = card("Скорость", 12, 100, 190, 84)
	local now = text(graph, 110, 7, 70, 12, GRAY)
	now.TextXAlignment = Enum.TextXAlignment.Right
	local bars, history = {}, {}
	for i = 1, 34 do
		bars[i] = accent(new("Frame", {AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromOffset(10 + (i - 1) * 5, 76),
			Size = UDim2.fromOffset(3, 2), BorderSizePixel = 0}, graph))
		history[i] = 0
	end
	local keyList = text(card("Кейбинды", 210, 100, 170, 130), 12, 28, 150, 12, WHITE)
	keyList.Size, keyList.TextYAlignment, keyList.RichText = UDim2.fromOffset(150, 96), Enum.TextYAlignment.Top, true
	local cd = card("Кулдауны", 12, 192, 190, 70)
	local cdBars = {}
	for i, info in ipairs({{"Рывок  Q", 1}, {"Подкат  X", 1}}) do
		text(cd, 10, 6 + i * 19, 70, 11, GRAY, info[1])
		local back = box(cd, 84, 10 + i * 19, 96, 6, 0.3)
		back.BackgroundColor3 = CARD
		cdBars[i] = accent(box(back, 0, 0, 96, 6, 0))
	end
	local best, t, frames = 0, 0, 0

	RS.RenderStepped:Connect(function(dt)
		local color = cfg.accent == 0 and WHITE or Color3.fromHSV(cfg.accent / 360, 0.45, 1)
		for _, a in ipairs(accents) do a[1][a[2]] = color end
		t += dt
		frames += 1
		if t < 0.1 then return end
		local r, h = root(), hum()
		local v = r and r.AssemblyLinearVelocity or Vector3.zero
		local speed = Vector3.new(v.X, 0, v.Z).Magnitude
		best = math.max(best, speed)
		table.remove(history, 1)
		table.insert(history, speed)
		for i, b in ipairs(bars) do b.Size = UDim2.fromOffset(3, 2 + math.min(history[i] / math.max(best, 30), 1) * 44) end
		now.Text = string.format("%.0f", speed)
		values[1].Text = tostring(math.floor(frames / t))
		values[2].Text = tostring(math.floor(lp:GetNetworkPing() * 1000))
		values[3].Text = os.date("%H:%M")
		cdBars[1].Size = UDim2.fromOffset(96 * math.clamp(os.clock() - dashAt, 0, 1), 6)
		cdBars[2].Size = UDim2.fromOffset(96 * math.clamp(os.clock() - (cam:GetAttribute("slideAt") or -10), 0, 1), 6)
		local lines = {}
		local function add(n, key)
			local state = enabled[n] and "#ffffff" or "#70707a"
			table.insert(lines, string.format("<font color='%s'>%s  [%s]</font>", state, n, key))
		end
		for n, key in pairs(binds) do add(n, key.Name) end
		for n in pairs(pins) do add(n, "экран") end
		keyList.Text = #lines > 0 and table.concat(lines, "\n") or "назначь в ••• функции"
		t, frames = 0, 0
	end)

	rescale()
end

-- МЕНЮ 2.0: карточки, окно настроек, поиск, кнопки на экран
do
	local sheet = new("Frame", {Position = UDim2.fromOffset(130, 46), Size = UDim2.new(1, -138, 1, -54),
		BackgroundColor3 = BG, BorderSizePixel = 0, Visible = false, ZIndex = 10, Active = true}, menu)
	round(sheet) stroke(sheet)
	local heading = label(sheet, "", UDim2.fromOffset(12, 4), UDim2.new(1, -110, 0, 28), WHITE, 16)
	local back = button(sheet, "Назад", UDim2.fromOffset(80, 28), UDim2.new(1, -88, 0, 6))
	local body = new("ScrollingFrame", {Position = UDim2.fromOffset(8, 40), Size = UDim2.new(1, -16, 1, -48),
		BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y}, sheet)
	new("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, body)
	local shownBox, listening = nil, nil
	local function close_() sheet.Visible = false if shownBox then shownBox.Visible = false end end
	back.Activated:Connect(close_)
	for _, tab in pairs(tabs) do tab.Activated:Connect(close_) end

	local function pin(name)
		if pins[name] then pins[name]:Destroy() pins[name] = nil return end
		local n = 0
		for _ in pairs(pins) do n += 1 end
		local b = button(gui, name, UDim2.fromOffset(58, 58), UDim2.new(0, 70 + (n % 4) * 66, 0.3, (n // 4) * 66))
		stroke(b) floating(b)
		b.TextWrapped, b.TextSize = true, 11
		new("UIPadding", {PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4)}, b)
		b.Activated:Connect(function() if not b:GetAttribute("moved") then modules[name].flip() end end)
		pins[name] = b
	end

	for name, m in pairs(modules) do
		local row = m.row
		row.Text, row.TextWrapped, row.TextSize = "   " .. name, true, 14
		for _, child in ipairs(row:GetChildren()) do
			if child:IsA("TextButton") and child.Text == "•••" then child:Destroy()
			elseif child:IsA("Frame") then child.Position = UDim2.new(1, -10, 0, 17) end
		end
		local box = m.box or new("Frame", {Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1, Visible = false}, nil)
		if not m.box then new("UIListLayout", {Padding = UDim.new(0, 4)}, box) end
		box.Parent = body
		m.box = box
		local pinButton = button(box, "Кнопка на экран: добавить / убрать", UDim2.new(1, 0, 0, 34))
		pinButton.TextSize = 13
		pinButton.Activated:Connect(function() pin(name) end)
		local bind = button(box, "Клавиша: нет", UDim2.new(1, 0, 0, 34))
		bind.TextSize = 13
		bind.Activated:Connect(function()
			listening = {name, bind}
			bind.Text = "Нажми клавишу (Backspace: убрать)"
		end)
		local gear = button(row, "•••", UDim2.fromOffset(36, 22), UDim2.new(1, -44, 1, -25))
		gear.BackgroundColor3 = BG
		gear.Activated:Connect(function()
			close_()
			shownBox, heading.Text, box.Visible, sheet.Visible = box, name, true, true
			body.CanvasPosition = Vector2.zero
		end)
	end
	UIS.InputBegan:Connect(function(i, typing)
		if typing or i.UserInputType ~= Enum.UserInputType.Keyboard then return end
		if listening then
			local name, b = listening[1], listening[2]
			listening = nil
			binds[name] = i.KeyCode ~= Enum.KeyCode.Backspace and i.KeyCode or nil
			b.Text = "Клавиша: " .. (binds[name] and binds[name].Name or "нет")
			return
		end
		for name, key in pairs(binds) do
			if key == i.KeyCode then modules[name].flip() end
		end
	end)

	for _, page in pairs(pages) do
		page:FindFirstChildOfClass("UIListLayout"):Destroy()
		new("UIGridLayout", {CellSize = UDim2.new(0.5, -6, 0, 54), CellPadding = UDim2.fromOffset(6, 6),
			SortOrder = Enum.SortOrder.LayoutOrder}, page)
	end

	local function lower(text)
		local out = {}
		for _, c in utf8.codes(text) do
			if c >= 1040 and c <= 1071 then c += 32 end
			table.insert(out, utf8.char(c))
		end
		return string.lower(table.concat(out))
	end
	local search = new("TextBox", {Position = UDim2.new(1, -230, 0, 7), Size = UDim2.fromOffset(188, 26), BackgroundColor3 = CARD,
		BorderSizePixel = 0, Text = "", PlaceholderText = "Поиск функции", PlaceholderColor3 = GRAY, TextColor3 = WHITE,
		Font = Enum.Font.Montserrat, TextSize = 14, ClearTextOnFocus = false}, head)
	round(search)
	search:GetPropertyChangedSignal("Text"):Connect(function()
		close_()
		local q = lower(search.Text)
		for name, m in pairs(modules) do m.row.Visible = string.find(lower(name), q, 1, true) ~= nil end
	end)

	local off = button(menu, "Выключить всё", UDim2.fromOffset(110, 28), UDim2.fromOffset(10, 295))
	off.TextSize = 13
	off.Activated:Connect(function()
		for name, on in pairs(enabled) do
			if on and modules[name] then modules[name].flip() end
		end
	end)
	RS.RenderStepped:Connect(function()
		for name, b in pairs(pins) do
			b.TextColor3 = enabled[name] and WHITE or GRAY
			b:FindFirstChildOfClass("UIStroke").Transparency = enabled[name] and 0 or 0.8
		end
	end)
	openTab("Визуалы")
end

-- НОВЫЕ ФУНКЦИИ
do
	module("Движение", "Скорость игрока")
	slider("Скорость игрока", "walk", "Скорость", 16, 120, 32)
	module("Движение", "Высокий прыжок")
	slider("Высокий прыжок", "jump", "Сила", 50, 150, 80)
	module("Движение", "Низкая гравитация")
	slider("Низкая гравитация", "grav", "Гравитация", 30, 196, 80)
	module("Визуалы", "Своё время")
	slider("Своё время", "clock", "Час", 0, 23, 18)
	local bars = {}
	for i = 0, 1 do
		bars[i + 1] = new("Frame", {AnchorPoint = Vector2.new(0, i), Position = UDim2.fromScale(0, i), Size = UDim2.fromScale(1, 0),
			BackgroundColor3 = Color3.new(), BorderSizePixel = 0}, center)
	end
	module("Визуалы", "Кинополосы", function() for _, b in ipairs(bars) do tween(b, 0.5, {Size = UDim2.fromScale(1, 0.1)}) end end,
		function() for _, b in ipairs(bars) do tween(b, 0.5, {Size = UDim2.fromScale(1, 0)}) end end)
	local was = {}
	RS.RenderStepped:Connect(function()
		local h = hum()
		local function hold(name, object, prop, value)
			if enabled[name] and object then
				if was[name] == nil then was[name] = object[prop] end
				object[prop] = value
			elseif was[name] ~= nil then
				if object then object[prop] = was[name] end
				was[name] = nil
			end
		end
		hold("Скорость игрока", h, "WalkSpeed", cfg.walk)
		if h then hold("Высокий прыжок", h, h.UseJumpPower and "JumpPower" or "JumpHeight", h.UseJumpPower and cfg.jump or cfg.jump / 7) end
		hold("Низкая гравитация", workspace, "Gravity", cfg.grav)
		hold("Своё время", Lighting, "ClockTime", cfg.clock)
	end)

	-- гладкая шапка Санты
	local hat, shape = {}, {}
	local function path(t) return Vector3.new(t * t * 1.15, 0.1 + t * 1.3 - t * t * 0.65, 0) end
	for i = 0, 47 do
		local t = i / 47
		table.insert(hat, new("CylinderHandleAdornment", {Radius = 0.68 * (1 - t) ^ 0.8 + 0.09, Height = 0.09,
			Color3 = Color3.fromRGB(180 + math.floor(20 * t), 22, 38), Visible = false}, gui))
		table.insert(shape, CFrame.lookAt(path(t), path(t + 0.02), Vector3.zAxis))
	end
	for i = 1, 90 do
		local a, row = i / 90 * math.pi * 2, i % 3
		table.insert(hat, new("SphereHandleAdornment", {Radius = 0.11, Color3 = WHITE, Visible = false}, gui))
		table.insert(shape, CFrame.new(math.cos(a * 1) * 0.7, row * 0.07, math.sin(a) * 0.7))
	end
	table.insert(hat, new("SphereHandleAdornment", {Radius = 0.22, Color3 = WHITE, Visible = false}, gui))
	table.insert(shape, CFrame.new(path(1.04)))
	module("Косметика", "Шапка Санты")
	RS.RenderStepped:Connect(function()
		local head = lp.Character and lp.Character:FindFirstChild("Head")
		for i, part in ipairs(hat) do
			part.Visible, part.Adornee = enabled["Шапка Санты"] == true and head ~= nil, head
			if head then part.CFrame = CFrame.new(0, head.Size.Y / 2 - 0.15, 0) * shape[i] end
		end
	end)
end

-- ЖИДКОЕ СТЕКЛО
do
	local function glass(o, radius, alpha)
		if not o then return end
		o.BackgroundColor3, o.BackgroundTransparency = Color3.fromRGB(34, 38, 50), alpha
		local corner = o:FindFirstChildOfClass("UICorner") or new("UICorner", {}, o)
		corner.CornerRadius = UDim.new(0, radius)
		new("UIGradient", {Rotation = 70, Color = ColorSequence.new(WHITE, Color3.fromRGB(150, 155, 180))}, o)
		local edge = o:FindFirstChildOfClass("UIStroke") or new("UIStroke", {ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, o)
		edge.Enabled, edge.Color, edge.Thickness, edge.Transparency = true, WHITE, 1.2, 0
		new("UIGradient", {Rotation = 55, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25),
			NumberSequenceKeypoint.new(0.45, 0.9), NumberSequenceKeypoint.new(0.7, 0.85), NumberSequenceKeypoint.new(1, 0.45)})}, edge)
	end
	glass(menu, 22, 0.28)
	glass(side, 22, 0.28)
	glass(mark, 18, 0.3)
	glass(thud, 20, 0.3)
	glass(player, 18, 0.3)
	for _, m in pairs(modules) do
		glass(m.row, 14, 0.45)
		m.row.TextSize = 13
	end
	-- аватар возле ника в углу меню
	local photo = new("ImageLabel", {Position = UDim2.fromOffset(10, 258), Size = UDim2.fromOffset(32, 32), BackgroundColor3 = CARD,
		BorderSizePixel = 0, Image = "rbxthumb://type=AvatarHeadShot&id=" .. lp.UserId .. "&w=150&h=150"}, menu)
	round(photo, 16)
	me.Position, me.Size, me.TextSize = UDim2.fromOffset(46, 258), UDim2.fromOffset(78, 32), 11
	me.BackgroundTransparency = 1
end

-- НАСТРОЙКИ ИНТЕРФЕЙСА (кнопка "Тема" в шапке меню)
do
	local panel_ = new("ScrollingFrame", {Position = UDim2.fromOffset(130, 46), Size = UDim2.new(1, -138, 1, -54),
		BackgroundColor3 = BG, BorderSizePixel = 0, Visible = false, ZIndex = 20, Active = true, ScrollBarThickness = 2,
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y}, menu)
	round(panel_, 14)
	new("UIListLayout", {Padding = UDim.new(0, 5)}, panel_)
	modules["Интерфейс"] = {tab = "HUD", box = panel_, row = new("Frame", {}, nil)}
	slider("Интерфейс", "accent", "Цвет темы (0 = белый)", 0, 360, cfg.accent)
	slider("Интерфейс", "glassHue", "Оттенок стекла", 0, 360, 225)
	slider("Интерфейс", "glassSat", "Насыщенность стекла %", 0, 80, 32)
	slider("Интерфейс", "alpha", "Прозрачность %", 0, 70, 28)
	slider("Интерфейс", "menuScale", "Размер меню %", 60, 130, 100)
	slider("Интерфейс", "hudScale", "Размер HUD %", 60, 140, 100)
	local open_ = button(head, "Тема", UDim2.fromOffset(60, 26), UDim2.new(1, -300, 0, 7))
	open_.Activated:Connect(function() panel_.Visible = not panel_.Visible end)
	for _, tab in pairs(tabs) do tab.Activated:Connect(function() panel_.Visible = false end) end

	local baseFit, baseMenu = fit, menuFit
	fit = function() return baseFit() * cfg.hudScale / 100 end
	menuFit = function() return baseMenu() * cfg.menuScale / 100 end
	local last = ""
	RS.RenderStepped:Connect(function()
		local key = cfg.glassHue .. ":" .. cfg.glassSat .. ":" .. cfg.alpha .. ":" .. cfg.menuScale .. ":" .. cfg.hudScale
		if key == last then return end
		last = key
		local tint = Color3.fromHSV(cfg.glassHue / 360, cfg.glassSat / 100, 0.2)
		for _, o in ipairs({menu, side, mark, thud, player}) do
			o.BackgroundColor3, o.BackgroundTransparency = tint, cfg.alpha / 100
		end
		rescale()
	end)
end


-- СТИЛЬ B: стекло
do
	local TINT, BLUE = Color3.fromRGB(13, 13, 15), WHITE
	local panels = {}
	local function frost(o, radius)
		o.BackgroundColor3, o.BackgroundTransparency = TINT, 0.05
		local c = o:FindFirstChildOfClass("UICorner") or new("UICorner", {}, o)
		c.CornerRadius = UDim.new(0, radius)
		local e = o:FindFirstChildOfClass("UIStroke") or new("UIStroke", {ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, o)
		e.Enabled, e.Color, e.Thickness, e.Transparency = true, WHITE, 1, 0.86
		local g = e:FindFirstChildOfClass("UIGradient")
		if g then g:Destroy() end
	end
	for _, o in ipairs(gui:GetChildren()) do
		if o:IsA("Frame") and o ~= menu and o:FindFirstChildOfClass("UIStroke") then
			frost(o, 18)
			table.insert(panels, o)
		end
	end

	-- ватермарка: одна стеклянная капсула
	for _, o in ipairs(mark:GetChildren()) do
		if o:IsA("GuiObject") then o.Visible = false end
	end
	mark.Size = UDim2.fromOffset(0, 34)
	mark.AutomaticSize = Enum.AutomaticSize.X
	local line = new("TextLabel", {AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 34), BackgroundTransparency = 1,
		RichText = true, Font = Enum.Font.MontserratMedium, TextSize = 13, TextColor3 = WHITE, TextStrokeTransparency = 0.7}, mark)
	new("UIPadding", {PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 16)}, line)

	-- таргет HUD
	for _, o in ipairs(thud:GetChildren()) do
		if o:IsA("GuiObject") and o ~= face and o ~= tName then o.Visible = false end
	end
	barBg.Visible = true
	thud.Size = UDim2.fromOffset(230, 66)
	face.Position, face.Size = UDim2.fromOffset(10, 10), UDim2.fromOffset(46, 46)
	face:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(1, 0)
	tName.Position, tName.Size = UDim2.fromOffset(66, 14), UDim2.fromOffset(100, 18)
	local hpText = label(thud, "", UDim2.fromOffset(164, 14), UDim2.fromOffset(52, 18), WHITE, 13)
	hpText.TextXAlignment, hpText.Font = Enum.TextXAlignment.Right, Enum.Font.MontserratBold
	barBg.Position, barBg.Size = UDim2.fromOffset(66, 40), UDim2.fromOffset(150, 8)
	barBg.BackgroundColor3, barBg.BackgroundTransparency = WHITE, 0.82

	-- список функций
	list:FindFirstChildOfClass("UIListLayout").Padding = UDim.new(0, 4)
	list.ChildAdded:Connect(function(o)
		if not o:IsA("TextLabel") then return end
		task.delay(0.05, function()
			if not o.Parent then return end
			local stripe = o:FindFirstChildOfClass("Frame")
			if stripe then stripe.Visible = false end
			frost(o, 10)
			o.Size, o.Font, o.TextSize = UDim2.fromOffset(0, 20), Enum.Font.MontserratMedium, 12
		end)
	end)

	local t, frames = 1, 0
	RS.RenderStepped:Connect(function(dt)
		t += dt
		frames += 1
		for _, o in ipairs(panels) do
			o.BackgroundColor3, o.BackgroundTransparency = TINT, 0.05
		end
		bar.BackgroundColor3 = BLUE
		hpText.Text = (tHp.Text:match("^%d+") or "0") .. " HP"
		if t >= 0.5 then
			line.Text = string.format("<font color='#ffffff'>●</font>  <b>Luna</b>    %s    %d fps    %d ms", lp.DisplayName,
				math.floor(frames / t), math.floor(lp:GetNetworkPing() * 1000))
			t, frames = 0, 0
		end
	end)
end

-- ФИНАЛЬНЫЙ СТИЛЬ, ТЕЛЕФОН, ЧИСТКА
do
	for _, name in ipairs({"Крутящийся прицел", "Кинополосы", "Наклон камеры", "Тёплый закат", "Размытие вдаль", "Кольцо под ногами"}) do
		local m = modules[name]
		if m then
			m.row:Destroy()
			modules[name] = nil
		end
	end
	cfg.accent = 0
	for _, o in ipairs(gui:GetDescendants()) do
		if o:IsA("UIGradient") then o:Destroy() end
	end
	local solid = Color3.fromRGB(13, 13, 15)
	menu.ZIndex, open.ZIndex = 50, 60
	for _, m in pairs(modules) do
		local row = m.row
		if row:IsA("TextButton") then
			row.BackgroundColor3, row.BackgroundTransparency, row.TextSize = Color3.fromRGB(26, 26, 30), 0, 12
			row:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0, 8)
			local edge = row:FindFirstChildOfClass("UIStroke")
			if edge then edge.Transparency = 0.9 end
			for _, child in ipairs(row:GetChildren()) do
				if child:IsA("TextButton") then child.Position = UDim2.new(1, -86, 0.5, -11)
				elseif child:IsA("Frame") then child.AnchorPoint, child.Position = Vector2.new(1, 0.5), UDim2.new(1, -8, 0.5, 0) end
			end
		end
	end

	-- кнопка меню с логотипом
	open.Text, open.Size = "", UDim2.fromOffset(46, 46)
	open:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0, 14)
	logoMark(open, 24, UDim2.fromScale(0.5, 0.5), WHITE, solid)

	RS.RenderStepped:Connect(function()
		for _, o in ipairs({menu, side}) do
			o.BackgroundColor3, o.BackgroundTransparency = solid, 0
		end
		local edge = menu:FindFirstChildOfClass("UIStroke")
		edge.Color, edge.Transparency = WHITE, 0.85
		open.BackgroundColor3, open.BackgroundTransparency = solid, 0.05
	end)

	-- на телефоне HUD и кнопки меньше
	if UIS.TouchEnabled then
		local base = fit
		fit = function() return base() * 0.68 end
		for _, o in ipairs(gui:GetChildren()) do
			if o:IsA("TextButton") and o ~= open and o.Size.X.Offset >= 54 then o.Size = UDim2.fromOffset(46, 46) end
		end
	end
	rescale()
end
