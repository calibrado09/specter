--[[
	Central colour palette for Specter.

	Every colour in the UI comes from here, so changing the look of the whole
	window means editing a single table. The active theme is read once at load
	time from the "Theme" setting; switching themes applies on the next run.
]]

local Theme = {}

local function rgb(r: number, g: number, b: number): Color3
	return Color3.fromRGB(r, g, b)
end

export type Palette = {
	Base: Color3, -- deepest layer: lists, inactive tabs, toasts
	Input: Color3, -- text boxes
	Mantle: Color3, -- side panels, modals
	Background: Color3, -- main window
	Hover: Color3, -- hovered dropdown displays
	SurfaceAlt: Color3, -- secondary cards
	Surface: Color3, -- buttons, active tabs, cards
	SurfaceActive: Color3, -- pressed / selected surfaces
	Stroke: Color3, -- 1px borders
	StrokeStrong: Color3, -- emphasised borders
	Text: Color3,
	Placeholder: Color3,
	Knob: Color3, -- toggle knob
	Accent: Color3, -- toggles on, highlights, the floating button border
	Danger: Color3, -- warnings and destructive states
}

Theme.Presets = {
	-- Cool, blue-tinted darks with a bright blue accent. The default.
	Azure = {
		Base = rgb(9, 10, 14),
		Input = rgb(12, 13, 18),
		Mantle = rgb(13, 14, 20),
		Background = rgb(16, 17, 24),
		Hover = rgb(22, 24, 33),
		SurfaceAlt = rgb(23, 25, 34),
		Surface = rgb(27, 29, 40),
		SurfaceActive = rgb(44, 49, 68),
		Stroke = rgb(36, 39, 53),
		StrokeStrong = rgb(68, 74, 98),
		Text = rgb(236, 239, 246),
		Placeholder = rgb(118, 125, 150),
		Knob = rgb(255, 255, 255),
		Accent = rgb(72, 124, 255),
		Danger = rgb(239, 68, 68),
	},

	-- Rich purple with a violet accent.
	Amethyst = {
		Base = rgb(10, 8, 16),
		Input = rgb(13, 11, 21),
		Mantle = rgb(15, 12, 24),
		Background = rgb(18, 15, 28),
		Hover = rgb(26, 21, 39),
		SurfaceAlt = rgb(27, 22, 41),
		Surface = rgb(32, 26, 48),
		SurfaceActive = rgb(54, 43, 80),
		Stroke = rgb(42, 35, 62),
		StrokeStrong = rgb(80, 66, 115),
		Text = rgb(240, 236, 250),
		Placeholder = rgb(130, 118, 160),
		Knob = rgb(255, 255, 255),
		Accent = rgb(167, 119, 255),
		Danger = rgb(244, 63, 94),
	},

	-- Warm neutral darks with a rose accent.
	Rose = {
		Base = rgb(14, 10, 11),
		Input = rgb(18, 13, 15),
		Mantle = rgb(20, 15, 17),
		Background = rgb(24, 18, 20),
		Hover = rgb(33, 25, 28),
		SurfaceAlt = rgb(34, 26, 29),
		Surface = rgb(40, 30, 34),
		SurfaceActive = rgb(66, 47, 54),
		Stroke = rgb(52, 39, 44),
		StrokeStrong = rgb(96, 72, 80),
		Text = rgb(248, 238, 241),
		Placeholder = rgb(160, 128, 138),
		Knob = rgb(255, 255, 255),
		Accent = rgb(251, 113, 133),
		Danger = rgb(239, 68, 68),
	},

	-- The original Cobalt look, kept for anyone who prefers it.
	Classic = {
		-- (this preset intentionally keeps the upstream Cobalt colours)
		Base = rgb(0, 0, 0),
		Input = rgb(5, 5, 5),
		Mantle = rgb(10, 10, 10),
		Background = rgb(15, 15, 15),
		Hover = rgb(12, 12, 12),
		SurfaceAlt = rgb(20, 20, 20),
		Surface = rgb(25, 25, 25),
		SurfaceActive = rgb(50, 50, 50),
		Stroke = rgb(25, 25, 25),
		StrokeStrong = rgb(75, 75, 75),
		Text = rgb(255, 255, 255),
		Placeholder = rgb(128, 128, 128),
		Knob = rgb(255, 255, 255),
		Accent = rgb(52, 199, 89),
		Danger = rgb(245, 60, 54),
	},
}

-- Icons shown next to each preset in the settings dropdown (lucide names).
Theme.PresetIcons = {
	Azure = "droplet",
	Amethyst = "gem",
	Rose = "flower",
	Classic = "history",
}

Theme.DefaultName = "Azure"

local SavedName = wax.shared.SaveManager and wax.shared.SaveManager:GetState("Theme", Theme.DefaultName)
	or Theme.DefaultName

if typeof(SavedName) ~= "string" or not Theme.Presets[SavedName] then
	SavedName = Theme.DefaultName
end

Theme.Name = SavedName

-- Expose the active palette's colours directly on the module (Theme.Surface, Theme.Accent, ...).
for Key, Value in Theme.Presets[SavedName] do
	Theme[Key] = Value
end

return Theme
