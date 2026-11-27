local Animations = {
	-- Turned off with the "UIAnimations" setting; every helper then applies its end state instantly.
	Enabled = true,

	Motion = {
		Fast = TweenInfo.new(0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		Normal = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		Slow = TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		-- Slight overshoot, for things that "pop" (toggle knobs, the window opening).
		Spring = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
		-- Accelerating exit, for things that leave the screen.
		Exit = TweenInfo.new(0.14, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
	},

	Exclusions = {},
	Expectations = { In = {}, Out = {} },
}

Animations.TweenInfo = Animations.Motion.Normal

if wax.shared.SaveManager then
	Animations.Enabled = wax.shared.SaveManager:GetState("UIAnimations", true) ~= false
end

-- Plays a tween, or applies the target properties straight away when animations are off.
function Animations.Tween(object: Instance, tweenInfo: TweenInfo, properties: { [string]: any }): Tween?
	if not Animations.Enabled then
		for Property, Value in properties do
			(object :: any)[Property] = Value
		end
		return nil
	end

	local Tween = wax.shared.TweenService:Create(object, tweenInfo, properties)
	Tween:Play()
	return Tween
end

local function GetTransparencyProperty(object)
	if table.find(Animations.Exclusions, object) then
		return nil
	end

	if object:IsA("TextButton") or object:IsA("TextLabel") or object:IsA("TextBox") then
		return { "TextTransparency" }
	elseif object:IsA("CanvasGroup") then
		return { "GroupTransparency" }
	elseif object:IsA("Frame") then
		return { "BackgroundTransparency" }
	elseif object:IsA("ScrollingFrame") then
		return { "ScrollBarImageTransparency" }
	elseif object:IsA("ImageLabel") or object:IsA("ImageButton") then
		return { "ImageTransparency", "BackgroundTransparency" }
	elseif object:IsA("UIStroke") then
		return { "Transparency" }
	end

	return nil
end

local function BuildPropertyTable(properties, type, object)
	if Animations.Expectations[type][object] then
		return Animations.Expectations[type][object]
	end

	local propTable = {}
	for _, prop in properties do
		propTable[prop] = type == "In" and 0 or 1
	end
	return propTable
end

local function ResolveTweenInfo(time: number?): TweenInfo
	if time then
		return TweenInfo.new(time, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	end

	return Animations.TweenInfo
end

function Animations.FadeOut(object, time)
	local tweenInfo = ResolveTweenInfo(time)
	local properties = GetTransparencyProperty(object)

	if not properties then
		return
	end

	Animations.Tween(object, tweenInfo, BuildPropertyTable(properties, "Out", object))

	if object:IsA("CanvasGroup") then
		return
	end

	for _, child in object:GetDescendants() do
		local prop = GetTransparencyProperty(child)
		if not prop then
			continue
		end

		Animations.Tween(child, tweenInfo, BuildPropertyTable(prop, "Out", child))
	end
end

function Animations.FadeIn(object, time)
	local tweenInfo = ResolveTweenInfo(time)
	local property = GetTransparencyProperty(object)

	if property then
		Animations.Tween(object, tweenInfo, BuildPropertyTable(property, "In", object))
	end

	if object:IsA("CanvasGroup") then
		return
	end

	for _, child in object:GetDescendants() do
		local prop = GetTransparencyProperty(child)
		if not prop then
			continue
		end

		Animations.Tween(child, tweenInfo, BuildPropertyTable(prop, "In", child))
	end
end

-- Returns the UIScale used by PopIn/PopOut, creating it on first use.
local function GetPopScale(object: GuiObject): UIScale
	local Scale = object:FindFirstChild("SpecterPopScale")
	if Scale and Scale:IsA("UIScale") then
		return Scale
	end

	local NewScale = Instance.new("UIScale")
	NewScale.Name = "SpecterPopScale"
	NewScale.Parent = object
	return NewScale
end

-- Each PopIn/PopOut bumps this counter, so a PopOut that finishes after a newer PopIn leaves the object alone.
local PopGenerations: { [Instance]: number } = setmetatable({}, { __mode = "k" }) :: any

local function NextPopGeneration(object: Instance): number
	local Generation = (PopGenerations[object] or 0) + 1
	PopGenerations[object] = Generation
	return Generation
end

-- Shows an object with a small springy scale-up.
function Animations.PopIn(object: GuiObject, fromScale: number?)
	NextPopGeneration(object)

	local Scale = GetPopScale(object)
	object.Visible = true

	if not Animations.Enabled then
		Scale.Scale = 1
		return
	end

	Scale.Scale = fromScale or 0.92
	Animations.Tween(Scale, Animations.Motion.Spring, { Scale = 1 })
end

-- Shrinks an object slightly, hides it, then runs onHidden (if given).
function Animations.PopOut(object: GuiObject, onHidden: (() -> ())?, toScale: number?)
	local Generation = NextPopGeneration(object)
	local Scale = GetPopScale(object)

	local function Finish()
		if PopGenerations[object] ~= Generation then
			return
		end

		object.Visible = false
		Scale.Scale = 1
		if onHidden then
			onHidden()
		end
	end

	if not Animations.Enabled then
		Finish()
		return
	end

	local Tween = Animations.Tween(Scale, Animations.Motion.Exit, { Scale = toScale or 0.92 })
	if Tween then
		Tween.Completed:Once(Finish)
	else
		Finish()
	end
end

function Animations.AddFadeExclusion(object)
	local prop = GetTransparencyProperty(object)
	if not prop then
		return
	end

	table.insert(Animations.Exclusions, object)
end

function Animations.AddFadeExclusions(objects)
	for _, object in objects do
		local prop = GetTransparencyProperty(object)
		if not prop then
			continue
		end

		table.insert(Animations.Exclusions, object)
	end
end

function Animations.SetFadeExpectation(type: "In" | "Out", object: GuiBase2d, properties: { [string]: any })
	if not Animations.Expectations[type] then
		return
	end

	Animations.Expectations[type][object] = properties
end

return Animations
