-- uda | uda 2.1.0 (MM2) - needs uda_lib.lua (uda-mobile-4) hosted on GitHub: set LIB_URL in the "uda 2.0 UI" section
-- 2.1.0: Home page, library dropdowns, compact phone menu, TP-shot Bullet TP / Silent Aim / Auto Shoot, stronger Anti Fling

local function safePrint(msg)
	pcall(function()
		print(tostring(msg))
	end)
end

local function safeWarn(msg)
	pcall(function()
		warn(tostring(msg))
	end)
end

safePrint("[uda] Starting uda 2.1.0... build 2.1.0-aim")

local Players           = game:GetService("Players")
local RunService        = game:GetService("RunService")
local TweenService      = game:GetService("TweenService")
local UserInputService  = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService       = game:GetService("HttpService")
local Lighting          = game:GetService("Lighting")
local VirtualUser       = game:GetService("VirtualUser")
local TeleportService   = game:GetService("TeleportService")

local function getEnv()
	local ok, g = pcall(function()
		return (type(getgenv) == "function") and getgenv() or nil
	end)
	if ok and type(g) == "table" then
		return g
	end
	return _G
end

local env = getEnv()
if env._UDA_INSTANCE == true then
	safeWarn("[uda] Already running: the second execution was ignored. Use Unload uda in Settings > Config first.")
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", { Title = "uda", Text = "Already running", Duration = 3 })
	end)
	return
end
env._UDA_INSTANCE = true
env.udaProfiles = env.udaProfiles or { Profiles = {} }

local RUN_TOKEN = {}
env._UDA_RUN_TOKEN = RUN_TOKEN

local function isCurrentRun()
	return env._UDA_RUN_TOKEN == RUN_TOKEN
end

local function waitForLocalPlayer()
	if Players.LocalPlayer then
		return Players.LocalPlayer
	end
	local t0 = os.clock()
	while not Players.LocalPlayer and (os.clock() - t0) < 12 do
		task.wait(0.05)
	end
	return Players.LocalPlayer
end

local LocalPlayer = waitForLocalPlayer()

local hook_meta     = (type(hookmetamethod) == "function") and hookmetamethod or nil
local get_nc_method = (type(getnamecallmethod) == "function") and getnamecallmethod or function() return "" end
local check_caller  = (type(checkcaller) == "function") and checkcaller or function() return false end
local new_cclosure  = (type(newcclosure) == "function") and newcclosure or function(fn) return fn end
local fire_touch    = (type(firetouchinterest) == "function") and firetouchinterest or nil
local set_clipboard = (type(setclipboard) == "function") and setclipboard
	or (type(toclipboard) == "function") and toclipboard
	or nil

if type(table.clear) ~= "function" then
	function table.clear(t)
		for k in pairs(t) do
			t[k] = nil
		end
	end
end

if type(table.find) ~= "function" then
	function table.find(t, val)
		for i, v in ipairs(t) do
			if v == val then
				return i
			end
		end
		return nil
	end
end

local function canParentScreenGui(container)
	if typeof(container) ~= "Instance" then
		return false
	end
	local ok = pcall(function()
		local probe = Instance.new("ScreenGui")
		probe.Name = "_UdaProbe"
		probe.Parent = container
		probe:Destroy()
	end)
	return ok
end

local function getSafeGuiParent()
	if LocalPlayer then
		local okPg, pg = pcall(function()
			return LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 6)
		end)
		if okPg and canParentScreenGui(pg) then
			return pg
		end
	end

	local okCore, core = pcall(function()
		return game:GetService("CoreGui")
	end)
	if okCore and canParentScreenGui(core) then
		return core
	end

	local g = getEnv()
	local huiFn = (type(gethui) == "function" and gethui)
		or (type(g.gethui) == "function" and g.gethui)
		or nil
	if huiFn then
		local ok, hui = pcall(huiFn)
		if ok and canParentScreenGui(hui) then
			return hui
		end
	end

	return workspace
end

local function collectGuiContainers()
	local containers = {}
	local function addContainer(c)
		if typeof(c) == "Instance" and canParentScreenGui(c) and not table.find(containers, c) then
			table.insert(containers, c)
		end
	end

	addContainer(getSafeGuiParent())
	pcall(function()
		if type(gethui) == "function" then
			addContainer(gethui())
		end
	end)
	pcall(function()
		addContainer(game:GetService("CoreGui"))
	end)
	if LocalPlayer then
		pcall(function()
			local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
			if pg then addContainer(pg) end
		end)
	end

	return containers
end

local function cleanupStaleExtras()
	local staleNames = {
		"UdaToggle",
		"UdaFallbackBanner",
		"UdaFallbackWindowGui",
		"UdaHostGui",
		"_UdaMapVoteNotif",
		"_RoleNotif",
		"_UdaEspOverlay",
		"_UdaAimOverlay",
		"_UdaDropdownGui",
		"_UdaAuraCircleFolder",
		"_UdaStealthFloor",
		"_UdaGroundFog",
	}
	for _, c in ipairs(collectGuiContainers()) do
		for _, name in ipairs(staleNames) do
			pcall(function()
				local old = c:FindFirstChild(name)
				if old then old:Destroy() end
			end)
		end
	end
end
cleanupStaleExtras()

local function safeHttpGet(url)
	local candidates = {}
	if type(request) == "function" then
		table.insert(candidates, function()
			local res = request({ Url = url, Method = "GET" })
			if type(res) == "table" then
				return res.Body or res.body or res.Content
			elseif type(res) == "string" then
				return res
			end
			return nil
		end)
	end
	if type(http) == "table" and type(http.request) == "function" then
		table.insert(candidates, function()
			local res = http.request({ Url = url, Method = "GET" })
			if type(res) == "table" then
				return res.Body or res.body or res.Content
			elseif type(res) == "string" then
				return res
			end
			return nil
		end)
	end
	if type(http_request) == "function" then
		table.insert(candidates, function()
			local res = http_request({ Url = url, Method = "GET" })
			if type(res) == "table" then
				return res.Body or res.body or res.Content
			elseif type(res) == "string" then
				return res
			end
			return nil
		end)
	end
	pcall(function()
		if type(game.HttpGet) == "function" then
			table.insert(candidates, function() return game:HttpGet(url) end)
		end
	end)
	pcall(function()
		if type(game.HttpGetAsync) == "function" then
			table.insert(candidates, function() return game:HttpGetAsync(url) end)
		end
	end)
	for _, fn in ipairs(candidates) do
		local ok, body = pcall(fn)
		if ok and type(body) == "string" and #body > 0 then
			return body
		end
	end
	return nil
end

-- MM2 & Suite State
local Murderer, Sheriff = nil, nil
local Fetch
local roles = {}
local highlightedPlayers = {}
local currentTween = nil
local invis_on = false
local coinCooldowns = setmetatable({}, { __mode = "k" })
local selectedTarget = nil

local config = {
	-- Farm & Combat
	farmMode            = "Nearest + XP Farm",
	farmSpeed           = 26,
	murdererSafeRadius  = 35,
	stealthAutoFarm     = false,
	auraDistance        = 20,
	knifeLead           = 0.04,
	knifeWallCheck      = true,
	knifeMobileAuto     = false,
	knifeFovOnly        = true,
	knifeOriginAlign    = true,
	knifeSpeed          = 0,
	espRoleStep         = 6,
	voteWindow          = 16,
	silentAimFovOnly    = true,
	silentAimWallCheck  = false,
	silentAimLead       = 0.14,
	silentAimPingComp   = true,
	silentAimWallbang   = true,
	silentAimHitChance  = 100,
	silentAimBlockOthers = false,
	silentAimTapShoot   = true,
	silentAimHitHalfWidth = 1.5, -- studs; uncalibrated guess of the torso hit tolerance used by the lateral hedge
	silentAimSweep      = true,  -- close/moving/jumping targets: shot is laid along his path when the line of sight is clear
	silentAimMode       = "Guaranteed", -- Guaranteed = shot built like the Blatant shooter | Hybrid | Gun Origin
	autoShootMode       = "Guaranteed", -- Guaranteed | Gun Origin
	autoShootWallCheck  = true,         -- Auto Shoot only fires with a clear line of sight
	silentAimBehind     = true,         -- murderer within 30 studs counts even when he is behind you
	tpShotMaxLead       = 8,            -- studs; sanity cap on how far ahead of his torso a TP shot may aim (uncalibrated)
	silentAimSweepDist  = 15,    -- studs; farther targets use the plain gun-origin shot (the shot start is only moved near him for close targets)
	fovEnabled          = false,
	fovRadius           = 150,
	fovStyle            = "Pulse Ring",
	fovMaterial         = "Solid",
	fovThickness        = 1.8,
	fovSpinSpeed        = 2.6,
	fovCenterLock       = true,
	cursorEnabled       = false,
	cursorStyle         = "Israel Star",
	cursorSpinSpeed     = 3.4,
	cursorSize          = 38,

	-- Troll & Movement
	walkSpeedVal        = 16,
	jumpPowerVal        = 50,
	orbitRadius         = 10,
	orbitSpeed          = 4.5,
	flingPower          = 950,
	selectedEmote       = "dab",
	selectedToy         = "PrankBomb",
	autoSaveEnabled     = false,

	-- Visuals & Role ESP
	espBox              = false,
	espSkeleton         = false,
	espSkeletonThickness= 4.0,
	espSkeletonCurve    = 4,
	espSkeletonTransp   = 0.0,
	espTracers          = false,
	espTracerOrigin     = "From On Top",
	espGun              = false,
	espXray             = false,
	espName             = true,
	espDistance         = true,
	espRole             = true,
	playerChams         = false,
	coinESP             = false,
	coinEspClosest      = true,
	coinEspVisible      = true,
	coinEspCount        = 8,
	coinEspDistance     = 150,
	trailEnabled        = false,
	bloomEnabled        = false,
	bloomIntensity      = 1.1,
	bloomSize           = 24,
	bloomThreshold      = 0.9,
	atmoEnabled         = false,
	atmoDensity         = 0.35,
	atmoOffset          = 0.25,
	sunRaysEnabled      = false,
	sunRaysIntensity    = 0.25,
	sunRaysSpread       = 0.5,
	blurEnabled         = false,
	blurSize            = 10,
	dofEnabled          = false,
	dofFocusDistance    = 25,
	dofInFocusRadius    = 15,
	dofFarIntensity     = 0.6,
	groundFogEnabled    = false,
	groundFogDensity    = 0.45,
	groundFogHeight     = 8,

	-- Lighting Presets & Sliders
	lightingPreset      = "Clear Atmosphere",
	lightBrightness     = 2.2,
	lightExposure       = 0.1,
	lightClockTime      = 14.0,
	lightFogEnd         = 1200,
	lightSaturation     = 0.05,
	lightContrast       = 0.05,
	lightAtmoDensity    = 0.25,

	-- Optimizer & Server
	optTextures         = false,
	optParticles        = false,
	optShadows          = false,
	optLowQuality       = false,
	optFpsTarget        = 9999,
	optFpsCapEnabled    = false,
}

local SETTINGS_FILE = "uda_mm2_settings_v109.json"
local settingsSnapshotProvider = nil
local startupFlags = nil
local applyingConfig = false

local function saveSettings()
	pcall(function()
		local writeFile = writefile
			or (syn and syn.write_file)
			or (filesystem and filesystem.writefile)
		if type(writeFile) ~= "function" then return end
		local data = {}
		for k, v in pairs(config) do
			data[k] = v
		end
		if settingsSnapshotProvider then
			local okSnap, snap = pcall(settingsSnapshotProvider)
			if okSnap and type(snap) == "table" then
				data.__flags = snap
			end
		end
		writeFile(SETTINGS_FILE, HttpService:JSONEncode(data))
	end)
end

local autoSaveToken = 0
local function autoSave()
	if not config.autoSaveEnabled or applyingConfig then return end
	autoSaveToken = autoSaveToken + 1
	local myToken = autoSaveToken
	task.delay(0.6, function()
		if myToken == autoSaveToken and config.autoSaveEnabled and not applyingConfig and isCurrentRun() then
			saveSettings()
		end
	end)
end

local function loadSettings()
	pcall(function()
		local readFile = readfile
			or (syn and syn.read_file)
			or (filesystem and filesystem.readfile)
		if type(readFile) ~= "function" then return end
		local ok, raw = pcall(readFile, SETTINGS_FILE)
		if not ok or type(raw) ~= "string" or raw == "" then return end
		local ok2, data = pcall(function()
			return HttpService:JSONDecode(raw)
		end)
		if not ok2 or type(data) ~= "table" then return end
		for k, v in pairs(data) do
			if config[k] ~= nil and type(config[k]) == type(v) then
				config[k] = v
			end
		end
		if data.autoSaveEnabled == true and type(data.__flags) == "table" then
			startupFlags = data.__flags
		end
	end)
end
loadSettings()
if config.cursorStyle == "Hakenkreuz" then config.cursorStyle = "Spin Cross" end

local state = {
	autoFarm         = false,
	autoGrabGun      = false,
	dodgeKnife       = false,
	autoEndRound     = false,
	killAura         = false,
	killAuraCircle   = false,
	autoKillAll      = false,
	silentAim        = false,
	bulletTp         = false,
	knifeAimbot      = false,
	knifeTp          = false,
	killMurderer     = false,
	autoShootMurd    = false,
	faceThreat       = false,
	resolverEnabled  = false,
	flingTarget      = false,
	touchFling       = false,
	clickFling       = false,
	orbitTarget      = false,
	bombTarget       = false,
	spectateTarget   = false,
	loopGoToTarget   = false,
	fakeKorblox      = false,
	fakeHeadless     = false,
	roleNotif        = false,
	mapVoteNotif     = false,
	autoVotePad      = false,
	renderOffFocus   = false,
	autoEmote        = false,
	autoToy          = false,
	walkSpeed        = false,
	jumpPower        = false,
	noclip           = false,
	infiniteJump     = false,
	rcActive         = false,
	antiFling        = false,
	antiAfk          = false,
	antiScam         = false,
}

local ijConnection         = nil
local focusLostConn        = nil
local focusGainedConn      = nil
local silentAimHooked      = false
local antiAfkIdledConn     = nil
local clickFlingConn       = nil
local lastNotifiedRole     = nil
local mapVoteNotifGui      = nil
local mapVoteNotifLabel    = nil
local mapVoteHideTask      = nil

local function safeChar()
	return LocalPlayer and LocalPlayer.Character
end

local function safeHRP()
	local c = safeChar()
	return c and c:FindFirstChild("HumanoidRootPart")
end

local function safeHum()
	local c = safeChar()
	return c and c:FindFirstChildOfClass("Humanoid")
end

local function getSelectedPlayer()
	if not selectedTarget or selectedTarget == "None" then return nil end
	local plr = Players:FindFirstChild(selectedTarget)
	if plr and plr ~= LocalPlayer then
		return plr
	end
	return nil
end

local function IsAlive(Player, rolesTable)
	if not Player then return false end
	local char = Player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not char or not hum or hum.Health <= 0 then return false end
	local role = rolesTable and rolesTable[Player.Name]
	if not role then
		return char:FindFirstChild("HumanoidRootPart") ~= nil
	end
	if not role.Killed and not role.Dead then return true end
	if char:FindFirstChild("HumanoidCloned") then return true end
	return false
end

local function isAutoFarmLoopActive()
	return state.autoFarm or config.stealthAutoFarm
end

-- Pre-round & live role resolver: checks GetPlayerData, player attributes/values, Murderer/Sheriff vars, and tools
local function resolveLiveOrPreRoundRole(plr)
	if not plr then return nil end

	-- 1. Check GetPlayerData table (even if Killed/Dead flags are unset before round start)
	local rData = roles and roles[plr.Name]
	if type(rData) == "table" and type(rData.Role) == "string" and rData.Role ~= "" then
		local rl = string.lower(rData.Role)
		if rl == "murderer" or rl == "murd" then
			return "Murderer"
		elseif rl == "sheriff" or rl == "hero" then
			return rData.Role
		elseif rl == "innocent" then
			return "Innocent"
		end
	end

	-- 2. Check Player attributes or StringValues (MM2 sets Role attributes/values before weapons spawn)
	local attrRole = plr:GetAttribute("Role") or plr:GetAttribute("Team") or plr:GetAttribute("GameRole")
	if type(attrRole) == "string" and attrRole ~= "" then
		local rl = string.lower(attrRole)
		if rl:find("murd", 1, true) then return "Murderer" end
		if rl:find("sheriff", 1, true) or rl:find("hero", 1, true) then return "Sheriff" end
		if rl:find("inno", 1, true) then return "Innocent" end
	end
	for _, child in ipairs(plr:GetChildren()) do
		if child:IsA("StringValue") then
			local n = string.lower(child.Name)
			local v = string.lower(child.Value)
			if n == "role" or n == "gamerole" or n == "team" then
				if v:find("murd", 1, true) then return "Murderer" end
				if v:find("sheriff", 1, true) or v:find("hero", 1, true) then return "Sheriff" end
				if v:find("inno", 1, true) then return "Innocent" end
			end
		end
	end

	-- 3. Check global Murderer / Sheriff variables
	if plr.Name == Murderer then
		return "Murderer"
	elseif plr.Name == Sheriff then
		return "Sheriff"
	end

	-- 4. Check tools in Character or Backpack
	local char = plr.Character
	local bp = plr:FindFirstChildOfClass("Backpack")
	local function hasToolNamed(substr)
		substr = string.lower(substr)
		if char then
			for _, item in ipairs(char:GetChildren()) do
				if item:IsA("Tool") and string.find(string.lower(item.Name), substr, 1, true) then
					return true
				end
			end
		end
		if bp then
			for _, item in ipairs(bp:GetChildren()) do
				if item:IsA("Tool") and string.find(string.lower(item.Name), substr, 1, true) then
					return true
				end
			end
		end
		return false
	end

	if hasToolNamed("knife") then
		return "Murderer"
	elseif hasToolNamed("gun") or hasToolNamed("revolver") or hasToolNamed("pistol") then
		return "Sheriff"
	end

	return nil
end

local function getPlayerRoleLabel(plr)
	local resolved = resolveLiveOrPreRoundRole(plr)
	if resolved == "Murderer" then
		return "Murderer", Color3.fromRGB(255, 65, 65)
	elseif resolved == "Sheriff" or resolved == "Hero" then
		return resolved, Color3.fromRGB(80, 165, 255)
	end
	return "Innocent", Color3.fromRGB(76, 225, 134)
end

-- Reusable RaycastParams to prevent per-frame table/instance GC stutters
local sharedLosParams = RaycastParams.new()
sharedLosParams.FilterType = Enum.RaycastFilterType.Exclude
local sharedLosIgnore = {}

local function hasLineOfSight(originPos, targetPos, ignoreCharacter)
	if not originPos or not targetPos then return true end
	table.clear(sharedLosIgnore)
	if LocalPlayer and LocalPlayer.Character then
		table.insert(sharedLosIgnore, LocalPlayer.Character)
	end
	if ignoreCharacter then
		table.insert(sharedLosIgnore, ignoreCharacter)
	end
	local cam = workspace.CurrentCamera
	if cam then
		table.insert(sharedLosIgnore, cam)
	end
	sharedLosParams.FilterDescendantsInstances = sharedLosIgnore

	local dir = targetPos - originPos
	if dir.Magnitude <= 0.1 then return true end

	for _ = 1, 6 do
		local hit = workspace:Raycast(originPos, dir, sharedLosParams)
		if not hit then return true end
		local inst = hit.Instance
		if inst and inst:IsA("BasePart") and inst.CanCollide and inst.Transparency < 0.95 then
			return false
		end
		table.insert(sharedLosIgnore, inst)
		sharedLosParams.FilterDescendantsInstances = sharedLosIgnore
	end
	return true
end

local Ux = { roleCache = {}, skelToken = 0, espDrawn = false, ROLE_STEP = 6, ROLE_MAX = 12, dropdownGui = nil }

local udaConns = {}
for _, c in ipairs(env._UDA_CONNS or {}) do pcall(function() c:Disconnect() end) end
env._UDA_CONNS = udaConns
function Ux.track(c)
	table.insert(udaConns, c)
	return c
end
Ux.origCollide = setmetatable({}, { __mode = "k" })
function Ux.getRole(plr)
	local now = os.clock()
	local c = Ux.roleCache[plr]
	if c and (now - c.t) < 0.2 then
		return c.text, c.color
	end
	local text, color = getPlayerRoleLabel(plr)
	Ux.roleCache[plr] = { t = now, text = text, color = color }
	return text, color
end

function Ux.getGunDrop()
	local gd = Ux.gunDropCache
	if gd and gd.Parent then return gd end
	local now = os.clock()
	if now - (Ux.gunDropCheckAt or 0) < 0.8 then return nil end
	Ux.gunDropCheckAt = now
	local found = workspace:FindFirstChild("GunDrop", true)
	if found and found:IsA("BasePart") then
		Ux.gunDropCache = found
		return found
	end
	Ux.gunDropCache = nil
	return nil
end

-- Ping-compensated Resolver & Prediction Target Helper
local function getNetworkRttSeconds()
	local pingSec = 0.08
	pcall(function()
		if LocalPlayer and type(LocalPlayer.GetNetworkPing) == "function" then
			local p = LocalPlayer:GetNetworkPing()
			if type(p) == "number" and p > 0 and p < 2 then
				pingSec = p * 2.0
			end
		end
	end)
	return pingSec
end

local function resolveTargetPosition(plr, leadSeconds, includePingComp)
	if not plr or not plr.Character then return nil, nil end
	local char = plr.Character
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return nil, nil end
	local upper = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or hrp
	local hum = char:FindFirstChildOfClass("Humanoid")

	local basePos = upper.Position + Vector3.new(0, 0.25, 0)
	local userLead = tonumber(leadSeconds) or 0.14
	local pingLead = (includePingComp ~= false and config.silentAimPingComp) and math.clamp(getNetworkRttSeconds() * 0.55, 0, 0.45) or 0
	local totalLead = userLead + pingLead

	local vel = Ux.targetVelocity(hrp)
	local flatVel = Vector3.new(vel.X, 0, vel.Z)
	if flatVel.Magnitude < 1.2 and hum and hum.MoveDirection.Magnitude > 0.05 then
		local ws = (hum.WalkSpeed > 0) and hum.WalkSpeed or 16
		flatVel = hum.MoveDirection.Unit * ws
	end

	local vertOffset
	if hum and hum.FloorMaterial == Enum.Material.Air then
		-- Airborne: ballistic arc under the world's gravity.
		vertOffset = math.clamp(vel.Y * totalLead - 0.5 * workspace.Gravity * totalLead * totalLead, -7, 7)
	else
		vertOffset = math.clamp(vel.Y, -28, 28) * 0.35 * math.min(totalLead, 0.18)
	end
	local predOffset = Vector3.new(flatVel.X * totalLead, vertOffset, flatVel.Z * totalLead)

	if not state.resolverEnabled and not config.silentAimPingComp then
		local moveVec = (hum and hum.MoveDirection or Vector3.zero) * 16 * userLead
		return basePos + moveVec, hrp
	end

	return basePos + predOffset, hrp
end

-- Unified Physics / Collision Coordinator
local physStepConn = nil
local charBaseParts = {}
local lastPhysChar = nil
local respawnSitGuardUntil = 0
local lastRestoreSweepAt = 0

local CORE_COLLIDE_PARTS = {
	UpperTorso = true,
	LowerTorso = true,
	Torso = true,
	HumanoidRootPart = true,
	Head = true,
}

local function clearRespawnSitState(hum)
	if not hum or not hum.Parent then return end
	if state.rcActive then return end
	pcall(function()
		if hum.Sit then hum.Sit = false end
		if hum.PlatformStand then hum.PlatformStand = false end
		if hum:GetState() == Enum.HumanoidStateType.Seated then
			hum:ChangeState(Enum.HumanoidStateType.GettingUp)
		end
	end)
end

local function refreshCharBaseParts(char)
	table.clear(charBaseParts)
	if not char then return end
	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") then
			table.insert(charBaseParts, part)
			if Ux.origCollide[part] == nil and not Ux.wasForced then
				Ux.origCollide[part] = CORE_COLLIDE_PARTS[part.Name] and true or part.CanCollide
			end
		end
	end
end

local function restoreNormalCharacterCollision(char)
	char = char or safeChar()
	if not char then return end
	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") then
			if CORE_COLLIDE_PARTS[part.Name] then
				part.CanCollide = true
			elseif Ux.origCollide[part] ~= nil then
				part.CanCollide = Ux.origCollide[part]
			end
		end
	end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if hum and hum.Health > 0 and not state.rcActive and not Ux.flyPlatformStood then
		pcall(function()
			hum.PlatformStand = false
			if hum:GetState() == Enum.HumanoidStateType.StrafingNoPhysics then
				hum:ChangeState(Enum.HumanoidStateType.Running)
			end
		end)
	end
end

local function ensurePhysicsCoordinator()
	if physStepConn then return end
	physStepConn = RunService.Stepped:Connect(function()
		if not isCurrentRun() then
			if physStepConn then physStepConn:Disconnect() physStepConn = nil end
			return
		end
		pcall(function()
			local char = LocalPlayer and LocalPlayer.Character
			if not char then
				lastPhysChar = nil
				table.clear(charBaseParts)
				return
			end
			local nowC = os.clock()
			if char ~= lastPhysChar then
				lastPhysChar = char
				Ux.wasForced = false
				Ux.partsRefreshAt = nowC
				refreshCharBaseParts(char)
				if not state.noclip then
					restoreNormalCharacterCollision(char)
				end
			elseif nowC - (Ux.partsRefreshAt or 0) > 6.0 then
				Ux.partsRefreshAt = nowC
				refreshCharBaseParts(char)
			end

			local hum = char:FindFirstChildOfClass("Humanoid")
			if hum and hum.Health > 0 and not state.rcActive then
				if os.clock() < respawnSitGuardUntil or hum.Sit or hum:GetState() == Enum.HumanoidStateType.Seated then
					clearRespawnSitState(hum)
				end
			end

			local alive = IsAlive(LocalPlayer, roles)
			local forceNoCollide = (state.noclip == true)
				or (Ux.flingActive == true)
				or (state.rcActive == true)
				or (isAutoFarmLoopActive() and alive and nowC < (Ux.farmActiveUntil or 0))

			if forceNoCollide then
				for i = #charBaseParts, 1, -1 do
					local part = charBaseParts[i]
					if not part or not part.Parent then
						table.remove(charBaseParts, i)
					elseif part.CanCollide then
						part.CanCollide = false
					end
				end
			else
				if Ux.wasForced then
					restoreNormalCharacterCollision(char)
				elseif nowC - lastRestoreSweepAt > 0.2 then
					lastRestoreSweepAt = nowC
					for i = #charBaseParts, 1, -1 do
						local part = charBaseParts[i]
						if not part or not part.Parent then
							table.remove(charBaseParts, i)
						elseif CORE_COLLIDE_PARTS[part.Name] and not part.CanCollide then
							part.CanCollide = true
						end
					end
				end
			end
			Ux.wasForced = forceNoCollide

		end)
	end)
end
ensurePhysicsCoordinator()

-- ===== Anti Fling =====
-- 1) every physics step, every part of every other player stops colliding with you (the Vertex / Infinite Yield
--    method, but cached per character instead of GetDescendants each frame)
-- 2) velocity guard: if you suddenly get a huge velocity, it is zeroed and you are put back where you stood
-- Both pause while one of your own fling / fly / spin / noclip / farm features is running on purpose.
Ux.af = { parts = setmetatable({}, { __mode = "k" }), stepConn = nil, beatConn = nil, lastSafe = nil }

function Ux.afTrack(char)
	local entry = Ux.af.parts[char]
	if entry then return entry.list end
	entry = { list = {} }
	for _, d in ipairs(char:GetDescendants()) do
		if d:IsA("BasePart") then table.insert(entry.list, d) end
	end
	entry.conn = char.DescendantAdded:Connect(function(d)
		if d:IsA("BasePart") then table.insert(entry.list, d) end
	end)
	Ux.af.parts[char] = entry
	return entry.list
end

function Ux.afOwnMotion()
	return Ux.flingActive == true or state.touchFling or state.flingTarget or state.clickFling
		or state.noclip or state.rcActive or state.autoFarm or config.stealthAutoFarm
		or Ux.flyOn == true or Ux.spinOn == true
end

function Ux.afStep()
	if Ux.flingActive == true or state.touchFling or state.flingTarget or state.clickFling then return end
	for _, plr in ipairs(Players:GetPlayers()) do
		local char = plr ~= LocalPlayer and plr.Character
		if char then
			local list = Ux.afTrack(char)
			for i = #list, 1, -1 do
				local part = list[i]
				if part.Parent then
					if part.CanCollide then part.CanCollide = false end
				else
					table.remove(list, i)
				end
			end
			local root = char:FindFirstChild("HumanoidRootPart")
			if root and root.AssemblyAngularVelocity.Magnitude > 60 then
				root.AssemblyAngularVelocity = Vector3.zero
			end
		end
	end
end

function Ux.afGuard()
	local hrp, hum = safeHRP(), safeHum()
	if not hrp or not hum or hum.Health <= 0 then
		Ux.af.lastSafe = nil
		return
	end
	if Ux.afOwnMotion() then
		Ux.af.lastSafe = hrp.CFrame
		return
	end
	local lv, av = hrp.AssemblyLinearVelocity, hrp.AssemblyAngularVelocity
	local horizontal = Vector3.new(lv.X, 0, lv.Z).Magnitude
	local hLimit = math.max(120, (hum.WalkSpeed or 16) * 3)
	local upLimit = math.max(120, (hum.JumpPower or 50) * 1.6)
	if horizontal > hLimit or lv.Y > upLimit or av.Magnitude > 45 then
		hrp.AssemblyLinearVelocity = Vector3.zero
		hrp.AssemblyAngularVelocity = Vector3.zero
		local safe = Ux.af.lastSafe
		if safe and (hrp.Position - safe.Position).Magnitude > 8 then
			hrp.CFrame = safe
		end
		return
	end
	Ux.af.lastSafe = hrp.CFrame
end

function Ux.setAntiFling(on)
	local af = Ux.af
	if af.stepConn then af.stepConn:Disconnect() af.stepConn = nil end
	if af.beatConn then af.beatConn:Disconnect() af.beatConn = nil end
	af.lastSafe = nil
	if on then
		af.stepConn = Ux.track(RunService.Stepped:Connect(function()
			if isCurrentRun() then pcall(Ux.afStep) end
		end))
		af.beatConn = Ux.track(RunService.Heartbeat:Connect(function()
			if isCurrentRun() then pcall(Ux.afGuard) end
		end))
	end
end

-- WalkFling
Ux.flingActive = false
Ux.flingToken = 0
local walkFlingActive = false

local function stopWalkFling()
	local wasActive = walkFlingActive
	walkFlingActive = false
	Ux.flingActive = false
	Ux.flingToken = Ux.flingToken + 1
	if wasActive then
		pcall(function()
			local hrp = safeHRP()
			if hrp then
				hrp.AssemblyLinearVelocity = Vector3.zero
				hrp.AssemblyAngularVelocity = Vector3.zero
			end
			restoreNormalCharacterCollision()
		end)
	end
end

local function startWalkFling()
	stopWalkFling()
	walkFlingActive = true
	Ux.flingActive = true
	local myToken = Ux.flingToken
	task.spawn(function()
		local movel = 0.1
		while walkFlingActive and Ux.flingToken == myToken and isCurrentRun() do
			RunService.Heartbeat:Wait()
			local root = safeHRP()
			if root and root.Parent then
				local vel = root.AssemblyLinearVelocity
				root.AssemblyLinearVelocity = vel * 10000 + Vector3.new(0, 10000, 0)
				RunService.RenderStepped:Wait()
				if root.Parent then root.AssemblyLinearVelocity = vel end
				RunService.Stepped:Wait()
				if root.Parent then
					root.AssemblyLinearVelocity = vel + Vector3.new(0, movel, 0)
					movel = movel * -1
				end
			end
		end
	end)
end

local function cancelActiveTween()
	pcall(function()
		if currentTween then
			currentTween:Cancel()
			currentTween = nil
		end
	end)
end

local _undergroundFloorPart = nil

local function destroyUndergroundFloor()
	if _undergroundFloorPart then
		pcall(function() _undergroundFloorPart:Destroy() end)
		_undergroundFloorPart = nil
	end
end

local function clearBodyVelocity()
	pcall(function()
		local hrp = safeHRP()
		if hrp then
			for _, child in ipairs(hrp:GetChildren()) do
				if child:IsA("BodyVelocity") or child:IsA("LinearVelocity") or child:IsA("BodyPosition") or child:IsA("BodyGyro") or child:IsA("BodyAngularVelocity") then
					child:Destroy()
				end
			end
		end
	end)
	destroyUndergroundFloor()
end

local function ghostChar(enable)
	pcall(function()
		local char = safeChar()
		if not char then return end
		for _, part in ipairs(char:GetDescendants()) do
			if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
				part.LocalTransparencyModifier = enable and 0.75 or 0
				if enable then
					part.CanCollide = false
				else
					if CORE_COLLIDE_PARTS[part.Name] then
						part.CanCollide = true
					elseif Ux.origCollide[part] ~= nil then
						part.CanCollide = Ux.origCollide[part]
					end
				end
			end
		end
	end)
end

local function unfreezeChar()
	pcall(function()
		local hrp = safeHRP()
		local hum = safeHum()
		if hrp then
			hrp.Anchored = false
			hrp.AssemblyLinearVelocity = Vector3.zero
			hrp.AssemblyAngularVelocity = Vector3.zero
		end
		if hum then hum.PlatformStand = false end
	end)
	destroyUndergroundFloor()
end

local function setCharacterAttributes(walkSpeed, jumpPower)
	pcall(function()
		local hum = safeHum()
		if not hum then return end
		if walkSpeed ~= nil then hum.WalkSpeed = walkSpeed end
		if jumpPower ~= nil then
			hum.UseJumpPower = true
			hum.JumpPower = jumpPower
		end
	end)
end

function Fetch(itemName)
	for _, plr in ipairs(Players:GetPlayers()) do
		local char = plr.Character
		local bp = plr:FindFirstChildOfClass("Backpack")
		if (char and char:FindFirstChild(itemName)) or (bp and bp:FindFirstChild(itemName)) then
			return plr.Name
		end
	end
	return nil
end

local function Equip(toolName)
	local char = safeChar()
	local bp = LocalPlayer and LocalPlayer:FindFirstChildOfClass("Backpack")
	local hum = safeHum()
	if not char or not hum then return nil end
	local equipped = char:FindFirstChild(toolName)
	if equipped and equipped:IsA("Tool") then
		return equipped
	end
	if bp then
		local tool = bp:FindFirstChild(toolName)
		if tool and tool:IsA("Tool") then
			pcall(function() hum:EquipTool(tool) end)
			return tool
		end
	end
	return nil
end

-- Map / Coin / Lobby Helpers
local _cachedMapModel = nil
local _cachedCoinContainer = nil
local _cachedSpawns = nil
local _lastMapCacheCheck = 0

local function isLobbyContainer(inst)
	if not inst then return false end
	local lower = string.lower(tostring(inst.Name))
	return string.find(lower, "lobby", 1, true) ~= nil
end

local function isExcludedTopLevel(inst)
	if not inst or not inst:IsA("Model") then return true end
	if Players:GetPlayerFromCharacter(inst) then return true end
	if isLobbyContainer(inst) then return true end
	local n = string.lower(tostring(inst.Name))
	if n == "petcontainer" or n == "debris" or n == "effects" then
		return true
	end
	return false
end

local function refreshMapContainers()
	local now = os.clock()
	if (now - _lastMapCacheCheck) < 2.2 then
		return
	end
	_lastMapCacheCheck = now
	if _cachedMapModel and _cachedMapModel.Parent == workspace
		and _cachedCoinContainer and _cachedCoinContainer.Parent then
		return
	end
	_cachedMapModel = nil
	_cachedCoinContainer = nil
	_cachedSpawns = nil

	local fallbackModel, fallbackSpawns = nil, nil
	for _, model in ipairs(workspace:GetChildren()) do
		if not isExcludedTopLevel(model) then
			local cc = model:FindFirstChild("CoinContainer") or model:FindFirstChild("CoinContainer", true)
			local sp = model:FindFirstChild("Spawns") or model:FindFirstChild("Spawns", true)
			if cc then
				_cachedMapModel = model
				_cachedCoinContainer = cc
				_cachedSpawns = sp
				return
			elseif sp and not fallbackModel then
				fallbackModel, fallbackSpawns = model, sp
			end
		end
	end
	if fallbackModel then
		_cachedMapModel = fallbackModel
		_cachedSpawns = fallbackSpawns
		return
	end

	for _, container in ipairs(workspace:GetChildren()) do
		if (container:IsA("Model") or container:IsA("Folder"))
			and not Players:GetPlayerFromCharacter(container)
			and not isLobbyContainer(container) then
			if not _cachedCoinContainer then _cachedCoinContainer = container:FindFirstChild("CoinContainer") end
			if not _cachedSpawns then _cachedSpawns = container:FindFirstChild("Spawns") end
			if _cachedCoinContainer or _cachedSpawns then
				_cachedMapModel = container
				return
			end
		end
	end
end

local function TargetModel(target)
	refreshMapContainers()
	if target == "CoinContainer" then return (_cachedCoinContainer and _cachedCoinContainer.Parent) and _cachedCoinContainer or nil end
	if target == "Spawns" then return (_cachedSpawns and _cachedSpawns.Parent) and _cachedSpawns or nil end
	if target == "Map" then return (_cachedMapModel and _cachedMapModel.Parent) and _cachedMapModel or nil end
	return nil
end

local function getPartOrModelCFrame(obj)
	if not obj or not obj.Parent then return nil end
	if obj:IsA("BasePart") then return obj.CFrame end
	if obj:IsA("Model") then
		if obj.PrimaryPart then return obj.PrimaryPart.CFrame end
		local part = obj:FindFirstChildWhichIsA("BasePart", true)
		if part then return part.CFrame end
	elseif obj:IsA("Attachment") then
		return obj.WorldCFrame
	end
	return nil
end

local function resolveLobbyDestination()
	for _, folder in ipairs(workspace:GetChildren()) do
		if (folder:IsA("Model") or folder:IsA("Folder")) and isLobbyContainer(folder) then
			for _, obj in ipairs(folder:GetDescendants()) do
				if obj:IsA("SpawnLocation") then
					return CFrame.new(obj.Position + Vector3.new(0, 4.5, 0))
				end
			end
			local fallbackPart = folder:FindFirstChild("Spawn", true)
				or folder:FindFirstChild("LobbySpawn", true)
				or folder:FindFirstChildWhichIsA("BasePart", true)
			if fallbackPart then
				local cf = getPartOrModelCFrame(fallbackPart)
				if cf then return cf * CFrame.new(0, 4.5, 0) end
			end
		end
	end
	for _, name in ipairs({ "Lobby", "LobbySpawn", "SpawnLocation" }) do
		local obj = workspace:FindFirstChild(name, true)
		if obj and obj:IsA("BasePart") then return obj.CFrame + Vector3.new(0, 3, 0) end
		if obj and obj:IsA("Model") then
			local prim = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true)
			if prim then return prim.CFrame + Vector3.new(0, 3, 0) end
		end
	end
	return CFrame.new(0, 10, 0)
end

local function resolveMapDestination()
	local spawns = TargetModel("Spawns")
	if spawns then
		local validSpawns = {}
		for _, sp in ipairs(spawns:GetDescendants()) do
			local cf = getPartOrModelCFrame(sp)
			if cf and cf.Position.Y > (workspace.FallenPartsDestroyHeight + 10) then
				table.insert(validSpawns, cf)
			end
		end
		if #validSpawns > 0 then
			return validSpawns[math.random(1, #validSpawns)] * CFrame.new(0, 4.5, 0)
		end
	end
	local mapModel = TargetModel("Map")
	if mapModel then
		local part = mapModel:FindFirstChildWhichIsA("BasePart", true)
		local cf = getPartOrModelCFrame(part)
		if cf then return cf * CFrame.new(0, 5, 0) end
	end
	return nil
end

local function directTeleport(cf)
	pcall(function()
		local char = safeChar()
		local hrp = safeHRP()
		local hum = safeHum()
		if hrp and typeof(cf) == "CFrame" then
			cancelActiveTween()
			if hum and hum.Sit then hum.Sit = false end
			if char and char.PrimaryPart then
				pcall(function() char:PivotTo(cf + Vector3.new(0, 2.5, 0)) end)
			end
			hrp.CFrame = cf + Vector3.new(0, 2.5, 0)
			hrp.AssemblyLinearVelocity = Vector3.zero
		end
	end)
end

local function isMurdererNear(pos, safeRadius)
	if not Murderer or Murderer == (LocalPlayer and LocalPlayer.Name) then
		return false
	end
	local murd = Players:FindFirstChild(Murderer)
	local mHRP = murd and murd.Character and murd.Character:FindFirstChild("HumanoidRootPart")
	if not mHRP then return false end
	return (mHRP.Position - pos).Magnitude < (safeRadius or config.murdererSafeRadius or 35)
end

local function collectCoinCandidates()
	local list = {}
	local container = TargetModel("CoinContainer")
	if not container then return list end
	for _, obj in ipairs(container:GetDescendants()) do
		if obj:IsA("BasePart") then
			local n = string.lower(obj.Name)
			if n:find("coin") or n:find("gem") or n:find("candy") or n:find("token") or n:find("beachball") or obj.Name == "Coin_Server" then
				if not coinCooldowns[obj] or (os.clock() - coinCooldowns[obj]) > 2.5 then
					table.insert(list, obj)
				end
			end
		end
	end
	return list
end

local autoFarmRunnerActive = false
Ux.STEALTH_UNDER = 4.5
Ux.STEALTH_TOUCH = 1.4

function Ux.pickFarmCoin(candidates, hrp)
	local safe = {}
	for _, c in ipairs(candidates) do
		if c.Parent and not isMurdererNear(c.Position, config.murdererSafeRadius) then
			table.insert(safe, c)
		end
	end
	if #safe == 0 then return nil end
	if config.farmMode == "Randomize" then
		return safe[math.random(1, #safe)]
	end
	local best, bestDist = nil, math.huge
	for _, c in ipairs(safe) do
		local d = (c.Position - hrp.Position).Magnitude
		if d < bestDist then best, bestDist = c, d end
	end
	return best
end

function Ux.touchCoin(coin, hrp)
	if fire_touch then
		pcall(function()
			fire_touch(coin, hrp, 0)
			fire_touch(coin, hrp, 1)
		end)
	end
end

local function ensureAutoFarmRunner()
	if autoFarmRunnerActive then return end
	autoFarmRunnerActive = true
	task.spawn(function()
		local wasStealth = false
		local lastSurface = nil
		while isCurrentRun() and isAutoFarmLoopActive() do
			local stealth = config.stealthAutoFarm == true
			local waitFor = 0.05
			pcall(function()
				local hrp, hum = safeHRP(), safeHum()
				if not hrp or not hum or hum.Health <= 0 then
					wasStealth = false
					waitFor = 0.5
					return
				end
				if wasStealth and not stealth then
					cancelActiveTween()
					hrp.Anchored = false
					if lastSurface then hrp.CFrame = CFrame.new(lastSurface + Vector3.new(0, 4, 0)) end
					ghostChar(false)
					destroyUndergroundFloor()
					wasStealth = false
				end
				local candidates = collectCoinCandidates()
				local chosen = (#candidates > 0) and Ux.pickFarmCoin(candidates, hrp) or nil
				if not chosen then
					waitFor = 0.4
					if wasStealth and os.clock() > (Ux.farmActiveUntil or 0) then
						cancelActiveTween()
						hrp.Anchored = false
						hrp.AssemblyLinearVelocity = Vector3.zero
						if lastSurface then hrp.CFrame = CFrame.new(lastSurface + Vector3.new(0, 4, 0)) end
						ghostChar(false)
						wasStealth = false
					end
					return
				end
				coinCooldowns[chosen] = os.clock()
				Ux.farmActiveUntil = os.clock() + 0.8
				local cpos = chosen.Position

				if stealth then
					wasStealth = true
					lastSurface = cpos
					cancelActiveTween()
					ghostChar(true)
					hrp.Anchored = true
					hrp.AssemblyLinearVelocity = Vector3.zero
					hrp.CFrame = CFrame.new(cpos - Vector3.new(0, Ux.STEALTH_UNDER, 0))
					task.wait(0.05)
					if not chosen.Parent then return end
					hrp.CFrame = CFrame.new(cpos - Vector3.new(0, Ux.STEALTH_TOUCH, 0))
					Ux.touchCoin(chosen, hrp)
					task.wait(0.07)
					hrp.CFrame = CFrame.new(cpos - Vector3.new(0, Ux.STEALTH_UNDER, 0))
					waitFor = 0.06
				else
					local targetCF = CFrame.new(cpos + Vector3.new(0, 1.5, 0))
					local dist = (targetCF.Position - hrp.Position).Magnitude
					local speed = math.max(12, tonumber(config.farmSpeed) or 26)
					local duration = math.clamp(dist / speed, 0.04, 2.5)
					cancelActiveTween()
					currentTween = TweenService:Create(hrp, TweenInfo.new(duration, Enum.EasingStyle.Linear), { CFrame = targetCF })
					currentTween:Play()
					currentTween.Completed:Wait()
					if chosen.Parent and (chosen.Position - hrp.Position).Magnitude <= 14 then
						Ux.touchCoin(chosen, hrp)
					end
				end
			end)
			task.wait(waitFor)
		end
		autoFarmRunnerActive = false
		cancelActiveTween()
		pcall(function()
			local hrp = safeHRP()
			if hrp and lastSurface and wasStealth then
				hrp.Anchored = false
				hrp.CFrame = CFrame.new(lastSurface + Vector3.new(0, 4, 0))
			end
		end)
		ghostChar(false)
		unfreezeChar()
		clearBodyVelocity()
		restoreNormalCharacterCollision()
	end)
end

-- Kill Aura Red Circle on Player's Feet
local auraCircleFolder = nil
local auraCircleParts = {}
local auraCircleConn = nil

local function clearAuraCircle()
	if auraCircleConn then auraCircleConn:Disconnect() auraCircleConn = nil end
	table.clear(auraCircleParts)
	if auraCircleFolder then
		pcall(function() auraCircleFolder:Destroy() end)
		auraCircleFolder = nil
	end
end

local function ensureAuraCircle()
	if auraCircleFolder and auraCircleFolder.Parent and #auraCircleParts > 0 then return end
	clearAuraCircle()
	auraCircleFolder = Instance.new("Folder")
	auraCircleFolder.Name = "_UdaAuraCircleFolder"
	Ux.auraLastPos = nil
	auraCircleFolder.Parent = workspace

	local segCount = 32
	for _ = 1, segCount do
		local seg = Instance.new("Part")
		seg.Name = "AuraRedArc"
		seg.Anchored = true
		seg.CanCollide = false
		seg.CanQuery = false
		seg.CanTouch = false
		seg.Material = Enum.Material.Neon
		seg.Color = Color3.fromRGB(255, 40, 40)
		seg.Transparency = 0.15
		seg.Size = Vector3.new(0.28, 0.12, 1)
		seg.Parent = auraCircleFolder
		table.insert(auraCircleParts, seg)
	end

	auraCircleConn = RunService.Heartbeat:Connect(function()
		if not isCurrentRun() or not state.killAuraCircle then
			clearAuraCircle()
			return
		end
		pcall(function()
			local char = safeChar()
			local hrp = safeHRP()
			if not char or not hrp then
				for _, p in ipairs(auraCircleParts) do p.Transparency = 1 end
				return
			end
			local hum = char:FindFirstChildOfClass("Humanoid")
			local hip = (hum and hum.HipHeight > 0 and hum.HipHeight) or 2.2
			local feetPos = Vector3.new(hrp.Position.X, hrp.Position.Y - hip - 0.85, hrp.Position.Z)
			local r = math.max(2, tonumber(config.auraDistance) or 20)
			local n = #auraCircleParts
			if Ux.auraLastPos and Ux.auraLastR == r and Ux.auraLastN == n and (feetPos - Ux.auraLastPos).Magnitude < 0.05 then return end
			Ux.auraLastPos, Ux.auraLastR, Ux.auraLastN = feetPos, r, n
			for i = 1, n do
				local a1 = ((i - 1) / n) * math.pi * 2
				local a2 = (i / n) * math.pi * 2
				local p1 = feetPos + Vector3.new(math.cos(a1) * r, 0, math.sin(a1) * r)
				local p2 = feetPos + Vector3.new(math.cos(a2) * r, 0, math.sin(a2) * r)
				local mid = (p1 + p2) * 0.5
				local len = math.max(0.2, (p2 - p1).Magnitude + 0.12)
				local seg = auraCircleParts[i]
				seg.Size = Vector3.new(0.28, 0.12, len)
				seg.CFrame = CFrame.lookAt(mid, p2)
				seg.Transparency = 0.15
			end
		end)
	end)
end

-- Role ESP
local espGui = Instance.new("ScreenGui")
espGui.Name = "_UdaEspOverlay"
espGui.ResetOnSpawn = false
espGui.IgnoreGuiInset = true
espGui.DisplayOrder = 95
espGui.Enabled = true
local _espGuiParent = (LocalPlayer and (LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 8))) or getSafeGuiParent()
espGui.Parent = _espGuiParent

local espPlayerEntries = {}
local espGunBillboard = nil
local xraySavedProps = {}

function Ux.setRoleLetters(entry, text, color)
	local letters = entry.roleLetters
	local step = math.clamp(tonumber(config.espRoleStep) or Ux.ROLE_STEP, 3, 12)
	if entry.roleTextCache ~= text or entry.roleStepCache ~= step then
		entry.roleTextCache = text
		entry.roleStepCache = step
		local chars = {}
		for _, code in utf8.codes(tostring(text or "")) do
			table.insert(chars, utf8.char(code))
		end
		local n = math.min(#chars, Ux.ROLE_MAX)
		for i = 1, Ux.ROLE_MAX do
			local lbl = letters[i]
			if i <= n then
				lbl.Text = chars[i]
				lbl.Position = UDim2.new(0.5, 0, 0.5, ((n + 1) / 2 - i) * step)
				lbl.Visible = true
			else
				lbl.Visible = false
			end
		end
	end
	if entry.roleColorCache ~= color then
		entry.roleColorCache = color
		for i = 1, Ux.ROLE_MAX do
			letters[i].TextColor3 = color
		end
	end
end

local function getOrCreateEspEntry(plr)
	if espPlayerEntries[plr] then return espPlayerEntries[plr] end
	local holder = Instance.new("Frame")
	holder.Name = "EspEntry_" .. plr.Name
	holder.BackgroundTransparency = 1
	holder.Size = UDim2.fromOffset(0, 0)
	holder.Visible = false
	holder.Parent = espGui

	local boxFrame = Instance.new("Frame")
	boxFrame.Name = "Box"
	boxFrame.BackgroundTransparency = 1
	boxFrame.Size = UDim2.fromScale(1, 1)
	boxFrame.Parent = holder

	local boxStroke = Instance.new("UIStroke")
	boxStroke.Thickness = 1.6
	boxStroke.Transparency = 0.1
	boxStroke.Parent = boxFrame

	local nameLabel = Instance.new("TextLabel")
	nameLabel.Name = "NameLabel"
	nameLabel.BackgroundTransparency = 1
	nameLabel.BorderSizePixel = 0
	nameLabel.AnchorPoint = Vector2.new(0.5, 1)
	nameLabel.Position = UDim2.new(0.5, 0, 0, -2)
	nameLabel.Size = UDim2.fromOffset(180, 13)
	nameLabel.Font = Enum.Font.GothamBold
	nameLabel.TextSize = 11
	nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	nameLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	nameLabel.TextStrokeTransparency = 0.2
	nameLabel.Parent = holder

	local distLabel = Instance.new("TextLabel")
	distLabel.Name = "DistanceLabel"
	distLabel.BackgroundTransparency = 1
	distLabel.BorderSizePixel = 0
	distLabel.AnchorPoint = Vector2.new(0.5, 0)
	distLabel.Position = UDim2.new(0.5, 0, 1, 1)
	distLabel.Size = UDim2.fromOffset(130, 12)
	distLabel.Font = Enum.Font.GothamMedium
	distLabel.TextSize = 10
	distLabel.TextColor3 = Color3.fromRGB(205, 215, 230)
	distLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	distLabel.TextStrokeTransparency = 0.25
	distLabel.Parent = holder

	local roleLabel = Instance.new("Frame")
	roleLabel.Name = "RoleLabel"
	roleLabel.BackgroundTransparency = 1
	roleLabel.BorderSizePixel = 0
	roleLabel.AnchorPoint = Vector2.new(1, 0.5)
	roleLabel.Position = UDim2.new(0, -2, 0.5, 0)
	roleLabel.Size = UDim2.fromOffset(12, 10)
	roleLabel.Parent = holder

	local roleLetters = {}
	for i = 1, Ux.ROLE_MAX do
		local lbl = Instance.new("TextLabel")
		lbl.Name = "Letter" .. i
		lbl.BackgroundTransparency = 1
		lbl.BorderSizePixel = 0
		lbl.AnchorPoint = Vector2.new(0.5, 0.5)
		lbl.Size = UDim2.fromOffset(12, 10)
		lbl.Font = Enum.Font.GothamBold
		lbl.TextSize = 8
		lbl.TextXAlignment = Enum.TextXAlignment.Center
		lbl.TextYAlignment = Enum.TextYAlignment.Center
		lbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
		lbl.TextStrokeTransparency = 0.15
		lbl.Visible = false
		lbl.Parent = roleLabel
		roleLetters[i] = lbl
	end

	local tracer = Instance.new("Frame")
	tracer.Name = "Tracer"
	tracer.BorderSizePixel = 0
	tracer.AnchorPoint = Vector2.new(0.5, 0.5)
	tracer.Visible = false
	tracer.Parent = espGui

	local entry = {
		holder = holder,
		boxFrame = boxFrame,
		boxStroke = boxStroke,
		nameLabel = nameLabel,
		distLabel = distLabel,
		roleLabel = roleLabel,
		roleLetters = roleLetters,
		roleTextCache = nil,
		roleColorCache = nil,
		tracer = tracer,
	}
	espPlayerEntries[plr] = entry
	return entry
end

local function removeEspEntry(plr)
	local e = espPlayerEntries[plr]
	if e then
		pcall(function()
			if e.holder then e.holder:Destroy() end
			if e.tracer then e.tracer:Destroy() end
		end)
		espPlayerEntries[plr] = nil
	end
end

-- Curved Skeleton ESP
local activeSkeletonCurves = {}
local skeletonHeartbeatConn = nil

local R15_CURVE_SPECS = {
	{ a = "Head",          b = "UpperTorso",    bend = Vector3.new(0, 0, 0.08) },
	{ a = "UpperTorso",    b = "LowerTorso",    bend = Vector3.new(0, 0, -0.07) },
	{ a = "LowerTorso",    b = "LeftUpperLeg",  bend = Vector3.new(-0.08, -0.03, 0.06) },
	{ a = "LowerTorso",    b = "RightUpperLeg", bend = Vector3.new(0.08, -0.03, 0.06) },
	{ a = "LeftUpperLeg",  b = "LeftLowerLeg",  bend = Vector3.new(0, 0, -0.11) },
	{ a = "RightUpperLeg", b = "RightLowerLeg", bend = Vector3.new(0, 0, -0.11) },
	{ a = "LeftLowerLeg",  b = "LeftFoot",      bend = Vector3.new(0, -0.02, 0.08) },
	{ a = "RightLowerLeg", b = "RightFoot",     bend = Vector3.new(0, -0.02, 0.08) },
	{ a = "UpperTorso",    b = "LeftUpperArm",  bend = Vector3.new(-0.10, 0.05, 0.05) },
	{ a = "UpperTorso",    b = "RightUpperArm", bend = Vector3.new(0.10, 0.05, 0.05) },
	{ a = "LeftUpperArm",  b = "LeftLowerArm",  bend = Vector3.new(-0.04, 0, 0.12) },
	{ a = "RightUpperArm", b = "RightLowerArm", bend = Vector3.new(0.04, 0, 0.12) },
	{ a = "LeftLowerArm",  b = "LeftHand",      bend = Vector3.new(0, 0, 0.06) },
	{ a = "RightLowerArm", b = "RightHand",     bend = Vector3.new(0, 0, 0.06) },
}

local R6_CURVE_SPECS = {
	{ a = "Head",  b = "Torso",     bend = Vector3.new(0, 0, 0.09) },
	{ a = "Torso", b = "Left Arm",  bend = Vector3.new(-0.14, 0.05, 0.10) },
	{ a = "Torso", b = "Right Arm", bend = Vector3.new(0.14, 0.05, 0.10) },
	{ a = "Torso", b = "Left Leg",  bend = Vector3.new(-0.09, -0.04, -0.08) },
	{ a = "Torso", b = "Right Leg", bend = Vector3.new(0.09, -0.04, -0.08) },
}

local function evalQuadraticBezier(p0, p1, p2, t)
	local inv = 1 - t
	return (inv * inv) * p0 + (2 * inv * t) * p1 + (t * t) * p2
end

local function clearAllSkeletons()
	if skeletonHeartbeatConn then
		skeletonHeartbeatConn._active = false
		skeletonHeartbeatConn = nil
	end
	table.clear(activeSkeletonCurves)
	for _, player in ipairs(Players:GetPlayers()) do
		if player.Character then
			local f = player.Character:FindFirstChild("_SkeletonESP")
			if f then pcall(function() f:Destroy() end) end
		end
	end
end

local function rebuildSkeletons()
	clearAllSkeletons()
	if not config.espSkeleton then return end
	local segCount = math.clamp(math.floor(tonumber(config.espSkeletonCurve) or 4), 2, 10)
	local thickVal = math.clamp(tonumber(config.espSkeletonThickness) or 4.0, 0.5, 14)
	local transpVal = math.clamp(tonumber(config.espSkeletonTransp) or 0.0, 0, 0.95)

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and player.Character then
			local char = player.Character
			local root = char:FindFirstChild("HumanoidRootPart")
			local _, roleCol = Ux.getRole(player)
			local folder = Instance.new("Folder")
			folder.Name = "_SkeletonESP"
			folder.Parent = char

			local isR15 = (char:FindFirstChild("UpperTorso") ~= nil and char:FindFirstChild("LowerTorso") ~= nil)
			local specs = isR15 and R15_CURVE_SPECS or R6_CURVE_SPECS
			for _, spec in ipairs(specs) do
				local a = char:FindFirstChild(spec.a)
				local b = char:FindFirstChild(spec.b)
				if a and b and a:IsA("BasePart") and b:IsA("BasePart") then
					local segments = {}
					for _ = 1, segCount do
						local line = Instance.new("LineHandleAdornment")
						line.Name = "CurvedBoneSeg"
						line.Adornee = a
						line.Color3 = roleCol
						line.Thickness = thickVal
						line.Transparency = transpVal
						line.AlwaysOnTop = true
						line.ZIndex = 6
						line.Visible = false
						line.Parent = folder
						table.insert(segments, line)
					end
					table.insert(activeSkeletonCurves, {
						segments = segments,
						a = a,
						b = b,
						root = root,
						bend = spec.bend,
						player = player,
						lastCol = roleCol,
						lastThick = thickVal,
						lastTransp = transpVal,
					})
				end
			end
		end
	end

	local myLoop = { _active = true }
	skeletonHeartbeatConn = myLoop
	task.spawn(function()
		while myLoop._active and isCurrentRun() and config.espSkeleton do
			pcall(function()
				local cam = workspace.CurrentCamera
				local camPos = cam and cam.CFrame.Position or Vector3.zero
				local curThick = math.clamp(tonumber(config.espSkeletonThickness) or 4.0, 0.5, 14)
				local curTransp = math.clamp(tonumber(config.espSkeletonTransp) or 0.0, 0, 0.95)

				for i = #activeSkeletonCurves, 1, -1 do
					local curve = activeSkeletonCurves[i]
					local a, b, segments = curve.a, curve.b, curve.segments
					local segTotal = #segments
					if not a or not a.Parent or not b or not b.Parent or segTotal == 0 or not segments[1] or not segments[1].Parent then
						table.remove(activeSkeletonCurves, i)
					else
						local _, col = Ux.getRole(curve.player)
						local aCF = a.CFrame
						local p0 = aCF.Position
						local camDist = (p0 - camPos).Magnitude
						if camDist > 200 then
							if not curve.hidden then
								curve.hidden = true
								for s = 1, segTotal do segments[s].Visible = false end
							end
						else
							local styleChanged = curve.lastCol ~= col or curve.lastThick ~= curThick or curve.lastTransp ~= curTransp
							local use = (camDist > 75) and math.min(segTotal, 2) or segTotal
							local bCF = b.CFrame
							local refCF = (curve.root and curve.root.Parent) and curve.root.CFrame or aCF
							local relB = aCF:ToObjectSpace(bCF)
							local relR = aCF:ToObjectSpace(refCF)
							if curve.hidden or styleChanged or curve.lastUse ~= use or curve.lastRelB ~= relB or curve.lastRelR ~= relR then
								curve.hidden = false
								curve.lastCol, curve.lastThick, curve.lastTransp = col, curThick, curTransp
								curve.lastUse, curve.lastRelB, curve.lastRelR = use, relB, relR
								local p2 = bCF.Position
								local spanLen = (p2 - p0).Magnitude
								if spanLen >= 0.01 then
									local bendOffset = refCF:VectorToWorldSpace(curve.bend * (spanLen * 2.4))
									local p1 = (p0 + p2) * 0.5 + bendOffset
									local invACF = aCF:Inverse()
									local prevPt = p0
									for s = 1, use do
										local t = s / use
										local nextPt = (s == use) and p2 or evalQuadraticBezier(p0, p1, p2, t)
										local segVec = nextPt - prevPt
										local segLen = segVec.Magnitude
										local line = segments[s]
										if styleChanged then
											line.Color3 = col
											line.Thickness = curThick
											line.Transparency = curTransp
										end
										if segLen >= 0.005 then
											local cf = CFrame.new(prevPt, nextPt) * CFrame.new(0, 0, -segLen / 2)
											line.CFrame = invACF * cf
											line.Length = segLen
											line.Visible = true
										else
											line.Visible = false
										end
										prevPt = nextPt
									end
									for s = use + 1, segTotal do
										if segments[s].Visible then segments[s].Visible = false end
									end
								end
							end
						end
					end
				end
			end)
			task.wait(0.065)
		end
		if not config.espSkeleton and skeletonHeartbeatConn == myLoop then clearAllSkeletons() end
	end)
end

function Ux.requestSkeletonRebuild(delaySec)
	Ux.skelToken = Ux.skelToken + 1
	local myToken = Ux.skelToken
	task.delay(delaySec or 0.3, function()
		if myToken == Ux.skelToken and isCurrentRun() and config.espSkeleton then
			pcall(rebuildSkeletons)
		end
	end)
end

Ux.skelPlayerToken = setmetatable({}, { __mode = "k" })

function Ux.skelDestroyPlayer(player)
	Ux.skelPlayerToken[player] = (Ux.skelPlayerToken[player] or 0) + 1
	for i = #activeSkeletonCurves, 1, -1 do
		if activeSkeletonCurves[i].player == player then table.remove(activeSkeletonCurves, i) end
	end
	local char = player.Character
	local f = char and char:FindFirstChild("_SkeletonESP")
	if f then pcall(function() f:Destroy() end) end
end

function Ux.skelBuildPlayer(player)
	if not config.espSkeleton or player == LocalPlayer then return 0, 0 end
	Ux.skelDestroyPlayer(player)
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not char or not hum then return 0, 1 end
	local segCount = math.clamp(math.floor(tonumber(config.espSkeletonCurve) or 4), 2, 10)
	local thickVal = math.clamp(tonumber(config.espSkeletonThickness) or 4.0, 0.5, 14)
	local transpVal = math.clamp(tonumber(config.espSkeletonTransp) or 0.0, 0, 0.95)
	local root = char:FindFirstChild("HumanoidRootPart")
	local _, roleCol = Ux.getRole(player)
	local folder = Instance.new("Folder")
	folder.Name = "_SkeletonESP"
	folder.Parent = char
	local specs = (hum.RigType == Enum.HumanoidRigType.R15) and R15_CURVE_SPECS or R6_CURVE_SPECS
	local built = 0
	for _, spec in ipairs(specs) do
		local a = char:FindFirstChild(spec.a)
		local b = char:FindFirstChild(spec.b)
		if a and b and a:IsA("BasePart") and b:IsA("BasePart") then
			local segments = {}
			for _ = 1, segCount do
				local line = Instance.new("LineHandleAdornment")
				line.Name = "CurvedBoneSeg"
				line.Adornee = a
				line.Color3 = roleCol
				line.Thickness = thickVal
				line.Transparency = transpVal
				line.AlwaysOnTop = true
				line.ZIndex = 6
				line.Visible = false
				line.Parent = folder
				table.insert(segments, line)
			end
			table.insert(activeSkeletonCurves, {
				segments = segments, a = a, b = b, root = root, bend = spec.bend, player = player,
				lastCol = roleCol, lastThick = thickVal, lastTransp = transpVal,
			})
			built = built + 1
		end
	end
	return built, #specs
end

function Ux.requestSkeletonFor(player, delaySec, attempt)
	attempt = attempt or 1
	local tok = (Ux.skelPlayerToken[player] or 0) + 1
	Ux.skelPlayerToken[player] = tok
	task.delay(delaySec or 0.5, function()
		if Ux.skelPlayerToken[player] ~= tok or not isCurrentRun() or not config.espSkeleton or not player.Parent then return end
		local built, expected = 0, 0
		pcall(function() built, expected = Ux.skelBuildPlayer(player) end)
		if built < expected and attempt < 5 then
			Ux.requestSkeletonFor(player, 0.6, attempt + 1)
		end
	end)
end

-- X-Ray Helper
local xrayToken = 0
local function applyXray(enable)
	xrayToken = xrayToken + 1
	local myToken = xrayToken
	if enable then
		task.spawn(function()
			local n = 0
			for _, obj in ipairs(workspace:GetDescendants()) do
				if myToken ~= xrayToken or not isCurrentRun() then return end
				if obj:IsA("BasePart") and not Players:GetPlayerFromCharacter(obj.Parent) and not Players:GetPlayerFromCharacter(obj.Parent and obj.Parent.Parent) then
					if obj.Name ~= "_UdaStealthFloor" and obj.Name ~= "AuraRedArc" and obj.Name ~= "_UdaGroundFog" and not xraySavedProps[obj] then
						local sz = obj.Size
						if math.max(sz.X, sz.Y, sz.Z) >= 8 and obj.Transparency < 0.75 then
							local lower = string.lower(obj.Name)
							if lower:find("wall") or lower:find("floor") or lower:find("ceiling") or lower:find("roof") or lower:find("building") or lower:find("map") or lower:find("part") then
								xraySavedProps[obj] = obj.Transparency
								obj.LocalTransparencyModifier = 0.72
							end
						end
					end
				end
				n = n + 1
				if n % 400 == 0 then task.wait() end
			end
		end)
	else
		for part, _ in pairs(xraySavedProps) do
			if part and part.Parent then
				pcall(function() part.LocalTransparencyModifier = 0 end)
			end
		end
		table.clear(xraySavedProps)
	end
end

-- Gun ESP Highlight
local function updateGunEsp()
	local gd = Ux.getGunDrop()
	if not config.espGun or not gd then
		if espGunBillboard then
			pcall(function() espGunBillboard:Destroy() end)
			espGunBillboard = nil
		end
		return
	end
	if not espGunBillboard or not espGunBillboard.Parent or espGunBillboard.Parent ~= gd then
		if espGunBillboard then pcall(function() espGunBillboard:Destroy() end) end
		local old = gd:FindFirstChild("GunESP")
		if old then pcall(function() old:Destroy() end) end
		local hl = Instance.new("Highlight")
		hl.Name = "GunESP"
		hl.FillTransparency = 0.5
		hl.FillColor = Color3.new(128 / 255, 225 / 255, 0)
		hl.OutlineColor = Color3.new(0, 163 / 255, 0)
		hl.OutlineTransparency = 0
		hl.Parent = gd
		espGunBillboard = hl
	end
end

local function espSetHolderVisible(entry, v)
	if entry.holderVis ~= v then
		entry.holderVis = v
		entry.holder.Visible = v
	end
end

local function espSetTracerVisible(entry, v)
	if entry.tracerVis ~= v then
		entry.tracerVis = v
		entry.tracer.Visible = v
	end
end

Ux.track(RunService.RenderStepped:Connect(function()
	if not isCurrentRun() then return end
	local wantAny2d = config.espBox or config.espTracers or config.espName or config.espDistance or config.espRole
	if not wantAny2d and not config.espGun then
		if Ux.espDrawn then
			Ux.espDrawn = false
			for _, e in pairs(espPlayerEntries) do
				espSetHolderVisible(e, false)
				espSetTracerVisible(e, false)
			end
			if espGunBillboard then
				pcall(function() espGunBillboard:Destroy() end)
				espGunBillboard = nil
			end
		end
		return
	end
	Ux.espDrawn = true

	local cam = workspace.CurrentCamera
	local myHRP = safeHRP()
	local myPos = myHRP and myHRP.Position

	for plr, entry in pairs(espPlayerEntries) do
		if not plr or not plr.Parent then
			pcall(function() if entry.holder then entry.holder:Destroy() end end)
			pcall(function() if entry.tracer then entry.tracer:Destroy() end end)
			espPlayerEntries[plr] = nil
		elseif plr == LocalPlayer or not wantAny2d then
			espSetHolderVisible(entry, false)
			espSetTracerVisible(entry, false)
		else
			local char = plr.Character
			local hrp, head, hum = entry.hrp, entry.head, entry.hum
			if entry.char ~= char or not hrp or not hrp.Parent or not hum or not hum.Parent or (head and not head.Parent) then
				entry.char = char
				hrp = char and char:FindFirstChild("HumanoidRootPart")
				head = char and char:FindFirstChild("Head")
				hum = char and char:FindFirstChildOfClass("Humanoid")
				entry.hrp, entry.head, entry.hum = hrp, head, hum
			end

			if not cam or not hrp or (hum and hum.Health <= 0) then
				espSetHolderVisible(entry, false)
				espSetTracerVisible(entry, false)
			else
				local hrpPos = hrp.Position
				local topWorld = (head and head.Position or hrpPos) + Vector3.new(0, 1.4, 0)
				local botWorld = hrpPos - Vector3.new(0, 3.0, 0)
				local topScreen, topVis = cam:WorldToViewportPoint(topWorld)
				local botScreen, botVis = cam:WorldToViewportPoint(botWorld)
				local centerScreen, centerVis = cam:WorldToViewportPoint(hrpPos)

				local roleText, roleColor = Ux.getRole(plr)
				local distStuds = myPos and math.floor((hrpPos - myPos).Magnitude) or 0

				local wantBox = config.espBox and true or false
				local wantName = config.espName and true or false
				local wantDist = config.espDistance and true or false
				local wantRole = config.espRole and true or false

				if wantBox or wantName or wantDist or wantRole then
					if (topVis or botVis) and centerScreen.Z > 0 then
						local h = math.max(18, math.abs(botScreen.Y - topScreen.Y))
						local w = math.max(14, h * 0.58)
						local px = math.floor(centerScreen.X - w * 0.5 + 0.5)
						local py = math.floor(math.min(topScreen.Y, botScreen.Y) + 0.5)
						w = math.floor(w + 0.5)
						h = math.floor(h + 0.5)
						if entry.lw ~= w or entry.lh ~= h then
							entry.lw, entry.lh = w, h
							entry.holder.Size = UDim2.fromOffset(w, h)
						end
						if entry.lx ~= px or entry.ly ~= py then
							entry.lx, entry.ly = px, py
							entry.holder.Position = UDim2.fromOffset(px, py)
						end
						espSetHolderVisible(entry, true)

						if entry.boxOn ~= wantBox then
							entry.boxOn = wantBox
							entry.boxFrame.Visible = wantBox
						end
						if entry.boxColor ~= roleColor then
							entry.boxColor = roleColor
							entry.boxStroke.Color = roleColor
						end

						if entry.nameOn ~= wantName then
							entry.nameOn = wantName
							entry.nameLabel.Visible = wantName
						end
						if wantName and entry.nameText ~= plr.Name then
							entry.nameText = plr.Name
							entry.nameLabel.Text = plr.Name
						end

						if entry.distOn ~= wantDist then
							entry.distOn = wantDist
							entry.distLabel.Visible = wantDist
						end
						if wantDist and entry.distValue ~= distStuds then
							entry.distValue = distStuds
							entry.distLabel.Text = string.format("%d st", distStuds)
						end

						if entry.roleOn ~= wantRole then
							entry.roleOn = wantRole
							entry.roleLabel.Visible = wantRole
						end
						if wantRole then
							Ux.setRoleLetters(entry, roleText, roleColor)
						end
					else
						espSetHolderVisible(entry, false)
					end
				else
					espSetHolderVisible(entry, false)
				end

				if config.espTracers and centerScreen.Z > 0 and centerVis then
					local vpSize = cam.ViewportSize
					local target2D = Vector2.new(centerScreen.X, centerScreen.Y)
					local origin2D
					if config.espTracerOrigin == "From All Ways" then
						local dTop = math.abs(target2D.Y)
						local dBot = math.abs(vpSize.Y - target2D.Y)
						local dLeft = math.abs(target2D.X)
						local dRight = math.abs(vpSize.X - target2D.X)
						local minD = math.min(dTop, dBot, dLeft, dRight)
						if minD == dTop then
							origin2D = Vector2.new(math.clamp(target2D.X, 0, vpSize.X), 0)
						elseif minD == dBot then
							origin2D = Vector2.new(math.clamp(target2D.X, 0, vpSize.X), vpSize.Y)
						elseif minD == dLeft then
							origin2D = Vector2.new(0, math.clamp(target2D.Y, 0, vpSize.Y))
						else
							origin2D = Vector2.new(vpSize.X, math.clamp(target2D.Y, 0, vpSize.Y))
						end
					else
						origin2D = Vector2.new(vpSize.X * 0.5, 0)
					end

					local delta = target2D - origin2D
					local len = delta.Magnitude
					if len > 4 then
						espSetTracerVisible(entry, true)
						if entry.tracerColor ~= roleColor then
							entry.tracerColor = roleColor
							entry.tracer.BackgroundColor3 = roleColor
						end
						entry.tracer.Size = UDim2.fromOffset(len, 2)
						entry.tracer.Position = UDim2.fromOffset((origin2D.X + target2D.X) * 0.5, (origin2D.Y + target2D.Y) * 0.5)
						entry.tracer.Rotation = math.deg(math.atan2(delta.Y, delta.X))
					else
						espSetTracerVisible(entry, false)
					end
				else
					espSetTracerVisible(entry, false)
				end
			end
		end
	end

	if config.espGun then
		pcall(updateGunEsp)
	elseif espGunBillboard then
		pcall(function() espGunBillboard:Destroy() end)
		espGunBillboard = nil
	end
end))

-- Player Chams & Coin ESP
local function DestroyHighlights()
	for plr, hl in pairs(highlightedPlayers) do
		pcall(function() if hl then hl:Destroy() end end)
		highlightedPlayers[plr] = nil
	end
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr.Character then
			local existing = plr.Character:FindFirstChild("_UdaHighlight")
			if existing then pcall(function() existing:Destroy() end) end
		end
	end
end

Ux.hlColor = setmetatable({}, { __mode = "k" })
local function ManageHighlights()
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character then
			local hl = plr.Character:FindFirstChild("_UdaHighlight")
			if not hl then
				hl = Instance.new("Highlight")
				hl.Name = "_UdaHighlight"
				hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				hl.FillTransparency = 0.45
				hl.OutlineTransparency = 0
				hl.Parent = plr.Character
			end
			local _, col = Ux.getRole(plr)
			if Ux.hlColor[hl] ~= col then
				Ux.hlColor[hl] = col
				hl.FillColor = col
				hl.OutlineColor = col
			end
			highlightedPlayers[plr] = hl
		end
	end
end

local MAX_COIN_HIGHLIGHTS = 31
Ux.HL_LIMIT, Ux.COIN_MAX_DIST, Ux.COIN_MAX_LOS = 31, 500, 80
local coinHighlights = {}

local function clearCoinESP()
	for part, hl in pairs(coinHighlights) do
		pcall(function() hl:Destroy() end)
		coinHighlights[part] = nil
	end
	Ux.coinCand = nil
	Ux.coinEspContainer = nil
	local container = TargetModel("CoinContainer")
	if not container then return end
	for _, obj in ipairs(container:GetDescendants()) do
		if obj.Name == "_CoinCham" then pcall(function() obj:Destroy() end) end
	end
end

function Ux.coinInSight(cam, camPos, part)
	local pos = part.Position
	local _, onScreen = cam:WorldToViewportPoint(pos)
	if not onScreen then return false end
	if hasLineOfSight(camPos, pos, part) then return true end
	return hasLineOfSight(camPos, pos + Vector3.new(0, 1.5, 0), part)
end

local function syncCoinESP()
	local container = TargetModel("CoinContainer")
	if container ~= Ux.coinEspContainer then
		for part, hl in pairs(coinHighlights) do
			pcall(function() hl:Destroy() end)
			coinHighlights[part] = nil
		end
		Ux.coinCand = nil
		Ux.coinEspContainer = container
	end
	if not container then Ux.coinDirty = false return end

	local now = os.clock()
	if not Ux.coinCand or Ux.coinDirty or (now - (Ux.coinCandAt or 0)) > 1.0 then
		Ux.coinCand = collectCoinCandidates()
		Ux.coinCandAt = now
		Ux.coinDirty = false
	end
	local hrp = safeHRP()
	local cam = workspace.CurrentCamera
	local camPos = cam and cam.CFrame.Position or Vector3.zero
	local originPos = hrp and hrp.Position or camPos

	local entries = {}
	for _, part in ipairs(Ux.coinCand) do
		if part.Parent then
			table.insert(entries, { part = part, dist = (part.Position - originPos).Magnitude })
		end
	end
	table.sort(entries, function(a, b) return a.dist < b.dist end)

	local playerHl = 0
	for _, hl in pairs(highlightedPlayers) do
		if hl and hl.Parent then playerHl = playerHl + 1 end
	end
	local budget = math.clamp(Ux.HL_LIMIT - playerHl, 1, MAX_COIN_HIGHLIGHTS)

	local want, count = {}, 0
	local useClosest = config.coinEspClosest == true
	local useVisible = config.coinEspVisible == true
	if not useClosest and not useVisible then useClosest = true end
	-- Every coin inside Coin ESP Distance, nearest first.
	local range = tonumber(config.coinEspDistance) or 150
	for _, e in ipairs(entries) do
		if count >= budget or e.dist > range then break end
		want[e.part] = true
		count = count + 1
	end
	if useClosest then
		local n = math.clamp(math.floor(tonumber(config.coinEspCount) or 8), 1, budget)
		for i = 1, math.min(#entries, n) do
			if not want[entries[i].part] and count < budget then
				want[entries[i].part] = true
				count = count + 1
			end
		end
	end
	if useVisible and cam then
		local checked = 0
		for _, e in ipairs(entries) do
			if count >= budget or checked >= Ux.COIN_MAX_LOS or e.dist > Ux.COIN_MAX_DIST then break end
			if not want[e.part] then
				checked = checked + 1
				if Ux.coinInSight(cam, camPos, e.part) then
					want[e.part] = true
					count = count + 1
				end
			end
		end
	end

	for part, hl in pairs(coinHighlights) do
		if not want[part] or not part.Parent or not hl.Parent then
			pcall(function() hl:Destroy() end)
			coinHighlights[part] = nil
		end
	end
	for part in pairs(want) do
		if not coinHighlights[part] then
			local hl = Instance.new("Highlight")
			hl.Name = "_CoinCham"
			hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			hl.FillColor = Color3.fromRGB(255, 225, 0)
			hl.OutlineColor = Color3.fromRGB(255, 175, 0)
			hl.FillTransparency = 0.35
			hl.OutlineTransparency = 0
			hl.Parent = part
			coinHighlights[part] = hl
		end
	end
end

-- Walk Trails
local walkTrailInst = nil
local function updateWalkTrail()
	local char = safeChar()
	local hrp = safeHRP()
	if not config.trailEnabled or not char or not hrp then
		if walkTrailInst then pcall(function() walkTrailInst:Destroy() end) walkTrailInst = nil end
		if hrp then
			for _, n in ipairs({ "_UdaTrailA0", "_UdaTrailA1", "_UdaWalkTrail" }) do
				local o = hrp:FindFirstChild(n)
				if o then pcall(function() o:Destroy() end) end
			end
		end
		return
	end
	local a0 = hrp:FindFirstChild("_UdaTrailA0") or Instance.new("Attachment")
	a0.Name = "_UdaTrailA0"
	a0.Position = Vector3.new(0, 1.2, 0)
	a0.Parent = hrp

	local a1 = hrp:FindFirstChild("_UdaTrailA1") or Instance.new("Attachment")
	a1.Name = "_UdaTrailA1"
	a1.Position = Vector3.new(0, -1.2, 0)
	a1.Parent = hrp

	if not walkTrailInst or not walkTrailInst.Parent then
		local tr = Instance.new("Trail")
		tr.Name = "_UdaWalkTrail"
		tr.Attachment0 = a0
		tr.Attachment1 = a1
		tr.Lifetime = 0.55
		tr.MinLength = 0.05
		tr.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromHex("B1E4FA")),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(95, 145, 255)),
		})
		tr.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.15),
			NumberSequenceKeypoint.new(1, 1),
		})
		tr.Parent = hrp
		walkTrailInst = tr
	end
end

-- Mobile-Locked Center FOV & Centered Spinning Cursors Overlay
local aimOverlayGui = Instance.new("ScreenGui")
aimOverlayGui.Name = "_UdaAimOverlay"
aimOverlayGui.ResetOnSpawn = false
aimOverlayGui.IgnoreGuiInset = true
aimOverlayGui.DisplayOrder = 140
aimOverlayGui.Enabled = false
aimOverlayGui.Parent = getSafeGuiParent()

local fovContainer = Instance.new("Frame")
fovContainer.Name = "FovContainer"
fovContainer.BackgroundTransparency = 1
fovContainer.AnchorPoint = Vector2.new(0.5, 0.5)
fovContainer.Parent = aimOverlayGui

local fovRing = Instance.new("Frame")
fovRing.Name = "FovRing"
fovRing.BackgroundTransparency = 1
fovRing.Size = UDim2.fromScale(1, 1)
fovRing.Parent = fovContainer
Instance.new("UICorner", fovRing).CornerRadius = UDim.new(1, 0)
local fovStroke = Instance.new("UIStroke")
fovStroke.Color = Color3.fromHex("B1E4FA")
fovStroke.Thickness = 1.8
fovStroke.Transparency = 0.15
fovStroke.Parent = fovRing

local fovSpokes = {}
for i = 1, 8 do
	local sp = Instance.new("Frame")
	sp.Name = "FovSpoke_" .. i
	sp.BackgroundColor3 = Color3.fromHex("B1E4FA")
	sp.BackgroundTransparency = 0.2
	sp.BorderSizePixel = 0
	sp.AnchorPoint = Vector2.new(0.5, 0.5)
	sp.Parent = fovContainer
	table.insert(fovSpokes, sp)
end

local cursorContainer = Instance.new("Frame")
cursorContainer.Name = "CursorContainer"
cursorContainer.BackgroundTransparency = 1
cursorContainer.AnchorPoint = Vector2.new(0.5, 0.5)
cursorContainer.Visible = false
cursorContainer.Parent = aimOverlayGui

local cursorBars = {}
for i = 1, 10 do
	local bar = Instance.new("Frame")
	bar.Name = "CursorBar_" .. i
	bar.BackgroundColor3 = Color3.fromHex("B1E4FA")
	bar.BorderSizePixel = 0
	bar.AnchorPoint = Vector2.new(0.5, 0.5)
	bar.Parent = cursorContainer
	table.insert(cursorBars, bar)
end

local function getScreenCenter()
	local cam = workspace.CurrentCamera
	local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
	return Vector2.new(vp.X * 0.5, vp.Y * 0.5)
end

local function getAimScreenCenter()
	local screenCenter = getScreenCenter()
	if config.fovCenterLock or UserInputService.TouchEnabled then
		return screenCenter
	end
	local mousePos = UserInputService:GetMouseLocation()
	if mousePos and mousePos.Magnitude > 1 then
		return Vector2.new(mousePos.X, mousePos.Y)
	end
	return screenCenter
end

local function getEffectiveFovRadius(strictFov)
	if strictFov or config.fovEnabled or config.silentAimFovOnly then
		return math.max(10, tonumber(config.fovRadius) or 150)
	end
	return 99999
end

local function findBestTargetInFov(wallCheck, leadSec, strictFov)
	local cam = workspace.CurrentCamera
	if not cam then return nil, nil end
	local center = getAimScreenCenter()
	local maxR = getEffectiveFovRadius(strictFov)
	local originPos = (safeHRP() and safeHRP().Position) or cam.CFrame.Position

	local bestPlr = nil
	local bestScreenDist = maxR
	local bestPredPos = nil

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and IsAlive(plr, roles) then
			local predPos, hrp = resolveTargetPosition(plr, leadSec, true)
			if predPos and hrp then
				if (not wallCheck) or hasLineOfSight(originPos, predPos, plr.Character) then
					local sp, onScreen = cam:WorldToViewportPoint(predPos)
					if onScreen and sp.Z > 0 then
						local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
						if d <= bestScreenDist then
							bestScreenDist = d
							bestPlr = plr
							bestPredPos = predPos
						end
					end
				end
			end
		end
	end
	return bestPlr, bestPredPos
end

Ux.track(RunService.RenderStepped:Connect(function()
	if not isCurrentRun() then return end

	local anyOverlay = config.fovEnabled or config.cursorEnabled
	if not anyOverlay then
		if aimOverlayGui.Enabled then
			aimOverlayGui.Enabled = false
			fovContainer.Visible = false
			cursorContainer.Visible = false
		end
		return
	end
	if not aimOverlayGui.Parent then
		pcall(function() aimOverlayGui.Parent = getSafeGuiParent() end)
	end
	aimOverlayGui.Enabled = true

	local t = os.clock()
	local center = getAimScreenCenter()

	if config.fovEnabled then
		local r = math.max(10, tonumber(config.fovRadius) or 150)
		local diam = r * 2
		fovContainer.Visible = true
		fovContainer.Size = UDim2.fromOffset(diam, diam)
		fovContainer.Position = UDim2.fromOffset(center.X, center.Y)

		local spin = t * (tonumber(config.fovSpinSpeed) or 2.6)
		fovRing.Rotation = math.deg(spin)

		local matColor, matThick, matRingTransp, matSpokeTransp
		local mat = config.fovMaterial or "Solid"
		if mat == "Neon" then
			local hue = (t * 0.08) % 1
			matColor       = Color3.fromHSV(hue, 1, 1)
			matThick       = 2.6
			matRingTransp  = 0.0
			matSpokeTransp = 0.0
			fovRing.BackgroundTransparency = 0.82
			fovRing.BackgroundColor3 = matColor
		elseif mat == "Glass" then
			matColor       = Color3.fromRGB(200, 235, 255)
			matThick       = 1.2
			matRingTransp  = 0.55
			matSpokeTransp = 0.45
			fovRing.BackgroundTransparency = 0.88
			fovRing.BackgroundColor3 = Color3.fromRGB(200, 235, 255)
		elseif mat == "Chrome" then
			local shimmer = 0.78 + math.sin(t * 4) * 0.12
			matColor       = Color3.fromRGB(math.floor(shimmer * 220), math.floor(shimmer * 228), 240)
			matThick       = 2.2
			matRingTransp  = 0.12
			matSpokeTransp = 0.1
			fovRing.BackgroundTransparency = 0.90
			fovRing.BackgroundColor3 = matColor
		elseif mat == "Plasma" then
			local hue = (t * 0.22 + 0.72) % 1
			matColor       = Color3.fromHSV(hue, 0.9, 1)
			matThick       = 3.0
			matRingTransp  = 0.0
			matSpokeTransp = 0.0
			fovRing.BackgroundTransparency = 0.70
			fovRing.BackgroundColor3 = matColor
		elseif mat == "Ghost" then
			matColor       = Color3.fromRGB(177, 228, 250)
			matThick       = 1.0
			matRingTransp  = 0.72
			matSpokeTransp = 0.65
			fovRing.BackgroundTransparency = 0.95
			fovRing.BackgroundColor3 = Color3.fromRGB(177, 228, 250)
		else
			matColor       = Color3.fromHex("B1E4FA")
			matThick       = 1.8
			matRingTransp  = 0.0
			matSpokeTransp = 0.2
			fovRing.BackgroundTransparency = 1
			fovRing.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		end

		local userThick = math.clamp(tonumber(config.fovThickness) or 1.8, 0.5, 6)
		fovStroke.Thickness    = matThick * (userThick / 1.8)
		fovStroke.Transparency = matRingTransp

		local style = config.fovStyle
		if style == "Pulse Ring" then
			fovContainer.Size = UDim2.fromOffset(diam, diam)
			fovStroke.Color = matColor
			for _, sp in ipairs(fovSpokes) do sp.Visible = false end

		elseif style == "Dashed Ring" then
			fovContainer.Size = UDim2.fromOffset(diam, diam)
			fovStroke.Transparency = 1
			for i, sp in ipairs(fovSpokes) do
				if i <= 8 then
					sp.Visible = (i % 2 == 1)
					sp.BackgroundColor3 = matColor
					sp.BackgroundTransparency = matSpokeTransp
					local ang = spin + (i / 8) * math.pi * 2
					local arcH = math.max(1, userThick * 1.2)
					local arcW = r * 0.72
					sp.Size = UDim2.fromOffset(arcW, arcH)
					sp.Position = UDim2.fromOffset(
						r + math.cos(ang + math.pi / 8) * r,
						r + math.sin(ang + math.pi / 8) * r
					)
					sp.Rotation = math.deg(ang + math.pi * 0.5)
				else
					sp.Visible = false
				end
			end

		elseif style == "Diamond" then
			fovContainer.Size = UDim2.fromOffset(diam, diam)
			fovStroke.Transparency = 1
			local corners = {0, math.pi * 0.5, math.pi, math.pi * 1.5}
			for i, sp in ipairs(fovSpokes) do
				if i <= 4 then
					sp.Visible = true
					sp.BackgroundColor3 = matColor
					sp.BackgroundTransparency = matSpokeTransp
					local a1 = spin + corners[i]
					local a2 = spin + corners[(i % 4) + 1]
					local px1 = r + math.cos(a1) * r
					local py1 = r + math.sin(a1) * r
					local px2 = r + math.cos(a2) * r
					local py2 = r + math.sin(a2) * r
					local len = math.sqrt((px2-px1)^2 + (py2-py1)^2)
					local ang = math.atan2(py2-py1, px2-px1)
					sp.Size = UDim2.fromOffset(len, math.max(1, userThick * 1.1))
					sp.Position = UDim2.fromOffset((px1+px2)*0.5, (py1+py2)*0.5)
					sp.Rotation = math.deg(ang)
				else
					sp.Visible = false
				end
			end

		elseif style == "Bracket Box" then
			fovContainer.Size = UDim2.fromOffset(diam, diam)
			fovStroke.Transparency = 1
			local bracketLen = r * 0.32
			local marks = {
				{r - bracketLen * 0.5, 0, bracketLen, math.max(1,userThick), 0},
				{0, bracketLen * 0.5, math.max(1,userThick), bracketLen, 0},
				{r + bracketLen * 0.5 + (r-bracketLen*0.5), 0, bracketLen, math.max(1,userThick), 0},
				{diam - math.max(1,userThick), bracketLen * 0.5, math.max(1,userThick), bracketLen, 0},
				{r - bracketLen * 0.5, diam - math.max(1,userThick), bracketLen, math.max(1,userThick), 0},
				{0, diam - bracketLen * 0.5, math.max(1,userThick), bracketLen, 0},
				{r + bracketLen * 0.5 + (r-bracketLen*0.5), diam - math.max(1,userThick), bracketLen, math.max(1,userThick), 0},
				{diam - math.max(1,userThick), diam - bracketLen * 0.5, math.max(1,userThick), bracketLen, 0},
			}
			for i, sp in ipairs(fovSpokes) do
				local m = marks[i]
				if m then
					sp.Visible = true
					sp.BackgroundColor3 = matColor
					sp.BackgroundTransparency = matSpokeTransp
					sp.Size = UDim2.fromOffset(m[3], m[4])
					sp.Position = UDim2.fromOffset(m[1], m[2])
					sp.Rotation = 0
				else
					sp.Visible = false
				end
			end

		elseif style == "Dot Scan" then
			fovContainer.Size = UDim2.fromOffset(diam, diam)
			fovStroke.Transparency = 1
			local dotSize = math.max(3, userThick * 2)
			for i, sp in ipairs(fovSpokes) do
				sp.Visible = true
				local ang = spin + (i / #fovSpokes) * math.pi * 2
				local px = r + math.cos(ang) * r
				local py = r + math.sin(ang) * r
				local scanHighlight = (math.floor(t * 3) % #fovSpokes) == (i - 1)
				sp.BackgroundColor3 = matColor
				sp.BackgroundTransparency = scanHighlight and 0 or (matSpokeTransp + 0.3)
				sp.Size = UDim2.fromOffset(scanHighlight and dotSize * 1.6 or dotSize, scanHighlight and dotSize * 1.6 or dotSize)
				sp.Position = UDim2.fromOffset(px, py)
				sp.Rotation = 0
				local corner = sp:FindFirstChildOfClass("UICorner")
				if not corner then
					corner = Instance.new("UICorner")
					corner.CornerRadius = UDim.new(1, 0)
					corner.Parent = sp
				end
			end

		elseif style == "Hex Radar" then
			fovStroke.Color = matColor
			for i, sp in ipairs(fovSpokes) do
				if i <= 6 then
					sp.Visible = true
					sp.BackgroundColor3 = matColor
					sp.BackgroundTransparency = matSpokeTransp
					local ang = spin + (i / 6) * math.pi * 2
					local px = math.cos(ang) * (r - 6)
					local py = math.sin(ang) * (r - 6)
					sp.Size = UDim2.fromOffset(10, 2)
					sp.Position = UDim2.fromOffset(r + px, r + py)
					sp.Rotation = math.deg(ang)
				else
					sp.Visible = false
				end
			end

		elseif style == "Crosshair Vortex" then
			fovStroke.Color = matColor
			for i, sp in ipairs(fovSpokes) do
				sp.Visible = true
				sp.BackgroundColor3 = matColor
				sp.BackgroundTransparency = matSpokeTransp
				local ang = spin + (i / #fovSpokes) * math.pi * 2
				local px = math.cos(ang) * (r * 0.78)
				local py = math.sin(ang) * (r * 0.78)
				sp.Size = UDim2.fromOffset(18, 2)
				sp.Position = UDim2.fromOffset(r + px, r + py)
				sp.Rotation = math.deg(ang + math.pi * 0.5)
			end

		else
			fovStroke.Color = matColor
			for _, sp in ipairs(fovSpokes) do sp.Visible = false end
		end
	else
		fovContainer.Visible = false
	end

	if config.cursorEnabled then
		local sz = tonumber(config.cursorSize) or 38
		local spin = t * (tonumber(config.cursorSpinSpeed) or 3.4)
		cursorContainer.Visible = true
		cursorContainer.Size = UDim2.fromOffset(sz, sz)
		cursorContainer.Position = UDim2.fromOffset(center.X, center.Y)
		local half = sz * 0.5

		for _, b in ipairs(cursorBars) do b.Visible = false end

		if config.cursorStyle == "Israel Star" then
			local triRadius = sz * 0.34
			for tri = 0, 1 do
				local baseRot = spin + (tri * math.pi)
				for edge = 0, 2 do
					local idx = tri * 3 + edge + 1
					local b = cursorBars[idx]
					if b then
						local a1 = baseRot + (edge / 3) * math.pi * 2 - math.pi * 0.5
						local a2 = baseRot + ((edge + 1) / 3) * math.pi * 2 - math.pi * 0.5
						local p1 = Vector2.new(half + math.cos(a1) * triRadius, half + math.sin(a1) * triRadius)
						local p2 = Vector2.new(half + math.cos(a2) * triRadius, half + math.sin(a2) * triRadius)
						local mid = (p1 + p2) * 0.5
						local segLen = math.max(4, (p2 - p1).Magnitude)
						local ang = math.atan2(p2.Y - p1.Y, p2.X - p1.X)
						b.Visible = true
						b.BackgroundColor3 = Color3.fromRGB(55, 165, 255)
						b.Size = UDim2.fromOffset(segLen, 2.6)
						b.Position = UDim2.fromOffset(mid.X, mid.Y)
						b.Rotation = math.deg(ang)
					end
				end
			end
		elseif config.cursorStyle == "Nvidia Emblem" then
			for i = 1, 6 do
				local b = cursorBars[i]
				if b then
					b.Visible = true
					b.BackgroundColor3 = Color3.fromRGB(118, 185, 0)
					local ang = spin * 1.4 + (i / 6) * math.pi * 2
					local rad = sz * (0.22 + (i % 2) * 0.18)
					b.Size = UDim2.fromOffset(sz * 0.45, 3)
					b.Position = UDim2.fromOffset(half + math.cos(ang) * rad, half + math.sin(ang) * rad)
					b.Rotation = math.deg(ang + math.pi * 0.35)
				end
			end
		else
			for i = 1, 2 do
				local b = cursorBars[i]
				if b then
					b.Visible = true
					b.BackgroundColor3 = Color3.fromHex("B1E4FA")
					b.Size = UDim2.fromOffset(sz, 2.6)
					b.Position = UDim2.fromOffset(half, half)
					b.Rotation = math.deg(spin + (i - 1) * math.pi * 0.5)
				end
			end
		end
	else
		cursorContainer.Visible = false
	end
end))

-- After the last kill-aura target is gone: leave the ragdoll/platform states and drop any sideways
-- drift that has no key input behind it. Skipped while a feature that moves you on purpose is on.
function Ux.settleAfterKill()
	local hum, hrp = safeHum(), safeHRP()
	if not hum or not hrp or hum.Health <= 0 then return end
	if state.rcActive or state.noclip or Ux.flingActive then return end
	pcall(function()
		if hum.PlatformStand then hum.PlatformStand = false end
		local st = hum:GetState()
		if st == Enum.HumanoidStateType.PlatformStanding or st == Enum.HumanoidStateType.Physics
			or st == Enum.HumanoidStateType.FallingDown or st == Enum.HumanoidStateType.Ragdoll then
			hum:ChangeState(Enum.HumanoidStateType.GettingUp)
		end
		if hum.MoveDirection.Magnitude < 0.05 and hum.FloorMaterial ~= Enum.Material.Air then
			local v = hrp.AssemblyLinearVelocity
			hrp.AssemblyLinearVelocity = Vector3.new(0, v.Y, 0)
		end
	end)
end

-- Murderer targeting for the gun (Sheriff Silent Aim, auto shoot).
function Ux.getMurdererPlayer()
	for name, data in pairs(roles) do
		if type(data) == "table" and type(data.Role) == "string" then
			local rl = string.lower(data.Role)
			if rl == "murderer" or rl == "murd" then
				local p = Players:FindFirstChild(name)
				if p and p ~= LocalPlayer then return p end
			end
		end
	end
	if Murderer and LocalPlayer and Murderer ~= LocalPlayer.Name then
		local p = Players:FindFirstChild(Murderer)
		if p then return p end
	end
	local fetched = Fetch("Knife")
	if fetched and LocalPlayer and fetched ~= LocalPlayer.Name then
		local p = Players:FindFirstChild(fetched)
		if p then return p end
	end
	return nil
end

Ux.CLOSE_NO_FOV = 30

-- Points on your own body the shot can be considered to come from. Sitting, emotes and low
-- animations move the gun attachment into the floor or a prop, so a wall check from that single
-- point can wrongly say "blocked". A shot counts as having a line of sight if any of them sees it.
function Ux.shooterOrigins(gunPos)
	local pts = {}
	if gunPos then table.insert(pts, gunPos) end
	local char = safeChar()
	local head = char and char:FindFirstChild("Head")
	if head and head:IsA("BasePart") then table.insert(pts, head.Position) end
	local hrp = safeHRP()
	if hrp then table.insert(pts, hrp.Position + Vector3.new(0, 1.5, 0)) end
	return pts
end

function Ux.shooterHasLineOfSight(gunPos, targetPos, targetChar)
	for _, p in ipairs(Ux.shooterOrigins(gunPos)) do
		if hasLineOfSight(p, targetPos, targetChar) then return true, p end
	end
	return false, nil
end
Ux.VIEW_PARTS = { "Head", "UpperTorso", "Torso", "LowerTorso", "HumanoidRootPart" }

-- Is any main body part of this character on screen and in front of the camera, and how far is
-- the closest one from the aim center (pixels).
function Ux.targetScreenInfo(char)
	local cam = workspace.CurrentCamera
	if not cam or not char then return false, math.huge end
	local center = getAimScreenCenter()
	local inView, best = false, math.huge
	for _, name in ipairs(Ux.VIEW_PARTS) do
		local part = char:FindFirstChild(name)
		if part and part:IsA("BasePart") then
			local sp, onScreen = cam:WorldToViewportPoint(part.Position)
			if onScreen and sp.Z > 0 then
				inView = true
				local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
				if d < best then best = d end
			end
		end
	end
	return inView, best
end

-- Shot built the way the Blatant shooter builds it (the one that hits): the shot starts 1.5 studs above the
-- murderer's root and ends at his predicted torso. Returns originCFrame, targetPosition.
function Ux.tpShot(plr, predPos)
	local char = plr and plr.Character
	local mHRP = char and char:FindFirstChild("HumanoidRootPart")
	if not mHRP then return nil, nil end
	local aim = predPos or resolveTargetPosition(plr, config.silentAimLead, true) or mHRP.Position
	local cur = Ux.currentTorsoPos(plr)
	local maxLead = tonumber(config.tpShotMaxLead) or 8
	if cur and (aim - cur).Magnitude > maxLead then
		aim = cur + (aim - cur).Unit * maxLead
	end
	local attach = mHRP:FindFirstChild("RootAttachment")
	local originCF = attach and (attach.WorldCFrame * CFrame.new(0, 1.5, 0)) or (mHRP.CFrame * CFrame.new(0, 1.5, 0))
	return originCF, aim
end

-- Which shot style Silent Aim uses for this target. modeOverride lets Auto Shoot ask for the gun-origin style.
function Ux.useTpShot(plr, modeOverride)
	if modeOverride == "Gun Origin" then return false end
	if state.bulletTp then return true end
	local mode = modeOverride or config.silentAimMode
	if mode == "Gun Origin" then return false end
	if mode ~= "Hybrid" then return true end
	-- Hybrid: the TP shot where the plain shot misses most (close, airborne, fast), the plain shot otherwise
	local hrp = plr and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
	if not hrp then return true end
	local hum = plr.Character:FindFirstChildOfClass("Humanoid")
	local me = safeHRP()
	local dist = me and (hrp.Position - me.Position).Magnitude or 0
	local vel = Ux.targetVelocity(hrp)
	local speed = Vector3.new(vel.X, 0, vel.Z).Magnitude
	local airborne = hum and hum.FloorMaterial == Enum.Material.Air
	return dist <= 40 or airborne == true or speed > 22
end

-- wallCheck: needs a clear line of sight from you.
-- respectFov: beyond Ux.CLOSE_NO_FOV studs he must be inside the FOV circle (x1.25 tolerance).
-- requireView: he must be on screen, except close targets when allowBehindClose is set.
-- strictFov: Bullet TP rule, he must be inside the FOV circle at any distance.
function Ux.getMurdererAimTarget(wallCheck, leadSec, respectFov, requireView, strictFov, allowBehindClose)
	local murd = Ux.getMurdererPlayer()
	if not murd or not IsAlive(murd, roles) then return nil, nil end
	local cam = workspace.CurrentCamera
	if not cam then return nil, nil end
	local predPos, hrp = resolveTargetPosition(murd, leadSec, true)
	if not predPos or not hrp then return nil, nil end
	local originPos = (safeHRP() and safeHRP().Position) or cam.CFrame.Position
	if wallCheck and not Ux.shooterHasLineOfSight(originPos, predPos, murd.Character) then return nil, nil end

	local close = (hrp.Position - originPos).Magnitude <= Ux.CLOSE_NO_FOV
	local inView, circleDist = false, math.huge
	if requireView or respectFov or strictFov then
		inView, circleDist = Ux.targetScreenInfo(murd.Character)
	end
	if strictFov then
		if not inView or circleDist > getEffectiveFovRadius(true) then return nil, nil end
	else
		if requireView and not inView and not (allowBehindClose and close) then return nil, nil end
		if respectFov and not close then
			if not inView or circleDist > getEffectiveFovRadius(true) * 1.25 then return nil, nil end
		end
	end
	return murd, predPos
end

-- ===== Knife Silent Aim + Knife TP (FOV Stab & Throw Kill Through Walls) =====
function Ux.warnOnce(key, msg)
	Ux.warned = Ux.warned or {}
	if Ux.warned[key] then return end
	Ux.warned[key] = true
	safeWarn(msg)
end

function Ux.isThrowRemoteName(name)
	local n = string.lower(tostring(name))
	return n:find("throw", 1, true) ~= nil
		or n:find("toss", 1, true) ~= nil
		or n:find("launch", 1, true) ~= nil
		or n:find("projectile", 1, true) ~= nil
		or n:find("knife", 1, true) ~= nil
end

function Ux.findKnifeThrowRemote(knife)
	if not knife then return nil end
	local learned = Ux.learnedKnifeRemote
	if learned and learned.Parent and learned:IsDescendantOf(knife) then
		return learned
	end
	for _, d in ipairs(knife:GetDescendants()) do
		if (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) and d.Name ~= "HandleTouched" and Ux.isThrowRemoteName(d.Name) then
			return d
		end
	end
	for _, d in ipairs(knife:GetDescendants()) do
		if (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) and d.Name ~= "HandleTouched" then
			return d
		end
	end
	return nil
end

function Ux.findKnifeDamageRemote(knife)
	if not knife then return nil end
	local events = knife:FindFirstChild("Events")
	local ht = events and events:FindFirstChild("HandleTouched")
	if ht and (ht:IsA("RemoteEvent") or ht:IsA("RemoteFunction")) then
		return ht
	end
	for _, d in ipairs(knife:GetDescendants()) do
		if (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) and string.lower(d.Name):find("touch", 1, true) then
			return d
		end
	end
	return nil
end

function Ux.buildKnifeArgs(originPos, aimPos)
	local shape = Ux.knifeShape
	if not shape then return nil, 0 end
	local aimIdx = 0
	for i = #shape, 1, -1 do
		if shape[i] == "CFrame" or shape[i] == "Vector3" then
			aimIdx = i
			break
		end
	end
	local args = {}
	for i, ty in ipairs(shape) do
		local pos = (i == aimIdx) and aimPos or originPos
		if ty == "CFrame" then
			if i ~= aimIdx and (aimPos - pos).Magnitude > 0.05 then
				args[i] = CFrame.lookAt(pos, aimPos)
			else
				args[i] = CFrame.new(pos)
			end
		else
			args[i] = pos
		end
	end
	return args, #shape
end

Ux.KNIFE_SPEED_DEFAULT = 100
Ux.KNIFE_SNAP = 3
Ux.KNIFE_HIT_RADIUS = 4
function Ux.getKnifeSpeed()
	local o = tonumber(config.knifeSpeed) or 0
	if o > 0 then return o end
	return Ux.learnedKnifeSpeed or Ux.KNIFE_SPEED_DEFAULT
end

function Ux.interceptPosition(plr, originPos)
	local char = plr and plr.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not hrp then return nil, nil end
	local upper = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or hrp
	local hum = char:FindFirstChildOfClass("Humanoid")
	local base = upper.Position + Vector3.new(0, 0.25, 0)
	local vel = hrp.AssemblyLinearVelocity or Vector3.zero
	local flat = Vector3.new(vel.X, 0, vel.Z)
	if flat.Magnitude < 1.2 and hum and hum.MoveDirection.Magnitude > 0.05 then
		local ws = (hum.WalkSpeed > 0) and hum.WalkSpeed or 16
		flat = hum.MoveDirection.Unit * ws
	end
	local v = Vector3.new(flat.X, math.clamp(vel.Y, -30, 30) * 0.4, flat.Z)
	local ping = config.silentAimPingComp and math.clamp(getNetworkRttSeconds() * 0.5, 0, 0.35) or 0
	local extra = math.clamp(tonumber(config.knifeLead) or 0, 0, 0.6)
	local speed = math.max(10, Ux.getKnifeSpeed())
	local aligned = config.knifeOriginAlign == true
	local t = 0
	for _ = 1, 5 do
		local p = base + v * (t + ping + extra)
		local dist = aligned and Ux.KNIFE_SNAP or (p - originPos).Magnitude
		t = math.min(dist / speed, 1.5)
	end
	return base + v * (t + ping + extra), hrp
end

function Ux.getKnifeAimTarget()
	local cam = workspace.CurrentCamera
	if not cam then return nil, nil end
	local hrp = safeHRP()
	local originPos = hrp and (hrp.Position + Vector3.new(0, 1.5, 0)) or cam.CFrame.Position
	local center = getAimScreenCenter()
	local maxR = config.knifeFovOnly and math.max(10, tonumber(config.fovRadius) or 150) or math.huge
	local bestPlr, bestPos, bestD = nil, nil, math.huge
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and IsAlive(plr, roles) then
			local pos = Ux.interceptPosition(plr, originPos)
			if pos then
				local sp, onScreen = cam:WorldToViewportPoint(pos)
				if onScreen and sp.Z > 0 then
					local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
					if d <= maxR and d < bestD and ((not config.knifeWallCheck) or hasLineOfSight(originPos, pos, plr.Character)) then
						bestPlr, bestPos, bestD = plr, pos, d
					end
				end
			end
		end
	end
	return bestPlr, bestPos
end

-- Knife TP Target: targets anyone inside your FOV (even behind walls), with fallback if FOV has no target
function Ux.getKnifeTpTarget()
	local plr, pos = findBestTargetInFov(false, config.knifeLead, true)
	if plr and pos then return plr, pos end
	plr, pos = findBestTargetInFov(false, config.knifeLead, false)
	if plr and pos then return plr, pos end
	return nil, nil
end

-- Get all alive targets currently inside the user's FOV circle (even behind walls)
function Ux.getAllTargetsInFov()
	local cam = workspace.CurrentCamera
	if not cam then return {} end
	local center = getAimScreenCenter()
	local maxR = math.max(10, tonumber(config.fovRadius) or 150)
	local list = {}
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and IsAlive(plr, roles) then
			local predPos, hrp = resolveTargetPosition(plr, config.knifeLead, true)
			if predPos and hrp then
				local sp, onScreen = cam:WorldToViewportPoint(predPos)
				if onScreen and sp.Z > 0 then
					local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
					if d <= maxR then
						table.insert(list, { plr = plr, pos = predPos, dist = d })
					end
				end
			end
		end
	end
	table.sort(list, function(a, b) return a.dist < b.dist end)
	return list
end

-- Knife TP guaranteed hit: fires HandleTouched + firetouchinterest directly onto target(s) even behind walls
function Ux.guaranteeKnifeHit(targetPlr, knife)
	if not targetPlr or not targetPlr.Character then return end
	local tChar = targetPlr.Character
	local tHRP = tChar:FindFirstChild("HumanoidRootPart")
	local tUpper = tChar:FindFirstChild("UpperTorso") or tChar:FindFirstChild("Torso") or tHRP
	if not tHRP then return end

	knife = knife or (safeChar() and safeChar():FindFirstChild("Knife"))
	local handle = knife and knife:FindFirstChild("Handle")
	local dmgRem = Ux.findKnifeDamageRemote(knife)

	if dmgRem and dmgRem:IsA("RemoteEvent") then
		pcall(function() dmgRem:FireServer(tUpper) end)
		pcall(function() dmgRem:FireServer(tHRP) end)
	end
	if fire_touch and handle then
		pcall(function()
			fire_touch(tUpper, handle, 0)
			fire_touch(tUpper, handle, 1)
			fire_touch(tHRP, handle, 0)
			fire_touch(tHRP, handle, 1)
		end)
	end
end

-- Stabbing / swinging with Knife TP kills anyone inside FOV (even behind walls)
function Ux.executeKnifeTpStab(knife)
	if not state.knifeTp then return end
	local char = safeChar()
	knife = knife or (char and char:FindFirstChild("Knife"))
	if not knife then return end

	local inFov = Ux.getAllTargetsInFov()
	if #inFov > 0 then
		for _, item in ipairs(inFov) do
			Ux.guaranteeKnifeHit(item.plr, knife)
		end
	else
		local targetPlr = Ux.getKnifeTpTarget()
		if targetPlr then
			Ux.guaranteeKnifeHit(targetPlr, knife)
		end
	end
end

local function executeKnifeThrow(blatant)
	local now = os.clock()
	if now - (Ux.lastKnifeTap or 0) < 0.22 then return false end
	local char = safeChar()
	local hrp = safeHRP()
	if not char or not hrp then return false end

	local targetPlr, predPos
	if blatant then
		targetPlr, predPos = Ux.getKnifeTpTarget()
	else
		targetPlr, predPos = Ux.getKnifeAimTarget()
	end
	if not targetPlr or not predPos then return false end

	local knife = char:FindFirstChild("Knife") or Equip("Knife")
	if not knife then return false end
	local remote = Ux.findKnifeThrowRemote(knife)

	Ux.lastKnifeTap = now
	Ux.lastThrowAt, Ux.lastThrowTarget = os.clock(), targetPlr

	if blatant then
		pcall(function()
			hrp.CFrame = CFrame.lookAt(hrp.Position, Vector3.new(predPos.X, hrp.Position.Y, predPos.Z))
		end)
	end

	local handle = knife:FindFirstChild("Handle")
	local handPos = handle and handle.Position or (hrp.Position + Vector3.new(0, 1.5, 0))
	local originPos = handPos
	if (not blatant) and config.knifeOriginAlign then
		local to = predPos - handPos
		if to.Magnitude > Ux.KNIFE_SNAP + 0.5 then
			originPos = predPos - to.Unit * Ux.KNIFE_SNAP
		end
	end

	local learned = remote and Ux.knifeShape and Ux.learnedKnifeRemote == remote
	if learned then
		local args, n = Ux.buildKnifeArgs(originPos, predPos)
		if args then
			if remote:IsA("RemoteEvent") then
				pcall(function() remote:FireServer(table.unpack(args, 1, n)) end)
			else
				task.spawn(function() pcall(function() remote:InvokeServer(table.unpack(args, 1, n)) end) end)
			end
		end
	elseif remote and blatant and remote:IsA("RemoteEvent") then
		pcall(function() remote:FireServer(CFrame.new(handPos, predPos), predPos) end)
		pcall(function() knife:Activate() end)
	else
		pcall(function() knife:Activate() end)
	end

	if blatant then
		Ux.executeKnifeTpStab(knife)
		task.spawn(function()
			for _ = 1, 6 do
				if not isCurrentRun() or not state.knifeTp then break end
				if not IsAlive(targetPlr, roles) then break end
				Ux.guaranteeKnifeHit(targetPlr, knife)
				task.wait(0.05)
			end
		end)
	end
	return true
end

-- Hook Knife tool Activated (stab/swing) so stabbing with Knife TP kills everyone in FOV
local hookedKnives = setmetatable({}, { __mode = "k" })
local function attachKnifeTpListener(char)
	if not char then return end
	local function hookTool(t)
		if t and t:IsA("Tool") and string.find(string.lower(t.Name), "knife", 1, true) and not hookedKnives[t] then
			hookedKnives[t] = true
			t.Activated:Connect(function()
				if isCurrentRun() and state.knifeTp then
					Ux.executeKnifeTpStab(t)
					local targetPlr = Ux.getKnifeTpTarget()
					if targetPlr then
						Ux.lastThrowAt, Ux.lastThrowTarget = os.clock(), targetPlr
						task.spawn(function()
							for _ = 1, 5 do
								if not isCurrentRun() or not state.knifeTp then break end
								if not IsAlive(targetPlr, roles) then break end
								Ux.guaranteeKnifeHit(targetPlr, t)
								task.wait(0.05)
							end
						end)
					end
				end
			end)
		end
	end
	for _, c in ipairs(char:GetChildren()) do hookTool(c) end
	char.ChildAdded:Connect(hookTool)
end

Ux.track(UserInputService.TouchTap:Connect(function(_, processed)
	if not isCurrentRun() or processed then return end
	if state.knifeTp then
		local char = safeChar()
		local knife = char and char:FindFirstChild("Knife")
		if knife then
			Ux.executeKnifeTpStab(knife)
		end
		pcall(executeKnifeThrow, true)
	elseif state.knifeAimbot and config.knifeMobileAuto then
		pcall(executeKnifeThrow, false)
	end
end))

-- Gun / Silent Aim / Bullet TP Helpers (100% Hitchance + Wallbang Origin Alignment)
local function getGunOriginCFrame(mHRP)
	local char = safeChar()
	local hrp = safeHRP()
	if (config.killMurderer or state.bulletTp) and mHRP then
		local rootAttach = mHRP:FindFirstChild("RootAttachment")
		if rootAttach then return rootAttach.WorldCFrame * CFrame.new(0, 1.5, 0) end
		return mHRP.CFrame * CFrame.new(0, 1.5, 0)
	end
	if hrp then
		local shoulder = hrp:FindFirstChild("GunShoulderAttachment")
		if shoulder then return shoulder.WorldCFrame end
		return CFrame.new(hrp.Position + Vector3.new(0, 1.2, 0))
	end
	return char and char:GetPivot() or CFrame.new()
end

local function findGunShootRemote(gun)
	if not gun then return nil end
	local shootRem = gun:FindFirstChild("Shoot", true)
	if shootRem and (shootRem:IsA("RemoteEvent") or shootRem:IsA("RemoteFunction")) then
		return shootRem
	end
	for _, d in ipairs(gun:GetDescendants()) do
		if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
			local ln = string.lower(d.Name)
			if ln:find("shoot", 1, true) or ln:find("fire", 1, true) then
				return d
			end
		end
	end
	local char = safeChar()
	if char and LocalPlayer then
		local wsChar = workspace:FindFirstChild(LocalPlayer.Name)
		local wsGun = wsChar and wsChar:FindFirstChild("Gun")
		local wsShoot = wsGun and wsGun:FindFirstChild("Shoot", true)
		if wsShoot then return wsShoot end
	end
	return nil
end

Ux.SWEEP_BACK, Ux.SWEEP_FWD, Ux.SWEEP_MIN_SPEED = 3, 3, 2

-- A moving target is hit by laying the shot segment along his running path: it starts
-- outside his body behind his current position and ends past the predicted position.
-- Recent positions per target. Measured movement is steadier than one replicated velocity sample.
Ux.posHistory = setmetatable({}, { __mode = "k" })
Ux.track(RunService.Heartbeat:Connect(function()
	if not isCurrentRun() or not (state.silentAim or state.bulletTp or state.autoShootMurd or state.killMurderer) then return end
	local now = os.clock()
	for _, plr in ipairs(Players:GetPlayers()) do
		local char = plr ~= LocalPlayer and plr.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		if hrp then
			local h = Ux.posHistory[hrp]
			if not h then h = {} Ux.posHistory[hrp] = h end
			table.insert(h, { t = now, p = hrp.Position })
			while h[1] and now - h[1].t > 0.15 do table.remove(h, 1) end
		end
	end
end))

function Ux.targetVelocity(hrp)
	local replicated = hrp.AssemblyLinearVelocity
	local h = Ux.posHistory[hrp]
	if h and #h >= 2 then
		local a, b = h[1], h[#h]
		local dt = b.t - a.t
		if dt > 0.05 and os.clock() - b.t < 0.1 then
			local v = (b.p - a.p) / dt
			-- A jump this large is a teleport, not movement.
			if v.Magnitude < 120 then
				-- Compare the first and second half of the window: a target that just changed
				-- direction is not going where the full-window average says, so lead less.
				local m = h[math.ceil(#h / 2)]
				if m and m ~= a and m ~= b then
					local va = Vector3.new(m.p.X - a.p.X, 0, m.p.Z - a.p.Z) / math.max(m.t - a.t, 0.01)
					local vb = Vector3.new(b.p.X - m.p.X, 0, b.p.Z - m.p.Z) / math.max(b.t - m.t, 0.01)
					if va.Magnitude > 3 and vb.Magnitude > 3 and va.Unit:Dot(vb.Unit) < 0.3 then
						return Vector3.new(vb.X * 0.5, v.Y, vb.Z * 0.5)
					end
				end
				return v
			end
		end
	end
	return replicated
end

-- The segment always starts outside the body and crosses the torso: a ray that begins
-- inside a part does not register that part.
function Ux.sweepShot(tHRP, predPos, originCF, clampToShooter)
	local char = tHRP.Parent
	local upper = char and (char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")) or tHRP
	local base = upper.Position
	local vel = Ux.targetVelocity(tHRP)
	local rise = (math.abs(vel.Y) > 4) and math.clamp(vel.Y, -50, 50) * 0.6 or 0
	local move = Vector3.new(vel.X, rise, vel.Z)
	local speed = move.Magnitude
	Ux.lastShotTarget = char and Players:GetPlayerFromCharacter(char)

	local dir, ahead
	local back = Ux.SWEEP_BACK
	if speed >= Ux.SWEEP_MIN_SPEED and speed < 200 then
		dir = move.Unit
		ahead = math.clamp(speed * (getNetworkRttSeconds() + 0.1), Ux.SWEEP_FWD, 10)
	else
		local me = safeHRP()
		local from = me and me.Position or originCF.Position
		local flat = Vector3.new(base.X - from.X, 0, base.Z - from.Z)
		dir = (flat.Magnitude > 0.1) and flat.Unit or tHRP.CFrame.LookVector
		ahead = 1.5
		if clampToShooter and flat.Magnitude > 0.1 then
			-- Target right next to you: do not start the segment behind your own back.
			back = math.clamp(flat.Magnitude - 0.5, 1.3, Ux.SWEEP_BACK)
		end
	end
	local startPos = base - dir * back
	local endPos = base + dir * ahead
	Ux.lastShotInfo = string.format("speed %.1f, ahead %.1f, rtt %.0f ms", speed, ahead, getNetworkRttSeconds() * 1000)
	return CFrame.lookAt(startPos, endPos), endPos, true
end

function Ux.logShotSent()
	local now = os.clock()
	if now - (Ux.shotSentLogAt or 0) < 0.8 then return end
	Ux.shotSentLogAt = now
	safeWarn("[uda] gun shot redirected: " .. tostring(Ux.lastShotInfo))
	local target, info = Ux.lastShotTarget, Ux.lastShotInfo
	if target then
		task.delay(1.2, function()
			local result = IsAlive(target, roles) and "MISS (target still alive)" or "HIT (target down)"
			safeWarn("[uda] shot result: " .. result .. " | " .. tostring(info))
		end)
	end
end

local function fireAtTarget(targetPlr, predPos, blatant, forceTp)
	if not targetPlr or not predPos or not targetPlr.Character then return false end
	local tHRP = targetPlr.Character:FindFirstChild("HumanoidRootPart")
	if not tHRP then return false end
	local gun = Equip("Gun") or (safeChar() and safeChar():FindFirstChild("Gun"))
	if not gun then return false end

	local handle = gun:FindFirstChild("Handle")
	if handle then
		local reload = handle:FindFirstChild("Reload")
		if reload and reload:IsA("Sound") and reload.Playing then return false end
	end

	local shootRem = findGunShootRemote(gun)
	if not shootRem then return false end

	local originCF, targetCF
	if blatant or forceTp or state.bulletTp then
		local o2, t2 = Ux.tpShot(targetPlr, predPos)
		if not o2 then return false end
		originCF, targetCF = o2, CFrame.new(t2)
	else
		originCF = getGunOriginCFrame(nil)
		targetCF = CFrame.new(predPos)
		local okB, o2, t2 = pcall(Ux.buildShot, targetPlr, predPos, originCF, "Gun Origin")
		if okB and o2 and t2 then
			originCF, targetCF = o2, CFrame.new(t2)
		else
			targetCF = CFrame.new(Ux.extendPast(originCF.Position, predPos))
		end
	end

	pcall(function()
		if shootRem:IsA("RemoteEvent") then
			shootRem:FireServer(originCF, targetCF)
		elseif shootRem:IsA("RemoteFunction") then
			shootRem:InvokeServer(originCF, targetCF)
		end
	end)
	Ux.logShotSent()
	return true
end

-- ===== Aim core: hook + cached targets + tap-to-shoot + 100% Hitchance Bullet TP =====
Ux.aim = { gunPos = nil, gunOrigin = nil, knifePos = nil, knifeTarget = nil, t = 0, originCF = nil }
Ux.hookRemotes = {}
Ux.lastShotSeen = 0
Ux.loggedShapes = {}

function Ux.refreshHookRemotes()
	local reg = {}
	local roots = {}
	local char = safeChar()
	local bp = LocalPlayer and LocalPlayer:FindFirstChildOfClass("Backpack")
	if char then table.insert(roots, char) end
	if bp then table.insert(roots, bp) end
	for _, root in ipairs(roots) do
		local gun = root:FindFirstChild("Gun")
		if gun then
			local sh = findGunShootRemote(gun)
			if sh then reg[sh] = "gun" end
		end
		local knife = root:FindFirstChild("Knife")
		if knife then
			local cands, named = {}, {}
			for _, d in ipairs(knife:GetDescendants()) do
				if (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) and d.Name ~= "HandleTouched" then
					table.insert(cands, d)
					if Ux.isThrowRemoteName(d.Name) then table.insert(named, d) end
				end
			end
			local useNamed = #named > 0
			for _, d in ipairs(useNamed and named or cands) do
				reg[d] = useNamed and "knife" or "knifeAny"
			end
		end
	end
	Ux.hookRemotes = reg
end

-- ===== Silent Aim core =====
-- Sheriff Silent Aim (your Gun): redirects the gun shot to the murderer, only while he is on screen
-- (and inside the FOV circle past 30 studs); otherwise the shot is left exactly as the game made it.
-- Fired from your own gun, so a wall in the way blocks the bullet. Bullet TP: any target, shot starts at the target (goes through walls).
function Ux.silentAimTarget()
	if state.bulletTp then
		-- Bullet TP: only a target inside the FOV circle. Nothing in the circle -> no target, the shot goes where the game aims (the middle).
		local ok, p, v = pcall(Ux.getMurdererAimTarget, false, config.silentAimLead, false, true, true)
		if ok and p and v then return p, v end
		-- roles unknown (no murderer found): fall back to the best player in the circle; never when a murderer is known
		if not Ux.getMurdererPlayer() then
			local ok2, p2, v2 = pcall(findBestTargetInFov, false, config.silentAimLead, true)
			if ok2 and p2 and v2 then return p2, v2 end
		end
		return nil, nil
	end
	local ok, p, v = pcall(Ux.getMurdererAimTarget, config.silentAimWallCheck == true, config.silentAimLead,
		config.silentAimFovOnly == true, true, false, config.silentAimBehind ~= false)
	if ok and p and v then return p, v end
	return nil, nil
end

-- Same line of fire, carried 4 studs past the predicted point so the shot cannot end in front of him.
function Ux.extendPast(originPos, aimPos)
	local d = aimPos - originPos
	if d.Magnitude < 0.5 then return aimPos end
	return aimPos + d.Unit * 4
end

-- Where the target's torso is right now, as the client sees it.
function Ux.currentTorsoPos(plr)
	local char = plr and plr.Character
	local upper = char and (char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("HumanoidRootPart"))
	return upper and (upper.Position + Vector3.new(0, 0.25, 0)) or nil
end

-- A straight shot only cares about the part of the lead that is sideways to the line of fire;
-- the part along it is irrelevant. The predicted point can be a few studs off the body when the
-- target is close, so the sideways part is aimed between "where he is" and "where he will be"
-- instead of fully at the guess. Returns the aim point and the sideways lead that was predicted.
function Ux.hedgeAim(originPos, curPos, predPos)
	if not curPos then return predPos, 0 end
	local toCur = curPos - originPos
	if toCur.Magnitude < 0.5 then return predPos, 0 end
	local u = toCur.Unit
	local delta = predPos - curPos
	local along = u * delta:Dot(u)
	local side = delta - along
	local m = side.Magnitude
	if m < 0.05 then return predPos, 0 end
	local h = math.clamp(tonumber(config.silentAimHitHalfWidth) or 1.5, 0.5, 4)
	-- Only the horizontal sideways part is hedged. A jump arc is predicted from known physics,
	-- so its vertical part is kept in full instead of being pulled back toward his current height.
	local sideV = Vector3.new(0, side.Y, 0)
	local sideH = side - sideV
	local mH = sideH.Magnitude
	local aim = curPos + along + sideV
	if mH > 0.05 then
		aim = aim + sideH.Unit * (mH - math.min(mH * 0.5, h * 0.8))
	end
	if (aim - originPos).Magnitude < 1.5 then aim = curPos end
	return aim, m
end

-- Sweep assist: the shot segment is laid along the target's own path (or along your line of fire
-- when he stands still), starting just outside his body and crossing his torso. Lead error and
-- jumps then matter much less, and a target right next to you cannot be missed by starting inside
-- his body. It is only used when the line of sight is clear from your gun to him and along the
-- whole segment, so a wall still blocks the shot. Returns nil when the plain shot should be used.
function Ux.trySweepAssist(plr, gunOrigin)
	Ux.sweepSkip = nil
	if config.silentAimSweep == false then Ux.sweepSkip = "turned off" return nil end
	local char = plr and plr.Character
	local tHRP = char and char:FindFirstChild("HumanoidRootPart")
	if not tHRP then Ux.sweepSkip = "no target body" return nil end
	local gunPos = gunOrigin.Position
	local range = math.clamp(tonumber(config.silentAimSweepDist) or 15, 5, 500)
	if (tHRP.Position - gunPos).Magnitude > range then Ux.sweepSkip = "out of range" return nil end
	local torso = Ux.currentTorsoPos(plr) or tHRP.Position
	local o2, t2 = Ux.sweepShot(tHRP, torso, gunOrigin, true)
	local startPos = o2.Position
	local seen = false
	for _, p in ipairs(Ux.shooterOrigins(gunPos)) do
		if hasLineOfSight(p, torso, char) and hasLineOfSight(p, startPos, char) then
			seen = true
			break
		end
	end
	if not seen then Ux.sweepSkip = "wall between you and him" return nil end
	if not hasLineOfSight(startPos, t2, char) then Ux.sweepSkip = "wall along the shot path" return nil end
	return o2, t2
end

function Ux.buildShot(plr, aimPos, gameOrigin, modeOverride)
	Ux.lastShotTarget = plr
	if plr and Ux.useTpShot(plr, modeOverride) then
		local o, t = Ux.tpShot(plr, aimPos)
		if o and t then
			Ux.lastShotInfo = string.format("TP shot (origin at the target), rtt %.0f ms", getNetworkRttSeconds() * 1000)
			return o, t
		end
	end
	local origin = (typeof(gameOrigin) == "CFrame") and gameOrigin or getGunOriginCFrame(nil)
	if plr then
		local okS, so, st = pcall(Ux.trySweepAssist, plr, origin)
		if okS and so and st then
			Ux.lastShotInfo = "sweep assist | " .. tostring(Ux.lastShotInfo)
			return so, st
		end
	end
	if plr then
		local torso = Ux.currentTorsoPos(plr)
		if torso and not hasLineOfSight(origin.Position, torso, plr.Character) then
			local okL, p = Ux.shooterHasLineOfSight(nil, torso, plr.Character)
			if okL and p then origin = CFrame.lookAt(p, torso) end
		end
	end
	local lateral = 0
	if plr then
		aimPos, lateral = Ux.hedgeAim(origin.Position, Ux.currentTorsoPos(plr), aimPos)
	end
	local dist = (aimPos - origin.Position).Magnitude
	local los = "unknown"
	if plr and plr.Character then
		los = hasLineOfSight(origin.Position, aimPos, plr.Character) and "clear" or "BLOCKED by a wall"
	end
	if plr then aimPos = Ux.extendPast(origin.Position, aimPos) end
	Ux.lastShotInfo = string.format("plain shot (sweep skipped: %s), distance %.0f studs, line of sight %s, lateral lead %.1f studs, rtt %.0f ms",
		tostring(Ux.sweepSkip or "n/a"), dist, los, lateral, getNetworkRttSeconds() * 1000)
	return origin, aimPos
end

function Ux.tapWorldPoint(screenPos)
	local cam = workspace.CurrentCamera
	if not cam or typeof(screenPos) ~= "Vector2" then return nil end
	local ray = cam:ViewportPointToRay(screenPos.X, screenPos.Y)
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local char = safeChar()
	params.FilterDescendantsInstances = char and { char } or {}
	local hit = workspace:Raycast(ray.Origin, ray.Direction * 500, params)
	return hit and hit.Position or (ray.Origin + ray.Direction * 500)
end

-- Where the game's own shot goes with no silent aim: the point under the aim center
-- (screen center on touch devices, mouse position on PC).
function Ux.screenCenterWorldPoint()
	local cam = workspace.CurrentCamera
	if not cam then return nil end
	return Ux.tapWorldPoint(getAimScreenCenter())
end

function Ux.fireGunShot(plr, aimPos)
	local char = safeChar()
	local gun = Equip("Gun") or (char and char:FindFirstChild("Gun"))
	if not gun then return false, "gun not found" end
	if gun.Parent ~= char then
		local deadline = os.clock() + 0.5
		while gun.Parent ~= char and os.clock() < deadline do task.wait() end
		if gun.Parent ~= char then return false, "gun did not equip" end
		task.wait(0.1)
	end
	local handle = gun:FindFirstChild("Handle")
	local reload = handle and handle:FindFirstChild("Reload")
	if reload and reload:IsA("Sound") and reload.Playing then return false, "gun is reloading" end
	local shootRem = findGunShootRemote(gun)
	if not shootRem then return false, "shoot remote not found" end
	local origin, target = Ux.buildShot(plr, aimPos, nil)
	local targetCF = CFrame.new(target)
	if shootRem:IsA("RemoteEvent") then
		shootRem:FireServer(origin, targetCF)
	else
		shootRem:InvokeServer(origin, targetCF)
	end
	Ux.logShotSent()
	return true
end

function Ux.looksLikeGunShoot(rem)
	local ok, res = pcall(function()
		local ln = string.lower(rem.Name)
		if not (ln:find("shoot", 1, true) or ln:find("fire", 1, true)) then return false end
		if not (rem:IsA("RemoteEvent") or rem:IsA("RemoteFunction")) then return false end
		local gun = rem:FindFirstAncestor("Gun")
		if not gun or not gun:IsA("Tool") then return false end
		local bp = LocalPlayer and LocalPlayer:FindFirstChildOfClass("Backpack")
		if gun.Parent ~= safeChar() and not (bp and gun.Parent == bp) then return false end
		return findGunShootRemote(gun) == rem
	end)
	return ok and res == true
end

function Ux.logShotNotRedirected(reason)
	local now = os.clock()
	if now - (Ux.shotLogAt or 0) < 0.8 then return end
	Ux.shotLogAt = now
	safeWarn("[uda] gun shot NOT redirected: " .. reason)
end

function Ux.installAimHook()
	if silentAimHooked then return true end
	if not hook_meta then return false end
	if type(getnamecallmethod) ~= "function" then
		Ux.warnOnce("nc", "[uda] getnamecallmethod is not available in this executor")
		return false
	end
	silentAimHooked = true
	local okHook, errHook = pcall(function()
		local oldNamecall
		local set_nc = (type(setnamecallmethod) == "function") and setnamecallmethod or nil
		-- Any x:Method() run inside this hook overwrites the pending namecall method,
		-- so it has to be restored before the original call is forwarded.
		local function forward(self, m, ...)
			if set_nc then
				set_nc(m)
				return oldNamecall(self, ...)
			end
			return self[m](self, ...)
		end
		oldNamecall = hook_meta(game, "__namecall", new_cclosure(function(self, ...)
			local m = get_nc_method()
			if (m == "FireServer" or m == "InvokeServer") and isCurrentRun() and not check_caller() then
				local kind = Ux.hookRemotes[self]
				if not kind and (state.silentAim or state.bulletTp) and Ux.looksLikeGunShoot(self) then
					Ux.hookRemotes[self] = "gun"
					kind = "gun"
				end
				if kind then
					local aim = Ux.aim
					local fresh = (os.clock() - aim.t) < 0.45
					if kind == "gun" then
						if state.silentAim or state.bulletTp then
							Ux.lastShotSeen = os.clock()
							local chance = math.clamp(tonumber(config.silentAimHitChance) or 100, 1, 100)
							local rollPass = (chance >= 100) or (math.random(1, 100) <= chance)
							local shotPlr, shotPos = nil, nil
							if rollPass then
								local okA, pl, ps = pcall(Ux.silentAimTarget)
								if okA then shotPlr, shotPos = pl, ps end
							end
							if shotPos then
								local firstArg = ...
								local okB, origin, target = pcall(Ux.buildShot, shotPlr, shotPos, firstArg)
								if okB and origin and target then
									Ux.logShotSent()
									return forward(self, m, origin, CFrame.new(target))
								end
							end
							Ux.logShotNotRedirected(rollPass
								and "murderer not found, not on screen, or past 30 studs and outside the FOV circle; shot left as the game made it"
								or ("hit chance roll failed at " .. tostring(chance) .. "%"))
							-- No target: the game's own shot goes out exactly as the game made it.
						end
					elseif state.knifeAimbot or state.knifeTp then
						local args = table.pack(...)
						local shape, simple = {}, true
						for i = 1, args.n do
							local ty = typeof(args[i])
							shape[i] = ty
							if ty ~= "CFrame" and ty ~= "Vector3" then simple = false end
						end
						if (kind == "knife" or kind == "knifeAny") and simple and args.n > 0 then
							Ux.knifeShape = shape
							Ux.learnedKnifeRemote = self
						end
						if fresh and aim.knifeTarget then
							Ux.lastThrowAt, Ux.lastThrowTarget = os.clock(), aim.knifeTarget
							if state.knifeTp then
								local tSnap = aim.knifeTarget
								task.delay(0.02, function() pcall(Ux.guaranteeKnifeHit, tSnap, nil) end)
								task.delay(0.08, function() pcall(Ux.guaranteeKnifeHit, tSnap, nil) end)
								task.delay(0.15, function() pcall(Ux.guaranteeKnifeHit, tSnap, nil) end)
							end
						end
						if fresh and aim.knifePos and aim.hrpPos then
							local hp, kp = aim.hrpPos, aim.knifePos
							local align = (state.knifeAimbot and config.knifeOriginAlign == true) or state.knifeTp
							local dirIdx, farIdx, farD = 0, 0, -1
							local modified = false
							for i = 1, args.n do
								local v = args[i]
								if shape[i] == "Vector3" then
									if v.Magnitude > 0.92 and v.Magnitude < 1.08 then
										dirIdx = i
									else
										local d = (v - hp).Magnitude
										if d > farD then farD, farIdx = d, i end
									end
								elseif shape[i] == "CFrame" then
									local d = (v.Position - hp).Magnitude
									if d <= 8 then
										local o = v.Position
										if align then
											local to = kp - o
											if to.Magnitude > Ux.KNIFE_SNAP + 0.5 then
												o = kp - to.Unit * Ux.KNIFE_SNAP
											end
										end
										if (kp - o).Magnitude > 0.05 then
											args[i] = CFrame.lookAt(o, kp)
											modified = true
										end
									elseif d > farD then
										farD, farIdx = d, i
									end
								end
							end
							local toTarget = kp - hp
							if dirIdx > 0 and toTarget.Magnitude > 0.05 then
								args[dirIdx] = toTarget.Unit
								modified = true
							end
							if farIdx > 0 then
								local dirU = (toTarget.Magnitude > 0.05) and toTarget.Unit or Vector3.new(0, 0, -1)
								args[farIdx] = (shape[farIdx] == "CFrame") and CFrame.lookAt(kp, kp + dirU) or kp
								modified = true
							end
							if modified then
								return forward(self, m, table.unpack(args, 1, args.n))
							end
						end
					end
				end
				return forward(self, m, ...)
			end
			return oldNamecall(self, ...)
		end))
	end)
	if not okHook then
		silentAimHooked = false
		safeWarn("[uda] aim hook failed: " .. tostring(errHook))
		return false
	end
	return true
end

-- A thrown knife may only be steered while its physics assembly contains nothing that belongs
-- to a character. Writing velocity or CFrame to an assembly that includes your own character
-- drags you along, which shows up as sliding and an invisible wall after a throw.
function Ux.isDetachedProjectile(part)
	if not part or not part.Parent then return false end
	local myChar = safeChar()
	local ok, parts = pcall(function() return part:GetConnectedParts(true) end)
	if not ok or type(parts) ~= "table" then return false end
	table.insert(parts, part)
	for _, p in ipairs(parts) do
		if myChar and p:IsDescendantOf(myChar) then return false end
		local model = p:FindFirstAncestorOfClass("Model")
		if model and model:FindFirstChildOfClass("Humanoid") then return false end
	end
	return true
end

-- The steered knife must not shove your own character on the way out of your hand.
function Ux.softenProjectile(top)
	local list = {}
	if top:IsA("BasePart") then table.insert(list, top) end
	for _, d in ipairs(top:GetDescendants()) do
		if d:IsA("BasePart") then table.insert(list, d) end
	end
	for _, p in ipairs(list) do
		pcall(function() p.CanCollide = false end)
	end
end

-- Knife TP: snaps the projectile directly into the target through walls and fires the damage remote
function Ux.homeKnifeProjectile(part, tPlr)
	local deadline = os.clock() + 2.4
	local lastTouch, touches = 0, 0
	local knife = safeChar() and safeChar():FindFirstChild("Knife")
	local dmgRem = Ux.findKnifeDamageRemote(knife)

	while part and part.Parent and os.clock() < deadline and isCurrentRun() and state.knifeTp and touches < 30 do
		if not Ux.isDetachedProjectile(part) then break end
		local tChar = tPlr.Character
		local tHRP = tChar and tChar:FindFirstChild("HumanoidRootPart")
		local tUpper = tChar and (tChar:FindFirstChild("UpperTorso") or tChar:FindFirstChild("Torso") or tHRP)
		local tHum = tChar and tChar:FindFirstChildOfClass("Humanoid")
		if not tHRP or not tHum or tHum.Health <= 0 then break end

		local targetPos = tUpper.Position + Vector3.new(0, 0.2, 0)
		local to = targetPos - part.Position

		if not part.Anchored then
			pcall(function()
				part.CFrame = CFrame.new(targetPos)
				part.AssemblyLinearVelocity = (to.Magnitude > 0.1 and to.Unit or Vector3.new(0, -1, 0)) * 140
			end)
		end

		if os.clock() - lastTouch > 0.03 then
			lastTouch = os.clock()
			touches = touches + 1
			if dmgRem and dmgRem:IsA("RemoteEvent") then
				pcall(function() dmgRem:FireServer(tUpper) end)
				pcall(function() dmgRem:FireServer(tHRP) end)
			end
			if fire_touch then
				pcall(function()
					fire_touch(part, tUpper, 0)
					fire_touch(part, tUpper, 1)
					fire_touch(part, tHRP, 0)
					fire_touch(part, tHRP, 1)
				end)
			end
		end
		RunService.Heartbeat:Wait()
	end
end

function Ux.steerKnifeProjectile(root, tPlr)
	local deadline = os.clock() + 1.6
	local prev = root.Position
	while root and root.Parent and os.clock() < deadline and isCurrentRun() and state.knifeAimbot do
		if not Ux.isDetachedProjectile(root) then break end
		local tChar = tPlr.Character
		local tHRP = tChar and tChar:FindFirstChild("HumanoidRootPart")
		local tUpper = tChar and (tChar:FindFirstChild("UpperTorso") or tChar:FindFirstChild("Torso") or tHRP)
		local tHum = tChar and tChar:FindFirstChildOfClass("Humanoid")
		if not tUpper or not tHum or tHum.Health <= 0 then break end
		local aimAt = tUpper.Position + Vector3.new(0, 0.25, 0)
		local pos = root.Position
		-- Closest point of this frame's path, so a fast knife cannot skip past the target.
		local seg = pos - prev
		local a = (seg.Magnitude > 0.01) and math.clamp((aimAt - prev):Dot(seg) / seg:Dot(seg), 0, 1) or 1
		if (prev + seg * a - aimAt).Magnitude <= Ux.KNIFE_HIT_RADIUS then
			local hrp = safeHRP()
			if not config.knifeWallCheck or (hrp and hasLineOfSight(hrp.Position, aimAt, tChar)) then
				Ux.guaranteeKnifeHit(tPlr, nil)
			end
			break
		end
		prev = pos
		if not root.Anchored then
			local to = aimAt - pos
			local spd = math.max(root.AssemblyLinearVelocity.Magnitude, Ux.getKnifeSpeed())
			if to.Magnitude > 0.05 then root.AssemblyLinearVelocity = to.Unit * spd end
		end
		RunService.Heartbeat:Wait()
	end
end

function Ux.handleThrownKnife(top, tPlr, blatant)
	local part, t0 = nil, os.clock()
	repeat
		if top:IsA("BasePart") then part = top else part = top:FindFirstChildWhichIsA("BasePart", true) end
		if not part then RunService.Heartbeat:Wait() end
	until part or not top.Parent or os.clock() - t0 > 0.4
	if not part or not part.Parent then return end

	-- The knife can still be welded to your hand for a moment after the throw.
	local waitStart = os.clock()
	while not Ux.isDetachedProjectile(part) do
		if not part.Parent or os.clock() - waitStart > 0.35 then
			Ux.warnOnce("knifeAttached", "[uda] thrown knife stayed attached to a character; steering skipped so your character is not moved")
			return
		end
		RunService.Heartbeat:Wait()
	end
	Ux.softenProjectile(top)
	local root = part.AssemblyRootPart or part

	if not blatant then
		-- Measure before steering, otherwise the steering speed is what gets measured.
		do
			local p0, c0 = root.Position, os.clock()
			task.wait(0.05)
			if not root.Parent then return end
			local sp = (root.Position - p0).Magnitude / math.max(os.clock() - c0, 0.01)
			if sp > 25 and sp < 600 then
				local first = (Ux.learnedKnifeSpeed == nil)
				Ux.learnedKnifeSpeed = sp
				if first then safePrint(string.format("[uda] knife speed measured: %.0f studs/s", sp)) end
			end
		end
		Ux.steerKnifeProjectile(root, tPlr)
	else
		Ux.homeKnifeProjectile(root, tPlr)
	end
end

Ux.projHandled = setmetatable({}, { __mode = "k" })

Ux.track(workspace.DescendantAdded:Connect(function(d)
	if not (state.knifeAimbot or state.knifeTp) then return end
	local target = Ux.lastThrowTarget
	if not target or os.clock() - (Ux.lastThrowAt or 0) > 1.5 then return end
	local top = d
	while top.Parent and top.Parent ~= workspace do top = top.Parent end
	if top.Parent ~= workspace or Ux.projHandled[top] then return end
	local nm = string.lower(top.Name)
	if not (nm:find("knife", 1, true) or nm:find("blade", 1, true) or nm:find("handle", 1, true)) then return end
	if Players:GetPlayerFromCharacter(top) then return end
	Ux.projHandled[top] = true
	task.spawn(Ux.handleThrownKnife, top, target, state.knifeTp == true)
end))

-- Targets for the hook, refreshed every frame while Silent Aim, Bullet TP, or Knife Aimbot/TP is on
Ux.track(RunService.Heartbeat:Connect(function()
	if not isCurrentRun() then return end
	local aim = Ux.aim
	if not state.silentAim and not state.bulletTp and not state.knifeAimbot and not state.knifeTp then
		aim.gunPos, aim.gunOrigin, aim.knifePos, aim.knifeTarget = nil, nil, nil, nil
		return
	end
	local now = os.clock()
	if now - (Ux.remoteScanAt or 0) > 0.35 then
		Ux.remoteScanAt = now
		pcall(Ux.refreshHookRemotes)
		pcall(Ux.bindGunActivated)
	end
	aim.t = now
	aim.gunPos, aim.gunOrigin, aim.knifePos, aim.knifeTarget = nil, nil, nil, nil
	if state.knifeAimbot or state.knifeTp then
		local okK, tPlr, pos = pcall(state.knifeTp and Ux.getKnifeTpTarget or Ux.getKnifeAimTarget)
		if okK and tPlr and pos then
			aim.knifePos = pos
			aim.knifeTarget = tPlr
		end
		local hrpNow = safeHRP()
		aim.hrpPos = hrpNow and hrpNow.Position or nil
	end
end))

-- Tap / click to shoot: if the game's own shot did not go through the hook, send one ourselves.
Ux.gunActivatedBound = setmetatable({}, { __mode = "k" })

-- A GUI object that covers this share of the screen or more is a tap catcher (the game's
-- "tap anywhere" layer), not a button the player meant to press.
Ux.BIG_GUI_FRACTION = 0.35

function Ux.bigGuiArea()
	local cam = workspace.CurrentCamera
	local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
	return vp.X * vp.Y * Ux.BIG_GUI_FRACTION
end

-- Emote, inventory and other game buttons must not count as a shot. Full-screen catcher
-- buttons do not count as buttons here, otherwise every tap would be ignored.
function Ux.tapOnButton(pos)
	local pg = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
	if not pg or typeof(pos) ~= "Vector2" then return false end
	local bigArea = Ux.bigGuiArea()
	for _, obj in ipairs(pg:GetGuiObjectsAtPosition(pos.X, pos.Y)) do
		if obj:IsA("GuiButton") and Ux.isEffectivelyVisible(obj) then
			local a = obj.AbsoluteSize
			if a.X * a.Y < bigArea then return true end
		end
	end
	return false
end

-- The engine marks a tap as "processed" when any GUI took it. If the only things that took it
-- are big game tap-catchers (nothing small and clickable, nothing of this script's own menu),
-- it is still a tap in the world.
function Ux.tapSunkByCatcher(pos)
	local pg = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
	if not pg or typeof(pos) ~= "Vector2" then return false end
	local bigArea = Ux.bigGuiArea()
	local sawBig = false
	for _, obj in ipairs(pg:GetGuiObjectsAtPosition(pos.X, pos.Y)) do
		local sg = obj:FindFirstAncestorOfClass("ScreenGui")
		if sg and Ux.isOwnGuiName(sg.Name) then return false end
		if (obj:IsA("GuiButton") or obj.Active) and Ux.isEffectivelyVisible(obj) then
			local a = obj.AbsoluteSize
			if a.X * a.Y < bigArea then return false end
			sawBig = true
		end
	end
	return sawBig
end

-- Tap diagnostics, only while Silent Aim or Bullet TP is on, at most one line per half second.
function Ux.tapLog(msg)
	if not (state.silentAim or state.bulletTp) then return end
	local now = os.clock()
	if now - (Ux.tapLogAt or 0) < 0.5 then return end
	Ux.tapLogAt = now
	safeWarn("[uda] tap: " .. tostring(msg))
end

function Ux.onShootTap()
	if not isCurrentRun() or (not state.silentAim and not state.bulletTp) then return end
	if not config.silentAimTapShoot and not state.bulletTp then
		Ux.tapLog("ignored, Silent Aim Tap To Shoot is turned off in the menu")
		return
	end
	local char = safeChar()
	-- Only while the gun is in your hand: a tap never pulls it out of the backpack.
	if not (char and char:FindFirstChild("Gun")) then
		Ux.tapLog("ignored, the gun is not in your hand")
		return
	end
	if Ux.tapOnButton(Ux.lastTapPos) then
		Ux.tapLog("ignored, it landed on a small visible GUI button")
		return
	end
	local tapAt = os.clock()
	if tapAt - (Ux.lastTapAt or 0) < 0.15 then return end
	Ux.lastTapAt = tapAt
	local tapPos = Ux.lastTapPos
	task.delay(0.1, function()
		if not isCurrentRun() or (not state.silentAim and not state.bulletTp) then return end
		if Ux.lastShotSeen >= tapAt then return end
		local plr, aimPos = Ux.silentAimTarget()
		if not aimPos then
			plr = nil
			aimPos = Ux.screenCenterWorldPoint()
		end
		if not aimPos then
			Ux.tapLog("no camera or no point under the screen center")
			return
		end
		local okF, fired, why = pcall(Ux.fireGunShot, plr, aimPos)
		if not okF then
			Ux.tapLog("shot failed: " .. tostring(fired))
		elseif not fired then
			Ux.tapLog("shot not sent: " .. tostring(why))
		else
			Ux.tapLog("the game sent no shot, fired one at " .. (plr and "the murderer" or "the screen center"))
		end
	end)
end

function Ux.bindGunActivated()
	local function bind(root)
		local gun = root and root:FindFirstChild("Gun")
		if gun and gun:IsA("Tool") and not Ux.gunActivatedBound[gun] then
			Ux.gunActivatedBound[gun] = true
			Ux.track(gun.Activated:Connect(function() Ux.onShootTap() end))
		end
	end
	bind(safeChar())
	bind(LocalPlayer and LocalPlayer:FindFirstChildOfClass("Backpack"))
end

Ux.track(UserInputService.TouchTap:Connect(function(positions, processed)
	if positions and positions[1] then Ux.lastTapPos = positions[1] end
	if not processed then
		Ux.onShootTap()
	elseif Ux.tapSunkByCatcher(Ux.lastTapPos) then
		Ux.onShootTap()
	else
		Ux.tapLog("ignored, the engine says a GUI took it")
	end
end))

-- The engine's TouchTap only fires for a perfectly still finger, so many real taps never reach it.
-- A touch that ends within TAP_MAX_TIME seconds and moved less than TAP_MAX_MOVE pixels counts too.
Ux.TAP_MAX_TIME, Ux.TAP_MAX_MOVE = 0.45, 35
Ux.touchDown = setmetatable({}, { __mode = "k" })

Ux.track(UserInputService.InputBegan:Connect(function(input, processed)
	local ut = input.UserInputType
	if ut == Enum.UserInputType.Touch or ut == Enum.UserInputType.MouseButton1 then
		Ux.lastTapPos = Vector2.new(input.Position.X, input.Position.Y)
	end
	if ut == Enum.UserInputType.Touch then
		Ux.touchDown[input] = { t = os.clock(), pos = Vector2.new(input.Position.X, input.Position.Y), processed = processed }
	end
	if not processed and ut == Enum.UserInputType.MouseButton1 then
		Ux.onShootTap()
	end
end))

Ux.track(UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType ~= Enum.UserInputType.Touch then return end
	local rec = Ux.touchDown[input]
	if not rec then return end
	Ux.touchDown[input] = nil
	if not (state.silentAim or state.bulletTp) then return end
	local moved = (Vector2.new(input.Position.X, input.Position.Y) - rec.pos).Magnitude
	if os.clock() - rec.t > Ux.TAP_MAX_TIME or moved > Ux.TAP_MAX_MOVE then return end
	Ux.lastTapPos = rec.pos
	if not rec.processed or Ux.tapSunkByCatcher(rec.pos) then
		Ux.onShootTap()
	end
end))

-- Blatant murderer shooter
function Ux.blatantShootMurderer()
	local char = safeChar()
	if not char then return false end
	local gun = Equip("Gun") or char:FindFirstChild("Gun")
	if not gun then return false end
	local murd = Ux.getMurdererPlayer()
	if not murd or not IsAlive(murd, roles) then return false end
	local mChar = murd.Character
	local mHRP = mChar and mChar:FindFirstChild("HumanoidRootPart")
	local mHum = mChar and mChar:FindFirstChildOfClass("Humanoid")
	if not mHRP or not mHum then return false end

	local handle = gun:FindFirstChild("Handle")
	local reload = handle and handle:FindFirstChild("Reload")
	if reload and reload:IsA("Sound") and reload.Playing then return false end

	local shootRem = findGunShootRemote(gun)
	if not shootRem then return false end

	local predPos = resolveTargetPosition(murd, config.silentAimLead, true) or mHRP.Position
	local rootAttachment = mHRP:FindFirstChild("RootAttachment")
	local originCF = rootAttachment and (rootAttachment.WorldCFrame * CFrame.new(0, 1.5, 0)) or (mHRP.CFrame * CFrame.new(0, 1.5, 0))

	if shootRem:IsA("RemoteEvent") then
		shootRem:FireServer(originCF, CFrame.new(predPos))
	elseif shootRem:IsA("RemoteFunction") then
		task.spawn(function() pcall(function() shootRem:InvokeServer(originCF, CFrame.new(predPos)) end) end)
	end
	return true
end

-- Face Threat Loop
Ux.track(RunService.Heartbeat:Connect(function()
	if not isCurrentRun() or not state.faceThreat then return end
	local char = safeChar()
	local hrp = safeHRP()
	if not char or not hrp then return end

	pcall(function()
		local threatPlr = (Murderer and Murderer ~= LocalPlayer.Name and Players:FindFirstChild(Murderer))
			or findBestTargetInFov(false, 0.1, false)
		local tHRP = threatPlr and threatPlr.Character and threatPlr.Character:FindFirstChild("HumanoidRootPart")
		if tHRP then
			local lookFlat = Vector3.new(tHRP.Position.X, hrp.Position.Y, tHRP.Position.Z)
			hrp.CFrame = CFrame.lookAt(hrp.Position, lookFlat)
		end
	end)
end))

-- Troll Tools: Fake Korblox & Headless, Toys, Emotes
local korbloxSaved = {}
local headlessSaved = {}

local function setFakeKorblox(enable)
	local char = safeChar()
	if not char then return end
	if enable then
		for _, name in ipairs({ "RightLowerLeg", "RightFoot", "Right Leg" }) do
			local p = char:FindFirstChild(name)
			if p and p:IsA("BasePart") and not korbloxSaved[p] then
				korbloxSaved[p] = { t = p.Transparency, n = p.Name }
				p.Transparency = 1
				for _, child in ipairs(p:GetChildren()) do
					if child:IsA("Decal") or child:IsA("SpecialMesh") then
						child:SetAttribute("_UdaHidden", true)
						child.Transparency = (child:IsA("Decal")) and 1 or child.Transparency
					end
				end
			end
		end
	else
		for p, info in pairs(korbloxSaved) do
			if p and p.Parent then
				p.Transparency = info.t or 0
			end
		end
		table.clear(korbloxSaved)
	end
end

local function setFakeHeadless(enable)
	local char = safeChar()
	if not char then return end
	local head = char:FindFirstChild("Head")
	if not head or not head:IsA("BasePart") then return end
	if enable then
		if not headlessSaved[head] then
			headlessSaved[head] = head.Transparency
		end
		head.Transparency = 1
		for _, child in ipairs(head:GetDescendants()) do
			if child:IsA("Decal") then
				child.Transparency = 1
			elseif child:IsA("SpecialMesh") then
				child.Scale = Vector3.zero
			end
		end
	else
		if headlessSaved[head] ~= nil then
			head.Transparency = headlessSaved[head]
			headlessSaved[head] = nil
		end
		for _, child in ipairs(head:GetDescendants()) do
			if child:IsA("Decal") then
				child.Transparency = 0
			elseif child:IsA("SpecialMesh") then
				child.Scale = Vector3.one
			end
		end
	end
end

local function triggerToy(toyName)
	pcall(function()
		local bp = LocalPlayer and LocalPlayer:FindFirstChildOfClass("Backpack")
		local char = safeChar()
		local hum = safeHum()
		local tool = (char and char:FindFirstChild(toyName)) or (bp and bp:FindFirstChild(toyName))
		if tool and tool:IsA("Tool") and hum then
			hum:EquipTool(tool)
			task.wait(0.05)
			tool:Activate()
			return
		end
		for _, rem in ipairs(ReplicatedStorage:GetDescendants()) do
			if rem:IsA("RemoteEvent") then
				local ln = string.lower(rem.Name)
				if ln:find("toy") or ln:find("bomb") or ln:find("snowball") or ln:find("spray") then
					pcall(function() rem:FireServer(toyName) end)
				end
			end
		end
	end)
end

-- Role & Map Vote Banners
local function showRoleBanner(roleName)
	local guiParent = getSafeGuiParent()
	local existing = guiParent:FindFirstChild("_RoleNotif")
	if existing then existing:Destroy() end
	local sg = Instance.new("ScreenGui")
	sg.Name = "_RoleNotif"
	sg.ResetOnSpawn = false
	sg.IgnoreGuiInset = true
	sg.DisplayOrder = 150
	sg.Parent = guiParent

	local text, color = "YOU ARE INNOCENT", Color3.fromRGB(76, 215, 134)
	if roleName == "Murderer" then
		text, color = "YOU ARE THE MURDERER", Color3.fromRGB(255, 65, 65)
	elseif roleName == "Sheriff" or roleName == "Hero" then
		text, color = "YOU ARE THE SHERIFF", Color3.fromRGB(75, 145, 255)
	end

	local frame = Instance.new("Frame")
	frame.Size = UDim2.fromOffset(300, 52)
	frame.Position = UDim2.new(0.5, 0, 0, 68)
	frame.AnchorPoint = Vector2.new(0.5, 0)
	frame.BackgroundColor3 = Color3.fromRGB(14, 17, 25)
	frame.BorderSizePixel = 0
	frame.Parent = sg
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

	local st = Instance.new("UIStroke")
	st.Color = color
	st.Thickness = 1.4
	st.Parent = frame

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -16, 1, 0)
	lbl.Position = UDim2.fromOffset(8, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = color
	lbl.TextSize = 16
	lbl.Font = Enum.Font.GothamBold
	lbl.Parent = frame

	task.delay(3, function()
		if sg and sg.Parent then sg:Destroy() end
	end)
end

local _cachedEmoteRemote = nil
local function fireEmote(emoteName)
	local name = tostring(emoteName or "dab")
	local firedBindable = false
	pcall(function()
		local remotes = ReplicatedStorage:FindFirstChild("Remotes")
		local misc = remotes and remotes:FindFirstChild("Misc")
		local pe = misc and misc:FindFirstChild("PlayEmote")
		if pe and pe:IsA("BindableEvent") then
			pe:Fire(name)
			firedBindable = true
		elseif pe and pe:IsA("RemoteEvent") then
			pe:FireServer(name)
			firedBindable = true
		end
	end)
	if firedBindable then return end
	pcall(function()
		if not _cachedEmoteRemote or not _cachedEmoteRemote.Parent then
			for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
				if v:IsA("RemoteEvent") and string.find(string.lower(tostring(v.Name)), "emote") then
					_cachedEmoteRemote = v
					break
				end
			end
		end
		if _cachedEmoteRemote then
			local ok = pcall(function() _cachedEmoteRemote:FireServer(name) end)
			if not ok then pcall(function() _cachedEmoteRemote:FireServer({ EmoteName = name }) end) end
		end
	end)
end

local rcRideConnection = nil
local function findRCCar()
	if not LocalPlayer then return nil end
	local pet = workspace:FindFirstChild("PetContainer")
	if pet then
		local cars = pet:FindFirstChild("RCCars")
		if cars then
			local owned = cars:FindFirstChild(LocalPlayer.Name) or cars:FindFirstChild(LocalPlayer.Name .. "'s RCCar")
			if owned then return owned end
			for _, obj in ipairs(cars:GetChildren()) do
				if obj:IsA("Model") or obj:IsA("BasePart") then return obj end
			end
		end
	end
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("Model") and string.find(string.lower(tostring(obj.Name)), "rccar", 1, true) then
			return obj
		end
	end
	return nil
end

local function MountRCCar()
	if rcRideConnection then rcRideConnection:Disconnect() rcRideConnection = nil end
	local car = findRCCar()
	if not car then return false end
	local hum = safeHum()
	local body = car:IsA("BasePart") and car or car:FindFirstChildWhichIsA("BasePart", true)
	if not hum or not body then return false end
	hum.Sit = true
	rcRideConnection = RunService.Heartbeat:Connect(function()
		if not isCurrentRun() or not state.rcActive or not body or not body.Parent then
			if rcRideConnection then rcRideConnection:Disconnect() rcRideConnection = nil end
			return
		end
		pcall(function()
			local h = safeHRP()
			if h then
				h.CFrame = body.CFrame * CFrame.new(0, 2.2, 0)
				h.AssemblyLinearVelocity = body.AssemblyLinearVelocity
			end
		end)
	end)
	return true
end

local function DismountRCCar()
	if rcRideConnection then rcRideConnection:Disconnect() rcRideConnection = nil end
	local hum = safeHum()
	if hum then
		hum.Sit = false
		pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
	end
end

local function findDroppedBomb()
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") then
			local lower = string.lower(tostring(obj.Name))
			if lower == "fakebomb" or lower == "prankbomb" or lower:find("bomb", 1, true) then
				local held = false
				for _, plr in ipairs(Players:GetPlayers()) do
					if plr.Character and obj:IsDescendantOf(plr.Character) then
						held = true
						break
					end
				end
				if not held then return obj end
			end
		end
	end
	return nil
end

-- ===== Compact Top Map Vote Notification & Single-Stand Auto Vote =====
Ux.voteTarget = nil
Ux.voteVotedForSig = nil
Ux.votePadsVisible = false
Ux.votePadCache = {}
Ux.voteCards = nil

local function isValidMapThumbnail(imgStr, inst)
	if type(imgStr) ~= "string" or imgStr == "" or imgStr == "rbxassetid://0" then
		return false
	end
	local low = string.lower(imgStr)
	if low:find("type=avatar", 1, true) or low:find("headshot", 1, true) then return false end
	if low:find("shirt", 1, true) or low:find("pants", 1, true) then return false end
	if inst and inst:IsA("GuiObject") then
		local sz = inst.AbsoluteSize
		if sz.X > 0 and sz.Y > 0 then
			if sz.X < 24 or sz.Y < 24 then return false end
			if sz.X / math.max(1, sz.Y) < 0.5 then return false end
		end
	end
	return true
end

function Ux.isEffectivelyVisible(inst)
	local cur = inst
	while cur and cur ~= game do
		if cur:IsA("GuiObject") and not cur.Visible then return false end
		if cur:IsA("ScreenGui") and not cur.Enabled then return false end
		cur = cur.Parent
	end
	return true
end

function Ux.isOwnGuiName(n)
	return string.sub(n, 1, 4) == "_Uda" or string.sub(n, 1, 3) == "Uda" or n == "_RoleNotif"
end

function Ux.findVotePad(i)
	local cached = Ux.votePadCache[i]
	if cached and cached.Parent then return cached end
	local pad = workspace:FindFirstChild("VotePad" .. i, true)
	Ux.votePadCache[i] = pad
	return pad
end

function Ux.cleanVoteText(s)
	s = tostring(s or "")
	s = s:gsub("<[^>]*>", "")
	s = s:gsub("^%s+", ""):gsub("%s+$", "")
	return s
end

Ux.cachedVotingContainer = nil
Ux.lastVoteGuiSearchAt = 0

function Ux.findLiveVotingGuiContainer()
	local cached = Ux.cachedVotingContainer
	if cached and cached.Parent and Ux.isEffectivelyVisible(cached) then
		return cached
	end

	local now = os.clock()
	if now - Ux.lastVoteGuiSearchAt < 1.2 then
		return nil
	end
	Ux.lastVoteGuiSearchAt = now

	if not LocalPlayer then return nil end
	local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	if not pg then return nil end

	for _, sg in ipairs(pg:GetChildren()) do
		if sg:IsA("ScreenGui") and sg.Enabled and not Ux.isOwnGuiName(sg.Name) then
			for _, desc in ipairs(sg:GetDescendants()) do
				if desc:IsA("GuiObject") then
					local n = string.lower(desc.Name)
					local hit = nil
					if n:find("mapvot", 1, true) or n == "voting" or n == "mapvote" or n:find("votemap", 1, true) then
						hit = desc
					elseif (desc:IsA("TextLabel") or desc:IsA("TextButton")) and desc.Text ~= "" and #desc.Text <= 40 then
						local txt = string.lower(Ux.cleanVoteText(desc.Text))
						if txt:find("vote for a map", 1, true) or txt:find("map voting", 1, true)
							or txt:find("vote for next map", 1, true) or txt:find("vote for the next map", 1, true)
							or txt:find("choose a map", 1, true) or txt:find("vote map", 1, true) then
							hit = desc.Parent or desc
						end
					end
					if hit and Ux.isEffectivelyVisible(hit) then
						Ux.cachedVotingContainer = hit
						return hit
					end
				end
			end
		end
	end
	Ux.cachedVotingContainer = nil
	return nil
end

function Ux.pickCardImage(card)
	local best, bestArea = nil, -1
	local function consider(d)
		if (d:IsA("ImageLabel") or d:IsA("ImageButton")) and d.Image ~= "" then
			local nm = string.lower(d.Name)
			if not nm:find("shirt", 1, true) and not nm:find("avatar", 1, true) and not nm:find("check", 1, true)
				and isValidMapThumbnail(d.Image, d) then
				local sz = d.AbsoluteSize
				local area = sz.X * sz.Y
				if area > bestArea then best, bestArea = d.Image, area end
			end
		end
	end
	consider(card)
	for _, d in ipairs(card:GetDescendants()) do consider(d) end
	return best
end

function Ux.readGuiCard(child)
	if not child:IsA("GuiObject") or not Ux.isEffectivelyVisible(child) then return nil end
	local mapName, hinted, voteNum = nil, nil, nil
	for _, d in ipairs(child:GetDescendants()) do
		if (d:IsA("TextLabel") or d:IsA("TextButton")) and d.Text ~= "" and Ux.isEffectivelyVisible(d) then
			local clean = Ux.cleanVoteText(d.Text)
			local low = string.lower(clean)
			local num = clean:match("^(%d+)$") or low:match("^(%d+)%s*votes?$") or low:match("^votes?:?%s*(%d+)$")
			if num then
				voteNum = tonumber(num)
			elseif #clean > 1 and #clean <= 32 and not low:find("vote for", 1, true) and low ~= "vote" and low ~= "votes" and not low:find("voting", 1, true) then
				local dn = string.lower(d.Name)
				if dn:find("map", 1, true) or dn:find("name", 1, true) then hinted = clean end
				mapName = clean
			end
		end
	end
	if child:IsA("TextButton") and child.Text ~= "" then
		local clean = Ux.cleanVoteText(child.Text)
		local low = string.lower(clean)
		if not mapName and #clean > 1 and #clean <= 32 and not low:find("vote", 1, true) and not clean:match("^%d+$") then
			mapName = clean
		end
	end
	mapName = hinted or mapName
	if not mapName then return nil end
	return { x = child.AbsolutePosition.X, name = mapName, votes = voteNum, image = Ux.pickCardImage(child) }
end

function Ux.extractGuiVoteCards(guiContainer)
	if not guiContainer then return nil end
	local function level(parent, depth)
		local cards, seen = {}, {}
		for _, child in ipairs(parent:GetChildren()) do
			local c = Ux.readGuiCard(child)
			if c then
				local key = string.lower(c.name)
				if not seen[key] then
					seen[key] = true
					table.insert(cards, c)
				end
			end
		end
		if #cards >= 2 then return cards end
		if depth < 3 then
			for _, child in ipairs(parent:GetChildren()) do
				if child:IsA("GuiObject") then
					local r = level(child, depth + 1)
					if r then return r end
				end
			end
		end
		return nil
	end
	local cards = level(guiContainer, 0)
	if not cards then return nil end
	table.sort(cards, function(a, b) return a.x < b.x end)
	local out = {}
	for i = 1, math.min(3, #cards) do
		out[i] = { name = cards[i].name, votes = cards[i].votes, image = cards[i].image }
	end
	return out
end

function Ux.readVotePad(pad)
	local texts, images, seen = {}, {}, {}
	local function addText(s, src)
		s = Ux.cleanVoteText(s)
		if s ~= "" and #s <= 45 and not seen[s] then
			seen[s] = true
			table.insert(texts, { text = s, src = src })
		end
	end
	local function addImg(id, src)
		id = tostring(id or "")
		if isValidMapThumbnail(id, nil) then
			table.insert(images, { id = id, src = src })
		end
	end

	local containers = { pad }
	pcall(function()
		local pg = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
		if pg then
			for _, sg in ipairs(pg:GetChildren()) do
				if sg:IsA("SurfaceGui") and sg.Adornee and (sg.Adornee == pad or sg.Adornee:IsDescendantOf(pad)) then
					table.insert(containers, sg)
				end
			end
		end
	end)

	local n = 0
	for _, root in ipairs(containers) do
		for _, d in ipairs(root:GetDescendants()) do
			n = n + 1
			if n > 250 then break end
			if d:IsA("TextLabel") or d:IsA("TextButton") then
				addText(d.Text, d.Name)
			elseif d:IsA("StringValue") then
				addText(d.Value, d.Name)
			elseif d:IsA("ImageLabel") or d:IsA("ImageButton") then
				addImg(d.Image, d.Name)
			elseif d:IsA("Decal") or d:IsA("Texture") then
				addImg(d.Texture, d.Name)
			end
		end
	end
	for k, v in pairs(pad:GetAttributes()) do
		if type(v) == "string" then addText(v, "@" .. tostring(k)) end
	end
	return texts, images
end

function Ux.getVotePadPart(pad)
	if not pad then return nil end
	if pad:IsA("BasePart") then return pad end
	local best, bestVol = nil, -1
	for _, d in ipairs(pad:GetDescendants()) do
		if d:IsA("BasePart") and d:FindFirstChildOfClass("TouchTransmitter") then return d end
	end
	for _, d in ipairs(pad:GetDescendants()) do
		if d:IsA("BasePart") then
			local vol = d.Size.X * d.Size.Y * d.Size.Z
			if vol > bestVol then best, bestVol = d, vol end
		end
	end
	return best
end

function Ux.collectPadInfos()
	local raw, found = {}, 0
	for i = 1, 3 do
		local pad = Ux.findVotePad(i)
		if pad then
			found = found + 1
			local texts, images = Ux.readVotePad(pad)
			raw[i] = { texts = texts, images = images }
		end
	end
	if found == 0 then return nil end

	local textCount, imgCount = {}, {}
	for i = 1, 3 do
		local r = raw[i]
		if r then
			for _, t in ipairs(r.texts) do
				local k = string.lower(t.text)
				textCount[k] = (textCount[k] or 0) + 1
			end
			for _, im in ipairs(r.images) do
				imgCount[im.id] = (imgCount[im.id] or 0) + 1
			end
		end
	end

	local skip = { vote = true, votes = true, active = true, ["votes:"] = true, ["map voting"] = true }
	local infos, named = {}, 0
	for i = 1, 3 do
		local r = raw[i]
		if r then
			local info = {}
			for _, t in ipairs(r.texts) do
				local low = string.lower(t.text)
				local num = t.text:match("^(%d+)$") or low:match("^(%d+)%s*votes?$") or low:match("^votes?:?%s*(%d+)$")
				if num then
					info.votes = info.votes or tonumber(num)
				elseif not info.name and not skip[low] and not low:find("adorn", 1, true) and (found < 2 or textCount[low] < found) then
					info.name = t.text
				end
			end
			for _, im in ipairs(r.images) do
				if found < 2 or imgCount[im.id] < found then
					info.image = im.id
					break
				end
			end
			if info.name then named = named + 1 end
			infos[i] = info
		end
	end
	if named < 2 then return nil end
	return infos
end

function Ux.collectVoteInfo()
	local liveGui = Ux.findLiveVotingGuiContainer()
	local cards = liveGui and Ux.extractGuiVoteCards(liveGui) or nil
	if cards then
		local needPad = false
		for i = 1, #cards do
			if not cards[i].image then needPad = true end
		end
		if needPad then
			for i = 1, 3 do
				local pad = Ux.findVotePad(i)
				if pad then
					local texts, images = Ux.readVotePad(pad)
					if #images == 1 then
						for _, t in ipairs(texts) do
							local low = string.lower(t.text)
							for _, c in ipairs(cards) do
								if not c.image and string.lower(c.name) == low then
									c.image = images[1].id
								end
							end
						end
					end
				end
			end
		end
		return cards, true
	end
	return Ux.collectPadInfos(), false
end

function Ux.resolveVotePad(idx)
	local nm = Ux.voteCardNames and Ux.voteCardNames[idx]
	if nm and nm ~= "" then
		local low = string.lower(nm)
		for i = 1, 3 do
			local pad = Ux.findVotePad(i)
			if pad then
				local texts = Ux.readVotePad(pad)
				for _, t in ipairs(texts) do
					if string.lower(t.text) == low then return pad end
				end
			end
		end
	end
	return Ux.findVotePad(idx)
end

function Ux.selectVoteCard(i)
	Ux.voteTarget = i
	Ux.voteVotedForSig = nil
	if Ux.voteCards then
		for idx, card in ipairs(Ux.voteCards) do
			pcall(function()
				card.stroke.Color = (idx == i) and Color3.fromHex("9B96DB") or Color3.fromHex("2A2A32")
				card.stroke.Thickness = (idx == i) and 1.8 or 1
			end)
		end
	end
	safePrint("[uda] map vote: chose pad " .. i)
end

local function clearMapVoteBanner()
	if mapVoteHideTask then task.cancel(mapVoteHideTask) mapVoteHideTask = nil end
	if mapVoteNotifGui then
		pcall(function() mapVoteNotifGui:Destroy() end)
		mapVoteNotifGui = nil
		mapVoteNotifLabel = nil
	end
	Ux.voteCards = nil
	Ux.voteSig = nil
	Ux.voteCardNames = nil
end

local function buildMapVoteGui()
	local gui = Instance.new("ScreenGui")
	gui.Name = "_UdaMapVoteNotif"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 120
	gui.Parent = getSafeGuiParent()

	local frame = Instance.new("Frame")
	frame.Name = "Banner"
	frame.Size = UDim2.fromOffset(318, 64)
	frame.Position = UDim2.new(0.5, 0, 0, 38)
	frame.AnchorPoint = Vector2.new(0.5, 0)
	frame.BackgroundColor3 = Color3.fromHex("0E0E12")
	frame.BackgroundTransparency = 0.1
	frame.BorderSizePixel = 0
	frame.Parent = gui
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)
	local bStroke = Instance.new("UIStroke")
	bStroke.Color = Color3.fromHex("2E2E38")
	bStroke.Thickness = 1
	bStroke.Parent = frame

	local head = Instance.new("TextLabel")
	head.BackgroundTransparency = 1
	head.Size = UDim2.new(1, -12, 0, 14)
	head.Position = UDim2.fromOffset(6, 3)
	head.Font = Enum.Font.GothamBold
	head.TextSize = 10
	head.TextColor3 = Color3.fromHex("B1E4FA")
	head.TextXAlignment = Enum.TextXAlignment.Center
	head.Text = "MAP VOTE (TAP TO AUTO-VOTE)"
	head.Parent = frame
	mapVoteNotifLabel = head

	local cards = {}
	for i = 1, 3 do
		local btn = Instance.new("TextButton")
		btn.Name = "Pad" .. i
		btn.Text = ""
		btn.AutoButtonColor = false
		btn.Size = UDim2.fromOffset(98, 40)
		btn.Position = UDim2.fromOffset(6 + (i - 1) * 104, 19)
		btn.BackgroundColor3 = Color3.fromHex("16161B")
		btn.BorderSizePixel = 0
		btn.Parent = frame
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
		local stroke = Instance.new("UIStroke")
		stroke.Color = Color3.fromHex("2A2A32")
		stroke.Thickness = 1
		stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		stroke.Parent = btn

		local img = Instance.new("ImageLabel")
		img.Size = UDim2.fromOffset(32, 32)
		img.Position = UDim2.fromOffset(4, 4)
		img.BackgroundColor3 = Color3.fromHex("202028")
		img.BorderSizePixel = 0
		img.ScaleType = Enum.ScaleType.Crop
		img.Image = ""
		img.Parent = btn
		Instance.new("UICorner", img).CornerRadius = UDim.new(0, 5)

		local fallbackBadge = Instance.new("TextLabel")
		fallbackBadge.BackgroundTransparency = 1
		fallbackBadge.Size = UDim2.fromScale(1, 1)
		fallbackBadge.Font = Enum.Font.GothamBold
		fallbackBadge.TextSize = 11
		fallbackBadge.TextColor3 = Color3.fromHex("9B96DB")
		fallbackBadge.Text = "#" .. i
		fallbackBadge.Parent = img

		local nameLbl = Instance.new("TextLabel")
		nameLbl.BackgroundTransparency = 1
		nameLbl.Size = UDim2.new(1, -40, 0, 20)
		nameLbl.Position = UDim2.fromOffset(38, 3)
		nameLbl.Font = Enum.Font.GothamBold
		nameLbl.TextSize = 10
		nameLbl.TextXAlignment = Enum.TextXAlignment.Left
		nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
		nameLbl.TextColor3 = Color3.fromHex("EDEDF3")
		nameLbl.Text = "Map " .. i
		nameLbl.Parent = btn

		local voteLbl = Instance.new("TextLabel")
		voteLbl.BackgroundTransparency = 1
		voteLbl.Size = UDim2.new(1, -40, 0, 14)
		voteLbl.Position = UDim2.fromOffset(38, 22)
		voteLbl.Font = Enum.Font.GothamMedium
		voteLbl.TextSize = 9
		voteLbl.TextXAlignment = Enum.TextXAlignment.Left
		voteLbl.TextColor3 = Color3.fromHex("9B96DB")
		voteLbl.Text = "0 votes"
		voteLbl.Parent = btn

		btn.Activated:Connect(function() Ux.selectVoteCard(i) end)
		cards[i] = { btn = btn, stroke = stroke, img = img, fallbackBadge = fallbackBadge, nameLbl = nameLbl, voteLbl = voteLbl }
	end
	mapVoteNotifGui = gui
	Ux.voteCards = cards
	if Ux.voteTarget then Ux.selectVoteCard(Ux.voteTarget) end
end

local function checkMapVoteState()
	local now = os.clock()
	local activeMap = TargetModel("Map")
	if (Murderer and Murderer ~= "") or (Sheriff and Sheriff ~= "") or activeMap ~= nil then
		if Ux.votePadsVisible or mapVoteNotifGui or (Ux.padArmedUntil or 0) > 0 then
			Ux.votePadsVisible = false
			Ux.voteTarget = nil
			Ux.voteVotedForSig = nil
			Ux.padArmedUntil = 0
			Ux.cachedVotingContainer = nil
			clearMapVoteBanner()
		end
		return
	end

	if not Ux.votePadsVisible and now - (Ux.votePadScanAt or 0) < 0.8 then return end
	Ux.votePadScanAt = now

	local infos, hasLiveGui = Ux.collectVoteInfo()

	if not hasLiveGui then
		if infos then
			local names = {}
			for i = 1, 3 do names[i] = infos[i] and infos[i].name or "" end
			local padSig = table.concat(names, "|")
			if Ux.padBaseline == nil then
				Ux.padBaseline = padSig
			elseif padSig ~= Ux.padBaseline then
				Ux.padBaseline = padSig
				Ux.padArmedUntil = now + (tonumber(config.voteWindow) or 16)
			end
			if now > (Ux.padArmedUntil or 0) then infos = nil end
		else
			Ux.padBaseline = ""
		end
	end

	if not infos then
		if Ux.votePadsVisible then
			Ux.votePadsVisible = false
			Ux.voteTarget = nil
			Ux.voteVotedForSig = nil
		end
		clearMapVoteBanner()
		return
	end
	Ux.votePadsVisible = true
	if not mapVoteNotifGui or not mapVoteNotifGui.Parent or not Ux.voteCards then
		clearMapVoteBanner()
		buildMapVoteGui()
	end

	local names = {}
	for i = 1, 3 do names[i] = infos[i] and infos[i].name or "" end
	local sig = table.concat(names, "|")
	if sig ~= Ux.voteSig then
		Ux.voteSig = sig
		Ux.voteTarget = nil
		Ux.voteVotedForSig = nil
		for _, c in ipairs(Ux.voteCards) do
			c.lastImg, c.lastName = nil, nil
			pcall(function()
				c.stroke.Color = Color3.fromHex("2A2A32")
				c.stroke.Thickness = 1
			end)
		end
	end
	Ux.voteCardNames = names

	for i = 1, 3 do
		local card, info = Ux.voteCards[i], infos[i]
		card.btn.Visible = info ~= nil
		if info then
			local nm = info.name or ("Map " .. i)
			if card.lastName ~= nm then
				card.lastName = nm
				card.nameLbl.Text = nm
			end
			local vt = info.votes and (tostring(info.votes) .. ((info.votes == 1) and " vote" or " votes")) or "0 votes"
			if card.lastVotes ~= vt then
				card.lastVotes = vt
				card.voteLbl.Text = vt
			end
			local im = info.image or ""
			if card.lastImg ~= im then
				card.lastImg = im
				card.img.Image = im
				card.img.Visible = true
				card.fallbackBadge.Visible = (im == "")
			end
		end
	end
end

-- Auto Vote Map: stands smoothly on the pad once (no 2ms teleport stutter) and resets once
function Ux.autoVoteLoop(token)
	while isCurrentRun() and state.autoVotePad and Ux.autoVoteToken == token do
		if not state.mapVoteNotif then pcall(checkMapVoteState) end
		local idx = Ux.voteTarget
		local currentVoteKey = tostring(Ux.voteSig or "") .. ":" .. tostring(idx or "")

		if not idx or not Ux.votePadsVisible then
			task.wait(0.4)
		elseif Ux.voteVotedForSig == currentVoteKey then
			-- Already stood on pad and reset for this vote round; wait cleanly until vote closes or target changes
			task.wait(0.5)
		else
			local pad = Ux.resolveVotePad(idx)
			local part = Ux.getVotePadPart(pad)
			local hrp, hum = safeHRP(), safeHum()
			if part and hrp and hum and hum.Health > 0 then
				Ux.voteVotedForSig = currentVoteKey
				local standPos = part.Position + Vector3.new(0, part.Size.Y * 0.5 + 3.0, 0)

				-- Stand on the vote pad once cleanly and register touch
				pcall(function()
					hrp.AssemblyLinearVelocity = Vector3.zero
					hrp.AssemblyAngularVelocity = Vector3.zero
					hrp.CFrame = CFrame.new(standPos)
					if fire_touch then
						fire_touch(part, hrp, 0)
						fire_touch(part, hrp, 1)
					end
				end)

				-- Hold position briefly (no rapid 0.15s teleport loop) so server registers the pad step cleanly
				task.wait(0.55)

				if state.autoVotePad and Ux.votePadsVisible and Ux.voteTarget == idx then
					local oldChar = LocalPlayer.Character
					pcall(function() hum.Health = 0 end)
					local t0 = os.clock()
					repeat
						task.wait(0.15)
						local h2 = safeHum()
					until not state.autoVotePad or (LocalPlayer.Character ~= oldChar and safeHRP() and h2 and h2.Health > 0) or (os.clock() - t0) > 8
				end
			else
				task.wait(0.4)
			end
		end
	end
end

-- Optimizer Tools
local function runOptimizerRemoveTextures()
	pcall(function()
		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("Decal") or obj:IsA("Texture") then
				obj:Destroy()
			elseif obj:IsA("BasePart") then
				obj.Material = Enum.Material.SmoothPlastic
			end
		end
	end)
end

local function runOptimizerRemoveParticles()
	pcall(function()
		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") then
				obj.Enabled = false
			end
		end
	end)
end

local function runOptimizerShadowsReflections()
	pcall(function()
		Lighting.GlobalShadows = false
		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("BasePart") then
				obj.CastShadow = false
				obj.Reflectance = 0
			end
		end
	end)
end

local function applyLowQualityMode(enable)
	if not enable then return end
	runOptimizerRemoveTextures()
	runOptimizerRemoveParticles()
	runOptimizerShadowsReflections()
	pcall(function()
		settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
	end)
end

local function setFpsCap(fpsVal)
	local target = math.clamp(tonumber(fpsVal) or 9999, 15, 9999)
	pcall(function()
		if type(setfpscap) == "function" then
			setfpscap(target)
		elseif type(set_fps_cap) == "function" then
			set_fps_cap(target)
		end
	end)
end

-- ===== uda 2.0 UI =====
-- Raw GitHub link of uda_lib.lua. You can also set getgenv().UDA_LIB_URL before running this script.
local LIB_URL = env.UDA_LIB_URL or "https://raw.githubusercontent.com/BranIsComp/ui-lib/refs/heads/main/lib"
local targetDropdown = nil

local ok, result = xpcall(function()
	local StarterGui = game:GetService("StarterGui")

	local function notify(title, text)
		pcall(function()
			StarterGui:SetCore("SendNotification", { Title = tostring(title), Text = tostring(text), Duration = 3 })
		end)
	end

	pcall(function()
		local old = env.library
		if type(old) == "table" and old.items and type(old.unload_menu) == "function" then
			old:unload_menu()
		end
	end)

	for _, n in ipairs({ "_UdaBlur", "_UdaDepthOfField", "_UdaBloom", "_UdaSunRays", "_UdaColorCorrection", "_UdaAtmosphere" }) do
		pcall(function()
			local o = Lighting:FindFirstChild(n)
			if o then o:Destroy() end
		end)
	end
	pcall(function()
		local g = workspace:FindFirstChild("_UdaGroundFog")
		if g then g:Destroy() end
	end)

	pcall(function()
		local cam0 = workspace.CurrentCamera
		Ux.snap = {
			fov = cam0 and cam0.FieldOfView, zoom = LocalPlayer.CameraMaxZoomDistance,
			brightness = Lighting.Brightness, exposure = Lighting.ExposureCompensation,
			clock = Lighting.ClockTime, fogEnd = Lighting.FogEnd, fogColor = Lighting.FogColor,
			ambient = Lighting.Ambient,
		}
	end)
	local blurSnap = {}
	local function eachBlur(fn)
		for _, parent in ipairs({ Lighting, workspace.CurrentCamera }) do
			if parent then
				for _, e in ipairs(parent:GetChildren()) do
					if e:IsA("BlurEffect") then fn(e) end
				end
			end
		end
	end
	eachBlur(function(e) blurSnap[e] = true end)

	local function clearMenuBlur()
		eachBlur(function(e)
			local n = string.lower(e.Name)
			if (not blurSnap[e]) or n:find("blur") and (n:find("modal") or n:find("menu") or n:find("ui") or n:find("lib") or n:find("uda")) then
				pcall(function()
					e.Enabled = false
					e.Size = 0
				end)
			end
		end)
	end

	-- Snapshot existing ScreenGuis BEFORE loading library so Delta iOS's floating executor button is NEVER touched
	local preLoadGuis = {}
	for _, container in ipairs(collectGuiContainers()) do
		for _, child in ipairs(container:GetChildren()) do
			if child:IsA("ScreenGui") then
				preLoadGuis[child] = true
			end
		end
	end

	assert(not LIB_URL:find("YOUR_USER", 1, true), "Set LIB_URL (or getgenv().UDA_LIB_URL) to the raw GitHub link of uda_lib.lua")
	local src = safeHttpGet(LIB_URL .. "?t=" .. tostring(os.time()))
	assert(type(src) == "string" and #src > 100, "could not download the UI library")
	local library = loadstring(src)()
	assert(library and library.version == "uda-mobile-4",
		"Old or wrong library loaded (version=" .. tostring(library and library.version) .. "). Check the lib file on GitHub.")

	local initialPlayerOptions = { "None" }
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer then table.insert(initialPlayerOptions, p.Name) end
	end
	selectedTarget = initialPlayerOptions[2] or "None"

	local function toBool(val, currentState)
		if type(val) == "boolean" then
			return val
		elseif type(val) == "number" then
			return val ~= 0
		elseif type(val) == "table" then
			if type(val.Value) == "boolean" then return val.Value end
			if type(val.Enabled) == "boolean" then return val.Enabled end
			if type(val.State) == "boolean" then return val.State end
		elseif type(val) == "nil" then
			return not (currentState and true or false)
		end
		return val and true or false
	end

	local actions = {
		farmMode = function(val) config.farmMode = val autoSave() end,
		stealthAutoFarm = function(val)
			local enabled = toBool(val, config.stealthAutoFarm)
			config.stealthAutoFarm = enabled
			autoSave()
			if enabled then ensureAutoFarmRunner()
			elseif not state.autoFarm then cancelActiveTween() ghostChar(false) unfreezeChar() clearBodyVelocity() restoreNormalCharacterCollision() end
		end,
		autoFarm = function(val)
			local enabled = toBool(val, state.autoFarm)
			state.autoFarm = enabled
			autoSave()
			if enabled then ensureAutoFarmRunner()
			elseif not config.stealthAutoFarm then cancelActiveTween() ghostChar(false) unfreezeChar() clearBodyVelocity() restoreNormalCharacterCollision() end
		end,
		farmSpeed = function(val) config.farmSpeed = tonumber(val) or 26 autoSave() end,
		murdererSafeRadius = function(val) config.murdererSafeRadius = tonumber(val) or 35 autoSave() end,
		autoGrabGun = function(val)
			local enabled = toBool(val, state.autoGrabGun)
			state.autoGrabGun = enabled
			autoSave()
			if enabled then
				task.spawn(function()
					while isCurrentRun() and state.autoGrabGun do
						pcall(function()
							local hrp = safeHRP()
							local gunDrop = Ux.getGunDrop()
							if hrp and gunDrop then gunDrop.CFrame = hrp.CFrame end
						end)
						task.wait(0.12)
					end
				end)
			end
		end,
		dodgeKnife = function(val)
			local enabled = toBool(val, state.dodgeKnife)
			state.dodgeKnife = enabled
			autoSave()
			if enabled then
				task.spawn(function()
					local lastDodge = 0
					while isCurrentRun() and state.dodgeKnife do
						pcall(function()
							local hrp = safeHRP()
							local now = os.clock()
							if not hrp then return end
							for _, child in ipairs(workspace:GetChildren()) do
								if child.Name == "ThrowingKnife" then
									local blade = child:FindFirstChild("BladePosition")
									if blade and (blade.Position - hrp.Position).Magnitude <= 15 and (now - lastDodge) > 0.45 then
										lastDodge = now
										local orig = hrp.CFrame
										hrp.CFrame = orig * CFrame.new(0, 60, 0)
										task.wait(0.18)
										if safeHRP() then safeHRP().CFrame = orig end
									end
								end
							end
						end)
						task.wait(0.04)
					end
				end)
			end
		end,
		autoEndRound = function(val)
			local enabled = toBool(val, state.autoEndRound)
			state.autoEndRound = enabled
			autoSave()
		end,
		tpLobby = function()
			local dest = resolveLobbyDestination()
			if dest then directTeleport(dest) end
		end,
		tpMap = function()
			local dest = resolveMapDestination()
			if dest then directTeleport(dest) end
		end,
		auraDistance = function(val) config.auraDistance = tonumber(val) or 20 autoSave() end,
		killAura = function(val)
			local enabled = toBool(val, state.killAura)
			state.killAura = enabled
			if enabled then
				Ux.auraGen = (Ux.auraGen or 0) + 1
				local myGen = Ux.auraGen
				task.spawn(function()
					local lastSwing = 0
					local hadTargets = false
					while isCurrentRun() and state.killAura and myGen == Ux.auraGen do
						pcall(function()
							local char = safeChar()
							local hrp = safeHRP()
							local hum = safeHum()
							if not char or not hrp or not hum or hum.Health <= 0 then return end

							local range = math.max(2, tonumber(config.auraDistance) or 20)
							local inRange = {}
							for _, plr in ipairs(Players:GetPlayers()) do
								if plr ~= LocalPlayer and plr.Character and IsAlive(plr, roles) then
									local tHRP = plr.Character:FindFirstChild("HumanoidRootPart")
									local tHum = plr.Character:FindFirstChildOfClass("Humanoid")
									if tHRP and tHum and tHum.Health > 0 and (tHRP.Position - hrp.Position).Magnitude <= range then
										table.insert(inRange, tHRP)
									end
								end
							end
							if #inRange == 0 then
								if hadTargets then
									hadTargets = false
									Ux.settleAfterKill()
								end
								return
							end
							hadTargets = true

							local knife = char:FindFirstChild("Knife")
							if not knife then
								knife = Equip("Knife")
								if not knife then return end
								task.wait(0.05)
								knife = char:FindFirstChild("Knife") or knife
							end

							local now = os.clock()
							if now - lastSwing >= 0.25 then
								lastSwing = now
								pcall(function() knife:Activate() end)
							end

							local events = knife:FindFirstChild("Events")
							local touchRemote = events and events:FindFirstChild("HandleTouched")
							local handle = knife:FindFirstChild("Handle")
							for _, tHRP in ipairs(inRange) do
								if touchRemote and touchRemote:IsA("RemoteEvent") then
									pcall(function() touchRemote:FireServer(tHRP) end)
								end
								if fire_touch and handle then
									pcall(function()
										fire_touch(tHRP, handle, 0)
										fire_touch(tHRP, handle, 1)
									end)
								end
							end
						end)
						task.wait(0.05)
					end
				end)
			end
		end,
		killAuraCircle = function(val)
			local enabled = toBool(val, state.killAuraCircle)
			state.killAuraCircle = enabled
			if enabled then ensureAuraCircle() else clearAuraCircle() end
		end,
		autoKillAll = function(val)
			local enabled = toBool(val, state.autoKillAll)
			state.autoKillAll = enabled
			autoSave()
			if enabled then
				task.spawn(function()
					while isCurrentRun() and state.autoKillAll do
						pcall(function()
							local char = safeChar()
							local hrp = safeHRP()
							if not char or not hrp then return end
							local knife = char:FindFirstChild("Knife") or Equip("Knife")
							if not knife then return end
							pcall(function() knife:Activate() end)
							for _, plr in ipairs(Players:GetPlayers()) do
								if not state.autoKillAll then break end
								if plr ~= LocalPlayer and plr.Character and IsAlive(plr, roles) then
									local tHRP = plr.Character:FindFirstChild("HumanoidRootPart")
									if tHRP and fire_touch and knife:FindFirstChild("Handle") then
										pcall(function()
											fire_touch(tHRP, knife.Handle, 0)
											fire_touch(tHRP, knife.Handle, 1)
										end)
									end
								end
							end
						end)
						task.wait(0.15)
					end
				end)
			end
		end,
		knifeAimbot = function(val)
			state.knifeAimbot = toBool(val, state.knifeAimbot)
			if state.knifeAimbot and not Ux.installAimHook() then
				safeWarn("[uda] aim hook unavailable: Knife Throw Aimbot only works through Mobile Tap Auto-Throw")
			end
		end,
		knifeTp = function(val)
			state.knifeTp = toBool(val, state.knifeTp)
			if state.knifeTp then
				Ux.installAimHook()
				local char = safeChar()
				if char then attachKnifeTpListener(char) end
			end
		end,
		knifeWallCheck = function(val)
			config.knifeWallCheck = toBool(val, config.knifeWallCheck)
			autoSave()
		end,
		voteWindow = function(val) config.voteWindow = math.clamp(math.floor(tonumber(val) or 16), 5, 90) end,
		espRoleStep = function(val) config.espRoleStep = math.clamp(math.floor(tonumber(val) or 6), 3, 12) end,
		knifeMobileAuto = function(val)
			config.knifeMobileAuto = toBool(val, config.knifeMobileAuto)
			autoSave()
		end,
		knifeLead = function(val)
			config.knifeLead = tonumber(val) or 0.04
			autoSave()
		end,
		silentAimFovOnly = function(val)
			config.silentAimFovOnly = toBool(val, config.silentAimFovOnly)
			autoSave()
		end,
		silentAimLead = function(val)
			config.silentAimLead = math.clamp(tonumber(val) or 0.14, 0, 0.5)
			autoSave()
		end,
		silentAimPingComp = function(val)
			config.silentAimPingComp = toBool(val, config.silentAimPingComp)
			autoSave()
		end,
		silentAimWallbang = function(val)
			config.silentAimWallbang = toBool(val, config.silentAimWallbang)
			autoSave()
		end,
		silentAimHitChance = function(val)
			config.silentAimHitChance = math.clamp(math.floor(tonumber(val) or 100), 1, 100)
			autoSave()
		end,
		silentAimWallCheck = function(val)
			config.silentAimWallCheck = toBool(val, config.silentAimWallCheck)
			autoSave()
		end,
		silentAimBlockOthers = function(val)
			config.silentAimBlockOthers = toBool(val, config.silentAimBlockOthers)
			autoSave()
		end,
		silentAimSweep = function(val)
			config.silentAimSweep = toBool(val, config.silentAimSweep)
			autoSave()
		end,
		silentAimSweepDist = function(val)
			config.silentAimSweepDist = math.clamp(tonumber(val) or 15, 5, 300)
			autoSave()
		end,
		fovEnabled = function(val)
			config.fovEnabled = toBool(val, config.fovEnabled)
			fovContainer.Visible = config.fovEnabled
			autoSave()
		end,
		fovCenterLock = function(val)
			config.fovCenterLock = toBool(val, config.fovCenterLock)
			autoSave()
		end,
		fovRadius = function(val)
			config.fovRadius = tonumber(val) or 150
			autoSave()
		end,
		fovStyle = function(val)
			config.fovStyle = tostring(val or "Pulse Ring")
			autoSave()
		end,
		fovMaterial = function(val)
			config.fovMaterial = tostring(val or "Solid")
			autoSave()
		end,
		fovThickness = function(val)
			config.fovThickness = math.clamp(tonumber(val) or 1.8, 0.5, 6)
			autoSave()
		end,
		fovSpinSpeed = function(val)
			config.fovSpinSpeed = tonumber(val) or 2.6
			autoSave()
		end,
		cursorEnabled = function(val)
			config.cursorEnabled = toBool(val, config.cursorEnabled)
			cursorContainer.Visible = config.cursorEnabled
			autoSave()
		end,
		cursorStyle = function(val)
			config.cursorStyle = tostring(val or "Israel Star")
			autoSave()
		end,
		cursorSpinSpeed = function(val)
			config.cursorSpinSpeed = tonumber(val) or 3.4
			autoSave()
		end,
		cursorSize = function(val)
			config.cursorSize = tonumber(val) or 38
			autoSave()
		end,
		silentAim = function(val)
			local enabled = toBool(val, state.silentAim)
			state.silentAim = enabled
			if enabled and not Ux.installAimHook() then
				safeWarn("[uda] aim hook unavailable: Silent Aim only works through Tap To Shoot")
			end
		end,
		bulletTp = function(val)
			local enabled = toBool(val, state.bulletTp)
			state.bulletTp = enabled
			if enabled then
				config.silentAimWallbang = true
				config.silentAimHitChance = 100
				Ux.installAimHook()
			end
		end,
		silentAimTapShoot = function(val)
			config.silentAimTapShoot = toBool(val, config.silentAimTapShoot)
		end,
		silentAimMode = function(val) config.silentAimMode = tostring(val or "Guaranteed") autoSave() end,
		autoShootMode = function(val) config.autoShootMode = tostring(val or "Guaranteed") autoSave() end,
		autoShootWallCheck = function(val) config.autoShootWallCheck = toBool(val, config.autoShootWallCheck) autoSave() end,
		silentAimBehind = function(val) config.silentAimBehind = toBool(val, config.silentAimBehind) autoSave() end,
		killMurderer = function(val)
			local enabled = toBool(val, state.killMurderer)
			state.killMurderer = enabled
			if enabled then
				task.spawn(function()
					while isCurrentRun() and state.killMurderer do
						pcall(Ux.blatantShootMurderer)
						task.wait()
					end
				end)
			end
		end,
		autoShootMurd = function(val)
			local enabled = toBool(val, state.autoShootMurd)
			state.autoShootMurd = enabled
			if enabled then
				task.spawn(function()
					local lastShot = 0
					while isCurrentRun() and state.autoShootMurd do
						if not state.killMurderer and os.clock() - lastShot > 0.45 and IsAlive(LocalPlayer, roles) then
							local useTp = state.bulletTp or config.autoShootMode ~= "Gun Origin"
							local okT, tPlr, predPos = pcall(Ux.getMurdererAimTarget, config.autoShootWallCheck == true,
								config.silentAimLead, config.silentAimFovOnly == true, false, false, true)
							if okT and tPlr and predPos then
								local okF, fired = pcall(fireAtTarget, tPlr, predPos, false, useTp)
								if okF and fired then lastShot = os.clock() end
							end
						end
						task.wait()
					end
				end)
			end
		end,
		faceThreat = function(val) state.faceThreat = toBool(val, state.faceThreat) end,
		resolverEnabled = function(val) state.resolverEnabled = toBool(val, state.resolverEnabled) end,

		-- ESP & Visuals
		espBox = function(val) config.espBox = toBool(val, config.espBox) autoSave() end,
		espSkeleton = function(val)
			config.espSkeleton = toBool(val, config.espSkeleton)
			autoSave()
			Ux.skelToken = Ux.skelToken + 1
			if config.espSkeleton then rebuildSkeletons() else clearAllSkeletons() end
		end,
		espSkeletonThickness = function(val)
			config.espSkeletonThickness = math.clamp(tonumber(val) or 4.0, 0.5, 14)
			autoSave()
		end,
		espSkeletonCurve = function(val)
			local newSegs = math.clamp(math.floor(tonumber(val) or 4), 2, 10)
			if newSegs == config.espSkeletonCurve then return end
			config.espSkeletonCurve = newSegs
			autoSave()
			if config.espSkeleton then Ux.requestSkeletonRebuild(0.35) end
		end,
		espSkeletonTransp = function(val)
			config.espSkeletonTransp = math.clamp(tonumber(val) or 0.0, 0, 0.95)
			autoSave()
		end,
		espTracers = function(val) config.espTracers = toBool(val, config.espTracers) autoSave() end,
		espTracerOrigin = function(val)
			config.espTracerOrigin = tostring(val or "From On Top")
			autoSave()
		end,
		espGun = function(val) config.espGun = toBool(val, config.espGun) autoSave() end,
		espXray = function(val)
			config.espXray = toBool(val, config.espXray)
			autoSave()
			applyXray(config.espXray)
		end,
		espName     = function(val) config.espName     = toBool(val, config.espName)     autoSave() end,
		espDistance = function(val) config.espDistance = toBool(val, config.espDistance) autoSave() end,
		espRole     = function(val) config.espRole     = toBool(val, config.espRole)     autoSave() end,
		playerChams = function(val)
			local enabled = toBool(val, state.playerChams)
			state.playerChams = enabled
			if enabled then
				ManageHighlights()
				task.spawn(function()
					while isCurrentRun() and state.playerChams do
						pcall(ManageHighlights)
						task.wait(0.4)
					end
					DestroyHighlights()
				end)
			else
				DestroyHighlights()
			end
		end,
		coinESP = function(val)
			local enabled = toBool(val, state.coinESP)
			state.coinESP = enabled
			Ux.coinGen = (Ux.coinGen or 0) + 1
			local myGen = Ux.coinGen
			if Ux.coinAddConn then
				pcall(function() Ux.coinAddConn:Disconnect() end)
				Ux.coinAddConn = nil
			end
			if enabled then
				-- New coins or a new map mark the ESP dirty so it redraws within a frame or two.
				Ux.coinDirty = true
				_lastMapCacheCheck = 0
				Ux.coinAddConn = Ux.track(workspace.DescendantAdded:Connect(function(inst)
					if not state.coinESP then return end
					local n = string.lower(inst.Name)
					if n:find("coin", 1, true) or n:find("gem", 1, true) or n:find("candy", 1, true) or n:find("token", 1, true) then
						Ux.coinDirty = true
						_lastMapCacheCheck = 0
					end
				end))
				do
					local okS, errS = pcall(syncCoinESP)
					if not okS then Ux.warnOnce("coinEspErr", "[uda] Coin ESP error: " .. tostring(errS)) end
				end
				task.spawn(function()
					while isCurrentRun() and state.coinESP and Ux.coinGen == myGen do
						local okS, errS = pcall(syncCoinESP)
						if not okS then Ux.warnOnce("coinEspErr", "[uda] Coin ESP error: " .. tostring(errS)) end
						task.wait(Ux.coinDirty and 0.03 or 0.25)
					end
					if Ux.coinGen == myGen then clearCoinESP() end
				end)
			else
				clearCoinESP()
			end
		end,
		autoVotePad = function(val)
			local enabled = toBool(val, state.autoVotePad)
			state.autoVotePad = enabled
			if enabled then
				Ux.voteVotedForSig = nil
				Ux.autoVoteToken = (Ux.autoVoteToken or 0) + 1
				local myToken = Ux.autoVoteToken
				task.spawn(function() pcall(Ux.autoVoteLoop, myToken) end)
			else
				Ux.autoVoteToken = (Ux.autoVoteToken or 0) + 1
				if not state.mapVoteNotif then clearMapVoteBanner() end
			end
		end,
		coinEspClosest = function(val) config.coinEspClosest = toBool(val, config.coinEspClosest) end,
		coinEspVisible = function(val) config.coinEspVisible = toBool(val, config.coinEspVisible) end,
		coinEspDistance = function(val) config.coinEspDistance = math.clamp(tonumber(val) or 150, 20, 500) end,
		coinEspCount = function(val) config.coinEspCount = math.clamp(math.floor(tonumber(val) or 8), 1, 24) end,
		trailEnabled = function(val)
			config.trailEnabled = toBool(val, config.trailEnabled)
			autoSave()
			updateWalkTrail()
		end,

		-- Target, Fling, Orbit & Troll Tools
		selectTarget = function(val) selectedTarget = val end,
		flingPower = function(val) config.flingPower = tonumber(val) or 950 autoSave() end,
		spectateTarget = function(val)
			local enabled = toBool(val, state.spectateTarget)
			state.spectateTarget = enabled
			if enabled then
				task.spawn(function()
					while isCurrentRun() and state.spectateTarget do
						pcall(function()
							local t = getSelectedPlayer()
							local hum = t and t.Character and t.Character:FindFirstChildOfClass("Humanoid")
							if hum and workspace.CurrentCamera then
								workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
								workspace.CurrentCamera.CameraSubject = hum
							end
						end)
						task.wait(0.05)
					end
					local myHum = safeHum()
					if myHum and workspace.CurrentCamera then workspace.CurrentCamera.CameraSubject = myHum end
				end)
			else
				local myHum = safeHum()
				if myHum and workspace.CurrentCamera then workspace.CurrentCamera.CameraSubject = myHum end
			end
		end,
		loopGoToTarget = function(val)
			local enabled = toBool(val, state.loopGoToTarget)
			state.loopGoToTarget = enabled
			if enabled then
				task.spawn(function()
					while isCurrentRun() and state.loopGoToTarget do
						pcall(function()
							local hrp = safeHRP()
							local t = getSelectedPlayer()
							local tHRP = t and t.Character and t.Character:FindFirstChild("HumanoidRootPart")
							if hrp and tHRP then hrp.CFrame = tHRP.CFrame end
						end)
						task.wait(0.04)
					end
				end)
			end
		end,
		flingTarget = function(val)
			local enabled = toBool(val, state.flingTarget)
			state.flingTarget = enabled
			if enabled then
				startWalkFling()
				task.spawn(function()
					while isCurrentRun() and state.flingTarget do
						pcall(function()
							local hrp = safeHRP()
							local t = getSelectedPlayer()
							local tHRP = t and t.Character and t.Character:FindFirstChild("HumanoidRootPart")
							if hrp and tHRP then
								local pwr = tonumber(config.flingPower) or 950
								hrp.CFrame = tHRP.CFrame * CFrame.new(0, 0, -1.2)
								hrp.AssemblyAngularVelocity = Vector3.new(0, 99999, 0)
								hrp.AssemblyLinearVelocity = Vector3.new(pwr, pwr * 0.75, pwr)
							end
						end)
						task.wait(0.03)
					end
					if not state.touchFling then
						stopWalkFling()
					end
				end)
			elseif not state.touchFling then
				stopWalkFling()
			end
		end,
		touchFling = function(val)
			local enabled = toBool(val, state.touchFling)
			state.touchFling = enabled
			if enabled then
				startWalkFling()
			elseif not state.flingTarget then
				stopWalkFling()
			end
		end,
		clickFling = function(val)
			local enabled = toBool(val, state.clickFling)
			state.clickFling = enabled
			if clickFlingConn then clickFlingConn:Disconnect() clickFlingConn = nil end
			if enabled then
				clickFlingConn = UserInputService.InputBegan:Connect(function(input, gp)
					if gp or not state.clickFling then return end
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						local cam = workspace.CurrentCamera
						local hrp = safeHRP()
						if cam and hrp then
							local ray = cam:ViewportPointToRay(input.Position.X, input.Position.Y)
							local hit = workspace:Raycast(ray.Origin, ray.Direction * 500)
							if hit and hit.Instance then
								local model = hit.Instance:FindFirstAncestorOfClass("Model")
								local plr = model and Players:GetPlayerFromCharacter(model)
								local tHRP = plr and plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
								if tHRP then
									local pwr = tonumber(config.flingPower) or 950
									hrp.CFrame = tHRP.CFrame
									hrp.AssemblyAngularVelocity = Vector3.new(0, 99999, 0)
									hrp.AssemblyLinearVelocity = Vector3.new(pwr, pwr * 0.75, pwr)
								end
							end
						end
					end
				end)
			end
		end,
		orbitTarget = function(val)
			local enabled = toBool(val, state.orbitTarget)
			state.orbitTarget = enabled
			if enabled then
				task.spawn(function()
					local angle = 0
					while isCurrentRun() and state.orbitTarget do
						pcall(function()
							local hrp = safeHRP()
							local t = getSelectedPlayer()
							local tHRP = t and t.Character and t.Character:FindFirstChild("HumanoidRootPart")
							if hrp and tHRP then
								angle = angle + 0.08 * (tonumber(config.orbitSpeed) or 4.5)
								local r = tonumber(config.orbitRadius) or 10
								local pos = tHRP.Position + Vector3.new(math.cos(angle) * r, 0, math.sin(angle) * r)
								hrp.CFrame = CFrame.lookAt(pos, tHRP.Position)
							end
						end)
						task.wait(0.02)
					end
				end)
			end
		end,
		bombTarget = function(val)
			local enabled = toBool(val, state.bombTarget)
			state.bombTarget = enabled
			if enabled then
				task.spawn(function()
					while isCurrentRun() and state.bombTarget do
						pcall(function()
							local target = getSelectedPlayer()
							local tHRP = target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")
							local bomb = findDroppedBomb()
							if tHRP and bomb then
								bomb.CFrame = tHRP.CFrame
								bomb.AssemblyLinearVelocity = Vector3.new(650, 850, 650)
							end
						end)
						task.wait(0.06)
					end
				end)
			end
		end,
		tpTarget = function()
			local hrp = safeHRP()
			local t = getSelectedPlayer()
			local tHRP = t and t.Character and t.Character:FindFirstChild("HumanoidRootPart")
			if hrp and tHRP then directTeleport(tHRP.CFrame) end
		end,
		selectedEmote = function(val) config.selectedEmote = tostring(val or "dab") autoSave() end,
		playEmoteOnce = function() fireEmote(config.selectedEmote) end,
		autoEmote = function(val)
			local enabled = toBool(val, state.autoEmote)
			state.autoEmote = enabled
			if enabled then
				task.spawn(function()
					while isCurrentRun() and state.autoEmote do
						pcall(fireEmote, config.selectedEmote or "dab")
						task.wait(1.5)
					end
				end)
			end
		end,
		selectedToy = function(val) config.selectedToy = tostring(val or "PrankBomb") autoSave() end,
		useToyOnce = function() triggerToy(config.selectedToy) end,
		autoToy = function(val)
			local enabled = toBool(val, state.autoToy)
			state.autoToy = enabled
			if enabled then
				task.spawn(function()
					while isCurrentRun() and state.autoToy do
						triggerToy(config.selectedToy)
						task.wait(1.2)
					end
				end)
			end
		end,
		fakeKorblox = function(val)
			local enabled = toBool(val, state.fakeKorblox)
			state.fakeKorblox = enabled
			setFakeKorblox(enabled)
		end,
		fakeHeadless = function(val)
			local enabled = toBool(val, state.fakeHeadless)
			state.fakeHeadless = enabled
			setFakeHeadless(enabled)
		end,
		walkSpeedVal = function(val) config.walkSpeedVal = tonumber(val) or 16 autoSave() end,
		walkSpeed = function(val)
			local enabled = toBool(val, state.walkSpeed)
			state.walkSpeed = enabled
			if enabled then
				task.spawn(function()
					while isCurrentRun() and state.walkSpeed do
						setCharacterAttributes(config.walkSpeedVal, nil)
						task.wait(0.05)
					end
					setCharacterAttributes(16, nil)
				end)
			else
				setCharacterAttributes(16, nil)
			end
		end,
		jumpPowerVal = function(val) config.jumpPowerVal = tonumber(val) or 50 autoSave() end,
		jumpPower = function(val)
			local enabled = toBool(val, state.jumpPower)
			state.jumpPower = enabled
			if enabled then
				task.spawn(function()
					while isCurrentRun() and state.jumpPower do
						setCharacterAttributes(nil, config.jumpPowerVal)
						task.wait(0.05)
					end
					setCharacterAttributes(nil, 50)
				end)
			else
				setCharacterAttributes(nil, 50)
			end
		end,
		infiniteJump = function(val)
			local enabled = toBool(val, state.infiniteJump)
			state.infiniteJump = enabled
			if ijConnection then ijConnection:Disconnect() ijConnection = nil end
			if enabled then
				ijConnection = UserInputService.JumpRequest:Connect(function()
					local hum = safeHum()
					if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
				end)
			end
		end,
		noclip = function(val)
			if applyingConfig and val ~= true then
				state.noclip = false
				restoreNormalCharacterCollision()
				return
			end
			local enabled = toBool(val, state.noclip)
			state.noclip = enabled
			ensurePhysicsCoordinator()
			if not enabled then
				Ux.wasForced = false
				restoreNormalCharacterCollision()
			end
		end,
		invisibleFe = function(val)
			local enabled = toBool(val, invis_on)
			invis_on = enabled
			if enabled then
				pcall(function()
					local hrp = safeHRP()
					local char = safeChar()
					if not hrp or not char then return end
					local savedpos = hrp.CFrame
					char:MoveTo(Vector3.new(-25, 6000, 100))
					task.wait(0.35)
					local seat = Instance.new("Seat")
					seat.Anchored = false
					seat.CanCollide = false
					seat.Name = "invischair"
					seat.Transparency = 1
					seat.Position = Vector3.new(-25.95, 84, 3537.55)
					seat.Parent = workspace
					local weld = Instance.new("Weld")
					weld.Part0 = seat
					weld.Part1 = hrp
					weld.Parent = seat
					task.wait()
					seat.CFrame = savedpos
				end)
			else
				local invisChair = workspace:FindFirstChild("invischair")
				if invisChair then pcall(function() invisChair:Destroy() end) end
			end
		end,
		antiFling = function(val)
			state.antiFling = toBool(val, state.antiFling)
			Ux.setAntiFling(state.antiFling)
		end,
		rideRcCar = function(val)
			local enabled = toBool(val, state.rcActive)
			state.rcActive = enabled
			if enabled then
				task.spawn(function()
					while isCurrentRun() and state.rcActive do
						if findRCCar() then MountRCCar() end
						task.wait(0.25)
					end
					DismountRCCar()
				end)
			else
				DismountRCCar()
			end
		end,
		roleNotif = function(val)
			local enabled = toBool(val, state.roleNotif)
			state.roleNotif = enabled
			lastNotifiedRole = nil
			if enabled and LocalPlayer then
				local r = resolveLiveOrPreRoundRole(LocalPlayer)
				if r then
					lastNotifiedRole = r
					showRoleBanner(r)
				end
			end
		end,
		renderOffFocus = function(val)
			local enabled = toBool(val, state.renderOffFocus)
			state.renderOffFocus = enabled
			if focusLostConn then focusLostConn:Disconnect() focusLostConn = nil end
			if focusGainedConn then focusGainedConn:Disconnect() focusGainedConn = nil end
			if enabled then
				focusLostConn = UserInputService.WindowFocusReleased:Connect(function()
					if state.renderOffFocus then pcall(function() RunService:Set3dRenderingEnabled(false) end) end
				end)
				focusGainedConn = UserInputService.WindowFocused:Connect(function()
					pcall(function() RunService:Set3dRenderingEnabled(true) end)
				end)
			else
				pcall(function() RunService:Set3dRenderingEnabled(true) end)
			end
		end,
		mapVoteNotif = function(val)
			local enabled = toBool(val, state.mapVoteNotif)
			state.mapVoteNotif = enabled
			if enabled then
				task.spawn(function()
					while isCurrentRun() and state.mapVoteNotif do
						pcall(checkMapVoteState)
						task.wait(0.9)
					end
					clearMapVoteBanner()
				end)
			else
				clearMapVoteBanner()
			end
		end,

		-- Optimizer & Server Tools
		optRemoveTextures = function()
			runOptimizerRemoveTextures()
			notify("Optimizer", "Removed textures & decals")
		end,
		optRemoveParticles = function()
			runOptimizerRemoveParticles()
			notify("Optimizer", "Disabled particle effects")
		end,
		optRemoveShadows = function()
			runOptimizerShadowsReflections()
			notify("Optimizer", "Disabled shadows & reflections")
		end,
		optLowQuality = function(val)
			config.optLowQuality = toBool(val, config.optLowQuality)
			autoSave()
			if config.optLowQuality then applyLowQualityMode(true) end
		end,
		optFpsTarget = function(val)
			config.optFpsTarget = tonumber(val) or 9999
			autoSave()
			if config.optFpsCapEnabled then setFpsCap(config.optFpsTarget) end
		end,
		optFpsCapEnabled = function(val)
			config.optFpsCapEnabled = toBool(val, config.optFpsCapEnabled)
			autoSave()
			if config.optFpsCapEnabled then
				setFpsCap(config.optFpsTarget)
			else
				setFpsCap(9999)
			end
		end,
		antiAfk = function(val)
			local enabled = toBool(val, state.antiAfk)
			state.antiAfk = enabled
			if antiAfkIdledConn then antiAfkIdledConn:Disconnect() antiAfkIdledConn = nil end
			if enabled and LocalPlayer then
				antiAfkIdledConn = LocalPlayer.Idled:Connect(function()
					if not state.antiAfk then return end
					pcall(function()
						VirtualUser:CaptureController()
						VirtualUser:ClickButton2(Vector2.new(0, 0), workspace.CurrentCamera and workspace.CurrentCamera.CFrame or CFrame.new())
					end)
				end)
			end
		end,
		antiScam = function(val)
			local enabled = toBool(val, state.antiScam)
			state.antiScam = enabled
			if Ux.antiScamConn then
				pcall(function() Ux.antiScamConn:Disconnect() end)
				Ux.antiScamConn = nil
			end
			if not enabled then return end
			local tradeFolder = ReplicatedStorage:FindFirstChild("Trade")
			local decline = tradeFolder and tradeFolder:FindFirstChild("DeclineTrade")
			local update = tradeFolder and tradeFolder:FindFirstChild("UpdateTrade")
			if not (decline and decline:IsA("RemoteEvent") and update and update:IsA("RemoteEvent")) then
				state.antiScam = false
				safeWarn("[uda] Anti Scam: trade remotes not found in ReplicatedStorage.Trade")
				notify("Anti Scam", "Trade remotes not found")
				return
			end
			pcall(function() decline:FireServer() end)
			Ux.antiScamConn = Ux.track(update.OnClientEvent:Connect(function()
				if not state.antiScam then return end
				pcall(function() decline:FireServer() end)
				if os.clock() - (Ux.antiScamNotifyAt or 0) > 5 then
					Ux.antiScamNotifyAt = os.clock()
					notify("Anti Scam", "Declined a trade update")
				end
			end))
		end,
		rejoin = function()
			pcall(function()
				if LocalPlayer then TeleportService:Teleport(game.PlaceId, LocalPlayer) end
			end)
		end,
		serverHop = function()
			pcall(function()
				local raw = safeHttpGet(string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId))
				if raw and LocalPlayer then
					local decoded = HttpService:JSONDecode(raw)
					if decoded and type(decoded.data) == "table" then
						for _, srv in ipairs(decoded.data) do
							if srv.id ~= game.JobId and (srv.playing or 0) < (srv.maxPlayers or 0) then
								TeleportService:TeleportToPlaceInstance(game.PlaceId, srv.id, LocalPlayer)
								return
							end
						end
					end
				end
				if LocalPlayer then TeleportService:Teleport(game.PlaceId, LocalPlayer) end
			end)
		end,
		joinSmallServer = function()
			pcall(function()
				local raw = safeHttpGet(string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId))
				if raw and LocalPlayer then
					local decoded = HttpService:JSONDecode(raw)
					if decoded and type(decoded.data) == "table" then
						local bestSrv = nil
						for _, srv in ipairs(decoded.data) do
							local playing = tonumber(srv.playing) or 0
							local maxP = tonumber(srv.maxPlayers) or 0
							if srv.id ~= game.JobId and playing > 0 and playing < maxP then
								if not bestSrv or playing < (tonumber(bestSrv.playing) or 999999) then
									bestSrv = srv
								end
							end
						end
						if bestSrv then
							TeleportService:TeleportToPlaceInstance(game.PlaceId, bestSrv.id, LocalPlayer)
							return
						end
					end
				end
				notify("Server Tools", "No smaller public server found")
			end)
		end,
		copyJobId = function()
			local jid = tostring(game.JobId or "")
			if set_clipboard and jid ~= "" then
				pcall(set_clipboard, jid)
			end
			notify("Job ID", jid ~= "" and jid or "Studio / Local")
		end,

		-- Config & Menu
		autoSave = function(val)
			config.autoSaveEnabled = toBool(val, config.autoSaveEnabled)
			saveSettings()
		end,
	}

	-- ===== NEW FEATURES =====
	local extra = {
		conns = {},
		fly = false, flySpeed = 60,
		spin = false, spinSpeed = 20,
		clickTp = false,
		camFov = false, camFovVal = 90,
	}
	local function addConn(c) table.insert(extra.conns, c) return c end

	local function stopFly()
		local hrp = safeHRP()
		if hrp then
			for _, n in ipairs({ "_UdaFlyBV", "_UdaFlyBG", "_UdaFly" }) do
				local o = hrp:FindFirstChild(n)
				if o then o:Destroy() end
			end
		end
		if Ux.flyPlatformStood then
			Ux.flyPlatformStood = false
			local hum = safeHum()
			if hum then hum.PlatformStand = false end
		end
	end

	local function stopSpin()
		local hrp = safeHRP()
		local o = hrp and hrp:FindFirstChild("_UdaSpin")
		if o then o:Destroy() end
	end

	function Ux.getMoveVector(hum, cam)
		local cm = Ux.controlModule
		if cm == nil or (cm == false and os.clock() - (Ux.cmTried or 0) > 5) then
			Ux.cmTried = os.clock()
			Ux.controlModule = false
			pcall(function()
				local ps = LocalPlayer:FindFirstChild("PlayerScripts")
				local pm = ps and ps:FindFirstChild("PlayerModule")
				local cmod = pm and pm:FindFirstChild("ControlModule")
				if cmod then Ux.controlModule = require(cmod) end
			end)
			cm = Ux.controlModule
		end
		if cm then
			local ok, v = pcall(function() return cm:GetMoveVector() end)
			if ok and typeof(v) == "Vector3" then return v end
		end
		local md = hum.MoveDirection
		if md.Magnitude < 0.05 then return Vector3.zero end
		local look, right = cam.CFrame.LookVector, cam.CFrame.RightVector
		local fl, fr = Vector3.new(look.X, 0, look.Z), Vector3.new(right.X, 0, right.Z)
		local fwd = (fl.Magnitude > 0.001) and md:Dot(fl.Unit) or 0
		local side = (fr.Magnitude > 0.001) and md:Dot(fr.Unit) or 0
		return Vector3.new(side, 0, -fwd)
	end

	addConn(RunService.Heartbeat:Connect(function()
		if not isCurrentRun() then return end
		if not extra.camFov and not extra.fly and not extra.spin then return end
		local cam = workspace.CurrentCamera

		if extra.camFov and cam then
			cam.FieldOfView = extra.camFovVal
		end

		if extra.fly then
			local hrp, hum = safeHRP(), safeHum()
			if hrp and hum and hum.Health > 0 and cam then
				local bv = hrp:FindFirstChild("_UdaFlyBV")
				if not bv then
					bv = Instance.new("BodyVelocity")
					bv.Name = "_UdaFlyBV"
					bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
					bv.Velocity = Vector3.zero
					bv.Parent = hrp
				end
				local bg = hrp:FindFirstChild("_UdaFlyBG")
				if not bg then
					bg = Instance.new("BodyGyro")
					bg.Name = "_UdaFlyBG"
					bg.P = 9e4
					bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
					bg.CFrame = hrp.CFrame
					bg.Parent = hrp
				end
				if not hum.PlatformStand then hum.PlatformStand = true end
				Ux.flyPlatformStood = true
				local mv = Ux.getMoveVector(hum, cam)
				local fb, lr = -mv.Z, mv.X
				local qe = 0
				if UserInputService:IsKeyDown(Enum.KeyCode.E) then qe = qe + 1 end
				if UserInputService:IsKeyDown(Enum.KeyCode.Q) then qe = qe - 1 end
				if math.abs(fb) > 0.01 or math.abs(lr) > 0.01 or qe ~= 0 then
					local cf = cam.CFrame
					bv.Velocity = (cf.LookVector * fb + ((cf * CFrame.new(lr, (fb + qe) * 0.2, 0)).Position - cf.Position)) * extra.flySpeed
				else
					bv.Velocity = Vector3.zero
				end
				bg.CFrame = cam.CFrame
			end
		end

		if extra.spin then
			local hrp = safeHRP()
			if hrp then
				local bav = hrp:FindFirstChild("_UdaSpin")
				if not bav then
					bav = Instance.new("BodyAngularVelocity")
					bav.Name = "_UdaSpin"
					bav.MaxTorque = Vector3.new(0, math.huge, 0)
					bav.P = 1e5
					bav.Parent = hrp
				end
				local want = Vector3.new(0, extra.spinSpeed, 0)
				if bav.AngularVelocity ~= want then bav.AngularVelocity = want end
			end
		end
	end))

	local tapStart = {}
	addConn(UserInputService.InputBegan:Connect(function(input, processed)
		if processed or not extra.clickTp then return end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			tapStart[input] = { pos = input.Position, t = os.clock() }
		end
	end))
	addConn(UserInputService.InputEnded:Connect(function(input)
		local s = tapStart[input]
		tapStart[input] = nil
		if not s or not extra.clickTp or not isCurrentRun() then return end
		if (input.Position - s.pos).Magnitude > 12 or (os.clock() - s.t) > 0.3 then return end
		local cam = workspace.CurrentCamera
		if not cam then return end
		local ray = cam:ScreenPointToRay(input.Position.X, input.Position.Y)
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		local ch = safeChar()
		if ch then params.FilterDescendantsInstances = { ch } end
		local hit = workspace:Raycast(ray.Origin, ray.Direction * 2000, params)
		if hit then directTeleport(CFrame.new(hit.Position)) end
	end))

	local function tpToHolder(itemName, label)
		local name = Fetch(itemName)
		local plr = name and Players:FindFirstChild(name)
		local hrp = plr and plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
		if hrp then
			directTeleport(hrp.CFrame)
		else
			notify("uda", label .. " not found")
		end
	end

	actions.orbitRadius = function(val) config.orbitRadius = tonumber(val) or 10 autoSave() end
	actions.orbitSpeed = function(val) config.orbitSpeed = tonumber(val) or 4.5 autoSave() end

	actions.flyEnabled = function(val)
		extra.fly = (val == true)
		Ux.flyOn = extra.fly
		if not extra.fly then stopFly() end
	end
	actions.flySpeed = function(val) extra.flySpeed = tonumber(val) or 60 end
	actions.spinEnabled = function(val)
		extra.spin = (val == true)
		Ux.spinOn = extra.spin
		if not extra.spin then stopSpin() end
	end
	actions.spinSpeed = function(val) extra.spinSpeed = math.clamp(tonumber(val) or 20, 1, 100) end
	actions.clickTp = function(val) extra.clickTp = (val == true) end
	actions.camFovEnabled = function(val) extra.camFov = (val == true) end
	actions.camFov = function(val) extra.camFovVal = tonumber(val) or 90 end
	actions.maxZoom = function(val)
		pcall(function() LocalPlayer.CameraMaxZoomDistance = tonumber(val) or 128 end)
	end
	actions.tpMurderer = function() tpToHolder("Knife", "Murderer") end
	actions.tpSheriff = function() tpToHolder("Gun", "Sheriff") end
	actions.equipKnife = function()
		if not Equip("Knife") then notify("uda", "No knife to equip") end
	end
	actions.equipGun = function()
		if not Equip("Gun") then notify("uda", "No gun to equip") end
	end
	actions.resetChar = function()
		local hum = safeHum()
		if hum then hum.Health = 0 end
	end
	actions.unloadUda = function()
		env._UDA_RUN_TOKEN = {}
		for k in pairs(state) do state[k] = false end
		config.espBox, config.espSkeleton, config.espTracers, config.espGun, config.espXray = false, false, false, false, false
		config.trailEnabled, config.fovEnabled, config.cursorEnabled = false, false, false
		extra.fly, extra.clickTp, extra.camFov, extra.spin = false, false, false, false
		invis_on = false

		local function try(fn, ...) pcall(fn, ...) end
		try(stopFly)
		try(stopSpin)
		try(stopWalkFling)
		try(DismountRCCar)
		try(clearCoinESP)
		try(DestroyHighlights)
		try(clearAllSkeletons)
		try(clearAuraCircle)
		try(clearMapVoteBanner)
		try(applyXray, false)
		try(updateWalkTrail)
		try(setFakeKorblox, false)
		try(setFakeHeadless, false)
		try(setCharacterAttributes, 16, 50)
		try(restoreNormalCharacterCollision)
		try(unfreezeChar)
		try(clearBodyVelocity)
		try(ghostChar, false)
		try(cleanupStaleExtras)
		try(function() RunService:Set3dRenderingEnabled(true) end)
		try(function() if espGunBillboard then espGunBillboard:Destroy() espGunBillboard = nil end end)
		try(function()
			local hum = safeHum()
			if hum and workspace.CurrentCamera then workspace.CurrentCamera.CameraSubject = hum end
		end)
		try(function()
			local chair = workspace:FindFirstChild("invischair")
			if chair then chair:Destroy() end
		end)
		try(function()
			for _, n in ipairs({ "_UdaAuraCircleFolder", "_UdaStealthFloor", "_UdaGroundFog" }) do
				local o = workspace:FindFirstChild(n)
				if o then o:Destroy() end
			end
		end)
		try(function()
			for _, n in ipairs({ "_UdaBlur", "_UdaDepthOfField", "_UdaBloom", "_UdaSunRays", "_UdaColorCorrection", "_UdaAtmosphere" }) do
				local o = Lighting:FindFirstChild(n)
				if o then o:Destroy() end
			end
		end)
		try(function()
			local sn = Ux.snap
			if not sn then return end
			Lighting.Brightness, Lighting.ExposureCompensation = sn.brightness, sn.exposure
			Lighting.ClockTime, Lighting.FogEnd = sn.clock, sn.fogEnd
			Lighting.FogColor, Lighting.Ambient = sn.fogColor, sn.ambient
			if sn.fov and workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView = sn.fov end
			if sn.zoom then LocalPlayer.CameraMaxZoomDistance = sn.zoom end
		end)

		for _, c in ipairs(extra.conns) do try(function() c:Disconnect() end) end
		for _, c in ipairs(udaConns) do try(function() c:Disconnect() end) end
		for _, c in ipairs({ ijConnection, focusLostConn, focusGainedConn, antiAfkIdledConn, clickFlingConn, rcRideConnection, physStepConn }) do
			try(function() c:Disconnect() end)
		end
		try(function() espGui:Destroy() end)
		try(function() aimOverlayGui:Destroy() end)
		try(function() if Ux.dropdownGui then Ux.dropdownGui:Destroy() end end)
		try(function() library:unload_menu() end)
		env.library = nil
		-- Every loop above has seen the new run token; allow a fresh execution.
		env._UDA_INSTANCE = nil
	end

	-- ===== MENU =====
	local MOBILE = (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled)
		or workspace.CurrentCamera.ViewportSize.X < 900
		or workspace.CurrentCamera.ViewportSize.Y < 600

	local window = library:window({ name = "uda", suffix = "" })

	-- Ensure main window never blocks or destroys dropdowns when closed
	local windowOpen = true
	do
		local origToggle = window.toggle_menu
		if type(origToggle) == "function" then
			window.toggle_menu = function(bool)
				windowOpen = (bool == true)
				origToggle(bool)
				clearMenuBlur()
				task.delay(0.1, clearMenuBlur)
				task.delay(0.5, clearMenuBlur)
			end
		end
		clearMenuBlur()
	end

	local building = true
	local deferredOn = {}

	local function runAction(id, val)
		local fn = actions[id]
		if not fn then return end
		local okA, errA = pcall(fn, val)
		if not okA then safeWarn("[uda] Action error (" .. tostring(id) .. "): " .. tostring(errA)) end
		autoSave()
	end

	local function bind(id, isToggle)
		return function(val)
			if building then
				if isToggle and val == true then
					table.insert(deferredOn, function() runAction(id, true) end)
				end
				return
			end
			runAction(id, val)
		end
	end

	local function default(id)
		if id == "autoSave" then return config.autoSaveEnabled end
		local v = state[id]
		if v == nil then v = config[id] end
		return v
	end

	local function T(sec, title, id)
		local on = default(id) == true
		local t = sec:toggle({ name = title, flag = id, default = on, enabled = on, type = "toggle", seperator = true, callback = bind(id, true) })
		library.config_flags[id] = function(v)
			v = (v == true)
			if (t.enabled == true) == v then
				if state[id] ~= nil then state[id] = v end
				return
			end
			t.enabled = v
			t.set(v)
		end
		return t
	end

	local ACCENT = Color3.fromRGB(155, 150, 219)
	local function fmt(v)
		local str = string.format("%.4f", v)
		str = str:gsub("0+$", ""):gsub("%.$", "")
		return str
	end

	local activeDrag = nil
	addConn(UserInputService.InputChanged:Connect(function(input)
		local d = activeDrag
		if not d then return end
		if input == d.input or (input.UserInputType == Enum.UserInputType.MouseMovement and d.input.UserInputType == Enum.UserInputType.MouseButton1) then
			d.move(input.Position.X)
		end
	end))
	addConn(UserInputService.InputEnded:Connect(function(input)
		local d = activeDrag
		if d and input == d.input then
			activeDrag = nil
			pcall(function() d.scroller.ScrollingEnabled = true end)
		end
	end))

	local function S(sec, title, id, mn, mx, step, suffix, def)
		suffix = suffix or ""
		step = step or 1
		local cb = bind(id, false)
		local value = tonumber(def) or tonumber(default(id)) or mn

		local function snap(v)
			v = math.clamp(v, mn, mx)
			v = math.floor((v - mn) / step + 0.5) * step + mn
			return math.clamp(tonumber(fmt(v)) or mn, mn, mx)
		end
		value = snap(value)

		local row = Instance.new("Frame")
		row.Name = "\0"
		row.BackgroundTransparency = 1
		row.BorderSizePixel = 0
		row.Size = UDim2.new(1, 0, 0, 42)
		row.Parent = sec.items["elements"]

		local label = Instance.new("TextLabel")
		label.Name = "\0"
		label.BackgroundTransparency = 1
		label.Position = UDim2.new(0, 5, 0, 0)
		label.Size = UDim2.new(1, -75, 0, 20)
		label.Font = Enum.Font.GothamMedium
		label.TextSize = MOBILE and 13 or 15
		label.TextColor3 = Color3.fromRGB(245, 245, 245)
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.TextTruncate = Enum.TextTruncate.AtEnd
		label.Text = title
		label.Parent = row

		local box = Instance.new("TextBox")
		box.Name = "\0"
		box.AnchorPoint = Vector2.new(1, 0)
		box.Position = UDim2.new(1, 0, 0, 0)
		box.Size = UDim2.new(0, 68, 0, 20)
		box.BackgroundColor3 = Color3.fromRGB(33, 33, 35)
		box.BorderSizePixel = 0
		box.Font = Enum.Font.GothamMedium
		box.TextSize = MOBILE and 12 or 14
		box.TextColor3 = Color3.fromRGB(215, 215, 220)
		box.ClearTextOnFocus = true
		box.TextTruncate = Enum.TextTruncate.AtEnd
		box.Parent = row
		Instance.new("UICorner", box).CornerRadius = UDim.new(0, 4)

		local track = Instance.new("TextButton")
		track.Name = "\0"
		track.Text = ""
		track.AutoButtonColor = false
		track.BackgroundTransparency = 1
		track.BorderSizePixel = 0
		track.Position = UDim2.new(0, 5, 0, 22)
		track.Size = UDim2.new(1, -12, 0, 20)
		track.Parent = row

		local bar = Instance.new("Frame")
		bar.Name = "\0"
		bar.AnchorPoint = Vector2.new(0, 0.5)
		bar.Position = UDim2.new(0, 0, 0.5, 0)
		bar.Size = UDim2.new(1, 0, 0, 4)
		bar.BackgroundColor3 = Color3.fromRGB(33, 33, 35)
		bar.BorderSizePixel = 0
		bar.Parent = track
		Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 999)

		local fill = Instance.new("Frame")
		fill.Name = "\0"
		fill.Size = UDim2.new(0, 0, 1, 0)
		fill.BackgroundColor3 = ACCENT
		fill.BorderSizePixel = 0
		fill.Parent = bar
		Instance.new("UICorner", fill).CornerRadius = UDim.new(0, 999)

		local knob = Instance.new("Frame")
		knob.Name = "\0"
		knob.AnchorPoint = Vector2.new(0.5, 0.5)
		knob.Position = UDim2.new(1, 0, 0.5, 0)
		knob.Size = UDim2.fromOffset(14, 14)
		knob.BackgroundColor3 = Color3.fromRGB(244, 244, 244)
		knob.BorderSizePixel = 0
		knob.Parent = fill
		Instance.new("UICorner", knob).CornerRadius = UDim.new(0, 999)

		local line = Instance.new("Frame")
		line.Name = "\0"
		line.BackgroundColor3 = Color3.fromRGB(36, 36, 37)
		line.BorderSizePixel = 0
		line.Size = UDim2.new(1, 0, 0, 1)
		line.Parent = sec.items["elements"]

		local function render()
			local a = (mx > mn) and ((value - mn) / (mx - mn)) or 0
			fill.Size = UDim2.new(a, 0, 1, 0)
			box.Text = fmt(value) .. suffix
		end

		local function set(v, silent)
			v = tonumber(v)
			if not v then render() return end
			value = snap(v)
			render()
			library.flags[id] = value
			if not silent then cb(value) end
		end

		track.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				local scroller = sec.items["scrolling"]
				pcall(function() scroller.ScrollingEnabled = false end)
				local function move(x)
					local w = track.AbsoluteSize.X
					if w <= 0 then return end
					set(mn + (mx - mn) * math.clamp((x - track.AbsolutePosition.X) / w, 0, 1))
				end
				activeDrag = { input = input, move = move, scroller = scroller }
				move(input.Position.X)
			end
		end)

		box.FocusLost:Connect(function()
			local n = tonumber(string.match(box.Text, "%-?%d*%.?%d+"))
			if n then set(n) else render() end
		end)

		render()
		library.flags[id] = value
		library.config_flags[id] = function(v) set(v) end
	end

	-- Dropdowns are the library's own (tap-vs-scroll safe, opens below/above the header inside the screen)
	local function D(sec, title, id, items, def, actionId)
		local cb = bind(actionId or id, false)
		return sec:dropdown({
			name = title,
			flag = id,
			items = items,
			default = def or default(id) or items[1],
			multi = false,
			callback = function(v)
				if v ~= nil then cb(v) end
			end,
		})
	end

	local function B(sec, title, id)
		local t
		t = sec:toggle({
			name = title, flag = "btn_" .. id, default = false, type = "toggle", seperator = true,
			callback = function(val)
				if val == true and not building then
					runAction(id, true)
					task.defer(function()
						pcall(function()
							t.enabled = false
							t.set(false)
						end)
					end)
				end
			end,
		})
		return t
	end

	local function P(page, leftName, rightName)
		local c1 = page:column({})
		local c2 = page:column({})
		return c1:section({ name = leftName, default = true }), c2:section({ name = rightName, default = true })
	end

	-- ---------- Gameplay ----------
	-- ---------- Home (opens first, every time the menu opens) ----------
	local home = window:home({ discord = "@ud8a" })

	window:seperator({ name = "Gameplay" })

	local aimPage, weaponsPage, farmPage = window:tab({ name = "Combat", tabs = { "Aim", "Weapons", "Farm" } })

	do
		local left, right = P(farmPage, "Auto Farm", "Quick Actions")
		D(left, "Farm Mode", "farmMode", { "Nearest + XP Farm", "Nearest", "Randomize" })
		T(left, "Stealth Auto Farm", "stealthAutoFarm")
		T(left, "Auto Farm", "autoFarm")
		S(left, "Farm Speed", "farmSpeed", 10, 80, 1, " s/s")
		S(left, "Murderer Safe Radius", "murdererSafeRadius", 15, 100, 5, " st")
		T(left, "Auto End Round", "autoEndRound")

		B(right, "TP Lobby", "tpLobby")
		B(right, "TP Map", "tpMap")
		B(right, "TP To Murderer", "tpMurderer")
		B(right, "TP To Sheriff", "tpSheriff")
		B(right, "Equip Knife", "equipKnife")
		B(right, "Equip Gun", "equipGun")
		B(right, "Reset Character", "resetChar")
	end

	do
		local left, right = P(weaponsPage, "Kill & Gun", "Knife")
		S(left, "Aura Distance", "auraDistance", 5, 60, 1, " st")
		T(left, "Kill Aura", "killAura")
		T(left, "Kill Aura Circle (Red)", "killAuraCircle")
		T(left, "Auto Kill All", "autoKillAll")
		T(left, "Auto Grab Gun", "autoGrabGun")

		T(right, "Knife TP (FOV Stab & Throw)", "knifeTp")
		T(right, "Knife Throw Aimbot", "knifeAimbot")
		T(right, "Knife Wall Check", "knifeWallCheck")
		T(right, "Mobile Tap Auto-Throw", "knifeMobileAuto")
		S(right, "Knife Prediction Lead", "knifeLead", 0, 0.6, 0.02, "s")
		T(right, "Dodge Thrown Knife", "dodgeKnife")
	end

	do
		local left, right = P(aimPage, "Silent Aim & Shooting", "FOV & Crosshair")
		T(left, "Sheriff Silent Aim (Gun)", "silentAim")
		D(left, "Silent Aim Mode", "silentAimMode", { "Guaranteed", "Hybrid", "Gun Origin" })
		T(left, "Bullet TP (Click, In FOV)", "bulletTp")
		T(left, "Auto Shoot Murderer", "autoShootMurd")
		D(left, "Auto Shoot Mode", "autoShootMode", { "Guaranteed", "Gun Origin" })
		T(left, "Auto Shoot Needs Line Of Sight", "autoShootWallCheck")
		T(left, "Kill Murderer (Blatant)", "killMurderer")
		T(left, "Silent Aim Tap To Shoot", "silentAimTapShoot")
		T(left, "Silent Aim Respect FOV", "silentAimFovOnly")
		T(left, "Aim At Murderer Behind Me (Close)", "silentAimBehind")
		T(left, "Silent Aim Wall Check", "silentAimWallCheck")
		S(left, "Silent Aim Lead", "silentAimLead", 0, 0.5, 0.02, "s")
		T(left, "Ping Compensation (High Ping)", "silentAimPingComp")
		S(left, "Silent Aim Hit Chance", "silentAimHitChance", 1, 100, 1, "%", 100)
		T(left, "Sweep Assist (Gun Origin / Hybrid)", "silentAimSweep")
		S(left, "Sweep Assist Range", "silentAimSweepDist", 5, 300, 5, " st", 15)

		T(right, "Show FOV Circle", "fovEnabled")
		S(right, "FOV Radius", "fovRadius", 30, 400, 5, " px")
		T(right, "Lock FOV Center (Mobile)", "fovCenterLock")
		S(right, "FOV Stroke Thickness", "fovThickness", 0.5, 6, 0.2, " px")
		D(right, "FOV Circle Style", "fovStyle", { "Pulse Ring", "Dashed Ring", "Diamond", "Bracket Box", "Dot Scan", "Hex Radar", "Crosshair Vortex" })
		D(right, "FOV Material", "fovMaterial", { "Solid", "Neon", "Glass", "Chrome", "Plasma", "Ghost" })
		S(right, "FOV Spin Speed", "fovSpinSpeed", 0, 10, 0.2)
		T(right, "Crosshair", "cursorEnabled")
		D(right, "Crosshair Style", "cursorStyle", { "Spin Cross", "Israel Star", "Nvidia Emblem" })
		S(right, "Crosshair Size", "cursorSize", 16, 90, 2, " px")
		S(right, "Crosshair Spin Speed", "cursorSpinSpeed", 0, 10, 0.2)
	end

	-- ---------- Player ----------
	local movePage, targetPage, trollPage = window:tab({ name = "Player", tabs = { "Movement", "Target", "Troll" } })

	do
		local left, right = P(movePage, "Speed & Jump", "Physics")
		T(left, "Custom WalkSpeed", "walkSpeed")
		S(left, "WalkSpeed", "walkSpeedVal", 16, 150, 1)
		T(left, "Custom JumpPower", "jumpPower")
		S(left, "JumpPower", "jumpPowerVal", 50, 250, 5)
		T(left, "Infinite Jump", "infiniteJump")
		T(left, "Fly", "flyEnabled")
		S(left, "Fly Speed", "flySpeed", 10, 250, 5)

		T(right, "Noclip", "noclip")
		T(right, "Tap / Click Teleport", "clickTp")
		T(right, "Spinbot", "spinEnabled")
		S(right, "Spin Speed", "spinSpeed", 1, 100, 1)
		T(right, "Face Threat", "faceThreat")
		T(right, "Motion Resolver", "resolverEnabled")
		T(right, "Anti AFK", "antiAfk")
	end

	do
		local left, right = P(targetPage, "Target Selection", "Target Actions")
		targetDropdown = D(left, "Target Player", "selectTarget", initialPlayerOptions, selectedTarget)
		T(left, "Spectate Target", "spectateTarget")
		T(left, "Loop GoTo Target", "loopGoToTarget")
		B(left, "Teleport To Target", "tpTarget")

		T(right, "Fling Target", "flingTarget")
		S(right, "Fling Power", "flingPower", 100, 3000, 50)
		T(right, "Orbit Target", "orbitTarget")
		S(right, "Orbit Radius", "orbitRadius", 3, 40, 1, " st")
		S(right, "Orbit Speed", "orbitSpeed", 1, 15, 0.5)
		T(right, "Bomb Target", "bombTarget")
	end

	do
		local left, right = P(trollPage, "Fling & Appearance", "Emotes & Toys")
		T(left, "Touch Fling", "touchFling")
		T(left, "Anti Fling", "antiFling")
		T(left, "Tap / Click Fling", "clickFling")
		T(left, "Invisible (FE)", "invisibleFe")
		T(left, "Fake Korblox", "fakeKorblox")
		T(left, "Fake Headless", "fakeHeadless")
		T(left, "Ride RC Car", "rideRcCar")

		D(right, "Emote", "selectedEmote", { "dab", "floss", "zombie", "zen", "ninja", "sit", "headless", "wave", "cheer", "laugh" })
		B(right, "Play Emote Once", "playEmoteOnce")
		T(right, "Loop Emote", "autoEmote")
		D(right, "Toy", "selectedToy", { "PrankBomb", "Snowball", "SprayPaint", "GGSign", "Pizza", "IceCream", "TeddyBear" })
		B(right, "Use Toy Once", "useToyOnce")
		T(right, "Loop Toy", "autoToy")
	end

	-- ---------- Visuals ----------
	window:seperator({ name = "Visuals" })

	local espPage, worldPage = window:tab({ name = "Visuals", tabs = { "ESP", "World" } })

	do
		local left, right = P(espPage, "Player ESP", "World & Camera")
		T(left, "ESP Box", "espBox")
		T(left, "Curved Skeleton ESP", "espSkeleton")
		S(left, "Skeleton Thickness", "espSkeletonThickness", 0.5, 14, 0.5, " px")
		S(left, "Skeleton Curve Smoothness", "espSkeletonCurve", 2, 10, 1)
		S(left, "Skeleton Transparency", "espSkeletonTransp", 0, 0.9, 0.05)
		T(left, "ESP Tracers", "espTracers")
		D(left, "Tracer Origin", "espTracerOrigin", { "From On Top", "From All Ways" })
		T(left, "ESP Name", "espName")
		T(left, "ESP Distance", "espDistance")
		T(left, "ESP Role", "espRole")
		T(left, "Player Chams", "playerChams")

		T(right, "Gun Drop ESP", "espGun")
		T(right, "Coin ESP", "coinESP")
		T(right, "Coin ESP: Closest", "coinEspClosest")
		T(right, "Coin ESP: Visible", "coinEspVisible")
		S(right, "Closest Coin Count", "coinEspCount", 1, 24, 1)
		S(right, "Coin ESP Distance", "coinEspDistance", 20, 500, 10, " st")
		T(right, "Wall X-Ray", "espXray")
		T(right, "Walk Trails", "trailEnabled")
		T(right, "Role Notification Banner", "roleNotif")
		T(right, "Map Vote Notification", "mapVoteNotif")
		T(right, "Auto Vote Map", "autoVotePad")
	end

	do
		local left, right = P(worldPage, "Post Processing", "Atmosphere & Camera")
		local fogColor = Color3.fromRGB(165, 180, 210)
		local ambColor = Color3.fromRGB(120, 130, 150)

		local function ensureEffect(cls, name)
			local e = Lighting:FindFirstChild(name)
			if not e then
				e = Instance.new(cls)
				e.Name = name
				e.Parent = Lighting
			end
			return e
		end

		local function syncAtmo()
			local on = config.atmoEnabled or config.groundFogEnabled
			if not on then
				local a = Lighting:FindFirstChild("_UdaAtmosphere")
				if a then a:Destroy() end
				return
			end
			local a = ensureEffect("Atmosphere", "_UdaAtmosphere")
			a.Density = config.groundFogEnabled and config.groundFogDensity or config.atmoDensity
			a.Offset = config.groundFogEnabled and (config.groundFogHeight / 30) or config.atmoOffset
			a.Color = fogColor
			a.Decay = ambColor
		end

		local function syncBloom()
			local b = ensureEffect("BloomEffect", "_UdaBloom")
			b.Enabled = config.bloomEnabled == true
			b.Intensity = config.bloomIntensity
			b.Size = config.bloomSize
			b.Threshold = config.bloomThreshold
		end

		local function syncSunRays()
			local sr = ensureEffect("SunRaysEffect", "_UdaSunRays")
			sr.Enabled = config.sunRaysEnabled == true
			sr.Intensity = config.sunRaysIntensity
			sr.Spread = config.sunRaysSpread
		end

		local function syncBlur()
			local bl = ensureEffect("BlurEffect", "_UdaBlur")
			bl.Enabled = config.blurEnabled == true
			bl.Size = config.blurSize
		end

		local function syncDof()
			local d = ensureEffect("DepthOfFieldEffect", "_UdaDepthOfField")
			d.Enabled = config.dofEnabled == true
			d.FocusDistance = config.dofFocusDistance
			d.InFocusRadius = config.dofInFocusRadius
			d.FarIntensity = config.dofFarIntensity
		end

		local function syncColor()
			local cc = ensureEffect("ColorCorrectionEffect", "_UdaColorCorrection")
			cc.Saturation = config.lightSaturation
			cc.Contrast = config.lightContrast
			cc.TintColor = ambColor
		end

		local presets = {
			["Clear Atmosphere"]   = { clock = 14, bright = 2.2, exp = 0.1,  fogEnd = 1200, sat = 0.05, con = 0.05, atmo = 0.25 },
			["Golden Sunset"]      = { clock = 18.2, bright = 2.6, exp = 0.25, fogEnd = 900, sat = 0.25, con = 0.12, atmo = 0.38 },
			["Midnight Neon"]      = { clock = 1.5, bright = 1.1, exp = -0.1, fogEnd = 700, sat = 0.35, con = 0.2, atmo = 0.45 },
			["Overcast Fog"]       = { clock = 11, bright = 1.5, exp = 0,    fogEnd = 350, sat = -0.2, con = -0.05, atmo = 0.65 },
			["High Contrast Pro"]  = { clock = 13, bright = 2.8, exp = 0.2,  fogEnd = 2500, sat = 0.15, con = 0.25, atmo = 0.1 },
		}

		actions.bloomEnabled      = function(v) config.bloomEnabled = v == true syncBloom() end
		actions.bloomIntensity    = function(v) config.bloomIntensity = v syncBloom() end
		actions.bloomSize         = function(v) config.bloomSize = v syncBloom() end
		actions.bloomThreshold    = function(v) config.bloomThreshold = v syncBloom() end
		actions.sunRaysEnabled    = function(v) config.sunRaysEnabled = v == true syncSunRays() end
		actions.sunRaysIntensity  = function(v) config.sunRaysIntensity = v syncSunRays() end
		actions.sunRaysSpread     = function(v) config.sunRaysSpread = v syncSunRays() end
		actions.blurEnabled       = function(v) config.blurEnabled = v == true syncBlur() end
		actions.blurSize          = function(v) config.blurSize = v syncBlur() end
		actions.dofEnabled        = function(v) config.dofEnabled = v == true syncDof() end
		actions.dofFocusDistance  = function(v) config.dofFocusDistance = v syncDof() end
		actions.dofInFocusRadius  = function(v) config.dofInFocusRadius = v syncDof() end
		actions.dofFarIntensity   = function(v) config.dofFarIntensity = v syncDof() end
		actions.atmoEnabled       = function(v) config.atmoEnabled = v == true syncAtmo() end
		actions.atmoDensity       = function(v) config.atmoDensity = v syncAtmo() end
		actions.atmoOffset        = function(v) config.atmoOffset = v syncAtmo() end
		actions.groundFogEnabled  = function(v) config.groundFogEnabled = v == true syncAtmo() end
		actions.groundFogDensity  = function(v) config.groundFogDensity = v syncAtmo() end
		actions.groundFogHeight   = function(v) config.groundFogHeight = v syncAtmo() end
		actions.lightBrightness   = function(v) config.lightBrightness = v Lighting.Brightness = v end
		actions.lightExposure     = function(v) config.lightExposure = v Lighting.ExposureCompensation = v end
		actions.lightClockTime    = function(v) config.lightClockTime = v Lighting.ClockTime = v end
		actions.lightFogEnd       = function(v) config.lightFogEnd = v Lighting.FogEnd = v end
		actions.lightSaturation   = function(v) config.lightSaturation = v syncColor() end
		actions.lightContrast     = function(v) config.lightContrast = v syncColor() end
		actions.lightingPreset    = function(name)
			config.lightingPreset = name
			local p = presets[name]
			if not p then return end
			config.lightClockTime = p.clock
			config.lightBrightness = p.bright
			config.lightExposure = p.exp
			config.lightFogEnd = p.fogEnd
			config.lightSaturation = p.sat
			config.lightContrast = p.con
			config.atmoDensity = p.atmo
			Lighting.ClockTime = p.clock
			Lighting.Brightness = p.bright
			Lighting.ExposureCompensation = p.exp
			Lighting.FogEnd = p.fogEnd
			syncColor()
			syncAtmo()
		end

		T(left, "Bloom", "bloomEnabled")
		S(left, "Bloom Intensity", "bloomIntensity", 0, 4, 0.05)
		S(left, "Bloom Size", "bloomSize", 4, 56, 1)
		S(left, "Bloom Threshold", "bloomThreshold", 0.1, 2, 0.05)
		T(left, "Sun Rays", "sunRaysEnabled")
		S(left, "Sun Rays Intensity", "sunRaysIntensity", 0, 1, 0.02)
		S(left, "Sun Rays Spread", "sunRaysSpread", 0, 1, 0.05)
		T(left, "Blur", "blurEnabled")
		S(left, "Blur Size", "blurSize", 1, 40, 1)
		T(left, "Depth of Field", "dofEnabled")
		S(left, "DOF Focus Distance", "dofFocusDistance", 5, 200, 1, " st")
		S(left, "DOF In-Focus Radius", "dofInFocusRadius", 1, 80, 1, " st")
		S(left, "DOF Far Intensity", "dofFarIntensity", 0, 1, 0.05)

		D(right, "Lighting Preset", "lightingPreset", { "Clear Atmosphere", "Golden Sunset", "Midnight Neon", "Overcast Fog", "High Contrast Pro" })
		S(right, "Brightness", "lightBrightness", 0, 6, 0.1)
		S(right, "Exposure", "lightExposure", -2, 2, 0.05)
		S(right, "Clock Time", "lightClockTime", 0, 24, 0.25, " h")
		S(right, "Fog End", "lightFogEnd", 50, 3000, 25, " st")
		S(right, "Saturation", "lightSaturation", -1, 1, 0.05)
		S(right, "Contrast", "lightContrast", -1, 1, 0.05)
		T(right, "Atmosphere", "atmoEnabled")
		S(right, "Atmosphere Density", "atmoDensity", 0, 1, 0.02)
		S(right, "Atmosphere Offset", "atmoOffset", 0, 1, 0.02)
		T(right, "Ground Fog", "groundFogEnabled")
		S(right, "Ground Fog Density", "groundFogDensity", 0, 1, 0.02)
		S(right, "Ground Fog Height", "groundFogHeight", 1, 30, 1, " st")
		right:colorpicker({ name = "Fog Color", flag = "fogColor", color = fogColor, callback = function(c) fogColor = c Lighting.FogColor = c syncAtmo() end })
		right:colorpicker({ name = "Ambient Color", flag = "ambColor", color = ambColor, callback = function(c) ambColor = c Lighting.Ambient = c syncColor() syncAtmo() end })
		T(right, "Camera FOV", "camFovEnabled")
		S(right, "Camera FOV Value", "camFov", 40, 120, 1, "°")
		S(right, "Max Camera Zoom", "maxZoom", 20, 1000, 10, " st", 128)
	end

	-- ---------- Settings ----------
	window:seperator({ name = "Settings" })

	local configPage, perfPage = window:tab({ name = "Settings", tabs = { "Config", "Performance" } })

	do
		local left, right = P(perfPage, "FPS & Optimizer", "Server")
		B(left, "Remove Textures & Decals", "optRemoveTextures")
		B(left, "Disable Particles & Trails", "optRemoveParticles")
		B(left, "Disable Shadows & Reflections", "optRemoveShadows")
		T(left, "Low Quality Mode", "optLowQuality")
		T(left, "FPS Cap", "optFpsCapEnabled")
		S(left, "Target FPS", "optFpsTarget", 15, 360, 5, " fps")
		T(left, "Disable 3D Render Unfocused", "renderOffFocus")

		B(right, "Rejoin Server", "rejoin")
		B(right, "Server Hop", "serverHop")
		B(right, "Join Small Server", "joinSmallServer")
		B(right, "Copy Job ID", "copyJobId")
		T(right, "Anti Scam (Auto-Decline Trades)", "antiScam")
	end

	do
		local cfgCol = configPage:column({})
		local cfg = cfgCol:section({ name = "Profiles", default = true })

		local currentCfg = ""
		local cfgList = nil

		local function listConfigs()
			local names = {}
			if isfolder and listfiles then
				pcall(function()
					for _, file in ipairs(listfiles("uda/configs")) do
						local name = file:match("([^/\\]+)%.cfg$")
						if name then table.insert(names, name) end
					end
				end)
			end
			return (#names > 0) and names or { "default" }
		end

		cfg:textbox({ name = "Config Name", flag = "cfg_name", placeholder = "enter name...", callback = function(v) currentCfg = v end })
		cfgList = D(cfg, "Saved Configs", "cfg_list", listConfigs(), nil, "cfgList")
		actions.cfgList = function(v) currentCfg = v end

		actions.cfgLoad = function()
			if currentCfg == "" or not readfile then return end
			local path = "uda/configs/" .. currentCfg .. ".cfg"
			if isfile and not isfile(path) then notify("Config", "Not found: " .. currentCfg) return end
			local okL, raw = pcall(readfile, path)
			if okL and raw then
				applyingConfig = true
				pcall(function() library:load_config(raw) end)
				applyingConfig = false
				notify("Config", "Loaded: " .. currentCfg)
			end
		end
		actions.cfgSave = function()
			if currentCfg == "" or not writefile then return end
			pcall(function()
				if makefolder then
					makefolder("uda")
					makefolder("uda/configs")
				end
				writefile("uda/configs/" .. currentCfg .. ".cfg", library:get_config())
				if cfgList then cfgList.refresh_options(listConfigs()) end
				notify("Config", "Saved: " .. currentCfg)
			end)
		end
		actions.cfgDelete = function()
			if currentCfg == "" or not delfile then return end
			local path = "uda/configs/" .. currentCfg .. ".cfg"
			if isfile and isfile(path) then
				pcall(delfile, path)
				if cfgList then cfgList.refresh_options(listConfigs()) end
				notify("Config", "Deleted: " .. currentCfg)
			end
		end
		actions.cfgRefresh = function()
			if cfgList then cfgList.refresh_options(listConfigs()) end
		end

		B(cfg, "Load", "cfgLoad")
		B(cfg, "Save", "cfgSave")
		B(cfg, "Delete", "cfgDelete")
		B(cfg, "Refresh List", "cfgRefresh")
		T(cfg, "Auto Save Settings", "autoSave")

		local menuCol = configPage:column({})
		local menu = menuCol:section({ name = "Menu", default = true })
		menu:keybind({ name = "Menu Keybind (PC)", flag = "menu_key", key = Enum.KeyCode.RightShift, callback = function() end })
		B(menu, "Unload uda", "unloadUda")
	end

	building = false

	settingsSnapshotProvider = function()
		local snap = {}
		for k, v in pairs(library.flags) do snap[k] = v end
		return snap
	end

	if startupFlags then
		applyingConfig = true
		for flag, val in pairs(startupFlags) do
			if flag ~= "noclip" and flag ~= "btn_unloadUda" and flag ~= "btn_resetChar" and flag ~= "btn_rejoin" and flag ~= "btn_serverHop" and flag ~= "btn_joinSmallServer" then
				local setter = library.config_flags[flag]
				if setter then pcall(setter, val) end
			end
		end
		applyingConfig = false
	end

	for _, fn in ipairs(deferredOn) do pcall(fn) end

	local function refreshPlayerDropdown()
		if not targetDropdown or type(targetDropdown.refresh_options) ~= "function" then return end
		local list = { "None" }
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= LocalPlayer then table.insert(list, p.Name) end
		end
		targetDropdown.refresh_options(list)
		if not selectedTarget or selectedTarget == "None" or not Players:FindFirstChild(selectedTarget) then
			selectedTarget = list[2] or "None"
			pcall(function() targetDropdown.set(selectedTarget) end)
		end
	end

	Ux.track(Players.PlayerAdded:Connect(function(plr)
		if not isCurrentRun() then return end
		pcall(refreshPlayerDropdown)
		if plr ~= LocalPlayer then
			pcall(getOrCreateEspEntry, plr)
			plr.CharacterAdded:Connect(function()
				if not isCurrentRun() then return end
				Ux.requestSkeletonFor(plr, 0.5)
			end)
		end
	end))
	Ux.track(Players.PlayerRemoving:Connect(function(plr)
		if not isCurrentRun() then return end
		pcall(refreshPlayerDropdown)
		pcall(removeEspEntry, plr)
		pcall(Ux.skelDestroyPlayer, plr)
	end))

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer then
			pcall(getOrCreateEspEntry, plr)
			plr.CharacterAdded:Connect(function()
				if not isCurrentRun() then return end
				Ux.requestSkeletonFor(plr, 0.5)
			end)
		end
	end

	if LocalPlayer then
		local function onLocalCharAdded(char)
			if not isCurrentRun() then return end
			respawnSitGuardUntil = os.clock() + 1.5
			Ux.wasForced = false
			lastPhysChar = nil
			local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 4)
			if hum then
				clearRespawnSitState(hum)
				hum.Seated:Connect(function(active)
					if active and isCurrentRun() and not state.rcActive and os.clock() < respawnSitGuardUntil then
						clearRespawnSitState(hum)
					end
				end)
			end
			if state.knifeTp then
				attachKnifeTpListener(char)
			end
			task.delay(0.15, function()
				if not isCurrentRun() or not char.Parent then return end
				if not state.noclip then restoreNormalCharacterCollision(char) end
				if state.fakeKorblox then setFakeKorblox(true) end
				if state.fakeHeadless then setFakeHeadless(true) end
				if config.trailEnabled then updateWalkTrail() end
			end)
		end
		if LocalPlayer.Character then onLocalCharAdded(LocalPlayer.Character) end
		Ux.track(LocalPlayer.CharacterAdded:Connect(onLocalCharAdded))
	end

	-- Background Role Polling & Round Lifecycle Loop (supports Pre-Round Role Detection!)
	local getPlayerDataRemote = nil
	pcall(function()
		local rem = ReplicatedStorage:FindFirstChild("Remotes")
		local gp = rem and rem:FindFirstChild("Gameplay")
		getPlayerDataRemote = (gp and gp:FindFirstChild("GetPlayerData")) or ReplicatedStorage:FindFirstChild("GetPlayerData", true)
	end)

	task.spawn(function()
		local wasInRound = false
		while isCurrentRun() do
			pcall(function()
				if getPlayerDataRemote and getPlayerDataRemote:IsA("RemoteFunction") then
					local okData, data = pcall(function() return getPlayerDataRemote:InvokeServer() end)
					if okData and type(data) == "table" then
						roles = data
						local foundM, foundS = nil, nil
						for name, info in pairs(data) do
							if type(info) == "table" and not info.Dead and not info.Killed then
								if info.Role == "Murderer" then foundM = name
								elseif info.Role == "Sheriff" then foundS = name end
							end
						end
						Murderer = foundM or Fetch("Knife")
						Sheriff = foundS or Fetch("Gun")
					end
				else
					Murderer = Fetch("Knife")
					Sheriff = Fetch("Gun")
				end

				-- Check local player's role (works BOTH pre-round before weapons spawn AND during round)
				if LocalPlayer then
					local myRole = resolveLiveOrPreRoundRole(LocalPlayer)
					if myRole then
						if state.roleNotif and lastNotifiedRole ~= myRole then
							lastNotifiedRole = myRole
							showRoleBanner(myRole)
						end
					elseif not Murderer and not Sheriff and TargetModel("Map") == nil then
						lastNotifiedRole = nil
					end
				end

				local inRound = (Murderer ~= nil or Sheriff ~= nil or TargetModel("Map") ~= nil)
				if inRound and not wasInRound then
					wasInRound = true
					if state.autoEndRound then
						task.delay(1.8, function()
							if isCurrentRun() and state.autoEndRound then
								directTeleport(resolveLobbyDestination())
							end
						end)
					end
				elseif not inRound and wasInRound then
					wasInRound = false
				end
			end)
			task.wait(0.75)
		end
	end)

	pcall(home.welcome)
	notify("uda 2.1.0", "Loaded")
end, debug.traceback)

if not ok then
	safeWarn("[uda] Runtime error: " .. tostring(result))
	-- A failed load leaves nothing to unload, so allow another execution.
	if env._UDA_RUN_TOKEN == RUN_TOKEN then env._UDA_INSTANCE = nil end
end
