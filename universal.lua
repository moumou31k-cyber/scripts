--rat
--rat
--rat
--rat
--rat
--rat
--rat
--rat
--rat
--rat
--rat
--rat
--rat
--rat
--rat
--rat
--rat
local players = game:GetService("Players")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local replicatedStorage = game:GetService("ReplicatedStorage")
local workspaceService = game:GetService("Workspace")
local tweenService = game:GetService("TweenService")
local lighting = game:GetService("Lighting")
local teleportService = game:GetService("TeleportService")
local httpService = game:GetService("HttpService")
local coreGui = game:GetService("CoreGui")
local virtualUser = game:GetService("VirtualUser")
local starterGui = game:GetService("StarterGui")
local soundService = game:GetService("SoundService")
local textChatService = game:GetService("TextChatService")

if getgenv().c6r6Universal and getgenv().c6r6Universal.Unload then
  pcall(getgenv().c6r6Universal.Unload)
end

if not game:IsLoaded() then
  game.Loaded:Wait()
end

print("[c6r6] universal loading, PlaceId=" .. tostring(game.PlaceId))
local localPlayer = players.LocalPlayer
local currentCamera = workspaceService.CurrentCamera

local function f1(url)
  local ok, result = pcall(game.HttpGetAsync, game, url)

  if ok and type(result) == "string" and #result > 0 then
    return result
  end

  for _, value in ipairs({
    getgenv().syn and getgenv().syn.request, getgenv().fluxus and getgenv().fluxus.request,
    getgenv().http and getgenv().http.request, getgenv().request,
  }) do
    if type(value) == "function" then
      local ok2, result2 = pcall(value, { Url = url, Method = "GET" })

      if ok2 and result2 and result2.Body and #result2.Body > 0 then
        return result2.Body
      end
    end
  end
end

local httpsSiriusMenuRayfield = f1("https://sirius.menu/rayfield")

if not httpsSiriusMenuRayfield then
  return warn("[c6r6] Rayfield fetch failed.")
end

local ok3, result3 = pcall(loadstring(httpsSiriusMenuRayfield))

if not ok3 or not result3 then
  return warn("[c6r6] Rayfield load failed.")
end

local c6r6UniversalWindow = result3:CreateWindow({
  Name = "c6r6 — Universal",
  LoadingTitle = "c6r6",
  LoadingSubtitle = "Universal",
  ConfigurationSaving = { Enabled = true, FolderName = "c6r6_universal", FileName = "config" },
  KeySystem = false,
})

local c6r6Universal = {
  conns = {},
  cleanups = {},
  threads = {},
  destroyed = false,
  hooks = {},
}

getgenv().c6r6Universal = c6r6Universal
local color = Color3.fromRGB(255, 80, 80)
local color2 = Color3.fromRGB(80, 255, 80)
local color3 = Color3.fromRGB(80, 80, 255)
local color4 = Color3.fromRGB(255, 0, 0)
local color5 = Color3.fromRGB(255, 0, 0)
local color6 = Color3.fromRGB(255, 80, 80)
local color7 = Color3.fromRGB(255, 80, 80)
local color8 = Color3.fromRGB(255, 255, 255)
local color9 = Color3.fromRGB(255, 255, 255)
local color10 = Color3.fromRGB(255, 0, 0)
local color11 = Color3.fromRGB(0, 255, 255)
local color12 = Color3.fromRGB(128, 128, 128)
local color13 = Color3.fromRGB(0, 255, 0)
local now = os.clock()

local function f2(key)
  if c6r6Universal.threads[key] then
    pcall(task.cancel, c6r6Universal.threads[key])
    c6r6Universal.threads[key] = nil
  end
end

local function f3(p1)
  c6r6Universal.cleanups[#c6r6Universal.cleanups + 1] = p1
end

local function getBackpack()
  return localPlayer:FindFirstChildOfClass("Backpack")
end

local v1 = {
  Aim = {
    on = false,
    part = "Head",
    fov = 150,
    smooth = 0.2,
    pred = 0,
    wall = false,
    team = true,
    sticky = false,
    react = 0,
    mode = "Toggle",
    key = "E",
    show = true,
    fovColor = color,
    circle = nil,
    current = nil,
    lastacq = 0,
  },
  Silent = {
    on = false,
    part = "Head",
    fov = 150,
    wall = false,
    team = true,
    chance = 100,
    show = true,
    fovColor = color2,
    circle = nil,
  },
  Trigger = {
    on = false,
    fov = 80,
    delay = 0.08,
    last = 0,
    smart = true,
    team = true,
    show = true,
    randomDelay = 0,
    fovColor = color3,
    circle = nil,
  },
  Hitbox = {
    on = false,
    head = true,
    body = false,
    arms = false,
    legs = false,
    size = 6,
    trans = 0.7,
    visual = true,
    originals = {},
  },
  ESP = {
    on = false,
    box = true,
    boxStyle = "Full",
    name = true,
    health = true,
    healthBar = true,
    dist = true,
    weapon = true,
    tracer = false,
    tracerOrigin = "Bottom",
    tracerTarget = "Head",
    headDot = false,
    skeleton = false,
    fillBox = false,
    chams = false,
    chamsFill = color4,
    chamsOutline = color5,
    chamsTransparency = 0.6,
    chamsMaterial = "AlwaysOnTop",
    boxColor = color6,
    tracerColor = color7,
    nameColor = color8,
    skeletonColor = color9,
    filledColor = color10,
    maxDist = 500,
    objs = {},
  },
  Move = {
    speed = 16,
    speedOn = false,
    jump = 50,
    jumpOn = false,
    fly = false,
    flySpeed = 50,
    noclip = false,
    bhop = false,
    antiFling = false,
    infJump = false,
    gravity = 196.2,
    gravityOn = false,
    freeze = false,
    antiRagdoll = false,
    antiVoid = false,
    antiStun = false,
    antiSlow = false,
    antiFire = false,
    antiGrav = false,
    spinbot = false,
    spinSpeed = 20,
    bv = nil,
    bg = nil,
  },
  Player = {
    godmode = false,
    invisible = false,
    antiAfk = false,
    antiKick = false,
    antiTeleport = false,
    ffMode = false,
    ffColor = color11,
    oldChar = nil,
  },
  Tools = {
    grabTools = false,
    grabBackpack = false,
    toolTP = false,
    remoteLog = false,
    remoteLogList = {},
    remoteGui = nil,
  },
  Exploit = {
    killAll = false,
    partGod = false,
    lockPos = false,
    clickTP = false,
    partTP = false,
    autoClick = false,
    autoClickDelay = 0.1,
    fly = false,
  },
  World = {
    fullbright = false,
    ambient = false,
    ambientColor = color12,
    brightness = false,
    brightnessValue = 2,
    noFog = false,
    fogEnd = 100000,
    time = false,
    timeValue = 14,
    fov = 70,
    fovOn = false,
    oldFov = 70,
    oldLighting = {},
  },
  Interface = {
    crosshair = false,
    crosshairStyle = "Cross",
    crosshairColor = color13,
    crosshairSize = 8,
    crosshairThickness = 1,
    crosshairGui = nil,
    watermark = false,
    watermarkGui = nil,
    fpsLabel = nil,
    pingLabel = nil,
    lastUpdate = 0,
  },
  Chat = { spamOn = false, spamMessage = "c6r6", spamRate = 1 },
  Misc = {
    hitsound = false,
    hitsoundId = "rbxassetid://4660718647",
    hitsoundVolume = 1,
    lastHealth = {},
    fpsBoost = false,
    serverHopRunning = false,
  },
  Session = { startTime = now },
}

local function f4(key2, p2)
  if c6r6Universal.threads[key2] then
    return
  end

  c6r6Universal.threads[key2] = task.spawn(p2)
end

local function f5()
  while v1.Move.antiFling do
    local character = localPlayer.Character

    if character then
      local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart and humanoidRootPart.AssemblyLinearVelocity.Magnitude > 200 then
        humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
      end
    end

    task.wait(0.1)
  end
end

local function f6()
  while v1.Move.antiFire do
    local character2 = localPlayer.Character

    if character2 then
      for _, value2 in ipairs(character2:GetDescendants()) do
        if value2:IsA("Fire") or value2.Name == "Fire" then
          value2:Destroy()
        end
      end
    end

    task.wait(0.3)
  end
end

local function getConnect(connect)
  c6r6Universal.conns[#c6r6Universal.conns + 1] = connect
  return connect
end

local function f7()
  while v1.Exploit.partTP do
    if userInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
      local getMouseLocation = userInputService:GetMouseLocation()

      local viewportPointToRay = currentCamera:ViewportPointToRay(
        getMouseLocation.X, getMouseLocation.Y
      )

      local raycastParams = RaycastParams.new()
      raycastParams.FilterType = Enum.RaycastFilterType.Exclude
      raycastParams.FilterDescendantsInstances = { localPlayer.Character }

      local raycast = workspaceService:Raycast(
        viewportPointToRay.Origin, viewportPointToRay.Direction * 5000, raycastParams
      )

      if raycast then
        local character3 = localPlayer.Character

        if character3 then
          local instance = raycast.Instance

          if instance and instance:IsA("BasePart") then
            local humanoidRootPart2 = character3:FindFirstChild("HumanoidRootPart")

            if humanoidRootPart2 then
              humanoidRootPart2.CFrame = CFrame.new(instance.Position + Vector3.new(0, 5, 0))
            end
          end
        end
      end
    end

    task.wait(0.15)
  end
end

local function f8()
  if not c6r6Universal.hooks.antiKick then
    return
  end

  local rawmetatable = getrawmetatable(game)
  setreadonly(rawmetatable, false)
  rawmetatable.__namecall = c6r6Universal.hooks.antiKickOld
  setreadonly(rawmetatable, true)

  c6r6Universal.hooks.antiKick = nil
  c6r6Universal.hooks.antiKickOld = nil
end

local function f9()
  while v1.Move.spinbot do
    local character4 = localPlayer.Character

    if character4 then
      local humanoidRootPart3 = character4:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart3 then
        local cframe = CFrame.Angles(0, math.rad(v1.Move.spinSpeed), 0)
        humanoidRootPart3.CFrame = humanoidRootPart3.CFrame * cframe
      end
    end

    runService.RenderStepped:Wait()
  end
end

local function getCharacter()
  local character5 = localPlayer.Character

  if not character5 then
    return nil
  end

  local humanoid = character5:FindFirstChildOfClass("Humanoid")

  if not humanoid or humanoid.Health <= 0 then
    return nil
  end

  return character5, humanoid
end

local function f10()
  while v1.Trigger.on do
    local now2 = os.clock()

    local v2 = v1.Trigger.delay
      + (v1.Trigger.randomDelay > 0 and math.random() * v1.Trigger.randomDelay or 0)

    if now2 - v1.Trigger.last >= v2 then
      local getMouseLocation2 = userInputService:GetMouseLocation()

      local raycastParams2 = RaycastParams.new()
      raycastParams2.FilterType = Enum.RaycastFilterType.Exclude
      raycastParams2.FilterDescendantsInstances = { localPlayer.Character }

      local viewportPointToRay2 = currentCamera:ViewportPointToRay(
        getMouseLocation2.X, getMouseLocation2.Y
      )

      local raycast2 = workspaceService:Raycast(
        viewportPointToRay2.Origin, viewportPointToRay2.Direction * 1000, raycastParams2
      )

      if raycast2 then
        local model = raycast2.Instance:FindFirstAncestorOfClass("Model")

        if model then
          local humanoid2 = model:FindFirstChildOfClass("Humanoid")
          local getPlayerFromCharacter = players:GetPlayerFromCharacter(model)

          if humanoid2 and humanoid2.Health > 0 and getPlayerFromCharacter
            and getPlayerFromCharacter ~= localPlayer then
            if not v1.Trigger.team or getPlayerFromCharacter.Team ~= localPlayer.Team then
              local flag = true

              if v1.Trigger.smart then
                local getState = humanoid2:GetState()

                if getState == Enum.HumanoidStateType.Dead
                  or getState == Enum.HumanoidStateType.FallingDown then
                  flag = false
                end
              end

              if flag then
                for _, value3 in ipairs(localPlayer.Character:GetChildren()) do
                  if value3:IsA("Tool") then
                    v1.Trigger.last = now2
                    pcall(function() value3:Activate() end)
                    break
                  end
                end
              end
            end
          end
        end
      end
    end

    runService.RenderStepped:Wait()
  end
end

local function f11()
  if not c6r6Universal.hooks.antiTP then
    return
  end

  pcall(function()
    local teleport = c6r6Universal.hooks.teleport

    teleportService.Teleport = teleport.Teleport
    teleportService.TeleportToPlaceInstance = teleport.TeleportToPlaceInstance
    teleportService.TeleportToPrivateServer = teleport.TeleportToPrivateServer
    teleportService.TeleportPartyAsync = teleport.TeleportPartyAsync
  end)

  c6r6Universal.hooks.teleport = nil
  c6r6Universal.hooks.antiTP = nil
end

local function makeTextLabel(text)
  local c6r6Esp = Instance.new("BillboardGui")
  c6r6Esp.Name = "c6r6_esp"
  c6r6Esp.Size = UDim2.fromOffset(220, 100)
  c6r6Esp.StudsOffset = Vector3.new(0, 3, 0)
  c6r6Esp.AlwaysOnTop = true
  c6r6Esp.Adornee = text.hrp
  c6r6Esp.Parent = text.char

  local box = Instance.new("Frame", c6r6Esp)
  box.Name = "Box"
  box.BackgroundTransparency = 1
  box.BorderSizePixel = 0
  box.Size = UDim2.fromScale(1, 1)

  local instance2 = Instance.new("UIStroke", box)
  instance2.Color = v1.ESP.boxColor
  instance2.Thickness = 1

  local fill = Instance.new("Frame", box)
  fill.Name = "Fill"
  fill.Size = UDim2.fromScale(1, 1)
  fill.BackgroundColor3 = v1.ESP.filledColor
  fill.BackgroundTransparency = 0.6
  fill.BorderSizePixel = 0
  fill.Visible = false

  local name = Instance.new("TextLabel", c6r6Esp)
  name.Name = "Name"
  name.BackgroundTransparency = 1
  name.Size = UDim2.new(1, 0, 0, 14)
  name.Position = UDim2.new(0, 0, 0, -16)
  name.Font = Enum.Font.GothamBold
  name.TextSize = 11
  name.TextColor3 = v1.ESP.nameColor
  name.TextStrokeTransparency = 0
  name.Text = text.plr.Name

  local hp = Instance.new("TextLabel", c6r6Esp)
  hp.Name = "HP"
  hp.BackgroundTransparency = 1
  hp.Size = UDim2.new(1, 0, 0, 12)
  hp.Position = UDim2.new(0, 0, 0, 2)
  hp.Font = Enum.Font.Gotham
  hp.TextSize = 10
  hp.TextColor3 = Color3.fromRGB(255, 120, 120)

  local healthBarOuter = Instance.new("Frame", c6r6Esp)
  healthBarOuter.Name = "HealthBarOuter"
  healthBarOuter.Size = UDim2.new(0, 4, 1, 0)
  healthBarOuter.Position = UDim2.new(0, -6, 0, 0)
  healthBarOuter.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
  healthBarOuter.BorderSizePixel = 0

  local healthBar = Instance.new("Frame", healthBarOuter)
  healthBar.Name = "HealthBar"
  healthBar.Size = UDim2.new(1, 0, 1, 0)
  healthBar.BackgroundColor3 = Color3.fromRGB(80, 255, 80)
  healthBar.BorderSizePixel = 0

  local dist = Instance.new("TextLabel", c6r6Esp)
  dist.Name = "Dist"
  dist.BackgroundTransparency = 1
  dist.Size = UDim2.new(1, 0, 0, 12)
  dist.Position = UDim2.new(0, 0, 0, 16)
  dist.Font = Enum.Font.Gotham
  dist.TextSize = 10
  dist.TextColor3 = Color3.fromRGB(200, 200, 200)

  local weapon = Instance.new("TextLabel", c6r6Esp)
  weapon.Name = "Weapon"
  weapon.BackgroundTransparency = 1
  weapon.Size = UDim2.new(1, 0, 0, 12)
  weapon.Position = UDim2.new(0, 0, 0, 30)
  weapon.Font = Enum.Font.Gotham
  weapon.TextSize = 10
  weapon.TextColor3 = Color3.fromRGB(200, 200, 255)

  local headDot = Instance.new("Frame", c6r6Esp)
  headDot.Name = "HeadDot"
  headDot.Size = UDim2.fromOffset(6, 6)
  headDot.AnchorPoint = Vector2.new(0.5, 0.5)
  headDot.Position = UDim2.new(0.5, 0, 0, 0)
  headDot.BackgroundColor3 = v1.ESP.boxColor
  headDot.BorderSizePixel = 0
  headDot.Visible = false

  local corners = {}

  for _, value4 in ipairs({ "CornerTL", "CornerTR", "CornerBL", "CornerBR" }) do
    local instance3 = Instance.new("Frame", c6r6Esp)
    instance3.Name = value4
    instance3.Size = UDim2.new(0.3, 0, 0, 2)
    instance3.BackgroundColor3 = v1.ESP.boxColor
    instance3.BorderSizePixel = 0

    if value4 == "CornerTL" then
      instance3.Position = UDim2.new(0, 0, 0, 0)
    elseif value4 == "CornerTR" then
      instance3.Position = UDim2.new(0.7, 0, 0, 0)
    elseif value4 == "CornerBL" then
      instance3.Position = UDim2.new(0, 0, 1, -2)
    else
      instance3.Position = UDim2.new(0.7, 0, 1, -2)
    end

    instance3.Visible = false
    table.insert(corners, instance3)
  end

  local frame = Instance.new("Frame")
  frame.Name = "c6r6_tracer_" .. text.plr.Name
  frame.AnchorPoint = Vector2.new(0.5, 0.5)
  frame.BorderSizePixel = 0
  frame.BackgroundColor3 = v1.ESP.tracerColor
  frame.Parent = coreGui
  frame.Visible = false

  local instance4

  if v1.ESP.chams then
    instance4 = Instance.new("Highlight", text.char)
    instance4.FillColor = v1.ESP.chamsFill
    instance4.FillTransparency = v1.ESP.chamsTransparency
    instance4.OutlineColor = v1.ESP.chamsOutline
    instance4.OutlineTransparency = 0

    instance4.DepthMode = v1.ESP.chamsMaterial == "AlwaysOnTop"
        and Enum.HighlightDepthMode.AlwaysOnTop
      or Enum.HighlightDepthMode.Occluded
  end

  local skeletonFrames = {}

  if v1.ESP.skeleton then
    for i = 1, 15 do
      local frame2 = Instance.new("Frame")
      frame2.AnchorPoint = Vector2.new(0.5, 0.5)
      frame2.BorderSizePixel = 0
      frame2.BackgroundColor3 = v1.ESP.skeletonColor
      frame2.Parent = coreGui
      frame2.Visible = false

      table.insert(skeletonFrames, frame2)
    end
  end

  v1.ESP.objs[text.char] = {
    gui = c6r6Esp,
    tracer = frame,
    hl = instance4,
    corners = corners,
    skeletonFrames = skeletonFrames,
    head = text.head,
    hrp = text.hrp,
    plr = text.plr,
    last = os.clock(),
  }
end

local function f12(head, hum, pred)
  if pred <= 0 then
    return head.Position
  end

  local assemblyLinearVelocity = hum.RootPart and hum.RootPart.AssemblyLinearVelocity
    or Vector3.zero

  return head.Position + assemblyLinearVelocity * pred
end

local function getVector(position)
  local screenPoint, onScreen = currentCamera:WorldToViewportPoint(position)

  if not onScreen or screenPoint.Z <= 0 then
    return nil
  end

  return Vector2.new(screenPoint.X, screenPoint.Y)
end

local function f13()
  local list = {}

  for _, value5 in ipairs(players:GetPlayers()) do
    if value5 ~= localPlayer then
      local character6 = value5.Character

      if character6 then
        local humanoid3 = character6:FindFirstChildOfClass("Humanoid")
        local humanoidRootPart4 = character6:FindFirstChild("HumanoidRootPart")

        if humanoid3 and humanoid3.Health > 0 and humanoidRootPart4 then
          table.insert(list, {
            plr = value5,
            char = character6,
            hum = humanoid3,
            hrp = humanoidRootPart4,
            head = character6:FindFirstChild("Head"),
          })
        end
      end
    end
  end

  return list
end

local function f14()
  if c6r6Universal.hooks.antiKick then
    return
  end

  local rawmetatable2 = getrawmetatable(game)
  local namecall = rawmetatable2.__namecall
  setreadonly(rawmetatable2, false)
  c6r6Universal.hooks.antiKickOld = namecall

  rawmetatable2.__namecall = newcclosure(function(p3, ...)
    if getnamecallmethod() == "Kick" and v1.Player.antiKick then
      return nil
    end

    return namecall(p3, ...)
  end)

  setreadonly(rawmetatable2, true)
  c6r6Universal.hooks.antiKick = true
end

local function f15()
  if c6r6Universal.hooks.antiTP then
    return
  end

  local teleport2 = teleportService.Teleport
  local teleportToPlaceInstance = teleportService.TeleportToPlaceInstance
  local teleportToPrivateServer = teleportService.TeleportToPrivateServer
  local teleportPartyAsync = teleportService.TeleportPartyAsync

  c6r6Universal.hooks.teleport = {
    Teleport = teleport2,
    TeleportToPlaceInstance = teleportToPlaceInstance,
    TeleportToPrivateServer = teleportToPrivateServer,
    TeleportPartyAsync = teleportPartyAsync,
  }

  local function f16(fn)
    return function(p4, ...)
      if v1.Player.antiTeleport then
        return nil
      end

      return fn(p4, ...)
    end
  end

  pcall(function()
    teleportService.Teleport = f16(teleport2)
    teleportService.TeleportToPlaceInstance = f16(teleportToPlaceInstance)
    teleportService.TeleportToPrivateServer = f16(teleportToPrivateServer)
    teleportService.TeleportPartyAsync = f16(teleportPartyAsync)
  end)

  c6r6Universal.hooks.antiTP = true
end

local function makeVirtualUser()
  while v1.Player.antiAfk do
    local virtualUser2 = Instance.new("VirtualUser")
    virtualUser2.Parent = virtualUser

    pcall(function()
      virtualUser2:CaptureController()
      virtualUser2:ClickButton2(Vector2.zero)
    end)

    task.wait(60)
  end
end

local function f17()
  if not c6r6Universal.hooks.silent then
    return
  end

  local rawmetatable3 = getrawmetatable(game)
  setreadonly(rawmetatable3, false)
  rawmetatable3.__namecall = c6r6Universal.hooks.silentOld
  setreadonly(rawmetatable3, true)

  c6r6Universal.hooks.silent = nil
  c6r6Universal.hooks.silentOld = nil
end

local function f18()
  while v1.Move.speedOn do
    local _, v3 = getCharacter()

    if v3 then
      v3.WalkSpeed = v1.Move.speed
    end

    task.wait(0.1)
  end
end

local function makeBoolValue()
  while v1.Move.antiGrav do
    local character7 = localPlayer.Character

    if character7 then
      for _, value6 in ipairs(character7:GetChildren()) do
        if value6:IsA("BasePart") then
          if not value6:FindFirstChild("c6r6_origGrav") then
            local c6r6OrigGrav = Instance.new("BoolValue", value6)
            c6r6OrigGrav.Name = "c6r6_origGrav"
            c6r6OrigGrav.Value = value6.CustomPhysicalProperties ~= nil
          end
        end
      end

      local humanoidRootPart5 = character7:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart5 then
        humanoidRootPart5.CustomPhysicalProperties = PhysicalProperties.new(0.7, 0.3, 0.5, 1, 1)
      end
    end

    task.wait(0.3)
  end
end

local function f19()
  for _, value7 in ipairs(f13()) do
    local list2 = {}

    if v1.Hitbox.head and value7.head then
      table.insert(list2, value7.head)
    end

    if v1.Hitbox.body then
      table.insert(list2, value7.hrp)
    end

    if v1.Hitbox.arms then
      for _, value8 in ipairs({ "Left Arm", "Right Arm", "LeftUpperArm", "RightUpperArm" }) do
        local findFirstChild = value7.char:FindFirstChild(value8)

        if findFirstChild and findFirstChild:IsA("BasePart") then
          table.insert(list2, findFirstChild)
        end
      end
    end

    if v1.Hitbox.legs then
      for _, value9 in ipairs({ "Left Leg", "Right Leg", "LeftUpperLeg", "RightUpperLeg" }) do
        local findFirstChild2 = value7.char:FindFirstChild(value9)

        if findFirstChild2 and findFirstChild2:IsA("BasePart") then
          table.insert(list2, findFirstChild2)
        end
      end
    end

    for _, value10 in ipairs(list2) do
      if not v1.Hitbox.originals[value10] then
        v1.Hitbox.originals[value10] = {
          size = value10.Size,
          trans = value10.Transparency,
          collide = value10.CanCollide,
        }
      end

      value10.Size = Vector3.new(v1.Hitbox.size, v1.Hitbox.size, v1.Hitbox.size)

      if v1.Hitbox.visual then
        value10.Transparency = v1.Hitbox.trans
      end

      value10.CanCollide = false
      value10.Massless = true
    end
  end
end

local function getIsDescendantOf(head2)
  local raycastParams3 = RaycastParams.new()
  raycastParams3.FilterType = Enum.RaycastFilterType.Exclude
  raycastParams3.FilterDescendantsInstances = { localPlayer.Character }

  local raycast3 = workspaceService:Raycast(
    currentCamera.CFrame.Position, head2.Position - currentCamera.CFrame.Position,
    raycastParams3
  )

  return not raycast3 or raycast3.Instance:IsDescendantOf(head2.Parent)
end

local function makeBodyVelocity()
  local instance5, v4 = getCharacter()

  if not instance5 or not v4 then
    return
  end

  local humanoidRootPart6 = instance5:FindFirstChild("HumanoidRootPart")

  if not humanoidRootPart6 then
    return
  end

  v4.PlatformStand = true

  v1.Move.bv = Instance.new("BodyVelocity", humanoidRootPart6)
  v1.Move.bv.MaxForce = Vector3.new(100000, 100000, 100000)
  v1.Move.bv.Velocity = Vector3.zero
  v1.Move.bg = Instance.new("BodyGyro", humanoidRootPart6)
  v1.Move.bg.MaxTorque = Vector3.new(100000, 100000, 100000)
  v1.Move.bg.P = 10000

  f4("fly", function()
    while v1.Move.fly do
      local v5, v6 = getCharacter()

      if not v5 or not v6 or not v1.Move.bv or not v1.Move.bg then
        break
      end

      local zero = Vector3.zero

      if userInputService:IsKeyDown(Enum.KeyCode.W) then
        zero = zero + currentCamera.CFrame.LookVector
      end

      if userInputService:IsKeyDown(Enum.KeyCode.S) then
        zero = zero - currentCamera.CFrame.LookVector
      end

      if userInputService:IsKeyDown(Enum.KeyCode.A) then
        zero = zero - currentCamera.CFrame.RightVector
      end

      if userInputService:IsKeyDown(Enum.KeyCode.D) then
        zero = zero + currentCamera.CFrame.RightVector
      end

      if userInputService:IsKeyDown(Enum.KeyCode.Space) then
        zero = zero + Vector3.yAxis
      end

      if userInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
        zero = zero - Vector3.yAxis
      end

      if zero.Magnitude > 0 then
        zero = zero.Unit
      end

      v1.Move.bv.Velocity = zero * v1.Move.flySpeed
      v1.Move.bg.CFrame = currentCamera.CFrame

      runService.Heartbeat:Wait()
    end
  end)
end

local f20

local function f21()
  if c6r6Universal.hooks.silent then
    return
  end

  local rawmetatable4 = getrawmetatable(game)
  local namecall2 = rawmetatable4.__namecall
  setreadonly(rawmetatable4, false)
  c6r6Universal.hooks.silentOld = namecall2

  rawmetatable4.__namecall = newcclosure(function(p5, ...)
    local namecallmethod = getnamecallmethod()

    if (namecallmethod == "FindPartOnRayWithIgnoreList" or namecallmethod == "FindPartOnRay")
      and v1.Silent.on then
      if math.random(1, 100) > v1.Silent.chance then
        return namecall2(p5, ...)
      end

      local v7 = f20(v1.Silent.fov, v1.Silent.part, v1.Silent.wall, v1.Silent.team)

      if v7 then
        local head3 = v1.Silent.part == "Head" and v7.head or v7.hrp

        if head3 then
          local packed = table.pack(...)

          if packed[1] and typeof(packed[1]) == "Ray" then
            local origin = packed[1].Origin
            packed[1] = Ray.new(origin, head3.Position - origin)
          end

          return namecall2(p5, table.unpack(packed, 1, packed.n))
        end
      end
    end

    return namecall2(p5, ...)
  end)

  setreadonly(rawmetatable4, true)
  c6r6Universal.hooks.silent = true
end

function f20(p6, p7, p8, p9)
  local list3 = f13()

  if #list3 == 0 then
    return nil
  end

  local v8 = p6
  local getMouseLocation3 = userInputService:GetMouseLocation()
  local v9

  for _, value11 in ipairs(list3) do
    if not (p9 and value11.plr.Team == localPlayer.Team) then
      local head4 = p7 == "Head" and value11.head or value11.hrp

      if head4 then
        local vector = getVector(head4.Position)

        if vector then
          local magnitude = (vector - getMouseLocation3).Magnitude

          if magnitude < v8 and (not p8 or getIsDescendantOf(head4)) then
            v8 = magnitude
            v9 = value11
          end
        end
      end
    end
  end

  return v9
end

local function f22()
  while v1.Aim.on do
    local now3 = os.clock()

    if now3 - v1.Aim.lastacq >= v1.Aim.react then
      if not v1.Aim.sticky or not v1.Aim.current or v1.Aim.current.hum.Health <= 0 then
        v1.Aim.current = f20(v1.Aim.fov, v1.Aim.part, v1.Aim.wall, v1.Aim.team)
        v1.Aim.lastacq = now3
      end

      local current = v1.Aim.current

      if current and current.hum.Health > 0 then
        local head5 = v1.Aim.part == "Head" and current.head or current.hrp

        if head5 then
          local cframe2 = CFrame.lookAt(
            currentCamera.CFrame.Position, f12(head5, current.hum, v1.Aim.pred)
          )

          currentCamera.CFrame = currentCamera.CFrame:Lerp(cframe2, v1.Aim.smooth)
        end
      end
    end

    runService.RenderStepped:Wait()
  end
end

local function f23()
  while v1.Move.bhop do
    local _, v10 = getCharacter()

    if v10 and v10:GetState() == Enum.HumanoidStateType.Landed then
      pcall(function() v10:ChangeState(Enum.HumanoidStateType.Jumping) end)
    end

    runService.RenderStepped:Wait()
  end
end

local function makeSound()
  while v1.Misc.hitsound do
    for _, value12 in ipairs(f13()) do
      local v11 = v1.Misc.lastHealth[value12.char]

      if v11 and v11 > value12.hum.Health then
        local instance6 = Instance.new("Sound", coreGui)
        instance6.SoundId = v1.Misc.hitsoundId
        instance6.Volume = v1.Misc.hitsoundVolume
        instance6.PlayOnRemove = true
        instance6:Destroy()
      end

      v1.Misc.lastHealth[value12.char] = value12.hum.Health
    end

    task.wait(0.05)
  end

  v1.Misc.lastHealth = {}
end

local function f24()
  while v1.Move.antiSlow do
    local _, v12 = getCharacter()

    if v12 and v12.WalkSpeed < v1.Move.speed then
      v12.WalkSpeed = v1.Move.speed
    end

    task.wait(0.5)
  end
end

local function f25()
  while v1.Move.antiVoid do
    local character8 = localPlayer.Character

    if character8 then
      local humanoidRootPart7 = character8:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart7 and humanoidRootPart7.Position.Y < -50 then
        humanoidRootPart7.CFrame = CFrame.new(0, 50, 0)
      end
    end

    task.wait(0.5)
  end
end

local function f26()
  while v1.Move.infJump do
    if userInputService:IsKeyDown(Enum.KeyCode.Space) then
      local _, v13 = getCharacter()

      if v13 then
        v13:ChangeState(Enum.HumanoidStateType.Jumping)
      end
    end

    runService.RenderStepped:Wait()
  end
end

local function f27()
  if v1.Move.bv then
    v1.Move.bv:Destroy()
    v1.Move.bv = nil
  end

  if v1.Move.bg then
    v1.Move.bg:Destroy()
    v1.Move.bg = nil
  end

  local _, v14 = getCharacter()

  if v14 then
    v14.PlatformStand = false
  end

  f2("fly")
end

local function f28()
  for key3, value13 in pairs(v1.Hitbox.originals) do
    if key3 and key3.Parent then
      pcall(function()
        key3.Size = value13.size
        key3.Transparency = value13.trans
        key3.CanCollide = value13.collide
        key3.Massless = false
      end)
    end
  end

  v1.Hitbox.originals = {}
end

local function f29()
  while v1.Exploit.lockPos do
    local character9 = localPlayer.Character

    if character9 then
      local humanoidRootPart8 = character9:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart8 then
        if not v1.Exploit._lockCFrame then
          v1.Exploit._lockCFrame = humanoidRootPart8.CFrame
        end

        humanoidRootPart8.CFrame = v1.Exploit._lockCFrame
      end
    else
      v1.Exploit._lockCFrame = nil
    end

    runService.RenderStepped:Wait()
  end

  v1.Exploit._lockCFrame = nil
end

local function f30()
  while v1.Exploit.clickTP do
    if userInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
      local character10 = localPlayer.Character

      if character10 then
        local humanoidRootPart9 = character10:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart9 then
          local getMouseLocation4 = userInputService:GetMouseLocation()

          local viewportPointToRay3 = currentCamera:ViewportPointToRay(
            getMouseLocation4.X, getMouseLocation4.Y
          )

          local raycastParams4 = RaycastParams.new()
          raycastParams4.FilterType = Enum.RaycastFilterType.Exclude
          raycastParams4.FilterDescendantsInstances = { localPlayer.Character }

          local raycast4 = workspaceService:Raycast(
            viewportPointToRay3.Origin, viewportPointToRay3.Direction * 5000, raycastParams4
          )

          if raycast4 then
            humanoidRootPart9.CFrame = CFrame.new(raycast4.Position + Vector3.new(0, 3, 0))
          end
        end
      end
    end

    task.wait(0.1)
  end
end

local function f31()
  while v1.Tools.toolTP do
    local character11 = localPlayer.Character

    if character11 then
      for _, value14 in ipairs(players:GetPlayers()) do
        if value14 ~= localPlayer then
          local character12 = value14.Character

          if character12 then
            for _, value15 in ipairs(character12:GetChildren()) do
              if value15:IsA("Tool") then
                local handle = value15:FindFirstChild("Handle")

                if handle then
                  local humanoidRootPart10 = character11:FindFirstChild("HumanoidRootPart")

                  if humanoidRootPart10 then
                    humanoidRootPart10.CFrame = CFrame.new(handle.Position + Vector3.new(0, 3, 0))
                  end
                end
              end
            end
          end
        end
      end
    end

    task.wait(0.3)
  end
end

local function f32()
  while v1.Move.antiRagdoll do
    local character13 = localPlayer.Character

    if character13 then
      local humanoid4 = character13:FindFirstChildOfClass("Humanoid")

      if humanoid4 then
        local getState2 = humanoid4:GetState()

        if getState2 == Enum.HumanoidStateType.FallingDown
          or getState2 == Enum.HumanoidStateType.Ragdoll then
          humanoid4:ChangeState(Enum.HumanoidStateType.GettingUp)
        end

        if humanoid4.PlatformStand then
          humanoid4.PlatformStand = false
        end
      end
    end

    runService.RenderStepped:Wait()
  end
end

local function f33()
  while v1.Move.gravityOn do
    workspaceService.Gravity = v1.Move.gravity
    task.wait(0.1)
  end
end

f3(f27)

local function f34()
  while v1.Move.noclip do
    local character14 = localPlayer.Character

    if character14 then
      for _, value16 in ipairs(character14:GetDescendants()) do
        if value16:IsA("BasePart") and value16.CanCollide then
          value16.CanCollide = false
        end
      end
    end

    task.wait(0.1)
  end

  local character15 = localPlayer.Character

  if character15 then
    for _, value17 in ipairs(character15:GetDescendants()) do
      if value17:IsA("BasePart") then
        value17.CanCollide = true
      end
    end
  end
end

local function f35()
  while v1.Tools.grabBackpack do
    local parent = getBackpack()

    if parent then
      for _, value18 in ipairs(players:GetPlayers()) do
        if value18 ~= localPlayer then
          local backpack = value18:FindFirstChildOfClass("Backpack")

          if backpack then
            for _, value19 in ipairs(backpack:GetChildren()) do
              if value19:IsA("Tool") then
                pcall(function() value19.Parent = parent end)
              end
            end
          end
        end
      end
    end

    task.wait(0.5)
  end
end

local function makeVirtualUser2()
  while v1.Exploit.autoClick do
    pcall(function()
      local virtualUser3 = Instance.new("VirtualUser")
      virtualUser3.Parent = virtualUser
      virtualUser3:CaptureController()
      virtualUser3:ClickButton1(Vector2.new(0, 0))
    end)

    task.wait(v1.Exploit.autoClickDelay)
  end
end

local function f36()
  while v1.Exploit.partGod do
    local character16 = localPlayer.Character

    if character16 then
      for _, value20 in ipairs(character16:GetChildren()) do
        if value20:IsA("BasePart") then
          value20.CanCollide = false
          value20.Anchored = true
        end
      end
    end

    task.wait(0.1)
  end

  local character17 = localPlayer.Character

  if character17 then
    for _, value21 in ipairs(character17:GetChildren()) do
      if value21:IsA("BasePart") then
        value21.Anchored = false
      end
    end
  end
end

local function f37()
  while v1.Move.jumpOn do
    local _, v15 = getCharacter()

    if v15 then
      v15.JumpPower = v1.Move.jump
    end

    task.wait(0.1)
  end
end

local function f38()
  while v1.Move.freeze do
    local character18 = localPlayer.Character

    if character18 then
      for _, value22 in ipairs(character18:GetDescendants()) do
        if value22:IsA("BasePart") then
          value22.Anchored = true
        end
      end
    end

    task.wait(0.1)
  end

  local character19 = localPlayer.Character

  if character19 then
    for _, value23 in ipairs(character19:GetDescendants()) do
      if value23:IsA("BasePart") then
        value23.Anchored = false
      end
    end
  end
end

local function f39()
  while v1.Player.invisible do
    local character20 = localPlayer.Character

    if character20 then
      for _, value24 in ipairs(character20:GetDescendants()) do
        if value24:IsA("BasePart") and value24.Name ~= "HumanoidRootPart" then
          value24.LocalTransparencyModifier = 1
        end
      end
    end

    task.wait(0.1)
  end

  local character21 = localPlayer.Character

  if character21 then
    for _, value25 in ipairs(character21:GetDescendants()) do
      if value25:IsA("BasePart") then
        value25.LocalTransparencyModifier = 0
      end
    end
  end
end

local function f40()
  while v1.Move.antiStun do
    local character22 = localPlayer.Character

    if character22 then
      local humanoid5 = character22:FindFirstChildOfClass("Humanoid")

      if humanoid5 then
        if humanoid5.PlatformStand then
          humanoid5.PlatformStand = false
        end

        humanoid5.WalkSpeed = v1.Move.speed
        humanoid5.JumpPower = v1.Move.jump
      end
    end

    task.wait(0.2)
  end
end

local function f41()
  while v1.Tools.grabTools do
    local parent2 = getBackpack()

    if parent2 then
      for _, value26 in ipairs(players:GetPlayers()) do
        if value26 ~= localPlayer then
          local character23 = value26.Character

          if character23 then
            for _, value27 in ipairs(character23:GetChildren()) do
              if value27:IsA("Tool") then
                pcall(function() value27.Parent = parent2 end)
              end
            end
          end
        end
      end
    end

    task.wait(0.5)
  end
end

local function makeForceField()
  while v1.Player.godmode do
    local character24 = localPlayer.Character

    if character24 then
      local c6r6FF = character24:FindFirstChild("c6r6_FF")

      if not c6r6FF then
        local c6r6FF2 = Instance.new("ForceField", character24)
        c6r6FF2.Name = "c6r6_FF"
        c6r6FF2.Visible = v1.Player.ffMode
      else
        c6r6FF.Visible = v1.Player.ffMode
      end

      local humanoid6 = character24:FindFirstChildOfClass("Humanoid")

      if humanoid6 then
        pcall(function()
          humanoid6.MaxHealth = math.huge
          humanoid6.Health = math.huge
        end)
      end
    end

    task.wait(0.5)
  end

  local character25 = localPlayer.Character
  local humanoid7

  if character25 then
    local c6r6FF3 = character25:FindFirstChild("c6r6_FF")

    if c6r6FF3 then
      c6r6FF3:Destroy()
    end

    humanoid7 = character25:FindFirstChildOfClass("Humanoid")

    if humanoid7 then
      pcall(function()
        humanoid7.MaxHealth = 100
        humanoid7.Health = 100
      end)
    end
  end
end

local function makeScreenGui()
  if v1.Interface.crosshairGui then
    v1.Interface.crosshairGui:Destroy()
    v1.Interface.crosshairGui = nil
  end

  if not v1.Interface.crosshair then
    return
  end

  local c6r6Crosshair = Instance.new("ScreenGui")
  c6r6Crosshair.Name = "c6r6_crosshair"
  c6r6Crosshair.IgnoreGuiInset = true
  c6r6Crosshair.ResetOnSpawn = false
  c6r6Crosshair.Parent = coreGui

  local function makeFrame(p10, p11, p12, p13)
    local instance7 = Instance.new("Frame", c6r6Crosshair)
    instance7.Position = UDim2.fromOffset(p10, p11)
    instance7.Size = UDim2.fromOffset(p12, p13)
    instance7.BackgroundColor3 = v1.Interface.crosshairColor
    instance7.BorderSizePixel = 0
  end

  local v16 = currentCamera.ViewportSize.X / 2
  local v17 = currentCamera.ViewportSize.Y / 2
  local crosshairSize = v1.Interface.crosshairSize
  local crosshairThickness = v1.Interface.crosshairThickness

  if v1.Interface.crosshairStyle == "Cross" then
    makeFrame(
      v16 - crosshairSize, v17 - crosshairThickness / 2, crosshairSize, crosshairThickness
    )

    makeFrame(v16, v17 - crosshairSize, crosshairThickness, crosshairSize)

    makeFrame(
      v16 - crosshairSize, v17 + crosshairThickness / 2, crosshairSize, crosshairThickness
    )

    makeFrame(v16 - crosshairThickness / 2, v17, crosshairThickness, crosshairSize)
  elseif v1.Interface.crosshairStyle == "Dot" then
    makeFrame(v16 - crosshairSize / 2, v17 - crosshairSize / 2, crosshairSize, crosshairSize)
  elseif v1.Interface.crosshairStyle == "Circle" then
    local instance8 = Instance.new("Frame", c6r6Crosshair)
    instance8.Position = UDim2.fromOffset(v16 - crosshairSize, v17 - crosshairSize)
    instance8.Size = UDim2.fromOffset(crosshairSize * 2, crosshairSize * 2)
    instance8.BackgroundTransparency = 1

    local instance9 = Instance.new("UIStroke", instance8)
    instance9.Color = v1.Interface.crosshairColor
    instance9.Thickness = crosshairThickness

    Instance.new("UICorner", instance8).CornerRadius = UDim.new(1, 0)
  end

  v1.Interface.crosshairGui = c6r6Crosshair
end

local function f42()
  while v1.Misc.fpsBoost do
    pcall(function()
      for _, value28 in ipairs(workspaceService:GetDescendants()) do
        if value28:IsA("ParticleEmitter") or value28:IsA("Trail") or value28:IsA("Smoke")
          or value28:IsA("Fire") or value28:IsA("Sparkles") then
          value28.Enabled = false
        end
      end
    end)

    task.wait(2)
  end
end

local function f43()
  if v1.World.fullbright then
    v1.World.oldLighting.Ambient = lighting.Ambient
    v1.World.oldLighting.OutdoorAmbient = lighting.OutdoorAmbient
    v1.World.oldLighting.Brightness = lighting.Brightness
    v1.World.oldLighting.ClockTime = lighting.ClockTime
    v1.World.oldLighting.FogEnd = lighting.FogEnd

    lighting.Ambient = Color3.new(1, 1, 1)
    lighting.OutdoorAmbient = Color3.new(1, 1, 1)
    lighting.Brightness = 3
    lighting.ClockTime = 14
    lighting.FogEnd = 1000000
  else
    for key4, value29 in pairs(v1.World.oldLighting) do
      pcall(function() lighting[key4] = value29 end)
    end

    v1.World.oldLighting = {}
  end

  if v1.World.ambient then
    lighting.Ambient = v1.World.ambientColor
  end

  if v1.World.brightness then
    lighting.Brightness = v1.World.brightnessValue
  end

  if v1.World.noFog then
    lighting.FogEnd = v1.World.fogEnd
  end

  if v1.World.time then
    lighting.ClockTime = v1.World.timeValue
  end

  if v1.World.fovOn then
    v1.World.oldFov = currentCamera.FieldOfView
    currentCamera.FieldOfView = v1.World.fov
  else
    currentCamera.FieldOfView = v1.World.oldFov or 70
  end
end

f3(function()
  v1.World.fullbright = false
  v1.World.fovOn = false
  f43()
end)

local function f44()
  for _, _ in ipairs(f13()) do
    for _, value30 in ipairs(localPlayer.Character:GetChildren()) do
      if value30:IsA("Tool") then
        pcall(function() value30:Activate() end)
        break
      end
    end

    task.wait(0.1)
  end
end

local function f45()
  while v1.Exploit.killAll do
    f44()
    task.wait(0.3)
  end
end

local function f46(key5)
  local v18 = v1.ESP.objs[key5]

  if not v18 then
    return
  end

  if v18.gui and v18.gui.Parent then
    v18.gui:Destroy()
  end

  if v18.tracer and v18.tracer.Parent then
    v18.tracer:Destroy()
  end

  if v18.hl and v18.hl.Parent then
    v18.hl:Destroy()
  end

  if v18.skeletonFrames then
    for _, value31 in ipairs(v18.skeletonFrames) do
      if value31.Parent then
        value31:Destroy()
      end
    end
  end

  v1.ESP.objs[key5] = nil
end

local f47

local function f48()
  local vector2

  while v1.ESP.on do
    local v19 = {}

    for _, value32 in ipairs(f13()) do
      v19[value32.char] = true
      local magnitude2 = (value32.hrp.Position - currentCamera.CFrame.Position).Magnitude

      if magnitude2 > v1.ESP.maxDist then
        if v1.ESP.objs[value32.char] then
          v1.ESP.objs[value32.char].gui.Enabled = false
        end
      else
        if not v1.ESP.objs[value32.char] then
          makeTextLabel(value32)
        end

        local v20 = v1.ESP.objs[value32.char]

        if v20 and v20.gui and v20.gui.Parent then
          v20.gui.Enabled = true
          v20.gui.Adornee = value32.hrp

          for _, value33 in ipairs(v20.gui:GetChildren()) do
            if value33.Name == "Dist" then
              value33.Text = math.floor(magnitude2) .. "m"
              value33.Visible = v1.ESP.dist
            elseif value33.Name == "HP" then
              value33.Text = "HP: " .. math.floor(value32.hum.Health)
              value33.Visible = v1.ESP.health
            elseif value33.Name == "Name" then
              value33.Visible = v1.ESP.name
              value33.TextColor3 = v1.ESP.nameColor
            elseif value33.Name == "Box" then
              value33.Visible = v1.ESP.box and v1.ESP.boxStyle == "Full"

              for _, value34 in ipairs(value33:GetChildren()) do
                if value34.Name == "Fill" then
                  value34.Visible = v1.ESP.fillBox
                  value34.BackgroundColor3 = v1.ESP.filledColor
                end

                if value34:IsA("UIStroke") then
                  value34.Color = v1.ESP.boxColor
                end
              end
            elseif value33.Name == "HeadDot" then
              value33.Visible = v1.ESP.headDot
              value33.BackgroundColor3 = v1.ESP.boxColor
            elseif value33.Name == "Weapon" then
              local tool = value32.char:FindFirstChildOfClass("Tool")

              if tool then
                value33.Text = tool.Name
                value33.Visible = v1.ESP.weapon
              else
                value33.Visible = false
              end
            elseif value33.Name == "HealthBarOuter" then
              value33.Visible = v1.ESP.healthBar
              local healthBar2 = value33:FindFirstChild("HealthBar")

              if healthBar2 then
                local clamped = math.clamp(value32.hum.Health / value32.hum.MaxHealth, 0, 1)
                healthBar2.Size = UDim2.new(1, 0, clamped, 0)
                healthBar2.Position = UDim2.new(0, 0, 1 - clamped, 0)
              end
            elseif value33.Name == "CornerTL" or value33.Name == "CornerTR"
              or value33.Name == "CornerBL" or value33.Name == "CornerBR" then
              value33.Visible = v1.ESP.box and v1.ESP.boxStyle == "Corner"
              value33.BackgroundColor3 = v1.ESP.boxColor
            end
          end

          if v20.tracer and v20.tracer.Parent then
            local vector3 = getVector(value32.hrp.Position)

            if vector3 and v1.ESP.tracer then
              if v1.ESP.tracerOrigin == "Bottom" then
                vector2 = Vector2.new(
                  currentCamera.ViewportSize.X / 2, currentCamera.ViewportSize.Y
                )
              elseif v1.ESP.tracerOrigin == "Center" then
                vector2 = Vector2.new(
                  currentCamera.ViewportSize.X / 2, currentCamera.ViewportSize.Y / 2
                )
              else
                vector2 = Vector2.new(currentCamera.ViewportSize.X / 2, 0)
              end

              local v21 = vector3

              if v1.ESP.tracerTarget == "Head" and value32.head then
                local vector4 = getVector(value32.head.Position)

                if vector4 then
                  v21 = vector4
                end
              end

              local v22 = v21 - vector2

              v20.tracer.Position = UDim2.fromOffset(
                (vector2.X + v21.X) / 2, (vector2.Y + v21.Y) / 2
              )

              v20.tracer.Size = UDim2.fromOffset(v22.Magnitude, 1)
              v20.tracer.Rotation = math.deg(math.atan2(v22.Y, v22.X))
              v20.tracer.BackgroundColor3 = v1.ESP.tracerColor
              v20.tracer.Visible = true
            else
              v20.tracer.Visible = false
            end
          end

          if v1.ESP.skeleton then
            f47(v20, value32)
          end
        end
      end
    end

    for key6, _ in pairs(v1.ESP.objs) do
      if not v19[key6] then
        f46(key6)
      end
    end

    task.wait(0.05)
  end

  for key7, _ in pairs(v1.ESP.objs) do
    f46(key7)
  end
end

function f47(p14, p15)
  if not p14.skeletonFrames or #p14.skeletonFrames == 0 then
    return
  end

  local list4

  if p15.char:FindFirstChild("UpperTorso") then
    list4 = {
      { "Head", "UpperTorso" }, { "UpperTorso", "LowerTorso" },
      { "LowerTorso", "LeftUpperLeg" }, { "LeftUpperLeg", "LeftLowerLeg" },
      { "LeftLowerLeg", "LeftFoot" }, { "LowerTorso", "RightUpperLeg" },
      { "RightUpperLeg", "RightLowerLeg" }, { "RightLowerLeg", "RightFoot" },
      { "UpperTorso", "LeftUpperArm" }, { "LeftUpperArm", "LeftLowerArm" },
      { "LeftLowerArm", "LeftHand" }, { "UpperTorso", "RightUpperArm" },
      { "RightUpperArm", "RightLowerArm" }, { "RightLowerArm", "RightHand" },
    }
  else
    list4 = {
      { "Head", "Torso" }, { "Torso", "Left Arm" }, { "Torso", "Right Arm" },
      { "Torso", "Left Leg" }, { "Torso", "Right Leg" },
    }
  end

-- https://leakd.fr
  local v23 = 1

  for _, value35 in ipairs(list4) do
    if v23 > #p14.skeletonFrames then
      break
    end

    local findFirstChild3 = p15.char:FindFirstChild(value35[1])
    local findFirstChild4 = p15.char:FindFirstChild(value35[2])

    if findFirstChild3 and findFirstChild4 and findFirstChild3:IsA("BasePart")
      and findFirstChild4:IsA("BasePart") then
      local vector5 = getVector(findFirstChild3.Position)
      local vector6 = getVector(findFirstChild4.Position)

      if vector5 and vector6 then
        local v24 = p14.skeletonFrames[v23]
        local v25 = vector6 - vector5

        v24.Position = UDim2.fromOffset(
          (vector5.X + vector6.X) / 2, (vector5.Y + vector6.Y) / 2
        )

        v24.Size = UDim2.fromOffset(v25.Magnitude, 1)
        v24.Rotation = math.deg(math.atan2(v25.Y, v25.X))
        v24.BackgroundColor3 = v1.ESP.skeletonColor
        v24.Visible = true

        v23 = v23 + 1
      end
    end
  end

  for j = v23, #p14.skeletonFrames do
    p14.skeletonFrames[j].Visible = false
  end
end

f3(function()
  for key8, _ in pairs(v1.ESP.objs) do
    f46(key8)
  end
end)

local drawing = getgenv().Drawing

local function getCircle(fovColor)
  if not drawing then
    return nil
  end

  local circle = drawing.new("Circle")
  circle.Thickness = 1
  circle.Color = fovColor
  circle.Filled = false
  circle.Visible = false

  return circle
end

v1.Aim.circle = getCircle(v1.Aim.fovColor)
v1.Silent.circle = getCircle(v1.Silent.fovColor)
v1.Trigger.circle = getCircle(v1.Trigger.fovColor)

f4("circles", function()
  while not c6r6Universal.destroyed do
    local getMouseLocation5 = userInputService:GetMouseLocation()

    if v1.Aim.circle then
      v1.Aim.circle.Visible = v1.Aim.on and v1.Aim.show
      v1.Aim.circle.Radius = v1.Aim.fov
      v1.Aim.circle.Position = getMouseLocation5
      v1.Aim.circle.Color = v1.Aim.fovColor
    end

    if v1.Silent.circle then
      v1.Silent.circle.Visible = v1.Silent.on and v1.Silent.show
      v1.Silent.circle.Radius = v1.Silent.fov
      v1.Silent.circle.Position = getMouseLocation5
      v1.Silent.circle.Color = v1.Silent.fovColor
    end

    if v1.Trigger.circle then
      v1.Trigger.circle.Visible = v1.Trigger.on and v1.Trigger.show
      v1.Trigger.circle.Radius = v1.Trigger.fov
      v1.Trigger.circle.Position = getMouseLocation5
      v1.Trigger.circle.Color = v1.Trigger.fovColor
    end

    runService.RenderStepped:Wait()
  end
end)

f3(function()
  if v1.Aim.circle then
    v1.Aim.circle:Remove()
  end

  if v1.Silent.circle then
    v1.Silent.circle:Remove()
  end

  if v1.Trigger.circle then
    v1.Trigger.circle:Remove()
  end
end)

local function f49()
  while v1.Interface.watermark do
    if v1.Interface.watermarkGui then
      local now4 = os.clock()

      if now4 - v1.Interface.lastUpdate > 0.5 then
        v1.Interface.lastUpdate = now4
        local rounded = math.floor(1 / math.max(runService.RenderStepped:Wait() + 0.001, 0.001))
        v1.Interface.fpsLabel.Text = "FPS: " .. rounded
        local getNetworkPing = localPlayer:GetNetworkPing()
        v1.Interface.pingLabel.Text = "Ping: " .. math.floor(getNetworkPing * 1000) .. "ms"
      else
        task.wait(0.5)
      end
    else
      task.wait(0.1)
    end
  end
end

local function f50()
  while v1.Chat.spamOn do
    pcall(function()
      if textChatService.ChatVersion == Enum.ChatVersion.TextChatService then
        local textChannels = textChatService:FindFirstChild("TextChannels")

        if textChannels then
          local rbxGeneral = textChannels:FindFirstChild("RBXGeneral")

          if rbxGeneral then
            rbxGeneral:SendAsync(v1.Chat.spamMessage)
          end
        end
      else
        local defaultChatSystemChatEvents = replicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")

        if defaultChatSystemChatEvents then
          local sayMessageRequest = defaultChatSystemChatEvents:FindFirstChild("SayMessageRequest")

          if sayMessageRequest then
            sayMessageRequest:FireServer(v1.Chat.spamMessage, "All")
          end
        end
      end
    end)

    task.wait(v1.Chat.spamRate)
  end
end

getConnect(userInputService.InputBegan:Connect(function(input, p16)
  if p16 then
    return
  end

  if v1.Aim.mode == "Hold" and input.KeyCode == Enum.KeyCode[v1.Aim.key] then
    if not v1.Aim.on then
      v1.Aim.on = true
      f4("aim", f22)
    end
  end
end))

getConnect(userInputService.InputEnded:Connect(function(input2)
  if v1.Aim.mode == "Hold" and input2.KeyCode == Enum.KeyCode[v1.Aim.key] then
    v1.Aim.on = false
    v1.Aim.current = nil
    f2("aim")
  end
end))

local combatTab = c6r6UniversalWindow:CreateTab("Combat", nil)
local visualsTab = c6r6UniversalWindow:CreateTab("Visuals", nil)
local movementTab = c6r6UniversalWindow:CreateTab("Movement", nil)
local playerTab = c6r6UniversalWindow:CreateTab("Player", nil)
local exploitsTab = c6r6UniversalWindow:CreateTab("Exploits", nil)
local toolsTab = c6r6UniversalWindow:CreateTab("Tools", nil)
local worldTab = c6r6UniversalWindow:CreateTab("World", nil)
local serverTab = c6r6UniversalWindow:CreateTab("Server", nil)
local chatTab = c6r6UniversalWindow:CreateTab("Chat", nil)
local interfaceTab = c6r6UniversalWindow:CreateTab("Interface", nil)
local settingsTab = c6r6UniversalWindow:CreateTab("Settings", nil)

combatTab:CreateSection("Aimbot")

combatTab:CreateToggle({
  Name = "Enable Aimbot",
  CurrentValue = false,
  Flag = "aim_on",
  Callback = function(value36)
    v1.Aim.on = value36

    if value36 then
      f4("aim", f22)
    else
      f2("aim")
      v1.Aim.current = nil
    end
  end,
})

combatTab:CreateSlider({
  Name = "FOV",
  Range = { 20, 800 },
  Increment = 5,
  Suffix = "px",
  CurrentValue = 150,
  Flag = "aim_fov",
  Callback = function(value37) v1.Aim.fov = value37 end,
})

combatTab:CreateSlider({
  Name = "Smoothness",
  Range = { 0.01, 1 },
  Increment = 0.01,
  CurrentValue = 0.2,
  Flag = "aim_smooth",
  Callback = function(value38) v1.Aim.smooth = value38 end,
})

combatTab:CreateDropdown({
  Name = "Target Part",
  Options = { "Head", "HumanoidRootPart" },
  CurrentOption = { "Head" },
  Flag = "aim_part",
  Callback = function(value39) v1.Aim.part = value39[1] end,
})

combatTab:CreateToggle({
  Name = "Wall Check",
  CurrentValue = false,
  Flag = "aim_wall",
  Callback = function(value40) v1.Aim.wall = value40 end,
})

combatTab:CreateToggle({
  Name = "Team Check",
  CurrentValue = true,
  Flag = "aim_team",
  Callback = function(value41) v1.Aim.team = value41 end,
})

combatTab:CreateToggle({
  Name = "Sticky Target",
  CurrentValue = false,
  Flag = "aim_sticky",
  Callback = function(value42) v1.Aim.sticky = value42 end,
})

combatTab:CreateToggle({
  Name = "Show FOV Circle",
  CurrentValue = true,
  Flag = "aim_show",
  Callback = function(value43) v1.Aim.show = value43 end,
})

combatTab:CreateColorPicker({
  Name = "FOV Color",
  Color = Color3.fromRGB(255, 80, 80),
  Flag = "aim_color",
  Callback = function(value44) v1.Aim.fovColor = value44 end,
})

combatTab:CreateSlider({
  Name = "Prediction",
  Range = { 0, 0.5 },
  Increment = 0.01,
  CurrentValue = 0,
  Flag = "aim_pred",
  Callback = function(value45) v1.Aim.pred = value45 end,
})

combatTab:CreateSlider({
  Name = "Reaction Delay",
  Range = { 0, 0.5 },
  Increment = 0.01,
  CurrentValue = 0,
  Flag = "aim_react",
  Callback = function(value46) v1.Aim.react = value46 end,
})

combatTab:CreateDropdown({
  Name = "Activation",
  Options = { "Hold", unpack({ "Toggle" }) },
  CurrentOption = { "Toggle" },
  Flag = "aim_mode",
  Callback = function(value47) v1.Aim.mode = value47[1] end,
})

combatTab:CreateKeybind({
  Name = "Aimbot Key",
  CurrentKeybind = "E",
  HoldToInteract = true,
  Flag = "aim_key",
  Callback = function(value48) v1.Aim.key = value48 end,
})

combatTab:CreateSection("Silent Aim")

combatTab:CreateToggle({
  Name = "Enable Silent Aim",
  CurrentValue = false,
  Flag = "sil_on",
  Callback = function(value49)
    v1.Silent.on = value49

    if value49 then
      f21()
    else
      f17()
    end
  end,
})

combatTab:CreateSlider({
  Name = "Silent FOV",
  Range = { 20, 800 },
  Increment = 5,
  Suffix = "px",
  CurrentValue = 150,
  Flag = "sil_fov",
  Callback = function(value50) v1.Silent.fov = value50 end,
})

combatTab:CreateDropdown({
  Name = "Silent Part",
  Options = { "Head", "HumanoidRootPart" },
  CurrentOption = { "Head" },
  Flag = "sil_part",
  Callback = function(value51) v1.Silent.part = value51[1] end,
})

combatTab:CreateToggle({
  Name = "Silent Wall Check",
  CurrentValue = false,
  Flag = "sil_wall",
  Callback = function(value52) v1.Silent.wall = value52 end,
})

combatTab:CreateToggle({
  Name = "Silent Team Check",
  CurrentValue = true,
  Flag = "sil_team",
  Callback = function(value53) v1.Silent.team = value53 end,
})

combatTab:CreateSlider({
  Name = "Hit Chance",
  Range = { 1, 100 },
  Increment = 1,
  Suffix = "%",
  CurrentValue = 100,
  Flag = "sil_chance",
  Callback = function(value54) v1.Silent.chance = value54 end,
})

combatTab:CreateToggle({
  Name = "Show Silent FOV",
  CurrentValue = true,
  Flag = "sil_show",
  Callback = function(value55) v1.Silent.show = value55 end,
})

combatTab:CreateColorPicker({
  Name = "Silent FOV Color",
  Color = Color3.fromRGB(80, 255, 80),
  Flag = "sil_color",
  Callback = function(value56) v1.Silent.fovColor = value56 end,
})

combatTab:CreateSection("Triggerbot")

combatTab:CreateToggle({
  Name = "Enable Triggerbot",
  CurrentValue = false,
  Flag = "trig_on",
  Callback = function(value57)
    v1.Trigger.on = value57

    if value57 then
      f4("trig", f10)
    else
      f2("trig")
    end
  end,
})

combatTab:CreateSlider({
  Name = "Trigger FOV",
  Range = { 10, 400 },
  Increment = 5,
  Suffix = "px",
  CurrentValue = 80,
  Flag = "trig_fov",
  Callback = function(value58) v1.Trigger.fov = value58 end,
})

combatTab:CreateSlider({
  Name = "Trigger Delay",
  Range = { 0.01, 0.5 },
  Increment = 0.01,
  CurrentValue = 0.08,
  Flag = "trig_delay",
  Callback = function(value59) v1.Trigger.delay = value59 end,
})

combatTab:CreateSlider({
  Name = "Random Delay",
  Range = { 0, 0.3 },
  Increment = 0.01,
  CurrentValue = 0,
  Flag = "trig_rand",
  Callback = function(value60) v1.Trigger.randomDelay = value60 end,
})

combatTab:CreateToggle({
  Name = "Smart Mode",
  CurrentValue = true,
  Flag = "trig_smart",
  Callback = function(value61) v1.Trigger.smart = value61 end,
})

combatTab:CreateToggle({
  Name = "Trigger Team Check",
  CurrentValue = true,
  Flag = "trig_team",
  Callback = function(value62) v1.Trigger.team = value62 end,
})

combatTab:CreateToggle({
  Name = "Show Trigger FOV",
  CurrentValue = true,
  Flag = "trig_show",
  Callback = function(value63) v1.Trigger.show = value63 end,
})

combatTab:CreateColorPicker({
  Name = "Trigger FOV Color",
  Color = Color3.fromRGB(80, 80, 255),
  Flag = "trig_color",
  Callback = function(value64) v1.Trigger.fovColor = value64 end,
})

combatTab:CreateSection("Hitbox")

combatTab:CreateToggle({
  Name = "Enable Hitbox",
  CurrentValue = false,
  Flag = "hb_on",
  Callback = function(value65)
    v1.Hitbox.on = value65

    if value65 then
      f4("hb", function()
        while v1.Hitbox.on do
          f19()
          task.wait(0.1)
        end

        f28()
      end)
    else
      f2("hb")
      f28()
    end
  end,
})

combatTab:CreateToggle({
  Name = "Head",
  CurrentValue = true,
  Flag = "hb_head",
  Callback = function(value66) v1.Hitbox.head = value66 end,
})

combatTab:CreateToggle({
  Name = "Body",
  CurrentValue = false,
  Flag = "hb_body",
  Callback = function(value67) v1.Hitbox.body = value67 end,
})

combatTab:CreateToggle({
  Name = "Arms",
  CurrentValue = false,
  Flag = "hb_arms",
  Callback = function(value68) v1.Hitbox.arms = value68 end,
})

combatTab:CreateToggle({
  Name = "Legs",
  CurrentValue = false,
  Flag = "hb_legs",
  Callback = function(value69) v1.Hitbox.legs = value69 end,
})

combatTab:CreateSlider({
  Name = "Size",
  Range = { 2, 30 },
  Increment = 1,
  CurrentValue = 6,
  Flag = "hb_size",
  Callback = function(value70) v1.Hitbox.size = value70 end,
})

combatTab:CreateSlider({
  Name = "Transparency",
  Range = { 0, 1 },
  Increment = 0.05,
  CurrentValue = 0.7,
  Flag = "hb_trans",
  Callback = function(value71) v1.Hitbox.trans = value71 end,
})

combatTab:CreateToggle({
  Name = "Show Visual",
  CurrentValue = true,
  Flag = "hb_visual",
  Callback = function(value72) v1.Hitbox.visual = value72 end,
})

visualsTab:CreateSection("ESP")

visualsTab:CreateToggle({
  Name = "Enable ESP",
  CurrentValue = false,
  Flag = "esp_on",
  Callback = function(value73)
    v1.ESP.on = value73

    if value73 then
      f4("esp", f48)
    else
      f2("esp")
    end
  end,
})

visualsTab:CreateSlider({
  Name = "Max Distance",
  Range = { 50, 2000 },
  Increment = 10,
  CurrentValue = 500,
  Flag = "esp_max",
  Callback = function(value74) v1.ESP.maxDist = value74 end,
})

visualsTab:CreateToggle({
  Name = "Box",
  CurrentValue = true,
  Flag = "esp_box",
  Callback = function(value75) v1.ESP.box = value75 end,
})

visualsTab:CreateDropdown({
  Name = "Box Style",
  Options = { "Full", "Corner" },
  CurrentOption = { "Full" },
  Flag = "esp_box_style",
  Callback = function(value76) v1.ESP.boxStyle = value76[1] end,
})

visualsTab:CreateToggle({
  Name = "Fill Box",
  CurrentValue = false,
  Flag = "esp_fill",
  Callback = function(value77) v1.ESP.fillBox = value77 end,
})

visualsTab:CreateColorPicker({
  Name = "Box Color",
  Color = Color3.fromRGB(255, 80, 80),
  Flag = "esp_box_color",
  Callback = function(value78) v1.ESP.boxColor = value78 end,
})

visualsTab:CreateToggle({
  Name = "Name",
  CurrentValue = true,
  Flag = "esp_name",
  Callback = function(value79) v1.ESP.name = value79 end,
})

visualsTab:CreateColorPicker({
  Name = "Name Color",
  Color = Color3.fromRGB(255, 255, 255),
  Flag = "esp_name_color",
  Callback = function(value80) v1.ESP.nameColor = value80 end,
})

visualsTab:CreateToggle({
  Name = "Health Text",
  CurrentValue = true,
  Flag = "esp_hp",
  Callback = function(value81) v1.ESP.health = value81 end,
})

visualsTab:CreateToggle({
  Name = "Health Bar",
  CurrentValue = true,
  Flag = "esp_hpbar",
  Callback = function(value82) v1.ESP.healthBar = value82 end,
})

visualsTab:CreateToggle({
  Name = "Distance",
  CurrentValue = true,
  Flag = "esp_dist",
  Callback = function(value83) v1.ESP.dist = value83 end,
})

visualsTab:CreateToggle({
  Name = "Weapon",
  CurrentValue = true,
  Flag = "esp_weap",
  Callback = function(value84) v1.ESP.weapon = value84 end,
})

visualsTab:CreateToggle({
  Name = "Tracer",
  CurrentValue = false,
  Flag = "esp_tracer",
  Callback = function(value85) v1.ESP.tracer = value85 end,
})

visualsTab:CreateDropdown({
  Name = "Tracer Origin",
  Options = { "Bottom", "Center", unpack({ "Top" }) },
  CurrentOption = { "Bottom" },
  Flag = "esp_tracer_origin",
  Callback = function(value86) v1.ESP.tracerOrigin = value86[1] end,
})

visualsTab:CreateDropdown({
  Name = "Tracer Target",
  Options = { "Head", "HRP" },
  CurrentOption = { "Head" },
  Flag = "esp_tracer_target",
  Callback = function(value87) v1.ESP.tracerTarget = value87[1] end,
})

visualsTab:CreateColorPicker({
  Name = "Tracer Color",
  Color = Color3.fromRGB(255, 80, 80),
  Flag = "esp_tracer_color",
  Callback = function(value88) v1.ESP.tracerColor = value88 end,
})

visualsTab:CreateToggle({
  Name = "Head Dot",
  CurrentValue = false,
  Flag = "esp_dot",
  Callback = function(value89) v1.ESP.headDot = value89 end,
})

visualsTab:CreateToggle({
  Name = "Skeleton",
  CurrentValue = false,
  Flag = "esp_skel",
  Callback = function(value90)
    v1.ESP.skeleton = value90

    if value90 then
      for _, value91 in pairs(v1.ESP.objs) do
        if not value91.skeletonFrames or #value91.skeletonFrames == 0 then
          local skeletonFrames2 = {}

          for k = 1, 15 do
            local frame3 = Instance.new("Frame")
            frame3.AnchorPoint = Vector2.new(0.5, 0.5)
            frame3.BorderSizePixel = 0
            frame3.BackgroundColor3 = v1.ESP.skeletonColor
            frame3.Parent = coreGui
            frame3.Visible = false

            table.insert(skeletonFrames2, frame3)
          end

          value91.skeletonFrames = skeletonFrames2
        end
      end
    else
      for _, value92 in pairs(v1.ESP.objs) do
        if value92.skeletonFrames then
          for _, value93 in ipairs(value92.skeletonFrames) do
            value93:Destroy()
          end

          value92.skeletonFrames = {}
        end
      end
    end
  end,
})

visualsTab:CreateColorPicker({
  Name = "Skeleton Color",
  Color = Color3.fromRGB(255, 255, 255),
  Flag = "esp_skel_color",
  Callback = function(value94) v1.ESP.skeletonColor = value94 end,
})

visualsTab:CreateSection("Chams")

visualsTab:CreateToggle({
  Name = "Enable Chams",
  CurrentValue = false,
  Flag = "chams_on",
  Callback = function(value95)
    v1.ESP.chams = value95

    for key9, value96 in pairs(v1.ESP.objs) do
      if value95 and not value96.hl and key9.Parent then
        local instance10 = Instance.new("Highlight", key9)
        instance10.FillColor = v1.ESP.chamsFill
        instance10.FillTransparency = v1.ESP.chamsTransparency
        instance10.OutlineColor = v1.ESP.chamsOutline
        instance10.OutlineTransparency = 0

        instance10.DepthMode = v1.ESP.chamsMaterial == "AlwaysOnTop"
            and Enum.HighlightDepthMode.AlwaysOnTop
          or Enum.HighlightDepthMode.Occluded

        value96.hl = instance10
      elseif not value95 and value96.hl then
        value96.hl:Destroy()
        value96.hl = nil
      end
    end
  end,
})

visualsTab:CreateColorPicker({
  Name = "Chams Fill",
  Color = Color3.fromRGB(255, 0, 0),
  Flag = "chams_fill",
  Callback = function(value97)
    v1.ESP.chamsFill = value97

    for _, value98 in pairs(v1.ESP.objs) do
      if value98.hl then
        value98.hl.FillColor = value97
      end
    end
  end,
})

visualsTab:CreateColorPicker({
  Name = "Chams Outline",
  Color = Color3.fromRGB(255, 0, 0),
  Flag = "chams_outline",
  Callback = function(value99)
    v1.ESP.chamsOutline = value99

    for _, value100 in pairs(v1.ESP.objs) do
      if value100.hl then
        value100.hl.OutlineColor = value99
      end
    end
  end,
})

visualsTab:CreateSlider({
  Name = "Chams Transparency",
  Range = { 0, 1 },
  Increment = 0.05,
  CurrentValue = 0.6,
  Flag = "chams_trans",
  Callback = function(value101)
    v1.ESP.chamsTransparency = value101

    for _, value102 in pairs(v1.ESP.objs) do
      if value102.hl then
        value102.hl.FillTransparency = value101
      end
    end
  end,
})

movementTab:CreateSection("Speed")

movementTab:CreateToggle({
  Name = "Enable Speed Mod",
  CurrentValue = false,
  Flag = "speed_on",
  Callback = function(value103)
    v1.Move.speedOn = value103

    if value103 then
      f4("speed", f18)
    else
      f2("speed")
    end
  end,
})

movementTab:CreateSlider({
  Name = "Walk Speed",
  Range = { 16, 500 },
  Increment = 1,
  CurrentValue = 16,
  Flag = "speed_val",
  Callback = function(value104) v1.Move.speed = value104 end,
})

movementTab:CreateSection("Jump")

movementTab:CreateToggle({
  Name = "Enable Jump Mod",
  CurrentValue = false,
  Flag = "jump_on",
  Callback = function(value105)
    v1.Move.jumpOn = value105

    if value105 then
      f4("jump", f37)
    else
      f2("jump")
    end
  end,
})

movementTab:CreateSlider({
  Name = "Jump Power",
  Range = { 50, 500 },
  Increment = 5,
  CurrentValue = 50,
  Flag = "jump_val",
  Callback = function(value106) v1.Move.jump = value106 end,
})

movementTab:CreateToggle({
  Name = "Infinite Jump",
  CurrentValue = false,
  Flag = "infjump",
  Callback = function(value107)
    v1.Move.infJump = value107

    if value107 then
      f4("infjump", f26)
    else
      f2("infjump")
    end
  end,
})

movementTab:CreateSection("Fly")

movementTab:CreateToggle({
  Name = "Fly",
  CurrentValue = false,
  Flag = "fly",
  Callback = function(value108)
    v1.Move.fly = value108

    if value108 then
      makeBodyVelocity()
    else
      f27()
    end
  end,
})

movementTab:CreateSlider({
  Name = "Fly Speed",
  Range = { 10, 300 },
  Increment = 5,
  CurrentValue = 50,
  Flag = "flyspeed",
  Callback = function(value109) v1.Move.flySpeed = value109 end,
})

movementTab:CreateSection("Noclip")

movementTab:CreateToggle({
  Name = "Noclip",
  CurrentValue = false,
  Flag = "noclip",
  Callback = function(value110)
    v1.Move.noclip = value110

    if value110 then
      f4("noclip", f34)
    else
      f2("noclip")
    end
  end,
})

movementTab:CreateSection("Bhop & Anti-Fling")

movementTab:CreateToggle({
  Name = "Bhop",
  CurrentValue = false,
  Flag = "bhop",
  Callback = function(value111)
    v1.Move.bhop = value111

    if value111 then
      f4("bhop", f23)
    else
      f2("bhop")
    end
  end,
})

movementTab:CreateToggle({
  Name = "Anti-Fling",
  CurrentValue = false,
  Flag = "antifling",
  Callback = function(value112)
    v1.Move.antiFling = value112

    if value112 then
      f4("antifling", f5)
    else
      f2("antifling")
    end
  end,
})

movementTab:CreateSection("Gravity")

movementTab:CreateToggle({
  Name = "Enable Gravity Mod",
  CurrentValue = false,
  Flag = "grav_on",
  Callback = function(value113)
    v1.Move.gravityOn = value113

    if value113 then
      f4("grav", f33)
    else
      f2("grav")
    end
  end,
})

movementTab:CreateSlider({
  Name = "Gravity",
  Range = { 0, 500 },
  Increment = 1,
  CurrentValue = 196,
  Flag = "grav_val",
  Callback = function(value114) v1.Move.gravity = value114 end,
})

movementTab:CreateSection("Freeze")

movementTab:CreateToggle({
  Name = "Freeze Player",
  CurrentValue = false,
  Flag = "freeze",
  Callback = function(value115)
    v1.Move.freeze = value115

    if value115 then
      f4("freeze", f38)
    else
      f2("freeze")
    end
  end,
})

movementTab:CreateSection("Anti-Effects")

movementTab:CreateToggle({
  Name = "Anti Ragdoll",
  CurrentValue = false,
  Flag = "a_rag",
  Callback = function(value116)
    v1.Move.antiRagdoll = value116

    if value116 then
      f4("arag", f32)
    else
      f2("arag")
    end
  end,
})

movementTab:CreateToggle({
  Name = "Anti Void",
  CurrentValue = false,
  Flag = "a_void",
  Callback = function(value117)
    v1.Move.antiVoid = value117

    if value117 then
      f4("avoid", f25)
    else
      f2("avoid")
    end
  end,
})

movementTab:CreateToggle({
  Name = "Anti Stun",
  CurrentValue = false,
  Flag = "a_stun",
  Callback = function(value118)
    v1.Move.antiStun = value118

    if value118 then
      f4("astun", f40)
    else
      f2("astun")
    end
  end,
})

movementTab:CreateToggle({
  Name = "Anti Slow",
  CurrentValue = false,
  Flag = "a_slow",
  Callback = function(value119)
    v1.Move.antiSlow = value119

    if value119 then
      f4("aslow", f24)
    else
      f2("aslow")
    end
  end,
})

movementTab:CreateToggle({
  Name = "Anti Fire",
  CurrentValue = false,
  Flag = "a_fire",
  Callback = function(value120)
    v1.Move.antiFire = value120

    if value120 then
      f4("afire", f6)
    else
      f2("afire")
    end
  end,
})

movementTab:CreateToggle({
  Name = "Anti Gravity Effect",
  CurrentValue = false,
  Flag = "a_grav",
  Callback = function(value121)
    v1.Move.antiGrav = value121

    if value121 then
      f4("agrav", makeBoolValue)
    else
      f2("agrav")
    end
  end,
})

movementTab:CreateSection("Spinbot")

movementTab:CreateToggle({
  Name = "Spinbot",
  CurrentValue = false,
  Flag = "spin",
  Callback = function(value122)
    v1.Move.spinbot = value122

    if value122 then
      f4("spin", f9)
    else
      f2("spin")
    end
  end,
})

movementTab:CreateSlider({
  Name = "Spin Speed",
  Range = { 5, 100 },
  Increment = 1,
  CurrentValue = 20,
  Flag = "spin_spd",
  Callback = function(value123) v1.Move.spinSpeed = value123 end,
})

playerTab:CreateSection("Godmode")

playerTab:CreateToggle({
  Name = "Godmode (ForceField)",
  CurrentValue = false,
  Flag = "god",
  Callback = function(value124)
    v1.Player.godmode = value124

    if value124 then
      f4("god", makeForceField)
    else
      f2("god")
    end
  end,
})

playerTab:CreateToggle({
  Name = "Visible ForceField",
  CurrentValue = false,
  Flag = "god_vis",
  Callback = function(value125) v1.Player.ffMode = value125 end,
})

playerTab:CreateSection("Invisibility")

playerTab:CreateToggle({
  Name = "Invisible (Client)",
  CurrentValue = false,
  Flag = "inv",
  Callback = function(value126)
    v1.Player.invisible = value126

    if value126 then
      f4("inv", f39)
    else
      f2("inv")
    end
  end,
})

playerTab:CreateSection("Protection")

playerTab:CreateToggle({
  Name = "Anti-Kick",
  CurrentValue = false,
  Flag = "ak",
  Callback = function(value127)
    v1.Player.antiKick = value127

    if value127 then
      f14()
    else
      f8()
    end
  end,
})

playerTab:CreateToggle({
  Name = "Anti-Teleport",
  CurrentValue = false,
  Flag = "atp",
  Callback = function(value128)
    v1.Player.antiTeleport = value128

    if value128 then
      f15()
    else
      f11()
    end
  end,
})

playerTab:CreateToggle({
  Name = "Anti-AFK",
  CurrentValue = false,
  Flag = "afk",
  Callback = function(value129)
    v1.Player.antiAfk = value129

    if value129 then
      f4("afk", makeVirtualUser)
    else
      f2("afk")
    end
  end,
})

exploitsTab:CreateSection("Kill All")
exploitsTab:CreateButton({ Name = "Kill All (Once)", Callback = function() f44() end })

exploitsTab:CreateToggle({
  Name = "Kill All Loop",
  CurrentValue = false,
  Flag = "killall",
  Callback = function(value130)
    v1.Exploit.killAll = value130

    if value130 then
      f4("killall", f45)
    else
      f2("killall")
    end
  end,
})

exploitsTab:CreateSection("Movement Exploits")

exploitsTab:CreateToggle({
  Name = "Part Godmode",
  CurrentValue = false,
  Flag = "pg",
  Callback = function(value131)
    v1.Exploit.partGod = value131

    if value131 then
      f4("pg", f36)
    else
      f2("pg")
    end
  end,
})

exploitsTab:CreateToggle({
  Name = "Lock Position",
  CurrentValue = false,
  Flag = "lp",
  Callback = function(value132)
    v1.Exploit.lockPos = value132

    if value132 then
      f4("lp", f29)
    else
      f2("lp")
    end
  end,
})

exploitsTab:CreateToggle({
  Name = "Click TP (LMB)",
  CurrentValue = false,
  Flag = "ctp",
  Callback = function(value133)
    v1.Exploit.clickTP = value133

    if value133 then
      f4("ctp", f30)
    else
      f2("ctp")
    end
  end,
})

exploitsTab:CreateToggle({
  Name = "Part TP (RMB)",
  CurrentValue = false,
  Flag = "ptp",
  Callback = function(value134)
    v1.Exploit.partTP = value134

    if value134 then
      f4("ptp", f7)
    else
      f2("ptp")
    end
  end,
})

exploitsTab:CreateSection("Auto Click")

exploitsTab:CreateToggle({
  Name = "Auto Click",
  CurrentValue = false,
  Flag = "ac",
  Callback = function(value135)
    v1.Exploit.autoClick = value135

    if value135 then
      f4("ac", makeVirtualUser2)
    else
      f2("ac")
    end
  end,
})

exploitsTab:CreateSlider({
  Name = "Auto Click Delay",
  Range = { 0.01, 1 },
  Increment = 0.01,
  CurrentValue = 0.1,
  Flag = "ac_delay",
  Callback = function(value136) v1.Exploit.autoClickDelay = value136 end,
})

toolsTab:CreateSection("Grab Tools")

toolsTab:CreateToggle({
  Name = "Grab Equipped Tools",
  CurrentValue = false,
  Flag = "gt",
  Callback = function(value137)
    v1.Tools.grabTools = value137

    if value137 then
      f4("gt", f41)
    else
      f2("gt")
    end
  end,
})

toolsTab:CreateToggle({
  Name = "Grab Backpack Items",
  CurrentValue = false,
  Flag = "gbp",
  Callback = function(value138)
    v1.Tools.grabBackpack = value138

    if value138 then
      f4("gbp", f35)
    else
      f2("gbp")
    end
  end,
})

toolsTab:CreateSection("Tool TP")

toolsTab:CreateToggle({
  Name = "TP to Tools",
  CurrentValue = false,
  Flag = "ttp",
  Callback = function(value139)
    v1.Tools.toolTP = value139

    if value139 then
      f4("ttp", f31)
    else
      f2("ttp")
    end
  end,
})

toolsTab:CreateSection("Give Tools")

toolsTab:CreateButton({
  Name = "Give All My Tools to Backpack",
  Callback = function()
    local parent3 = getBackpack()

    if not parent3 then
      return
    end

    for _, value140 in ipairs(localPlayer.Character:GetChildren()) do
      if value140:IsA("Tool") then
        pcall(function() value140.Parent = parent3 end)
      end
    end
  end,
})

toolsTab:CreateButton({
  Name = "Equip First Tool",
  Callback = function()
    local backpack2 = getBackpack()

    if not backpack2 then
      return
    end

    local character26 = localPlayer.Character

    if not character26 then
      return
    end

    for _, value141 in ipairs(backpack2:GetChildren()) do
      if value141:IsA("Tool") then
        pcall(function() value141.Parent = character26 end)
        break
      end
    end
  end,
})

toolsTab:CreateButton({
  Name = "Drop All Tools",
  Callback = function()
    local character27 = localPlayer.Character

    if not character27 then
      return
    end

    for _, value142 in ipairs(character27:GetChildren()) do
      if value142:IsA("Tool") then
        pcall(function() value142.Parent = workspaceService end)
      end
    end
  end,
})

worldTab:CreateSection("Lighting")

worldTab:CreateToggle({
  Name = "Fullbright",
  CurrentValue = false,
  Flag = "fb",
  Callback = function(value143)
    v1.World.fullbright = value143
    f43()
  end,
})

worldTab:CreateToggle({
  Name = "Custom Ambient",
  CurrentValue = false,
  Flag = "amb",
  Callback = function(value144)
    v1.World.ambient = value144
    f43()
  end,
})

worldTab:CreateColorPicker({
  Name = "Ambient Color",
  Color = Color3.fromRGB(128, 128, 128),
  Flag = "amb_col",
  Callback = function(value145)
    v1.World.ambientColor = value145
    f43()
  end,
})

worldTab:CreateToggle({
  Name = "Custom Brightness",
  CurrentValue = false,
  Flag = "bri",
  Callback = function(value146)
    v1.World.brightness = value146
    f43()
  end,
})

worldTab:CreateSlider({
  Name = "Brightness",
  Range = { 0, 10 },
  Increment = 0.1,
  CurrentValue = 2,
  Flag = "bri_val",
  Callback = function(value147)
    v1.World.brightnessValue = value147
    f43()
  end,
})

worldTab:CreateToggle({
  Name = "Remove Fog",
  CurrentValue = false,
  Flag = "nofog",
  Callback = function(value148)
    v1.World.noFog = value148
    f43()
  end,
})

worldTab:CreateToggle({
  Name = "Custom Time",
  CurrentValue = false,
  Flag = "time",
  Callback = function(value149)
    v1.World.time = value149
    f43()
  end,
})

worldTab:CreateSlider({
  Name = "Time of Day",
  Range = { 0, 24 },
  Increment = 0.5,
  CurrentValue = 14,
  Flag = "time_val",
  Callback = function(value150)
    v1.World.timeValue = value150
    f43()
  end,
})

worldTab:CreateSection("Camera")

worldTab:CreateToggle({
  Name = "Custom FOV",
  CurrentValue = false,
  Flag = "fov_on",
  Callback = function(value151)
    v1.World.fovOn = value151
    f43()
  end,
})

worldTab:CreateSlider({
  Name = "Field of View",
  Range = { 30, 120 },
  Increment = 1,
  CurrentValue = 70,
  Flag = "fov_val",
  Callback = function(value152)
    v1.World.fov = value152
    f43()
  end,
})

serverTab:CreateSection("Server Actions")

serverTab:CreateButton({
  Name = "Rejoin Server",
  Callback = function() teleportService:Teleport(game.PlaceId, localPlayer) end,
})

serverTab:CreateButton({
  Name = "Server Hop",
  Callback = function()
    if v1.Misc.serverHopRunning then
      return
    end

    v1.Misc.serverHopRunning = true
    local list5 = {}

    local ok4, result4 = pcall(function()
      return game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId
        .. "/servers/Public?sortOrder=Asc&limit=100")
    end)

    if ok4 and result4 then
      local ok5, result5 = pcall(function() return httpService:JSONDecode(result4) end)

      if ok5 and result5 then
        for _, value153 in ipairs(result5.data or {}) do
          if value153.playing < value153.maxPlayers and value153.id ~= game.JobId then
            table.insert(list5, value153.id)
          end
        end
      end
    end

    if #list5 > 0 then
      pcall(function()
        teleportService:TeleportToPlaceInstance(
          game.PlaceId, list5[math.random(1, #list5)], localPlayer
        )
      end)
    end

    v1.Misc.serverHopRunning = false
  end,
})

serverTab:CreateSection("Session")
serverTab:CreateParagraph({ Title = "Session Time", Content = "Tracked from load" })

serverTab:CreateButton({
  Name = "Print Session Info",
  Callback = function()
    local now5 = os.clock()
    local startTime = v1.Session.startTime
    print(string.format("[c6r6] session: %.0fs", now5 - startTime))
  end,
})

chatTab:CreateSection("Chat Spam")

chatTab:CreateToggle({
  Name = "Enable Chat Spam",
  CurrentValue = false,
  Flag = "spam",
  Callback = function(value154)
    v1.Chat.spamOn = value154

    if value154 then
      f4("spam", f50)
    else
      f2("spam")
    end
  end,
})

chatTab:CreateInput({
  Name = "Spam Message",
  CurrentValue = "c6r6",
  PlaceholderText = "message",
  RemoveTextAfterFocusLost = false,
  Flag = "spam_msg",
  Callback = function(value155) v1.Chat.spamMessage = value155 end,
})

chatTab:CreateSlider({
  Name = "Spam Rate (s)",
  Range = { 0.5, 10 },
  Increment = 0.1,
  CurrentValue = 1,
  Flag = "spam_rate",
  Callback = function(value156) v1.Chat.spamRate = value156 end,
})

chatTab:CreateSection("Message")

chatTab:CreateInput({
  Name = "One-Shot Message",
  CurrentValue = "",
  PlaceholderText = "send once",
  RemoveTextAfterFocusLost = false,
  Flag = "msg_once",
  Callback = function(value157)
    if value157 and value157 ~= "" then
      pcall(function()
        if textChatService.ChatVersion == Enum.ChatVersion.TextChatService then
          local textChannels2 = textChatService:FindFirstChild("TextChannels")

          if textChannels2 then
            local rbxGeneral2 = textChannels2:FindFirstChild("RBXGeneral")

            if rbxGeneral2 then
              rbxGeneral2:SendAsync(value157)
            end
          end
        else
          local defaultChatSystemChatEvents2 = replicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")

          if defaultChatSystemChatEvents2 then
            local sayMessageRequest2 = defaultChatSystemChatEvents2:FindFirstChild("SayMessageRequest")

            if sayMessageRequest2 then
              sayMessageRequest2:FireServer(value157, "All")
            end
          end
        end
      end)
    end
  end,
})

interfaceTab:CreateSection("Crosshair")

interfaceTab:CreateToggle({
  Name = "Custom Crosshair",
  CurrentValue = false,
  Flag = "xhair",
  Callback = function(value158)
    v1.Interface.crosshair = value158
    makeScreenGui()
  end,
})

interfaceTab:CreateDropdown({
  Name = "Style",
  Options = { "Cross", "Dot", "Circle" },
  CurrentOption = { "Cross" },
  Flag = "xhair_style",
  Callback = function(value159)
    v1.Interface.crosshairStyle = value159[1]
    makeScreenGui()
  end,
})

interfaceTab:CreateColorPicker({
  Name = "Color",
  Color = Color3.fromRGB(0, 255, 0),
  Flag = "xhair_col",
  Callback = function(value160)
    v1.Interface.crosshairColor = value160
    makeScreenGui()
  end,
})

interfaceTab:CreateSlider({
  Name = "Size",
  Range = { 2, 30 },
  Increment = 1,
  CurrentValue = 8,
  Flag = "xhair_size",
  Callback = function(value161)
    v1.Interface.crosshairSize = value161
    makeScreenGui()
  end,
})

interfaceTab:CreateSlider({
  Name = "Thickness",
  Range = { 1, 5 },
  Increment = 1,
  CurrentValue = 1,
  Flag = "xhair_thick",
  Callback = function(value162)
    v1.Interface.crosshairThickness = value162
    makeScreenGui()
  end,
})

interfaceTab:CreateSection("Watermark")

interfaceTab:CreateToggle({
  Name = "Show Watermark",
  CurrentValue = false,
  Flag = "wm",
  Callback = function(value163)
    v1.Interface.watermark = value163

    if value163 then
      if v1.Interface.watermarkGui then
        v1.Interface.watermarkGui:Destroy()
      end

      local c6r6Wm = Instance.new("ScreenGui")
      c6r6Wm.Name = "c6r6_wm"
      c6r6Wm.IgnoreGuiInset = true
      c6r6Wm.ResetOnSpawn = false
      c6r6Wm.Parent = coreGui

      local instance11 = Instance.new("Frame", c6r6Wm)
      instance11.Size = UDim2.fromOffset(220, 60)
      instance11.Position = UDim2.fromOffset(10, 10)
      instance11.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
      instance11.BackgroundTransparency = 0.3
      instance11.BorderSizePixel = 0

      Instance.new("UICorner", instance11).CornerRadius = UDim.new(0, 6)

      local instance12 = Instance.new("UIStroke", instance11)
      instance12.Color = Color3.fromRGB(200, 60, 60)
      instance12.Thickness = 1

      local instance13 = Instance.new("TextLabel", instance11)
      instance13.Size = UDim2.new(1, 0, 0, 20)
      instance13.BackgroundTransparency = 1
      instance13.Text = "c6r6 — Universal"
      instance13.TextColor3 = Color3.fromRGB(200, 60, 60)
      instance13.Font = Enum.Font.GothamBold
      instance13.TextSize = 12

      local instance14 = Instance.new("TextLabel", instance11)
      instance14.Size = UDim2.new(1, 0, 0, 16)
      instance14.Position = UDim2.fromOffset(0, 22)
      instance14.BackgroundTransparency = 1
      instance14.Text = "FPS: 60"
      instance14.TextColor3 = Color3.fromRGB(255, 255, 255)
      instance14.Font = Enum.Font.Gotham
      instance14.TextSize = 10

      local instance15 = Instance.new("TextLabel", instance11)
      instance15.Size = UDim2.new(1, 0, 0, 16)
      instance15.Position = UDim2.fromOffset(0, 38)
      instance15.BackgroundTransparency = 1
      instance15.Text = "Ping: 0ms"
      instance15.TextColor3 = Color3.fromRGB(255, 255, 255)
      instance15.Font = Enum.Font.Gotham
      instance15.TextSize = 10

      v1.Interface.watermarkGui = c6r6Wm
      v1.Interface.fpsLabel = instance14
      v1.Interface.pingLabel = instance15

      f4("wm", f49)
    else
      if v1.Interface.watermarkGui then
        v1.Interface.watermarkGui:Destroy()
        v1.Interface.watermarkGui = nil
      end

      f2("wm")
    end
  end,
})

settingsTab:CreateSection("Sound")

settingsTab:CreateToggle({
  Name = "Hit Sound",
  CurrentValue = false,
  Flag = "hs",
  Callback = function(value164)
    v1.Misc.hitsound = value164

    if value164 then
      f4("hs", makeSound)
    else
      f2("hs")
    end
  end,
})

settingsTab:CreateInput({
  Name = "Hit Sound ID",
  CurrentValue = "rbxassetid://4660718647",
  PlaceholderText = "rbxassetid://",
  RemoveTextAfterFocusLost = false,
  Flag = "hs_id",
  Callback = function(value165) v1.Misc.hitsoundId = value165 end,
})

settingsTab:CreateSlider({
  Name = "Hit Sound Volume",
  Range = { 0, 5 },
  Increment = 0.1,
  CurrentValue = 1,
  Flag = "hs_vol",
  Callback = function(value166) v1.Misc.hitsoundVolume = value166 end,
})

settingsTab:CreateSection("Performance")

settingsTab:CreateToggle({
  Name = "FPS Boost",
  CurrentValue = false,
  Flag = "fps",
  Callback = function(value167)
    v1.Misc.fpsBoost = value167

    if value167 then
      f4("fps", f42)
    else
      f2("fps")
    end
  end,
})

settingsTab:CreateSection("Unload")

settingsTab:CreateButton({
  Name = "Unload Script",
  Callback = function() c6r6Universal.Unload() end,
})

function c6r6Universal.Unload()
  if c6r6Universal.destroyed then
    return
  end

  c6r6Universal.destroyed = true

  for key10 in pairs(c6r6Universal.threads) do
    f2(key10)
  end

  for _, _ in ipairs(c6r6Universal.cleanups) do
  end

  for _, value168 in ipairs(c6r6Universal.conns) do
    pcall(function() value168:Disconnect() end)
  end

  pcall(f17)
  pcall(f8)
  pcall(f11)
  pcall(f28)
  pcall(f27)

  pcall(function()
    if v1.Interface.crosshairGui then
      v1.Interface.crosshairGui:Destroy()
    end
  end)

  pcall(function()
    if v1.Interface.watermarkGui then
      v1.Interface.watermarkGui:Destroy()
    end
  end)

  pcall(function()
    for key11, _ in pairs(v1.ESP.objs) do
      f46(key11)
    end
  end)

  pcall(f43)
  pcall(function() c6r6UniversalWindow:Destroy() end)

  if getgenv().c6r6Universal == c6r6Universal then
    getgenv().c6r6Universal = nil
  end
end

print("[c6r6] universal ready")
