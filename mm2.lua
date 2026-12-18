local function _0xCB0E(msg)
pcall(function()
print(tostring(msg))
end)
end
local function _0xDD01(msg)
pcall(function()
warn(tostring(msg))
end)
end
_0xCB0E(string.char(91,117,100,97,93,32,83,116,97,114,116,105,110,103,32,117,100,97,32,50,46,49,46,48,46,46,46,32,98,117,105,108,100,32,50,46,49,46,48,45,97,105,109))
local _0x41E6 = game:GetService(string.char(80,108,97,121,101,114,115))
local _0x330D = game:GetService(string.char(82,117,110,83,101,114,118,105,99,101))
local _0x2FD0 = game:GetService(string.char(84,119,101,101,110,83,101,114,118,105,99,101))
local _0xD581 = game:GetService(string.char(85,115,101,114,73,110,112,117,116,83,101,114,118,105,99,101))
local _0xCC33 = game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101))
local _0x3105 = game:GetService(string.char(72,116,116,112,83,101,114,118,105,99,101))
local _0x2F72 = game:GetService(string.char(76,105,103,104,116,105,110,103))
local _0x9896 = game:GetService(string.char(86,105,114,116,117,97,108,85,115,101,114))
local _0x70D7 = game:GetService(string.char(84,101,108,101,112,111,114,116,83,101,114,118,105,99,101))
local function _0xA2CD()
local _0x4B80, _0x156A = pcall(function()
return (type(getgenv) ==string.char(102,117,110,99,116,105,111,110)) and getgenv() or nil
end)
if _0x4B80 and type(_0x156A) ==string.char(116,97,98,108,101)then
return _0x156A
end
return _G
end
local _0x9F02 = _0xA2CD()
if _0x9F02._UDA_INSTANCE == true then
_0xDD01(string.char(91,117,100,97,93,32,65,108,114,101,97,100,121,32,114,117,110,110,105,110,103,58,32,116,104,101,32,115,101,99,111,110,100,32,101,120,101,99,117,116,105,111,110,32,119,97,115,32,105,103,110,111,114,101,100,46,32,85,115,101,32,85,110,108,111,97,100,32,117,100,97,32,105,110,32,83,101,116,116,105,110,103,115,32,62,32,67,111,110,102,105,103,32,102,105,114,115,116,46))
pcall(function()
game:GetService(string.char(83,116,97,114,116,101,114,71,117,105)):SetCore(string.char(83,101,110,100,78,111,116,105,102,105,99,97,116,105,111,110), { Title =string.char(117,100,97), Text =string.char(65,108,114,101,97,100,121,32,114,117,110,110,105,110,103), Duration = 3 })
end)
return
end
_0x9F02._UDA_INSTANCE = true
_0x9F02.udaProfiles = _0x9F02.udaProfiles or { Profiles = {} }
local _0x95BB = {}
_0x9F02._UDA_RUN_TOKEN = _0x95BB
local function _0x26CB()
return _0x9F02._UDA_RUN_TOKEN == _0x95BB
end
local function _0x74AE()
if _0x41E6.LocalPlayer then
return _0x41E6.LocalPlayer
end
local _0x5140 = os.clock()
while not _0x41E6.LocalPlayer and (os.clock() - _0x5140) < 12 do
task.wait(0.05)
end
return _0x41E6.LocalPlayer
end
local _0x14F3 = _0x74AE()
local _0xF37D = (type(hookmetamethod) ==string.char(102,117,110,99,116,105,111,110)) and hookmetamethod or nil
local _0x813E = (type(getnamecallmethod) ==string.char(102,117,110,99,116,105,111,110)) and getnamecallmethod or function() return""end
local _0x7F97 = (type(checkcaller) ==string.char(102,117,110,99,116,105,111,110)) and checkcaller or function() return false end
local _0x9491 = (type(newcclosure) ==string.char(102,117,110,99,116,105,111,110)) and newcclosure or function(_0xAEBD) return _0xAEBD end
local _0x7B94 = (type(firetouchinterest) ==string.char(102,117,110,99,116,105,111,110)) and firetouchinterest or nil
local _0x44A6 = (type(setclipboard) ==string.char(102,117,110,99,116,105,111,110)) and setclipboard
or (type(toclipboard) ==string.char(102,117,110,99,116,105,111,110)) and toclipboard
or nil
if type(table.clear) ~=string.char(102,117,110,99,116,105,111,110)then
function table.clear(_0xB409)
for _0x2B60 in pairs(_0xB409) do
_0xB409[_0x2B60] = nil
end
end
end
if type(table.find) ~=string.char(102,117,110,99,116,105,111,110)then
function table.find(_0xB409, val)
for i, _0x15D0 in ipairs(_0xB409) do
if _0x15D0 == val then
return i
end
end
return nil
end
end
local function _0xAFCF(_0x357F)
if typeof(_0x357F) ~=string.char(73,110,115,116,97,110,99,101)then
return false
end
local _0x4B80 = pcall(function()
local _0xBF75 = Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_0xBF75.Name =string.char(95,85,100,97,80,114,111,98,101)_0xBF75.Parent = _0x357F
_0xBF75:Destroy()
end)
return _0x4B80
end
local function _0x4543()
if _0x14F3 then
local _0x5A52, _0x89B8 = pcall(function()
return _0x14F3:FindFirstChildOfClass(string.char(80,108,97,121,101,114,71,117,105)) or _0x14F3:WaitForChild(string.char(80,108,97,121,101,114,71,117,105), 6)
end)
if _0x5A52 and _0xAFCF(_0x89B8) then
return _0x89B8
end
end
local _0x9C48, _0x594D = pcall(function()
return game:GetService(string.char(67,111,114,101,71,117,105))
end)
if _0x9C48 and _0xAFCF(_0x594D) then
return _0x594D
end
local _0x156A = _0xA2CD()
local _0x5041 = (type(gethui) ==string.char(102,117,110,99,116,105,111,110)and gethui)
or (type(_0x156A.gethui) ==string.char(102,117,110,99,116,105,111,110)and _0x156A.gethui)
or nil
if _0x5041 then
local _0x4B80, _0xF63E = pcall(_0x5041)
if _0x4B80 and _0xAFCF(_0xF63E) then
return _0xF63E
end
end
return workspace
end
local function _0x2CF7()
local _0x68F8 = {}
local function _0x7845(_0x7D41)
if typeof(_0x7D41) ==string.char(73,110,115,116,97,110,99,101)and _0xAFCF(_0x7D41) and not table.find(_0x68F8, _0x7D41) then
table.insert(_0x68F8, _0x7D41)
end
end
_0x7845(_0x4543())
pcall(function()
if type(gethui) ==string.char(102,117,110,99,116,105,111,110)then
_0x7845(gethui())
end
end)
pcall(function()
_0x7845(game:GetService(string.char(67,111,114,101,71,117,105)))
end)
if _0x14F3 then
pcall(function()
local _0x89B8 = _0x14F3:FindFirstChildOfClass(string.char(80,108,97,121,101,114,71,117,105))
if _0x89B8 then _0x7845(_0x89B8) end
end)
end
return _0x68F8
end
local function _0x3370()
local _0x30E0 = {string.char(85,100,97,84,111,103,103,108,101),string.char(85,100,97,70,97,108,108,98,97,99,107,66,97,110,110,101,114),string.char(85,100,97,70,97,108,108,98,97,99,107,87,105,110,100,111,119,71,117,105),string.char(85,100,97,72,111,115,116,71,117,105),string.char(95,85,100,97,77,97,112,86,111,116,101,78,111,116,105,102),string.char(95,82,111,108,101,78,111,116,105,102),string.char(95,85,100,97,69,115,112,79,118,101,114,108,97,121),string.char(95,85,100,97,65,105,109,79,118,101,114,108,97,121),string.char(95,85,100,97,68,114,111,112,100,111,119,110,71,117,105),string.char(95,85,100,97,65,117,114,97,67,105,114,99,108,101,70,111,108,100,101,114),string.char(95,85,100,97,83,116,101,97,108,116,104,70,108,111,111,114),string.char(95,85,100,97,71,114,111,117,110,100,70,111,103),
}
for _0xB7B4, _0x7D41 in ipairs(_0x2CF7()) do
for _0xB7B4, _0x26C2 in ipairs(_0x30E0) do
pcall(function()
local _0xD689 = _0x7D41:FindFirstChild(_0x26C2)
if _0xD689 then _0xD689:Destroy() end
end)
end
end
end
_0x3370()
local function _0x282B(url)
local _0x50FA = {}
if type(request) ==string.char(102,117,110,99,116,105,111,110)then
table.insert(_0x50FA, function()
local _0xA58E = request({ Url = url, Method =string.char(71,69,84)})
if type(_0xA58E) ==string.char(116,97,98,108,101)then
return _0xA58E.Body or _0xA58E.body or _0xA58E.Content
elseif type(_0xA58E) ==string.char(115,116,114,105,110,103)then
return _0xA58E
end
return nil
end)
end
if type(http) ==string.char(116,97,98,108,101)and type(http.request) ==string.char(102,117,110,99,116,105,111,110)then
table.insert(_0x50FA, function()
local _0xA58E = http.request({ Url = url, Method =string.char(71,69,84)})
if type(_0xA58E) ==string.char(116,97,98,108,101)then
return _0xA58E.Body or _0xA58E.body or _0xA58E.Content
elseif type(_0xA58E) ==string.char(115,116,114,105,110,103)then
return _0xA58E
end
return nil
end)
end
if type(http_request) ==string.char(102,117,110,99,116,105,111,110)then
table.insert(_0x50FA, function()
local _0xA58E = http_request({ Url = url, Method =string.char(71,69,84)})
if type(_0xA58E) ==string.char(116,97,98,108,101)then
return _0xA58E.Body or _0xA58E.body or _0xA58E.Content
elseif type(_0xA58E) ==string.char(115,116,114,105,110,103)then
return _0xA58E
end
return nil
end)
end
pcall(function()
if type(game.HttpGet) ==string.char(102,117,110,99,116,105,111,110)then
table.insert(_0x50FA, function() return game:HttpGet(url) end)
end
end)
pcall(function()
if type(game.HttpGetAsync) ==string.char(102,117,110,99,116,105,111,110)then
table.insert(_0x50FA, function() return game:HttpGetAsync(url) end)
end
end)
for _0xB7B4, _0xAEBD in ipairs(_0x50FA) do
local _0x4B80, _0x06B2 = pcall(_0xAEBD)
if _0x4B80 and type(_0x06B2) ==string.char(115,116,114,105,110,103)and #_0x06B2 > 0 then
return _0x06B2
end
end
return nil
endlocal _0xFA98, _0x732B = nil, nil
local _0x50C4
local _0x8FDE = {}
local _0x80BF = {}
local _0x8EF4 = nil
local _0x953F = false
local _0x951E = setmetatable({}, { __mode =string.char(107)})
local _0xFEFF = nil
local _0x5B41 = {farmMode =string.char(78,101,97,114,101,115,116,32,43,32,88,80,32,70,97,114,109),
farmSpeed = 26,
murdererSafeRadius = 35,
stealthAutoFarm = false,
auraDistance = 20,
knifeLead = 0.04,
knifeWallCheck = true,
knifeMobileAuto = false,
knifeFovOnly = true,
knifeOriginAlign = true,
knifeSpeed = 0,
espRoleStep = 6,
voteWindow = 16,
silentAimFovOnly = true,
silentAimWallCheck = false,
silentAimLead = 0.14,
silentAimPingComp = true,
silentAimWallbang = true,
silentAimHitChance = 100,
silentAimBlockOthers = false,
silentAimTapShoot = true,
silentAimHitHalfWidth = 1.5,silentAimSweep = true,silentAimMode =string.char(71,117,97,114,97,110,116,101,101,100),autoShootMode =string.char(71,117,97,114,97,110,116,101,101,100),autoShootWallCheck = true,silentAimBehind = true,tpShotMaxLead = 8,silentAimSweepDist = 15,fovEnabled = false,
fovRadius = 150,
fovStyle =string.char(80,117,108,115,101,32,82,105,110,103),
fovMaterial =string.char(83,111,108,105,100),
fovThickness = 1.8,
fovSpinSpeed = 2.6,
fovCenterLock = true,
cursorEnabled = false,
cursorStyle =string.char(73,115,114,97,101,108,32,83,116,97,114),
cursorSpinSpeed = 3.4,
cursorSize = 38,walkSpeedVal = 16,
jumpPowerVal = 50,
orbitRadius = 10,
orbitSpeed = 4.5,
flingPower = 950,
selectedEmote =string.char(100,97,98),
selectedToy =string.char(80,114,97,110,107,66,111,109,98),
autoSaveEnabled = false,espBox = false,
espSkeleton = false,
espSkeletonThickness= 4.0,
espSkeletonCurve = 4,
espSkeletonTransp = 0.0,
espTracers = false,
espTracerOrigin =string.char(70,114,111,109,32,79,110,32,84,111,112),
espGun = false,
espXray = false,
espName = true,
espDistance = true,
espRole = true,
playerChams = false,
coinESP = false,
coinEspClosest = true,
coinEspVisible = true,
coinEspCount = 8,
coinEspDistance = 150,
trailEnabled = false,
bloomEnabled = false,
bloomIntensity = 1.1,
bloomSize = 24,
bloomThreshold = 0.9,
atmoEnabled = false,
atmoDensity = 0.35,
atmoOffset = 0.25,
sunRaysEnabled = false,
sunRaysIntensity = 0.25,
sunRaysSpread = 0.5,
blurEnabled = false,
blurSize = 10,
dofEnabled = false,
dofFocusDistance = 25,
dofInFocusRadius = 15,
dofFarIntensity = 0.6,
groundFogEnabled = false,
groundFogDensity = 0.45,
groundFogHeight = 8,lightingPreset =string.char(67,108,101,97,114,32,65,116,109,111,115,112,104,101,114,101),
lightBrightness = 2.2,
lightExposure = 0.1,
lightClockTime = 14.0,
lightFogEnd = 1200,
lightSaturation = 0.05,
lightContrast = 0.05,
lightAtmoDensity = 0.25,optTextures = false,
optParticles = false,
optShadows = false,
optLowQuality = false,
optFpsTarget = 9999,
optFpsCapEnabled = false,
}
local _0xA211 =string.char(117,100,97,95,109,109,50,95,115,101,116,116,105,110,103,115,95,118,49,48,57,46,106,115,111,110)local _0xA69C = nil
local _0x798D = nil
local _0x8C6F = false
local function _0xEF71()
pcall(function()
local _0xEE9C = writefile
or (syn and syn.write_file)
or (filesystem and filesystem.writefile)
if type(_0xEE9C) ~=string.char(102,117,110,99,116,105,111,110)then return end
local _0x07FC = {}
for _0x2B60, _0x15D0 in pairs(_0x5B41) do
_0x07FC[_0x2B60] = _0x15D0
end
if _0xA69C then
local _0x724F, _0xF2C9 = pcall(_0xA69C)
if _0x724F and type(_0xF2C9) ==string.char(116,97,98,108,101)then
_0x07FC.__flags = _0xF2C9
end
end
_0xEE9C(_0xA211, _0x3105:JSONEncode(_0x07FC))
end)
end
local _0x83F8 = 0
local function _0xAEF5()
if not _0x5B41.autoSaveEnabled or _0x8C6F then return end
_0x83F8 = _0x83F8 + 1
local _0x01ED = _0x83F8
task.delay(0.6, function()
if _0x01ED == _0x83F8 and _0x5B41.autoSaveEnabled and not _0x8C6F and _0x26CB() then
_0xEF71()
end
end)
end
local function _0x6DC4()
pcall(function()
local _0x6C7B = readfile
or (syn and syn.read_file)
or (filesystem and filesystem.readfile)
if type(_0x6C7B) ~=string.char(102,117,110,99,116,105,111,110)then return end
local _0x4B80, _0x7C96 = pcall(_0x6C7B, _0xA211)
if not _0x4B80 or type(_0x7C96) ~=string.char(115,116,114,105,110,103)or _0x7C96 ==""then return end
local _0x847C, _0x07FC = pcall(function()
return _0x3105:JSONDecode(_0x7C96)
end)
if not _0x847C or type(_0x07FC) ~=string.char(116,97,98,108,101)then return end
for _0x2B60, _0x15D0 in pairs(_0x07FC) do
if _0x5B41[_0x2B60] ~= nil and type(_0x5B41[_0x2B60]) == type(_0x15D0) then
_0x5B41[_0x2B60] = _0x15D0
end
end
if _0x07FC.autoSaveEnabled == true and type(_0x07FC.__flags) ==string.char(116,97,98,108,101)then
_0x798D = _0x07FC.__flags
end
end)
end
_0x6DC4()
if _0x5B41.cursorStyle ==string.char(72,97,107,101,110,107,114,101,117,122)then _0x5B41.cursorStyle =string.char(83,112,105,110,32,67,114,111,115,115)end
local _0xC217 = {
autoFarm = false,
autoGrabGun = false,
dodgeKnife = false,
autoEndRound = false,
killAura = false,
killAuraCircle = false,
autoKillAll = false,
silentAim = false,
bulletTp = false,
knifeAimbot = false,
knifeTp = false,
killMurderer = false,
autoShootMurd = false,
faceThreat = false,
resolverEnabled = false,
flingTarget = false,
touchFling = false,
clickFling = false,
orbitTarget = false,
bombTarget = false,
spectateTarget = false,
loopGoToTarget = false,
fakeKorblox = false,
fakeHeadless = false,
roleNotif = false,
mapVoteNotif = false,
autoVotePad = false,
renderOffFocus = false,
autoEmote = false,
autoToy = false,
walkSpeed = false,
jumpPower = false,
noclip = false,
infiniteJump = false,
rcActive = false,
antiFling = false,
antiAfk = false,
antiScam = false,
}
local _0xA2C5 = nil
local _0xA12E = nil
local _0xAB30 = nil
local _0x1442 = false
local _0x1E44 = nil
local _0x8307 = nil
local _0xBE2D = nil
local _0x3D5E = nil
local _0xC10B = nil
local _0xA716 = nil
local function _0x526D()
return _0x14F3 and _0x14F3.Character
end
local function _0x1DA7()
local _0x7D41 = _0x526D()
return _0x7D41 and _0x7D41:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
end
local function _0x5DFE()
local _0x7D41 = _0x526D()
return _0x7D41 and _0x7D41:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
end
local function _0xB6C0()
if not _0xFEFF or _0xFEFF ==string.char(78,111,110,101)then return nil end
local _0x8F16 = _0x41E6:FindFirstChild(_0xFEFF)
if _0x8F16 and _0x8F16 ~= _0x14F3 then
return _0x8F16
end
return nil
end
local function _0x949C(Player, rolesTable)
if not Player then return false end
local _0xA41B = Player.Character
local _0xDCDD = _0xA41B and _0xA41B:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if not _0xA41B or not _0xDCDD or _0xDCDD.Health <= 0 then return false end
local _0xB576 = rolesTable and rolesTable[Player.Name]
if not _0xB576 then
return _0xA41B:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116)) ~= nil
end
if not _0xB576.Killed and not _0xB576.Dead then return true end
if _0xA41B:FindFirstChild(string.char(72,117,109,97,110,111,105,100,67,108,111,110,101,100)) then return true end
return false
end
local function _0xB798()
return _0xC217.autoFarm or _0x5B41.stealthAutoFarm
endlocal function _0x2DF7(_0x8F16)
if not _0x8F16 then return nil endlocal _0x488B = _0x8FDE and _0x8FDE[_0x8F16.Name]
if type(_0x488B) ==string.char(116,97,98,108,101)and type(_0x488B.Role) ==string.char(115,116,114,105,110,103)and _0x488B.Role ~=""then
local _0x5FE4 = string.lower(_0x488B.Role)
if _0x5FE4 ==string.char(109,117,114,100,101,114,101,114)or _0x5FE4 ==string.char(109,117,114,100)then
returnstring.char(77,117,114,100,101,114,101,114)elseif _0x5FE4 ==string.char(115,104,101,114,105,102,102)or _0x5FE4 ==string.char(104,101,114,111)then
return _0x488B.Role
elseif _0x5FE4 ==string.char(105,110,110,111,99,101,110,116)then
returnstring.char(73,110,110,111,99,101,110,116)end
endlocal _0xBAF5 = _0x8F16:GetAttribute(string.char(82,111,108,101)) or _0x8F16:GetAttribute(string.char(84,101,97,109)) or _0x8F16:GetAttribute(string.char(71,97,109,101,82,111,108,101))
if type(_0xBAF5) ==string.char(115,116,114,105,110,103)and _0xBAF5 ~=""then
local _0x5FE4 = string.lower(_0xBAF5)
if _0x5FE4:find(string.char(109,117,114,100), 1, true) then returnstring.char(77,117,114,100,101,114,101,114)end
if _0x5FE4:find(string.char(115,104,101,114,105,102,102), 1, true) or _0x5FE4:find(string.char(104,101,114,111), 1, true) then returnstring.char(83,104,101,114,105,102,102)end
if _0x5FE4:find(string.char(105,110,110,111), 1, true) then returnstring.char(73,110,110,111,99,101,110,116)end
end
for _0xB7B4, child in ipairs(_0x8F16:GetChildren()) do
if child:IsA(string.char(83,116,114,105,110,103,86,97,108,117,101)) then
local _0x096E = string.lower(child.Name)
local _0x15D0 = string.lower(child.Value)
if _0x096E ==string.char(114,111,108,101)or _0x096E ==string.char(103,97,109,101,114,111,108,101)or _0x096E ==string.char(116,101,97,109)then
if _0x15D0:find(string.char(109,117,114,100), 1, true) then returnstring.char(77,117,114,100,101,114,101,114)end
if _0x15D0:find(string.char(115,104,101,114,105,102,102), 1, true) or _0x15D0:find(string.char(104,101,114,111), 1, true) then returnstring.char(83,104,101,114,105,102,102)end
if _0x15D0:find(string.char(105,110,110,111), 1, true) then returnstring.char(73,110,110,111,99,101,110,116)end
end
end
endif _0x8F16.Name == _0xFA98 then
returnstring.char(77,117,114,100,101,114,101,114)elseif _0x8F16.Name == _0x732B then
returnstring.char(83,104,101,114,105,102,102)endlocal _0xA41B = _0x8F16.Character
local _0x04BC = _0x8F16:FindFirstChildOfClass(string.char(66,97,99,107,112,97,99,107))
local function _0x9082(substr)
substr = string.lower(substr)
if _0xA41B then
for _0xB7B4, item in ipairs(_0xA41B:GetChildren()) do
if item:IsA(string.char(84,111,111,108)) and string.find(string.lower(item.Name), substr, 1, true) then
return true
end
end
end
if _0x04BC then
for _0xB7B4, item in ipairs(_0x04BC:GetChildren()) do
if item:IsA(string.char(84,111,111,108)) and string.find(string.lower(item.Name), substr, 1, true) then
return true
end
end
end
return false
end
if _0x9082(string.char(107,110,105,102,101)) then
returnstring.char(77,117,114,100,101,114,101,114)elseif _0x9082(string.char(103,117,110)) or _0x9082(string.char(114,101,118,111,108,118,101,114)) or _0x9082(string.char(112,105,115,116,111,108)) then
returnstring.char(83,104,101,114,105,102,102)end
return nil
end
local function _0xB216(_0x8F16)
local _0xCDDE = _0x2DF7(_0x8F16)
if _0xCDDE ==string.char(77,117,114,100,101,114,101,114)then
returnstring.char(77,117,114,100,101,114,101,114), Color3.fromRGB(255, 65, 65)
elseif _0xCDDE ==string.char(83,104,101,114,105,102,102)or _0xCDDE ==string.char(72,101,114,111)then
return _0xCDDE, Color3.fromRGB(80, 165, 255)
end
returnstring.char(73,110,110,111,99,101,110,116), Color3.fromRGB(76, 225, 134)
endlocal _0x0368 = RaycastParams.new()
_0x0368.FilterType = Enum.RaycastFilterType.Exclude
local _0x6D89 = {}
local function _0xEA7E(_0xFF2D, _0x4DEF, ignoreCharacter)
if not _0xFF2D or not _0x4DEF then return true end
table.clear(_0x6D89)
if _0x14F3 and _0x14F3.Character then
table.insert(_0x6D89, _0x14F3.Character)
end
if ignoreCharacter then
table.insert(_0x6D89, ignoreCharacter)
end
local _0x8C8A = workspace.CurrentCamera
if _0x8C8A then
table.insert(_0x6D89, _0x8C8A)
end
_0x0368.FilterDescendantsInstances = _0x6D89
local _0x6B3F = _0x4DEF - _0xFF2D
if _0x6B3F.Magnitude <= 0.1 then return true end
for _0xB7B4 = 1, 6 do
local _0xB49C = workspace:Raycast(_0xFF2D, _0x6B3F, _0x0368)
if not _0xB49C then return true end
local _0x2069 = _0xB49C.Instance
if _0x2069 and _0x2069:IsA(string.char(66,97,115,101,80,97,114,116)) and _0x2069.CanCollide and _0x2069.Transparency < 0.95 then
return false
end
table.insert(_0x6D89, _0x2069)
_0x0368.FilterDescendantsInstances = _0x6D89
end
return true
end
local _0x44B5 = { roleCache = {}, skelToken = 0, espDrawn = false, ROLE_STEP = 6, ROLE_MAX = 12, dropdownGui = nil }
local _0xBDB9 = {}
for _0xB7B4, _0x7D41 in ipairs(_0x9F02._UDA_CONNS or {}) do pcall(function() _0x7D41:Disconnect() end) end
_0x9F02._UDA_CONNS = _0xBDB9
function _0x44B5.track(_0x7D41)
table.insert(_0xBDB9, _0x7D41)
return _0x7D41
end
_0x44B5.origCollide = setmetatable({}, { __mode =string.char(107)})
function _0x44B5.getRole(_0x8F16)
local _0xF782 = os.clock()
local _0x7D41 = _0x44B5.roleCache[_0x8F16]
if _0x7D41 and (_0xF782 - _0x7D41.t) < 0.2 then
return _0x7D41.text, _0x7D41.color
end
local _0x9776, _0x89DC = _0xB216(_0x8F16)
_0x44B5.roleCache[_0x8F16] = { _0xB409 = _0xF782, _0x9776 = _0x9776, _0x89DC = _0x89DC }
return _0x9776, _0x89DC
end
function _0x44B5.getGunDrop()
local _0x040B = _0x44B5.gunDropCache
if _0x040B and _0x040B.Parent then return _0x040B end
local _0xF782 = os.clock()
if _0xF782 - (_0x44B5.gunDropCheckAt or 0) < 0.8 then return nil end
_0x44B5.gunDropCheckAt = _0xF782
local _0x2D33 = workspace:FindFirstChild(string.char(71,117,110,68,114,111,112), true)
if _0x2D33 and _0x2D33:IsA(string.char(66,97,115,101,80,97,114,116)) then
_0x44B5.gunDropCache = _0x2D33
return _0x2D33
end
_0x44B5.gunDropCache = nil
return nil
endlocal function _0x421E()
local _0xAE95 = 0.08
pcall(function()
if _0x14F3 and type(_0x14F3.GetNetworkPing) ==string.char(102,117,110,99,116,105,111,110)then
local _0xF69A = _0x14F3:GetNetworkPing()
if type(_0xF69A) ==string.char(110,117,109,98,101,114)and _0xF69A > 0 and _0xF69A < 2 then
_0xAE95 = _0xF69A * 2.0
end
end
end)
return _0xAE95
end
local function _0xB301(_0x8F16, leadSeconds, includePingComp)
if not _0x8F16 or not _0x8F16.Character then return nil, nil end
local _0xA41B = _0x8F16.Character
local _0xDC97 = _0xA41B:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if not _0xDC97 then return nil, nil end
local _0xAD43 = _0xA41B:FindFirstChild(string.char(85,112,112,101,114,84,111,114,115,111)) or _0xA41B:FindFirstChild(string.char(84,111,114,115,111)) or _0xDC97
local _0xDCDD = _0xA41B:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
local _0x4EBF = _0xAD43.Position + Vector3.new(0, 0.25, 0)
local _0x2C85 = tonumber(leadSeconds) or 0.14
local _0x99E6 = (includePingComp ~= false and _0x5B41.silentAimPingComp) and math.clamp(_0x421E() * 0.55, 0, 0.45) or 0
local _0x6E3F = _0x2C85 + _0x99E6
local _0xAB08 = _0x44B5.targetVelocity(_0xDC97)
local _0xC051 = Vector3.new(_0xAB08.X, 0, _0xAB08.Z)
if _0xC051.Magnitude < 1.2 and _0xDCDD and _0xDCDD.MoveDirection.Magnitude > 0.05 then
local _0x9885 = (_0xDCDD.WalkSpeed > 0) and _0xDCDD.WalkSpeed or 16
_0xC051 = _0xDCDD.MoveDirection.Unit * _0x9885
end
local _0x3ED0
if _0xDCDD and _0xDCDD.FloorMaterial == Enum.Material.Air then_0x3ED0 = math.clamp(_0xAB08.Y * _0x6E3F - 0.5 * workspace.Gravity * _0x6E3F * _0x6E3F, -7, 7)
else
_0x3ED0 = math.clamp(_0xAB08.Y, -28, 28) * 0.35 * math.min(_0x6E3F, 0.18)
end
local _0xA445 = Vector3.new(_0xC051.X * _0x6E3F, _0x3ED0, _0xC051.Z * _0x6E3F)
if not _0xC217.resolverEnabled and not _0x5B41.silentAimPingComp then
local _0x59FA = (_0xDCDD and _0xDCDD.MoveDirection or Vector3.zero) * 16 * _0x2C85
return _0x4EBF + _0x59FA, _0xDC97
end
return _0x4EBF + _0xA445, _0xDC97
endlocal _0xCD09 = nil
local _0x1310 = {}
local _0xCB13 = nil
local _0x1645 = 0
local _0x7A99 = 0
local _0xE434 = {
UpperTorso = true,
LowerTorso = true,
Torso = true,
HumanoidRootPart = true,
Head = true,
}
local function _0xF7F1(_0xDCDD)
if not _0xDCDD or not _0xDCDD.Parent then return end
if _0xC217.rcActive then return end
pcall(function()
if _0xDCDD.Sit then _0xDCDD.Sit = false end
if _0xDCDD.PlatformStand then _0xDCDD.PlatformStand = false end
if _0xDCDD:GetState() == Enum.HumanoidStateType.Seated then
_0xDCDD:ChangeState(Enum.HumanoidStateType.GettingUp)
end
end)
end
local function _0x1A50(_0xA41B)
table.clear(_0x1310)
if not _0xA41B then return end
for _0xB7B4, _0x9A43 in ipairs(_0xA41B:GetDescendants()) do
if _0x9A43:IsA(string.char(66,97,115,101,80,97,114,116)) then
table.insert(_0x1310, _0x9A43)
if _0x44B5.origCollide[_0x9A43] == nil and not _0x44B5.wasForced then
_0x44B5.origCollide[_0x9A43] = _0xE434[_0x9A43.Name] and true or _0x9A43.CanCollide
end
end
end
end
local function _0x0BD7(_0xA41B)
_0xA41B = _0xA41B or _0x526D()
if not _0xA41B then return end
for _0xB7B4, _0x9A43 in ipairs(_0xA41B:GetDescendants()) do
if _0x9A43:IsA(string.char(66,97,115,101,80,97,114,116)) then
if _0xE434[_0x9A43.Name] then
_0x9A43.CanCollide = true
elseif _0x44B5.origCollide[_0x9A43] ~= nil then
_0x9A43.CanCollide = _0x44B5.origCollide[_0x9A43]
end
end
end
local _0xDCDD = _0xA41B:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if _0xDCDD and _0xDCDD.Health > 0 and not _0xC217.rcActive and not _0x44B5.flyPlatformStood then
pcall(function()
_0xDCDD.PlatformStand = false
if _0xDCDD:GetState() == Enum.HumanoidStateType.StrafingNoPhysics then
_0xDCDD:ChangeState(Enum.HumanoidStateType.Running)
end
end)
end
end
local function _0x2F24()
if _0xCD09 then return end
_0xCD09 = _0x330D.Stepped:Connect(function()
if not _0x26CB() then
if _0xCD09 then _0xCD09:Disconnect() _0xCD09 = nil end
return
end
pcall(function()
local _0xA41B = _0x14F3 and _0x14F3.Character
if not _0xA41B then
_0xCB13 = nil
table.clear(_0x1310)
return
end
local _0xE6C0 = os.clock()
if _0xA41B ~= _0xCB13 then
_0xCB13 = _0xA41B
_0x44B5.wasForced = false
_0x44B5.partsRefreshAt = _0xE6C0
_0x1A50(_0xA41B)
if not _0xC217.noclip then
_0x0BD7(_0xA41B)
end
elseif _0xE6C0 - (_0x44B5.partsRefreshAt or 0) > 6.0 then
_0x44B5.partsRefreshAt = _0xE6C0
_0x1A50(_0xA41B)
end
local _0xDCDD = _0xA41B:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if _0xDCDD and _0xDCDD.Health > 0 and not _0xC217.rcActive then
if os.clock() < _0x1645 or _0xDCDD.Sit or _0xDCDD:GetState() == Enum.HumanoidStateType.Seated then
_0xF7F1(_0xDCDD)
end
end
local _0x7347 = _0x949C(_0x14F3, _0x8FDE)
local _0x3D2D = (_0xC217.noclip == true)
or (_0x44B5.flingActive == true)
or (_0xC217.rcActive == true)
or (_0xB798() and _0x7347 and _0xE6C0 < (_0x44B5.farmActiveUntil or 0))
if _0x3D2D then
for i = #_0x1310, 1, -1 do
local _0x9A43 = _0x1310[i]
if not _0x9A43 or not _0x9A43.Parent then
table.remove(_0x1310, i)
elseif _0x9A43.CanCollide then
_0x9A43.CanCollide = false
end
end
else
if _0x44B5.wasForced then
_0x0BD7(_0xA41B)
elseif _0xE6C0 - _0x7A99 > 0.2 then
_0x7A99 = _0xE6C0
for i = #_0x1310, 1, -1 do
local _0x9A43 = _0x1310[i]
if not _0x9A43 or not _0x9A43.Parent then
table.remove(_0x1310, i)
elseif _0xE434[_0x9A43.Name] and not _0x9A43.CanCollide then
_0x9A43.CanCollide = true
end
end
end
end
_0x44B5.wasForced = _0x3D2D
end)
end)
end
_0x2F24()_0x44B5.af = { _0xE220 = setmetatable({}, { __mode =string.char(107)}), stepConn = nil, beatConn = nil, lastSafe = nil }
function _0x44B5.afTrack(_0xA41B)
local _0x73EF = _0x44B5.af.parts[_0xA41B]
if _0x73EF then return _0x73EF.list end
_0x73EF = { _0x318A = {} }
for _0xB7B4, _0x7B1B in ipairs(_0xA41B:GetDescendants()) do
if _0x7B1B:IsA(string.char(66,97,115,101,80,97,114,116)) then table.insert(_0x73EF.list, _0x7B1B) end
end
_0x73EF.conn = _0xA41B.DescendantAdded:Connect(function(_0x7B1B)
if _0x7B1B:IsA(string.char(66,97,115,101,80,97,114,116)) then table.insert(_0x73EF.list, _0x7B1B) end
end)
_0x44B5.af.parts[_0xA41B] = _0x73EF
return _0x73EF.list
end
function _0x44B5.afOwnMotion()
return _0x44B5.flingActive == true or _0xC217.touchFling or _0xC217.flingTarget or _0xC217.clickFling
or _0xC217.noclip or _0xC217.rcActive or _0xC217.autoFarm or _0x5B41.stealthAutoFarm
or _0x44B5.flyOn == true or _0x44B5.spinOn == true
end
function _0x44B5.afStep()
if _0x44B5.flingActive == true or _0xC217.touchFling or _0xC217.flingTarget or _0xC217.clickFling then return end
for _0xB7B4, _0x8F16 in ipairs(_0x41E6:GetPlayers()) do
local _0xA41B = _0x8F16 ~= _0x14F3 and _0x8F16.Character
if _0xA41B then
local _0x318A = _0x44B5.afTrack(_0xA41B)
for i = #_0x318A, 1, -1 do
local _0x9A43 = _0x318A[i]
if _0x9A43.Parent then
if _0x9A43.CanCollide then _0x9A43.CanCollide = false end
else
table.remove(_0x318A, i)
end
end
local _0xEBFC = _0xA41B:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0xEBFC and _0xEBFC.AssemblyAngularVelocity.Magnitude > 60 then
_0xEBFC.AssemblyAngularVelocity = Vector3.zero
end
end
end
end
function _0x44B5.afGuard()
local _0xDC97, _0xDCDD = _0x1DA7(), _0x5DFE()
if not _0xDC97 or not _0xDCDD or _0xDCDD.Health <= 0 then
_0x44B5.af.lastSafe = nil
return
end
if _0x44B5.afOwnMotion() then
_0x44B5.af.lastSafe = _0xDC97.CFrame
return
end
local _0x6499, _0x7594 = _0xDC97.AssemblyLinearVelocity, _0xDC97.AssemblyAngularVelocity
local _0xCF1B = Vector3.new(_0x6499.X, 0, _0x6499.Z).Magnitude
local _0x7C4A = math.max(120, (_0xDCDD.WalkSpeed or 16) * 3)
local _0xA0BA = math.max(120, (_0xDCDD.JumpPower or 50) * 1.6)
if _0xCF1B > _0x7C4A or _0x6499.Y > _0xA0BA or _0x7594.Magnitude > 45 then
_0xDC97.AssemblyLinearVelocity = Vector3.zero
_0xDC97.AssemblyAngularVelocity = Vector3.zero
local _0xA37A = _0x44B5.af.lastSafe
if _0xA37A and (_0xDC97.Position - _0xA37A.Position).Magnitude > 8 then
_0xDC97.CFrame = _0xA37A
end
return
end
_0x44B5.af.lastSafe = _0xDC97.CFrame
end
function _0x44B5.setAntiFling(_0xF0D7)
local _0x5C20 = _0x44B5.af
if _0x5C20.stepConn then _0x5C20.stepConn:Disconnect() _0x5C20.stepConn = nil end
if _0x5C20.beatConn then _0x5C20.beatConn:Disconnect() _0x5C20.beatConn = nil end
_0x5C20.lastSafe = nil
if _0xF0D7 then
_0x5C20.stepConn = _0x44B5.track(_0x330D.Stepped:Connect(function()
if _0x26CB() then pcall(_0x44B5.afStep) end
end))
_0x5C20.beatConn = _0x44B5.track(_0x330D.Heartbeat:Connect(function()
if _0x26CB() then pcall(_0x44B5.afGuard) end
end))
end
end_0x44B5.flingActive = false
_0x44B5.flingToken = 0
local _0x8031 = false
local function _0xF460()
local _0x65D0 = _0x8031
_0x8031 = false
_0x44B5.flingActive = false
_0x44B5.flingToken = _0x44B5.flingToken + 1
if _0x65D0 then
pcall(function()
local _0xDC97 = _0x1DA7()
if _0xDC97 then
_0xDC97.AssemblyLinearVelocity = Vector3.zero
_0xDC97.AssemblyAngularVelocity = Vector3.zero
end
_0x0BD7()
end)
end
end
local function _0x9A2C()
_0xF460()
_0x8031 = true
_0x44B5.flingActive = true
local _0x01ED = _0x44B5.flingToken
task.spawn(function()
local _0x68F6 = 0.1
while _0x8031 and _0x44B5.flingToken == _0x01ED and _0x26CB() do
_0x330D.Heartbeat:Wait()
local _0xEBFC = _0x1DA7()
if _0xEBFC and _0xEBFC.Parent then
local _0xAB08 = _0xEBFC.AssemblyLinearVelocity
_0xEBFC.AssemblyLinearVelocity = _0xAB08 * 10000 + Vector3.new(0, 10000, 0)
_0x330D.RenderStepped:Wait()
if _0xEBFC.Parent then _0xEBFC.AssemblyLinearVelocity = _0xAB08 end
_0x330D.Stepped:Wait()
if _0xEBFC.Parent then
_0xEBFC.AssemblyLinearVelocity = _0xAB08 + Vector3.new(0, _0x68F6, 0)
_0x68F6 = _0x68F6 * -1
end
end
end
end)
end
local function _0x4A63()
pcall(function()
if _0x8EF4 then
_0x8EF4:Cancel()
_0x8EF4 = nil
end
end)
end
local _0xFA3C = nil
local function _0x0EBD()
if _0xFA3C then
pcall(function() _0xFA3C:Destroy() end)
_0xFA3C = nil
end
end
local function _0xF14A()
pcall(function()
local _0xDC97 = _0x1DA7()
if _0xDC97 then
for _0xB7B4, child in ipairs(_0xDC97:GetChildren()) do
if child:IsA(string.char(66,111,100,121,86,101,108,111,99,105,116,121)) or child:IsA(string.char(76,105,110,101,97,114,86,101,108,111,99,105,116,121)) or child:IsA(string.char(66,111,100,121,80,111,115,105,116,105,111,110)) or child:IsA(string.char(66,111,100,121,71,121,114,111)) or child:IsA(string.char(66,111,100,121,65,110,103,117,108,97,114,86,101,108,111,99,105,116,121)) then
child:Destroy()
end
end
end
end)
_0x0EBD()
end
local function _0x70A2(enable)
pcall(function()
local _0xA41B = _0x526D()
if not _0xA41B then return end
for _0xB7B4, _0x9A43 in ipairs(_0xA41B:GetDescendants()) do
if _0x9A43:IsA(string.char(66,97,115,101,80,97,114,116)) and _0x9A43.Name ~=string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116)then
_0x9A43.LocalTransparencyModifier = enable and 0.75 or 0
if enable then
_0x9A43.CanCollide = false
else
if _0xE434[_0x9A43.Name] then
_0x9A43.CanCollide = true
elseif _0x44B5.origCollide[_0x9A43] ~= nil then
_0x9A43.CanCollide = _0x44B5.origCollide[_0x9A43]
end
end
end
end
end)
end
local function _0x67D0()
pcall(function()
local _0xDC97 = _0x1DA7()
local _0xDCDD = _0x5DFE()
if _0xDC97 then
_0xDC97.Anchored = false
_0xDC97.AssemblyLinearVelocity = Vector3.zero
_0xDC97.AssemblyAngularVelocity = Vector3.zero
end
if _0xDCDD then _0xDCDD.PlatformStand = false end
end)
_0x0EBD()
end
local function _0xC2AE(walkSpeed, jumpPower)
pcall(function()
local _0xDCDD = _0x5DFE()
if not _0xDCDD then return end
if walkSpeed ~= nil then _0xDCDD.WalkSpeed = walkSpeed end
if jumpPower ~= nil then
_0xDCDD.UseJumpPower = true
_0xDCDD.JumpPower = jumpPower
end
end)
end
function _0x50C4(itemName)
for _0xB7B4, _0x8F16 in ipairs(_0x41E6:GetPlayers()) do
local _0xA41B = _0x8F16.Character
local _0x04BC = _0x8F16:FindFirstChildOfClass(string.char(66,97,99,107,112,97,99,107))
if (_0xA41B and _0xA41B:FindFirstChild(itemName)) or (_0x04BC and _0x04BC:FindFirstChild(itemName)) then
return _0x8F16.Name
end
end
return nil
end
local function _0xEF55(toolName)
local _0xA41B = _0x526D()
local _0x04BC = _0x14F3 and _0x14F3:FindFirstChildOfClass(string.char(66,97,99,107,112,97,99,107))
local _0xDCDD = _0x5DFE()
if not _0xA41B or not _0xDCDD then return nil end
local _0x4771 = _0xA41B:FindFirstChild(toolName)
if _0x4771 and _0x4771:IsA(string.char(84,111,111,108)) then
return _0x4771
end
if _0x04BC then
local _0xCD38 = _0x04BC:FindFirstChild(toolName)
if _0xCD38 and _0xCD38:IsA(string.char(84,111,111,108)) then
pcall(function() _0xDCDD:EquipTool(_0xCD38) end)
return _0xCD38
end
end
return nil
endlocal _0x68AE = nil
local _0x339C = nil
local _0x583F = nil
local _0xDFA5 = 0
local function _0xD10E(_0x2069)
if not _0x2069 then return false end
local _0xF5E6 = string.lower(tostring(_0x2069.Name))
return string.find(_0xF5E6,string.char(108,111,98,98,121), 1, true) ~= nil
end
local function _0xA1A8(_0x2069)
if not _0x2069 or not _0x2069:IsA(string.char(77,111,100,101,108)) then return true end
if _0x41E6:GetPlayerFromCharacter(_0x2069) then return true end
if _0xD10E(_0x2069) then return true end
local _0x096E = string.lower(tostring(_0x2069.Name))
if _0x096E ==string.char(112,101,116,99,111,110,116,97,105,110,101,114)or _0x096E ==string.char(100,101,98,114,105,115)or _0x096E ==string.char(101,102,102,101,99,116,115)then
return true
end
return false
end
local function _0xEDCF()
local _0xF782 = os.clock()
if (_0xF782 - _0xDFA5) < 2.2 then
return
end
_0xDFA5 = _0xF782
if _0x68AE and _0x68AE.Parent == workspace
and _0x339C and _0x339C.Parent then
return
end
_0x68AE = nil
_0x339C = nil
_0x583F = nil
local _0xFA74, _0x9612 = nil, nil
for _0xB7B4, _0x37E3 in ipairs(workspace:GetChildren()) do
if not _0xA1A8(_0x37E3) then
local _0x2724 = _0x37E3:FindFirstChild(string.char(67,111,105,110,67,111,110,116,97,105,110,101,114)) or _0x37E3:FindFirstChild(string.char(67,111,105,110,67,111,110,116,97,105,110,101,114), true)
local _0x9B49 = _0x37E3:FindFirstChild(string.char(83,112,97,119,110,115)) or _0x37E3:FindFirstChild(string.char(83,112,97,119,110,115), true)
if _0x2724 then
_0x68AE = _0x37E3
_0x339C = _0x2724
_0x583F = _0x9B49
return
elseif _0x9B49 and not _0xFA74 then
_0xFA74, _0x9612 = _0x37E3, _0x9B49
end
end
end
if _0xFA74 then
_0x68AE = _0xFA74
_0x583F = _0x9612
return
end
for _0xB7B4, _0x357F in ipairs(workspace:GetChildren()) do
if (_0x357F:IsA(string.char(77,111,100,101,108)) or _0x357F:IsA(string.char(70,111,108,100,101,114)))
and not _0x41E6:GetPlayerFromCharacter(_0x357F)
and not _0xD10E(_0x357F) then
if not _0x339C then _0x339C = _0x357F:FindFirstChild(string.char(67,111,105,110,67,111,110,116,97,105,110,101,114)) end
if not _0x583F then _0x583F = _0x357F:FindFirstChild(string.char(83,112,97,119,110,115)) end
if _0x339C or _0x583F then
_0x68AE = _0x357F
return
end
end
end
end
local function _0x9CE6(_0xD46A)
_0xEDCF()
if _0xD46A ==string.char(67,111,105,110,67,111,110,116,97,105,110,101,114)then return (_0x339C and _0x339C.Parent) and _0x339C or nil end
if _0xD46A ==string.char(83,112,97,119,110,115)then return (_0x583F and _0x583F.Parent) and _0x583F or nil end
if _0xD46A ==string.char(77,97,112)then return (_0x68AE and _0x68AE.Parent) and _0x68AE or nil end
return nil
end
local function _0xCEB5(_0x9961)
if not _0x9961 or not _0x9961.Parent then return nil end
if _0x9961:IsA(string.char(66,97,115,101,80,97,114,116)) then return _0x9961.CFrame end
if _0x9961:IsA(string.char(77,111,100,101,108)) then
if _0x9961.PrimaryPart then return _0x9961.PrimaryPart.CFrame end
local _0x9A43 = _0x9961:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116), true)
if _0x9A43 then return _0x9A43.CFrame end
elseif _0x9961:IsA(string.char(65,116,116,97,99,104,109,101,110,116)) then
return _0x9961.WorldCFrame
end
return nil
end
local function _0xDECB()
for _0xB7B4, _0xD45F in ipairs(workspace:GetChildren()) do
if (_0xD45F:IsA(string.char(77,111,100,101,108)) or _0xD45F:IsA(string.char(70,111,108,100,101,114))) and _0xD10E(_0xD45F) then
for _0xB7B4, _0x9961 in ipairs(_0xD45F:GetDescendants()) do
if _0x9961:IsA(string.char(83,112,97,119,110,76,111,99,97,116,105,111,110)) then
return CFrame.new(_0x9961.Position + Vector3.new(0, 4.5, 0))
end
end
local _0x0D7A = _0xD45F:FindFirstChild(string.char(83,112,97,119,110), true)
or _0xD45F:FindFirstChild(string.char(76,111,98,98,121,83,112,97,119,110), true)
or _0xD45F:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116), true)
if _0x0D7A then
local _0xB1CE = _0xCEB5(_0x0D7A)
if _0xB1CE then return _0xB1CE * CFrame.new(0, 4.5, 0) end
end
end
end
for _0xB7B4, _0x26C2 in ipairs({string.char(76,111,98,98,121),string.char(76,111,98,98,121,83,112,97,119,110),string.char(83,112,97,119,110,76,111,99,97,116,105,111,110)}) do
local _0x9961 = workspace:FindFirstChild(_0x26C2, true)
if _0x9961 and _0x9961:IsA(string.char(66,97,115,101,80,97,114,116)) then return _0x9961.CFrame + Vector3.new(0, 3, 0) end
if _0x9961 and _0x9961:IsA(string.char(77,111,100,101,108)) then
local _0xA014 = _0x9961.PrimaryPart or _0x9961:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116), true)
if _0xA014 then return _0xA014.CFrame + Vector3.new(0, 3, 0) end
end
end
return CFrame.new(0, 10, 0)
end
local function _0x2041()
local _0xC095 = _0x9CE6(string.char(83,112,97,119,110,115))
if _0xC095 then
local _0x3D79 = {}
for _0xB7B4, _0x9B49 in ipairs(_0xC095:GetDescendants()) do
local _0xB1CE = _0xCEB5(_0x9B49)
if _0xB1CE and _0xB1CE.Position.Y > (workspace.FallenPartsDestroyHeight + 10) then
table.insert(_0x3D79, _0xB1CE)
end
end
if #_0x3D79 > 0 then
return _0x3D79[math.random(1, #_0x3D79)] * CFrame.new(0, 4.5, 0)
end
end
local _0x36DD = _0x9CE6(string.char(77,97,112))
if _0x36DD then
local _0x9A43 = _0x36DD:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116), true)
local _0xB1CE = _0xCEB5(_0x9A43)
if _0xB1CE then return _0xB1CE * CFrame.new(0, 5, 0) end
end
return nil
end
local function _0xB54E(_0xB1CE)
pcall(function()
local _0xA41B = _0x526D()
local _0xDC97 = _0x1DA7()
local _0xDCDD = _0x5DFE()
if _0xDC97 and typeof(_0xB1CE) ==string.char(67,70,114,97,109,101)then
_0x4A63()
if _0xDCDD and _0xDCDD.Sit then _0xDCDD.Sit = false end
if _0xA41B and _0xA41B.PrimaryPart then
pcall(function() _0xA41B:PivotTo(_0xB1CE + Vector3.new(0, 2.5, 0)) end)
end
_0xDC97.CFrame = _0xB1CE + Vector3.new(0, 2.5, 0)
_0xDC97.AssemblyLinearVelocity = Vector3.zero
end
end)
end
local function _0xAC4B(_0x3BD2, safeRadius)
if not _0xFA98 or _0xFA98 == (_0x14F3 and _0x14F3.Name) then
return false
end
local _0xCB22 = _0x41E6:FindFirstChild(_0xFA98)
local _0xCA41 = _0xCB22 and _0xCB22.Character and _0xCB22.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if not _0xCA41 then return false end
return (_0xCA41.Position - _0x3BD2).Magnitude < (safeRadius or _0x5B41.murdererSafeRadius or 35)
end
local function _0x2C63()
local _0x318A = {}
local _0x357F = _0x9CE6(string.char(67,111,105,110,67,111,110,116,97,105,110,101,114))
if not _0x357F then return _0x318A end
for _0xB7B4, _0x9961 in ipairs(_0x357F:GetDescendants()) do
if _0x9961:IsA(string.char(66,97,115,101,80,97,114,116)) then
local _0x096E = string.lower(_0x9961.Name)
if _0x096E:find(string.char(99,111,105,110)) or _0x096E:find(string.char(103,101,109)) or _0x096E:find(string.char(99,97,110,100,121)) or _0x096E:find(string.char(116,111,107,101,110)) or _0x096E:find(string.char(98,101,97,99,104,98,97,108,108)) or _0x9961.Name ==string.char(67,111,105,110,95,83,101,114,118,101,114)then
if not _0x951E[_0x9961] or (os.clock() - _0x951E[_0x9961]) > 2.5 then
table.insert(_0x318A, _0x9961)
end
end
end
end
return _0x318A
end
local _0x7657 = false
_0x44B5.STEALTH_UNDER = 4.5
_0x44B5.STEALTH_TOUCH = 1.4
function _0x44B5.pickFarmCoin(_0x50FA, _0xDC97)
local _0xA37A = {}
for _0xB7B4, _0x7D41 in ipairs(_0x50FA) do
if _0x7D41.Parent and not _0xAC4B(_0x7D41.Position, _0x5B41.murdererSafeRadius) then
table.insert(_0xA37A, _0x7D41)
end
end
if #_0xA37A == 0 then return nil end
if _0x5B41.farmMode ==string.char(82,97,110,100,111,109,105,122,101)then
return _0xA37A[math.random(1, #_0xA37A)]
end
local _0x39DC, _0x26EE = nil, math.huge
for _0xB7B4, _0x7D41 in ipairs(_0xA37A) do
local _0x7B1B = (_0x7D41.Position - _0xDC97.Position).Magnitude
if _0x7B1B < _0x26EE then _0x39DC, _0x26EE = _0x7D41, _0x7B1B end
end
return _0x39DC
end
function _0x44B5.touchCoin(coin, _0xDC97)
if _0x7B94 then
pcall(function()
_0x7B94(coin, _0xDC97, 0)
_0x7B94(coin, _0xDC97, 1)
end)
end
end
local function _0x6ABE()
if _0x7657 then return end
_0x7657 = true
task.spawn(function()
local _0x0ACB = false
local _0x16D0 = nil
while _0x26CB() and _0xB798() do
local _0x3722 = _0x5B41.stealthAutoFarm == true
local _0x36B8 = 0.05
pcall(function()
local _0xDC97, _0xDCDD = _0x1DA7(), _0x5DFE()
if not _0xDC97 or not _0xDCDD or _0xDCDD.Health <= 0 then
_0x0ACB = false
_0x36B8 = 0.5
return
end
if _0x0ACB and not _0x3722 then
_0x4A63()
_0xDC97.Anchored = false
if _0x16D0 then _0xDC97.CFrame = CFrame.new(_0x16D0 + Vector3.new(0, 4, 0)) end
_0x70A2(false)
_0x0EBD()
_0x0ACB = false
end
local _0x50FA = _0x2C63()
local _0x26D4 = (#_0x50FA > 0) and _0x44B5.pickFarmCoin(_0x50FA, _0xDC97) or nil
if not _0x26D4 then
_0x36B8 = 0.4
if _0x0ACB and os.clock() > (_0x44B5.farmActiveUntil or 0) then
_0x4A63()
_0xDC97.Anchored = false
_0xDC97.AssemblyLinearVelocity = Vector3.zero
if _0x16D0 then _0xDC97.CFrame = CFrame.new(_0x16D0 + Vector3.new(0, 4, 0)) end
_0x70A2(false)
_0x0ACB = false
end
return
end
_0x951E[_0x26D4] = os.clock()
_0x44B5.farmActiveUntil = os.clock() + 0.8
local _0x51C9 = _0x26D4.Position
if _0x3722 then
_0x0ACB = true
_0x16D0 = _0x51C9
_0x4A63()
_0x70A2(true)
_0xDC97.Anchored = true
_0xDC97.AssemblyLinearVelocity = Vector3.zero
_0xDC97.CFrame = CFrame.new(_0x51C9 - Vector3.new(0, _0x44B5.STEALTH_UNDER, 0))
task.wait(0.05)
if not _0x26D4.Parent then return end
_0xDC97.CFrame = CFrame.new(_0x51C9 - Vector3.new(0, _0x44B5.STEALTH_TOUCH, 0))
_0x44B5.touchCoin(_0x26D4, _0xDC97)
task.wait(0.07)
_0xDC97.CFrame = CFrame.new(_0x51C9 - Vector3.new(0, _0x44B5.STEALTH_UNDER, 0))
_0x36B8 = 0.06
else
local _0x7B68 = CFrame.new(_0x51C9 + Vector3.new(0, 1.5, 0))
local _0x258C = (_0x7B68.Position - _0xDC97.Position).Magnitude
local _0x13FF = math.max(12, tonumber(_0x5B41.farmSpeed) or 26)
local _0xC83E = math.clamp(_0x258C / _0x13FF, 0.04, 2.5)
_0x4A63()
_0x8EF4 = _0x2FD0:Create(_0xDC97, TweenInfo.new(_0xC83E, Enum.EasingStyle.Linear), { CFrame = _0x7B68 })
_0x8EF4:Play()
_0x8EF4.Completed:Wait()
if _0x26D4.Parent and (_0x26D4.Position - _0xDC97.Position).Magnitude <= 14 then
_0x44B5.touchCoin(_0x26D4, _0xDC97)
end
end
end)
task.wait(_0x36B8)
end
_0x7657 = false
_0x4A63()
pcall(function()
local _0xDC97 = _0x1DA7()
if _0xDC97 and _0x16D0 and _0x0ACB then
_0xDC97.Anchored = false
_0xDC97.CFrame = CFrame.new(_0x16D0 + Vector3.new(0, 4, 0))
end
end)
_0x70A2(false)
_0x67D0()
_0xF14A()
_0x0BD7()
end)
endlocal _0xC109 = nil
local _0x52DA = {}
local _0xF2DC = nil
local function _0x5A78()
if _0xF2DC then _0xF2DC:Disconnect() _0xF2DC = nil end
table.clear(_0x52DA)
if _0xC109 then
pcall(function() _0xC109:Destroy() end)
_0xC109 = nil
end
end
local function _0x9A72()
if _0xC109 and _0xC109.Parent and #_0x52DA > 0 then return end
_0x5A78()
_0xC109 = Instance.new(string.char(70,111,108,100,101,114))
_0xC109.Name =string.char(95,85,100,97,65,117,114,97,67,105,114,99,108,101,70,111,108,100,101,114)_0x44B5.auraLastPos = nil
_0xC109.Parent = workspace
local _0xFD80 = 32
for _0xB7B4 = 1, _0xFD80 do
local _0x07A1 = Instance.new(string.char(80,97,114,116))
_0x07A1.Name =string.char(65,117,114,97,82,101,100,65,114,99)_0x07A1.Anchored = true
_0x07A1.CanCollide = false
_0x07A1.CanQuery = false
_0x07A1.CanTouch = false
_0x07A1.Material = Enum.Material.Neon
_0x07A1.Color = Color3.fromRGB(255, 40, 40)
_0x07A1.Transparency = 0.15
_0x07A1.Size = Vector3.new(0.28, 0.12, 1)
_0x07A1.Parent = _0xC109
table.insert(_0x52DA, _0x07A1)
end
_0xF2DC = _0x330D.Heartbeat:Connect(function()
if not _0x26CB() or not _0xC217.killAuraCircle then
_0x5A78()
return
end
pcall(function()
local _0xA41B = _0x526D()
local _0xDC97 = _0x1DA7()
if not _0xA41B or not _0xDC97 then
for _0xB7B4, _0xF69A in ipairs(_0x52DA) do _0xF69A.Transparency = 1 end
return
end
local _0xDCDD = _0xA41B:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
local _0x3B97 = (_0xDCDD and _0xDCDD.HipHeight > 0 and _0xDCDD.HipHeight) or 2.2
local _0x55BD = Vector3.new(_0xDC97.Position.X, _0xDC97.Position.Y - _0x3B97 - 0.85, _0xDC97.Position.Z)
local _0x6FD0 = math.max(2, tonumber(_0x5B41.auraDistance) or 20)
local _0x096E = #_0x52DA
if _0x44B5.auraLastPos and _0x44B5.auraLastR == _0x6FD0 and _0x44B5.auraLastN == _0x096E and (_0x55BD - _0x44B5.auraLastPos).Magnitude < 0.05 then return end
_0x44B5.auraLastPos, _0x44B5.auraLastR, _0x44B5.auraLastN = _0x55BD, _0x6FD0, _0x096E
for i = 1, _0x096E do
local _0xBA88 = ((i - 1) / _0x096E) * math.pi * 2
local _0x9769 = (i / _0x096E) * math.pi * 2
local _0x7EED = _0x55BD + Vector3.new(math.cos(_0xBA88) * _0x6FD0, 0, math.sin(_0xBA88) * _0x6FD0)
local _0x3CBA = _0x55BD + Vector3.new(math.cos(_0x9769) * _0x6FD0, 0, math.sin(_0x9769) * _0x6FD0)
local _0x2B86 = (_0x7EED + _0x3CBA) * 0.5
local _0x569A = math.max(0.2, (_0x3CBA - _0x7EED).Magnitude + 0.12)
local _0x07A1 = _0x52DA[i]
_0x07A1.Size = Vector3.new(0.28, 0.12, _0x569A)
_0x07A1.CFrame = CFrame.lookAt(_0x2B86, _0x3CBA)
_0x07A1.Transparency = 0.15
end
end)
end)
endlocal _0x5E01 = Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_0x5E01.Name =string.char(95,85,100,97,69,115,112,79,118,101,114,108,97,121)_0x5E01.ResetOnSpawn = false
_0x5E01.IgnoreGuiInset = true
_0x5E01.DisplayOrder = 95
_0x5E01.Enabled = true
local _0x4713 = (_0x14F3 and (_0x14F3:FindFirstChildOfClass(string.char(80,108,97,121,101,114,71,117,105)) or _0x14F3:WaitForChild(string.char(80,108,97,121,101,114,71,117,105), 8))) or _0x4543()
_0x5E01.Parent = _0x4713
local _0xE0C3 = {}
local _0x0ADD = nil
local _0x553E = {}
function _0x44B5.setRoleLetters(_0x73EF, _0x9776, _0x89DC)
local _0x34FD = _0x73EF.roleLetters
local _0x142E = math.clamp(tonumber(_0x5B41.espRoleStep) or _0x44B5.ROLE_STEP, 3, 12)
if _0x73EF.roleTextCache ~= _0x9776 or _0x73EF.roleStepCache ~= _0x142E then
_0x73EF.roleTextCache = _0x9776
_0x73EF.roleStepCache = _0x142E
local _0x95A2 = {}
for _0xB7B4, code in utf8.codes(tostring(_0x9776 or"")) do
table.insert(_0x95A2, utf8.char(code))
end
local _0x096E = math.min(#_0x95A2, _0x44B5.ROLE_MAX)
for i = 1, _0x44B5.ROLE_MAX do
local _0x194E = _0x34FD[i]
if i <= _0x096E then
_0x194E.Text = _0x95A2[i]
_0x194E.Position = UDim2.new(0.5, 0, 0.5, ((_0x096E + 1) / 2 - i) * _0x142E)
_0x194E.Visible = true
else
_0x194E.Visible = false
end
end
end
if _0x73EF.roleColorCache ~= _0x89DC then
_0x73EF.roleColorCache = _0x89DC
for i = 1, _0x44B5.ROLE_MAX do
_0x34FD[i].TextColor3 = _0x89DC
end
end
end
local function _0xB010(_0x8F16)
if _0xE0C3[_0x8F16] then return _0xE0C3[_0x8F16] end
local _0xAC71 = Instance.new(string.char(70,114,97,109,101))
_0xAC71.Name =string.char(69,115,112,69,110,116,114,121,95).. _0x8F16.Name
_0xAC71.BackgroundTransparency = 1
_0xAC71.Size = UDim2.fromOffset(0, 0)
_0xAC71.Visible = false
_0xAC71.Parent = _0x5E01
local _0x32BB = Instance.new(string.char(70,114,97,109,101))
_0x32BB.Name =string.char(66,111,120)_0x32BB.BackgroundTransparency = 1
_0x32BB.Size = UDim2.fromScale(1, 1)
_0x32BB.Parent = _0xAC71
local _0xE7FD = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0xE7FD.Thickness = 1.6
_0xE7FD.Transparency = 0.1
_0xE7FD.Parent = _0x32BB
local _0xEC5B = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xEC5B.Name =string.char(78,97,109,101,76,97,98,101,108)_0xEC5B.BackgroundTransparency = 1
_0xEC5B.BorderSizePixel = 0
_0xEC5B.AnchorPoint = Vector2.new(0.5, 1)
_0xEC5B.Position = UDim2.new(0.5, 0, 0, -2)
_0xEC5B.Size = UDim2.fromOffset(180, 13)
_0xEC5B.Font = Enum.Font.GothamBold
_0xEC5B.TextSize = 11
_0xEC5B.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xEC5B.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
_0xEC5B.TextStrokeTransparency = 0.2
_0xEC5B.Parent = _0xAC71
local _0xA239 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xA239.Name =string.char(68,105,115,116,97,110,99,101,76,97,98,101,108)_0xA239.BackgroundTransparency = 1
_0xA239.BorderSizePixel = 0
_0xA239.AnchorPoint = Vector2.new(0.5, 0)
_0xA239.Position = UDim2.new(0.5, 0, 1, 1)
_0xA239.Size = UDim2.fromOffset(130, 12)
_0xA239.Font = Enum.Font.GothamMedium
_0xA239.TextSize = 10
_0xA239.TextColor3 = Color3.fromRGB(205, 215, 230)
_0xA239.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
_0xA239.TextStrokeTransparency = 0.25
_0xA239.Parent = _0xAC71
local _0x7EF6 = Instance.new(string.char(70,114,97,109,101))
_0x7EF6.Name =string.char(82,111,108,101,76,97,98,101,108)_0x7EF6.BackgroundTransparency = 1
_0x7EF6.BorderSizePixel = 0
_0x7EF6.AnchorPoint = Vector2.new(1, 0.5)
_0x7EF6.Position = UDim2.new(0, -2, 0.5, 0)
_0x7EF6.Size = UDim2.fromOffset(12, 10)
_0x7EF6.Parent = _0xAC71
local _0x26A0 = {}
for i = 1, _0x44B5.ROLE_MAX do
local _0x194E = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x194E.Name =string.char(76,101,116,116,101,114).. i
_0x194E.BackgroundTransparency = 1
_0x194E.BorderSizePixel = 0
_0x194E.AnchorPoint = Vector2.new(0.5, 0.5)
_0x194E.Size = UDim2.fromOffset(12, 10)
_0x194E.Font = Enum.Font.GothamBold
_0x194E.TextSize = 8
_0x194E.TextXAlignment = Enum.TextXAlignment.Center
_0x194E.TextYAlignment = Enum.TextYAlignment.Center
_0x194E.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
_0x194E.TextStrokeTransparency = 0.15
_0x194E.Visible = false
_0x194E.Parent = _0x7EF6
_0x26A0[i] = _0x194E
end
local _0xDE07 = Instance.new(string.char(70,114,97,109,101))
_0xDE07.Name =string.char(84,114,97,99,101,114)_0xDE07.BorderSizePixel = 0
_0xDE07.AnchorPoint = Vector2.new(0.5, 0.5)
_0xDE07.Visible = false
_0xDE07.Parent = _0x5E01
local _0x73EF = {
_0xAC71 = _0xAC71,
_0x32BB = _0x32BB,
_0xE7FD = _0xE7FD,
_0xEC5B = _0xEC5B,
_0xA239 = _0xA239,
_0x7EF6 = _0x7EF6,
_0x26A0 = _0x26A0,
roleTextCache = nil,
roleColorCache = nil,
_0xDE07 = _0xDE07,
}
_0xE0C3[_0x8F16] = _0x73EF
return _0x73EF
end
local function _0xEEAC(_0x8F16)
local _0x1F4B = _0xE0C3[_0x8F16]
if _0x1F4B then
pcall(function()
if _0x1F4B.holder then _0x1F4B.holder:Destroy() end
if _0x1F4B.tracer then _0x1F4B.tracer:Destroy() end
end)
_0xE0C3[_0x8F16] = nil
end
endlocal _0xD8C3 = {}
local _0x275A = nil
local _0x74E9 = {
{ _0x835F =string.char(72,101,97,100), _0xAE48 =string.char(85,112,112,101,114,84,111,114,115,111), bend = Vector3.new(0, 0, 0.08) },
{ _0x835F =string.char(85,112,112,101,114,84,111,114,115,111), _0xAE48 =string.char(76,111,119,101,114,84,111,114,115,111), bend = Vector3.new(0, 0, -0.07) },
{ _0x835F =string.char(76,111,119,101,114,84,111,114,115,111), _0xAE48 =string.char(76,101,102,116,85,112,112,101,114,76,101,103), bend = Vector3.new(-0.08, -0.03, 0.06) },
{ _0x835F =string.char(76,111,119,101,114,84,111,114,115,111), _0xAE48 =string.char(82,105,103,104,116,85,112,112,101,114,76,101,103), bend = Vector3.new(0.08, -0.03, 0.06) },
{ _0x835F =string.char(76,101,102,116,85,112,112,101,114,76,101,103), _0xAE48 =string.char(76,101,102,116,76,111,119,101,114,76,101,103), bend = Vector3.new(0, 0, -0.11) },
{ _0x835F =string.char(82,105,103,104,116,85,112,112,101,114,76,101,103), _0xAE48 =string.char(82,105,103,104,116,76,111,119,101,114,76,101,103), bend = Vector3.new(0, 0, -0.11) },
{ _0x835F =string.char(76,101,102,116,76,111,119,101,114,76,101,103), _0xAE48 =string.char(76,101,102,116,70,111,111,116), bend = Vector3.new(0, -0.02, 0.08) },
{ _0x835F =string.char(82,105,103,104,116,76,111,119,101,114,76,101,103), _0xAE48 =string.char(82,105,103,104,116,70,111,111,116), bend = Vector3.new(0, -0.02, 0.08) },
{ _0x835F =string.char(85,112,112,101,114,84,111,114,115,111), _0xAE48 =string.char(76,101,102,116,85,112,112,101,114,65,114,109), bend = Vector3.new(-0.10, 0.05, 0.05) },
{ _0x835F =string.char(85,112,112,101,114,84,111,114,115,111), _0xAE48 =string.char(82,105,103,104,116,85,112,112,101,114,65,114,109), bend = Vector3.new(0.10, 0.05, 0.05) },
{ _0x835F =string.char(76,101,102,116,85,112,112,101,114,65,114,109), _0xAE48 =string.char(76,101,102,116,76,111,119,101,114,65,114,109), bend = Vector3.new(-0.04, 0, 0.12) },
{ _0x835F =string.char(82,105,103,104,116,85,112,112,101,114,65,114,109), _0xAE48 =string.char(82,105,103,104,116,76,111,119,101,114,65,114,109), bend = Vector3.new(0.04, 0, 0.12) },
{ _0x835F =string.char(76,101,102,116,76,111,119,101,114,65,114,109), _0xAE48 =string.char(76,101,102,116,72,97,110,100), bend = Vector3.new(0, 0, 0.06) },
{ _0x835F =string.char(82,105,103,104,116,76,111,119,101,114,65,114,109), _0xAE48 =string.char(82,105,103,104,116,72,97,110,100), bend = Vector3.new(0, 0, 0.06) },
}
local _0x6D29 = {
{ _0x835F =string.char(72,101,97,100), _0xAE48 =string.char(84,111,114,115,111), bend = Vector3.new(0, 0, 0.09) },
{ _0x835F =string.char(84,111,114,115,111), _0xAE48 =string.char(76,101,102,116,32,65,114,109), bend = Vector3.new(-0.14, 0.05, 0.10) },
{ _0x835F =string.char(84,111,114,115,111), _0xAE48 =string.char(82,105,103,104,116,32,65,114,109), bend = Vector3.new(0.14, 0.05, 0.10) },
{ _0x835F =string.char(84,111,114,115,111), _0xAE48 =string.char(76,101,102,116,32,76,101,103), bend = Vector3.new(-0.09, -0.04, -0.08) },
{ _0x835F =string.char(84,111,114,115,111), _0xAE48 =string.char(82,105,103,104,116,32,76,101,103), bend = Vector3.new(0.09, -0.04, -0.08) },
}
local function _0x5BB1(_0x6A1F, _0x7EED, _0x3CBA, _0xB409)
local _0x82ED = 1 - _0xB409
return (_0x82ED * _0x82ED) * _0x6A1F + (2 * _0x82ED * _0xB409) * _0x7EED + (_0xB409 * _0xB409) * _0x3CBA
end
local function _0x6108()
if _0x275A then
_0x275A._active = false
_0x275A = nil
end
table.clear(_0xD8C3)
for _0xB7B4, player in ipairs(_0x41E6:GetPlayers()) do
if player.Character then
local _0x5B32 = player.Character:FindFirstChild(string.char(95,83,107,101,108,101,116,111,110,69,83,80))
if _0x5B32 then pcall(function() _0x5B32:Destroy() end) end
end
end
end
local function _0xDC60()
_0x6108()
if not _0x5B41.espSkeleton then return end
local _0xFD80 = math.clamp(math.floor(tonumber(_0x5B41.espSkeletonCurve) or 4), 2, 10)
local _0xD9FD = math.clamp(tonumber(_0x5B41.espSkeletonThickness) or 4.0, 0.5, 14)
local _0xABB1 = math.clamp(tonumber(_0x5B41.espSkeletonTransp) or 0.0, 0, 0.95)
for _0xB7B4, player in ipairs(_0x41E6:GetPlayers()) do
if player ~= _0x14F3 and player.Character then
local _0xA41B = player.Character
local _0xEBFC = _0xA41B:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0xB7B4, _0xB971 = _0x44B5.getRole(player)
local _0xD45F = Instance.new(string.char(70,111,108,100,101,114))
_0xD45F.Name =string.char(95,83,107,101,108,101,116,111,110,69,83,80)_0xD45F.Parent = _0xA41B
local _0xE85C = (_0xA41B:FindFirstChild(string.char(85,112,112,101,114,84,111,114,115,111)) ~= nil and _0xA41B:FindFirstChild(string.char(76,111,119,101,114,84,111,114,115,111)) ~= nil)
local _0x5A75 = _0xE85C and _0x74E9 or _0x6D29
for _0xB7B4, spec in ipairs(_0x5A75) do
local _0x835F = _0xA41B:FindFirstChild(spec.a)
local _0xAE48 = _0xA41B:FindFirstChild(spec.b)
if _0x835F and _0xAE48 and _0x835F:IsA(string.char(66,97,115,101,80,97,114,116)) and _0xAE48:IsA(string.char(66,97,115,101,80,97,114,116)) then
local _0x9C8B = {}
for _0xB7B4 = 1, _0xFD80 do
local _0x401B = Instance.new(string.char(76,105,110,101,72,97,110,100,108,101,65,100,111,114,110,109,101,110,116))
_0x401B.Name =string.char(67,117,114,118,101,100,66,111,110,101,83,101,103)_0x401B.Adornee = _0x835F
_0x401B.Color3 = _0xB971
_0x401B.Thickness = _0xD9FD
_0x401B.Transparency = _0xABB1
_0x401B.AlwaysOnTop = true
_0x401B.ZIndex = 6
_0x401B.Visible = false
_0x401B.Parent = _0xD45F
table.insert(_0x9C8B, _0x401B)
end
table.insert(_0xD8C3, {
_0x9C8B = _0x9C8B,
_0x835F = _0x835F,
_0xAE48 = _0xAE48,
_0xEBFC = _0xEBFC,
bend = spec.bend,
player = player,
lastCol = _0xB971,
lastThick = _0xD9FD,
lastTransp = _0xABB1,
})
end
end
end
end
local _0x1BCB = { _active = true }
_0x275A = _0x1BCB
task.spawn(function()
while _0x1BCB._active and _0x26CB() and _0x5B41.espSkeleton do
pcall(function()
local _0x8C8A = workspace.CurrentCamera
local _0xD7B9 = _0x8C8A and _0x8C8A.CFrame.Position or Vector3.zero
local _0x972A = math.clamp(tonumber(_0x5B41.espSkeletonThickness) or 4.0, 0.5, 14)
local _0x8DF5 = math.clamp(tonumber(_0x5B41.espSkeletonTransp) or 0.0, 0, 0.95)
for i = #_0xD8C3, 1, -1 do
local _0xC6FA = _0xD8C3[i]
local _0x835F, _0xAE48, _0x9C8B = _0xC6FA.a, _0xC6FA.b, _0xC6FA.segments
local _0x8ABD = #_0x9C8B
if not _0x835F or not _0x835F.Parent or not _0xAE48 or not _0xAE48.Parent or _0x8ABD == 0 or not _0x9C8B[1] or not _0x9C8B[1].Parent then
table.remove(_0xD8C3, i)
else
local _0xB7B4, _0x252B = _0x44B5.getRole(_0xC6FA.player)
local _0x0A71 = _0x835F.CFrame
local _0x6A1F = _0x0A71.Position
local _0xFA72 = (_0x6A1F - _0xD7B9).Magnitude
if _0xFA72 > 200 then
if not _0xC6FA.hidden then
_0xC6FA.hidden = true
for _0x7ECC = 1, _0x8ABD do _0x9C8B[_0x7ECC].Visible = false end
end
else
local _0x9C39 = _0xC6FA.lastCol ~= _0x252B or _0xC6FA.lastThick ~= _0x972A or _0xC6FA.lastTransp ~= _0x8DF5
local _0x9E5A = (_0xFA72 > 75) and math.min(_0x8ABD, 2) or _0x8ABD
local _0x2032 = _0xAE48.CFrame
local _0x904B = (_0xC6FA.root and _0xC6FA.root.Parent) and _0xC6FA.root.CFrame or _0x0A71
local _0xEE90 = _0x0A71:ToObjectSpace(_0x2032)
local _0x9C3F = _0x0A71:ToObjectSpace(_0x904B)
if _0xC6FA.hidden or _0x9C39 or _0xC6FA.lastUse ~= _0x9E5A or _0xC6FA.lastRelB ~= _0xEE90 or _0xC6FA.lastRelR ~= _0x9C3F then
_0xC6FA.hidden = false
_0xC6FA.lastCol, _0xC6FA.lastThick, _0xC6FA.lastTransp = _0x252B, _0x972A, _0x8DF5
_0xC6FA.lastUse, _0xC6FA.lastRelB, _0xC6FA.lastRelR = _0x9E5A, _0xEE90, _0x9C3F
local _0x3CBA = _0x2032.Position
local _0x158B = (_0x3CBA - _0x6A1F).Magnitude
if _0x158B >= 0.01 then
local _0x6DA9 = _0x904B:VectorToWorldSpace(_0xC6FA.bend * (_0x158B * 2.4))
local _0x7EED = (_0x6A1F + _0x3CBA) * 0.5 + _0x6DA9
local _0x9088 = _0x0A71:Inverse()
local _0x5BD5 = _0x6A1F
for _0x7ECC = 1, _0x9E5A do
local _0xB409 = _0x7ECC / _0x9E5A
local _0x5F2F = (_0x7ECC == _0x9E5A) and _0x3CBA or _0x5BB1(_0x6A1F, _0x7EED, _0x3CBA, _0xB409)
local _0x79D0 = _0x5F2F - _0x5BD5
local _0x35B5 = _0x79D0.Magnitude
local _0x401B = _0x9C8B[_0x7ECC]
if _0x9C39 then
_0x401B.Color3 = _0x252B
_0x401B.Thickness = _0x972A
_0x401B.Transparency = _0x8DF5
end
if _0x35B5 >= 0.005 then
local _0xB1CE = CFrame.new(_0x5BD5, _0x5F2F) * CFrame.new(0, 0, -_0x35B5 / 2)
_0x401B.CFrame = _0x9088 * _0xB1CE
_0x401B.Length = _0x35B5
_0x401B.Visible = true
else
_0x401B.Visible = false
end
_0x5BD5 = _0x5F2F
end
for _0x7ECC = _0x9E5A + 1, _0x8ABD do
if _0x9C8B[_0x7ECC].Visible then _0x9C8B[_0x7ECC].Visible = false end
end
end
end
end
end
end
end)
task.wait(0.065)
end
if not _0x5B41.espSkeleton and _0x275A == _0x1BCB then _0x6108() end
end)
end
function _0x44B5.requestSkeletonRebuild(delaySec)
_0x44B5.skelToken = _0x44B5.skelToken + 1
local _0x01ED = _0x44B5.skelToken
task.delay(delaySec or 0.3, function()
if _0x01ED == _0x44B5.skelToken and _0x26CB() and _0x5B41.espSkeleton then
pcall(_0xDC60)
end
end)
end
_0x44B5.skelPlayerToken = setmetatable({}, { __mode =string.char(107)})
function _0x44B5.skelDestroyPlayer(player)
_0x44B5.skelPlayerToken[player] = (_0x44B5.skelPlayerToken[player] or 0) + 1
for i = #_0xD8C3, 1, -1 do
if _0xD8C3[i].player == player then table.remove(_0xD8C3, i) end
end
local _0xA41B = player.Character
local _0x5B32 = _0xA41B and _0xA41B:FindFirstChild(string.char(95,83,107,101,108,101,116,111,110,69,83,80))
if _0x5B32 then pcall(function() _0x5B32:Destroy() end) end
end
function _0x44B5.skelBuildPlayer(player)
if not _0x5B41.espSkeleton or player == _0x14F3 then return 0, 0 end
_0x44B5.skelDestroyPlayer(player)
local _0xA41B = player.Character
local _0xDCDD = _0xA41B and _0xA41B:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if not _0xA41B or not _0xDCDD then return 0, 1 end
local _0xFD80 = math.clamp(math.floor(tonumber(_0x5B41.espSkeletonCurve) or 4), 2, 10)
local _0xD9FD = math.clamp(tonumber(_0x5B41.espSkeletonThickness) or 4.0, 0.5, 14)
local _0xABB1 = math.clamp(tonumber(_0x5B41.espSkeletonTransp) or 0.0, 0, 0.95)
local _0xEBFC = _0xA41B:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0xB7B4, _0xB971 = _0x44B5.getRole(player)
local _0xD45F = Instance.new(string.char(70,111,108,100,101,114))
_0xD45F.Name =string.char(95,83,107,101,108,101,116,111,110,69,83,80)_0xD45F.Parent = _0xA41B
local _0x5A75 = (_0xDCDD.RigType == Enum.HumanoidRigType.R15) and _0x74E9 or _0x6D29
local _0x511C = 0
for _0xB7B4, spec in ipairs(_0x5A75) do
local _0x835F = _0xA41B:FindFirstChild(spec.a)
local _0xAE48 = _0xA41B:FindFirstChild(spec.b)
if _0x835F and _0xAE48 and _0x835F:IsA(string.char(66,97,115,101,80,97,114,116)) and _0xAE48:IsA(string.char(66,97,115,101,80,97,114,116)) then
local _0x9C8B = {}
for _0xB7B4 = 1, _0xFD80 do
local _0x401B = Instance.new(string.char(76,105,110,101,72,97,110,100,108,101,65,100,111,114,110,109,101,110,116))
_0x401B.Name =string.char(67,117,114,118,101,100,66,111,110,101,83,101,103)_0x401B.Adornee = _0x835F
_0x401B.Color3 = _0xB971
_0x401B.Thickness = _0xD9FD
_0x401B.Transparency = _0xABB1
_0x401B.AlwaysOnTop = true
_0x401B.ZIndex = 6
_0x401B.Visible = false
_0x401B.Parent = _0xD45F
table.insert(_0x9C8B, _0x401B)
end
table.insert(_0xD8C3, {
_0x9C8B = _0x9C8B, _0x835F = _0x835F, _0xAE48 = _0xAE48, _0xEBFC = _0xEBFC, bend = spec.bend, player = player,
lastCol = _0xB971, lastThick = _0xD9FD, lastTransp = _0xABB1,
})
_0x511C = _0x511C + 1
end
end
return _0x511C, #_0x5A75
end
function _0x44B5.requestSkeletonFor(player, delaySec, attempt)
attempt = attempt or 1
local _0x10AE = (_0x44B5.skelPlayerToken[player] or 0) + 1
_0x44B5.skelPlayerToken[player] = _0x10AE
task.delay(delaySec or 0.5, function()
if _0x44B5.skelPlayerToken[player] ~= _0x10AE or not _0x26CB() or not _0x5B41.espSkeleton or not player.Parent then return end
local _0x511C, _0x080B = 0, 0
pcall(function() _0x511C, _0x080B = _0x44B5.skelBuildPlayer(player) end)
if _0x511C < _0x080B and attempt < 5 then
_0x44B5.requestSkeletonFor(player, 0.6, attempt + 1)
end
end)
endlocal _0x6822 = 0
local function _0x7903(enable)
_0x6822 = _0x6822 + 1
local _0x01ED = _0x6822
if enable then
task.spawn(function()
local _0x096E = 0
for _0xB7B4, _0x9961 in ipairs(workspace:GetDescendants()) do
if _0x01ED ~= _0x6822 or not _0x26CB() then return end
if _0x9961:IsA(string.char(66,97,115,101,80,97,114,116)) and not _0x41E6:GetPlayerFromCharacter(_0x9961.Parent) and not _0x41E6:GetPlayerFromCharacter(_0x9961.Parent and _0x9961.Parent.Parent) then
if _0x9961.Name ~=string.char(95,85,100,97,83,116,101,97,108,116,104,70,108,111,111,114)and _0x9961.Name ~=string.char(65,117,114,97,82,101,100,65,114,99)and _0x9961.Name ~=string.char(95,85,100,97,71,114,111,117,110,100,70,111,103)and not _0x553E[_0x9961] then
local _0xD28C = _0x9961.Size
if math.max(_0xD28C.X, _0xD28C.Y, _0xD28C.Z) >= 8 and _0x9961.Transparency < 0.75 then
local _0xF5E6 = string.lower(_0x9961.Name)
if _0xF5E6:find(string.char(119,97,108,108)) or _0xF5E6:find(string.char(102,108,111,111,114)) or _0xF5E6:find(string.char(99,101,105,108,105,110,103)) or _0xF5E6:find(string.char(114,111,111,102)) or _0xF5E6:find(string.char(98,117,105,108,100,105,110,103)) or _0xF5E6:find(string.char(109,97,112)) or _0xF5E6:find(string.char(112,97,114,116)) then
_0x553E[_0x9961] = _0x9961.Transparency
_0x9961.LocalTransparencyModifier = 0.72
end
end
end
end
_0x096E = _0x096E + 1
if _0x096E % 400 == 0 then task.wait() end
end
end)
else
for _0x9A43, _0xB7B4 in pairs(_0x553E) do
if _0x9A43 and _0x9A43.Parent then
pcall(function() _0x9A43.LocalTransparencyModifier = 0 end)
end
end
table.clear(_0x553E)
end
endlocal function _0x4195()
local _0x040B = _0x44B5.getGunDrop()
if not _0x5B41.espGun or not _0x040B then
if _0x0ADD then
pcall(function() _0x0ADD:Destroy() end)
_0x0ADD = nil
end
return
end
if not _0x0ADD or not _0x0ADD.Parent or _0x0ADD.Parent ~= _0x040B then
if _0x0ADD then pcall(function() _0x0ADD:Destroy() end) end
local _0xD689 = _0x040B:FindFirstChild(string.char(71,117,110,69,83,80))
if _0xD689 then pcall(function() _0xD689:Destroy() end) end
local _0x2E14 = Instance.new(string.char(72,105,103,104,108,105,103,104,116))
_0x2E14.Name =string.char(71,117,110,69,83,80)_0x2E14.FillTransparency = 0.5
_0x2E14.FillColor = Color3.new(128 / 255, 225 / 255, 0)
_0x2E14.OutlineColor = Color3.new(0, 163 / 255, 0)
_0x2E14.OutlineTransparency = 0
_0x2E14.Parent = _0x040B
_0x0ADD = _0x2E14
end
end
local function _0x49C3(_0x73EF, _0x15D0)
if _0x73EF.holderVis ~= _0x15D0 then
_0x73EF.holderVis = _0x15D0
_0x73EF.holder.Visible = _0x15D0
end
end
local function _0x03AA(_0x73EF, _0x15D0)
if _0x73EF.tracerVis ~= _0x15D0 then
_0x73EF.tracerVis = _0x15D0
_0x73EF.tracer.Visible = _0x15D0
end
end
_0x44B5.track(_0x330D.RenderStepped:Connect(function()
if not _0x26CB() then return end
local _0x7C9B = _0x5B41.espBox or _0x5B41.espTracers or _0x5B41.espName or _0x5B41.espDistance or _0x5B41.espRole
if not _0x7C9B and not _0x5B41.espGun then
if _0x44B5.espDrawn then
_0x44B5.espDrawn = false
for _0xB7B4, _0x1F4B in pairs(_0xE0C3) do
_0x49C3(_0x1F4B, false)
_0x03AA(_0x1F4B, false)
end
if _0x0ADD then
pcall(function() _0x0ADD:Destroy() end)
_0x0ADD = nil
end
end
return
end
_0x44B5.espDrawn = true
local _0x8C8A = workspace.CurrentCamera
local _0xC8CF = _0x1DA7()
local _0x2394 = _0xC8CF and _0xC8CF.Position
for _0x8F16, _0x73EF in pairs(_0xE0C3) do
if not _0x8F16 or not _0x8F16.Parent then
pcall(function() if _0x73EF.holder then _0x73EF.holder:Destroy() end end)
pcall(function() if _0x73EF.tracer then _0x73EF.tracer:Destroy() end end)
_0xE0C3[_0x8F16] = nil
elseif _0x8F16 == _0x14F3 or not _0x7C9B then
_0x49C3(_0x73EF, false)
_0x03AA(_0x73EF, false)
else
local _0xA41B = _0x8F16.Character
local _0xDC97, _0x5C0F, _0xDCDD = _0x73EF.hrp, _0x73EF.head, _0x73EF.hum
if _0x73EF.char ~= _0xA41B or not _0xDC97 or not _0xDC97.Parent or not _0xDCDD or not _0xDCDD.Parent or (_0x5C0F and not _0x5C0F.Parent) then
_0x73EF.char = _0xA41B
_0xDC97 = _0xA41B and _0xA41B:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
_0x5C0F = _0xA41B and _0xA41B:FindFirstChild(string.char(72,101,97,100))
_0xDCDD = _0xA41B and _0xA41B:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
_0x73EF.hrp, _0x73EF.head, _0x73EF.hum = _0xDC97, _0x5C0F, _0xDCDD
end
if not _0x8C8A or not _0xDC97 or (_0xDCDD and _0xDCDD.Health <= 0) then
_0x49C3(_0x73EF, false)
_0x03AA(_0x73EF, false)
else
local _0x5DB4 = _0xDC97.Position
local _0x049E = (_0x5C0F and _0x5C0F.Position or _0x5DB4) + Vector3.new(0, 1.4, 0)
local _0xEC4C = _0x5DB4 - Vector3.new(0, 3.0, 0)
local _0x09B3, _0x6C92 = _0x8C8A:WorldToViewportPoint(_0x049E)
local _0x4DEB, _0x01EB = _0x8C8A:WorldToViewportPoint(_0xEC4C)
local _0x1B43, _0xE3EB = _0x8C8A:WorldToViewportPoint(_0x5DB4)
local _0xED57, _0x375E = _0x44B5.getRole(_0x8F16)
local _0xFB52 = _0x2394 and math.floor((_0x5DB4 - _0x2394).Magnitude) or 0
local _0xF107 = _0x5B41.espBox and true or false
local _0xFF4F = _0x5B41.espName and true or false
local _0xEE75 = _0x5B41.espDistance and true or false
local _0x602E = _0x5B41.espRole and true or false
if _0xF107 or _0xFF4F or _0xEE75 or _0x602E then
if (_0x6C92 or _0x01EB) and _0x1B43.Z > 0 then
local _0xA1B3 = math.max(18, math.abs(_0x4DEB.Y - _0x09B3.Y))
local _0x8313 = math.max(14, _0xA1B3 * 0.58)
local _0xA004 = math.floor(_0x1B43.X - _0x8313 * 0.5 + 0.5)
local _0x8DA2 = math.floor(math.min(_0x09B3.Y, _0x4DEB.Y) + 0.5)
_0x8313 = math.floor(_0x8313 + 0.5)
_0xA1B3 = math.floor(_0xA1B3 + 0.5)
if _0x73EF.lw ~= _0x8313 or _0x73EF.lh ~= _0xA1B3 then
_0x73EF.lw, _0x73EF.lh = _0x8313, _0xA1B3
_0x73EF.holder.Size = UDim2.fromOffset(_0x8313, _0xA1B3)
end
if _0x73EF.lx ~= _0xA004 or _0x73EF.ly ~= _0x8DA2 then
_0x73EF.lx, _0x73EF.ly = _0xA004, _0x8DA2
_0x73EF.holder.Position = UDim2.fromOffset(_0xA004, _0x8DA2)
end
_0x49C3(_0x73EF, true)
if _0x73EF.boxOn ~= _0xF107 then
_0x73EF.boxOn = _0xF107
_0x73EF.boxFrame.Visible = _0xF107
end
if _0x73EF.boxColor ~= _0x375E then
_0x73EF.boxColor = _0x375E
_0x73EF.boxStroke.Color = _0x375E
end
if _0x73EF.nameOn ~= _0xFF4F then
_0x73EF.nameOn = _0xFF4F
_0x73EF.nameLabel.Visible = _0xFF4F
end
if _0xFF4F and _0x73EF.nameText ~= _0x8F16.Name then
_0x73EF.nameText = _0x8F16.Name
_0x73EF.nameLabel.Text = _0x8F16.Name
end
if _0x73EF.distOn ~= _0xEE75 then
_0x73EF.distOn = _0xEE75
_0x73EF.distLabel.Visible = _0xEE75
end
if _0xEE75 and _0x73EF.distValue ~= _0xFB52 then
_0x73EF.distValue = _0xFB52
_0x73EF.distLabel.Text = string.format(string.char(37,100,32,115,116), _0xFB52)
end
if _0x73EF.roleOn ~= _0x602E then
_0x73EF.roleOn = _0x602E
_0x73EF.roleLabel.Visible = _0x602E
end
if _0x602E then
_0x44B5.setRoleLetters(_0x73EF, _0xED57, _0x375E)
end
else
_0x49C3(_0x73EF, false)
end
else
_0x49C3(_0x73EF, false)
end
if _0x5B41.espTracers and _0x1B43.Z > 0 and _0xE3EB then
local _0xAABD = _0x8C8A.ViewportSize
local _0x3092 = Vector2.new(_0x1B43.X, _0x1B43.Y)
local _0x1AFB
if _0x5B41.espTracerOrigin ==string.char(70,114,111,109,32,65,108,108,32,87,97,121,115)then
local _0x278E = math.abs(_0x3092.Y)
local _0x06C5 = math.abs(_0xAABD.Y - _0x3092.Y)
local _0xFFCA = math.abs(_0x3092.X)
local _0xCF2C = math.abs(_0xAABD.X - _0x3092.X)
local _0x643F = math.min(_0x278E, _0x06C5, _0xFFCA, _0xCF2C)
if _0x643F == _0x278E then
_0x1AFB = Vector2.new(math.clamp(_0x3092.X, 0, _0xAABD.X), 0)
elseif _0x643F == _0x06C5 then
_0x1AFB = Vector2.new(math.clamp(_0x3092.X, 0, _0xAABD.X), _0xAABD.Y)
elseif _0x643F == _0xFFCA then
_0x1AFB = Vector2.new(0, math.clamp(_0x3092.Y, 0, _0xAABD.Y))
else
_0x1AFB = Vector2.new(_0xAABD.X, math.clamp(_0x3092.Y, 0, _0xAABD.Y))
end
else
_0x1AFB = Vector2.new(_0xAABD.X * 0.5, 0)
end
local _0x5B57 = _0x3092 - _0x1AFB
local _0x569A = _0x5B57.Magnitude
if _0x569A > 4 then
_0x03AA(_0x73EF, true)
if _0x73EF.tracerColor ~= _0x375E then
_0x73EF.tracerColor = _0x375E
_0x73EF.tracer.BackgroundColor3 = _0x375E
end
_0x73EF.tracer.Size = UDim2.fromOffset(_0x569A, 2)
_0x73EF.tracer.Position = UDim2.fromOffset((_0x1AFB.X + _0x3092.X) * 0.5, (_0x1AFB.Y + _0x3092.Y) * 0.5)
_0x73EF.tracer.Rotation = math.deg(math.atan2(_0x5B57.Y, _0x5B57.X))
else
_0x03AA(_0x73EF, false)
end
else
_0x03AA(_0x73EF, false)
end
end
end
end
if _0x5B41.espGun then
pcall(_0x4195)
elseif _0x0ADD then
pcall(function() _0x0ADD:Destroy() end)
_0x0ADD = nil
end
end))local function _0xECFE()
for _0x8F16, _0x2E14 in pairs(_0x80BF) do
pcall(function() if _0x2E14 then _0x2E14:Destroy() end end)
_0x80BF[_0x8F16] = nil
end
for _0xB7B4, _0x8F16 in ipairs(_0x41E6:GetPlayers()) do
if _0x8F16.Character then
local _0x1EA8 = _0x8F16.Character:FindFirstChild(string.char(95,85,100,97,72,105,103,104,108,105,103,104,116))
if _0x1EA8 then pcall(function() _0x1EA8:Destroy() end) end
end
end
end
_0x44B5.hlColor = setmetatable({}, { __mode =string.char(107)})
local function _0x298A()
for _0xB7B4, _0x8F16 in ipairs(_0x41E6:GetPlayers()) do
if _0x8F16 ~= _0x14F3 and _0x8F16.Character then
local _0x2E14 = _0x8F16.Character:FindFirstChild(string.char(95,85,100,97,72,105,103,104,108,105,103,104,116))
if not _0x2E14 then
_0x2E14 = Instance.new(string.char(72,105,103,104,108,105,103,104,116))
_0x2E14.Name =string.char(95,85,100,97,72,105,103,104,108,105,103,104,116)_0x2E14.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
_0x2E14.FillTransparency = 0.45
_0x2E14.OutlineTransparency = 0
_0x2E14.Parent = _0x8F16.Character
end
local _0xB7B4, _0x252B = _0x44B5.getRole(_0x8F16)
if _0x44B5.hlColor[_0x2E14] ~= _0x252B then
_0x44B5.hlColor[_0x2E14] = _0x252B
_0x2E14.FillColor = _0x252B
_0x2E14.OutlineColor = _0x252B
end
_0x80BF[_0x8F16] = _0x2E14
end
end
end
local _0xB783 = 31
_0x44B5.HL_LIMIT, _0x44B5.COIN_MAX_DIST, _0x44B5.COIN_MAX_LOS = 31, 500, 80
local _0xED7F = {}
local function _0x81DF()
for _0x9A43, _0x2E14 in pairs(_0xED7F) do
pcall(function() _0x2E14:Destroy() end)
_0xED7F[_0x9A43] = nil
end
_0x44B5.coinCand = nil
_0x44B5.coinEspContainer = nil
local _0x357F = _0x9CE6(string.char(67,111,105,110,67,111,110,116,97,105,110,101,114))
if not _0x357F then return end
for _0xB7B4, _0x9961 in ipairs(_0x357F:GetDescendants()) do
if _0x9961.Name ==string.char(95,67,111,105,110,67,104,97,109)then pcall(function() _0x9961:Destroy() end) end
end
end
function _0x44B5.coinInSight(_0x8C8A, _0xD7B9, _0x9A43)
local _0x3BD2 = _0x9A43.Position
local _0xB7B4, _0x4B47 = _0x8C8A:WorldToViewportPoint(_0x3BD2)
if not _0x4B47 then return false end
if _0xEA7E(_0xD7B9, _0x3BD2, _0x9A43) then return true end
return _0xEA7E(_0xD7B9, _0x3BD2 + Vector3.new(0, 1.5, 0), _0x9A43)
end
local function _0x14F2()
local _0x357F = _0x9CE6(string.char(67,111,105,110,67,111,110,116,97,105,110,101,114))
if _0x357F ~= _0x44B5.coinEspContainer then
for _0x9A43, _0x2E14 in pairs(_0xED7F) do
pcall(function() _0x2E14:Destroy() end)
_0xED7F[_0x9A43] = nil
end
_0x44B5.coinCand = nil
_0x44B5.coinEspContainer = _0x357F
end
if not _0x357F then _0x44B5.coinDirty = false return end
local _0xF782 = os.clock()
if not _0x44B5.coinCand or _0x44B5.coinDirty or (_0xF782 - (_0x44B5.coinCandAt or 0)) > 1.0 then
_0x44B5.coinCand = _0x2C63()
_0x44B5.coinCandAt = _0xF782
_0x44B5.coinDirty = false
end
local _0xDC97 = _0x1DA7()
local _0x8C8A = workspace.CurrentCamera
local _0xD7B9 = _0x8C8A and _0x8C8A.CFrame.Position or Vector3.zero
local _0xFF2D = _0xDC97 and _0xDC97.Position or _0xD7B9
local _0x98EB = {}
for _0xB7B4, _0x9A43 in ipairs(_0x44B5.coinCand) do
if _0x9A43.Parent then
table.insert(_0x98EB, { _0x9A43 = _0x9A43, _0x258C = (_0x9A43.Position - _0xFF2D).Magnitude })
end
end
table.sort(_0x98EB, function(_0x835F, _0xAE48) return _0x835F.dist < _0xAE48.dist end)
local _0xF7D4 = 0
for _0xB7B4, _0x2E14 in pairs(_0x80BF) do
if _0x2E14 and _0x2E14.Parent then _0xF7D4 = _0xF7D4 + 1 end
end
local _0x5755 = math.clamp(_0x44B5.HL_LIMIT - _0xF7D4, 1, _0xB783)
local _0x09AB, _0xDF80 = {}, 0
local _0xEF5A = _0x5B41.coinEspClosest == true
local _0xBAD4 = _0x5B41.coinEspVisible == true
if not _0xEF5A and not _0xBAD4 then _0xEF5A = true endlocal _0x2C8C = tonumber(_0x5B41.coinEspDistance) or 150
for _0xB7B4, _0x1F4B in ipairs(_0x98EB) do
if _0xDF80 >= _0x5755 or _0x1F4B.dist > _0x2C8C then break end
_0x09AB[_0x1F4B.part] = true
_0xDF80 = _0xDF80 + 1
end
if _0xEF5A then
local _0x096E = math.clamp(math.floor(tonumber(_0x5B41.coinEspCount) or 8), 1, _0x5755)
for i = 1, math.min(#_0x98EB, _0x096E) do
if not _0x09AB[_0x98EB[i].part] and _0xDF80 < _0x5755 then
_0x09AB[_0x98EB[i].part] = true
_0xDF80 = _0xDF80 + 1
end
end
end
if _0xBAD4 and _0x8C8A then
local _0x700F = 0
for _0xB7B4, _0x1F4B in ipairs(_0x98EB) do
if _0xDF80 >= _0x5755 or _0x700F >= _0x44B5.COIN_MAX_LOS or _0x1F4B.dist > _0x44B5.COIN_MAX_DIST then break end
if not _0x09AB[_0x1F4B.part] then
_0x700F = _0x700F + 1
if _0x44B5.coinInSight(_0x8C8A, _0xD7B9, _0x1F4B.part) then
_0x09AB[_0x1F4B.part] = true
_0xDF80 = _0xDF80 + 1
end
end
end
end
for _0x9A43, _0x2E14 in pairs(_0xED7F) do
if not _0x09AB[_0x9A43] or not _0x9A43.Parent or not _0x2E14.Parent then
pcall(function() _0x2E14:Destroy() end)
_0xED7F[_0x9A43] = nil
end
end
for _0x9A43 in pairs(_0x09AB) do
if not _0xED7F[_0x9A43] then
local _0x2E14 = Instance.new(string.char(72,105,103,104,108,105,103,104,116))
_0x2E14.Name =string.char(95,67,111,105,110,67,104,97,109)_0x2E14.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
_0x2E14.FillColor = Color3.fromRGB(255, 225, 0)
_0x2E14.OutlineColor = Color3.fromRGB(255, 175, 0)
_0x2E14.FillTransparency = 0.35
_0x2E14.OutlineTransparency = 0
_0x2E14.Parent = _0x9A43
_0xED7F[_0x9A43] = _0x2E14
end
end
endlocal _0x48DB = nil
local function _0x0507()
local _0xA41B = _0x526D()
local _0xDC97 = _0x1DA7()
if not _0x5B41.trailEnabled or not _0xA41B or not _0xDC97 then
if _0x48DB then pcall(function() _0x48DB:Destroy() end) _0x48DB = nil end
if _0xDC97 then
for _0xB7B4, _0x096E in ipairs({string.char(95,85,100,97,84,114,97,105,108,65,48),string.char(95,85,100,97,84,114,97,105,108,65,49),string.char(95,85,100,97,87,97,108,107,84,114,97,105,108)}) do
local _0x46E5 = _0xDC97:FindFirstChild(_0x096E)
if _0x46E5 then pcall(function() _0x46E5:Destroy() end) end
end
end
return
end
local _0xF668 = _0xDC97:FindFirstChild(string.char(95,85,100,97,84,114,97,105,108,65,48)) or Instance.new(string.char(65,116,116,97,99,104,109,101,110,116))
_0xF668.Name =string.char(95,85,100,97,84,114,97,105,108,65,48)_0xF668.Position = Vector3.new(0, 1.2, 0)
_0xF668.Parent = _0xDC97
local _0xBA88 = _0xDC97:FindFirstChild(string.char(95,85,100,97,84,114,97,105,108,65,49)) or Instance.new(string.char(65,116,116,97,99,104,109,101,110,116))
_0xBA88.Name =string.char(95,85,100,97,84,114,97,105,108,65,49)_0xBA88.Position = Vector3.new(0, -1.2, 0)
_0xBA88.Parent = _0xDC97
if not _0x48DB or not _0x48DB.Parent then
local _0x2132 = Instance.new(string.char(84,114,97,105,108))
_0x2132.Name =string.char(95,85,100,97,87,97,108,107,84,114,97,105,108)_0x2132.Attachment0 = _0xF668
_0x2132.Attachment1 = _0xBA88
_0x2132.Lifetime = 0.55
_0x2132.MinLength = 0.05
_0x2132.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromHex(string.char(66,49,69,52,70,65))),
ColorSequenceKeypoint.new(1, Color3.fromRGB(95, 145, 255)),
})
_0x2132.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.15),
NumberSequenceKeypoint.new(1, 1),
})
_0x2132.Parent = _0xDC97
_0x48DB = _0x2132
end
endlocal _0x951F = Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_0x951F.Name =string.char(95,85,100,97,65,105,109,79,118,101,114,108,97,121)_0x951F.ResetOnSpawn = false
_0x951F.IgnoreGuiInset = true
_0x951F.DisplayOrder = 140
_0x951F.Enabled = false
_0x951F.Parent = _0x4543()
local _0xAF56 = Instance.new(string.char(70,114,97,109,101))
_0xAF56.Name =string.char(70,111,118,67,111,110,116,97,105,110,101,114)_0xAF56.BackgroundTransparency = 1
_0xAF56.AnchorPoint = Vector2.new(0.5, 0.5)
_0xAF56.Parent = _0x951F
local _0x8B19 = Instance.new(string.char(70,114,97,109,101))
_0x8B19.Name =string.char(70,111,118,82,105,110,103)_0x8B19.BackgroundTransparency = 1
_0x8B19.Size = UDim2.fromScale(1, 1)
_0x8B19.Parent = _0xAF56
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x8B19).CornerRadius = UDim.new(1, 0)
local _0x7CFD = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0x7CFD.Color = Color3.fromHex(string.char(66,49,69,52,70,65))
_0x7CFD.Thickness = 1.8
_0x7CFD.Transparency = 0.15
_0x7CFD.Parent = _0x8B19
local _0xFFC9 = {}
for i = 1, 8 do
local _0x9B49 = Instance.new(string.char(70,114,97,109,101))
_0x9B49.Name =string.char(70,111,118,83,112,111,107,101,95).. i
_0x9B49.BackgroundColor3 = Color3.fromHex(string.char(66,49,69,52,70,65))
_0x9B49.BackgroundTransparency = 0.2
_0x9B49.BorderSizePixel = 0
_0x9B49.AnchorPoint = Vector2.new(0.5, 0.5)
_0x9B49.Parent = _0xAF56
table.insert(_0xFFC9, _0x9B49)
end
local _0x6DE7 = Instance.new(string.char(70,114,97,109,101))
_0x6DE7.Name =string.char(67,117,114,115,111,114,67,111,110,116,97,105,110,101,114)_0x6DE7.BackgroundTransparency = 1
_0x6DE7.AnchorPoint = Vector2.new(0.5, 0.5)
_0x6DE7.Visible = false
_0x6DE7.Parent = _0x951F
local _0x71F1 = {}
for i = 1, 10 do
local _0xB1BC = Instance.new(string.char(70,114,97,109,101))
_0xB1BC.Name =string.char(67,117,114,115,111,114,66,97,114,95).. i
_0xB1BC.BackgroundColor3 = Color3.fromHex(string.char(66,49,69,52,70,65))
_0xB1BC.BorderSizePixel = 0
_0xB1BC.AnchorPoint = Vector2.new(0.5, 0.5)
_0xB1BC.Parent = _0x6DE7
table.insert(_0x71F1, _0xB1BC)
end
local function _0x0BC9()
local _0x8C8A = workspace.CurrentCamera
local _0xB2EA = _0x8C8A and _0x8C8A.ViewportSize or Vector2.new(1280, 720)
return Vector2.new(_0xB2EA.X * 0.5, _0xB2EA.Y * 0.5)
end
local function _0x9A63()
local _0xC7CD = _0x0BC9()
if _0x5B41.fovCenterLock or _0xD581.TouchEnabled then
return _0xC7CD
end
local _0x4C22 = _0xD581:GetMouseLocation()
if _0x4C22 and _0x4C22.Magnitude > 1 then
return Vector2.new(_0x4C22.X, _0x4C22.Y)
end
return _0xC7CD
end
local function _0x705A(strictFov)
if strictFov or _0x5B41.fovEnabled or _0x5B41.silentAimFovOnly then
return math.max(10, tonumber(_0x5B41.fovRadius) or 150)
end
return 99999
end
local function _0x1BB8(wallCheck, leadSec, strictFov)
local _0x8C8A = workspace.CurrentCamera
if not _0x8C8A then return nil, nil end
local _0x2DF4 = _0x9A63()
local _0x676A = _0x705A(strictFov)
local _0xFF2D = (_0x1DA7() and _0x1DA7().Position) or _0x8C8A.CFrame.Position
local _0xE402 = nil
local _0xF060 = _0x676A
local _0xBF03 = nil
for _0xB7B4, _0x8F16 in ipairs(_0x41E6:GetPlayers()) do
if _0x8F16 ~= _0x14F3 and _0x949C(_0x8F16, _0x8FDE) then
local _0x3A51, _0xDC97 = _0xB301(_0x8F16, leadSec, true)
if _0x3A51 and _0xDC97 then
if (not wallCheck) or _0xEA7E(_0xFF2D, _0x3A51, _0x8F16.Character) then
local _0x9B49, _0x4B47 = _0x8C8A:WorldToViewportPoint(_0x3A51)
if _0x4B47 and _0x9B49.Z > 0 then
local _0x7B1B = (Vector2.new(_0x9B49.X, _0x9B49.Y) - _0x2DF4).Magnitude
if _0x7B1B <= _0xF060 then
_0xF060 = _0x7B1B
_0xE402 = _0x8F16
_0xBF03 = _0x3A51
end
end
end
end
end
end
return _0xE402, _0xBF03
end
_0x44B5.track(_0x330D.RenderStepped:Connect(function()
if not _0x26CB() then return end
local _0x103D = _0x5B41.fovEnabled or _0x5B41.cursorEnabled
if not _0x103D then
if _0x951F.Enabled then
_0x951F.Enabled = false
_0xAF56.Visible = false
_0x6DE7.Visible = false
end
return
end
if not _0x951F.Parent then
pcall(function() _0x951F.Parent = _0x4543() end)
end
_0x951F.Enabled = true
local _0xB409 = os.clock()
local _0x2DF4 = _0x9A63()
if _0x5B41.fovEnabled then
local _0x6FD0 = math.max(10, tonumber(_0x5B41.fovRadius) or 150)
local _0xADC4 = _0x6FD0 * 2
_0xAF56.Visible = true
_0xAF56.Size = UDim2.fromOffset(_0xADC4, _0xADC4)
_0xAF56.Position = UDim2.fromOffset(_0x2DF4.X, _0x2DF4.Y)
local _0xF8A0 = _0xB409 * (tonumber(_0x5B41.fovSpinSpeed) or 2.6)
_0x8B19.Rotation = math.deg(_0xF8A0)
local _0x5B7C, _0x7E2B, _0xEDC4, _0xB7A4
local _0x3473 = _0x5B41.fovMaterial orstring.char(83,111,108,105,100)if _0x3473 ==string.char(78,101,111,110)then
local _0xBFE1 = (_0xB409 * 0.08) % 1
_0x5B7C = Color3.fromHSV(_0xBFE1, 1, 1)
_0x7E2B = 2.6
_0xEDC4 = 0.0
_0xB7A4 = 0.0
_0x8B19.BackgroundTransparency = 0.82
_0x8B19.BackgroundColor3 = _0x5B7C
elseif _0x3473 ==string.char(71,108,97,115,115)then
_0x5B7C = Color3.fromRGB(200, 235, 255)
_0x7E2B = 1.2
_0xEDC4 = 0.55
_0xB7A4 = 0.45
_0x8B19.BackgroundTransparency = 0.88
_0x8B19.BackgroundColor3 = Color3.fromRGB(200, 235, 255)
elseif _0x3473 ==string.char(67,104,114,111,109,101)then
local _0xD7C1 = 0.78 + math.sin(_0xB409 * 4) * 0.12
_0x5B7C = Color3.fromRGB(math.floor(_0xD7C1 * 220), math.floor(_0xD7C1 * 228), 240)
_0x7E2B = 2.2
_0xEDC4 = 0.12
_0xB7A4 = 0.1
_0x8B19.BackgroundTransparency = 0.90
_0x8B19.BackgroundColor3 = _0x5B7C
elseif _0x3473 ==string.char(80,108,97,115,109,97)then
local _0xBFE1 = (_0xB409 * 0.22 + 0.72) % 1
_0x5B7C = Color3.fromHSV(_0xBFE1, 0.9, 1)
_0x7E2B = 3.0
_0xEDC4 = 0.0
_0xB7A4 = 0.0
_0x8B19.BackgroundTransparency = 0.70
_0x8B19.BackgroundColor3 = _0x5B7C
elseif _0x3473 ==string.char(71,104,111,115,116)then
_0x5B7C = Color3.fromRGB(177, 228, 250)
_0x7E2B = 1.0
_0xEDC4 = 0.72
_0xB7A4 = 0.65
_0x8B19.BackgroundTransparency = 0.95
_0x8B19.BackgroundColor3 = Color3.fromRGB(177, 228, 250)
else
_0x5B7C = Color3.fromHex(string.char(66,49,69,52,70,65))
_0x7E2B = 1.8
_0xEDC4 = 0.0
_0xB7A4 = 0.2
_0x8B19.BackgroundTransparency = 1
_0x8B19.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
end
local _0x97A8 = math.clamp(tonumber(_0x5B41.fovThickness) or 1.8, 0.5, 6)
_0x7CFD.Thickness = _0x7E2B * (_0x97A8 / 1.8)
_0x7CFD.Transparency = _0xEDC4
local _0x7862 = _0x5B41.fovStyle
if _0x7862 ==string.char(80,117,108,115,101,32,82,105,110,103)then
_0xAF56.Size = UDim2.fromOffset(_0xADC4, _0xADC4)
_0x7CFD.Color = _0x5B7C
for _0xB7B4, _0x9B49 in ipairs(_0xFFC9) do _0x9B49.Visible = false end
elseif _0x7862 ==string.char(68,97,115,104,101,100,32,82,105,110,103)then
_0xAF56.Size = UDim2.fromOffset(_0xADC4, _0xADC4)
_0x7CFD.Transparency = 1
for i, _0x9B49 in ipairs(_0xFFC9) do
if i <= 8 then
_0x9B49.Visible = (i % 2 == 1)
_0x9B49.BackgroundColor3 = _0x5B7C
_0x9B49.BackgroundTransparency = _0xB7A4
local _0x2789 = _0xF8A0 + (i / 8) * math.pi * 2
local _0xAF68 = math.max(1, _0x97A8 * 1.2)
local _0x11FD = _0x6FD0 * 0.72
_0x9B49.Size = UDim2.fromOffset(_0x11FD, _0xAF68)
_0x9B49.Position = UDim2.fromOffset(
_0x6FD0 + math.cos(_0x2789 + math.pi / 8) * _0x6FD0,
_0x6FD0 + math.sin(_0x2789 + math.pi / 8) * _0x6FD0
)
_0x9B49.Rotation = math.deg(_0x2789 + math.pi * 0.5)
else
_0x9B49.Visible = false
end
end
elseif _0x7862 ==string.char(68,105,97,109,111,110,100)then
_0xAF56.Size = UDim2.fromOffset(_0xADC4, _0xADC4)
_0x7CFD.Transparency = 1
local _0x3925 = {0, math.pi * 0.5, math.pi, math.pi * 1.5}
for i, _0x9B49 in ipairs(_0xFFC9) do
if i <= 4 then
_0x9B49.Visible = true
_0x9B49.BackgroundColor3 = _0x5B7C
_0x9B49.BackgroundTransparency = _0xB7A4
local _0xBA88 = _0xF8A0 + _0x3925[i]
local _0x9769 = _0xF8A0 + _0x3925[(i % 4) + 1]
local _0xB55E = _0x6FD0 + math.cos(_0xBA88) * _0x6FD0
local _0xB418 = _0x6FD0 + math.sin(_0xBA88) * _0x6FD0
local _0x2A9F = _0x6FD0 + math.cos(_0x9769) * _0x6FD0
local _0x7F08 = _0x6FD0 + math.sin(_0x9769) * _0x6FD0
local _0x569A = math.sqrt((_0x2A9F-_0xB55E)^2 + (_0x7F08-_0xB418)^2)
local _0x2789 = math.atan2(_0x7F08-_0xB418, _0x2A9F-_0xB55E)
_0x9B49.Size = UDim2.fromOffset(_0x569A, math.max(1, _0x97A8 * 1.1))
_0x9B49.Position = UDim2.fromOffset((_0xB55E+_0x2A9F)*0.5, (_0xB418+_0x7F08)*0.5)
_0x9B49.Rotation = math.deg(_0x2789)
else
_0x9B49.Visible = false
end
end
elseif _0x7862 ==string.char(66,114,97,99,107,101,116,32,66,111,120)then
_0xAF56.Size = UDim2.fromOffset(_0xADC4, _0xADC4)
_0x7CFD.Transparency = 1
local _0x912E = _0x6FD0 * 0.32
local _0x5CCF = {
{_0x6FD0 - _0x912E * 0.5, 0, _0x912E, math.max(1,_0x97A8), 0},
{0, _0x912E * 0.5, math.max(1,_0x97A8), _0x912E, 0},
{_0x6FD0 + _0x912E * 0.5 + (_0x6FD0-_0x912E*0.5), 0, _0x912E, math.max(1,_0x97A8), 0},
{_0xADC4 - math.max(1,_0x97A8), _0x912E * 0.5, math.max(1,_0x97A8), _0x912E, 0},
{_0x6FD0 - _0x912E * 0.5, _0xADC4 - math.max(1,_0x97A8), _0x912E, math.max(1,_0x97A8), 0},
{0, _0xADC4 - _0x912E * 0.5, math.max(1,_0x97A8), _0x912E, 0},
{_0x6FD0 + _0x912E * 0.5 + (_0x6FD0-_0x912E*0.5), _0xADC4 - math.max(1,_0x97A8), _0x912E, math.max(1,_0x97A8), 0},
{_0xADC4 - math.max(1,_0x97A8), _0xADC4 - _0x912E * 0.5, math.max(1,_0x97A8), _0x912E, 0},
}
for i, _0x9B49 in ipairs(_0xFFC9) do
local _0xD9BA = _0x5CCF[i]
if _0xD9BA then
_0x9B49.Visible = true
_0x9B49.BackgroundColor3 = _0x5B7C
_0x9B49.BackgroundTransparency = _0xB7A4
_0x9B49.Size = UDim2.fromOffset(_0xD9BA[3], _0xD9BA[4])
_0x9B49.Position = UDim2.fromOffset(_0xD9BA[1], _0xD9BA[2])
_0x9B49.Rotation = 0
else
_0x9B49.Visible = false
end
end
elseif _0x7862 ==string.char(68,111,116,32,83,99,97,110)then
_0xAF56.Size = UDim2.fromOffset(_0xADC4, _0xADC4)
_0x7CFD.Transparency = 1
local _0x213A = math.max(3, _0x97A8 * 2)
for i, _0x9B49 in ipairs(_0xFFC9) do
_0x9B49.Visible = true
local _0x2789 = _0xF8A0 + (i / #_0xFFC9) * math.pi * 2
local _0xA004 = _0x6FD0 + math.cos(_0x2789) * _0x6FD0
local _0x8DA2 = _0x6FD0 + math.sin(_0x2789) * _0x6FD0
local _0x8258 = (math.floor(_0xB409 * 3) % #_0xFFC9) == (i - 1)
_0x9B49.BackgroundColor3 = _0x5B7C
_0x9B49.BackgroundTransparency = _0x8258 and 0 or (_0xB7A4 + 0.3)
_0x9B49.Size = UDim2.fromOffset(_0x8258 and _0x213A * 1.6 or _0x213A, _0x8258 and _0x213A * 1.6 or _0x213A)
_0x9B49.Position = UDim2.fromOffset(_0xA004, _0x8DA2)
_0x9B49.Rotation = 0
local _0x4D53 = _0x9B49:FindFirstChildOfClass(string.char(85,73,67,111,114,110,101,114))
if not _0x4D53 then
_0x4D53 = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0x4D53.CornerRadius = UDim.new(1, 0)
_0x4D53.Parent = _0x9B49
end
end
elseif _0x7862 ==string.char(72,101,120,32,82,97,100,97,114)then
_0x7CFD.Color = _0x5B7C
for i, _0x9B49 in ipairs(_0xFFC9) do
if i <= 6 then
_0x9B49.Visible = true
_0x9B49.BackgroundColor3 = _0x5B7C
_0x9B49.BackgroundTransparency = _0xB7A4
local _0x2789 = _0xF8A0 + (i / 6) * math.pi * 2
local _0xA004 = math.cos(_0x2789) * (_0x6FD0 - 6)
local _0x8DA2 = math.sin(_0x2789) * (_0x6FD0 - 6)
_0x9B49.Size = UDim2.fromOffset(10, 2)
_0x9B49.Position = UDim2.fromOffset(_0x6FD0 + _0xA004, _0x6FD0 + _0x8DA2)
_0x9B49.Rotation = math.deg(_0x2789)
else
_0x9B49.Visible = false
end
end
elseif _0x7862 ==string.char(67,114,111,115,115,104,97,105,114,32,86,111,114,116,101,120)then
_0x7CFD.Color = _0x5B7C
for i, _0x9B49 in ipairs(_0xFFC9) do
_0x9B49.Visible = true
_0x9B49.BackgroundColor3 = _0x5B7C
_0x9B49.BackgroundTransparency = _0xB7A4
local _0x2789 = _0xF8A0 + (i / #_0xFFC9) * math.pi * 2
local _0xA004 = math.cos(_0x2789) * (_0x6FD0 * 0.78)
local _0x8DA2 = math.sin(_0x2789) * (_0x6FD0 * 0.78)
_0x9B49.Size = UDim2.fromOffset(18, 2)
_0x9B49.Position = UDim2.fromOffset(_0x6FD0 + _0xA004, _0x6FD0 + _0x8DA2)
_0x9B49.Rotation = math.deg(_0x2789 + math.pi * 0.5)
end
else
_0x7CFD.Color = _0x5B7C
for _0xB7B4, _0x9B49 in ipairs(_0xFFC9) do _0x9B49.Visible = false end
end
else
_0xAF56.Visible = false
end
if _0x5B41.cursorEnabled then
local _0xD28C = tonumber(_0x5B41.cursorSize) or 38
local _0xF8A0 = _0xB409 * (tonumber(_0x5B41.cursorSpinSpeed) or 3.4)
_0x6DE7.Visible = true
_0x6DE7.Size = UDim2.fromOffset(_0xD28C, _0xD28C)
_0x6DE7.Position = UDim2.fromOffset(_0x2DF4.X, _0x2DF4.Y)
local _0x5260 = _0xD28C * 0.5
for _0xB7B4, _0xAE48 in ipairs(_0x71F1) do _0xAE48.Visible = false end
if _0x5B41.cursorStyle ==string.char(73,115,114,97,101,108,32,83,116,97,114)then
local _0x4204 = _0xD28C * 0.34
for tri = 0, 1 do
local _0x6C57 = _0xF8A0 + (tri * math.pi)
for edge = 0, 2 do
local _0x7611 = tri * 3 + edge + 1
local _0xAE48 = _0x71F1[_0x7611]
if _0xAE48 then
local _0xBA88 = _0x6C57 + (edge / 3) * math.pi * 2 - math.pi * 0.5
local _0x9769 = _0x6C57 + ((edge + 1) / 3) * math.pi * 2 - math.pi * 0.5
local _0x7EED = Vector2.new(_0x5260 + math.cos(_0xBA88) * _0x4204, _0x5260 + math.sin(_0xBA88) * _0x4204)
local _0x3CBA = Vector2.new(_0x5260 + math.cos(_0x9769) * _0x4204, _0x5260 + math.sin(_0x9769) * _0x4204)
local _0x2B86 = (_0x7EED + _0x3CBA) * 0.5
local _0x35B5 = math.max(4, (_0x3CBA - _0x7EED).Magnitude)
local _0x2789 = math.atan2(_0x3CBA.Y - _0x7EED.Y, _0x3CBA.X - _0x7EED.X)
_0xAE48.Visible = true
_0xAE48.BackgroundColor3 = Color3.fromRGB(55, 165, 255)
_0xAE48.Size = UDim2.fromOffset(_0x35B5, 2.6)
_0xAE48.Position = UDim2.fromOffset(_0x2B86.X, _0x2B86.Y)
_0xAE48.Rotation = math.deg(_0x2789)
end
end
end
elseif _0x5B41.cursorStyle ==string.char(78,118,105,100,105,97,32,69,109,98,108,101,109)then
for i = 1, 6 do
local _0xAE48 = _0x71F1[i]
if _0xAE48 then
_0xAE48.Visible = true
_0xAE48.BackgroundColor3 = Color3.fromRGB(118, 185, 0)
local _0x2789 = _0xF8A0 * 1.4 + (i / 6) * math.pi * 2
local _0x50E6 = _0xD28C * (0.22 + (i % 2) * 0.18)
_0xAE48.Size = UDim2.fromOffset(_0xD28C * 0.45, 3)
_0xAE48.Position = UDim2.fromOffset(_0x5260 + math.cos(_0x2789) * _0x50E6, _0x5260 + math.sin(_0x2789) * _0x50E6)
_0xAE48.Rotation = math.deg(_0x2789 + math.pi * 0.35)
end
end
else
for i = 1, 2 do
local _0xAE48 = _0x71F1[i]
if _0xAE48 then
_0xAE48.Visible = true
_0xAE48.BackgroundColor3 = Color3.fromHex(string.char(66,49,69,52,70,65))
_0xAE48.Size = UDim2.fromOffset(_0xD28C, 2.6)
_0xAE48.Position = UDim2.fromOffset(_0x5260, _0x5260)
_0xAE48.Rotation = math.deg(_0xF8A0 + (i - 1) * math.pi * 0.5)
end
end
end
else
_0x6DE7.Visible = false
end
end))function _0x44B5.settleAfterKill()
local _0xDCDD, _0xDC97 = _0x5DFE(), _0x1DA7()
if not _0xDCDD or not _0xDC97 or _0xDCDD.Health <= 0 then return end
if _0xC217.rcActive or _0xC217.noclip or _0x44B5.flingActive then return end
pcall(function()
if _0xDCDD.PlatformStand then _0xDCDD.PlatformStand = false end
local _0x50AC = _0xDCDD:GetState()
if _0x50AC == Enum.HumanoidStateType.PlatformStanding or _0x50AC == Enum.HumanoidStateType.Physics
or _0x50AC == Enum.HumanoidStateType.FallingDown or _0x50AC == Enum.HumanoidStateType.Ragdoll then
_0xDCDD:ChangeState(Enum.HumanoidStateType.GettingUp)
end
if _0xDCDD.MoveDirection.Magnitude < 0.05 and _0xDCDD.FloorMaterial ~= Enum.Material.Air then
local _0x15D0 = _0xDC97.AssemblyLinearVelocity
_0xDC97.AssemblyLinearVelocity = Vector3.new(0, _0x15D0.Y, 0)
end
end)
endfunction _0x44B5.getMurdererPlayer()
for _0x26C2, _0x07FC in pairs(_0x8FDE) do
if type(_0x07FC) ==string.char(116,97,98,108,101)and type(_0x07FC.Role) ==string.char(115,116,114,105,110,103)then
local _0x5FE4 = string.lower(_0x07FC.Role)
if _0x5FE4 ==string.char(109,117,114,100,101,114,101,114)or _0x5FE4 ==string.char(109,117,114,100)then
local _0xF69A = _0x41E6:FindFirstChild(_0x26C2)
if _0xF69A and _0xF69A ~= _0x14F3 then return _0xF69A end
end
end
end
if _0xFA98 and _0x14F3 and _0xFA98 ~= _0x14F3.Name then
local _0xF69A = _0x41E6:FindFirstChild(_0xFA98)
if _0xF69A then return _0xF69A end
end
local _0x6FDC = _0x50C4(string.char(75,110,105,102,101))
if _0x6FDC and _0x14F3 and _0x6FDC ~= _0x14F3.Name then
local _0xF69A = _0x41E6:FindFirstChild(_0x6FDC)
if _0xF69A then return _0xF69A end
end
return nil
end
_0x44B5.CLOSE_NO_FOV = 30function _0x44B5.shooterOrigins(_0xD99B)
local _0x29C5 = {}
if _0xD99B then table.insert(_0x29C5, _0xD99B) end
local _0xA41B = _0x526D()
local _0x5C0F = _0xA41B and _0xA41B:FindFirstChild(string.char(72,101,97,100))
if _0x5C0F and _0x5C0F:IsA(string.char(66,97,115,101,80,97,114,116)) then table.insert(_0x29C5, _0x5C0F.Position) end
local _0xDC97 = _0x1DA7()
if _0xDC97 then table.insert(_0x29C5, _0xDC97.Position + Vector3.new(0, 1.5, 0)) end
return _0x29C5
end
function _0x44B5.shooterHasLineOfSight(_0xD99B, _0x4DEF, targetChar)
for _0xB7B4, _0xF69A in ipairs(_0x44B5.shooterOrigins(_0xD99B)) do
if _0xEA7E(_0xF69A, _0x4DEF, targetChar) then return true, _0xF69A end
end
return false, nil
end
_0x44B5.VIEW_PARTS = {string.char(72,101,97,100),string.char(85,112,112,101,114,84,111,114,115,111),string.char(84,111,114,115,111),string.char(76,111,119,101,114,84,111,114,115,111),string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116)}function _0x44B5.targetScreenInfo(_0xA41B)
local _0x8C8A = workspace.CurrentCamera
if not _0x8C8A or not _0xA41B then return false, math.huge end
local _0x2DF4 = _0x9A63()
local _0xE8DB, _0x39DC = false, math.huge
for _0xB7B4, _0x26C2 in ipairs(_0x44B5.VIEW_PARTS) do
local _0x9A43 = _0xA41B:FindFirstChild(_0x26C2)
if _0x9A43 and _0x9A43:IsA(string.char(66,97,115,101,80,97,114,116)) then
local _0x9B49, _0x4B47 = _0x8C8A:WorldToViewportPoint(_0x9A43.Position)
if _0x4B47 and _0x9B49.Z > 0 then
_0xE8DB = true
local _0x7B1B = (Vector2.new(_0x9B49.X, _0x9B49.Y) - _0x2DF4).Magnitude
if _0x7B1B < _0x39DC then _0x39DC = _0x7B1B end
end
end
end
return _0xE8DB, _0x39DC
endfunction _0x44B5.tpShot(_0x8F16, _0x3A51)
local _0xA41B = _0x8F16 and _0x8F16.Character
local _0xCA41 = _0xA41B and _0xA41B:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if not _0xCA41 then return nil, nil end
local _0xE1E5 = _0x3A51 or _0xB301(_0x8F16, _0x5B41.silentAimLead, true) or _0xCA41.Position
local _0x45C3 = _0x44B5.currentTorsoPos(_0x8F16)
local _0xA50E = tonumber(_0x5B41.tpShotMaxLead) or 8
if _0x45C3 and (_0xE1E5 - _0x45C3).Magnitude > _0xA50E then
_0xE1E5 = _0x45C3 + (_0xE1E5 - _0x45C3).Unit * _0xA50E
end
local _0x5DB8 = _0xCA41:FindFirstChild(string.char(82,111,111,116,65,116,116,97,99,104,109,101,110,116))
local _0x9221 = _0x5DB8 and (_0x5DB8.WorldCFrame * CFrame.new(0, 1.5, 0)) or (_0xCA41.CFrame * CFrame.new(0, 1.5, 0))
return _0x9221, _0xE1E5
endfunction _0x44B5.useTpShot(_0x8F16, modeOverride)
if modeOverride ==string.char(71,117,110,32,79,114,105,103,105,110)then return false end
if _0xC217.bulletTp then return true end
local _0x5D88 = modeOverride or _0x5B41.silentAimMode
if _0x5D88 ==string.char(71,117,110,32,79,114,105,103,105,110)then return false end
if _0x5D88 ~=string.char(72,121,98,114,105,100)then return true endlocal _0xDC97 = _0x8F16 and _0x8F16.Character and _0x8F16.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if not _0xDC97 then return true end
local _0xDCDD = _0x8F16.Character:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
local _0x75B2 = _0x1DA7()
local _0x258C = _0x75B2 and (_0xDC97.Position - _0x75B2.Position).Magnitude or 0
local _0xAB08 = _0x44B5.targetVelocity(_0xDC97)
local _0x13FF = Vector3.new(_0xAB08.X, 0, _0xAB08.Z).Magnitude
local _0x12AD = _0xDCDD and _0xDCDD.FloorMaterial == Enum.Material.Air
return _0x258C <= 40 or _0x12AD == true or _0x13FF > 22
endfunction _0x44B5.getMurdererAimTarget(wallCheck, leadSec, respectFov, requireView, strictFov, allowBehindClose)
local _0xCB22 = _0x44B5.getMurdererPlayer()
if not _0xCB22 or not _0x949C(_0xCB22, _0x8FDE) then return nil, nil end
local _0x8C8A = workspace.CurrentCamera
if not _0x8C8A then return nil, nil end
local _0x3A51, _0xDC97 = _0xB301(_0xCB22, leadSec, true)
if not _0x3A51 or not _0xDC97 then return nil, nil end
local _0xFF2D = (_0x1DA7() and _0x1DA7().Position) or _0x8C8A.CFrame.Position
if wallCheck and not _0x44B5.shooterHasLineOfSight(_0xFF2D, _0x3A51, _0xCB22.Character) then return nil, nil end
local _0x3E69 = (_0xDC97.Position - _0xFF2D).Magnitude <= _0x44B5.CLOSE_NO_FOV
local _0xE8DB, _0x028C = false, math.huge
if requireView or respectFov or strictFov then
_0xE8DB, _0x028C = _0x44B5.targetScreenInfo(_0xCB22.Character)
end
if strictFov then
if not _0xE8DB or _0x028C > _0x705A(true) then return nil, nil end
else
if requireView and not _0xE8DB and not (allowBehindClose and _0x3E69) then return nil, nil end
if respectFov and not _0x3E69 then
if not _0xE8DB or _0x028C > _0x705A(true) * 1.25 then return nil, nil end
end
end
return _0xCB22, _0x3A51
endfunction _0x44B5.warnOnce(_0xD2A2, msg)
_0x44B5.warned = _0x44B5.warned or {}
if _0x44B5.warned[_0xD2A2] then return end
_0x44B5.warned[_0xD2A2] = true
_0xDD01(msg)
end
function _0x44B5.isThrowRemoteName(_0x26C2)
local _0x096E = string.lower(tostring(_0x26C2))
return _0x096E:find(string.char(116,104,114,111,119), 1, true) ~= nil
or _0x096E:find(string.char(116,111,115,115), 1, true) ~= nil
or _0x096E:find(string.char(108,97,117,110,99,104), 1, true) ~= nil
or _0x096E:find(string.char(112,114,111,106,101,99,116,105,108,101), 1, true) ~= nil
or _0x096E:find(string.char(107,110,105,102,101), 1, true) ~= nil
end
function _0x44B5.findKnifeThrowRemote(_0x439E)
if not _0x439E then return nil end
local _0x08A8 = _0x44B5.learnedKnifeRemote
if _0x08A8 and _0x08A8.Parent and _0x08A8:IsDescendantOf(_0x439E) then
return _0x08A8
end
for _0xB7B4, _0x7B1B in ipairs(_0x439E:GetDescendants()) do
if (_0x7B1B:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) or _0x7B1B:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110))) and _0x7B1B.Name ~=string.char(72,97,110,100,108,101,84,111,117,99,104,101,100)and _0x44B5.isThrowRemoteName(_0x7B1B.Name) then
return _0x7B1B
end
end
for _0xB7B4, _0x7B1B in ipairs(_0x439E:GetDescendants()) do
if (_0x7B1B:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) or _0x7B1B:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110))) and _0x7B1B.Name ~=string.char(72,97,110,100,108,101,84,111,117,99,104,101,100)then
return _0x7B1B
end
end
return nil
end
function _0x44B5.findKnifeDamageRemote(_0x439E)
if not _0x439E then return nil end
local _0x0097 = _0x439E:FindFirstChild(string.char(69,118,101,110,116,115))
local _0xEABE = _0x0097 and _0x0097:FindFirstChild(string.char(72,97,110,100,108,101,84,111,117,99,104,101,100))
if _0xEABE and (_0xEABE:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) or _0xEABE:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110))) then
return _0xEABE
end
for _0xB7B4, _0x7B1B in ipairs(_0x439E:GetDescendants()) do
if (_0x7B1B:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) or _0x7B1B:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110))) and string.lower(_0x7B1B.Name):find(string.char(116,111,117,99,104), 1, true) then
return _0x7B1B
end
end
return nil
end
function _0x44B5.buildKnifeArgs(_0xFF2D, _0xB000)
local _0xCAF5 = _0x44B5.knifeShape
if not _0xCAF5 then return nil, 0 end
local _0x11C4 = 0
for i = #_0xCAF5, 1, -1 do
if _0xCAF5[i] ==string.char(67,70,114,97,109,101)or _0xCAF5[i] ==string.char(86,101,99,116,111,114,51)then
_0x11C4 = i
break
end
end
local _0x0A60 = {}
for i, _0xE2BA in ipairs(_0xCAF5) do
local _0x3BD2 = (i == _0x11C4) and _0xB000 or _0xFF2D
if _0xE2BA ==string.char(67,70,114,97,109,101)then
if i ~= _0x11C4 and (_0xB000 - _0x3BD2).Magnitude > 0.05 then
_0x0A60[i] = CFrame.lookAt(_0x3BD2, _0xB000)
else
_0x0A60[i] = CFrame.new(_0x3BD2)
end
else
_0x0A60[i] = _0x3BD2
end
end
return _0x0A60, #_0xCAF5
end
_0x44B5.KNIFE_SPEED_DEFAULT = 100
_0x44B5.KNIFE_SNAP = 3
_0x44B5.KNIFE_HIT_RADIUS = 4
function _0x44B5.getKnifeSpeed()
local _0x46E5 = tonumber(_0x5B41.knifeSpeed) or 0
if _0x46E5 > 0 then return _0x46E5 end
return _0x44B5.learnedKnifeSpeed or _0x44B5.KNIFE_SPEED_DEFAULT
end
function _0x44B5.interceptPosition(_0x8F16, _0xFF2D)
local _0xA41B = _0x8F16 and _0x8F16.Character
local _0xDC97 = _0xA41B and _0xA41B:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if not _0xDC97 then return nil, nil end
local _0xAD43 = _0xA41B:FindFirstChild(string.char(85,112,112,101,114,84,111,114,115,111)) or _0xA41B:FindFirstChild(string.char(84,111,114,115,111)) or _0xDC97
local _0xDCDD = _0xA41B:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
local _0x62BD = _0xAD43.Position + Vector3.new(0, 0.25, 0)
local _0xAB08 = _0xDC97.AssemblyLinearVelocity or Vector3.zero
local _0xE5A6 = Vector3.new(_0xAB08.X, 0, _0xAB08.Z)
if _0xE5A6.Magnitude < 1.2 and _0xDCDD and _0xDCDD.MoveDirection.Magnitude > 0.05 then
local _0x9885 = (_0xDCDD.WalkSpeed > 0) and _0xDCDD.WalkSpeed or 16
_0xE5A6 = _0xDCDD.MoveDirection.Unit * _0x9885
end
local _0x15D0 = Vector3.new(_0xE5A6.X, math.clamp(_0xAB08.Y, -30, 30) * 0.4, _0xE5A6.Z)
local _0xA50A = _0x5B41.silentAimPingComp and math.clamp(_0x421E() * 0.5, 0, 0.35) or 0
local _0x8569 = math.clamp(tonumber(_0x5B41.knifeLead) or 0, 0, 0.6)
local _0x13FF = math.max(10, _0x44B5.getKnifeSpeed())
local _0x1D62 = _0x5B41.knifeOriginAlign == true
local _0xB409 = 0
for _0xB7B4 = 1, 5 do
local _0xF69A = _0x62BD + _0x15D0 * (_0xB409 + _0xA50A + _0x8569)
local _0x258C = _0x1D62 and _0x44B5.KNIFE_SNAP or (_0xF69A - _0xFF2D).Magnitude
_0xB409 = math.min(_0x258C / _0x13FF, 1.5)
end
return _0x62BD + _0x15D0 * (_0xB409 + _0xA50A + _0x8569), _0xDC97
end
function _0x44B5.getKnifeAimTarget()
local _0x8C8A = workspace.CurrentCamera
if not _0x8C8A then return nil, nil end
local _0xDC97 = _0x1DA7()
local _0xFF2D = _0xDC97 and (_0xDC97.Position + Vector3.new(0, 1.5, 0)) or _0x8C8A.CFrame.Position
local _0x2DF4 = _0x9A63()
local _0x676A = _0x5B41.knifeFovOnly and math.max(10, tonumber(_0x5B41.fovRadius) or 150) or math.huge
local _0xE402, _0x46AB, _0x4F8F = nil, nil, math.huge
for _0xB7B4, _0x8F16 in ipairs(_0x41E6:GetPlayers()) do
if _0x8F16 ~= _0x14F3 and _0x949C(_0x8F16, _0x8FDE) then
local _0x3BD2 = _0x44B5.interceptPosition(_0x8F16, _0xFF2D)
if _0x3BD2 then
local _0x9B49, _0x4B47 = _0x8C8A:WorldToViewportPoint(_0x3BD2)
if _0x4B47 and _0x9B49.Z > 0 then
local _0x7B1B = (Vector2.new(_0x9B49.X, _0x9B49.Y) - _0x2DF4).Magnitude
if _0x7B1B <= _0x676A and _0x7B1B < _0x4F8F and ((not _0x5B41.knifeWallCheck) or _0xEA7E(_0xFF2D, _0x3BD2, _0x8F16.Character)) then
_0xE402, _0x46AB, _0x4F8F = _0x8F16, _0x3BD2, _0x7B1B
end
end
end
end
end
return _0xE402, _0x46AB
endfunction _0x44B5.getKnifeTpTarget()
local _0x8F16, _0x3BD2 = _0x1BB8(false, _0x5B41.knifeLead, true)
if _0x8F16 and _0x3BD2 then return _0x8F16, _0x3BD2 end
_0x8F16, _0x3BD2 = _0x1BB8(false, _0x5B41.knifeLead, false)
if _0x8F16 and _0x3BD2 then return _0x8F16, _0x3BD2 end
return nil, nil
endfunction _0x44B5.getAllTargetsInFov()
local _0x8C8A = workspace.CurrentCamera
if not _0x8C8A then return {} end
local _0x2DF4 = _0x9A63()
local _0x676A = math.max(10, tonumber(_0x5B41.fovRadius) or 150)
local _0x318A = {}
for _0xB7B4, _0x8F16 in ipairs(_0x41E6:GetPlayers()) do
if _0x8F16 ~= _0x14F3 and _0x949C(_0x8F16, _0x8FDE) then
local _0x3A51, _0xDC97 = _0xB301(_0x8F16, _0x5B41.knifeLead, true)
if _0x3A51 and _0xDC97 then
local _0x9B49, _0x4B47 = _0x8C8A:WorldToViewportPoint(_0x3A51)
if _0x4B47 and _0x9B49.Z > 0 then
local _0x7B1B = (Vector2.new(_0x9B49.X, _0x9B49.Y) - _0x2DF4).Magnitude
if _0x7B1B <= _0x676A then
table.insert(_0x318A, { _0x8F16 = _0x8F16, _0x3BD2 = _0x3A51, _0x258C = _0x7B1B })
end
end
end
end
end
table.sort(_0x318A, function(_0x835F, _0xAE48) return _0x835F.dist < _0xAE48.dist end)
return _0x318A
endfunction _0x44B5.guaranteeKnifeHit(_0xD9F1, _0x439E)
if not _0xD9F1 or not _0xD9F1.Character then return end
local _0x4764 = _0xD9F1.Character
local _0x047D = _0x4764:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0xF02E = _0x4764:FindFirstChild(string.char(85,112,112,101,114,84,111,114,115,111)) or _0x4764:FindFirstChild(string.char(84,111,114,115,111)) or _0x047D
if not _0x047D then return end
_0x439E = _0x439E or (_0x526D() and _0x526D():FindFirstChild(string.char(75,110,105,102,101)))
local _0xE751 = _0x439E and _0x439E:FindFirstChild(string.char(72,97,110,100,108,101))
local _0x77C3 = _0x44B5.findKnifeDamageRemote(_0x439E)
if _0x77C3 and _0x77C3:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) then
pcall(function() _0x77C3:FireServer(_0xF02E) end)
pcall(function() _0x77C3:FireServer(_0x047D) end)
end
if _0x7B94 and _0xE751 then
pcall(function()
_0x7B94(_0xF02E, _0xE751, 0)
_0x7B94(_0xF02E, _0xE751, 1)
_0x7B94(_0x047D, _0xE751, 0)
_0x7B94(_0x047D, _0xE751, 1)
end)
end
endfunction _0x44B5.executeKnifeTpStab(_0x439E)
if not _0xC217.knifeTp then return end
local _0xA41B = _0x526D()
_0x439E = _0x439E or (_0xA41B and _0xA41B:FindFirstChild(string.char(75,110,105,102,101)))
if not _0x439E then return end
local _0xD568 = _0x44B5.getAllTargetsInFov()
if #_0xD568 > 0 then
for _0xB7B4, item in ipairs(_0xD568) do
_0x44B5.guaranteeKnifeHit(item.plr, _0x439E)
end
else
local _0xD9F1 = _0x44B5.getKnifeTpTarget()
if _0xD9F1 then
_0x44B5.guaranteeKnifeHit(_0xD9F1, _0x439E)
end
end
end
local function _0xB0D6(blatant)
local _0xF782 = os.clock()
if _0xF782 - (_0x44B5.lastKnifeTap or 0) < 0.22 then return false end
local _0xA41B = _0x526D()
local _0xDC97 = _0x1DA7()
if not _0xA41B or not _0xDC97 then return false end
local _0xD9F1, _0x3A51
if blatant then
_0xD9F1, _0x3A51 = _0x44B5.getKnifeTpTarget()
else
_0xD9F1, _0x3A51 = _0x44B5.getKnifeAimTarget()
end
if not _0xD9F1 or not _0x3A51 then return false end
local _0x439E = _0xA41B:FindFirstChild(string.char(75,110,105,102,101)) or _0xEF55(string.char(75,110,105,102,101))
if not _0x439E then return false end
local _0x60E4 = _0x44B5.findKnifeThrowRemote(_0x439E)
_0x44B5.lastKnifeTap = _0xF782
_0x44B5.lastThrowAt, _0x44B5.lastThrowTarget = os.clock(), _0xD9F1
if blatant then
pcall(function()
_0xDC97.CFrame = CFrame.lookAt(_0xDC97.Position, Vector3.new(_0x3A51.X, _0xDC97.Position.Y, _0x3A51.Z))
end)
end
local _0xE751 = _0x439E:FindFirstChild(string.char(72,97,110,100,108,101))
local _0x8C29 = _0xE751 and _0xE751.Position or (_0xDC97.Position + Vector3.new(0, 1.5, 0))
local _0xFF2D = _0x8C29
if (not blatant) and _0x5B41.knifeOriginAlign then
local _0x83F2 = _0x3A51 - _0x8C29
if _0x83F2.Magnitude > _0x44B5.KNIFE_SNAP + 0.5 then
_0xFF2D = _0x3A51 - _0x83F2.Unit * _0x44B5.KNIFE_SNAP
end
end
local _0x08A8 = _0x60E4 and _0x44B5.knifeShape and _0x44B5.learnedKnifeRemote == _0x60E4
if _0x08A8 then
local _0x0A60, _0x096E = _0x44B5.buildKnifeArgs(_0xFF2D, _0x3A51)
if _0x0A60 then
if _0x60E4:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) then
pcall(function() _0x60E4:FireServer(table.unpack(_0x0A60, 1, _0x096E)) end)
else
task.spawn(function() pcall(function() _0x60E4:InvokeServer(table.unpack(_0x0A60, 1, _0x096E)) end) end)
end
end
elseif _0x60E4 and blatant and _0x60E4:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) then
pcall(function() _0x60E4:FireServer(CFrame.new(_0x8C29, _0x3A51), _0x3A51) end)
pcall(function() _0x439E:Activate() end)
else
pcall(function() _0x439E:Activate() end)
end
if blatant then
_0x44B5.executeKnifeTpStab(_0x439E)
task.spawn(function()
for _0xB7B4 = 1, 6 do
if not _0x26CB() or not _0xC217.knifeTp then break end
if not _0x949C(_0xD9F1, _0x8FDE) then break end
_0x44B5.guaranteeKnifeHit(_0xD9F1, _0x439E)
task.wait(0.05)
end
end)
end
return true
endlocal _0x9124 = setmetatable({}, { __mode =string.char(107)})
local function _0x2B39(_0xA41B)
if not _0xA41B then return end
local function _0x0CFE(_0xB409)
if _0xB409 and _0xB409:IsA(string.char(84,111,111,108)) and string.find(string.lower(_0xB409.Name),string.char(107,110,105,102,101), 1, true) and not _0x9124[_0xB409] then
_0x9124[_0xB409] = true
_0xB409.Activated:Connect(function()
if _0x26CB() and _0xC217.knifeTp then
_0x44B5.executeKnifeTpStab(_0xB409)
local _0xD9F1 = _0x44B5.getKnifeTpTarget()
if _0xD9F1 then
_0x44B5.lastThrowAt, _0x44B5.lastThrowTarget = os.clock(), _0xD9F1
task.spawn(function()
for _0xB7B4 = 1, 5 do
if not _0x26CB() or not _0xC217.knifeTp then break end
if not _0x949C(_0xD9F1, _0x8FDE) then break end
_0x44B5.guaranteeKnifeHit(_0xD9F1, _0xB409)
task.wait(0.05)
end
end)
end
end
end)
end
end
for _0xB7B4, _0x7D41 in ipairs(_0xA41B:GetChildren()) do _0x0CFE(_0x7D41) end
_0xA41B.ChildAdded:Connect(_0x0CFE)
end
_0x44B5.track(_0xD581.TouchTap:Connect(function(_0xB7B4, processed)
if not _0x26CB() or processed then return end
if _0xC217.knifeTp then
local _0xA41B = _0x526D()
local _0x439E = _0xA41B and _0xA41B:FindFirstChild(string.char(75,110,105,102,101))
if _0x439E then
_0x44B5.executeKnifeTpStab(_0x439E)
end
pcall(_0xB0D6, true)
elseif _0xC217.knifeAimbot and _0x5B41.knifeMobileAuto then
pcall(_0xB0D6, false)
end
end))local function _0xF933(_0xCA41)
local _0xA41B = _0x526D()
local _0xDC97 = _0x1DA7()
if (_0x5B41.killMurderer or _0xC217.bulletTp) and _0xCA41 then
local _0x57FB = _0xCA41:FindFirstChild(string.char(82,111,111,116,65,116,116,97,99,104,109,101,110,116))
if _0x57FB then return _0x57FB.WorldCFrame * CFrame.new(0, 1.5, 0) end
return _0xCA41.CFrame * CFrame.new(0, 1.5, 0)
end
if _0xDC97 then
local _0x1A72 = _0xDC97:FindFirstChild(string.char(71,117,110,83,104,111,117,108,100,101,114,65,116,116,97,99,104,109,101,110,116))
if _0x1A72 then return _0x1A72.WorldCFrame end
return CFrame.new(_0xDC97.Position + Vector3.new(0, 1.2, 0))
end
return _0xA41B and _0xA41B:GetPivot() or CFrame.new()
end
local function _0x08C4(_0x092E)
if not _0x092E then return nil end
local _0xD045 = _0x092E:FindFirstChild(string.char(83,104,111,111,116), true)
if _0xD045 and (_0xD045:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) or _0xD045:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110))) then
return _0xD045
end
for _0xB7B4, _0x7B1B in ipairs(_0x092E:GetDescendants()) do
if _0x7B1B:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) or _0x7B1B:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110)) then
local _0x896B = string.lower(_0x7B1B.Name)
if _0x896B:find(string.char(115,104,111,111,116), 1, true) or _0x896B:find(string.char(102,105,114,101), 1, true) then
return _0x7B1B
end
end
end
local _0xA41B = _0x526D()
if _0xA41B and _0x14F3 then
local _0x6308 = workspace:FindFirstChild(_0x14F3.Name)
local _0x2BFE = _0x6308 and _0x6308:FindFirstChild(string.char(71,117,110))
local _0xD0BD = _0x2BFE and _0x2BFE:FindFirstChild(string.char(83,104,111,111,116), true)
if _0xD0BD then return _0xD0BD end
end
return nil
end
_0x44B5.SWEEP_BACK, _0x44B5.SWEEP_FWD, _0x44B5.SWEEP_MIN_SPEED = 3, 3, 2_0x44B5.posHistory = setmetatable({}, { __mode =string.char(107)})
_0x44B5.track(_0x330D.Heartbeat:Connect(function()
if not _0x26CB() or not (_0xC217.silentAim or _0xC217.bulletTp or _0xC217.autoShootMurd or _0xC217.killMurderer) then return end
local _0xF782 = os.clock()
for _0xB7B4, _0x8F16 in ipairs(_0x41E6:GetPlayers()) do
local _0xA41B = _0x8F16 ~= _0x14F3 and _0x8F16.Character
local _0xDC97 = _0xA41B and _0xA41B:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0xDC97 then
local _0xA1B3 = _0x44B5.posHistory[_0xDC97]
if not _0xA1B3 then _0xA1B3 = {} _0x44B5.posHistory[_0xDC97] = _0xA1B3 end
table.insert(_0xA1B3, { _0xB409 = _0xF782, _0xF69A = _0xDC97.Position })
while _0xA1B3[1] and _0xF782 - _0xA1B3[1].t > 0.15 do table.remove(_0xA1B3, 1) end
end
end
end))
function _0x44B5.targetVelocity(_0xDC97)
local _0xA05B = _0xDC97.AssemblyLinearVelocity
local _0xA1B3 = _0x44B5.posHistory[_0xDC97]
if _0xA1B3 and #_0xA1B3 >= 2 then
local _0x835F, _0xAE48 = _0xA1B3[1], _0xA1B3[#_0xA1B3]
local _0x7C64 = _0xAE48.t - _0x835F.t
if _0x7C64 > 0.05 and os.clock() - _0xAE48.t < 0.1 then
local _0x15D0 = (_0xAE48.p - _0x835F.p) / _0x7C64if _0x15D0.Magnitude < 120 thenlocal _0xD9BA = _0xA1B3[math.ceil(#_0xA1B3 / 2)]
if _0xD9BA and _0xD9BA ~= _0x835F and _0xD9BA ~= _0xAE48 then
local _0x80CA = Vector3.new(_0xD9BA.p.X - _0x835F.p.X, 0, _0xD9BA.p.Z - _0x835F.p.Z) / math.max(_0xD9BA.t - _0x835F.t, 0.01)
local _0xC046 = Vector3.new(_0xAE48.p.X - _0xD9BA.p.X, 0, _0xAE48.p.Z - _0xD9BA.p.Z) / math.max(_0xAE48.t - _0xD9BA.t, 0.01)
if _0x80CA.Magnitude > 3 and _0xC046.Magnitude > 3 and _0x80CA.Unit:Dot(_0xC046.Unit) < 0.3 then
return Vector3.new(_0xC046.X * 0.5, _0x15D0.Y, _0xC046.Z * 0.5)
end
end
return _0x15D0
end
end
end
return _0xA05B
endfunction _0x44B5.sweepShot(_0x047D, _0x3A51, _0x9221, clampToShooter)
local _0xA41B = _0x047D.Parent
local _0xAD43 = _0xA41B and (_0xA41B:FindFirstChild(string.char(85,112,112,101,114,84,111,114,115,111)) or _0xA41B:FindFirstChild(string.char(84,111,114,115,111))) or _0x047D
local _0x62BD = _0xAD43.Position
local _0xAB08 = _0x44B5.targetVelocity(_0x047D)
local _0x5DBF = (math.abs(_0xAB08.Y) > 4) and math.clamp(_0xAB08.Y, -50, 50) * 0.6 or 0
local _0xEA99 = Vector3.new(_0xAB08.X, _0x5DBF, _0xAB08.Z)
local _0x13FF = _0xEA99.Magnitude
_0x44B5.lastShotTarget = _0xA41B and _0x41E6:GetPlayerFromCharacter(_0xA41B)
local _0x6B3F, _0x4DB2
local _0x8299 = _0x44B5.SWEEP_BACK
if _0x13FF >= _0x44B5.SWEEP_MIN_SPEED and _0x13FF < 200 then
_0x6B3F = _0xEA99.Unit
_0x4DB2 = math.clamp(_0x13FF * (_0x421E() + 0.1), _0x44B5.SWEEP_FWD, 10)
else
local _0x75B2 = _0x1DA7()
local _0x4606 = _0x75B2 and _0x75B2.Position or _0x9221.Position
local _0xE5A6 = Vector3.new(_0x62BD.X - _0x4606.X, 0, _0x62BD.Z - _0x4606.Z)
_0x6B3F = (_0xE5A6.Magnitude > 0.1) and _0xE5A6.Unit or _0x047D.CFrame.LookVector
_0x4DB2 = 1.5
if clampToShooter and _0xE5A6.Magnitude > 0.1 then_0x8299 = math.clamp(_0xE5A6.Magnitude - 0.5, 1.3, _0x44B5.SWEEP_BACK)
end
end
local _0x1A68 = _0x62BD - _0x6B3F * _0x8299
local _0x015C = _0x62BD + _0x6B3F * _0x4DB2
_0x44B5.lastShotInfo = string.format(string.char(115,112,101,101,100,32,37,46,49,102,44,32,97,104,101,97,100,32,37,46,49,102,44,32,114,116,116,32,37,46,48,102,32,109,115), _0x13FF, _0x4DB2, _0x421E() * 1000)
return CFrame.lookAt(_0x1A68, _0x015C), _0x015C, true
end
function _0x44B5.logShotSent()
local _0xF782 = os.clock()
if _0xF782 - (_0x44B5.shotSentLogAt or 0) < 0.8 then return end
_0x44B5.shotSentLogAt = _0xF782
_0xDD01(string.char(91,117,100,97,93,32,103,117,110,32,115,104,111,116,32,114,101,100,105,114,101,99,116,101,100,58,32).. tostring(_0x44B5.lastShotInfo))
local _0xD46A, _0xD89A = _0x44B5.lastShotTarget, _0x44B5.lastShotInfo
if _0xD46A then
task.delay(1.2, function()
local _0x79A1 = _0x949C(_0xD46A, _0x8FDE) andstring.char(77,73,83,83,32,40,116,97,114,103,101,116,32,115,116,105,108,108,32,97,108,105,118,101,41)orstring.char(72,73,84,32,40,116,97,114,103,101,116,32,100,111,119,110,41)_0xDD01(string.char(91,117,100,97,93,32,115,104,111,116,32,114,101,115,117,108,116,58,32).. _0x79A1 ..string.char(32,124,32).. tostring(_0xD89A))
end)
end
end
local function _0x8B05(_0xD9F1, _0x3A51, blatant, forceTp)
if not _0xD9F1 or not _0x3A51 or not _0xD9F1.Character then return false end
local _0x047D = _0xD9F1.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if not _0x047D then return false end
local _0x092E = _0xEF55(string.char(71,117,110)) or (_0x526D() and _0x526D():FindFirstChild(string.char(71,117,110)))
if not _0x092E then return false end
local _0xE751 = _0x092E:FindFirstChild(string.char(72,97,110,100,108,101))
if _0xE751 then
local _0x07A6 = _0xE751:FindFirstChild(string.char(82,101,108,111,97,100))
if _0x07A6 and _0x07A6:IsA(string.char(83,111,117,110,100)) and _0x07A6.Playing then return false end
end
local _0xD045 = _0x08C4(_0x092E)
if not _0xD045 then return false end
local _0x9221, _0x7B68
if blatant or forceTp or _0xC217.bulletTp then
local _0xDB0D, _0x3436 = _0x44B5.tpShot(_0xD9F1, _0x3A51)
if not _0xDB0D then return false end
_0x9221, _0x7B68 = _0xDB0D, CFrame.new(_0x3436)
else
_0x9221 = _0xF933(nil)
_0x7B68 = CFrame.new(_0x3A51)
local _0x7BF2, _0xDB0D, _0x3436 = pcall(_0x44B5.buildShot, _0xD9F1, _0x3A51, _0x9221,string.char(71,117,110,32,79,114,105,103,105,110))
if _0x7BF2 and _0xDB0D and _0x3436 then
_0x9221, _0x7B68 = _0xDB0D, CFrame.new(_0x3436)
else
_0x7B68 = CFrame.new(_0x44B5.extendPast(_0x9221.Position, _0x3A51))
end
end
pcall(function()
if _0xD045:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) then
_0xD045:FireServer(_0x9221, _0x7B68)
elseif _0xD045:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110)) then
_0xD045:InvokeServer(_0x9221, _0x7B68)
end
end)
_0x44B5.logShotSent()
return true
end_0x44B5.aim = { _0xD99B = nil, gunOrigin = nil, knifePos = nil, knifeTarget = nil, _0xB409 = 0, _0x9221 = nil }
_0x44B5.hookRemotes = {}
_0x44B5.lastShotSeen = 0
_0x44B5.loggedShapes = {}
function _0x44B5.refreshHookRemotes()
local _0xE773 = {}
local _0x70E2 = {}
local _0xA41B = _0x526D()
local _0x04BC = _0x14F3 and _0x14F3:FindFirstChildOfClass(string.char(66,97,99,107,112,97,99,107))
if _0xA41B then table.insert(_0x70E2, _0xA41B) end
if _0x04BC then table.insert(_0x70E2, _0x04BC) end
for _0xB7B4, _0xEBFC in ipairs(_0x70E2) do
local _0x092E = _0xEBFC:FindFirstChild(string.char(71,117,110))
if _0x092E then
local _0x58C7 = _0x08C4(_0x092E)
if _0x58C7 then _0xE773[_0x58C7] =string.char(103,117,110)end
end
local _0x439E = _0xEBFC:FindFirstChild(string.char(75,110,105,102,101))
if _0x439E then
local _0xF143, _0x0FAF = {}, {}
for _0xB7B4, _0x7B1B in ipairs(_0x439E:GetDescendants()) do
if (_0x7B1B:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) or _0x7B1B:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110))) and _0x7B1B.Name ~=string.char(72,97,110,100,108,101,84,111,117,99,104,101,100)then
table.insert(_0xF143, _0x7B1B)
if _0x44B5.isThrowRemoteName(_0x7B1B.Name) then table.insert(_0x0FAF, _0x7B1B) end
end
end
local _0x58AC = #_0x0FAF > 0
for _0xB7B4, _0x7B1B in ipairs(_0x58AC and _0x0FAF or _0xF143) do
_0xE773[_0x7B1B] = _0x58AC andstring.char(107,110,105,102,101)orstring.char(107,110,105,102,101,65,110,121)end
end
end
_0x44B5.hookRemotes = _0xE773
endfunction _0x44B5.silentAimTarget()
if _0xC217.bulletTp thenlocal _0x4B80, _0xF69A, _0x15D0 = pcall(_0x44B5.getMurdererAimTarget, false, _0x5B41.silentAimLead, false, true, true)
if _0x4B80 and _0xF69A and _0x15D0 then return _0xF69A, _0x15D0 endif not _0x44B5.getMurdererPlayer() then
local _0x847C, _0x3CBA, _0xE07A = pcall(_0x1BB8, false, _0x5B41.silentAimLead, true)
if _0x847C and _0x3CBA and _0xE07A then return _0x3CBA, _0xE07A end
end
return nil, nil
end
local _0x4B80, _0xF69A, _0x15D0 = pcall(_0x44B5.getMurdererAimTarget, _0x5B41.silentAimWallCheck == true, _0x5B41.silentAimLead,
_0x5B41.silentAimFovOnly == true, true, false, _0x5B41.silentAimBehind ~= false)
if _0x4B80 and _0xF69A and _0x15D0 then return _0xF69A, _0x15D0 end
return nil, nil
endfunction _0x44B5.extendPast(_0xFF2D, _0xB000)
local _0x7B1B = _0xB000 - _0xFF2D
if _0x7B1B.Magnitude < 0.5 then return _0xB000 end
return _0xB000 + _0x7B1B.Unit * 4
endfunction _0x44B5.currentTorsoPos(_0x8F16)
local _0xA41B = _0x8F16 and _0x8F16.Character
local _0xAD43 = _0xA41B and (_0xA41B:FindFirstChild(string.char(85,112,112,101,114,84,111,114,115,111)) or _0xA41B:FindFirstChild(string.char(84,111,114,115,111)) or _0xA41B:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116)))
return _0xAD43 and (_0xAD43.Position + Vector3.new(0, 0.25, 0)) or nil
endfunction _0x44B5.hedgeAim(_0xFF2D, curPos, _0x3A51)
if not curPos then return _0x3A51, 0 end
local _0xDC19 = curPos - _0xFF2D
if _0xDC19.Magnitude < 0.5 then return _0x3A51, 0 end
local _0x1D30 = _0xDC19.Unit
local _0x5B57 = _0x3A51 - curPos
local _0x361C = _0x1D30 * _0x5B57:Dot(_0x1D30)
local _0xAD9C = _0x5B57 - _0x361C
local _0xD9BA = _0xAD9C.Magnitude
if _0xD9BA < 0.05 then return _0x3A51, 0 end
local _0xA1B3 = math.clamp(tonumber(_0x5B41.silentAimHitHalfWidth) or 1.5, 0.5, 4)local _0x3EA7 = Vector3.new(0, _0xAD9C.Y, 0)
local _0x3CAB = _0xAD9C - _0x3EA7
local _0x6D92 = _0x3CAB.Magnitude
local _0xE1E5 = curPos + _0x361C + _0x3EA7
if _0x6D92 > 0.05 then
_0xE1E5 = _0xE1E5 + _0x3CAB.Unit * (_0x6D92 - math.min(_0x6D92 * 0.5, _0xA1B3 * 0.8))
end
if (_0xE1E5 - _0xFF2D).Magnitude < 1.5 then _0xE1E5 = curPos end
return _0xE1E5, _0xD9BA
endfunction _0x44B5.trySweepAssist(_0x8F16, gunOrigin)
_0x44B5.sweepSkip = nil
if _0x5B41.silentAimSweep == false then _0x44B5.sweepSkip =string.char(116,117,114,110,101,100,32,111,102,102)return nil end
local _0xA41B = _0x8F16 and _0x8F16.Character
local _0x047D = _0xA41B and _0xA41B:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if not _0x047D then _0x44B5.sweepSkip =string.char(110,111,32,116,97,114,103,101,116,32,98,111,100,121)return nil end
local _0xD99B = gunOrigin.Position
local _0x2C8C = math.clamp(tonumber(_0x5B41.silentAimSweepDist) or 15, 5, 500)
if (_0x047D.Position - _0xD99B).Magnitude > _0x2C8C then _0x44B5.sweepSkip =string.char(111,117,116,32,111,102,32,114,97,110,103,101)return nil end
local _0x6045 = _0x44B5.currentTorsoPos(_0x8F16) or _0x047D.Position
local _0xDB0D, _0x3436 = _0x44B5.sweepShot(_0x047D, _0x6045, gunOrigin, true)
local _0x1A68 = _0xDB0D.Position
local _0x3BD5 = false
for _0xB7B4, _0xF69A in ipairs(_0x44B5.shooterOrigins(_0xD99B)) do
if _0xEA7E(_0xF69A, _0x6045, _0xA41B) and _0xEA7E(_0xF69A, _0x1A68, _0xA41B) then
_0x3BD5 = true
break
end
end
if not _0x3BD5 then _0x44B5.sweepSkip =string.char(119,97,108,108,32,98,101,116,119,101,101,110,32,121,111,117,32,97,110,100,32,104,105,109)return nil end
if not _0xEA7E(_0x1A68, _0x3436, _0xA41B) then _0x44B5.sweepSkip =string.char(119,97,108,108,32,97,108,111,110,103,32,116,104,101,32,115,104,111,116,32,112,97,116,104)return nil end
return _0xDB0D, _0x3436
end
function _0x44B5.buildShot(_0x8F16, _0xB000, gameOrigin, modeOverride)
_0x44B5.lastShotTarget = _0x8F16
if _0x8F16 and _0x44B5.useTpShot(_0x8F16, modeOverride) then
local _0x46E5, _0xB409 = _0x44B5.tpShot(_0x8F16, _0xB000)
if _0x46E5 and _0xB409 then
_0x44B5.lastShotInfo = string.format(string.char(84,80,32,115,104,111,116,32,40,111,114,105,103,105,110,32,97,116,32,116,104,101,32,116,97,114,103,101,116,41,44,32,114,116,116,32,37,46,48,102,32,109,115), _0x421E() * 1000)
return _0x46E5, _0xB409
end
end
local _0x8B59 = (typeof(gameOrigin) ==string.char(67,70,114,97,109,101)) and gameOrigin or _0xF933(nil)
if _0x8F16 then
local _0x306D, _0x5DA1, _0x50AC = pcall(_0x44B5.trySweepAssist, _0x8F16, _0x8B59)
if _0x306D and _0x5DA1 and _0x50AC then
_0x44B5.lastShotInfo =string.char(115,119,101,101,112,32,97,115,115,105,115,116,32,124,32).. tostring(_0x44B5.lastShotInfo)
return _0x5DA1, _0x50AC
end
end
if _0x8F16 then
local _0x6045 = _0x44B5.currentTorsoPos(_0x8F16)
if _0x6045 and not _0xEA7E(_0x8B59.Position, _0x6045, _0x8F16.Character) then
local _0xCF9E, _0xF69A = _0x44B5.shooterHasLineOfSight(nil, _0x6045, _0x8F16.Character)
if _0xCF9E and _0xF69A then _0x8B59 = CFrame.lookAt(_0xF69A, _0x6045) end
end
end
local _0xEFB4 = 0
if _0x8F16 then
_0xB000, _0xEFB4 = _0x44B5.hedgeAim(_0x8B59.Position, _0x44B5.currentTorsoPos(_0x8F16), _0xB000)
end
local _0x258C = (_0xB000 - _0x8B59.Position).Magnitude
local _0x9935 =string.char(117,110,107,110,111,119,110)if _0x8F16 and _0x8F16.Character then
_0x9935 = _0xEA7E(_0x8B59.Position, _0xB000, _0x8F16.Character) andstring.char(99,108,101,97,114)orstring.char(66,76,79,67,75,69,68,32,98,121,32,97,32,119,97,108,108)end
if _0x8F16 then _0xB000 = _0x44B5.extendPast(_0x8B59.Position, _0xB000) end
_0x44B5.lastShotInfo = string.format(string.char(112,108,97,105,110,32,115,104,111,116,32,40,115,119,101,101,112,32,115,107,105,112,112,101,100,58,32,37,115,41,44,32,100,105,115,116,97,110,99,101,32,37,46,48,102,32,115,116,117,100,115,44,32,108,105,110,101,32,111,102,32,115,105,103,104,116,32,37,115,44,32,108,97,116,101,114,97,108,32,108,101,97,100,32,37,46,49,102,32,115,116,117,100,115,44,32,114,116,116,32,37,46,48,102,32,109,115),
tostring(_0x44B5.sweepSkip orstring.char(110,47,97)), _0x258C, _0x9935, _0xEFB4, _0x421E() * 1000)
return _0x8B59, _0xB000
end
function _0x44B5.tapWorldPoint(screenPos)
local _0x8C8A = workspace.CurrentCamera
if not _0x8C8A or typeof(screenPos) ~=string.char(86,101,99,116,111,114,50)then return nil end
local _0xA1A6 = _0x8C8A:ViewportPointToRay(screenPos.X, screenPos.Y)
local _0xBBA3 = RaycastParams.new()
_0xBBA3.FilterType = Enum.RaycastFilterType.Exclude
local _0xA41B = _0x526D()
_0xBBA3.FilterDescendantsInstances = _0xA41B and { _0xA41B } or {}
local _0xB49C = workspace:Raycast(_0xA1A6.Origin, _0xA1A6.Direction * 500, _0xBBA3)
return _0xB49C and _0xB49C.Position or (_0xA1A6.Origin + _0xA1A6.Direction * 500)
endfunction _0x44B5.screenCenterWorldPoint()
local _0x8C8A = workspace.CurrentCamera
if not _0x8C8A then return nil end
return _0x44B5.tapWorldPoint(_0x9A63())
end
function _0x44B5.fireGunShot(_0x8F16, _0xB000)
local _0xA41B = _0x526D()
local _0x092E = _0xEF55(string.char(71,117,110)) or (_0xA41B and _0xA41B:FindFirstChild(string.char(71,117,110)))
if not _0x092E then return false,string.char(103,117,110,32,110,111,116,32,102,111,117,110,100)end
if _0x092E.Parent ~= _0xA41B then
local _0x1E8C = os.clock() + 0.5
while _0x092E.Parent ~= _0xA41B and os.clock() < _0x1E8C do task.wait() end
if _0x092E.Parent ~= _0xA41B then return false,string.char(103,117,110,32,100,105,100,32,110,111,116,32,101,113,117,105,112)end
task.wait(0.1)
end
local _0xE751 = _0x092E:FindFirstChild(string.char(72,97,110,100,108,101))
local _0x07A6 = _0xE751 and _0xE751:FindFirstChild(string.char(82,101,108,111,97,100))
if _0x07A6 and _0x07A6:IsA(string.char(83,111,117,110,100)) and _0x07A6.Playing then return false,string.char(103,117,110,32,105,115,32,114,101,108,111,97,100,105,110,103)end
local _0xD045 = _0x08C4(_0x092E)
if not _0xD045 then return false,string.char(115,104,111,111,116,32,114,101,109,111,116,101,32,110,111,116,32,102,111,117,110,100)end
local _0x8B59, _0xD46A = _0x44B5.buildShot(_0x8F16, _0xB000, nil)
local _0x7B68 = CFrame.new(_0xD46A)
if _0xD045:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) then
_0xD045:FireServer(_0x8B59, _0x7B68)
else
_0xD045:InvokeServer(_0x8B59, _0x7B68)
end
_0x44B5.logShotSent()
return true
end
function _0x44B5.looksLikeGunShoot(_0x9B87)
local _0x4B80, _0xA58E = pcall(function()
local _0x896B = string.lower(_0x9B87.Name)
if not (_0x896B:find(string.char(115,104,111,111,116), 1, true) or _0x896B:find(string.char(102,105,114,101), 1, true)) then return false end
if not (_0x9B87:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) or _0x9B87:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110))) then return false end
local _0x092E = _0x9B87:FindFirstAncestor(string.char(71,117,110))
if not _0x092E or not _0x092E:IsA(string.char(84,111,111,108)) then return false end
local _0x04BC = _0x14F3 and _0x14F3:FindFirstChildOfClass(string.char(66,97,99,107,112,97,99,107))
if _0x092E.Parent ~= _0x526D() and not (_0x04BC and _0x092E.Parent == _0x04BC) then return false end
return _0x08C4(_0x092E) == _0x9B87
end)
return _0x4B80 and _0xA58E == true
end
function _0x44B5.logShotNotRedirected(reason)
local _0xF782 = os.clock()
if _0xF782 - (_0x44B5.shotLogAt or 0) < 0.8 then return end
_0x44B5.shotLogAt = _0xF782
_0xDD01(string.char(91,117,100,97,93,32,103,117,110,32,115,104,111,116,32,78,79,84,32,114,101,100,105,114,101,99,116,101,100,58,32).. reason)
end
function _0x44B5.installAimHook()
if _0x1442 then return true end
if not _0xF37D then return false end
if type(getnamecallmethod) ~=string.char(102,117,110,99,116,105,111,110)then
_0x44B5.warnOnce(string.char(110,99),string.char(91,117,100,97,93,32,103,101,116,110,97,109,101,99,97,108,108,109,101,116,104,111,100,32,105,115,32,110,111,116,32,97,118,97,105,108,97,98,108,101,32,105,110,32,116,104,105,115,32,101,120,101,99,117,116,111,114))
return false
end
_0x1442 = true
local _0xE3F7, _0x5C24 = pcall(function()
local _0x2B2B
local _0x412A = (type(setnamecallmethod) ==string.char(102,117,110,99,116,105,111,110)) and setnamecallmethod or nillocal function _0xEC53(self, _0xD9BA, ...)
if _0x412A then
_0x412A(_0xD9BA)
return _0x2B2B(self, ...)
end
return self[_0xD9BA](self, ...)
end
_0x2B2B = _0xF37D(game,string.char(95,95,110,97,109,101,99,97,108,108), _0x9491(function(self, ...)
local _0xD9BA = _0x813E()
if (_0xD9BA ==string.char(70,105,114,101,83,101,114,118,101,114)or _0xD9BA ==string.char(73,110,118,111,107,101,83,101,114,118,101,114)) and _0x26CB() and not _0x7F97() then
local _0x83E2 = _0x44B5.hookRemotes[self]
if not _0x83E2 and (_0xC217.silentAim or _0xC217.bulletTp) and _0x44B5.looksLikeGunShoot(self) then
_0x44B5.hookRemotes[self] =string.char(103,117,110)_0x83E2 =string.char(103,117,110)end
if _0x83E2 then
local _0xE1E5 = _0x44B5.aim
local _0xA5B8 = (os.clock() - _0xE1E5.t) < 0.45
if _0x83E2 ==string.char(103,117,110)then
if _0xC217.silentAim or _0xC217.bulletTp then
_0x44B5.lastShotSeen = os.clock()
local _0x3558 = math.clamp(tonumber(_0x5B41.silentAimHitChance) or 100, 1, 100)
local _0x163A = (_0x3558 >= 100) or (math.random(1, 100) <= _0x3558)
local _0xA3B7, _0x57F1 = nil, nil
if _0x163A then
local _0x0D7D, _0x866F, _0x20EF = pcall(_0x44B5.silentAimTarget)
if _0x0D7D then _0xA3B7, _0x57F1 = _0x866F, _0x20EF end
end
if _0x57F1 then
local _0x3EF0 = ...
local _0x7BF2, _0x8B59, _0xD46A = pcall(_0x44B5.buildShot, _0xA3B7, _0x57F1, _0x3EF0)
if _0x7BF2 and _0x8B59 and _0xD46A then
_0x44B5.logShotSent()
return _0xEC53(self, _0xD9BA, _0x8B59, CFrame.new(_0xD46A))
end
end
_0x44B5.logShotNotRedirected(_0x163A
andstring.char(109,117,114,100,101,114,101,114,32,110,111,116,32,102,111,117,110,100,44,32,110,111,116,32,111,110,32,115,99,114,101,101,110,44,32,111,114,32,112,97,115,116,32,51,48,32,115,116,117,100,115,32,97,110,100,32,111,117,116,115,105,100,101,32,116,104,101,32,70,79,86,32,99,105,114,99,108,101,59,32,115,104,111,116,32,108,101,102,116,32,97,115,32,116,104,101,32,103,97,109,101,32,109,97,100,101,32,105,116)or (string.char(104,105,116,32,99,104,97,110,99,101,32,114,111,108,108,32,102,97,105,108,101,100,32,97,116,32).. tostring(_0x3558) ..string.char(37)))end
elseif _0xC217.knifeAimbot or _0xC217.knifeTp then
local _0x0A60 = table.pack(...)
local _0xCAF5, _0x2B63 = {}, true
for i = 1, _0x0A60.n do
local _0xE2BA = typeof(_0x0A60[i])
_0xCAF5[i] = _0xE2BA
if _0xE2BA ~=string.char(67,70,114,97,109,101)and _0xE2BA ~=string.char(86,101,99,116,111,114,51)then _0x2B63 = false end
end
if (_0x83E2 ==string.char(107,110,105,102,101)or _0x83E2 ==string.char(107,110,105,102,101,65,110,121)) and _0x2B63 and _0x0A60.n > 0 then
_0x44B5.knifeShape = _0xCAF5
_0x44B5.learnedKnifeRemote = self
end
if _0xA5B8 and _0xE1E5.knifeTarget then
_0x44B5.lastThrowAt, _0x44B5.lastThrowTarget = os.clock(), _0xE1E5.knifeTarget
if _0xC217.knifeTp then
local _0x3EA1 = _0xE1E5.knifeTarget
task.delay(0.02, function() pcall(_0x44B5.guaranteeKnifeHit, _0x3EA1, nil) end)
task.delay(0.08, function() pcall(_0x44B5.guaranteeKnifeHit, _0x3EA1, nil) end)
task.delay(0.15, function() pcall(_0x44B5.guaranteeKnifeHit, _0x3EA1, nil) end)
end
end
if _0xA5B8 and _0xE1E5.knifePos and _0xE1E5.hrpPos then
local _0x388E, _0x4F0B = _0xE1E5.hrpPos, _0xE1E5.knifePos
local _0x4F65 = (_0xC217.knifeAimbot and _0x5B41.knifeOriginAlign == true) or _0xC217.knifeTp
local _0xC10C, _0xD9D1, _0x6374 = 0, 0, -1
local _0x42A9 = false
for i = 1, _0x0A60.n do
local _0x15D0 = _0x0A60[i]
if _0xCAF5[i] ==string.char(86,101,99,116,111,114,51)then
if _0x15D0.Magnitude > 0.92 and _0x15D0.Magnitude < 1.08 then
_0xC10C = i
else
local _0x7B1B = (_0x15D0 - _0x388E).Magnitude
if _0x7B1B > _0x6374 then _0x6374, _0xD9D1 = _0x7B1B, i end
end
elseif _0xCAF5[i] ==string.char(67,70,114,97,109,101)then
local _0x7B1B = (_0x15D0.Position - _0x388E).Magnitude
if _0x7B1B <= 8 then
local _0x46E5 = _0x15D0.Position
if _0x4F65 then
local _0x83F2 = _0x4F0B - _0x46E5
if _0x83F2.Magnitude > _0x44B5.KNIFE_SNAP + 0.5 then
_0x46E5 = _0x4F0B - _0x83F2.Unit * _0x44B5.KNIFE_SNAP
end
end
if (_0x4F0B - _0x46E5).Magnitude > 0.05 then
_0x0A60[i] = CFrame.lookAt(_0x46E5, _0x4F0B)
_0x42A9 = true
end
elseif _0x7B1B > _0x6374 then
_0x6374, _0xD9D1 = _0x7B1B, i
end
end
end
local _0x85DE = _0x4F0B - _0x388E
if _0xC10C > 0 and _0x85DE.Magnitude > 0.05 then
_0x0A60[_0xC10C] = _0x85DE.Unit
_0x42A9 = true
end
if _0xD9D1 > 0 then
local _0x6C33 = (_0x85DE.Magnitude > 0.05) and _0x85DE.Unit or Vector3.new(0, 0, -1)
_0x0A60[_0xD9D1] = (_0xCAF5[_0xD9D1] ==string.char(67,70,114,97,109,101)) and CFrame.lookAt(_0x4F0B, _0x4F0B + _0x6C33) or _0x4F0B
_0x42A9 = true
end
if _0x42A9 then
return _0xEC53(self, _0xD9BA, table.unpack(_0x0A60, 1, _0x0A60.n))
end
end
end
end
return _0xEC53(self, _0xD9BA, ...)
end
return _0x2B2B(self, ...)
end))
end)
if not _0xE3F7 then
_0x1442 = false
_0xDD01(string.char(91,117,100,97,93,32,97,105,109,32,104,111,111,107,32,102,97,105,108,101,100,58,32).. tostring(_0x5C24))
return false
end
return true
endfunction _0x44B5.isDetachedProjectile(_0x9A43)
if not _0x9A43 or not _0x9A43.Parent then return false end
local _0xDA3C = _0x526D()
local _0x4B80, _0xE220 = pcall(function() return _0x9A43:GetConnectedParts(true) end)
if not _0x4B80 or type(_0xE220) ~=string.char(116,97,98,108,101)then return false end
table.insert(_0xE220, _0x9A43)
for _0xB7B4, _0xF69A in ipairs(_0xE220) do
if _0xDA3C and _0xF69A:IsDescendantOf(_0xDA3C) then return false end
local _0x37E3 = _0xF69A:FindFirstAncestorOfClass(string.char(77,111,100,101,108))
if _0x37E3 and _0x37E3:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100)) then return false end
end
return true
endfunction _0x44B5.softenProjectile(_0x3DBC)
local _0x318A = {}
if _0x3DBC:IsA(string.char(66,97,115,101,80,97,114,116)) then table.insert(_0x318A, _0x3DBC) end
for _0xB7B4, _0x7B1B in ipairs(_0x3DBC:GetDescendants()) do
if _0x7B1B:IsA(string.char(66,97,115,101,80,97,114,116)) then table.insert(_0x318A, _0x7B1B) end
end
for _0xB7B4, _0xF69A in ipairs(_0x318A) do
pcall(function() _0xF69A.CanCollide = false end)
end
endfunction _0x44B5.homeKnifeProjectile(_0x9A43, _0x0CA8)
local _0x1E8C = os.clock() + 2.4
local _0x2A1C, _0xB0A9 = 0, 0
local _0x439E = _0x526D() and _0x526D():FindFirstChild(string.char(75,110,105,102,101))
local _0x77C3 = _0x44B5.findKnifeDamageRemote(_0x439E)
while _0x9A43 and _0x9A43.Parent and os.clock() < _0x1E8C and _0x26CB() and _0xC217.knifeTp and _0xB0A9 < 30 do
if not _0x44B5.isDetachedProjectile(_0x9A43) then break end
local _0x4764 = _0x0CA8.Character
local _0x047D = _0x4764 and _0x4764:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0xF02E = _0x4764 and (_0x4764:FindFirstChild(string.char(85,112,112,101,114,84,111,114,115,111)) or _0x4764:FindFirstChild(string.char(84,111,114,115,111)) or _0x047D)
local _0x5BC5 = _0x4764 and _0x4764:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if not _0x047D or not _0x5BC5 or _0x5BC5.Health <= 0 then break end
local _0x4DEF = _0xF02E.Position + Vector3.new(0, 0.2, 0)
local _0x83F2 = _0x4DEF - _0x9A43.Position
if not _0x9A43.Anchored then
pcall(function()
_0x9A43.CFrame = CFrame.new(_0x4DEF)
_0x9A43.AssemblyLinearVelocity = (_0x83F2.Magnitude > 0.1 and _0x83F2.Unit or Vector3.new(0, -1, 0)) * 140
end)
end
if os.clock() - _0x2A1C > 0.03 then
_0x2A1C = os.clock()
_0xB0A9 = _0xB0A9 + 1
if _0x77C3 and _0x77C3:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) then
pcall(function() _0x77C3:FireServer(_0xF02E) end)
pcall(function() _0x77C3:FireServer(_0x047D) end)
end
if _0x7B94 then
pcall(function()
_0x7B94(_0x9A43, _0xF02E, 0)
_0x7B94(_0x9A43, _0xF02E, 1)
_0x7B94(_0x9A43, _0x047D, 0)
_0x7B94(_0x9A43, _0x047D, 1)
end)
end
end
_0x330D.Heartbeat:Wait()
end
end
function _0x44B5.steerKnifeProjectile(_0xEBFC, _0x0CA8)
local _0x1E8C = os.clock() + 1.6
local _0x3A9F = _0xEBFC.Position
while _0xEBFC and _0xEBFC.Parent and os.clock() < _0x1E8C and _0x26CB() and _0xC217.knifeAimbot do
if not _0x44B5.isDetachedProjectile(_0xEBFC) then break end
local _0x4764 = _0x0CA8.Character
local _0x047D = _0x4764 and _0x4764:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0xF02E = _0x4764 and (_0x4764:FindFirstChild(string.char(85,112,112,101,114,84,111,114,115,111)) or _0x4764:FindFirstChild(string.char(84,111,114,115,111)) or _0x047D)
local _0x5BC5 = _0x4764 and _0x4764:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if not _0xF02E or not _0x5BC5 or _0x5BC5.Health <= 0 then break end
local _0x5C51 = _0xF02E.Position + Vector3.new(0, 0.25, 0)
local _0x3BD2 = _0xEBFC.Positionlocal _0x07A1 = _0x3BD2 - _0x3A9F
local _0x835F = (_0x07A1.Magnitude > 0.01) and math.clamp((_0x5C51 - _0x3A9F):Dot(_0x07A1) / _0x07A1:Dot(_0x07A1), 0, 1) or 1
if (_0x3A9F + _0x07A1 * _0x835F - _0x5C51).Magnitude <= _0x44B5.KNIFE_HIT_RADIUS then
local _0xDC97 = _0x1DA7()
if not _0x5B41.knifeWallCheck or (_0xDC97 and _0xEA7E(_0xDC97.Position, _0x5C51, _0x4764)) then
_0x44B5.guaranteeKnifeHit(_0x0CA8, nil)
end
break
end
_0x3A9F = _0x3BD2
if not _0xEBFC.Anchored then
local _0x83F2 = _0x5C51 - _0x3BD2
local _0x672C = math.max(_0xEBFC.AssemblyLinearVelocity.Magnitude, _0x44B5.getKnifeSpeed())
if _0x83F2.Magnitude > 0.05 then _0xEBFC.AssemblyLinearVelocity = _0x83F2.Unit * _0x672C end
end
_0x330D.Heartbeat:Wait()
end
end
function _0x44B5.handleThrownKnife(_0x3DBC, _0x0CA8, blatant)
local _0x9A43, _0x5140 = nil, os.clock()
repeat
if _0x3DBC:IsA(string.char(66,97,115,101,80,97,114,116)) then _0x9A43 = _0x3DBC else _0x9A43 = _0x3DBC:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116), true) end
if not _0x9A43 then _0x330D.Heartbeat:Wait() end
until _0x9A43 or not _0x3DBC.Parent or os.clock() - _0x5140 > 0.4
if not _0x9A43 or not _0x9A43.Parent then return endlocal _0xB6B5 = os.clock()
while not _0x44B5.isDetachedProjectile(_0x9A43) do
if not _0x9A43.Parent or os.clock() - _0xB6B5 > 0.35 then
_0x44B5.warnOnce(string.char(107,110,105,102,101,65,116,116,97,99,104,101,100),string.char(91,117,100,97,93,32,116,104,114,111,119,110,32,107,110,105,102,101,32,115,116,97,121,101,100,32,97,116,116,97,99,104,101,100,32,116,111,32,97,32,99,104,97,114,97,99,116,101,114,59,32,115,116,101,101,114,105,110,103,32,115,107,105,112,112,101,100,32,115,111,32,121,111,117,114,32,99,104,97,114,97,99,116,101,114,32,105,115,32,110,111,116,32,109,111,118,101,100))
return
end
_0x330D.Heartbeat:Wait()
end
_0x44B5.softenProjectile(_0x3DBC)
local _0xEBFC = _0x9A43.AssemblyRootPart or _0x9A43
if not blatant thendo
local _0x6A1F, _0x8600 = _0xEBFC.Position, os.clock()
task.wait(0.05)
if not _0xEBFC.Parent then return end
local _0x9B49 = (_0xEBFC.Position - _0x6A1F).Magnitude / math.max(os.clock() - _0x8600, 0.01)
if _0x9B49 > 25 and _0x9B49 < 600 then
local _0xD717 = (_0x44B5.learnedKnifeSpeed == nil)
_0x44B5.learnedKnifeSpeed = _0x9B49
if _0xD717 then _0xCB0E(string.format(string.char(91,117,100,97,93,32,107,110,105,102,101,32,115,112,101,101,100,32,109,101,97,115,117,114,101,100,58,32,37,46,48,102,32,115,116,117,100,115,47,115), _0x9B49)) end
end
end
_0x44B5.steerKnifeProjectile(_0xEBFC, _0x0CA8)
else
_0x44B5.homeKnifeProjectile(_0xEBFC, _0x0CA8)
end
end
_0x44B5.projHandled = setmetatable({}, { __mode =string.char(107)})
_0x44B5.track(workspace.DescendantAdded:Connect(function(_0x7B1B)
if not (_0xC217.knifeAimbot or _0xC217.knifeTp) then return end
local _0xD46A = _0x44B5.lastThrowTarget
if not _0xD46A or os.clock() - (_0x44B5.lastThrowAt or 0) > 1.5 then return end
local _0x3DBC = _0x7B1B
while _0x3DBC.Parent and _0x3DBC.Parent ~= workspace do _0x3DBC = _0x3DBC.Parent end
if _0x3DBC.Parent ~= workspace or _0x44B5.projHandled[_0x3DBC] then return end
local _0x013D = string.lower(_0x3DBC.Name)
if not (_0x013D:find(string.char(107,110,105,102,101), 1, true) or _0x013D:find(string.char(98,108,97,100,101), 1, true) or _0x013D:find(string.char(104,97,110,100,108,101), 1, true)) then return end
if _0x41E6:GetPlayerFromCharacter(_0x3DBC) then return end
_0x44B5.projHandled[_0x3DBC] = true
task.spawn(_0x44B5.handleThrownKnife, _0x3DBC, _0xD46A, _0xC217.knifeTp == true)
end))_0x44B5.track(_0x330D.Heartbeat:Connect(function()
if not _0x26CB() then return end
local _0xE1E5 = _0x44B5.aim
if not _0xC217.silentAim and not _0xC217.bulletTp and not _0xC217.knifeAimbot and not _0xC217.knifeTp then
_0xE1E5.gunPos, _0xE1E5.gunOrigin, _0xE1E5.knifePos, _0xE1E5.knifeTarget = nil, nil, nil, nil
return
end
local _0xF782 = os.clock()
if _0xF782 - (_0x44B5.remoteScanAt or 0) > 0.35 then
_0x44B5.remoteScanAt = _0xF782
pcall(_0x44B5.refreshHookRemotes)
pcall(_0x44B5.bindGunActivated)
end
_0xE1E5.t = _0xF782
_0xE1E5.gunPos, _0xE1E5.gunOrigin, _0xE1E5.knifePos, _0xE1E5.knifeTarget = nil, nil, nil, nil
if _0xC217.knifeAimbot or _0xC217.knifeTp then
local _0x1DC9, _0x0CA8, _0x3BD2 = pcall(_0xC217.knifeTp and _0x44B5.getKnifeTpTarget or _0x44B5.getKnifeAimTarget)
if _0x1DC9 and _0x0CA8 and _0x3BD2 then
_0xE1E5.knifePos = _0x3BD2
_0xE1E5.knifeTarget = _0x0CA8
end
local _0x3A75 = _0x1DA7()
_0xE1E5.hrpPos = _0x3A75 and _0x3A75.Position or nil
end
end))_0x44B5.gunActivatedBound = setmetatable({}, { __mode =string.char(107)})_0x44B5.BIG_GUI_FRACTION = 0.35
function _0x44B5.bigGuiArea()
local _0x8C8A = workspace.CurrentCamera
local _0xB2EA = _0x8C8A and _0x8C8A.ViewportSize or Vector2.new(1280, 720)
return _0xB2EA.X * _0xB2EA.Y * _0x44B5.BIG_GUI_FRACTION
endfunction _0x44B5.tapOnButton(_0x3BD2)
local _0x89B8 = _0x14F3 and _0x14F3:FindFirstChildOfClass(string.char(80,108,97,121,101,114,71,117,105))
if not _0x89B8 or typeof(_0x3BD2) ~=string.char(86,101,99,116,111,114,50)then return false end
local _0xDF20 = _0x44B5.bigGuiArea()
for _0xB7B4, _0x9961 in ipairs(_0x89B8:GetGuiObjectsAtPosition(_0x3BD2.X, _0x3BD2.Y)) do
if _0x9961:IsA(string.char(71,117,105,66,117,116,116,111,110)) and _0x44B5.isEffectivelyVisible(_0x9961) then
local _0x835F = _0x9961.AbsoluteSize
if _0x835F.X * _0x835F.Y < _0xDF20 then return true end
end
end
return false
endfunction _0x44B5.tapSunkByCatcher(_0x3BD2)
local _0x89B8 = _0x14F3 and _0x14F3:FindFirstChildOfClass(string.char(80,108,97,121,101,114,71,117,105))
if not _0x89B8 or typeof(_0x3BD2) ~=string.char(86,101,99,116,111,114,50)then return false end
local _0xDF20 = _0x44B5.bigGuiArea()
local _0x92F4 = false
for _0xB7B4, _0x9961 in ipairs(_0x89B8:GetGuiObjectsAtPosition(_0x3BD2.X, _0x3BD2.Y)) do
local _0x9F06 = _0x9961:FindFirstAncestorOfClass(string.char(83,99,114,101,101,110,71,117,105))
if _0x9F06 and _0x44B5.isOwnGuiName(_0x9F06.Name) then return false end
if (_0x9961:IsA(string.char(71,117,105,66,117,116,116,111,110)) or _0x9961.Active) and _0x44B5.isEffectivelyVisible(_0x9961) then
local _0x835F = _0x9961.AbsoluteSize
if _0x835F.X * _0x835F.Y < _0xDF20 then return false end
_0x92F4 = true
end
end
return _0x92F4
endfunction _0x44B5.tapLog(msg)
if not (_0xC217.silentAim or _0xC217.bulletTp) then return end
local _0xF782 = os.clock()
if _0xF782 - (_0x44B5.tapLogAt or 0) < 0.5 then return end
_0x44B5.tapLogAt = _0xF782
_0xDD01(string.char(91,117,100,97,93,32,116,97,112,58,32).. tostring(msg))
end
function _0x44B5.onShootTap()
if not _0x26CB() or (not _0xC217.silentAim and not _0xC217.bulletTp) then return end
if not _0x5B41.silentAimTapShoot and not _0xC217.bulletTp then
_0x44B5.tapLog(string.char(105,103,110,111,114,101,100,44,32,83,105,108,101,110,116,32,65,105,109,32,84,97,112,32,84,111,32,83,104,111,111,116,32,105,115,32,116,117,114,110,101,100,32,111,102,102,32,105,110,32,116,104,101,32,109,101,110,117))
return
end
local _0xA41B = _0x526D()if not (_0xA41B and _0xA41B:FindFirstChild(string.char(71,117,110))) then
_0x44B5.tapLog(string.char(105,103,110,111,114,101,100,44,32,116,104,101,32,103,117,110,32,105,115,32,110,111,116,32,105,110,32,121,111,117,114,32,104,97,110,100))
return
end
if _0x44B5.tapOnButton(_0x44B5.lastTapPos) then
_0x44B5.tapLog(string.char(105,103,110,111,114,101,100,44,32,105,116,32,108,97,110,100,101,100,32,111,110,32,97,32,115,109,97,108,108,32,118,105,115,105,98,108,101,32,71,85,73,32,98,117,116,116,111,110))
return
end
local _0x8FB4 = os.clock()
if _0x8FB4 - (_0x44B5.lastTapAt or 0) < 0.15 then return end
_0x44B5.lastTapAt = _0x8FB4
local _0x2F43 = _0x44B5.lastTapPos
task.delay(0.1, function()
if not _0x26CB() or (not _0xC217.silentAim and not _0xC217.bulletTp) then return end
if _0x44B5.lastShotSeen >= _0x8FB4 then return end
local _0x8F16, _0xB000 = _0x44B5.silentAimTarget()
if not _0xB000 then
_0x8F16 = nil
_0xB000 = _0x44B5.screenCenterWorldPoint()
end
if not _0xB000 then
_0x44B5.tapLog(string.char(110,111,32,99,97,109,101,114,97,32,111,114,32,110,111,32,112,111,105,110,116,32,117,110,100,101,114,32,116,104,101,32,115,99,114,101,101,110,32,99,101,110,116,101,114))
return
end
local _0xC740, _0x14CE, _0x43DA = pcall(_0x44B5.fireGunShot, _0x8F16, _0xB000)
if not _0xC740 then
_0x44B5.tapLog(string.char(115,104,111,116,32,102,97,105,108,101,100,58,32).. tostring(_0x14CE))
elseif not _0x14CE then
_0x44B5.tapLog(string.char(115,104,111,116,32,110,111,116,32,115,101,110,116,58,32).. tostring(_0x43DA))
else
_0x44B5.tapLog(string.char(116,104,101,32,103,97,109,101,32,115,101,110,116,32,110,111,32,115,104,111,116,44,32,102,105,114,101,100,32,111,110,101,32,97,116,32).. (_0x8F16 andstring.char(116,104,101,32,109,117,114,100,101,114,101,114)orstring.char(116,104,101,32,115,99,114,101,101,110,32,99,101,110,116,101,114)))
end
end)
end
function _0x44B5.bindGunActivated()
local function _0xC965(_0xEBFC)
local _0x092E = _0xEBFC and _0xEBFC:FindFirstChild(string.char(71,117,110))
if _0x092E and _0x092E:IsA(string.char(84,111,111,108)) and not _0x44B5.gunActivatedBound[_0x092E] then
_0x44B5.gunActivatedBound[_0x092E] = true
_0x44B5.track(_0x092E.Activated:Connect(function() _0x44B5.onShootTap() end))
end
end
_0xC965(_0x526D())
_0xC965(_0x14F3 and _0x14F3:FindFirstChildOfClass(string.char(66,97,99,107,112,97,99,107)))
end
_0x44B5.track(_0xD581.TouchTap:Connect(function(positions, processed)
if positions and positions[1] then _0x44B5.lastTapPos = positions[1] end
if not processed then
_0x44B5.onShootTap()
elseif _0x44B5.tapSunkByCatcher(_0x44B5.lastTapPos) then
_0x44B5.onShootTap()
else
_0x44B5.tapLog(string.char(105,103,110,111,114,101,100,44,32,116,104,101,32,101,110,103,105,110,101,32,115,97,121,115,32,97,32,71,85,73,32,116,111,111,107,32,105,116))
end
end))_0x44B5.TAP_MAX_TIME, _0x44B5.TAP_MAX_MOVE = 0.45, 35
_0x44B5.touchDown = setmetatable({}, { __mode =string.char(107)})
_0x44B5.track(_0xD581.InputBegan:Connect(function(input, processed)
local _0x4A58 = input.UserInputType
if _0x4A58 == Enum.UserInputType.Touch or _0x4A58 == Enum.UserInputType.MouseButton1 then
_0x44B5.lastTapPos = Vector2.new(input.Position.X, input.Position.Y)
end
if _0x4A58 == Enum.UserInputType.Touch then
_0x44B5.touchDown[input] = { _0xB409 = os.clock(), _0x3BD2 = Vector2.new(input.Position.X, input.Position.Y), processed = processed }
end
if not processed and _0x4A58 == Enum.UserInputType.MouseButton1 then
_0x44B5.onShootTap()
end
end))
_0x44B5.track(_0xD581.InputEnded:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.Touch then return end
local _0xDF70 = _0x44B5.touchDown[input]
if not _0xDF70 then return end
_0x44B5.touchDown[input] = nil
if not (_0xC217.silentAim or _0xC217.bulletTp) then return end
local _0x684A = (Vector2.new(input.Position.X, input.Position.Y) - _0xDF70.pos).Magnitude
if os.clock() - _0xDF70.t > _0x44B5.TAP_MAX_TIME or _0x684A > _0x44B5.TAP_MAX_MOVE then return end
_0x44B5.lastTapPos = _0xDF70.pos
if not _0xDF70.processed or _0x44B5.tapSunkByCatcher(_0xDF70.pos) then
_0x44B5.onShootTap()
end
end))function _0x44B5.blatantShootMurderer()
local _0xA41B = _0x526D()
if not _0xA41B then return false end
local _0x092E = _0xEF55(string.char(71,117,110)) or _0xA41B:FindFirstChild(string.char(71,117,110))
if not _0x092E then return false end
local _0xCB22 = _0x44B5.getMurdererPlayer()
if not _0xCB22 or not _0x949C(_0xCB22, _0x8FDE) then return false end
local _0x655A = _0xCB22.Character
local _0xCA41 = _0x655A and _0x655A:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0x88D1 = _0x655A and _0x655A:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if not _0xCA41 or not _0x88D1 then return false end
local _0xE751 = _0x092E:FindFirstChild(string.char(72,97,110,100,108,101))
local _0x07A6 = _0xE751 and _0xE751:FindFirstChild(string.char(82,101,108,111,97,100))
if _0x07A6 and _0x07A6:IsA(string.char(83,111,117,110,100)) and _0x07A6.Playing then return false end
local _0xD045 = _0x08C4(_0x092E)
if not _0xD045 then return false end
local _0x3A51 = _0xB301(_0xCB22, _0x5B41.silentAimLead, true) or _0xCA41.Position
local _0xF1F1 = _0xCA41:FindFirstChild(string.char(82,111,111,116,65,116,116,97,99,104,109,101,110,116))
local _0x9221 = _0xF1F1 and (_0xF1F1.WorldCFrame * CFrame.new(0, 1.5, 0)) or (_0xCA41.CFrame * CFrame.new(0, 1.5, 0))
if _0xD045:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) then
_0xD045:FireServer(_0x9221, CFrame.new(_0x3A51))
elseif _0xD045:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110)) then
task.spawn(function() pcall(function() _0xD045:InvokeServer(_0x9221, CFrame.new(_0x3A51)) end) end)
end
return true
end_0x44B5.track(_0x330D.Heartbeat:Connect(function()
if not _0x26CB() or not _0xC217.faceThreat then return end
local _0xA41B = _0x526D()
local _0xDC97 = _0x1DA7()
if not _0xA41B or not _0xDC97 then return end
pcall(function()
local _0xFB1B = (_0xFA98 and _0xFA98 ~= _0x14F3.Name and _0x41E6:FindFirstChild(_0xFA98))
or _0x1BB8(false, 0.1, false)
local _0x047D = _0xFB1B and _0xFB1B.Character and _0xFB1B.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0x047D then
local _0x8837 = Vector3.new(_0x047D.Position.X, _0xDC97.Position.Y, _0x047D.Position.Z)
_0xDC97.CFrame = CFrame.lookAt(_0xDC97.Position, _0x8837)
end
end)
end))local _0x405A = {}
local _0x6ED4 = {}
local function _0x584E(enable)
local _0xA41B = _0x526D()
if not _0xA41B then return end
if enable then
for _0xB7B4, _0x26C2 in ipairs({string.char(82,105,103,104,116,76,111,119,101,114,76,101,103),string.char(82,105,103,104,116,70,111,111,116),string.char(82,105,103,104,116,32,76,101,103)}) do
local _0xF69A = _0xA41B:FindFirstChild(_0x26C2)
if _0xF69A and _0xF69A:IsA(string.char(66,97,115,101,80,97,114,116)) and not _0x405A[_0xF69A] then
_0x405A[_0xF69A] = { _0xB409 = _0xF69A.Transparency, _0x096E = _0xF69A.Name }
_0xF69A.Transparency = 1
for _0xB7B4, child in ipairs(_0xF69A:GetChildren()) do
if child:IsA(string.char(68,101,99,97,108)) or child:IsA(string.char(83,112,101,99,105,97,108,77,101,115,104)) then
child:SetAttribute(string.char(95,85,100,97,72,105,100,100,101,110), true)
child.Transparency = (child:IsA(string.char(68,101,99,97,108))) and 1 or child.Transparency
end
end
end
end
else
for _0xF69A, _0xD89A in pairs(_0x405A) do
if _0xF69A and _0xF69A.Parent then
_0xF69A.Transparency = _0xD89A.t or 0
end
end
table.clear(_0x405A)
end
end
local function _0x0339(enable)
local _0xA41B = _0x526D()
if not _0xA41B then return end
local _0x5C0F = _0xA41B:FindFirstChild(string.char(72,101,97,100))
if not _0x5C0F or not _0x5C0F:IsA(string.char(66,97,115,101,80,97,114,116)) then return end
if enable then
if not _0x6ED4[_0x5C0F] then
_0x6ED4[_0x5C0F] = _0x5C0F.Transparency
end
_0x5C0F.Transparency = 1
for _0xB7B4, child in ipairs(_0x5C0F:GetDescendants()) do
if child:IsA(string.char(68,101,99,97,108)) then
child.Transparency = 1
elseif child:IsA(string.char(83,112,101,99,105,97,108,77,101,115,104)) then
child.Scale = Vector3.zero
end
end
else
if _0x6ED4[_0x5C0F] ~= nil then
_0x5C0F.Transparency = _0x6ED4[_0x5C0F]
_0x6ED4[_0x5C0F] = nil
end
for _0xB7B4, child in ipairs(_0x5C0F:GetDescendants()) do
if child:IsA(string.char(68,101,99,97,108)) then
child.Transparency = 0
elseif child:IsA(string.char(83,112,101,99,105,97,108,77,101,115,104)) then
child.Scale = Vector3.one
end
end
end
end
local function _0x442A(toyName)
pcall(function()
local _0x04BC = _0x14F3 and _0x14F3:FindFirstChildOfClass(string.char(66,97,99,107,112,97,99,107))
local _0xA41B = _0x526D()
local _0xDCDD = _0x5DFE()
local _0xCD38 = (_0xA41B and _0xA41B:FindFirstChild(toyName)) or (_0x04BC and _0x04BC:FindFirstChild(toyName))
if _0xCD38 and _0xCD38:IsA(string.char(84,111,111,108)) and _0xDCDD then
_0xDCDD:EquipTool(_0xCD38)
task.wait(0.05)
_0xCD38:Activate()
return
end
for _0xB7B4, _0x9B87 in ipairs(_0xCC33:GetDescendants()) do
if _0x9B87:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) then
local _0x896B = string.lower(_0x9B87.Name)
if _0x896B:find(string.char(116,111,121)) or _0x896B:find(string.char(98,111,109,98)) or _0x896B:find(string.char(115,110,111,119,98,97,108,108)) or _0x896B:find(string.char(115,112,114,97,121)) then
pcall(function() _0x9B87:FireServer(toyName) end)
end
end
end
end)
endlocal function _0x61EF(roleName)
local _0x986D = _0x4543()
local _0x1EA8 = _0x986D:FindFirstChild(string.char(95,82,111,108,101,78,111,116,105,102))
if _0x1EA8 then _0x1EA8:Destroy() end
local _0x9F06 = Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_0x9F06.Name =string.char(95,82,111,108,101,78,111,116,105,102)_0x9F06.ResetOnSpawn = false
_0x9F06.IgnoreGuiInset = true
_0x9F06.DisplayOrder = 150
_0x9F06.Parent = _0x986D
local _0x9776, _0x89DC =string.char(89,79,85,32,65,82,69,32,73,78,78,79,67,69,78,84), Color3.fromRGB(76, 215, 134)
if roleName ==string.char(77,117,114,100,101,114,101,114)then
_0x9776, _0x89DC =string.char(89,79,85,32,65,82,69,32,84,72,69,32,77,85,82,68,69,82,69,82), Color3.fromRGB(255, 65, 65)
elseif roleName ==string.char(83,104,101,114,105,102,102)or roleName ==string.char(72,101,114,111)then
_0x9776, _0x89DC =string.char(89,79,85,32,65,82,69,32,84,72,69,32,83,72,69,82,73,70,70), Color3.fromRGB(75, 145, 255)
end
local _0xED3B = Instance.new(string.char(70,114,97,109,101))
_0xED3B.Size = UDim2.fromOffset(300, 52)
_0xED3B.Position = UDim2.new(0.5, 0, 0, 68)
_0xED3B.AnchorPoint = Vector2.new(0.5, 0)
_0xED3B.BackgroundColor3 = Color3.fromRGB(14, 17, 25)
_0xED3B.BorderSizePixel = 0
_0xED3B.Parent = _0x9F06
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xED3B).CornerRadius = UDim.new(0, 10)
local _0x50AC = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0x50AC.Color = _0x89DC
_0x50AC.Thickness = 1.4
_0x50AC.Parent = _0xED3B
local _0x194E = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x194E.Size = UDim2.new(1, -16, 1, 0)
_0x194E.Position = UDim2.fromOffset(8, 0)
_0x194E.BackgroundTransparency = 1
_0x194E.Text = _0x9776
_0x194E.TextColor3 = _0x89DC
_0x194E.TextSize = 16
_0x194E.Font = Enum.Font.GothamBold
_0x194E.Parent = _0xED3B
task.delay(3, function()
if _0x9F06 and _0x9F06.Parent then _0x9F06:Destroy() end
end)
end
local _0xDC30 = nil
local function _0x3CDC(emoteName)
local _0x26C2 = tostring(emoteName orstring.char(100,97,98))
local _0xEF5D = false
pcall(function()
local _0x220C = _0xCC33:FindFirstChild(string.char(82,101,109,111,116,101,115))
local _0x4B5B = _0x220C and _0x220C:FindFirstChild(string.char(77,105,115,99))
local _0x2E78 = _0x4B5B and _0x4B5B:FindFirstChild(string.char(80,108,97,121,69,109,111,116,101))
if _0x2E78 and _0x2E78:IsA(string.char(66,105,110,100,97,98,108,101,69,118,101,110,116)) then
_0x2E78:Fire(_0x26C2)
_0xEF5D = true
elseif _0x2E78 and _0x2E78:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) then
_0x2E78:FireServer(_0x26C2)
_0xEF5D = true
end
end)
if _0xEF5D then return end
pcall(function()
if not _0xDC30 or not _0xDC30.Parent then
for _0xB7B4, _0x15D0 in ipairs(_0xCC33:GetDescendants()) do
if _0x15D0:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) and string.find(string.lower(tostring(_0x15D0.Name)),string.char(101,109,111,116,101)) then
_0xDC30 = _0x15D0
break
end
end
end
if _0xDC30 then
local _0x4B80 = pcall(function() _0xDC30:FireServer(_0x26C2) end)
if not _0x4B80 then pcall(function() _0xDC30:FireServer({ EmoteName = _0x26C2 }) end) end
end
end)
end
local _0x883B = nil
local function _0x5029()
if not _0x14F3 then return nil end
local _0xB88E = workspace:FindFirstChild(string.char(80,101,116,67,111,110,116,97,105,110,101,114))
if _0xB88E then
local _0xECAE = _0xB88E:FindFirstChild(string.char(82,67,67,97,114,115))
if _0xECAE then
local _0xDB88 = _0xECAE:FindFirstChild(_0x14F3.Name) or _0xECAE:FindFirstChild(_0x14F3.Name ..string.char(39,115,32,82,67,67,97,114))
if _0xDB88 then return _0xDB88 end
for _0xB7B4, _0x9961 in ipairs(_0xECAE:GetChildren()) do
if _0x9961:IsA(string.char(77,111,100,101,108)) or _0x9961:IsA(string.char(66,97,115,101,80,97,114,116)) then return _0x9961 end
end
end
end
for _0xB7B4, _0x9961 in ipairs(workspace:GetDescendants()) do
if _0x9961:IsA(string.char(77,111,100,101,108)) and string.find(string.lower(tostring(_0x9961.Name)),string.char(114,99,99,97,114), 1, true) then
return _0x9961
end
end
return nil
end
local function _0xE7EC()
if _0x883B then _0x883B:Disconnect() _0x883B = nil end
local _0x3A49 = _0x5029()
if not _0x3A49 then return false end
local _0xDCDD = _0x5DFE()
local _0x06B2 = _0x3A49:IsA(string.char(66,97,115,101,80,97,114,116)) and _0x3A49 or _0x3A49:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116), true)
if not _0xDCDD or not _0x06B2 then return false end
_0xDCDD.Sit = true
_0x883B = _0x330D.Heartbeat:Connect(function()
if not _0x26CB() or not _0xC217.rcActive or not _0x06B2 or not _0x06B2.Parent then
if _0x883B then _0x883B:Disconnect() _0x883B = nil end
return
end
pcall(function()
local _0xA1B3 = _0x1DA7()
if _0xA1B3 then
_0xA1B3.CFrame = _0x06B2.CFrame * CFrame.new(0, 2.2, 0)
_0xA1B3.AssemblyLinearVelocity = _0x06B2.AssemblyLinearVelocity
end
end)
end)
return true
end
local function _0x84BB()
if _0x883B then _0x883B:Disconnect() _0x883B = nil end
local _0xDCDD = _0x5DFE()
if _0xDCDD then
_0xDCDD.Sit = false
pcall(function() _0xDCDD:ChangeState(Enum.HumanoidStateType.GettingUp) end)
end
end
local function _0x1C2A()
for _0xB7B4, _0x9961 in ipairs(workspace:GetDescendants()) do
if _0x9961:IsA(string.char(66,97,115,101,80,97,114,116)) then
local _0xF5E6 = string.lower(tostring(_0x9961.Name))
if _0xF5E6 ==string.char(102,97,107,101,98,111,109,98)or _0xF5E6 ==string.char(112,114,97,110,107,98,111,109,98)or _0xF5E6:find(string.char(98,111,109,98), 1, true) then
local _0xE3B9 = false
for _0xB7B4, _0x8F16 in ipairs(_0x41E6:GetPlayers()) do
if _0x8F16.Character and _0x9961:IsDescendantOf(_0x8F16.Character) then
_0xE3B9 = true
break
end
end
if not _0xE3B9 then return _0x9961 end
end
end
end
return nil
end_0x44B5.voteTarget = nil
_0x44B5.voteVotedForSig = nil
_0x44B5.votePadsVisible = false
_0x44B5.votePadCache = {}
_0x44B5.voteCards = nil
local function _0x8A77(imgStr, _0x2069)
if type(imgStr) ~=string.char(115,116,114,105,110,103)or imgStr ==""or imgStr ==string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,48)then
return false
end
local _0x8DED = string.lower(imgStr)
if _0x8DED:find(string.char(116,121,112,101,61,97,118,97,116,97,114), 1, true) or _0x8DED:find(string.char(104,101,97,100,115,104,111,116), 1, true) then return false end
if _0x8DED:find(string.char(115,104,105,114,116), 1, true) or _0x8DED:find(string.char(112,97,110,116,115), 1, true) then return false end
if _0x2069 and _0x2069:IsA(string.char(71,117,105,79,98,106,101,99,116)) then
local _0xD28C = _0x2069.AbsoluteSize
if _0xD28C.X > 0 and _0xD28C.Y > 0 then
if _0xD28C.X < 24 or _0xD28C.Y < 24 then return false end
if _0xD28C.X / math.max(1, _0xD28C.Y) < 0.5 then return false end
end
end
return true
end
function _0x44B5.isEffectivelyVisible(_0x2069)
local _0x45C3 = _0x2069
while _0x45C3 and _0x45C3 ~= game do
if _0x45C3:IsA(string.char(71,117,105,79,98,106,101,99,116)) and not _0x45C3.Visible then return false end
if _0x45C3:IsA(string.char(83,99,114,101,101,110,71,117,105)) and not _0x45C3.Enabled then return false end
_0x45C3 = _0x45C3.Parent
end
return true
end
function _0x44B5.isOwnGuiName(_0x096E)
return string.sub(_0x096E, 1, 4) ==string.char(95,85,100,97)or string.sub(_0x096E, 1, 3) ==string.char(85,100,97)or _0x096E ==string.char(95,82,111,108,101,78,111,116,105,102)end
function _0x44B5.findVotePad(i)
local _0x923B = _0x44B5.votePadCache[i]
if _0x923B and _0x923B.Parent then return _0x923B end
local _0xC8B2 = workspace:FindFirstChild(string.char(86,111,116,101,80,97,100).. i, true)
_0x44B5.votePadCache[i] = _0xC8B2
return _0xC8B2
end
function _0x44B5.cleanVoteText(_0x7ECC)
_0x7ECC = tostring(_0x7ECC or"")
_0x7ECC = _0x7ECC:gsub(string.char(60,91,94,62,93,42,62),"")
_0x7ECC = _0x7ECC:gsub(string.char(94,37,115,43),""):gsub(string.char(37,115,43,36),"")
return _0x7ECC
end
_0x44B5.cachedVotingContainer = nil
_0x44B5.lastVoteGuiSearchAt = 0
function _0x44B5.findLiveVotingGuiContainer()
local _0x923B = _0x44B5.cachedVotingContainer
if _0x923B and _0x923B.Parent and _0x44B5.isEffectivelyVisible(_0x923B) then
return _0x923B
end
local _0xF782 = os.clock()
if _0xF782 - _0x44B5.lastVoteGuiSearchAt < 1.2 then
return nil
end
_0x44B5.lastVoteGuiSearchAt = _0xF782
if not _0x14F3 then return nil end
local _0x89B8 = _0x14F3:FindFirstChildOfClass(string.char(80,108,97,121,101,114,71,117,105))
if not _0x89B8 then return nil end
for _0xB7B4, _0x9F06 in ipairs(_0x89B8:GetChildren()) do
if _0x9F06:IsA(string.char(83,99,114,101,101,110,71,117,105)) and _0x9F06.Enabled and not _0x44B5.isOwnGuiName(_0x9F06.Name) then
for _0xB7B4, desc in ipairs(_0x9F06:GetDescendants()) do
if desc:IsA(string.char(71,117,105,79,98,106,101,99,116)) then
local _0x096E = string.lower(desc.Name)
local _0xB49C = nil
if _0x096E:find(string.char(109,97,112,118,111,116), 1, true) or _0x096E ==string.char(118,111,116,105,110,103)or _0x096E ==string.char(109,97,112,118,111,116,101)or _0x096E:find(string.char(118,111,116,101,109,97,112), 1, true) then
_0xB49C = desc
elseif (desc:IsA(string.char(84,101,120,116,76,97,98,101,108)) or desc:IsA(string.char(84,101,120,116,66,117,116,116,111,110))) and desc.Text ~=""and #desc.Text <= 40 then
local _0xEA90 = string.lower(_0x44B5.cleanVoteText(desc.Text))
if _0xEA90:find(string.char(118,111,116,101,32,102,111,114,32,97,32,109,97,112), 1, true) or _0xEA90:find(string.char(109,97,112,32,118,111,116,105,110,103), 1, true)
or _0xEA90:find(string.char(118,111,116,101,32,102,111,114,32,110,101,120,116,32,109,97,112), 1, true) or _0xEA90:find(string.char(118,111,116,101,32,102,111,114,32,116,104,101,32,110,101,120,116,32,109,97,112), 1, true)
or _0xEA90:find(string.char(99,104,111,111,115,101,32,97,32,109,97,112), 1, true) or _0xEA90:find(string.char(118,111,116,101,32,109,97,112), 1, true) then
_0xB49C = desc.Parent or desc
end
end
if _0xB49C and _0x44B5.isEffectivelyVisible(_0xB49C) then
_0x44B5.cachedVotingContainer = _0xB49C
return _0xB49C
end
end
end
end
end
_0x44B5.cachedVotingContainer = nil
return nil
end
function _0x44B5.pickCardImage(_0xCAED)
local _0x39DC, _0x209D = nil, -1
local function _0xA210(_0x7B1B)
if (_0x7B1B:IsA(string.char(73,109,97,103,101,76,97,98,101,108)) or _0x7B1B:IsA(string.char(73,109,97,103,101,66,117,116,116,111,110))) and _0x7B1B.Image ~=""then
local _0x013D = string.lower(_0x7B1B.Name)
if not _0x013D:find(string.char(115,104,105,114,116), 1, true) and not _0x013D:find(string.char(97,118,97,116,97,114), 1, true) and not _0x013D:find(string.char(99,104,101,99,107), 1, true)
and _0x8A77(_0x7B1B.Image, _0x7B1B) then
local _0xD28C = _0x7B1B.AbsoluteSize
local _0x91BC = _0xD28C.X * _0xD28C.Y
if _0x91BC > _0x209D then _0x39DC, _0x209D = _0x7B1B.Image, _0x91BC end
end
end
end
_0xA210(_0xCAED)
for _0xB7B4, _0x7B1B in ipairs(_0xCAED:GetDescendants()) do _0xA210(_0x7B1B) end
return _0x39DC
end
function _0x44B5.readGuiCard(child)
if not child:IsA(string.char(71,117,105,79,98,106,101,99,116)) or not _0x44B5.isEffectivelyVisible(child) then return nil end
local _0xB264, _0xE4A5, _0x40C7 = nil, nil, nil
for _0xB7B4, _0x7B1B in ipairs(child:GetDescendants()) do
if (_0x7B1B:IsA(string.char(84,101,120,116,76,97,98,101,108)) or _0x7B1B:IsA(string.char(84,101,120,116,66,117,116,116,111,110))) and _0x7B1B.Text ~=""and _0x44B5.isEffectivelyVisible(_0x7B1B) then
local _0x17CB = _0x44B5.cleanVoteText(_0x7B1B.Text)
local _0x8DED = string.lower(_0x17CB)
local _0x8A37 = _0x17CB:match(string.char(94,40,37,100,43,41,36)) or _0x8DED:match(string.char(94,40,37,100,43,41,37,115,42,118,111,116,101,115,63,36)) or _0x8DED:match(string.char(94,118,111,116,101,115,63,58,63,37,115,42,40,37,100,43,41,36))
if _0x8A37 then
_0x40C7 = tonumber(_0x8A37)
elseif #_0x17CB > 1 and #_0x17CB <= 32 and not _0x8DED:find(string.char(118,111,116,101,32,102,111,114), 1, true) and _0x8DED ~=string.char(118,111,116,101)and _0x8DED ~=string.char(118,111,116,101,115)and not _0x8DED:find(string.char(118,111,116,105,110,103), 1, true) then
local _0xC2AF = string.lower(_0x7B1B.Name)
if _0xC2AF:find(string.char(109,97,112), 1, true) or _0xC2AF:find(string.char(110,97,109,101), 1, true) then _0xE4A5 = _0x17CB end
_0xB264 = _0x17CB
end
end
end
if child:IsA(string.char(84,101,120,116,66,117,116,116,111,110)) and child.Text ~=""then
local _0x17CB = _0x44B5.cleanVoteText(child.Text)
local _0x8DED = string.lower(_0x17CB)
if not _0xB264 and #_0x17CB > 1 and #_0x17CB <= 32 and not _0x8DED:find(string.char(118,111,116,101), 1, true) and not _0x17CB:match(string.char(94,37,100,43,36)) then
_0xB264 = _0x17CB
end
end
_0xB264 = _0xE4A5 or _0xB264
if not _0xB264 then return nil end
return { x = child.AbsolutePosition.X, _0x26C2 = _0xB264, votes = _0x40C7, image = _0x44B5.pickCardImage(child) }
end
function _0x44B5.extractGuiVoteCards(guiContainer)
if not guiContainer then return nil end
local function _0xED86(parent, depth)
local _0xE2EA, _0x3BD5 = {}, {}
for _0xB7B4, child in ipairs(parent:GetChildren()) do
local _0x7D41 = _0x44B5.readGuiCard(child)
if _0x7D41 then
local _0xD2A2 = string.lower(_0x7D41.name)
if not _0x3BD5[_0xD2A2] then
_0x3BD5[_0xD2A2] = true
table.insert(_0xE2EA, _0x7D41)
end
end
end
if #_0xE2EA >= 2 then return _0xE2EA end
if depth < 3 then
for _0xB7B4, child in ipairs(parent:GetChildren()) do
if child:IsA(string.char(71,117,105,79,98,106,101,99,116)) then
local _0x6FD0 = _0xED86(child, depth + 1)
if _0x6FD0 then return _0x6FD0 end
end
end
end
return nil
end
local _0xE2EA = _0xED86(guiContainer, 0)
if not _0xE2EA then return nil end
table.sort(_0xE2EA, function(_0x835F, _0xAE48) return _0x835F.x < _0xAE48.x end)
local _0x3CE2 = {}
for i = 1, math.min(3, #_0xE2EA) do
_0x3CE2[i] = { _0x26C2 = _0xE2EA[i].name, votes = _0xE2EA[i].votes, image = _0xE2EA[i].image }
end
return _0x3CE2
end
function _0x44B5.readVotePad(_0xC8B2)
local _0xC80B, _0x2FF1, _0x3BD5 = {}, {}, {}
local function _0xB170(_0x7ECC, _0x7F2C)
_0x7ECC = _0x44B5.cleanVoteText(_0x7ECC)
if _0x7ECC ~=""and #_0x7ECC <= 45 and not _0x3BD5[_0x7ECC] then
_0x3BD5[_0x7ECC] = true
table.insert(_0xC80B, { _0x9776 = _0x7ECC, _0x7F2C = _0x7F2C })
end
end
local function _0x32ED(id, _0x7F2C)
id = tostring(id or"")
if _0x8A77(id, nil) then
table.insert(_0x2FF1, { id = id, _0x7F2C = _0x7F2C })
end
end
local _0x68F8 = { _0xC8B2 }
pcall(function()
local _0x89B8 = _0x14F3 and _0x14F3:FindFirstChildOfClass(string.char(80,108,97,121,101,114,71,117,105))
if _0x89B8 then
for _0xB7B4, _0x9F06 in ipairs(_0x89B8:GetChildren()) do
if _0x9F06:IsA(string.char(83,117,114,102,97,99,101,71,117,105)) and _0x9F06.Adornee and (_0x9F06.Adornee == _0xC8B2 or _0x9F06.Adornee:IsDescendantOf(_0xC8B2)) then
table.insert(_0x68F8, _0x9F06)
end
end
end
end)
local _0x096E = 0
for _0xB7B4, _0xEBFC in ipairs(_0x68F8) do
for _0xB7B4, _0x7B1B in ipairs(_0xEBFC:GetDescendants()) do
_0x096E = _0x096E + 1
if _0x096E > 250 then break end
if _0x7B1B:IsA(string.char(84,101,120,116,76,97,98,101,108)) or _0x7B1B:IsA(string.char(84,101,120,116,66,117,116,116,111,110)) then
_0xB170(_0x7B1B.Text, _0x7B1B.Name)
elseif _0x7B1B:IsA(string.char(83,116,114,105,110,103,86,97,108,117,101)) then
_0xB170(_0x7B1B.Value, _0x7B1B.Name)
elseif _0x7B1B:IsA(string.char(73,109,97,103,101,76,97,98,101,108)) or _0x7B1B:IsA(string.char(73,109,97,103,101,66,117,116,116,111,110)) then
_0x32ED(_0x7B1B.Image, _0x7B1B.Name)
elseif _0x7B1B:IsA(string.char(68,101,99,97,108)) or _0x7B1B:IsA(string.char(84,101,120,116,117,114,101)) then
_0x32ED(_0x7B1B.Texture, _0x7B1B.Name)
end
end
end
for _0x2B60, _0x15D0 in pairs(_0xC8B2:GetAttributes()) do
if type(_0x15D0) ==string.char(115,116,114,105,110,103)then _0xB170(_0x15D0,string.char(64).. tostring(_0x2B60)) end
end
return _0xC80B, _0x2FF1
end
function _0x44B5.getVotePadPart(_0xC8B2)
if not _0xC8B2 then return nil end
if _0xC8B2:IsA(string.char(66,97,115,101,80,97,114,116)) then return _0xC8B2 end
local _0x39DC, _0x309E = nil, -1
for _0xB7B4, _0x7B1B in ipairs(_0xC8B2:GetDescendants()) do
if _0x7B1B:IsA(string.char(66,97,115,101,80,97,114,116)) and _0x7B1B:FindFirstChildOfClass(string.char(84,111,117,99,104,84,114,97,110,115,109,105,116,116,101,114)) then return _0x7B1B end
end
for _0xB7B4, _0x7B1B in ipairs(_0xC8B2:GetDescendants()) do
if _0x7B1B:IsA(string.char(66,97,115,101,80,97,114,116)) then
local _0xC106 = _0x7B1B.Size.X * _0x7B1B.Size.Y * _0x7B1B.Size.Z
if _0xC106 > _0x309E then _0x39DC, _0x309E = _0x7B1B, _0xC106 end
end
end
return _0x39DC
end
function _0x44B5.collectPadInfos()
local _0x7C96, _0x2D33 = {}, 0
for i = 1, 3 do
local _0xC8B2 = _0x44B5.findVotePad(i)
if _0xC8B2 then
_0x2D33 = _0x2D33 + 1
local _0xC80B, _0x2FF1 = _0x44B5.readVotePad(_0xC8B2)
_0x7C96[i] = { _0xC80B = _0xC80B, _0x2FF1 = _0x2FF1 }
end
end
if _0x2D33 == 0 then return nil end
local _0x2FDA, _0xE3CA = {}, {}
for i = 1, 3 do
local _0x6FD0 = _0x7C96[i]
if _0x6FD0 then
for _0xB7B4, _0xB409 in ipairs(_0x6FD0.texts) do
local _0x2B60 = string.lower(_0xB409.text)
_0x2FDA[_0x2B60] = (_0x2FDA[_0x2B60] or 0) + 1
end
for _0xB7B4, _0x1E66 in ipairs(_0x6FD0.images) do
_0xE3CA[_0x1E66.id] = (_0xE3CA[_0x1E66.id] or 0) + 1
end
end
end
local _0xF9CE = { vote = true, votes = true, active = true, [string.char(118,111,116,101,115,58)] = true, [string.char(109,97,112,32,118,111,116,105,110,103)] = true }
local _0x0DB7, _0x0FAF = {}, 0
for i = 1, 3 do
local _0x6FD0 = _0x7C96[i]
if _0x6FD0 then
local _0xD89A = {}
for _0xB7B4, _0xB409 in ipairs(_0x6FD0.texts) do
local _0x8DED = string.lower(_0xB409.text)
local _0x8A37 = _0xB409.text:match(string.char(94,40,37,100,43,41,36)) or _0x8DED:match(string.char(94,40,37,100,43,41,37,115,42,118,111,116,101,115,63,36)) or _0x8DED:match(string.char(94,118,111,116,101,115,63,58,63,37,115,42,40,37,100,43,41,36))
if _0x8A37 then
_0xD89A.votes = _0xD89A.votes or tonumber(_0x8A37)
elseif not _0xD89A.name and not _0xF9CE[_0x8DED] and not _0x8DED:find(string.char(97,100,111,114,110), 1, true) and (_0x2D33 < 2 or _0x2FDA[_0x8DED] < _0x2D33) then
_0xD89A.name = _0xB409.text
end
end
for _0xB7B4, _0x1E66 in ipairs(_0x6FD0.images) do
if _0x2D33 < 2 or _0xE3CA[_0x1E66.id] < _0x2D33 then
_0xD89A.image = _0x1E66.id
break
end
end
if _0xD89A.name then _0x0FAF = _0x0FAF + 1 end
_0x0DB7[i] = _0xD89A
end
end
if _0x0FAF < 2 then return nil end
return _0x0DB7
end
function _0x44B5.collectVoteInfo()
local _0xBB4D = _0x44B5.findLiveVotingGuiContainer()
local _0xE2EA = _0xBB4D and _0x44B5.extractGuiVoteCards(_0xBB4D) or nil
if _0xE2EA then
local _0x1F34 = false
for i = 1, #_0xE2EA do
if not _0xE2EA[i].image then _0x1F34 = true end
end
if _0x1F34 then
for i = 1, 3 do
local _0xC8B2 = _0x44B5.findVotePad(i)
if _0xC8B2 then
local _0xC80B, _0x2FF1 = _0x44B5.readVotePad(_0xC8B2)
if #_0x2FF1 == 1 then
for _0xB7B4, _0xB409 in ipairs(_0xC80B) do
local _0x8DED = string.lower(_0xB409.text)
for _0xB7B4, _0x7D41 in ipairs(_0xE2EA) do
if not _0x7D41.image and string.lower(_0x7D41.name) == _0x8DED then
_0x7D41.image = _0x2FF1[1].id
end
end
end
end
end
end
end
return _0xE2EA, true
end
return _0x44B5.collectPadInfos(), false
end
function _0x44B5.resolveVotePad(_0x7611)
local _0x013D = _0x44B5.voteCardNames and _0x44B5.voteCardNames[_0x7611]
if _0x013D and _0x013D ~=""then
local _0x8DED = string.lower(_0x013D)
for i = 1, 3 do
local _0xC8B2 = _0x44B5.findVotePad(i)
if _0xC8B2 then
local _0xC80B = _0x44B5.readVotePad(_0xC8B2)
for _0xB7B4, _0xB409 in ipairs(_0xC80B) do
if string.lower(_0xB409.text) == _0x8DED then return _0xC8B2 end
end
end
end
end
return _0x44B5.findVotePad(_0x7611)
end
function _0x44B5.selectVoteCard(i)
_0x44B5.voteTarget = i
_0x44B5.voteVotedForSig = nil
if _0x44B5.voteCards then
for _0x7611, _0xCAED in ipairs(_0x44B5.voteCards) do
pcall(function()
_0xCAED.stroke.Color = (_0x7611 == i) and Color3.fromHex(string.char(57,66,57,54,68,66)) or Color3.fromHex(string.char(50,65,50,65,51,50))
_0xCAED.stroke.Thickness = (_0x7611 == i) and 1.8 or 1
end)
end
end
_0xCB0E(string.char(91,117,100,97,93,32,109,97,112,32,118,111,116,101,58,32,99,104,111,115,101,32,112,97,100,32).. i)
end
local function _0xFE46()
if _0xA716 then task.cancel(_0xA716) _0xA716 = nil end
if _0x3D5E then
pcall(function() _0x3D5E:Destroy() end)
_0x3D5E = nil
_0xC10B = nil
end
_0x44B5.voteCards = nil
_0x44B5.voteSig = nil
_0x44B5.voteCardNames = nil
end
local function _0x49A2()
local _0x2B75 = Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_0x2B75.Name =string.char(95,85,100,97,77,97,112,86,111,116,101,78,111,116,105,102)_0x2B75.ResetOnSpawn = false
_0x2B75.IgnoreGuiInset = true
_0x2B75.DisplayOrder = 120
_0x2B75.Parent = _0x4543()
local _0xED3B = Instance.new(string.char(70,114,97,109,101))
_0xED3B.Name =string.char(66,97,110,110,101,114)_0xED3B.Size = UDim2.fromOffset(318, 64)
_0xED3B.Position = UDim2.new(0.5, 0, 0, 38)
_0xED3B.AnchorPoint = Vector2.new(0.5, 0)
_0xED3B.BackgroundColor3 = Color3.fromHex(string.char(48,69,48,69,49,50))
_0xED3B.BackgroundTransparency = 0.1
_0xED3B.BorderSizePixel = 0
_0xED3B.Parent = _0x2B75
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xED3B).CornerRadius = UDim.new(0, 8)
local _0x13B9 = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0x13B9.Color = Color3.fromHex(string.char(50,69,50,69,51,56))
_0x13B9.Thickness = 1
_0x13B9.Parent = _0xED3B
local _0x5C0F = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x5C0F.BackgroundTransparency = 1
_0x5C0F.Size = UDim2.new(1, -12, 0, 14)
_0x5C0F.Position = UDim2.fromOffset(6, 3)
_0x5C0F.Font = Enum.Font.GothamBold
_0x5C0F.TextSize = 10
_0x5C0F.TextColor3 = Color3.fromHex(string.char(66,49,69,52,70,65))
_0x5C0F.TextXAlignment = Enum.TextXAlignment.Center
_0x5C0F.Text =string.char(77,65,80,32,86,79,84,69,32,40,84,65,80,32,84,79,32,65,85,84,79,45,86,79,84,69,41)_0x5C0F.Parent = _0xED3B
_0xC10B = _0x5C0F
local _0xE2EA = {}
for i = 1, 3 do
local _0x9F0F = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x9F0F.Name =string.char(80,97,100).. i
_0x9F0F.Text =""_0x9F0F.AutoButtonColor = false
_0x9F0F.Size = UDim2.fromOffset(98, 40)
_0x9F0F.Position = UDim2.fromOffset(6 + (i - 1) * 104, 19)
_0x9F0F.BackgroundColor3 = Color3.fromHex(string.char(49,54,49,54,49,66))
_0x9F0F.BorderSizePixel = 0
_0x9F0F.Parent = _0xED3B
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x9F0F).CornerRadius = UDim.new(0, 6)
local _0x8082 = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0x8082.Color = Color3.fromHex(string.char(50,65,50,65,51,50))
_0x8082.Thickness = 1
_0x8082.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_0x8082.Parent = _0x9F0F
local _0xEA5B = Instance.new(string.char(73,109,97,103,101,76,97,98,101,108))
_0xEA5B.Size = UDim2.fromOffset(32, 32)
_0xEA5B.Position = UDim2.fromOffset(4, 4)
_0xEA5B.BackgroundColor3 = Color3.fromHex(string.char(50,48,50,48,50,56))
_0xEA5B.BorderSizePixel = 0
_0xEA5B.ScaleType = Enum.ScaleType.Crop
_0xEA5B.Image =""_0xEA5B.Parent = _0x9F0F
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xEA5B).CornerRadius = UDim.new(0, 5)
local _0x14A7 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x14A7.BackgroundTransparency = 1
_0x14A7.Size = UDim2.fromScale(1, 1)
_0x14A7.Font = Enum.Font.GothamBold
_0x14A7.TextSize = 11
_0x14A7.TextColor3 = Color3.fromHex(string.char(57,66,57,54,68,66))
_0x14A7.Text =string.char(35).. i
_0x14A7.Parent = _0xEA5B
local _0x5224 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x5224.BackgroundTransparency = 1
_0x5224.Size = UDim2.new(1, -40, 0, 20)
_0x5224.Position = UDim2.fromOffset(38, 3)
_0x5224.Font = Enum.Font.GothamBold
_0x5224.TextSize = 10
_0x5224.TextXAlignment = Enum.TextXAlignment.Left
_0x5224.TextTruncate = Enum.TextTruncate.AtEnd
_0x5224.TextColor3 = Color3.fromHex(string.char(69,68,69,68,70,51))
_0x5224.Text =string.char(77,97,112,32).. i
_0x5224.Parent = _0x9F0F
local _0x59FD = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x59FD.BackgroundTransparency = 1
_0x59FD.Size = UDim2.new(1, -40, 0, 14)
_0x59FD.Position = UDim2.fromOffset(38, 22)
_0x59FD.Font = Enum.Font.GothamMedium
_0x59FD.TextSize = 9
_0x59FD.TextXAlignment = Enum.TextXAlignment.Left
_0x59FD.TextColor3 = Color3.fromHex(string.char(57,66,57,54,68,66))
_0x59FD.Text =string.char(48,32,118,111,116,101,115)_0x59FD.Parent = _0x9F0F
_0x9F0F.Activated:Connect(function() _0x44B5.selectVoteCard(i) end)
_0xE2EA[i] = { _0x9F0F = _0x9F0F, _0x8082 = _0x8082, _0xEA5B = _0xEA5B, _0x14A7 = _0x14A7, _0x5224 = _0x5224, _0x59FD = _0x59FD }
end
_0x3D5E = _0x2B75
_0x44B5.voteCards = _0xE2EA
if _0x44B5.voteTarget then _0x44B5.selectVoteCard(_0x44B5.voteTarget) end
end
local function _0xA190()
local _0xF782 = os.clock()
local _0xFFAC = _0x9CE6(string.char(77,97,112))
if (_0xFA98 and _0xFA98 ~="") or (_0x732B and _0x732B ~="") or _0xFFAC ~= nil then
if _0x44B5.votePadsVisible or _0x3D5E or (_0x44B5.padArmedUntil or 0) > 0 then
_0x44B5.votePadsVisible = false
_0x44B5.voteTarget = nil
_0x44B5.voteVotedForSig = nil
_0x44B5.padArmedUntil = 0
_0x44B5.cachedVotingContainer = nil
_0xFE46()
end
return
end
if not _0x44B5.votePadsVisible and _0xF782 - (_0x44B5.votePadScanAt or 0) < 0.8 then return end
_0x44B5.votePadScanAt = _0xF782
local _0x0DB7, _0x03B3 = _0x44B5.collectVoteInfo()
if not _0x03B3 then
if _0x0DB7 then
local _0x733D = {}
for i = 1, 3 do _0x733D[i] = _0x0DB7[i] and _0x0DB7[i].name or""end
local _0x9968 = table.concat(_0x733D,string.char(124))
if _0x44B5.padBaseline == nil then
_0x44B5.padBaseline = _0x9968
elseif _0x9968 ~= _0x44B5.padBaseline then
_0x44B5.padBaseline = _0x9968
_0x44B5.padArmedUntil = _0xF782 + (tonumber(_0x5B41.voteWindow) or 16)
end
if _0xF782 > (_0x44B5.padArmedUntil or 0) then _0x0DB7 = nil end
else
_0x44B5.padBaseline =""end
end
if not _0x0DB7 then
if _0x44B5.votePadsVisible then
_0x44B5.votePadsVisible = false
_0x44B5.voteTarget = nil
_0x44B5.voteVotedForSig = nil
end
_0xFE46()
return
end
_0x44B5.votePadsVisible = true
if not _0x3D5E or not _0x3D5E.Parent or not _0x44B5.voteCards then
_0xFE46()
_0x49A2()
end
local _0x733D = {}
for i = 1, 3 do _0x733D[i] = _0x0DB7[i] and _0x0DB7[i].name or""end
local _0x5129 = table.concat(_0x733D,string.char(124))
if _0x5129 ~= _0x44B5.voteSig then
_0x44B5.voteSig = _0x5129
_0x44B5.voteTarget = nil
_0x44B5.voteVotedForSig = nil
for _0xB7B4, _0x7D41 in ipairs(_0x44B5.voteCards) do
_0x7D41.lastImg, _0x7D41.lastName = nil, nil
pcall(function()
_0x7D41.stroke.Color = Color3.fromHex(string.char(50,65,50,65,51,50))
_0x7D41.stroke.Thickness = 1
end)
end
end
_0x44B5.voteCardNames = _0x733D
for i = 1, 3 do
local _0xCAED, _0xD89A = _0x44B5.voteCards[i], _0x0DB7[i]
_0xCAED.btn.Visible = _0xD89A ~= nil
if _0xD89A then
local _0x013D = _0xD89A.name or (string.char(77,97,112,32).. i)
if _0xCAED.lastName ~= _0x013D then
_0xCAED.lastName = _0x013D
_0xCAED.nameLbl.Text = _0x013D
end
local _0x4AD6 = _0xD89A.votes and (tostring(_0xD89A.votes) .. ((_0xD89A.votes == 1) andstring.char(32,118,111,116,101)orstring.char(32,118,111,116,101,115))) orstring.char(48,32,118,111,116,101,115)if _0xCAED.lastVotes ~= _0x4AD6 then
_0xCAED.lastVotes = _0x4AD6
_0xCAED.voteLbl.Text = _0x4AD6
end
local _0x1E66 = _0xD89A.image or""if _0xCAED.lastImg ~= _0x1E66 then
_0xCAED.lastImg = _0x1E66
_0xCAED.img.Image = _0x1E66
_0xCAED.img.Visible = true
_0xCAED.fallbackBadge.Visible = (_0x1E66 =="")
end
end
end
endfunction _0x44B5.autoVoteLoop(token)
while _0x26CB() and _0xC217.autoVotePad and _0x44B5.autoVoteToken == token do
if not _0xC217.mapVoteNotif then pcall(_0xA190) end
local _0x7611 = _0x44B5.voteTarget
local _0x6D0E = tostring(_0x44B5.voteSig or"") ..string.char(58).. tostring(_0x7611 or"")
if not _0x7611 or not _0x44B5.votePadsVisible then
task.wait(0.4)
elseif _0x44B5.voteVotedForSig == _0x6D0E thentask.wait(0.5)
else
local _0xC8B2 = _0x44B5.resolveVotePad(_0x7611)
local _0x9A43 = _0x44B5.getVotePadPart(_0xC8B2)
local _0xDC97, _0xDCDD = _0x1DA7(), _0x5DFE()
if _0x9A43 and _0xDC97 and _0xDCDD and _0xDCDD.Health > 0 then
_0x44B5.voteVotedForSig = _0x6D0E
local _0x0066 = _0x9A43.Position + Vector3.new(0, _0x9A43.Size.Y * 0.5 + 3.0, 0)pcall(function()
_0xDC97.AssemblyLinearVelocity = Vector3.zero
_0xDC97.AssemblyAngularVelocity = Vector3.zero
_0xDC97.CFrame = CFrame.new(_0x0066)
if _0x7B94 then
_0x7B94(_0x9A43, _0xDC97, 0)
_0x7B94(_0x9A43, _0xDC97, 1)
end
end)task.wait(0.55)
if _0xC217.autoVotePad and _0x44B5.votePadsVisible and _0x44B5.voteTarget == _0x7611 then
local _0xC3DE = _0x14F3.Character
pcall(function() _0xDCDD.Health = 0 end)
local _0x5140 = os.clock()
repeat
task.wait(0.15)
local _0x582F = _0x5DFE()
until not _0xC217.autoVotePad or (_0x14F3.Character ~= _0xC3DE and _0x1DA7() and _0x582F and _0x582F.Health > 0) or (os.clock() - _0x5140) > 8
end
else
task.wait(0.4)
end
end
end
endlocal function _0xBA97()
pcall(function()
for _0xB7B4, _0x9961 in ipairs(workspace:GetDescendants()) do
if _0x9961:IsA(string.char(68,101,99,97,108)) or _0x9961:IsA(string.char(84,101,120,116,117,114,101)) then
_0x9961:Destroy()
elseif _0x9961:IsA(string.char(66,97,115,101,80,97,114,116)) then
_0x9961.Material = Enum.Material.SmoothPlastic
end
end
end)
end
local function _0xF992()
pcall(function()
for _0xB7B4, _0x9961 in ipairs(workspace:GetDescendants()) do
if _0x9961:IsA(string.char(80,97,114,116,105,99,108,101,69,109,105,116,116,101,114)) or _0x9961:IsA(string.char(84,114,97,105,108)) or _0x9961:IsA(string.char(66,101,97,109)) or _0x9961:IsA(string.char(83,109,111,107,101)) or _0x9961:IsA(string.char(70,105,114,101)) or _0x9961:IsA(string.char(83,112,97,114,107,108,101,115)) then
_0x9961.Enabled = false
end
end
end)
end
local function _0x2728()
pcall(function()
_0x2F72.GlobalShadows = false
for _0xB7B4, _0x9961 in ipairs(workspace:GetDescendants()) do
if _0x9961:IsA(string.char(66,97,115,101,80,97,114,116)) then
_0x9961.CastShadow = false
_0x9961.Reflectance = 0
end
end
end)
end
local function _0x323D(enable)
if not enable then return end
_0xBA97()
_0xF992()
_0x2728()
pcall(function()
settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
end)
end
local function _0x49AC(fpsVal)
local _0xD46A = math.clamp(tonumber(fpsVal) or 9999, 15, 9999)
pcall(function()
if type(setfpscap) ==string.char(102,117,110,99,116,105,111,110)then
setfpscap(_0xD46A)
elseif type(set_fps_cap) ==string.char(102,117,110,99,116,105,111,110)then
set_fps_cap(_0xD46A)
end
end)
endlocal _0x7C1B = _0x9F02.UDA_LIB_URL orstring.char(104,116,116,112,115,58,47,47,114,97,119,46,103,105,116,104,117,98,117,115,101,114,99,111,110,116,101,110,116,46,99,111,109,47,66,114,97,110,73,115,67,111,109,112,47,117,105,45,108,105,98,47,114,101,102,115,47,104,101,97,100,115,47,109,97,105,110,47,108,105,98)local _0xEDC6 = nil
local _0x4B80, _0x79A1 = xpcall(function()
local _0x9D32 = game:GetService(string.char(83,116,97,114,116,101,114,71,117,105))
local function _0x378E(title, _0x9776)
pcall(function()
_0x9D32:SetCore(string.char(83,101,110,100,78,111,116,105,102,105,99,97,116,105,111,110), { Title = tostring(title), Text = tostring(_0x9776), Duration = 3 })
end)
end
pcall(function()
local _0xD689 = _0x9F02.library
if type(_0xD689) ==string.char(116,97,98,108,101)and _0xD689.items and type(_0xD689.unload_menu) ==string.char(102,117,110,99,116,105,111,110)then
_0xD689:unload_menu()
end
end)
for _0xB7B4, _0x096E in ipairs({string.char(95,85,100,97,66,108,117,114),string.char(95,85,100,97,68,101,112,116,104,79,102,70,105,101,108,100),string.char(95,85,100,97,66,108,111,111,109),string.char(95,85,100,97,83,117,110,82,97,121,115),string.char(95,85,100,97,67,111,108,111,114,67,111,114,114,101,99,116,105,111,110),string.char(95,85,100,97,65,116,109,111,115,112,104,101,114,101)}) do
pcall(function()
local _0x46E5 = _0x2F72:FindFirstChild(_0x096E)
if _0x46E5 then _0x46E5:Destroy() end
end)
end
pcall(function()
local _0x156A = workspace:FindFirstChild(string.char(95,85,100,97,71,114,111,117,110,100,70,111,103))
if _0x156A then _0x156A:Destroy() end
end)
pcall(function()
local _0x8E4C = workspace.CurrentCamera
_0x44B5.snap = {
fov = _0x8E4C and _0x8E4C.FieldOfView, zoom = _0x14F3.CameraMaxZoomDistance,
brightness = _0x2F72.Brightness, exposure = _0x2F72.ExposureCompensation,
clock = _0x2F72.ClockTime, fogEnd = _0x2F72.FogEnd, _0x2280 = _0x2F72.FogColor,
ambient = _0x2F72.Ambient,
}
end)
local _0xA223 = {}
local function _0xE0D3(_0xAEBD)
for _0xB7B4, parent in ipairs({ _0x2F72, workspace.CurrentCamera }) do
if parent then
for _0xB7B4, _0x1F4B in ipairs(parent:GetChildren()) do
if _0x1F4B:IsA(string.char(66,108,117,114,69,102,102,101,99,116)) then _0xAEBD(_0x1F4B) end
end
end
end
end
_0xE0D3(function(_0x1F4B) _0xA223[_0x1F4B] = true end)
local function _0xFF09()
_0xE0D3(function(_0x1F4B)
local _0x096E = string.lower(_0x1F4B.Name)
if (not _0xA223[_0x1F4B]) or _0x096E:find(string.char(98,108,117,114)) and (_0x096E:find(string.char(109,111,100,97,108)) or _0x096E:find(string.char(109,101,110,117)) or _0x096E:find(string.char(117,105)) or _0x096E:find(string.char(108,105,98)) or _0x096E:find(string.char(117,100,97))) then
pcall(function()
_0x1F4B.Enabled = false
_0x1F4B.Size = 0
end)
end
end)
endlocal _0xA227 = {}
for _0xB7B4, _0x357F in ipairs(_0x2CF7()) do
for _0xB7B4, child in ipairs(_0x357F:GetChildren()) do
if child:IsA(string.char(83,99,114,101,101,110,71,117,105)) then
_0xA227[child] = true
end
end
end
assert(not _0x7C1B:find(string.char(89,79,85,82,95,85,83,69,82), 1, true),string.char(83,101,116,32,76,73,66,95,85,82,76,32,40,111,114,32,103,101,116,103,101,110,118,40,41,46,85,68,65,95,76,73,66,95,85,82,76,41,32,116,111,32,116,104,101,32,114,97,119,32,71,105,116,72,117,98,32,108,105,110,107,32,111,102,32,117,100,97,95,108,105,98,46,108,117,97))
local _0x7F2C = _0x282B(_0x7C1B ..string.char(63,116,61).. tostring(os.time()))
assert(type(_0x7F2C) ==string.char(115,116,114,105,110,103)and #_0x7F2C > 100,string.char(99,111,117,108,100,32,110,111,116,32,100,111,119,110,108,111,97,100,32,116,104,101,32,85,73,32,108,105,98,114,97,114,121))
local _0xF573 = loadstring(_0x7F2C)()
assert(_0xF573 and _0xF573.version ==string.char(117,100,97,45,109,111,98,105,108,101,45,52),string.char(79,108,100,32,111,114,32,119,114,111,110,103,32,108,105,98,114,97,114,121,32,108,111,97,100,101,100,32,40,118,101,114,115,105,111,110,61).. tostring(_0xF573 and _0xF573.version) ..string.char(41,46,32,67,104,101,99,107,32,116,104,101,32,108,105,98,32,102,105,108,101,32,111,110,32,71,105,116,72,117,98,46))
local _0xC188 = {string.char(78,111,110,101)}
for _0xB7B4, _0xF69A in ipairs(_0x41E6:GetPlayers()) do
if _0xF69A ~= _0x14F3 then table.insert(_0xC188, _0xF69A.Name) end
end
_0xFEFF = _0xC188[2] orstring.char(78,111,110,101)local function _0x2786(val, currentState)
if type(val) ==string.char(98,111,111,108,101,97,110)then
return val
elseif type(val) ==string.char(110,117,109,98,101,114)then
return val ~= 0
elseif type(val) ==string.char(116,97,98,108,101)then
if type(val.Value) ==string.char(98,111,111,108,101,97,110)then return val.Value end
if type(val.Enabled) ==string.char(98,111,111,108,101,97,110)then return val.Enabled end
if type(val.State) ==string.char(98,111,111,108,101,97,110)then return val.State end
elseif type(val) ==string.char(110,105,108)then
return not (currentState and true or false)
end
return val and true or false
end
local _0x666E = {
farmMode = function(val) _0x5B41.farmMode = val _0xAEF5() end,
stealthAutoFarm = function(val)
local _0xCF91 = _0x2786(val, _0x5B41.stealthAutoFarm)
_0x5B41.stealthAutoFarm = _0xCF91
_0xAEF5()
if _0xCF91 then _0x6ABE()
elseif not _0xC217.autoFarm then _0x4A63() _0x70A2(false) _0x67D0() _0xF14A() _0x0BD7() end
end,
autoFarm = function(val)
local _0xCF91 = _0x2786(val, _0xC217.autoFarm)
_0xC217.autoFarm = _0xCF91
_0xAEF5()
if _0xCF91 then _0x6ABE()
elseif not _0x5B41.stealthAutoFarm then _0x4A63() _0x70A2(false) _0x67D0() _0xF14A() _0x0BD7() end
end,
farmSpeed = function(val) _0x5B41.farmSpeed = tonumber(val) or 26 _0xAEF5() end,
murdererSafeRadius = function(val) _0x5B41.murdererSafeRadius = tonumber(val) or 35 _0xAEF5() end,
autoGrabGun = function(val)
local _0xCF91 = _0x2786(val, _0xC217.autoGrabGun)
_0xC217.autoGrabGun = _0xCF91
_0xAEF5()
if _0xCF91 then
task.spawn(function()
while _0x26CB() and _0xC217.autoGrabGun do
pcall(function()
local _0xDC97 = _0x1DA7()
local _0x24E6 = _0x44B5.getGunDrop()
if _0xDC97 and _0x24E6 then _0x24E6.CFrame = _0xDC97.CFrame end
end)
task.wait(0.12)
end
end)
end
end,
dodgeKnife = function(val)
local _0xCF91 = _0x2786(val, _0xC217.dodgeKnife)
_0xC217.dodgeKnife = _0xCF91
_0xAEF5()
if _0xCF91 then
task.spawn(function()
local _0xEDFA = 0
while _0x26CB() and _0xC217.dodgeKnife do
pcall(function()
local _0xDC97 = _0x1DA7()
local _0xF782 = os.clock()
if not _0xDC97 then return end
for _0xB7B4, child in ipairs(workspace:GetChildren()) do
if child.Name ==string.char(84,104,114,111,119,105,110,103,75,110,105,102,101)then
local _0x8F86 = child:FindFirstChild(string.char(66,108,97,100,101,80,111,115,105,116,105,111,110))
if _0x8F86 and (_0x8F86.Position - _0xDC97.Position).Magnitude <= 15 and (_0xF782 - _0xEDFA) > 0.45 then
_0xEDFA = _0xF782
local _0x1445 = _0xDC97.CFrame
_0xDC97.CFrame = _0x1445 * CFrame.new(0, 60, 0)
task.wait(0.18)
if _0x1DA7() then _0x1DA7().CFrame = _0x1445 end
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
local _0xCF91 = _0x2786(val, _0xC217.autoEndRound)
_0xC217.autoEndRound = _0xCF91
_0xAEF5()
end,
tpLobby = function()
local _0x83DE = _0xDECB()
if _0x83DE then _0xB54E(_0x83DE) end
end,
tpMap = function()
local _0x83DE = _0x2041()
if _0x83DE then _0xB54E(_0x83DE) end
end,
auraDistance = function(val) _0x5B41.auraDistance = tonumber(val) or 20 _0xAEF5() end,
killAura = function(val)
local _0xCF91 = _0x2786(val, _0xC217.killAura)
_0xC217.killAura = _0xCF91
if _0xCF91 then
_0x44B5.auraGen = (_0x44B5.auraGen or 0) + 1
local _0xFFF3 = _0x44B5.auraGen
task.spawn(function()
local _0x8C5F = 0
local _0xDA74 = false
while _0x26CB() and _0xC217.killAura and _0xFFF3 == _0x44B5.auraGen do
pcall(function()
local _0xA41B = _0x526D()
local _0xDC97 = _0x1DA7()
local _0xDCDD = _0x5DFE()
if not _0xA41B or not _0xDC97 or not _0xDCDD or _0xDCDD.Health <= 0 then return end
local _0x2C8C = math.max(2, tonumber(_0x5B41.auraDistance) or 20)
local _0xDDC9 = {}
for _0xB7B4, _0x8F16 in ipairs(_0x41E6:GetPlayers()) do
if _0x8F16 ~= _0x14F3 and _0x8F16.Character and _0x949C(_0x8F16, _0x8FDE) then
local _0x047D = _0x8F16.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0x5BC5 = _0x8F16.Character:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if _0x047D and _0x5BC5 and _0x5BC5.Health > 0 and (_0x047D.Position - _0xDC97.Position).Magnitude <= _0x2C8C then
table.insert(_0xDDC9, _0x047D)
end
end
end
if #_0xDDC9 == 0 then
if _0xDA74 then
_0xDA74 = false
_0x44B5.settleAfterKill()
end
return
end
_0xDA74 = true
local _0x439E = _0xA41B:FindFirstChild(string.char(75,110,105,102,101))
if not _0x439E then
_0x439E = _0xEF55(string.char(75,110,105,102,101))
if not _0x439E then return end
task.wait(0.05)
_0x439E = _0xA41B:FindFirstChild(string.char(75,110,105,102,101)) or _0x439E
end
local _0xF782 = os.clock()
if _0xF782 - _0x8C5F >= 0.25 then
_0x8C5F = _0xF782
pcall(function() _0x439E:Activate() end)
end
local _0x0097 = _0x439E:FindFirstChild(string.char(69,118,101,110,116,115))
local _0xACC2 = _0x0097 and _0x0097:FindFirstChild(string.char(72,97,110,100,108,101,84,111,117,99,104,101,100))
local _0xE751 = _0x439E:FindFirstChild(string.char(72,97,110,100,108,101))
for _0xB7B4, _0x047D in ipairs(_0xDDC9) do
if _0xACC2 and _0xACC2:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) then
pcall(function() _0xACC2:FireServer(_0x047D) end)
end
if _0x7B94 and _0xE751 then
pcall(function()
_0x7B94(_0x047D, _0xE751, 0)
_0x7B94(_0x047D, _0xE751, 1)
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
local _0xCF91 = _0x2786(val, _0xC217.killAuraCircle)
_0xC217.killAuraCircle = _0xCF91
if _0xCF91 then _0x9A72() else _0x5A78() end
end,
autoKillAll = function(val)
local _0xCF91 = _0x2786(val, _0xC217.autoKillAll)
_0xC217.autoKillAll = _0xCF91
_0xAEF5()
if _0xCF91 then
task.spawn(function()
while _0x26CB() and _0xC217.autoKillAll do
pcall(function()
local _0xA41B = _0x526D()
local _0xDC97 = _0x1DA7()
if not _0xA41B or not _0xDC97 then return end
local _0x439E = _0xA41B:FindFirstChild(string.char(75,110,105,102,101)) or _0xEF55(string.char(75,110,105,102,101))
if not _0x439E then return end
pcall(function() _0x439E:Activate() end)
for _0xB7B4, _0x8F16 in ipairs(_0x41E6:GetPlayers()) do
if not _0xC217.autoKillAll then break end
if _0x8F16 ~= _0x14F3 and _0x8F16.Character and _0x949C(_0x8F16, _0x8FDE) then
local _0x047D = _0x8F16.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0x047D and _0x7B94 and _0x439E:FindFirstChild(string.char(72,97,110,100,108,101)) then
pcall(function()
_0x7B94(_0x047D, _0x439E.Handle, 0)
_0x7B94(_0x047D, _0x439E.Handle, 1)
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
_0xC217.knifeAimbot = _0x2786(val, _0xC217.knifeAimbot)
if _0xC217.knifeAimbot and not _0x44B5.installAimHook() then
_0xDD01(string.char(91,117,100,97,93,32,97,105,109,32,104,111,111,107,32,117,110,97,118,97,105,108,97,98,108,101,58,32,75,110,105,102,101,32,84,104,114,111,119,32,65,105,109,98,111,116,32,111,110,108,121,32,119,111,114,107,115,32,116,104,114,111,117,103,104,32,77,111,98,105,108,101,32,84,97,112,32,65,117,116,111,45,84,104,114,111,119))
end
end,
knifeTp = function(val)
_0xC217.knifeTp = _0x2786(val, _0xC217.knifeTp)
if _0xC217.knifeTp then
_0x44B5.installAimHook()
local _0xA41B = _0x526D()
if _0xA41B then _0x2B39(_0xA41B) end
end
end,
knifeWallCheck = function(val)
_0x5B41.knifeWallCheck = _0x2786(val, _0x5B41.knifeWallCheck)
_0xAEF5()
end,
voteWindow = function(val) _0x5B41.voteWindow = math.clamp(math.floor(tonumber(val) or 16), 5, 90) end,
espRoleStep = function(val) _0x5B41.espRoleStep = math.clamp(math.floor(tonumber(val) or 6), 3, 12) end,
knifeMobileAuto = function(val)
_0x5B41.knifeMobileAuto = _0x2786(val, _0x5B41.knifeMobileAuto)
_0xAEF5()
end,
knifeLead = function(val)
_0x5B41.knifeLead = tonumber(val) or 0.04
_0xAEF5()
end,
silentAimFovOnly = function(val)
_0x5B41.silentAimFovOnly = _0x2786(val, _0x5B41.silentAimFovOnly)
_0xAEF5()
end,
silentAimLead = function(val)
_0x5B41.silentAimLead = math.clamp(tonumber(val) or 0.14, 0, 0.5)
_0xAEF5()
end,
silentAimPingComp = function(val)
_0x5B41.silentAimPingComp = _0x2786(val, _0x5B41.silentAimPingComp)
_0xAEF5()
end,
silentAimWallbang = function(val)
_0x5B41.silentAimWallbang = _0x2786(val, _0x5B41.silentAimWallbang)
_0xAEF5()
end,
silentAimHitChance = function(val)
_0x5B41.silentAimHitChance = math.clamp(math.floor(tonumber(val) or 100), 1, 100)
_0xAEF5()
end,
silentAimWallCheck = function(val)
_0x5B41.silentAimWallCheck = _0x2786(val, _0x5B41.silentAimWallCheck)
_0xAEF5()
end,
silentAimBlockOthers = function(val)
_0x5B41.silentAimBlockOthers = _0x2786(val, _0x5B41.silentAimBlockOthers)
_0xAEF5()
end,
silentAimSweep = function(val)
_0x5B41.silentAimSweep = _0x2786(val, _0x5B41.silentAimSweep)
_0xAEF5()
end,
silentAimSweepDist = function(val)
_0x5B41.silentAimSweepDist = math.clamp(tonumber(val) or 15, 5, 300)
_0xAEF5()
end,
fovEnabled = function(val)
_0x5B41.fovEnabled = _0x2786(val, _0x5B41.fovEnabled)
_0xAF56.Visible = _0x5B41.fovEnabled
_0xAEF5()
end,
fovCenterLock = function(val)
_0x5B41.fovCenterLock = _0x2786(val, _0x5B41.fovCenterLock)
_0xAEF5()
end,
fovRadius = function(val)
_0x5B41.fovRadius = tonumber(val) or 150
_0xAEF5()
end,
fovStyle = function(val)
_0x5B41.fovStyle = tostring(val orstring.char(80,117,108,115,101,32,82,105,110,103))
_0xAEF5()
end,
fovMaterial = function(val)
_0x5B41.fovMaterial = tostring(val orstring.char(83,111,108,105,100))
_0xAEF5()
end,
fovThickness = function(val)
_0x5B41.fovThickness = math.clamp(tonumber(val) or 1.8, 0.5, 6)
_0xAEF5()
end,
fovSpinSpeed = function(val)
_0x5B41.fovSpinSpeed = tonumber(val) or 2.6
_0xAEF5()
end,
cursorEnabled = function(val)
_0x5B41.cursorEnabled = _0x2786(val, _0x5B41.cursorEnabled)
_0x6DE7.Visible = _0x5B41.cursorEnabled
_0xAEF5()
end,
cursorStyle = function(val)
_0x5B41.cursorStyle = tostring(val orstring.char(73,115,114,97,101,108,32,83,116,97,114))
_0xAEF5()
end,
cursorSpinSpeed = function(val)
_0x5B41.cursorSpinSpeed = tonumber(val) or 3.4
_0xAEF5()
end,
cursorSize = function(val)
_0x5B41.cursorSize = tonumber(val) or 38
_0xAEF5()
end,
silentAim = function(val)
local _0xCF91 = _0x2786(val, _0xC217.silentAim)
_0xC217.silentAim = _0xCF91
if _0xCF91 and not _0x44B5.installAimHook() then
_0xDD01(string.char(91,117,100,97,93,32,97,105,109,32,104,111,111,107,32,117,110,97,118,97,105,108,97,98,108,101,58,32,83,105,108,101,110,116,32,65,105,109,32,111,110,108,121,32,119,111,114,107,115,32,116,104,114,111,117,103,104,32,84,97,112,32,84,111,32,83,104,111,111,116))
end
end,
bulletTp = function(val)
local _0xCF91 = _0x2786(val, _0xC217.bulletTp)
_0xC217.bulletTp = _0xCF91
if _0xCF91 then
_0x5B41.silentAimWallbang = true
_0x5B41.silentAimHitChance = 100
_0x44B5.installAimHook()
end
end,
silentAimTapShoot = function(val)
_0x5B41.silentAimTapShoot = _0x2786(val, _0x5B41.silentAimTapShoot)
end,
silentAimMode = function(val) _0x5B41.silentAimMode = tostring(val orstring.char(71,117,97,114,97,110,116,101,101,100)) _0xAEF5() end,
autoShootMode = function(val) _0x5B41.autoShootMode = tostring(val orstring.char(71,117,97,114,97,110,116,101,101,100)) _0xAEF5() end,
autoShootWallCheck = function(val) _0x5B41.autoShootWallCheck = _0x2786(val, _0x5B41.autoShootWallCheck) _0xAEF5() end,
silentAimBehind = function(val) _0x5B41.silentAimBehind = _0x2786(val, _0x5B41.silentAimBehind) _0xAEF5() end,
killMurderer = function(val)
local _0xCF91 = _0x2786(val, _0xC217.killMurderer)
_0xC217.killMurderer = _0xCF91
if _0xCF91 then
task.spawn(function()
while _0x26CB() and _0xC217.killMurderer do
pcall(_0x44B5.blatantShootMurderer)
task.wait()
end
end)
end
end,
autoShootMurd = function(val)
local _0xCF91 = _0x2786(val, _0xC217.autoShootMurd)
_0xC217.autoShootMurd = _0xCF91
if _0xCF91 then
task.spawn(function()
local _0xB660 = 0
while _0x26CB() and _0xC217.autoShootMurd do
if not _0xC217.killMurderer and os.clock() - _0xB660 > 0.45 and _0x949C(_0x14F3, _0x8FDE) then
local _0x791F = _0xC217.bulletTp or _0x5B41.autoShootMode ~=string.char(71,117,110,32,79,114,105,103,105,110)local _0x1D00, _0x0CA8, _0x3A51 = pcall(_0x44B5.getMurdererAimTarget, _0x5B41.autoShootWallCheck == true,
_0x5B41.silentAimLead, _0x5B41.silentAimFovOnly == true, false, false, true)
if _0x1D00 and _0x0CA8 and _0x3A51 then
local _0xC740, _0x14CE = pcall(_0x8B05, _0x0CA8, _0x3A51, false, _0x791F)
if _0xC740 and _0x14CE then _0xB660 = os.clock() end
end
end
task.wait()
end
end)
end
end,
faceThreat = function(val) _0xC217.faceThreat = _0x2786(val, _0xC217.faceThreat) end,
resolverEnabled = function(val) _0xC217.resolverEnabled = _0x2786(val, _0xC217.resolverEnabled) end,espBox = function(val) _0x5B41.espBox = _0x2786(val, _0x5B41.espBox) _0xAEF5() end,
espSkeleton = function(val)
_0x5B41.espSkeleton = _0x2786(val, _0x5B41.espSkeleton)
_0xAEF5()
_0x44B5.skelToken = _0x44B5.skelToken + 1
if _0x5B41.espSkeleton then _0xDC60() else _0x6108() end
end,
espSkeletonThickness = function(val)
_0x5B41.espSkeletonThickness = math.clamp(tonumber(val) or 4.0, 0.5, 14)
_0xAEF5()
end,
espSkeletonCurve = function(val)
local _0x9CFD = math.clamp(math.floor(tonumber(val) or 4), 2, 10)
if _0x9CFD == _0x5B41.espSkeletonCurve then return end
_0x5B41.espSkeletonCurve = _0x9CFD
_0xAEF5()
if _0x5B41.espSkeleton then _0x44B5.requestSkeletonRebuild(0.35) end
end,
espSkeletonTransp = function(val)
_0x5B41.espSkeletonTransp = math.clamp(tonumber(val) or 0.0, 0, 0.95)
_0xAEF5()
end,
espTracers = function(val) _0x5B41.espTracers = _0x2786(val, _0x5B41.espTracers) _0xAEF5() end,
espTracerOrigin = function(val)
_0x5B41.espTracerOrigin = tostring(val orstring.char(70,114,111,109,32,79,110,32,84,111,112))
_0xAEF5()
end,
espGun = function(val) _0x5B41.espGun = _0x2786(val, _0x5B41.espGun) _0xAEF5() end,
espXray = function(val)
_0x5B41.espXray = _0x2786(val, _0x5B41.espXray)
_0xAEF5()
_0x7903(_0x5B41.espXray)
end,
espName = function(val) _0x5B41.espName = _0x2786(val, _0x5B41.espName) _0xAEF5() end,
espDistance = function(val) _0x5B41.espDistance = _0x2786(val, _0x5B41.espDistance) _0xAEF5() end,
espRole = function(val) _0x5B41.espRole = _0x2786(val, _0x5B41.espRole) _0xAEF5() end,
playerChams = function(val)
local _0xCF91 = _0x2786(val, _0xC217.playerChams)
_0xC217.playerChams = _0xCF91
if _0xCF91 then
_0x298A()
task.spawn(function()
while _0x26CB() and _0xC217.playerChams do
pcall(_0x298A)
task.wait(0.4)
end
_0xECFE()
end)
else
_0xECFE()
end
end,
coinESP = function(val)
local _0xCF91 = _0x2786(val, _0xC217.coinESP)
_0xC217.coinESP = _0xCF91
_0x44B5.coinGen = (_0x44B5.coinGen or 0) + 1
local _0xFFF3 = _0x44B5.coinGen
if _0x44B5.coinAddConn then
pcall(function() _0x44B5.coinAddConn:Disconnect() end)
_0x44B5.coinAddConn = nil
end
if _0xCF91 then_0x44B5.coinDirty = true
_0xDFA5 = 0
_0x44B5.coinAddConn = _0x44B5.track(workspace.DescendantAdded:Connect(function(_0x2069)
if not _0xC217.coinESP then return end
local _0x096E = string.lower(_0x2069.Name)
if _0x096E:find(string.char(99,111,105,110), 1, true) or _0x096E:find(string.char(103,101,109), 1, true) or _0x096E:find(string.char(99,97,110,100,121), 1, true) or _0x096E:find(string.char(116,111,107,101,110), 1, true) then
_0x44B5.coinDirty = true
_0xDFA5 = 0
end
end))
do
local _0x306D, _0x811D = pcall(_0x14F2)
if not _0x306D then _0x44B5.warnOnce(string.char(99,111,105,110,69,115,112,69,114,114),string.char(91,117,100,97,93,32,67,111,105,110,32,69,83,80,32,101,114,114,111,114,58,32).. tostring(_0x811D)) end
end
task.spawn(function()
while _0x26CB() and _0xC217.coinESP and _0x44B5.coinGen == _0xFFF3 do
local _0x306D, _0x811D = pcall(_0x14F2)
if not _0x306D then _0x44B5.warnOnce(string.char(99,111,105,110,69,115,112,69,114,114),string.char(91,117,100,97,93,32,67,111,105,110,32,69,83,80,32,101,114,114,111,114,58,32).. tostring(_0x811D)) end
task.wait(_0x44B5.coinDirty and 0.03 or 0.25)
end
if _0x44B5.coinGen == _0xFFF3 then _0x81DF() end
end)
else
_0x81DF()
end
end,
autoVotePad = function(val)
local _0xCF91 = _0x2786(val, _0xC217.autoVotePad)
_0xC217.autoVotePad = _0xCF91
if _0xCF91 then
_0x44B5.voteVotedForSig = nil
_0x44B5.autoVoteToken = (_0x44B5.autoVoteToken or 0) + 1
local _0x01ED = _0x44B5.autoVoteToken
task.spawn(function() pcall(_0x44B5.autoVoteLoop, _0x01ED) end)
else
_0x44B5.autoVoteToken = (_0x44B5.autoVoteToken or 0) + 1
if not _0xC217.mapVoteNotif then _0xFE46() end
end
end,
coinEspClosest = function(val) _0x5B41.coinEspClosest = _0x2786(val, _0x5B41.coinEspClosest) end,
coinEspVisible = function(val) _0x5B41.coinEspVisible = _0x2786(val, _0x5B41.coinEspVisible) end,
coinEspDistance = function(val) _0x5B41.coinEspDistance = math.clamp(tonumber(val) or 150, 20, 500) end,
coinEspCount = function(val) _0x5B41.coinEspCount = math.clamp(math.floor(tonumber(val) or 8), 1, 24) end,
trailEnabled = function(val)
_0x5B41.trailEnabled = _0x2786(val, _0x5B41.trailEnabled)
_0xAEF5()
_0x0507()
end,selectTarget = function(val) _0xFEFF = val end,
flingPower = function(val) _0x5B41.flingPower = tonumber(val) or 950 _0xAEF5() end,
spectateTarget = function(val)
local _0xCF91 = _0x2786(val, _0xC217.spectateTarget)
_0xC217.spectateTarget = _0xCF91
if _0xCF91 then
task.spawn(function()
while _0x26CB() and _0xC217.spectateTarget do
pcall(function()
local _0xB409 = _0xB6C0()
local _0xDCDD = _0xB409 and _0xB409.Character and _0xB409.Character:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if _0xDCDD and workspace.CurrentCamera then
workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
workspace.CurrentCamera.CameraSubject = _0xDCDD
end
end)
task.wait(0.05)
end
local _0x5BCF = _0x5DFE()
if _0x5BCF and workspace.CurrentCamera then workspace.CurrentCamera.CameraSubject = _0x5BCF end
end)
else
local _0x5BCF = _0x5DFE()
if _0x5BCF and workspace.CurrentCamera then workspace.CurrentCamera.CameraSubject = _0x5BCF end
end
end,
loopGoToTarget = function(val)
local _0xCF91 = _0x2786(val, _0xC217.loopGoToTarget)
_0xC217.loopGoToTarget = _0xCF91
if _0xCF91 then
task.spawn(function()
while _0x26CB() and _0xC217.loopGoToTarget do
pcall(function()
local _0xDC97 = _0x1DA7()
local _0xB409 = _0xB6C0()
local _0x047D = _0xB409 and _0xB409.Character and _0xB409.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0xDC97 and _0x047D then _0xDC97.CFrame = _0x047D.CFrame end
end)
task.wait(0.04)
end
end)
end
end,
flingTarget = function(val)
local _0xCF91 = _0x2786(val, _0xC217.flingTarget)
_0xC217.flingTarget = _0xCF91
if _0xCF91 then
_0x9A2C()
task.spawn(function()
while _0x26CB() and _0xC217.flingTarget do
pcall(function()
local _0xDC97 = _0x1DA7()
local _0xB409 = _0xB6C0()
local _0x047D = _0xB409 and _0xB409.Character and _0xB409.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0xDC97 and _0x047D then
local _0xE554 = tonumber(_0x5B41.flingPower) or 950
_0xDC97.CFrame = _0x047D.CFrame * CFrame.new(0, 0, -1.2)
_0xDC97.AssemblyAngularVelocity = Vector3.new(0, 99999, 0)
_0xDC97.AssemblyLinearVelocity = Vector3.new(_0xE554, _0xE554 * 0.75, _0xE554)
end
end)
task.wait(0.03)
end
if not _0xC217.touchFling then
_0xF460()
end
end)
elseif not _0xC217.touchFling then
_0xF460()
end
end,
touchFling = function(val)
local _0xCF91 = _0x2786(val, _0xC217.touchFling)
_0xC217.touchFling = _0xCF91
if _0xCF91 then
_0x9A2C()
elseif not _0xC217.flingTarget then
_0xF460()
end
end,
clickFling = function(val)
local _0xCF91 = _0x2786(val, _0xC217.clickFling)
_0xC217.clickFling = _0xCF91
if _0x8307 then _0x8307:Disconnect() _0x8307 = nil end
if _0xCF91 then
_0x8307 = _0xD581.InputBegan:Connect(function(input, _0x9EF5)
if _0x9EF5 or not _0xC217.clickFling then return end
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
local _0x8C8A = workspace.CurrentCamera
local _0xDC97 = _0x1DA7()
if _0x8C8A and _0xDC97 then
local _0xA1A6 = _0x8C8A:ViewportPointToRay(input.Position.X, input.Position.Y)
local _0xB49C = workspace:Raycast(_0xA1A6.Origin, _0xA1A6.Direction * 500)
if _0xB49C and _0xB49C.Instance then
local _0x37E3 = _0xB49C.Instance:FindFirstAncestorOfClass(string.char(77,111,100,101,108))
local _0x8F16 = _0x37E3 and _0x41E6:GetPlayerFromCharacter(_0x37E3)
local _0x047D = _0x8F16 and _0x8F16 ~= _0x14F3 and _0x8F16.Character and _0x8F16.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0x047D then
local _0xE554 = tonumber(_0x5B41.flingPower) or 950
_0xDC97.CFrame = _0x047D.CFrame
_0xDC97.AssemblyAngularVelocity = Vector3.new(0, 99999, 0)
_0xDC97.AssemblyLinearVelocity = Vector3.new(_0xE554, _0xE554 * 0.75, _0xE554)
end
end
end
end
end)
end
end,
orbitTarget = function(val)
local _0xCF91 = _0x2786(val, _0xC217.orbitTarget)
_0xC217.orbitTarget = _0xCF91
if _0xCF91 then
task.spawn(function()
local _0x05D1 = 0
while _0x26CB() and _0xC217.orbitTarget do
pcall(function()
local _0xDC97 = _0x1DA7()
local _0xB409 = _0xB6C0()
local _0x047D = _0xB409 and _0xB409.Character and _0xB409.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0xDC97 and _0x047D then
_0x05D1 = _0x05D1 + 0.08 * (tonumber(_0x5B41.orbitSpeed) or 4.5)
local _0x6FD0 = tonumber(_0x5B41.orbitRadius) or 10
local _0x3BD2 = _0x047D.Position + Vector3.new(math.cos(_0x05D1) * _0x6FD0, 0, math.sin(_0x05D1) * _0x6FD0)
_0xDC97.CFrame = CFrame.lookAt(_0x3BD2, _0x047D.Position)
end
end)
task.wait(0.02)
end
end)
end
end,
bombTarget = function(val)
local _0xCF91 = _0x2786(val, _0xC217.bombTarget)
_0xC217.bombTarget = _0xCF91
if _0xCF91 then
task.spawn(function()
while _0x26CB() and _0xC217.bombTarget do
pcall(function()
local _0xD46A = _0xB6C0()
local _0x047D = _0xD46A and _0xD46A.Character and _0xD46A.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0xA522 = _0x1C2A()
if _0x047D and _0xA522 then
_0xA522.CFrame = _0x047D.CFrame
_0xA522.AssemblyLinearVelocity = Vector3.new(650, 850, 650)
end
end)
task.wait(0.06)
end
end)
end
end,
tpTarget = function()
local _0xDC97 = _0x1DA7()
local _0xB409 = _0xB6C0()
local _0x047D = _0xB409 and _0xB409.Character and _0xB409.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0xDC97 and _0x047D then _0xB54E(_0x047D.CFrame) end
end,
selectedEmote = function(val) _0x5B41.selectedEmote = tostring(val orstring.char(100,97,98)) _0xAEF5() end,
playEmoteOnce = function() _0x3CDC(_0x5B41.selectedEmote) end,
autoEmote = function(val)
local _0xCF91 = _0x2786(val, _0xC217.autoEmote)
_0xC217.autoEmote = _0xCF91
if _0xCF91 then
task.spawn(function()
while _0x26CB() and _0xC217.autoEmote do
pcall(_0x3CDC, _0x5B41.selectedEmote orstring.char(100,97,98))
task.wait(1.5)
end
end)
end
end,
selectedToy = function(val) _0x5B41.selectedToy = tostring(val orstring.char(80,114,97,110,107,66,111,109,98)) _0xAEF5() end,
useToyOnce = function() _0x442A(_0x5B41.selectedToy) end,
autoToy = function(val)
local _0xCF91 = _0x2786(val, _0xC217.autoToy)
_0xC217.autoToy = _0xCF91
if _0xCF91 then
task.spawn(function()
while _0x26CB() and _0xC217.autoToy do
_0x442A(_0x5B41.selectedToy)
task.wait(1.2)
end
end)
end
end,
fakeKorblox = function(val)
local _0xCF91 = _0x2786(val, _0xC217.fakeKorblox)
_0xC217.fakeKorblox = _0xCF91
_0x584E(_0xCF91)
end,
fakeHeadless = function(val)
local _0xCF91 = _0x2786(val, _0xC217.fakeHeadless)
_0xC217.fakeHeadless = _0xCF91
_0x0339(_0xCF91)
end,
walkSpeedVal = function(val) _0x5B41.walkSpeedVal = tonumber(val) or 16 _0xAEF5() end,
walkSpeed = function(val)
local _0xCF91 = _0x2786(val, _0xC217.walkSpeed)
_0xC217.walkSpeed = _0xCF91
if _0xCF91 then
task.spawn(function()
while _0x26CB() and _0xC217.walkSpeed do
_0xC2AE(_0x5B41.walkSpeedVal, nil)
task.wait(0.05)
end
_0xC2AE(16, nil)
end)
else
_0xC2AE(16, nil)
end
end,
jumpPowerVal = function(val) _0x5B41.jumpPowerVal = tonumber(val) or 50 _0xAEF5() end,
jumpPower = function(val)
local _0xCF91 = _0x2786(val, _0xC217.jumpPower)
_0xC217.jumpPower = _0xCF91
if _0xCF91 then
task.spawn(function()
while _0x26CB() and _0xC217.jumpPower do
_0xC2AE(nil, _0x5B41.jumpPowerVal)
task.wait(0.05)
end
_0xC2AE(nil, 50)
end)
else
_0xC2AE(nil, 50)
end
end,
infiniteJump = function(val)
local _0xCF91 = _0x2786(val, _0xC217.infiniteJump)
_0xC217.infiniteJump = _0xCF91
if _0xA2C5 then _0xA2C5:Disconnect() _0xA2C5 = nil end
if _0xCF91 then
_0xA2C5 = _0xD581.JumpRequest:Connect(function()
local _0xDCDD = _0x5DFE()
if _0xDCDD then _0xDCDD:ChangeState(Enum.HumanoidStateType.Jumping) end
end)
end
end,
noclip = function(val)
if _0x8C6F and val ~= true then
_0xC217.noclip = false
_0x0BD7()
return
end
local _0xCF91 = _0x2786(val, _0xC217.noclip)
_0xC217.noclip = _0xCF91
_0x2F24()
if not _0xCF91 then
_0x44B5.wasForced = false
_0x0BD7()
end
end,
invisibleFe = function(val)
local _0xCF91 = _0x2786(val, _0x953F)
_0x953F = _0xCF91
if _0xCF91 then
pcall(function()
local _0xDC97 = _0x1DA7()
local _0xA41B = _0x526D()
if not _0xDC97 or not _0xA41B then return end
local _0x789E = _0xDC97.CFrame
_0xA41B:MoveTo(Vector3.new(-25, 6000, 100))
task.wait(0.35)
local _0xF06A = Instance.new(string.char(83,101,97,116))
_0xF06A.Anchored = false
_0xF06A.CanCollide = false
_0xF06A.Name =string.char(105,110,118,105,115,99,104,97,105,114)_0xF06A.Transparency = 1
_0xF06A.Position = Vector3.new(-25.95, 84, 3537.55)
_0xF06A.Parent = workspace
local _0xCAC7 = Instance.new(string.char(87,101,108,100))
_0xCAC7.Part0 = _0xF06A
_0xCAC7.Part1 = _0xDC97
_0xCAC7.Parent = _0xF06A
task.wait()
_0xF06A.CFrame = _0x789E
end)
else
local _0x1F6C = workspace:FindFirstChild(string.char(105,110,118,105,115,99,104,97,105,114))
if _0x1F6C then pcall(function() _0x1F6C:Destroy() end) end
end
end,
antiFling = function(val)
_0xC217.antiFling = _0x2786(val, _0xC217.antiFling)
_0x44B5.setAntiFling(_0xC217.antiFling)
end,
rideRcCar = function(val)
local _0xCF91 = _0x2786(val, _0xC217.rcActive)
_0xC217.rcActive = _0xCF91
if _0xCF91 then
task.spawn(function()
while _0x26CB() and _0xC217.rcActive do
if _0x5029() then _0xE7EC() end
task.wait(0.25)
end
_0x84BB()
end)
else
_0x84BB()
end
end,
roleNotif = function(val)
local _0xCF91 = _0x2786(val, _0xC217.roleNotif)
_0xC217.roleNotif = _0xCF91
_0xBE2D = nil
if _0xCF91 and _0x14F3 then
local _0x6FD0 = _0x2DF7(_0x14F3)
if _0x6FD0 then
_0xBE2D = _0x6FD0
_0x61EF(_0x6FD0)
end
end
end,
renderOffFocus = function(val)
local _0xCF91 = _0x2786(val, _0xC217.renderOffFocus)
_0xC217.renderOffFocus = _0xCF91
if _0xA12E then _0xA12E:Disconnect() _0xA12E = nil end
if _0xAB30 then _0xAB30:Disconnect() _0xAB30 = nil end
if _0xCF91 then
_0xA12E = _0xD581.WindowFocusReleased:Connect(function()
if _0xC217.renderOffFocus then pcall(function() _0x330D:Set3dRenderingEnabled(false) end) end
end)
_0xAB30 = _0xD581.WindowFocused:Connect(function()
pcall(function() _0x330D:Set3dRenderingEnabled(true) end)
end)
else
pcall(function() _0x330D:Set3dRenderingEnabled(true) end)
end
end,
mapVoteNotif = function(val)
local _0xCF91 = _0x2786(val, _0xC217.mapVoteNotif)
_0xC217.mapVoteNotif = _0xCF91
if _0xCF91 then
task.spawn(function()
while _0x26CB() and _0xC217.mapVoteNotif do
pcall(_0xA190)
task.wait(0.9)
end
_0xFE46()
end)
else
_0xFE46()
end
end,optRemoveTextures = function()
_0xBA97()
_0x378E(string.char(79,112,116,105,109,105,122,101,114),string.char(82,101,109,111,118,101,100,32,116,101,120,116,117,114,101,115,32,38,32,100,101,99,97,108,115))
end,
optRemoveParticles = function()
_0xF992()
_0x378E(string.char(79,112,116,105,109,105,122,101,114),string.char(68,105,115,97,98,108,101,100,32,112,97,114,116,105,99,108,101,32,101,102,102,101,99,116,115))
end,
optRemoveShadows = function()
_0x2728()
_0x378E(string.char(79,112,116,105,109,105,122,101,114),string.char(68,105,115,97,98,108,101,100,32,115,104,97,100,111,119,115,32,38,32,114,101,102,108,101,99,116,105,111,110,115))
end,
optLowQuality = function(val)
_0x5B41.optLowQuality = _0x2786(val, _0x5B41.optLowQuality)
_0xAEF5()
if _0x5B41.optLowQuality then _0x323D(true) end
end,
optFpsTarget = function(val)
_0x5B41.optFpsTarget = tonumber(val) or 9999
_0xAEF5()
if _0x5B41.optFpsCapEnabled then _0x49AC(_0x5B41.optFpsTarget) end
end,
optFpsCapEnabled = function(val)
_0x5B41.optFpsCapEnabled = _0x2786(val, _0x5B41.optFpsCapEnabled)
_0xAEF5()
if _0x5B41.optFpsCapEnabled then
_0x49AC(_0x5B41.optFpsTarget)
else
_0x49AC(9999)
end
end,
antiAfk = function(val)
local _0xCF91 = _0x2786(val, _0xC217.antiAfk)
_0xC217.antiAfk = _0xCF91
if _0x1E44 then _0x1E44:Disconnect() _0x1E44 = nil end
if _0xCF91 and _0x14F3 then
_0x1E44 = _0x14F3.Idled:Connect(function()
if not _0xC217.antiAfk then return end
pcall(function()
_0x9896:CaptureController()
_0x9896:ClickButton2(Vector2.new(0, 0), workspace.CurrentCamera and workspace.CurrentCamera.CFrame or CFrame.new())
end)
end)
end
end,
antiScam = function(val)
local _0xCF91 = _0x2786(val, _0xC217.antiScam)
_0xC217.antiScam = _0xCF91
if _0x44B5.antiScamConn then
pcall(function() _0x44B5.antiScamConn:Disconnect() end)
_0x44B5.antiScamConn = nil
end
if not _0xCF91 then return end
local _0xF5FB = _0xCC33:FindFirstChild(string.char(84,114,97,100,101))
local _0xDEA6 = _0xF5FB and _0xF5FB:FindFirstChild(string.char(68,101,99,108,105,110,101,84,114,97,100,101))
local _0x7307 = _0xF5FB and _0xF5FB:FindFirstChild(string.char(85,112,100,97,116,101,84,114,97,100,101))
if not (_0xDEA6 and _0xDEA6:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) and _0x7307 and _0x7307:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116))) then
_0xC217.antiScam = false
_0xDD01(string.char(91,117,100,97,93,32,65,110,116,105,32,83,99,97,109,58,32,116,114,97,100,101,32,114,101,109,111,116,101,115,32,110,111,116,32,102,111,117,110,100,32,105,110,32,82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101,46,84,114,97,100,101))
_0x378E(string.char(65,110,116,105,32,83,99,97,109),string.char(84,114,97,100,101,32,114,101,109,111,116,101,115,32,110,111,116,32,102,111,117,110,100))
return
end
pcall(function() _0xDEA6:FireServer() end)
_0x44B5.antiScamConn = _0x44B5.track(_0x7307.OnClientEvent:Connect(function()
if not _0xC217.antiScam then return end
pcall(function() _0xDEA6:FireServer() end)
if os.clock() - (_0x44B5.antiScamNotifyAt or 0) > 5 then
_0x44B5.antiScamNotifyAt = os.clock()
_0x378E(string.char(65,110,116,105,32,83,99,97,109),string.char(68,101,99,108,105,110,101,100,32,97,32,116,114,97,100,101,32,117,112,100,97,116,101))
end
end))
end,
rejoin = function()
pcall(function()
if _0x14F3 then _0x70D7:Teleport(game.PlaceId, _0x14F3) end
end)
end,
serverHop = function()
pcall(function()
local _0x7C96 = _0x282B(string.format(string.char(104,116,116,112,115,58,47,47,103,97,109,101,115,46,114,111,98,108,111,120,46,99,111,109,47,118,49,47,103,97,109,101,115,47,37,100,47,115,101,114,118,101,114,115,47,80,117,98,108,105,99,63,115,111,114,116,79,114,100,101,114,61,65,115,99,38,108,105,109,105,116,61,49,48,48), game.PlaceId))
if _0x7C96 and _0x14F3 then
local _0x2037 = _0x3105:JSONDecode(_0x7C96)
if _0x2037 and type(_0x2037.data) ==string.char(116,97,98,108,101)then
for _0xB7B4, srv in ipairs(_0x2037.data) do
if srv.id ~= game.JobId and (srv.playing or 0) < (srv.maxPlayers or 0) then
_0x70D7:TeleportToPlaceInstance(game.PlaceId, srv.id, _0x14F3)
return
end
end
end
end
if _0x14F3 then _0x70D7:Teleport(game.PlaceId, _0x14F3) end
end)
end,
joinSmallServer = function()
pcall(function()
local _0x7C96 = _0x282B(string.format(string.char(104,116,116,112,115,58,47,47,103,97,109,101,115,46,114,111,98,108,111,120,46,99,111,109,47,118,49,47,103,97,109,101,115,47,37,100,47,115,101,114,118,101,114,115,47,80,117,98,108,105,99,63,115,111,114,116,79,114,100,101,114,61,65,115,99,38,108,105,109,105,116,61,49,48,48), game.PlaceId))
if _0x7C96 and _0x14F3 then
local _0x2037 = _0x3105:JSONDecode(_0x7C96)
if _0x2037 and type(_0x2037.data) ==string.char(116,97,98,108,101)then
local _0x36F9 = nil
for _0xB7B4, srv in ipairs(_0x2037.data) do
local _0xF968 = tonumber(srv.playing) or 0
local _0x903B = tonumber(srv.maxPlayers) or 0
if srv.id ~= game.JobId and _0xF968 > 0 and _0xF968 < _0x903B then
if not _0x36F9 or _0xF968 < (tonumber(_0x36F9.playing) or 999999) then
_0x36F9 = srv
end
end
end
if _0x36F9 then
_0x70D7:TeleportToPlaceInstance(game.PlaceId, _0x36F9.id, _0x14F3)
return
end
end
end
_0x378E(string.char(83,101,114,118,101,114,32,84,111,111,108,115),string.char(78,111,32,115,109,97,108,108,101,114,32,112,117,98,108,105,99,32,115,101,114,118,101,114,32,102,111,117,110,100))
end)
end,
copyJobId = function()
local _0xE11C = tostring(game.JobId or"")
if _0x44A6 and _0xE11C ~=""then
pcall(_0x44A6, _0xE11C)
end
_0x378E(string.char(74,111,98,32,73,68), _0xE11C ~=""and _0xE11C orstring.char(83,116,117,100,105,111,32,47,32,76,111,99,97,108))
end,_0xAEF5 = function(val)
_0x5B41.autoSaveEnabled = _0x2786(val, _0x5B41.autoSaveEnabled)
_0xEF71()
end,
}local _0x8569 = {
conns = {},
fly = false, flySpeed = 60,
_0xF8A0 = false, spinSpeed = 20,
clickTp = false,
camFov = false, camFovVal = 90,
}
local function _0x3502(_0x7D41) table.insert(_0x8569.conns, _0x7D41) return _0x7D41 end
local function _0x76F1()
local _0xDC97 = _0x1DA7()
if _0xDC97 then
for _0xB7B4, _0x096E in ipairs({string.char(95,85,100,97,70,108,121,66,86),string.char(95,85,100,97,70,108,121,66,71),string.char(95,85,100,97,70,108,121)}) do
local _0x46E5 = _0xDC97:FindFirstChild(_0x096E)
if _0x46E5 then _0x46E5:Destroy() end
end
end
if _0x44B5.flyPlatformStood then
_0x44B5.flyPlatformStood = false
local _0xDCDD = _0x5DFE()
if _0xDCDD then _0xDCDD.PlatformStand = false end
end
end
local function _0xB450()
local _0xDC97 = _0x1DA7()
local _0x46E5 = _0xDC97 and _0xDC97:FindFirstChild(string.char(95,85,100,97,83,112,105,110))
if _0x46E5 then _0x46E5:Destroy() end
end
function _0x44B5.getMoveVector(_0xDCDD, _0x8C8A)
local _0x94DC = _0x44B5.controlModule
if _0x94DC == nil or (_0x94DC == false and os.clock() - (_0x44B5.cmTried or 0) > 5) then
_0x44B5.cmTried = os.clock()
_0x44B5.controlModule = false
pcall(function()
local _0x20EF = _0x14F3:FindFirstChild(string.char(80,108,97,121,101,114,83,99,114,105,112,116,115))
local _0x7096 = _0x20EF and _0x20EF:FindFirstChild(string.char(80,108,97,121,101,114,77,111,100,117,108,101))
local _0xEC34 = _0x7096 and _0x7096:FindFirstChild(string.char(67,111,110,116,114,111,108,77,111,100,117,108,101))
if _0xEC34 then _0x44B5.controlModule = require(_0xEC34) end
end)
_0x94DC = _0x44B5.controlModule
end
if _0x94DC then
local _0x4B80, _0x15D0 = pcall(function() return _0x94DC:GetMoveVector() end)
if _0x4B80 and typeof(_0x15D0) ==string.char(86,101,99,116,111,114,51)then return _0x15D0 end
end
local _0xA78D = _0xDCDD.MoveDirection
if _0xA78D.Magnitude < 0.05 then return Vector3.zero end
local _0x6B81, _0xF10A = _0x8C8A.CFrame.LookVector, _0x8C8A.CFrame.RightVector
local _0x5923, _0x7F86 = Vector3.new(_0x6B81.X, 0, _0x6B81.Z), Vector3.new(_0xF10A.X, 0, _0xF10A.Z)
local _0x606F = (_0x5923.Magnitude > 0.001) and _0xA78D:Dot(_0x5923.Unit) or 0
local _0xAD9C = (_0x7F86.Magnitude > 0.001) and _0xA78D:Dot(_0x7F86.Unit) or 0
return Vector3.new(_0xAD9C, 0, -_0x606F)
end
_0x3502(_0x330D.Heartbeat:Connect(function()
if not _0x26CB() then return end
if not _0x8569.camFov and not _0x8569.fly and not _0x8569.spin then return end
local _0x8C8A = workspace.CurrentCamera
if _0x8569.camFov and _0x8C8A then
_0x8C8A.FieldOfView = _0x8569.camFovVal
end
if _0x8569.fly then
local _0xDC97, _0xDCDD = _0x1DA7(), _0x5DFE()
if _0xDC97 and _0xDCDD and _0xDCDD.Health > 0 and _0x8C8A then
local _0xAB85 = _0xDC97:FindFirstChild(string.char(95,85,100,97,70,108,121,66,86))
if not _0xAB85 then
_0xAB85 = Instance.new(string.char(66,111,100,121,86,101,108,111,99,105,116,121))
_0xAB85.Name =string.char(95,85,100,97,70,108,121,66,86)_0xAB85.MaxForce = Vector3.new(9e9, 9e9, 9e9)
_0xAB85.Velocity = Vector3.zero
_0xAB85.Parent = _0xDC97
end
local _0xB862 = _0xDC97:FindFirstChild(string.char(95,85,100,97,70,108,121,66,71))
if not _0xB862 then
_0xB862 = Instance.new(string.char(66,111,100,121,71,121,114,111))
_0xB862.Name =string.char(95,85,100,97,70,108,121,66,71)_0xB862.P = 9e4
_0xB862.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
_0xB862.CFrame = _0xDC97.CFrame
_0xB862.Parent = _0xDC97
end
if not _0xDCDD.PlatformStand then _0xDCDD.PlatformStand = true end
_0x44B5.flyPlatformStood = true
local _0xA7BF = _0x44B5.getMoveVector(_0xDCDD, _0x8C8A)
local _0x97A5, _0xB527 = -_0xA7BF.Z, _0xA7BF.X
local _0x9083 = 0
if _0xD581:IsKeyDown(Enum.KeyCode.E) then _0x9083 = _0x9083 + 1 end
if _0xD581:IsKeyDown(Enum.KeyCode.Q) then _0x9083 = _0x9083 - 1 end
if math.abs(_0x97A5) > 0.01 or math.abs(_0xB527) > 0.01 or _0x9083 ~= 0 then
local _0xB1CE = _0x8C8A.CFrame
_0xAB85.Velocity = (_0xB1CE.LookVector * _0x97A5 + ((_0xB1CE * CFrame.new(_0xB527, (_0x97A5 + _0x9083) * 0.2, 0)).Position - _0xB1CE.Position)) * _0x8569.flySpeed
else
_0xAB85.Velocity = Vector3.zero
end
_0xB862.CFrame = _0x8C8A.CFrame
end
end
if _0x8569.spin then
local _0xDC97 = _0x1DA7()
if _0xDC97 then
local _0x818F = _0xDC97:FindFirstChild(string.char(95,85,100,97,83,112,105,110))
if not _0x818F then
_0x818F = Instance.new(string.char(66,111,100,121,65,110,103,117,108,97,114,86,101,108,111,99,105,116,121))
_0x818F.Name =string.char(95,85,100,97,83,112,105,110)_0x818F.MaxTorque = Vector3.new(0, math.huge, 0)
_0x818F.P = 1e5
_0x818F.Parent = _0xDC97
end
local _0x09AB = Vector3.new(0, _0x8569.spinSpeed, 0)
if _0x818F.AngularVelocity ~= _0x09AB then _0x818F.AngularVelocity = _0x09AB end
end
end
end))
local _0xB78E = {}
_0x3502(_0xD581.InputBegan:Connect(function(input, processed)
if processed or not _0x8569.clickTp then return end
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xB78E[input] = { _0x3BD2 = input.Position, _0xB409 = os.clock() }
end
end))
_0x3502(_0xD581.InputEnded:Connect(function(input)
local _0x7ECC = _0xB78E[input]
_0xB78E[input] = nil
if not _0x7ECC or not _0x8569.clickTp or not _0x26CB() then return end
if (input.Position - _0x7ECC.pos).Magnitude > 12 or (os.clock() - _0x7ECC.t) > 0.3 then return end
local _0x8C8A = workspace.CurrentCamera
if not _0x8C8A then return end
local _0xA1A6 = _0x8C8A:ScreenPointToRay(input.Position.X, input.Position.Y)
local _0xBBA3 = RaycastParams.new()
_0xBBA3.FilterType = Enum.RaycastFilterType.Exclude
local _0xDFC7 = _0x526D()
if _0xDFC7 then _0xBBA3.FilterDescendantsInstances = { _0xDFC7 } end
local _0xB49C = workspace:Raycast(_0xA1A6.Origin, _0xA1A6.Direction * 2000, _0xBBA3)
if _0xB49C then _0xB54E(CFrame.new(_0xB49C.Position)) end
end))
local function _0xF565(itemName, _0xA82B)
local _0x26C2 = _0x50C4(itemName)
local _0x8F16 = _0x26C2 and _0x41E6:FindFirstChild(_0x26C2)
local _0xDC97 = _0x8F16 and _0x8F16 ~= _0x14F3 and _0x8F16.Character and _0x8F16.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0xDC97 then
_0xB54E(_0xDC97.CFrame)
else
_0x378E(string.char(117,100,97), _0xA82B ..string.char(32,110,111,116,32,102,111,117,110,100))
end
end
_0x666E.orbitRadius = function(val) _0x5B41.orbitRadius = tonumber(val) or 10 _0xAEF5() end
_0x666E.orbitSpeed = function(val) _0x5B41.orbitSpeed = tonumber(val) or 4.5 _0xAEF5() end
_0x666E.flyEnabled = function(val)
_0x8569.fly = (val == true)
_0x44B5.flyOn = _0x8569.fly
if not _0x8569.fly then _0x76F1() end
end
_0x666E.flySpeed = function(val) _0x8569.flySpeed = tonumber(val) or 60 end
_0x666E.spinEnabled = function(val)
_0x8569.spin = (val == true)
_0x44B5.spinOn = _0x8569.spin
if not _0x8569.spin then _0xB450() end
end
_0x666E.spinSpeed = function(val) _0x8569.spinSpeed = math.clamp(tonumber(val) or 20, 1, 100) end
_0x666E.clickTp = function(val) _0x8569.clickTp = (val == true) end
_0x666E.camFovEnabled = function(val) _0x8569.camFov = (val == true) end
_0x666E.camFov = function(val) _0x8569.camFovVal = tonumber(val) or 90 end
_0x666E.maxZoom = function(val)
pcall(function() _0x14F3.CameraMaxZoomDistance = tonumber(val) or 128 end)
end
_0x666E.tpMurderer = function() _0xF565(string.char(75,110,105,102,101),string.char(77,117,114,100,101,114,101,114)) end
_0x666E.tpSheriff = function() _0xF565(string.char(71,117,110),string.char(83,104,101,114,105,102,102)) end
_0x666E.equipKnife = function()
if not _0xEF55(string.char(75,110,105,102,101)) then _0x378E(string.char(117,100,97),string.char(78,111,32,107,110,105,102,101,32,116,111,32,101,113,117,105,112)) end
end
_0x666E.equipGun = function()
if not _0xEF55(string.char(71,117,110)) then _0x378E(string.char(117,100,97),string.char(78,111,32,103,117,110,32,116,111,32,101,113,117,105,112)) end
end
_0x666E.resetChar = function()
local _0xDCDD = _0x5DFE()
if _0xDCDD then _0xDCDD.Health = 0 end
end
_0x666E.unloadUda = function()
_0x9F02._UDA_RUN_TOKEN = {}
for _0x2B60 in pairs(_0xC217) do _0xC217[_0x2B60] = false end
_0x5B41.espBox, _0x5B41.espSkeleton, _0x5B41.espTracers, _0x5B41.espGun, _0x5B41.espXray = false, false, false, false, false
_0x5B41.trailEnabled, _0x5B41.fovEnabled, _0x5B41.cursorEnabled = false, false, false
_0x8569.fly, _0x8569.clickTp, _0x8569.camFov, _0x8569.spin = false, false, false, false
_0x953F = false
local function _0x0ABE(_0xAEBD, ...) pcall(_0xAEBD, ...) end
_0x0ABE(_0x76F1)
_0x0ABE(_0xB450)
_0x0ABE(_0xF460)
_0x0ABE(_0x84BB)
_0x0ABE(_0x81DF)
_0x0ABE(_0xECFE)
_0x0ABE(_0x6108)
_0x0ABE(_0x5A78)
_0x0ABE(_0xFE46)
_0x0ABE(_0x7903, false)
_0x0ABE(_0x0507)
_0x0ABE(_0x584E, false)
_0x0ABE(_0x0339, false)
_0x0ABE(_0xC2AE, 16, 50)
_0x0ABE(_0x0BD7)
_0x0ABE(_0x67D0)
_0x0ABE(_0xF14A)
_0x0ABE(_0x70A2, false)
_0x0ABE(_0x3370)
_0x0ABE(function() _0x330D:Set3dRenderingEnabled(true) end)
_0x0ABE(function() if _0x0ADD then _0x0ADD:Destroy() _0x0ADD = nil end end)
_0x0ABE(function()
local _0xDCDD = _0x5DFE()
if _0xDCDD and workspace.CurrentCamera then workspace.CurrentCamera.CameraSubject = _0xDCDD end
end)
_0x0ABE(function()
local _0x8C3A = workspace:FindFirstChild(string.char(105,110,118,105,115,99,104,97,105,114))
if _0x8C3A then _0x8C3A:Destroy() end
end)
_0x0ABE(function()
for _0xB7B4, _0x096E in ipairs({string.char(95,85,100,97,65,117,114,97,67,105,114,99,108,101,70,111,108,100,101,114),string.char(95,85,100,97,83,116,101,97,108,116,104,70,108,111,111,114),string.char(95,85,100,97,71,114,111,117,110,100,70,111,103)}) do
local _0x46E5 = workspace:FindFirstChild(_0x096E)
if _0x46E5 then _0x46E5:Destroy() end
end
end)
_0x0ABE(function()
for _0xB7B4, _0x096E in ipairs({string.char(95,85,100,97,66,108,117,114),string.char(95,85,100,97,68,101,112,116,104,79,102,70,105,101,108,100),string.char(95,85,100,97,66,108,111,111,109),string.char(95,85,100,97,83,117,110,82,97,121,115),string.char(95,85,100,97,67,111,108,111,114,67,111,114,114,101,99,116,105,111,110),string.char(95,85,100,97,65,116,109,111,115,112,104,101,114,101)}) do
local _0x46E5 = _0x2F72:FindFirstChild(_0x096E)
if _0x46E5 then _0x46E5:Destroy() end
end
end)
_0x0ABE(function()
local _0x1670 = _0x44B5.snap
if not _0x1670 then return end
_0x2F72.Brightness, _0x2F72.ExposureCompensation = _0x1670.brightness, _0x1670.exposure
_0x2F72.ClockTime, _0x2F72.FogEnd = _0x1670.clock, _0x1670.fogEnd
_0x2F72.FogColor, _0x2F72.Ambient = _0x1670.fogColor, _0x1670.ambient
if _0x1670.fov and workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView = _0x1670.fov end
if _0x1670.zoom then _0x14F3.CameraMaxZoomDistance = _0x1670.zoom end
end)
for _0xB7B4, _0x7D41 in ipairs(_0x8569.conns) do _0x0ABE(function() _0x7D41:Disconnect() end) end
for _0xB7B4, _0x7D41 in ipairs(_0xBDB9) do _0x0ABE(function() _0x7D41:Disconnect() end) end
for _0xB7B4, _0x7D41 in ipairs({ _0xA2C5, _0xA12E, _0xAB30, _0x1E44, _0x8307, _0x883B, _0xCD09 }) do
_0x0ABE(function() _0x7D41:Disconnect() end)
end
_0x0ABE(function() _0x5E01:Destroy() end)
_0x0ABE(function() _0x951F:Destroy() end)
_0x0ABE(function() if _0x44B5.dropdownGui then _0x44B5.dropdownGui:Destroy() end end)
_0x0ABE(function() _0xF573:unload_menu() end)
_0x9F02.library = nil_0x9F02._UDA_INSTANCE = nil
endlocal _0x94B4 = (_0xD581.TouchEnabled and not _0xD581.KeyboardEnabled)
or workspace.CurrentCamera.ViewportSize.X < 900
or workspace.CurrentCamera.ViewportSize.Y < 600
local _0x0240 = _0xF573:window({ _0x26C2 =string.char(117,100,97), suffix =""})local _0x7AA4 = true
do
local _0x7808 = _0x0240.toggle_menu
if type(_0x7808) ==string.char(102,117,110,99,116,105,111,110)then
_0x0240.toggle_menu = function(bool)
_0x7AA4 = (bool == true)
_0x7808(bool)
_0xFF09()
task.delay(0.1, _0xFF09)
task.delay(0.5, _0xFF09)
end
end
_0xFF09()
end
local _0xACD6 = true
local _0x6FA7 = {}
local function _0x0745(id, val)
local _0xAEBD = _0x666E[id]
if not _0xAEBD then return end
local _0x0D7D, _0x8FD9 = pcall(_0xAEBD, val)
if not _0x0D7D then _0xDD01(string.char(91,117,100,97,93,32,65,99,116,105,111,110,32,101,114,114,111,114,32,40).. tostring(id) ..string.char(41,58,32).. tostring(_0x8FD9)) end
_0xAEF5()
end
local function _0xC965(id, isToggle)
return function(val)
if _0xACD6 then
if isToggle and val == true then
table.insert(_0x6FA7, function() _0x0745(id, true) end)
end
return
end
_0x0745(id, val)
end
end
local function _0xA86F(id)
if id ==string.char(97,117,116,111,83,97,118,101)then return _0x5B41.autoSaveEnabled end
local _0x15D0 = _0xC217[id]
if _0x15D0 == nil then _0x15D0 = _0x5B41[id] end
return _0x15D0
end
local function _0x68DA(sec, title, id)
local _0xF0D7 = _0xA86F(id) == true
local _0xB409 = sec:toggle({ _0x26C2 = title, flag = id, _0xA86F = _0xF0D7, _0xCF91 = _0xF0D7, type =string.char(116,111,103,103,108,101), seperator = true, callback = _0xC965(id, true) })
_0xF573.config_flags[id] = function(_0x15D0)
_0x15D0 = (_0x15D0 == true)
if (_0xB409.enabled == true) == _0x15D0 then
if _0xC217[id] ~= nil then _0xC217[id] = _0x15D0 end
return
end
_0xB409.enabled = _0x15D0
_0xB409.set(_0x15D0)
end
return _0xB409
end
local _0x084D = Color3.fromRGB(155, 150, 219)
local function _0x94F1(_0x15D0)
local _0xD1CB = string.format(string.char(37,46,52,102), _0x15D0)
_0xD1CB = _0xD1CB:gsub(string.char(48,43,36),""):gsub(string.char(37,46,36),"")
return _0xD1CB
end
local _0x43D4 = nil
_0x3502(_0xD581.InputChanged:Connect(function(input)
local _0x7B1B = _0x43D4
if not _0x7B1B then return end
if input == _0x7B1B.input or (input.UserInputType == Enum.UserInputType.MouseMovement and _0x7B1B.input.UserInputType == Enum.UserInputType.MouseButton1) then
_0x7B1B.move(input.Position.X)
end
end))
_0x3502(_0xD581.InputEnded:Connect(function(input)
local _0x7B1B = _0x43D4
if _0x7B1B and input == _0x7B1B.input then
_0x43D4 = nil
pcall(function() _0x7B1B.scroller.ScrollingEnabled = true end)
end
end))
local function _0x924A(sec, title, id, mn, mx, _0x142E, suffix, def)
suffix = suffix or""_0x142E = _0x142E or 1
local _0x2807 = _0xC965(id, false)
local _0x7A58 = tonumber(def) or tonumber(_0xA86F(id)) or mn
local function _0xF2C9(_0x15D0)
_0x15D0 = math.clamp(_0x15D0, mn, mx)
_0x15D0 = math.floor((_0x15D0 - mn) / _0x142E + 0.5) * _0x142E + mn
return math.clamp(tonumber(_0x94F1(_0x15D0)) or mn, mn, mx)
end
_0x7A58 = _0xF2C9(_0x7A58)
local _0x9054 = Instance.new(string.char(70,114,97,109,101))
_0x9054.Name =string.char(0)_0x9054.BackgroundTransparency = 1
_0x9054.BorderSizePixel = 0
_0x9054.Size = UDim2.new(1, 0, 0, 42)
_0x9054.Parent = sec.items[string.char(101,108,101,109,101,110,116,115)]
local _0xA82B = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xA82B.Name =string.char(0)_0xA82B.BackgroundTransparency = 1
_0xA82B.Position = UDim2.new(0, 5, 0, 0)
_0xA82B.Size = UDim2.new(1, -75, 0, 20)
_0xA82B.Font = Enum.Font.GothamMedium
_0xA82B.TextSize = _0x94B4 and 13 or 15
_0xA82B.TextColor3 = Color3.fromRGB(245, 245, 245)
_0xA82B.TextXAlignment = Enum.TextXAlignment.Left
_0xA82B.TextTruncate = Enum.TextTruncate.AtEnd
_0xA82B.Text = title
_0xA82B.Parent = _0x9054
local _0x9B70 = Instance.new(string.char(84,101,120,116,66,111,120))
_0x9B70.Name =string.char(0)_0x9B70.AnchorPoint = Vector2.new(1, 0)
_0x9B70.Position = UDim2.new(1, 0, 0, 0)
_0x9B70.Size = UDim2.new(0, 68, 0, 20)
_0x9B70.BackgroundColor3 = Color3.fromRGB(33, 33, 35)
_0x9B70.BorderSizePixel = 0
_0x9B70.Font = Enum.Font.GothamMedium
_0x9B70.TextSize = _0x94B4 and 12 or 14
_0x9B70.TextColor3 = Color3.fromRGB(215, 215, 220)
_0x9B70.ClearTextOnFocus = true
_0x9B70.TextTruncate = Enum.TextTruncate.AtEnd
_0x9B70.Parent = _0x9054
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x9B70).CornerRadius = UDim.new(0, 4)
local _0xBE5E = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xBE5E.Name =string.char(0)_0xBE5E.Text =""_0xBE5E.AutoButtonColor = false
_0xBE5E.BackgroundTransparency = 1
_0xBE5E.BorderSizePixel = 0
_0xBE5E.Position = UDim2.new(0, 5, 0, 22)
_0xBE5E.Size = UDim2.new(1, -12, 0, 20)
_0xBE5E.Parent = _0x9054
local _0xB1BC = Instance.new(string.char(70,114,97,109,101))
_0xB1BC.Name =string.char(0)_0xB1BC.AnchorPoint = Vector2.new(0, 0.5)
_0xB1BC.Position = UDim2.new(0, 0, 0.5, 0)
_0xB1BC.Size = UDim2.new(1, 0, 0, 4)
_0xB1BC.BackgroundColor3 = Color3.fromRGB(33, 33, 35)
_0xB1BC.BorderSizePixel = 0
_0xB1BC.Parent = _0xBE5E
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xB1BC).CornerRadius = UDim.new(0, 999)
local _0xB284 = Instance.new(string.char(70,114,97,109,101))
_0xB284.Name =string.char(0)_0xB284.Size = UDim2.new(0, 0, 1, 0)
_0xB284.BackgroundColor3 = _0x084D
_0xB284.BorderSizePixel = 0
_0xB284.Parent = _0xB1BC
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xB284).CornerRadius = UDim.new(0, 999)
local _0x1B9D = Instance.new(string.char(70,114,97,109,101))
_0x1B9D.Name =string.char(0)_0x1B9D.AnchorPoint = Vector2.new(0.5, 0.5)
_0x1B9D.Position = UDim2.new(1, 0, 0.5, 0)
_0x1B9D.Size = UDim2.fromOffset(14, 14)
_0x1B9D.BackgroundColor3 = Color3.fromRGB(244, 244, 244)
_0x1B9D.BorderSizePixel = 0
_0x1B9D.Parent = _0xB284
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x1B9D).CornerRadius = UDim.new(0, 999)
local _0x401B = Instance.new(string.char(70,114,97,109,101))
_0x401B.Name =string.char(0)_0x401B.BackgroundColor3 = Color3.fromRGB(36, 36, 37)
_0x401B.BorderSizePixel = 0
_0x401B.Size = UDim2.new(1, 0, 0, 1)
_0x401B.Parent = sec.items[string.char(101,108,101,109,101,110,116,115)]
local function _0xA267()
local _0x835F = (mx > mn) and ((_0x7A58 - mn) / (mx - mn)) or 0
_0xB284.Size = UDim2.new(_0x835F, 0, 1, 0)
_0x9B70.Text = _0x94F1(_0x7A58) .. suffix
end
local function _0x8D66(_0x15D0, silent)
_0x15D0 = tonumber(_0x15D0)
if not _0x15D0 then _0xA267() return end
_0x7A58 = _0xF2C9(_0x15D0)
_0xA267()
_0xF573.flags[id] = _0x7A58
if not silent then _0x2807(_0x7A58) end
end
_0xBE5E.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
local _0x9FA0 = sec.items[string.char(115,99,114,111,108,108,105,110,103)]
pcall(function() _0x9FA0.ScrollingEnabled = false end)
local function _0xEA99(x)
local _0x8313 = _0xBE5E.AbsoluteSize.X
if _0x8313 <= 0 then return end
_0x8D66(mn + (mx - mn) * math.clamp((x - _0xBE5E.AbsolutePosition.X) / _0x8313, 0, 1))
end
_0x43D4 = { input = input, _0xEA99 = _0xEA99, _0x9FA0 = _0x9FA0 }
_0xEA99(input.Position.X)
end
end)
_0x9B70.FocusLost:Connect(function()
local _0x096E = tonumber(string.match(_0x9B70.Text,string.char(37,45,63,37,100,42,37,46,63,37,100,43)))
if _0x096E then _0x8D66(_0x096E) else _0xA267() end
end)
_0xA267()
_0xF573.flags[id] = _0x7A58
_0xF573.config_flags[id] = function(_0x15D0) _0x8D66(_0x15D0) end
endlocal function _0x2F51(sec, title, id, items, def, actionId)
local _0x2807 = _0xC965(actionId or id, false)
return sec:dropdown({
_0x26C2 = title,
flag = id,
items = items,
_0xA86F = def or _0xA86F(id) or items[1],
multi = false,
callback = function(_0x15D0)
if _0x15D0 ~= nil then _0x2807(_0x15D0) end
end,
})
end
local function _0xFA80(sec, title, id)
local _0xB409
_0xB409 = sec:toggle({
_0x26C2 = title, flag =string.char(98,116,110,95).. id, _0xA86F = false, type =string.char(116,111,103,103,108,101), seperator = true,
callback = function(val)
if val == true and not _0xACD6 then
_0x0745(id, true)
task.defer(function()
pcall(function()
_0xB409.enabled = false
_0xB409.set(false)
end)
end)
end
end,
})
return _0xB409
end
local function _0xCBA3(page, leftName, rightName)
local _0x279A = page:column({})
local _0x960A = page:column({})
return _0x279A:section({ _0x26C2 = leftName, _0xA86F = true }), _0x960A:section({ _0x26C2 = rightName, _0xA86F = true })
endlocal _0x46BB = _0x0240:home({ discord =string.char(64,117,100,56,97)})
_0x0240:seperator({ _0x26C2 =string.char(71,97,109,101,112,108,97,121)})
local _0x4A9F, _0x914F, _0x88A6 = _0x0240:tab({ _0x26C2 =string.char(67,111,109,98,97,116), tabs = {string.char(65,105,109),string.char(87,101,97,112,111,110,115),string.char(70,97,114,109)} })
do
local _0x3CF6, _0xF10A = _0xCBA3(_0x88A6,string.char(65,117,116,111,32,70,97,114,109),string.char(81,117,105,99,107,32,65,99,116,105,111,110,115))
_0x2F51(_0x3CF6,string.char(70,97,114,109,32,77,111,100,101),string.char(102,97,114,109,77,111,100,101), {string.char(78,101,97,114,101,115,116,32,43,32,88,80,32,70,97,114,109),string.char(78,101,97,114,101,115,116),string.char(82,97,110,100,111,109,105,122,101)})
_0x68DA(_0x3CF6,string.char(83,116,101,97,108,116,104,32,65,117,116,111,32,70,97,114,109),string.char(115,116,101,97,108,116,104,65,117,116,111,70,97,114,109))
_0x68DA(_0x3CF6,string.char(65,117,116,111,32,70,97,114,109),string.char(97,117,116,111,70,97,114,109))
_0x924A(_0x3CF6,string.char(70,97,114,109,32,83,112,101,101,100),string.char(102,97,114,109,83,112,101,101,100), 10, 80, 1,string.char(32,115,47,115))
_0x924A(_0x3CF6,string.char(77,117,114,100,101,114,101,114,32,83,97,102,101,32,82,97,100,105,117,115),string.char(109,117,114,100,101,114,101,114,83,97,102,101,82,97,100,105,117,115), 15, 100, 5,string.char(32,115,116))
_0x68DA(_0x3CF6,string.char(65,117,116,111,32,69,110,100,32,82,111,117,110,100),string.char(97,117,116,111,69,110,100,82,111,117,110,100))
_0xFA80(_0xF10A,string.char(84,80,32,76,111,98,98,121),string.char(116,112,76,111,98,98,121))
_0xFA80(_0xF10A,string.char(84,80,32,77,97,112),string.char(116,112,77,97,112))
_0xFA80(_0xF10A,string.char(84,80,32,84,111,32,77,117,114,100,101,114,101,114),string.char(116,112,77,117,114,100,101,114,101,114))
_0xFA80(_0xF10A,string.char(84,80,32,84,111,32,83,104,101,114,105,102,102),string.char(116,112,83,104,101,114,105,102,102))
_0xFA80(_0xF10A,string.char(69,113,117,105,112,32,75,110,105,102,101),string.char(101,113,117,105,112,75,110,105,102,101))
_0xFA80(_0xF10A,string.char(69,113,117,105,112,32,71,117,110),string.char(101,113,117,105,112,71,117,110))
_0xFA80(_0xF10A,string.char(82,101,115,101,116,32,67,104,97,114,97,99,116,101,114),string.char(114,101,115,101,116,67,104,97,114))
end
do
local _0x3CF6, _0xF10A = _0xCBA3(_0x914F,string.char(75,105,108,108,32,38,32,71,117,110),string.char(75,110,105,102,101))
_0x924A(_0x3CF6,string.char(65,117,114,97,32,68,105,115,116,97,110,99,101),string.char(97,117,114,97,68,105,115,116,97,110,99,101), 5, 60, 1,string.char(32,115,116))
_0x68DA(_0x3CF6,string.char(75,105,108,108,32,65,117,114,97),string.char(107,105,108,108,65,117,114,97))
_0x68DA(_0x3CF6,string.char(75,105,108,108,32,65,117,114,97,32,67,105,114,99,108,101,32,40,82,101,100,41),string.char(107,105,108,108,65,117,114,97,67,105,114,99,108,101))
_0x68DA(_0x3CF6,string.char(65,117,116,111,32,75,105,108,108,32,65,108,108),string.char(97,117,116,111,75,105,108,108,65,108,108))
_0x68DA(_0x3CF6,string.char(65,117,116,111,32,71,114,97,98,32,71,117,110),string.char(97,117,116,111,71,114,97,98,71,117,110))
_0x68DA(_0xF10A,string.char(75,110,105,102,101,32,84,80,32,40,70,79,86,32,83,116,97,98,32,38,32,84,104,114,111,119,41),string.char(107,110,105,102,101,84,112))
_0x68DA(_0xF10A,string.char(75,110,105,102,101,32,84,104,114,111,119,32,65,105,109,98,111,116),string.char(107,110,105,102,101,65,105,109,98,111,116))
_0x68DA(_0xF10A,string.char(75,110,105,102,101,32,87,97,108,108,32,67,104,101,99,107),string.char(107,110,105,102,101,87,97,108,108,67,104,101,99,107))
_0x68DA(_0xF10A,string.char(77,111,98,105,108,101,32,84,97,112,32,65,117,116,111,45,84,104,114,111,119),string.char(107,110,105,102,101,77,111,98,105,108,101,65,117,116,111))
_0x924A(_0xF10A,string.char(75,110,105,102,101,32,80,114,101,100,105,99,116,105,111,110,32,76,101,97,100),string.char(107,110,105,102,101,76,101,97,100), 0, 0.6, 0.02,string.char(115))
_0x68DA(_0xF10A,string.char(68,111,100,103,101,32,84,104,114,111,119,110,32,75,110,105,102,101),string.char(100,111,100,103,101,75,110,105,102,101))
end
do
local _0x3CF6, _0xF10A = _0xCBA3(_0x4A9F,string.char(83,105,108,101,110,116,32,65,105,109,32,38,32,83,104,111,111,116,105,110,103),string.char(70,79,86,32,38,32,67,114,111,115,115,104,97,105,114))
_0x68DA(_0x3CF6,string.char(83,104,101,114,105,102,102,32,83,105,108,101,110,116,32,65,105,109,32,40,71,117,110,41),string.char(115,105,108,101,110,116,65,105,109))
_0x2F51(_0x3CF6,string.char(83,105,108,101,110,116,32,65,105,109,32,77,111,100,101),string.char(115,105,108,101,110,116,65,105,109,77,111,100,101), {string.char(71,117,97,114,97,110,116,101,101,100),string.char(72,121,98,114,105,100),string.char(71,117,110,32,79,114,105,103,105,110)})
_0x68DA(_0x3CF6,string.char(66,117,108,108,101,116,32,84,80,32,40,67,108,105,99,107,44,32,73,110,32,70,79,86,41),string.char(98,117,108,108,101,116,84,112))
_0x68DA(_0x3CF6,string.char(65,117,116,111,32,83,104,111,111,116,32,77,117,114,100,101,114,101,114),string.char(97,117,116,111,83,104,111,111,116,77,117,114,100))
_0x2F51(_0x3CF6,string.char(65,117,116,111,32,83,104,111,111,116,32,77,111,100,101),string.char(97,117,116,111,83,104,111,111,116,77,111,100,101), {string.char(71,117,97,114,97,110,116,101,101,100),string.char(71,117,110,32,79,114,105,103,105,110)})
_0x68DA(_0x3CF6,string.char(65,117,116,111,32,83,104,111,111,116,32,78,101,101,100,115,32,76,105,110,101,32,79,102,32,83,105,103,104,116),string.char(97,117,116,111,83,104,111,111,116,87,97,108,108,67,104,101,99,107))
_0x68DA(_0x3CF6,string.char(75,105,108,108,32,77,117,114,100,101,114,101,114,32,40,66,108,97,116,97,110,116,41),string.char(107,105,108,108,77,117,114,100,101,114,101,114))
_0x68DA(_0x3CF6,string.char(83,105,108,101,110,116,32,65,105,109,32,84,97,112,32,84,111,32,83,104,111,111,116),string.char(115,105,108,101,110,116,65,105,109,84,97,112,83,104,111,111,116))
_0x68DA(_0x3CF6,string.char(83,105,108,101,110,116,32,65,105,109,32,82,101,115,112,101,99,116,32,70,79,86),string.char(115,105,108,101,110,116,65,105,109,70,111,118,79,110,108,121))
_0x68DA(_0x3CF6,string.char(65,105,109,32,65,116,32,77,117,114,100,101,114,101,114,32,66,101,104,105,110,100,32,77,101,32,40,67,108,111,115,101,41),string.char(115,105,108,101,110,116,65,105,109,66,101,104,105,110,100))
_0x68DA(_0x3CF6,string.char(83,105,108,101,110,116,32,65,105,109,32,87,97,108,108,32,67,104,101,99,107),string.char(115,105,108,101,110,116,65,105,109,87,97,108,108,67,104,101,99,107))
_0x924A(_0x3CF6,string.char(83,105,108,101,110,116,32,65,105,109,32,76,101,97,100),string.char(115,105,108,101,110,116,65,105,109,76,101,97,100), 0, 0.5, 0.02,string.char(115))
_0x68DA(_0x3CF6,string.char(80,105,110,103,32,67,111,109,112,101,110,115,97,116,105,111,110,32,40,72,105,103,104,32,80,105,110,103,41),string.char(115,105,108,101,110,116,65,105,109,80,105,110,103,67,111,109,112))
_0x924A(_0x3CF6,string.char(83,105,108,101,110,116,32,65,105,109,32,72,105,116,32,67,104,97,110,99,101),string.char(115,105,108,101,110,116,65,105,109,72,105,116,67,104,97,110,99,101), 1, 100, 1,string.char(37), 100)
_0x68DA(_0x3CF6,string.char(83,119,101,101,112,32,65,115,115,105,115,116,32,40,71,117,110,32,79,114,105,103,105,110,32,47,32,72,121,98,114,105,100,41),string.char(115,105,108,101,110,116,65,105,109,83,119,101,101,112))
_0x924A(_0x3CF6,string.char(83,119,101,101,112,32,65,115,115,105,115,116,32,82,97,110,103,101),string.char(115,105,108,101,110,116,65,105,109,83,119,101,101,112,68,105,115,116), 5, 300, 5,string.char(32,115,116), 15)
_0x68DA(_0xF10A,string.char(83,104,111,119,32,70,79,86,32,67,105,114,99,108,101),string.char(102,111,118,69,110,97,98,108,101,100))
_0x924A(_0xF10A,string.char(70,79,86,32,82,97,100,105,117,115),string.char(102,111,118,82,97,100,105,117,115), 30, 400, 5,string.char(32,112,120))
_0x68DA(_0xF10A,string.char(76,111,99,107,32,70,79,86,32,67,101,110,116,101,114,32,40,77,111,98,105,108,101,41),string.char(102,111,118,67,101,110,116,101,114,76,111,99,107))
_0x924A(_0xF10A,string.char(70,79,86,32,83,116,114,111,107,101,32,84,104,105,99,107,110,101,115,115),string.char(102,111,118,84,104,105,99,107,110,101,115,115), 0.5, 6, 0.2,string.char(32,112,120))
_0x2F51(_0xF10A,string.char(70,79,86,32,67,105,114,99,108,101,32,83,116,121,108,101),string.char(102,111,118,83,116,121,108,101), {string.char(80,117,108,115,101,32,82,105,110,103),string.char(68,97,115,104,101,100,32,82,105,110,103),string.char(68,105,97,109,111,110,100),string.char(66,114,97,99,107,101,116,32,66,111,120),string.char(68,111,116,32,83,99,97,110),string.char(72,101,120,32,82,97,100,97,114),string.char(67,114,111,115,115,104,97,105,114,32,86,111,114,116,101,120)})
_0x2F51(_0xF10A,string.char(70,79,86,32,77,97,116,101,114,105,97,108),string.char(102,111,118,77,97,116,101,114,105,97,108), {string.char(83,111,108,105,100),string.char(78,101,111,110),string.char(71,108,97,115,115),string.char(67,104,114,111,109,101),string.char(80,108,97,115,109,97),string.char(71,104,111,115,116)})
_0x924A(_0xF10A,string.char(70,79,86,32,83,112,105,110,32,83,112,101,101,100),string.char(102,111,118,83,112,105,110,83,112,101,101,100), 0, 10, 0.2)
_0x68DA(_0xF10A,string.char(67,114,111,115,115,104,97,105,114),string.char(99,117,114,115,111,114,69,110,97,98,108,101,100))
_0x2F51(_0xF10A,string.char(67,114,111,115,115,104,97,105,114,32,83,116,121,108,101),string.char(99,117,114,115,111,114,83,116,121,108,101), {string.char(83,112,105,110,32,67,114,111,115,115),string.char(73,115,114,97,101,108,32,83,116,97,114),string.char(78,118,105,100,105,97,32,69,109,98,108,101,109)})
_0x924A(_0xF10A,string.char(67,114,111,115,115,104,97,105,114,32,83,105,122,101),string.char(99,117,114,115,111,114,83,105,122,101), 16, 90, 2,string.char(32,112,120))
_0x924A(_0xF10A,string.char(67,114,111,115,115,104,97,105,114,32,83,112,105,110,32,83,112,101,101,100),string.char(99,117,114,115,111,114,83,112,105,110,83,112,101,101,100), 0, 10, 0.2)
endlocal _0x5152, _0xE9A6, _0x23DB = _0x0240:tab({ _0x26C2 =string.char(80,108,97,121,101,114), tabs = {string.char(77,111,118,101,109,101,110,116),string.char(84,97,114,103,101,116),string.char(84,114,111,108,108)} })
do
local _0x3CF6, _0xF10A = _0xCBA3(_0x5152,string.char(83,112,101,101,100,32,38,32,74,117,109,112),string.char(80,104,121,115,105,99,115))
_0x68DA(_0x3CF6,string.char(67,117,115,116,111,109,32,87,97,108,107,83,112,101,101,100),string.char(119,97,108,107,83,112,101,101,100))
_0x924A(_0x3CF6,string.char(87,97,108,107,83,112,101,101,100),string.char(119,97,108,107,83,112,101,101,100,86,97,108), 16, 150, 1)
_0x68DA(_0x3CF6,string.char(67,117,115,116,111,109,32,74,117,109,112,80,111,119,101,114),string.char(106,117,109,112,80,111,119,101,114))
_0x924A(_0x3CF6,string.char(74,117,109,112,80,111,119,101,114),string.char(106,117,109,112,80,111,119,101,114,86,97,108), 50, 250, 5)
_0x68DA(_0x3CF6,string.char(73,110,102,105,110,105,116,101,32,74,117,109,112),string.char(105,110,102,105,110,105,116,101,74,117,109,112))
_0x68DA(_0x3CF6,string.char(70,108,121),string.char(102,108,121,69,110,97,98,108,101,100))
_0x924A(_0x3CF6,string.char(70,108,121,32,83,112,101,101,100),string.char(102,108,121,83,112,101,101,100), 10, 250, 5)
_0x68DA(_0xF10A,string.char(78,111,99,108,105,112),string.char(110,111,99,108,105,112))
_0x68DA(_0xF10A,string.char(84,97,112,32,47,32,67,108,105,99,107,32,84,101,108,101,112,111,114,116),string.char(99,108,105,99,107,84,112))
_0x68DA(_0xF10A,string.char(83,112,105,110,98,111,116),string.char(115,112,105,110,69,110,97,98,108,101,100))
_0x924A(_0xF10A,string.char(83,112,105,110,32,83,112,101,101,100),string.char(115,112,105,110,83,112,101,101,100), 1, 100, 1)
_0x68DA(_0xF10A,string.char(70,97,99,101,32,84,104,114,101,97,116),string.char(102,97,99,101,84,104,114,101,97,116))
_0x68DA(_0xF10A,string.char(77,111,116,105,111,110,32,82,101,115,111,108,118,101,114),string.char(114,101,115,111,108,118,101,114,69,110,97,98,108,101,100))
_0x68DA(_0xF10A,string.char(65,110,116,105,32,65,70,75),string.char(97,110,116,105,65,102,107))
end
do
local _0x3CF6, _0xF10A = _0xCBA3(_0xE9A6,string.char(84,97,114,103,101,116,32,83,101,108,101,99,116,105,111,110),string.char(84,97,114,103,101,116,32,65,99,116,105,111,110,115))
_0xEDC6 = _0x2F51(_0x3CF6,string.char(84,97,114,103,101,116,32,80,108,97,121,101,114),string.char(115,101,108,101,99,116,84,97,114,103,101,116), _0xC188, _0xFEFF)
_0x68DA(_0x3CF6,string.char(83,112,101,99,116,97,116,101,32,84,97,114,103,101,116),string.char(115,112,101,99,116,97,116,101,84,97,114,103,101,116))
_0x68DA(_0x3CF6,string.char(76,111,111,112,32,71,111,84,111,32,84,97,114,103,101,116),string.char(108,111,111,112,71,111,84,111,84,97,114,103,101,116))
_0xFA80(_0x3CF6,string.char(84,101,108,101,112,111,114,116,32,84,111,32,84,97,114,103,101,116),string.char(116,112,84,97,114,103,101,116))
_0x68DA(_0xF10A,string.char(70,108,105,110,103,32,84,97,114,103,101,116),string.char(102,108,105,110,103,84,97,114,103,101,116))
_0x924A(_0xF10A,string.char(70,108,105,110,103,32,80,111,119,101,114),string.char(102,108,105,110,103,80,111,119,101,114), 100, 3000, 50)
_0x68DA(_0xF10A,string.char(79,114,98,105,116,32,84,97,114,103,101,116),string.char(111,114,98,105,116,84,97,114,103,101,116))
_0x924A(_0xF10A,string.char(79,114,98,105,116,32,82,97,100,105,117,115),string.char(111,114,98,105,116,82,97,100,105,117,115), 3, 40, 1,string.char(32,115,116))
_0x924A(_0xF10A,string.char(79,114,98,105,116,32,83,112,101,101,100),string.char(111,114,98,105,116,83,112,101,101,100), 1, 15, 0.5)
_0x68DA(_0xF10A,string.char(66,111,109,98,32,84,97,114,103,101,116),string.char(98,111,109,98,84,97,114,103,101,116))
end
do
local _0x3CF6, _0xF10A = _0xCBA3(_0x23DB,string.char(70,108,105,110,103,32,38,32,65,112,112,101,97,114,97,110,99,101),string.char(69,109,111,116,101,115,32,38,32,84,111,121,115))
_0x68DA(_0x3CF6,string.char(84,111,117,99,104,32,70,108,105,110,103),string.char(116,111,117,99,104,70,108,105,110,103))
_0x68DA(_0x3CF6,string.char(65,110,116,105,32,70,108,105,110,103),string.char(97,110,116,105,70,108,105,110,103))
_0x68DA(_0x3CF6,string.char(84,97,112,32,47,32,67,108,105,99,107,32,70,108,105,110,103),string.char(99,108,105,99,107,70,108,105,110,103))
_0x68DA(_0x3CF6,string.char(73,110,118,105,115,105,98,108,101,32,40,70,69,41),string.char(105,110,118,105,115,105,98,108,101,70,101))
_0x68DA(_0x3CF6,string.char(70,97,107,101,32,75,111,114,98,108,111,120),string.char(102,97,107,101,75,111,114,98,108,111,120))
_0x68DA(_0x3CF6,string.char(70,97,107,101,32,72,101,97,100,108,101,115,115),string.char(102,97,107,101,72,101,97,100,108,101,115,115))
_0x68DA(_0x3CF6,string.char(82,105,100,101,32,82,67,32,67,97,114),string.char(114,105,100,101,82,99,67,97,114))
_0x2F51(_0xF10A,string.char(69,109,111,116,101),string.char(115,101,108,101,99,116,101,100,69,109,111,116,101), {string.char(100,97,98),string.char(102,108,111,115,115),string.char(122,111,109,98,105,101),string.char(122,101,110),string.char(110,105,110,106,97),string.char(115,105,116),string.char(104,101,97,100,108,101,115,115),string.char(119,97,118,101),string.char(99,104,101,101,114),string.char(108,97,117,103,104)})
_0xFA80(_0xF10A,string.char(80,108,97,121,32,69,109,111,116,101,32,79,110,99,101),string.char(112,108,97,121,69,109,111,116,101,79,110,99,101))
_0x68DA(_0xF10A,string.char(76,111,111,112,32,69,109,111,116,101),string.char(97,117,116,111,69,109,111,116,101))
_0x2F51(_0xF10A,string.char(84,111,121),string.char(115,101,108,101,99,116,101,100,84,111,121), {string.char(80,114,97,110,107,66,111,109,98),string.char(83,110,111,119,98,97,108,108),string.char(83,112,114,97,121,80,97,105,110,116),string.char(71,71,83,105,103,110),string.char(80,105,122,122,97),string.char(73,99,101,67,114,101,97,109),string.char(84,101,100,100,121,66,101,97,114)})
_0xFA80(_0xF10A,string.char(85,115,101,32,84,111,121,32,79,110,99,101),string.char(117,115,101,84,111,121,79,110,99,101))
_0x68DA(_0xF10A,string.char(76,111,111,112,32,84,111,121),string.char(97,117,116,111,84,111,121))
end_0x0240:seperator({ _0x26C2 =string.char(86,105,115,117,97,108,115)})
local _0x63FB, _0xD58A = _0x0240:tab({ _0x26C2 =string.char(86,105,115,117,97,108,115), tabs = {string.char(69,83,80),string.char(87,111,114,108,100)} })
do
local _0x3CF6, _0xF10A = _0xCBA3(_0x63FB,string.char(80,108,97,121,101,114,32,69,83,80),string.char(87,111,114,108,100,32,38,32,67,97,109,101,114,97))
_0x68DA(_0x3CF6,string.char(69,83,80,32,66,111,120),string.char(101,115,112,66,111,120))
_0x68DA(_0x3CF6,string.char(67,117,114,118,101,100,32,83,107,101,108,101,116,111,110,32,69,83,80),string.char(101,115,112,83,107,101,108,101,116,111,110))
_0x924A(_0x3CF6,string.char(83,107,101,108,101,116,111,110,32,84,104,105,99,107,110,101,115,115),string.char(101,115,112,83,107,101,108,101,116,111,110,84,104,105,99,107,110,101,115,115), 0.5, 14, 0.5,string.char(32,112,120))
_0x924A(_0x3CF6,string.char(83,107,101,108,101,116,111,110,32,67,117,114,118,101,32,83,109,111,111,116,104,110,101,115,115),string.char(101,115,112,83,107,101,108,101,116,111,110,67,117,114,118,101), 2, 10, 1)
_0x924A(_0x3CF6,string.char(83,107,101,108,101,116,111,110,32,84,114,97,110,115,112,97,114,101,110,99,121),string.char(101,115,112,83,107,101,108,101,116,111,110,84,114,97,110,115,112), 0, 0.9, 0.05)
_0x68DA(_0x3CF6,string.char(69,83,80,32,84,114,97,99,101,114,115),string.char(101,115,112,84,114,97,99,101,114,115))
_0x2F51(_0x3CF6,string.char(84,114,97,99,101,114,32,79,114,105,103,105,110),string.char(101,115,112,84,114,97,99,101,114,79,114,105,103,105,110), {string.char(70,114,111,109,32,79,110,32,84,111,112),string.char(70,114,111,109,32,65,108,108,32,87,97,121,115)})
_0x68DA(_0x3CF6,string.char(69,83,80,32,78,97,109,101),string.char(101,115,112,78,97,109,101))
_0x68DA(_0x3CF6,string.char(69,83,80,32,68,105,115,116,97,110,99,101),string.char(101,115,112,68,105,115,116,97,110,99,101))
_0x68DA(_0x3CF6,string.char(69,83,80,32,82,111,108,101),string.char(101,115,112,82,111,108,101))
_0x68DA(_0x3CF6,string.char(80,108,97,121,101,114,32,67,104,97,109,115),string.char(112,108,97,121,101,114,67,104,97,109,115))
_0x68DA(_0xF10A,string.char(71,117,110,32,68,114,111,112,32,69,83,80),string.char(101,115,112,71,117,110))
_0x68DA(_0xF10A,string.char(67,111,105,110,32,69,83,80),string.char(99,111,105,110,69,83,80))
_0x68DA(_0xF10A,string.char(67,111,105,110,32,69,83,80,58,32,67,108,111,115,101,115,116),string.char(99,111,105,110,69,115,112,67,108,111,115,101,115,116))
_0x68DA(_0xF10A,string.char(67,111,105,110,32,69,83,80,58,32,86,105,115,105,98,108,101),string.char(99,111,105,110,69,115,112,86,105,115,105,98,108,101))
_0x924A(_0xF10A,string.char(67,108,111,115,101,115,116,32,67,111,105,110,32,67,111,117,110,116),string.char(99,111,105,110,69,115,112,67,111,117,110,116), 1, 24, 1)
_0x924A(_0xF10A,string.char(67,111,105,110,32,69,83,80,32,68,105,115,116,97,110,99,101),string.char(99,111,105,110,69,115,112,68,105,115,116,97,110,99,101), 20, 500, 10,string.char(32,115,116))
_0x68DA(_0xF10A,string.char(87,97,108,108,32,88,45,82,97,121),string.char(101,115,112,88,114,97,121))
_0x68DA(_0xF10A,string.char(87,97,108,107,32,84,114,97,105,108,115),string.char(116,114,97,105,108,69,110,97,98,108,101,100))
_0x68DA(_0xF10A,string.char(82,111,108,101,32,78,111,116,105,102,105,99,97,116,105,111,110,32,66,97,110,110,101,114),string.char(114,111,108,101,78,111,116,105,102))
_0x68DA(_0xF10A,string.char(77,97,112,32,86,111,116,101,32,78,111,116,105,102,105,99,97,116,105,111,110),string.char(109,97,112,86,111,116,101,78,111,116,105,102))
_0x68DA(_0xF10A,string.char(65,117,116,111,32,86,111,116,101,32,77,97,112),string.char(97,117,116,111,86,111,116,101,80,97,100))
end
do
local _0x3CF6, _0xF10A = _0xCBA3(_0xD58A,string.char(80,111,115,116,32,80,114,111,99,101,115,115,105,110,103),string.char(65,116,109,111,115,112,104,101,114,101,32,38,32,67,97,109,101,114,97))
local _0x2280 = Color3.fromRGB(165, 180, 210)
local _0x751B = Color3.fromRGB(120, 130, 150)
local function _0x90AB(cls, _0x26C2)
local _0x1F4B = _0x2F72:FindFirstChild(_0x26C2)
if not _0x1F4B then
_0x1F4B = Instance.new(cls)
_0x1F4B.Name = _0x26C2
_0x1F4B.Parent = _0x2F72
end
return _0x1F4B
end
local function _0xCD67()
local _0xF0D7 = _0x5B41.atmoEnabled or _0x5B41.groundFogEnabled
if not _0xF0D7 then
local _0x835F = _0x2F72:FindFirstChild(string.char(95,85,100,97,65,116,109,111,115,112,104,101,114,101))
if _0x835F then _0x835F:Destroy() end
return
end
local _0x835F = _0x90AB(string.char(65,116,109,111,115,112,104,101,114,101),string.char(95,85,100,97,65,116,109,111,115,112,104,101,114,101))
_0x835F.Density = _0x5B41.groundFogEnabled and _0x5B41.groundFogDensity or _0x5B41.atmoDensity
_0x835F.Offset = _0x5B41.groundFogEnabled and (_0x5B41.groundFogHeight / 30) or _0x5B41.atmoOffset
_0x835F.Color = _0x2280
_0x835F.Decay = _0x751B
end
local function _0xAE9B()
local _0xAE48 = _0x90AB(string.char(66,108,111,111,109,69,102,102,101,99,116),string.char(95,85,100,97,66,108,111,111,109))
_0xAE48.Enabled = _0x5B41.bloomEnabled == true
_0xAE48.Intensity = _0x5B41.bloomIntensity
_0xAE48.Size = _0x5B41.bloomSize
_0xAE48.Threshold = _0x5B41.bloomThreshold
end
local function _0x619E()
local _0x9F53 = _0x90AB(string.char(83,117,110,82,97,121,115,69,102,102,101,99,116),string.char(95,85,100,97,83,117,110,82,97,121,115))
_0x9F53.Enabled = _0x5B41.sunRaysEnabled == true
_0x9F53.Intensity = _0x5B41.sunRaysIntensity
_0x9F53.Spread = _0x5B41.sunRaysSpread
end
local function _0xD765()
local _0x9979 = _0x90AB(string.char(66,108,117,114,69,102,102,101,99,116),string.char(95,85,100,97,66,108,117,114))
_0x9979.Enabled = _0x5B41.blurEnabled == true
_0x9979.Size = _0x5B41.blurSize
end
local function _0xE798()
local _0x7B1B = _0x90AB(string.char(68,101,112,116,104,79,102,70,105,101,108,100,69,102,102,101,99,116),string.char(95,85,100,97,68,101,112,116,104,79,102,70,105,101,108,100))
_0x7B1B.Enabled = _0x5B41.dofEnabled == true
_0x7B1B.FocusDistance = _0x5B41.dofFocusDistance
_0x7B1B.InFocusRadius = _0x5B41.dofInFocusRadius
_0x7B1B.FarIntensity = _0x5B41.dofFarIntensity
end
local function _0x61F0()
local _0x2724 = _0x90AB(string.char(67,111,108,111,114,67,111,114,114,101,99,116,105,111,110,69,102,102,101,99,116),string.char(95,85,100,97,67,111,108,111,114,67,111,114,114,101,99,116,105,111,110))
_0x2724.Saturation = _0x5B41.lightSaturation
_0x2724.Contrast = _0x5B41.lightContrast
_0x2724.TintColor = _0x751B
end
local _0x67DC = {
[string.char(67,108,101,97,114,32,65,116,109,111,115,112,104,101,114,101)] = { clock = 14, bright = 2.2, exp = 0.1, fogEnd = 1200, sat = 0.05, con = 0.05, atmo = 0.25 },
[string.char(71,111,108,100,101,110,32,83,117,110,115,101,116)] = { clock = 18.2, bright = 2.6, exp = 0.25, fogEnd = 900, sat = 0.25, con = 0.12, atmo = 0.38 },
[string.char(77,105,100,110,105,103,104,116,32,78,101,111,110)] = { clock = 1.5, bright = 1.1, exp = -0.1, fogEnd = 700, sat = 0.35, con = 0.2, atmo = 0.45 },
[string.char(79,118,101,114,99,97,115,116,32,70,111,103)] = { clock = 11, bright = 1.5, exp = 0, fogEnd = 350, sat = -0.2, con = -0.05, atmo = 0.65 },
[string.char(72,105,103,104,32,67,111,110,116,114,97,115,116,32,80,114,111)] = { clock = 13, bright = 2.8, exp = 0.2, fogEnd = 2500, sat = 0.15, con = 0.25, atmo = 0.1 },
}
_0x666E.bloomEnabled = function(_0x15D0) _0x5B41.bloomEnabled = _0x15D0 == true _0xAE9B() end
_0x666E.bloomIntensity = function(_0x15D0) _0x5B41.bloomIntensity = _0x15D0 _0xAE9B() end
_0x666E.bloomSize = function(_0x15D0) _0x5B41.bloomSize = _0x15D0 _0xAE9B() end
_0x666E.bloomThreshold = function(_0x15D0) _0x5B41.bloomThreshold = _0x15D0 _0xAE9B() end
_0x666E.sunRaysEnabled = function(_0x15D0) _0x5B41.sunRaysEnabled = _0x15D0 == true _0x619E() end
_0x666E.sunRaysIntensity = function(_0x15D0) _0x5B41.sunRaysIntensity = _0x15D0 _0x619E() end
_0x666E.sunRaysSpread = function(_0x15D0) _0x5B41.sunRaysSpread = _0x15D0 _0x619E() end
_0x666E.blurEnabled = function(_0x15D0) _0x5B41.blurEnabled = _0x15D0 == true _0xD765() end
_0x666E.blurSize = function(_0x15D0) _0x5B41.blurSize = _0x15D0 _0xD765() end
_0x666E.dofEnabled = function(_0x15D0) _0x5B41.dofEnabled = _0x15D0 == true _0xE798() end
_0x666E.dofFocusDistance = function(_0x15D0) _0x5B41.dofFocusDistance = _0x15D0 _0xE798() end
_0x666E.dofInFocusRadius = function(_0x15D0) _0x5B41.dofInFocusRadius = _0x15D0 _0xE798() end
_0x666E.dofFarIntensity = function(_0x15D0) _0x5B41.dofFarIntensity = _0x15D0 _0xE798() end
_0x666E.atmoEnabled = function(_0x15D0) _0x5B41.atmoEnabled = _0x15D0 == true _0xCD67() end
_0x666E.atmoDensity = function(_0x15D0) _0x5B41.atmoDensity = _0x15D0 _0xCD67() end
_0x666E.atmoOffset = function(_0x15D0) _0x5B41.atmoOffset = _0x15D0 _0xCD67() end
_0x666E.groundFogEnabled = function(_0x15D0) _0x5B41.groundFogEnabled = _0x15D0 == true _0xCD67() end
_0x666E.groundFogDensity = function(_0x15D0) _0x5B41.groundFogDensity = _0x15D0 _0xCD67() end
_0x666E.groundFogHeight = function(_0x15D0) _0x5B41.groundFogHeight = _0x15D0 _0xCD67() end
_0x666E.lightBrightness = function(_0x15D0) _0x5B41.lightBrightness = _0x15D0 _0x2F72.Brightness = _0x15D0 end
_0x666E.lightExposure = function(_0x15D0) _0x5B41.lightExposure = _0x15D0 _0x2F72.ExposureCompensation = _0x15D0 end
_0x666E.lightClockTime = function(_0x15D0) _0x5B41.lightClockTime = _0x15D0 _0x2F72.ClockTime = _0x15D0 end
_0x666E.lightFogEnd = function(_0x15D0) _0x5B41.lightFogEnd = _0x15D0 _0x2F72.FogEnd = _0x15D0 end
_0x666E.lightSaturation = function(_0x15D0) _0x5B41.lightSaturation = _0x15D0 _0x61F0() end
_0x666E.lightContrast = function(_0x15D0) _0x5B41.lightContrast = _0x15D0 _0x61F0() end
_0x666E.lightingPreset = function(_0x26C2)
_0x5B41.lightingPreset = _0x26C2
local _0xF69A = _0x67DC[_0x26C2]
if not _0xF69A then return end
_0x5B41.lightClockTime = _0xF69A.clock
_0x5B41.lightBrightness = _0xF69A.bright
_0x5B41.lightExposure = _0xF69A.exp
_0x5B41.lightFogEnd = _0xF69A.fogEnd
_0x5B41.lightSaturation = _0xF69A.sat
_0x5B41.lightContrast = _0xF69A.con
_0x5B41.atmoDensity = _0xF69A.atmo
_0x2F72.ClockTime = _0xF69A.clock
_0x2F72.Brightness = _0xF69A.bright
_0x2F72.ExposureCompensation = _0xF69A.exp
_0x2F72.FogEnd = _0xF69A.fogEnd
_0x61F0()
_0xCD67()
end
_0x68DA(_0x3CF6,string.char(66,108,111,111,109),string.char(98,108,111,111,109,69,110,97,98,108,101,100))
_0x924A(_0x3CF6,string.char(66,108,111,111,109,32,73,110,116,101,110,115,105,116,121),string.char(98,108,111,111,109,73,110,116,101,110,115,105,116,121), 0, 4, 0.05)
_0x924A(_0x3CF6,string.char(66,108,111,111,109,32,83,105,122,101),string.char(98,108,111,111,109,83,105,122,101), 4, 56, 1)
_0x924A(_0x3CF6,string.char(66,108,111,111,109,32,84,104,114,101,115,104,111,108,100),string.char(98,108,111,111,109,84,104,114,101,115,104,111,108,100), 0.1, 2, 0.05)
_0x68DA(_0x3CF6,string.char(83,117,110,32,82,97,121,115),string.char(115,117,110,82,97,121,115,69,110,97,98,108,101,100))
_0x924A(_0x3CF6,string.char(83,117,110,32,82,97,121,115,32,73,110,116,101,110,115,105,116,121),string.char(115,117,110,82,97,121,115,73,110,116,101,110,115,105,116,121), 0, 1, 0.02)
_0x924A(_0x3CF6,string.char(83,117,110,32,82,97,121,115,32,83,112,114,101,97,100),string.char(115,117,110,82,97,121,115,83,112,114,101,97,100), 0, 1, 0.05)
_0x68DA(_0x3CF6,string.char(66,108,117,114),string.char(98,108,117,114,69,110,97,98,108,101,100))
_0x924A(_0x3CF6,string.char(66,108,117,114,32,83,105,122,101),string.char(98,108,117,114,83,105,122,101), 1, 40, 1)
_0x68DA(_0x3CF6,string.char(68,101,112,116,104,32,111,102,32,70,105,101,108,100),string.char(100,111,102,69,110,97,98,108,101,100))
_0x924A(_0x3CF6,string.char(68,79,70,32,70,111,99,117,115,32,68,105,115,116,97,110,99,101),string.char(100,111,102,70,111,99,117,115,68,105,115,116,97,110,99,101), 5, 200, 1,string.char(32,115,116))
_0x924A(_0x3CF6,string.char(68,79,70,32,73,110,45,70,111,99,117,115,32,82,97,100,105,117,115),string.char(100,111,102,73,110,70,111,99,117,115,82,97,100,105,117,115), 1, 80, 1,string.char(32,115,116))
_0x924A(_0x3CF6,string.char(68,79,70,32,70,97,114,32,73,110,116,101,110,115,105,116,121),string.char(100,111,102,70,97,114,73,110,116,101,110,115,105,116,121), 0, 1, 0.05)
_0x2F51(_0xF10A,string.char(76,105,103,104,116,105,110,103,32,80,114,101,115,101,116),string.char(108,105,103,104,116,105,110,103,80,114,101,115,101,116), {string.char(67,108,101,97,114,32,65,116,109,111,115,112,104,101,114,101),string.char(71,111,108,100,101,110,32,83,117,110,115,101,116),string.char(77,105,100,110,105,103,104,116,32,78,101,111,110),string.char(79,118,101,114,99,97,115,116,32,70,111,103),string.char(72,105,103,104,32,67,111,110,116,114,97,115,116,32,80,114,111)})
_0x924A(_0xF10A,string.char(66,114,105,103,104,116,110,101,115,115),string.char(108,105,103,104,116,66,114,105,103,104,116,110,101,115,115), 0, 6, 0.1)
_0x924A(_0xF10A,string.char(69,120,112,111,115,117,114,101),string.char(108,105,103,104,116,69,120,112,111,115,117,114,101), -2, 2, 0.05)
_0x924A(_0xF10A,string.char(67,108,111,99,107,32,84,105,109,101),string.char(108,105,103,104,116,67,108,111,99,107,84,105,109,101), 0, 24, 0.25,string.char(32,104))
_0x924A(_0xF10A,string.char(70,111,103,32,69,110,100),string.char(108,105,103,104,116,70,111,103,69,110,100), 50, 3000, 25,string.char(32,115,116))
_0x924A(_0xF10A,string.char(83,97,116,117,114,97,116,105,111,110),string.char(108,105,103,104,116,83,97,116,117,114,97,116,105,111,110), -1, 1, 0.05)
_0x924A(_0xF10A,string.char(67,111,110,116,114,97,115,116),string.char(108,105,103,104,116,67,111,110,116,114,97,115,116), -1, 1, 0.05)
_0x68DA(_0xF10A,string.char(65,116,109,111,115,112,104,101,114,101),string.char(97,116,109,111,69,110,97,98,108,101,100))
_0x924A(_0xF10A,string.char(65,116,109,111,115,112,104,101,114,101,32,68,101,110,115,105,116,121),string.char(97,116,109,111,68,101,110,115,105,116,121), 0, 1, 0.02)
_0x924A(_0xF10A,string.char(65,116,109,111,115,112,104,101,114,101,32,79,102,102,115,101,116),string.char(97,116,109,111,79,102,102,115,101,116), 0, 1, 0.02)
_0x68DA(_0xF10A,string.char(71,114,111,117,110,100,32,70,111,103),string.char(103,114,111,117,110,100,70,111,103,69,110,97,98,108,101,100))
_0x924A(_0xF10A,string.char(71,114,111,117,110,100,32,70,111,103,32,68,101,110,115,105,116,121),string.char(103,114,111,117,110,100,70,111,103,68,101,110,115,105,116,121), 0, 1, 0.02)
_0x924A(_0xF10A,string.char(71,114,111,117,110,100,32,70,111,103,32,72,101,105,103,104,116),string.char(103,114,111,117,110,100,70,111,103,72,101,105,103,104,116), 1, 30, 1,string.char(32,115,116))
_0xF10A:colorpicker({ _0x26C2 =string.char(70,111,103,32,67,111,108,111,114), flag =string.char(102,111,103,67,111,108,111,114), _0x89DC = _0x2280, callback = function(_0x7D41) _0x2280 = _0x7D41 _0x2F72.FogColor = _0x7D41 _0xCD67() end })
_0xF10A:colorpicker({ _0x26C2 =string.char(65,109,98,105,101,110,116,32,67,111,108,111,114), flag =string.char(97,109,98,67,111,108,111,114), _0x89DC = _0x751B, callback = function(_0x7D41) _0x751B = _0x7D41 _0x2F72.Ambient = _0x7D41 _0x61F0() _0xCD67() end })
_0x68DA(_0xF10A,string.char(67,97,109,101,114,97,32,70,79,86),string.char(99,97,109,70,111,118,69,110,97,98,108,101,100))
_0x924A(_0xF10A,string.char(67,97,109,101,114,97,32,70,79,86,32,86,97,108,117,101),string.char(99,97,109,70,111,118), 40, 120, 1,string.char(194,176))
_0x924A(_0xF10A,string.char(77,97,120,32,67,97,109,101,114,97,32,90,111,111,109),string.char(109,97,120,90,111,111,109), 20, 1000, 10,string.char(32,115,116), 128)
end_0x0240:seperator({ _0x26C2 =string.char(83,101,116,116,105,110,103,115)})
local _0x346F, _0x5AD0 = _0x0240:tab({ _0x26C2 =string.char(83,101,116,116,105,110,103,115), tabs = {string.char(67,111,110,102,105,103),string.char(80,101,114,102,111,114,109,97,110,99,101)} })
do
local _0x3CF6, _0xF10A = _0xCBA3(_0x5AD0,string.char(70,80,83,32,38,32,79,112,116,105,109,105,122,101,114),string.char(83,101,114,118,101,114))
_0xFA80(_0x3CF6,string.char(82,101,109,111,118,101,32,84,101,120,116,117,114,101,115,32,38,32,68,101,99,97,108,115),string.char(111,112,116,82,101,109,111,118,101,84,101,120,116,117,114,101,115))
_0xFA80(_0x3CF6,string.char(68,105,115,97,98,108,101,32,80,97,114,116,105,99,108,101,115,32,38,32,84,114,97,105,108,115),string.char(111,112,116,82,101,109,111,118,101,80,97,114,116,105,99,108,101,115))
_0xFA80(_0x3CF6,string.char(68,105,115,97,98,108,101,32,83,104,97,100,111,119,115,32,38,32,82,101,102,108,101,99,116,105,111,110,115),string.char(111,112,116,82,101,109,111,118,101,83,104,97,100,111,119,115))
_0x68DA(_0x3CF6,string.char(76,111,119,32,81,117,97,108,105,116,121,32,77,111,100,101),string.char(111,112,116,76,111,119,81,117,97,108,105,116,121))
_0x68DA(_0x3CF6,string.char(70,80,83,32,67,97,112),string.char(111,112,116,70,112,115,67,97,112,69,110,97,98,108,101,100))
_0x924A(_0x3CF6,string.char(84,97,114,103,101,116,32,70,80,83),string.char(111,112,116,70,112,115,84,97,114,103,101,116), 15, 360, 5,string.char(32,102,112,115))
_0x68DA(_0x3CF6,string.char(68,105,115,97,98,108,101,32,51,68,32,82,101,110,100,101,114,32,85,110,102,111,99,117,115,101,100),string.char(114,101,110,100,101,114,79,102,102,70,111,99,117,115))
_0xFA80(_0xF10A,string.char(82,101,106,111,105,110,32,83,101,114,118,101,114),string.char(114,101,106,111,105,110))
_0xFA80(_0xF10A,string.char(83,101,114,118,101,114,32,72,111,112),string.char(115,101,114,118,101,114,72,111,112))
_0xFA80(_0xF10A,string.char(74,111,105,110,32,83,109,97,108,108,32,83,101,114,118,101,114),string.char(106,111,105,110,83,109,97,108,108,83,101,114,118,101,114))
_0xFA80(_0xF10A,string.char(67,111,112,121,32,74,111,98,32,73,68),string.char(99,111,112,121,74,111,98,73,100))
_0x68DA(_0xF10A,string.char(65,110,116,105,32,83,99,97,109,32,40,65,117,116,111,45,68,101,99,108,105,110,101,32,84,114,97,100,101,115,41),string.char(97,110,116,105,83,99,97,109))
end
do
local _0x07FD = _0x346F:column({})
local _0x4731 = _0x07FD:section({ _0x26C2 =string.char(80,114,111,102,105,108,101,115), _0xA86F = true })
local _0xDD65 =""local _0x8A44 = nil
local function _0xD9B1()
local _0x733D = {}
if isfolder and listfiles then
pcall(function()
for _0xB7B4, file in ipairs(listfiles(string.char(117,100,97,47,99,111,110,102,105,103,115))) do
local _0x26C2 = file:match(string.char(40,91,94,47,92,93,43,41,37,46,99,102,103,36))
if _0x26C2 then table.insert(_0x733D, _0x26C2) end
end
end)
end
return (#_0x733D > 0) and _0x733D or {string.char(100,101,102,97,117,108,116)}
end
_0x4731:textbox({ _0x26C2 =string.char(67,111,110,102,105,103,32,78,97,109,101), flag =string.char(99,102,103,95,110,97,109,101), placeholder =string.char(101,110,116,101,114,32,110,97,109,101,46,46,46), callback = function(_0x15D0) _0xDD65 = _0x15D0 end })
_0x8A44 = _0x2F51(_0x4731,string.char(83,97,118,101,100,32,67,111,110,102,105,103,115),string.char(99,102,103,95,108,105,115,116), _0xD9B1(), nil,string.char(99,102,103,76,105,115,116))
_0x666E.cfgList = function(_0x15D0) _0xDD65 = _0x15D0 end
_0x666E.cfgLoad = function()
if _0xDD65 ==""or not readfile then return end
local _0x0DC1 =string.char(117,100,97,47,99,111,110,102,105,103,115,47).. _0xDD65 ..string.char(46,99,102,103)if isfile and not isfile(_0x0DC1) then _0x378E(string.char(67,111,110,102,105,103),string.char(78,111,116,32,102,111,117,110,100,58,32).. _0xDD65) return end
local _0xCF9E, _0x7C96 = pcall(readfile, _0x0DC1)
if _0xCF9E and _0x7C96 then
_0x8C6F = true
pcall(function() _0xF573:load_config(_0x7C96) end)
_0x8C6F = false
_0x378E(string.char(67,111,110,102,105,103),string.char(76,111,97,100,101,100,58,32).. _0xDD65)
end
end
_0x666E.cfgSave = function()
if _0xDD65 ==""or not writefile then return end
pcall(function()
if makefolder then
makefolder(string.char(117,100,97))
makefolder(string.char(117,100,97,47,99,111,110,102,105,103,115))
end
writefile(string.char(117,100,97,47,99,111,110,102,105,103,115,47).. _0xDD65 ..string.char(46,99,102,103), _0xF573:get_config())
if _0x8A44 then _0x8A44.refresh_options(_0xD9B1()) end
_0x378E(string.char(67,111,110,102,105,103),string.char(83,97,118,101,100,58,32).. _0xDD65)
end)
end
_0x666E.cfgDelete = function()
if _0xDD65 ==""or not delfile then return end
local _0x0DC1 =string.char(117,100,97,47,99,111,110,102,105,103,115,47).. _0xDD65 ..string.char(46,99,102,103)if isfile and isfile(_0x0DC1) then
pcall(delfile, _0x0DC1)
if _0x8A44 then _0x8A44.refresh_options(_0xD9B1()) end
_0x378E(string.char(67,111,110,102,105,103),string.char(68,101,108,101,116,101,100,58,32).. _0xDD65)
end
end
_0x666E.cfgRefresh = function()
if _0x8A44 then _0x8A44.refresh_options(_0xD9B1()) end
end
_0xFA80(_0x4731,string.char(76,111,97,100),string.char(99,102,103,76,111,97,100))
_0xFA80(_0x4731,string.char(83,97,118,101),string.char(99,102,103,83,97,118,101))
_0xFA80(_0x4731,string.char(68,101,108,101,116,101),string.char(99,102,103,68,101,108,101,116,101))
_0xFA80(_0x4731,string.char(82,101,102,114,101,115,104,32,76,105,115,116),string.char(99,102,103,82,101,102,114,101,115,104))
_0x68DA(_0x4731,string.char(65,117,116,111,32,83,97,118,101,32,83,101,116,116,105,110,103,115),string.char(97,117,116,111,83,97,118,101))
local _0xD460 = _0x346F:column({})
local _0x76FB = _0xD460:section({ _0x26C2 =string.char(77,101,110,117), _0xA86F = true })
_0x76FB:keybind({ _0x26C2 =string.char(77,101,110,117,32,75,101,121,98,105,110,100,32,40,80,67,41), flag =string.char(109,101,110,117,95,107,101,121), _0xD2A2 = Enum.KeyCode.RightShift, callback = function() end })
_0xFA80(_0x76FB,string.char(85,110,108,111,97,100,32,117,100,97),string.char(117,110,108,111,97,100,85,100,97))
end
_0xACD6 = false
_0xA69C = function()
local _0xF2C9 = {}
for _0x2B60, _0x15D0 in pairs(_0xF573.flags) do _0xF2C9[_0x2B60] = _0x15D0 end
return _0xF2C9
end
if _0x798D then
_0x8C6F = true
for flag, val in pairs(_0x798D) do
if flag ~=string.char(110,111,99,108,105,112)and flag ~=string.char(98,116,110,95,117,110,108,111,97,100,85,100,97)and flag ~=string.char(98,116,110,95,114,101,115,101,116,67,104,97,114)and flag ~=string.char(98,116,110,95,114,101,106,111,105,110)and flag ~=string.char(98,116,110,95,115,101,114,118,101,114,72,111,112)and flag ~=string.char(98,116,110,95,106,111,105,110,83,109,97,108,108,83,101,114,118,101,114)then
local _0xA6F9 = _0xF573.config_flags[flag]
if _0xA6F9 then pcall(_0xA6F9, val) end
end
end
_0x8C6F = false
end
for _0xB7B4, _0xAEBD in ipairs(_0x6FA7) do pcall(_0xAEBD) end
local function _0x144A()
if not _0xEDC6 or type(_0xEDC6.refresh_options) ~=string.char(102,117,110,99,116,105,111,110)then return end
local _0x318A = {string.char(78,111,110,101)}
for _0xB7B4, _0xF69A in ipairs(_0x41E6:GetPlayers()) do
if _0xF69A ~= _0x14F3 then table.insert(_0x318A, _0xF69A.Name) end
end
_0xEDC6.refresh_options(_0x318A)
if not _0xFEFF or _0xFEFF ==string.char(78,111,110,101)or not _0x41E6:FindFirstChild(_0xFEFF) then
_0xFEFF = _0x318A[2] orstring.char(78,111,110,101)pcall(function() _0xEDC6.set(_0xFEFF) end)
end
end
_0x44B5.track(_0x41E6.PlayerAdded:Connect(function(_0x8F16)
if not _0x26CB() then return end
pcall(_0x144A)
if _0x8F16 ~= _0x14F3 then
pcall(_0xB010, _0x8F16)
_0x8F16.CharacterAdded:Connect(function()
if not _0x26CB() then return end
_0x44B5.requestSkeletonFor(_0x8F16, 0.5)
end)
end
end))
_0x44B5.track(_0x41E6.PlayerRemoving:Connect(function(_0x8F16)
if not _0x26CB() then return end
pcall(_0x144A)
pcall(_0xEEAC, _0x8F16)
pcall(_0x44B5.skelDestroyPlayer, _0x8F16)
end))
for _0xB7B4, _0x8F16 in ipairs(_0x41E6:GetPlayers()) do
if _0x8F16 ~= _0x14F3 then
pcall(_0xB010, _0x8F16)
_0x8F16.CharacterAdded:Connect(function()
if not _0x26CB() then return end
_0x44B5.requestSkeletonFor(_0x8F16, 0.5)
end)
end
end
if _0x14F3 then
local function _0x869F(_0xA41B)
if not _0x26CB() then return end
_0x1645 = os.clock() + 1.5
_0x44B5.wasForced = false
_0xCB13 = nil
local _0xDCDD = _0xA41B:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100)) or _0xA41B:WaitForChild(string.char(72,117,109,97,110,111,105,100), 4)
if _0xDCDD then
_0xF7F1(_0xDCDD)
_0xDCDD.Seated:Connect(function(active)
if active and _0x26CB() and not _0xC217.rcActive and os.clock() < _0x1645 then
_0xF7F1(_0xDCDD)
end
end)
end
if _0xC217.knifeTp then
_0x2B39(_0xA41B)
end
task.delay(0.15, function()
if not _0x26CB() or not _0xA41B.Parent then return end
if not _0xC217.noclip then _0x0BD7(_0xA41B) end
if _0xC217.fakeKorblox then _0x584E(true) end
if _0xC217.fakeHeadless then _0x0339(true) end
if _0x5B41.trailEnabled then _0x0507() end
end)
end
if _0x14F3.Character then _0x869F(_0x14F3.Character) end
_0x44B5.track(_0x14F3.CharacterAdded:Connect(_0x869F))
endlocal _0xA0D8 = nil
pcall(function()
local _0x9B87 = _0xCC33:FindFirstChild(string.char(82,101,109,111,116,101,115))
local _0x9EF5 = _0x9B87 and _0x9B87:FindFirstChild(string.char(71,97,109,101,112,108,97,121))
_0xA0D8 = (_0x9EF5 and _0x9EF5:FindFirstChild(string.char(71,101,116,80,108,97,121,101,114,68,97,116,97))) or _0xCC33:FindFirstChild(string.char(71,101,116,80,108,97,121,101,114,68,97,116,97), true)
end)
task.spawn(function()
local _0x7934 = false
while _0x26CB() do
pcall(function()
if _0xA0D8 and _0xA0D8:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110)) then
local _0x3836, _0x07FC = pcall(function() return _0xA0D8:InvokeServer() end)
if _0x3836 and type(_0x07FC) ==string.char(116,97,98,108,101)then
_0x8FDE = _0x07FC
local _0x9CE9, _0xF642 = nil, nil
for _0x26C2, _0xD89A in pairs(_0x07FC) do
if type(_0xD89A) ==string.char(116,97,98,108,101)and not _0xD89A.Dead and not _0xD89A.Killed then
if _0xD89A.Role ==string.char(77,117,114,100,101,114,101,114)then _0x9CE9 = _0x26C2
elseif _0xD89A.Role ==string.char(83,104,101,114,105,102,102)then _0xF642 = _0x26C2 end
end
end
_0xFA98 = _0x9CE9 or _0x50C4(string.char(75,110,105,102,101))
_0x732B = _0xF642 or _0x50C4(string.char(71,117,110))
end
else
_0xFA98 = _0x50C4(string.char(75,110,105,102,101))
_0x732B = _0x50C4(string.char(71,117,110))
endif _0x14F3 then
local _0x2F40 = _0x2DF7(_0x14F3)
if _0x2F40 then
if _0xC217.roleNotif and _0xBE2D ~= _0x2F40 then
_0xBE2D = _0x2F40
_0x61EF(_0x2F40)
end
elseif not _0xFA98 and not _0x732B and _0x9CE6(string.char(77,97,112)) == nil then
_0xBE2D = nil
end
end
local _0xAD24 = (_0xFA98 ~= nil or _0x732B ~= nil or _0x9CE6(string.char(77,97,112)) ~= nil)
if _0xAD24 and not _0x7934 then
_0x7934 = true
if _0xC217.autoEndRound then
task.delay(1.8, function()
if _0x26CB() and _0xC217.autoEndRound then
_0xB54E(_0xDECB())
end
end)
end
elseif not _0xAD24 and _0x7934 then
_0x7934 = false
end
end)
task.wait(0.75)
end
end)
pcall(_0x46BB.welcome)
_0x378E(string.char(117,100,97,32,50,46,49,46,48),string.char(76,111,97,100,101,100))
end, debug.traceback)
if not _0x4B80 then
_0xDD01(string.char(91,117,100,97,93,32,82,117,110,116,105,109,101,32,101,114,114,111,114,58,32).. tostring(_0x79A1))if _0x9F02._UDA_RUN_TOKEN == _0x95BB then _0x9F02._UDA_INSTANCE = nil end
end