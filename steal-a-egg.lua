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

if getgenv().c6r6StealEgg and getgenv().c6r6StealEgg.Unload then
  pcall(getgenv().c6r6StealEgg.Unload)
end

if not game:IsLoaded() then
  game.Loaded:Wait()
end

print("[c6r6] steal-an-egg loading, PlaceId=" .. tostring(game.PlaceId))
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

local window = result3:CreateWindow({
  Name = "c6r6 — Steal An Egg",
  LoadingTitle = "c6r6",
  LoadingSubtitle = "Steal An Egg",
  ConfigurationSaving = { Enabled = true, FolderName = "c6r6_stealegg", FileName = "config" },
  KeySystem = false,
})

local c6r6StealEgg = {
  conns = {},
  cleanups = {},
  threads = {},
  destroyed = false,
  hooks = {},
}

getgenv().c6r6StealEgg = c6r6StealEgg
local color = Color3.fromRGB(200, 200, 200)
local color2 = Color3.fromRGB(80, 160, 255)
local color3 = Color3.fromRGB(180, 80, 255)
local color4 = Color3.fromRGB(255, 200, 50)
local color5 = Color3.fromRGB(255, 80, 80)
local color6 = Color3.fromRGB(255, 80, 80)
local color7 = Color3.fromRGB(255, 50, 50)
local color8 = Color3.fromRGB(0, 255, 0)
local now = os.clock()

local function f2(p1)
  c6r6StealEgg.cleanups[#c6r6StealEgg.cleanups + 1] = p1
end

local function f3(instance)
  local rarity = instance:FindFirstChild("Rarity") or instance:FindFirstChild("Tier")

  if rarity and rarity:IsA("StringValue") then
    return rarity.Value
  end

  return "Common"
end

local function getCharacter()
  local character = localPlayer.Character

  if not character then
    return nil
  end

  local humanoid = character:FindFirstChildOfClass("Humanoid")

  if not humanoid or humanoid.Health <= 0 then
    return nil
  end

  return character, humanoid
end

local function f4(key)
  if c6r6StealEgg.threads[key] then
    pcall(task.cancel, c6r6StealEgg.threads[key])
    c6r6StealEgg.threads[key] = nil
  end
end

local function f5(key2, p2)
  if c6r6StealEgg.threads[key2] then
    return
  end

  c6r6StealEgg.threads[key2] = task.spawn(p2)
end

local v1 = {
  EggESP = {
    on = false,
    world = true,
    carried = true,
    dropped = true,
    pen = true,
    showName = true,
    showRarity = true,
    showValue = true,
    showDist = true,
    rarityFilter = false,
    minRarity = "Common",
    maxDist = 500,
    colorCommon = color,
    colorRare = color2,
    colorEpic = color3,
    colorLegendary = color4,
    objs = {},
  },
  PlayerESP = {
    on = false,
    showName = true,
    showHealth = true,
    showDist = true,
    showTracer = false,
    showBox = true,
    carriersOnly = false,
    maxDist = 500,
    boxColor = color5,
    tracerColor = color6,
    objs = {},
  },
  GuardESP = {
    on = false,
    showName = true,
    showDist = true,
    showAlert = true,
    color = color7,
    maxDist = 500,
    objs = {},
  },
  AutoFarm = {
    on = false,
    stealEnabled = true,
    placeEnabled = true,
    hatchEnabled = true,
    sellEnabled = false,
    equipBestEnabled = false,
    stealDelay = 0.5,
    placeDelay = 0.5,
    hatchDelay = 0.5,
    sellDelay = 1,
    areaFilter = "All",
    rarityFilter = "All",
    instantSteal = false,
    instantStealRange = 50,
    lastSteal = 0,
    lastPlace = 0,
    lastHatch = 0,
    lastSell = 0,
    totalStolen = 0,
    totalHatched = 0,
  },
  Movement = {
    speed = 16,
    speedOn = false,
    jump = 50,
    jumpOn = false,
    fly = false,
    flySpeed = 50,
    noclip = false,
    infJump = false,
    gravity = 196.2,
    gravityOn = false,
    freeze = false,
    bv = nil,
    bg = nil,
  },
  Player = {
    godmode = false,
    invisible = false,
    antiAfk = false,
    antiRagdoll = false,
    antiTrap = false,
    antiGuard = false,
  },
  World = {
    fullbright = false,
    noFog = false,
    fov = 70,
    fovOn = false,
    oldFov = 70,
    oldLighting = {},
  },
  Interface = {
    crosshair = false,
    crosshairStyle = "Cross",
    crosshairColor = color8,
    crosshairSize = 8,
    crosshairThickness = 1,
    crosshairGui = nil,
    watermark = false,
    watermarkGui = nil,
    fpsLabel = nil,
    pingLabel = nil,
    lastUpdate = 0,
  },
  Misc = {
    fpsBoost = false,
    chatSpam = false,
    chatMessage = "c6r6",
    chatRate = 2,
    autoRespawn = false,
    serverHopRunning = false,
  },
  Session = { startTime = now, eggsStolen = 0, eggsHatched = 0 },
}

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

local function f6()
  for _, value2 in ipairs(replicatedStorage:GetDescendants()) do
    if value2:IsA("RemoteEvent") and value2.Name:lower():find("hatch") then
      return value2
    end
  end

  return nil
end

local function f7()
  while v1.Player.invisible do
    local character2 = localPlayer.Character

    if character2 then
      for _, value3 in ipairs(character2:GetDescendants()) do
        if value3:IsA("BasePart") and value3.Name ~= "HumanoidRootPart" then
          value3.LocalTransparencyModifier = 1
        end
      end
    end

    task.wait(0.1)
  end

  local character3 = localPlayer.Character

  if character3 then
    for _, value4 in ipairs(character3:GetDescendants()) do
      if value4:IsA("BasePart") then
        value4.LocalTransparencyModifier = 0
      end
    end
  end
end

local function f8()
  local list = {}

  for _, value5 in ipairs(players:GetPlayers()) do
    if value5 ~= localPlayer then
      local character4 = value5.Character

      if character4 then
        local humanoid2 = character4:FindFirstChildOfClass("Humanoid")
        local humanoidRootPart = character4:FindFirstChild("HumanoidRootPart")

        if humanoid2 and humanoid2.Health > 0 and humanoidRootPart then
          table.insert(list, {
            plr = value5,
            char = character4,
            hum = humanoid2,
            hrp = humanoidRootPart,
            head = character4:FindFirstChild("Head"),
          })
        end
      end
    end
  end

  return list
end

local function getVector(position)
  local screenPoint, onScreen = currentCamera:WorldToViewportPoint(position)

  if not onScreen or screenPoint.Z <= 0 then
    return nil
  end

  return Vector2.new(screenPoint.X, screenPoint.Y)
end

local function f9()
  local list2 = {}

  for _, value6 in ipairs(workspaceService:GetDescendants()) do
    if (value6:IsA("Model") or value6:IsA("BasePart")) and value6.Name:lower():find("guard") then
      table.insert(list2, value6)
    end
  end

  return list2
end

local function f10()
  while v1.Player.antiRagdoll do
    local character5 = localPlayer.Character

    if character5 then
      local humanoid3 = character5:FindFirstChildOfClass("Humanoid")

      if humanoid3 then
        local getState = humanoid3:GetState()

        if getState == Enum.HumanoidStateType.FallingDown
          or getState == Enum.HumanoidStateType.Ragdoll then
          humanoid3:ChangeState(Enum.HumanoidStateType.GettingUp)
        end

        if humanoid3.PlatformStand then
          humanoid3.PlatformStand = false
        end
      end
    end

    runService.RenderStepped:Wait()
  end
end

local function f11(plr)
  local character6 = plr.Character

  if not character6 then
    return false
  end

  for _, value7 in ipairs(character6:GetChildren()) do
    if value7.Name:lower():find("egg") then
      return true
    end
  end

  return false
end

local function f12()
  for _, value8 in ipairs(replicatedStorage:GetDescendants()) do
    if value8:IsA("RemoteEvent") and value8.Name:lower():find("sell") then
      return value8
    end
  end

  return nil
end

local function f13()
  local list3 = {}

  for _, value9 in ipairs(workspaceService:GetDescendants()) do
    if value9:IsA("Model") or value9:IsA("BasePart") or value9:IsA("MeshPart") then
      local lower = value9.Name:lower()

      if lower:find("egg") and not lower:find("guard") and not lower:find("machine") then
        table.insert(list3, value9)
      end
    end
  end

  return list3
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

  local function makeFrame(p3, p4, p5, p6)
    local instance2 = Instance.new("Frame", c6r6Crosshair)
    instance2.Position = UDim2.fromOffset(p3, p4)
    instance2.Size = UDim2.fromOffset(p5, p6)
    instance2.BackgroundColor3 = v1.Interface.crosshairColor
    instance2.BorderSizePixel = 0
  end

  local v2 = currentCamera.ViewportSize.X / 2
  local v3 = currentCamera.ViewportSize.Y / 2
  local crosshairSize = v1.Interface.crosshairSize
  local crosshairThickness = v1.Interface.crosshairThickness

  if v1.Interface.crosshairStyle == "Cross" then
    makeFrame(
      v2 - crosshairSize, v3 - crosshairThickness / 2, crosshairSize, crosshairThickness
    )

    makeFrame(v2, v3 - crosshairSize, crosshairThickness, crosshairSize)

    makeFrame(
      v2 - crosshairSize, v3 + crosshairThickness / 2, crosshairSize, crosshairThickness
    )

    makeFrame(v2 - crosshairThickness / 2, v3, crosshairThickness, crosshairSize)
  elseif v1.Interface.crosshairStyle == "Dot" then
    makeFrame(v2 - crosshairSize / 2, v3 - crosshairSize / 2, crosshairSize, crosshairSize)
  elseif v1.Interface.crosshairStyle == "Circle" then
    local instance3 = Instance.new("Frame", c6r6Crosshair)
    instance3.Position = UDim2.fromOffset(v2 - crosshairSize, v3 - crosshairSize)
    instance3.Size = UDim2.fromOffset(crosshairSize * 2, crosshairSize * 2)
    instance3.BackgroundTransparency = 1

    local instance4 = Instance.new("UIStroke", instance3)
    instance4.Color = v1.Interface.crosshairColor
    instance4.Thickness = crosshairThickness

    Instance.new("UICorner", instance3).CornerRadius = UDim.new(1, 0)
  end

  v1.Interface.crosshairGui = c6r6Crosshair
end

local function getHumanoidRootPart()
  local character7 = getCharacter()
  return character7 and character7:FindFirstChild("HumanoidRootPart")
end

local function f14()
  for _, value10 in ipairs(replicatedStorage:GetDescendants()) do
    if value10:IsA("RemoteEvent")
      and (value10.Name:lower():find("place") or value10.Name:lower():find("deposit")) then
      return value10
    end
  end

  return nil
end

local function f15(p7)
  if p7 == "Legendary" or p7 == "Mythic" then
    return v1.EggESP.colorLegendary
  end

  if p7 == "Epic" or p7 == "Rare" then
    return v1.EggESP.colorEpic
  end

  if p7 == "Uncommon" then
    return v1.EggESP.colorRare
  end

  return v1.EggESP.colorCommon
end

local function f16()
  local character8 = localPlayer.Character

  if not character8 then
    return
  end

  for _, value11 in ipairs(character8:GetChildren()) do
    if value11:IsA("Tool") and value11.Name:lower():find("egg") then
      pcall(function() value11.Parent = localPlayer:FindFirstChildOfClass("Backpack") end)
    end
  end
end

local function f17()
  while v1.Player.antiTrap do
    local humanoidRootPart2 = getHumanoidRootPart()

    if humanoidRootPart2 then
      if humanoidRootPart2.Position.Y < -50 then
        pcall(function() humanoidRootPart2.CFrame = CFrame.new(0, 50, 0) end)
      end
    end

    task.wait(0.5)
  end
end

local function f18()
  while v1.Movement.noclip do
    local character9 = localPlayer.Character

    if character9 then
      for _, value12 in ipairs(character9:GetDescendants()) do
        if value12:IsA("BasePart") and value12.CanCollide then
          value12.CanCollide = false
        end
      end
    end

    task.wait(0.1)
  end

  local character10 = localPlayer.Character

  if character10 then
    for _, value13 in ipairs(character10:GetDescendants()) do
      if value13:IsA("BasePart") then
        value13.CanCollide = true
      end
    end
  end
end

local function f19()
  while v1.Player.godmode do
    local _, v4 = getCharacter()

    if v4 then
      pcall(function()
        v4.MaxHealth = math.huge
        v4.Health = math.huge
      end)
    end

    task.wait(0.5)
  end
end

local f20

local function f21()
  local humanoidRootPart3 = getHumanoidRootPart()

  if not humanoidRootPart3 then
    return
  end

  local instance5 = f20(humanoidRootPart3, v1.AutoFarm.instantStealRange)
  local position2

  if instance5 then
    position2 = instance5:IsA("Model") and instance5:GetPivot().Position or instance5.Position
    pcall(function() humanoidRootPart3.CFrame = CFrame.new(position2) end)
  end
end

local function f22()
  while v1.Player.antiGuard do
    local humanoidRootPart4 = getHumanoidRootPart()

    if humanoidRootPart4 then
      for _, value14 in ipairs((f9())) do
        local position3 = value14:IsA("Model") and value14:GetPivot().Position
          or value14.Position

        if (position3 - humanoidRootPart4.Position).Magnitude < 20 then
          pcall(function()
            humanoidRootPart4.CFrame = humanoidRootPart4.CFrame
              - (position3 - humanoidRootPart4.Position).Unit * 10
          end)
        end
      end
    end

    task.wait(0.3)
  end
end

local function f23()
  while v1.Movement.gravityOn do
    workspaceService.Gravity = v1.Movement.gravity
    task.wait(0.1)
  end
end

local function f24()
  while v1.Misc.autoRespawn do
    local character11 = localPlayer.Character

    if not character11 or not character11:FindFirstChildOfClass("Humanoid")
      or character11:FindFirstChildOfClass("Humanoid").Health <= 0 then
      pcall(function() localPlayer:LoadCharacter() end)
    end

    task.wait(1)
  end
end

local function f25(p8, p9)
  local list4 = f8()

  if #list4 == 0 then
    return nil
  end

  local v5 = p9
  local v6

  for _, value15 in ipairs(list4) do
    if f11(value15.plr) then
      local magnitude = (value15.hrp.Position - p8.Position).Magnitude

      if magnitude < v5 then
        v6 = value15
        v5 = magnitude
      end
    end
  end

  return v6
end

local function f26()
  while v1.Movement.jumpOn do
    local _, v7 = getCharacter()

    if v7 then
      v7.JumpPower = v1.Movement.jump
    end

    task.wait(0.1)
  end
end

function f20(p10, p11)
  local list5 = f13()

  if #list5 == 0 then
    return nil
  end

  local v8 = p11
  local v9

  for _, value16 in ipairs(list5) do
    local magnitude2 = ((value16:IsA("Model") and value16:GetPivot().Position or value16.Position)
      - p10.Position).Magnitude

    if magnitude2 < v8 then
      v8 = magnitude2
      v9 = value16
    end
  end

  return v9
end

local function f27()
  while v1.Misc.chatSpam do
    pcall(function()
      local defaultChatSystemChatEvents = replicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")

      if defaultChatSystemChatEvents then
        local sayMessageRequest = defaultChatSystemChatEvents:FindFirstChild("SayMessageRequest")

        if sayMessageRequest then
          sayMessageRequest:FireServer(v1.Misc.chatMessage, "All")
        end
      end
    end)

    task.wait(v1.Misc.chatRate)
  end
end

local function f28()
  while v1.Movement.infJump do
    if userInputService:IsKeyDown(Enum.KeyCode.Space) then
      local _, v10 = getCharacter()

      if v10 then
        v10:ChangeState(Enum.HumanoidStateType.Jumping)
      end
    end

    runService.RenderStepped:Wait()
  end
end

local function f29()
  while v1.Movement.speedOn do
    local _, v11 = getCharacter()

    if v11 then
      v11.WalkSpeed = v1.Movement.speed
    end

    task.wait(0.1)
  end
end

local function f30(key3)
  local v12 = v1.EggESP.objs[key3]

  if v12 and v12.gui and v12.gui.Parent then
    v12.gui:Destroy()
  end

  v1.EggESP.objs[key3] = nil
end

local function makeBodyVelocity()
  local instance6, v13 = getCharacter()

  if not instance6 or not v13 then
    return
  end

  local humanoidRootPart5 = instance6:FindFirstChild("HumanoidRootPart")

  if not humanoidRootPart5 then
    return
  end

  v13.PlatformStand = true

  v1.Movement.bv = Instance.new("BodyVelocity", humanoidRootPart5)
  v1.Movement.bv.MaxForce = Vector3.new(100000, 100000, 100000)
  v1.Movement.bv.Velocity = Vector3.zero
  v1.Movement.bg = Instance.new("BodyGyro", humanoidRootPart5)
  v1.Movement.bg.MaxTorque = Vector3.new(100000, 100000, 100000)
  v1.Movement.bg.P = 10000

  f5("fly", function()
    while v1.Movement.fly do
      local v14, v15 = getCharacter()

      if not v14 or not v15 or not v1.Movement.bv or not v1.Movement.bg then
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

      v1.Movement.bv.Velocity = zero * v1.Movement.flySpeed
      v1.Movement.bg.CFrame = currentCamera.CFrame

      runService.Heartbeat:Wait()
    end
  end)
end

local function f31()
  while v1.AutoFarm.on do
    local now2 = os.clock()
    local humanoidRootPart6 = getHumanoidRootPart()

    if not humanoidRootPart6 then
      task.wait(0.5)
    else
      if v1.AutoFarm.instantSteal then
        f21()
      end

      if v1.AutoFarm.stealEnabled and now2 - v1.AutoFarm.lastSteal >= v1.AutoFarm.stealDelay then
        local instance7 = f20(humanoidRootPart6, 500) or f25(humanoidRootPart6, 500)

        if instance7 then
          local position4 = instance7:IsA("Model") and instance7:GetPivot().Position
          v1.AutoFarm.lastSteal = now2

          local autoFarm = v1.AutoFarm
          autoFarm.totalStolen = autoFarm.totalStolen + 1

          local session = v1.Session
          session.eggsStolen = session.eggsStolen + 1
        end
      end

      if v1.AutoFarm.placeEnabled and now2 - v1.AutoFarm.lastPlace >= v1.AutoFarm.placeDelay then
        local v16 = f14()

        if v16 then
          pcall(function() v16:FireServer() end)
          v1.AutoFarm.lastPlace = now2
        end
      end

      if v1.AutoFarm.hatchEnabled and now2 - v1.AutoFarm.lastHatch >= v1.AutoFarm.hatchDelay then
        local v17 = f6()

        if v17 then
          pcall(function() v17:FireServer() end)
          v1.AutoFarm.lastHatch = now2

          local autoFarm2 = v1.AutoFarm
          autoFarm2.totalHatched = autoFarm2.totalHatched + 1

          local session2 = v1.Session
          session2.eggsHatched = session2.eggsHatched + 1
        end
      end

      if v1.AutoFarm.sellEnabled and now2 - v1.AutoFarm.lastSell >= v1.AutoFarm.sellDelay then
        local v18 = f12()

        if v18 then
          pcall(function() v18:FireServer() end)
          v1.AutoFarm.lastSell = now2
        end
      end

      if v1.AutoFarm.equipBestEnabled then
        f16()
      end

      task.wait(0.1)
    end
  end
end

local function f32(key4)
  local v19 = v1.GuardESP.objs[key4]

  if v19 and v19.gui and v19.gui.Parent then
    v19.gui:Destroy()
  end

  v1.GuardESP.objs[key4] = nil
end

local function f33()
  while v1.Misc.fpsBoost do
    pcall(function()
      for _, value17 in ipairs(workspaceService:GetDescendants()) do
        if value17:IsA("ParticleEmitter") or value17:IsA("Trail") or value17:IsA("Smoke")
          or value17:IsA("Fire") or value17:IsA("Sparkles") then
          value17.Enabled = false
        end
      end
    end)

    task.wait(2)
  end
end

local function f34()
  if v1.Movement.bv then
    v1.Movement.bv:Destroy()
    v1.Movement.bv = nil
  end

  if v1.Movement.bg then
    v1.Movement.bg:Destroy()
    v1.Movement.bg = nil
  end

  local _, v20 = getCharacter()

  if v20 then
    v20.PlatformStand = false
  end

  f4("fly")
end

local function makeTextLabel(key5)
  local c6r6EggEsp = Instance.new("BillboardGui")
  c6r6EggEsp.Name = "c6r6_egg_esp"
  c6r6EggEsp.Size = UDim2.fromOffset(200, 60)
  c6r6EggEsp.StudsOffset = Vector3.new(0, 2, 0)
  c6r6EggEsp.AlwaysOnTop = true
  c6r6EggEsp.Adornee = key5
  c6r6EggEsp.Parent = key5:IsA("Model") and key5.PrimaryPart or key5

  local text = f3(key5)
  local textColor3 = f15(text)

  local name = Instance.new("TextLabel", c6r6EggEsp)
  name.Name = "Name"
  name.BackgroundTransparency = 1
  name.Size = UDim2.new(1, 0, 0, 14)
  name.Position = UDim2.new(0, 0, 0, -14)
  name.Font = Enum.Font.GothamBold
  name.TextSize = 10
  name.TextColor3 = textColor3
  name.TextStrokeTransparency = 0
  name.Text = key5.Name

  local rarity2 = Instance.new("TextLabel", c6r6EggEsp)
  rarity2.Name = "Rarity"
  rarity2.BackgroundTransparency = 1
  rarity2.Size = UDim2.new(1, 0, 0, 12)
  rarity2.Position = UDim2.new(0, 0, 0, 0)
  rarity2.Font = Enum.Font.Gotham
  rarity2.TextSize = 9
  rarity2.TextColor3 = textColor3
  rarity2.TextStrokeTransparency = 0
  rarity2.Text = text

  local dist = Instance.new("TextLabel", c6r6EggEsp)
  dist.Name = "Dist"
  dist.BackgroundTransparency = 1
  dist.Size = UDim2.new(1, 0, 0, 12)
  dist.Position = UDim2.new(0, 0, 0, 12)
  dist.Font = Enum.Font.Gotham
  dist.TextSize = 9
  dist.TextColor3 = Color3.fromRGB(200, 200, 200)

  v1.EggESP.objs[key5] = { gui = c6r6EggEsp, pos = key5 }
end

local function f35()
  while v1.Movement.freeze do
    local character12 = localPlayer.Character

    if character12 then
      for _, value18 in ipairs(character12:GetDescendants()) do
        if value18:IsA("BasePart") then
          value18.Anchored = true
        end
      end
    end

    task.wait(0.1)
  end

  local character13 = localPlayer.Character

  if character13 then
    for _, value19 in ipairs(character13:GetDescendants()) do
      if value19:IsA("BasePart") then
        value19.Anchored = false
      end
    end
  end
end

local function f36()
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
    for key6, value20 in pairs(v1.World.oldLighting) do
      pcall(function() lighting[key6] = value20 end)
    end

    v1.World.oldLighting = {}
  end

  if v1.World.noFog then
    lighting.FogEnd = 1000000
  end

  if v1.World.fovOn then
    v1.World.oldFov = currentCamera.FieldOfView
    currentCamera.FieldOfView = v1.World.fov
  else
    currentCamera.FieldOfView = v1.World.oldFov or 70
  end
end

local function f37()
  while v1.EggESP.on do
    local seen = {}

    for _, value21 in ipairs(f13()) do
      seen[value21] = true

      local magnitude3 = (currentCamera.CFrame.Position
        - (value21:IsA("Model") and value21:GetPivot().Position or value21.Position)).Magnitude

      if magnitude3 > v1.EggESP.maxDist then
        if v1.EggESP.objs[value21] then
          v1.EggESP.objs[value21].gui.Enabled = false
        end
      else
        if not v1.EggESP.objs[value21] then
          makeTextLabel(value21)
        end

        local v21 = v1.EggESP.objs[value21]

        if v21 and v21.gui and v21.gui.Parent then
          v21.gui.Enabled = true
          local text2 = f3(value21)
          local textColor32 = f15(text2)

          for _, value22 in ipairs(v21.gui:GetChildren()) do
            if value22.Name == "Name" then
              value22.Text = value21.Name
              value22.TextColor3 = textColor32
            elseif value22.Name == "Rarity" then
              value22.Text = text2
              value22.TextColor3 = textColor32
            elseif value22.Name == "Dist" then
              value22.Text = math.floor(magnitude3) .. "m"
            end
          end
        end
      end
    end

    for key7, _ in pairs(v1.EggESP.objs) do
      if not seen[key7] then
        f30(key7)
      end
    end

    task.wait(0.2)
  end

  for key8, _ in pairs(v1.EggESP.objs) do
    f30(key8)
  end
end

f2(function()
  for key9, _ in pairs(v1.EggESP.objs) do
    f30(key9)
  end
end)

local function makeTextLabel2(text3)
  local c6r6PlayerEsp = Instance.new("BillboardGui")
  c6r6PlayerEsp.Name = "c6r6_player_esp"
  c6r6PlayerEsp.Size = UDim2.fromOffset(200, 60)
  c6r6PlayerEsp.StudsOffset = Vector3.new(0, 3, 0)
  c6r6PlayerEsp.AlwaysOnTop = true
  c6r6PlayerEsp.Adornee = text3.hrp
  c6r6PlayerEsp.Parent = text3.char

  local name2 = Instance.new("TextLabel", c6r6PlayerEsp)
  name2.Name = "Name"
  name2.BackgroundTransparency = 1
  name2.Size = UDim2.new(1, 0, 0, 14)
  name2.Position = UDim2.new(0, 0, 0, -14)
  name2.Font = Enum.Font.GothamBold
  name2.TextSize = 11
  name2.TextColor3 = v1.PlayerESP.boxColor
  name2.TextStrokeTransparency = 0
  name2.Text = text3.plr.Name

  local hp = Instance.new("TextLabel", c6r6PlayerEsp)
  hp.Name = "HP"
  hp.BackgroundTransparency = 1
  hp.Size = UDim2.new(1, 0, 0, 12)
  hp.Position = UDim2.new(0, 0, 0, 0)
  hp.Font = Enum.Font.Gotham
  hp.TextSize = 10
  hp.TextColor3 = Color3.fromRGB(255, 120, 120)

  local dist2 = Instance.new("TextLabel", c6r6PlayerEsp)
  dist2.Name = "Dist"
  dist2.BackgroundTransparency = 1
  dist2.Size = UDim2.new(1, 0, 0, 12)
  dist2.Position = UDim2.new(0, 0, 0, 12)
  dist2.Font = Enum.Font.Gotham
  dist2.TextSize = 10
  dist2.TextColor3 = Color3.fromRGB(200, 200, 200)

  local frame = Instance.new("Frame")
  frame.Name = "c6r6_tracer_" .. text3.plr.Name
  frame.AnchorPoint = Vector2.new(0.5, 0.5)
  frame.BorderSizePixel = 0
  frame.BackgroundColor3 = v1.PlayerESP.tracerColor
  frame.Parent = coreGui
  frame.Visible = false

  v1.PlayerESP.objs[text3.char] = {
    gui = c6r6PlayerEsp,
    tracer = frame,
    hrp = text3.hrp,
    plr = text3.plr,
  }
end

-- https://leakd.fr
local f38

local function f39()
  while v1.PlayerESP.on do
    local v22 = {}

    for _, value23 in ipairs(f8()) do
      if not (v1.PlayerESP.carriersOnly and not f11(value23.plr)) then
        v22[value23.char] = true
        local magnitude4 = (value23.hrp.Position - currentCamera.CFrame.Position).Magnitude

        if magnitude4 > v1.PlayerESP.maxDist then
          if v1.PlayerESP.objs[value23.char] then
            v1.PlayerESP.objs[value23.char].gui.Enabled = false
          end
        else
          if not v1.PlayerESP.objs[value23.char] then
            makeTextLabel2(value23)
          end

          local v23 = v1.PlayerESP.objs[value23.char]

          if v23 and v23.gui and v23.gui.Parent then
            v23.gui.Enabled = true
            v23.gui.Adornee = value23.hrp

            for _, value24 in ipairs(v23.gui:GetChildren()) do
              if value24.Name == "Name" then
                value24.Text = value23.plr.Name
                value24.TextColor3 = v1.PlayerESP.boxColor
              elseif value24.Name == "HP" then
                value24.Text = "HP: " .. math.floor(value23.hum.Health)
              elseif value24.Name == "Dist" then
                value24.Text = math.floor(magnitude4) .. "m"
              end
            end

            if v23.tracer and v23.tracer.Parent then
              local vector = getVector(value23.hrp.Position)

              if vector and v1.PlayerESP.showTracer then
                local vector2 = Vector2.new(
                  currentCamera.ViewportSize.X / 2, currentCamera.ViewportSize.Y
                )

                local v24 = vector - vector2

                v23.tracer.Position = UDim2.fromOffset(
                  (vector2.X + vector.X) / 2, (vector2.Y + vector.Y) / 2
                )

                v23.tracer.Size = UDim2.fromOffset(v24.Magnitude, 1)
                v23.tracer.Rotation = math.deg(math.atan2(v24.Y, v24.X))
                v23.tracer.Visible = true
              else
                v23.tracer.Visible = false
              end
            end
          end
        end
      end
    end

    for key10, _ in pairs(v1.PlayerESP.objs) do
      if not v22[key10] then
        f38(key10)
      end
    end

    task.wait(0.15)
  end

  for key11, _ in pairs(v1.PlayerESP.objs) do
    f38(key11)
  end
end

function f38(key12)
  local v25 = v1.PlayerESP.objs[key12]

  if v25 then
    if v25.gui and v25.gui.Parent then
      v25.gui:Destroy()
    end

    if v25.tracer and v25.tracer.Parent then
      v25.tracer:Destroy()
    end
  end

  v1.PlayerESP.objs[key12] = nil
end

f2(function()
  for key13, _ in pairs(v1.PlayerESP.objs) do
    f38(key13)
  end
end)

local function makeTextLabel3(key14)
  local c6r6GuardEsp = Instance.new("BillboardGui")
  c6r6GuardEsp.Name = "c6r6_guard_esp"
  c6r6GuardEsp.Size = UDim2.fromOffset(200, 40)
  c6r6GuardEsp.StudsOffset = Vector3.new(0, 3, 0)
  c6r6GuardEsp.AlwaysOnTop = true
  c6r6GuardEsp.Adornee = key14:IsA("Model") and key14.PrimaryPart or key14
  c6r6GuardEsp.Parent = key14:IsA("Model") and key14.PrimaryPart or key14

  local name3 = Instance.new("TextLabel", c6r6GuardEsp)
  name3.Name = "Name"
  name3.BackgroundTransparency = 1
  name3.Size = UDim2.new(1, 0, 0, 14)
  name3.Font = Enum.Font.GothamBold
  name3.TextSize = 10
  name3.TextColor3 = v1.GuardESP.color
  name3.TextStrokeTransparency = 0
  name3.Text = "GUARD"

  local dist3 = Instance.new("TextLabel", c6r6GuardEsp)
  dist3.Name = "Dist"
  dist3.BackgroundTransparency = 1
  dist3.Size = UDim2.new(1, 0, 0, 12)
  dist3.Position = UDim2.new(0, 0, 0, 14)
  dist3.Font = Enum.Font.Gotham
  dist3.TextSize = 9
  dist3.TextColor3 = Color3.fromRGB(200, 200, 200)

  v1.GuardESP.objs[key14] = { gui = c6r6GuardEsp, pos = key14 }
end

local function f40()
  while v1.GuardESP.on do
    local seen2 = {}

    for _, value25 in ipairs(f9()) do
      seen2[value25] = true

      local magnitude5 = ((value25:IsA("Model") and value25:GetPivot().Position
          or value25.Position)
        - currentCamera.CFrame.Position).Magnitude

      if magnitude5 > v1.GuardESP.maxDist then
        if v1.GuardESP.objs[value25] then
          v1.GuardESP.objs[value25].gui.Enabled = false
        end
      else
        if not v1.GuardESP.objs[value25] then
          makeTextLabel3(value25)
        end

        local v26 = v1.GuardESP.objs[value25]

        if v26 and v26.gui and v26.gui.Parent then
          v26.gui.Enabled = true

          for _, value26 in ipairs(v26.gui:GetChildren()) do
            if value26.Name == "Dist" then
              value26.Text = math.floor(magnitude5) .. "m"
            end
          end
        end
      end
    end

    for key15, _ in pairs(v1.GuardESP.objs) do
      if not seen2[key15] then
        f32(key15)
      end
    end

    task.wait(0.3)
  end

  for key16, _ in pairs(v1.GuardESP.objs) do
    f32(key16)
  end
end

f2(function()
  for key17, _ in pairs(v1.GuardESP.objs) do
    f32(key17)
  end
end)

local function f41()
  while v1.Interface.watermark do
    if v1.Interface.watermarkGui then
      local now3 = os.clock()

      if now3 - v1.Interface.lastUpdate > 0.5 then
        v1.Interface.lastUpdate = now3

        local ok4, result4 = pcall(function()
          return math.floor(1 / math.max(runService.RenderStepped:Wait() + 0.001, 0.001))
        end)

        if ok4 then
          v1.Interface.fpsLabel.Text = "FPS: " .. result4
        end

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

local autoFarmTab = window:CreateTab("Auto Farm", nil)
local visualsTab = window:CreateTab("Visuals", nil)
local movementTab = window:CreateTab("Movement", nil)
local playerTab = window:CreateTab("Player", nil)
local worldTab = window:CreateTab("World", nil)
local interfaceTab = window:CreateTab("Interface", nil)
local miscTab = window:CreateTab("Misc", nil)

autoFarmTab:CreateSection("Auto Farm")

autoFarmTab:CreateToggle({
  Name = "Enable Auto Farm",
  CurrentValue = false,
  Flag = "farm_on",
  Callback = function(value27)
    v1.AutoFarm.on = value27

    if value27 then
      f5("farm", f31)
    else
      f4("farm")
    end
  end,
})

autoFarmTab:CreateToggle({
  Name = "Auto Steal",
  CurrentValue = true,
  Flag = "steal_on",
  Callback = function(value28) v1.AutoFarm.stealEnabled = value28 end,
})

autoFarmTab:CreateToggle({
  Name = "Auto Place",
  CurrentValue = true,
  Flag = "place_on",
  Callback = function(value29) v1.AutoFarm.placeEnabled = value29 end,
})

autoFarmTab:CreateToggle({
  Name = "Auto Hatch",
  CurrentValue = true,
  Flag = "hatch_on",
  Callback = function(value30) v1.AutoFarm.hatchEnabled = value30 end,
})

autoFarmTab:CreateToggle({
  Name = "Auto Sell",
  CurrentValue = false,
  Flag = "sell_on",
  Callback = function(value31) v1.AutoFarm.sellEnabled = value31 end,
})

autoFarmTab:CreateToggle({
  Name = "Auto Equip Best",
  CurrentValue = false,
  Flag = "equip_on",
  Callback = function(value32) v1.AutoFarm.equipBestEnabled = value32 end,
})

autoFarmTab:CreateSlider({
  Name = "Steal Delay",
  Range = { 0.1, 2 },
  Increment = 0.1,
  CurrentValue = 0.5,
  Flag = "steal_delay",
  Callback = function(value33) v1.AutoFarm.stealDelay = value33 end,
})

autoFarmTab:CreateSlider({
  Name = "Place Delay",
  Range = { 0.1, 2 },
  Increment = 0.1,
  CurrentValue = 0.5,
  Flag = "place_delay",
  Callback = function(value34) v1.AutoFarm.placeDelay = value34 end,
})

autoFarmTab:CreateSlider({
  Name = "Hatch Delay",
  Range = { 0.1, 2 },
  Increment = 0.1,
  CurrentValue = 0.5,
  Flag = "hatch_delay",
  Callback = function(value35) v1.AutoFarm.hatchDelay = value35 end,
})

autoFarmTab:CreateSection("Instant Steal")

autoFarmTab:CreateToggle({
  Name = "Enable Instant Steal",
  CurrentValue = false,
  Flag = "instant_on",
  Callback = function(value36) v1.AutoFarm.instantSteal = value36 end,
})

autoFarmTab:CreateSlider({
  Name = "Instant Range",
  Range = { 10, 200 },
  Increment = 5,
  CurrentValue = 50,
  Flag = "instant_range",
  Callback = function(value37) v1.AutoFarm.instantStealRange = value37 end,
})

visualsTab:CreateSection("Egg ESP")

visualsTab:CreateToggle({
  Name = "Enable Egg ESP",
  CurrentValue = false,
  Flag = "egg_on",
  Callback = function(value38)
    v1.EggESP.on = value38

    if value38 then
      f5("eggesp", f37)
    else
      f4("eggesp")
    end
  end,
})

visualsTab:CreateToggle({
  Name = "Show World Eggs",
  CurrentValue = true,
  Flag = "egg_world",
  Callback = function(value39) v1.EggESP.world = value39 end,
})

visualsTab:CreateToggle({
  Name = "Show Carried Eggs",
  CurrentValue = true,
  Flag = "egg_carried",
  Callback = function(value40) v1.EggESP.carried = value40 end,
})

visualsTab:CreateToggle({
  Name = "Show Dropped Eggs",
  CurrentValue = true,
  Flag = "egg_dropped",
  Callback = function(value41) v1.EggESP.dropped = value41 end,
})

visualsTab:CreateToggle({
  Name = "Show Pen Eggs",
  CurrentValue = true,
  Flag = "egg_pen",
  Callback = function(value42) v1.EggESP.pen = value42 end,
})

visualsTab:CreateSlider({
  Name = "Max Distance",
  Range = { 50, 1000 },
  Increment = 10,
  CurrentValue = 500,
  Flag = "egg_dist",
  Callback = function(value43) v1.EggESP.maxDist = value43 end,
})

visualsTab:CreateColorPicker({
  Name = "Common Color",
  Color = Color3.fromRGB(200, 200, 200),
  Flag = "egg_common",
  Callback = function(value44) v1.EggESP.colorCommon = value44 end,
})

visualsTab:CreateColorPicker({
  Name = "Rare Color",
  Color = Color3.fromRGB(80, 160, 255),
  Flag = "egg_rare",
  Callback = function(value45) v1.EggESP.colorRare = value45 end,
})

visualsTab:CreateColorPicker({
  Name = "Epic Color",
  Color = Color3.fromRGB(180, 80, 255),
  Flag = "egg_epic",
  Callback = function(value46) v1.EggESP.colorEpic = value46 end,
})

visualsTab:CreateColorPicker({
  Name = "Legendary Color",
  Color = Color3.fromRGB(255, 200, 50),
  Flag = "egg_legendary",
  Callback = function(value47) v1.EggESP.colorLegendary = value47 end,
})

visualsTab:CreateSection("Player ESP")

visualsTab:CreateToggle({
  Name = "Enable Player ESP",
  CurrentValue = false,
  Flag = "player_on",
  Callback = function(value48)
    v1.PlayerESP.on = value48

    if value48 then
      f5("playeresp", f39)
    else
      f4("playeresp")
    end
  end,
})

visualsTab:CreateToggle({
  Name = "Show Name",
  CurrentValue = true,
  Flag = "player_name",
  Callback = function(value49) v1.PlayerESP.showName = value49 end,
})

visualsTab:CreateToggle({
  Name = "Show Health",
  CurrentValue = true,
  Flag = "player_hp",
  Callback = function(value50) v1.PlayerESP.showHealth = value50 end,
})

visualsTab:CreateToggle({
  Name = "Show Distance",
  CurrentValue = true,
  Flag = "player_dist",
  Callback = function(value51) v1.PlayerESP.showDist = value51 end,
})

visualsTab:CreateToggle({
  Name = "Show Tracer",
  CurrentValue = false,
  Flag = "player_tracer",
  Callback = function(value52) v1.PlayerESP.showTracer = value52 end,
})

visualsTab:CreateToggle({
  Name = "Carriers Only",
  CurrentValue = false,
  Flag = "player_carriers",
  Callback = function(value53) v1.PlayerESP.carriersOnly = value53 end,
})

visualsTab:CreateSlider({
  Name = "Max Distance",
  Range = { 50, 1000 },
  Increment = 10,
  CurrentValue = 500,
  Flag = "player_dist_max",
  Callback = function(value54) v1.PlayerESP.maxDist = value54 end,
})

visualsTab:CreateColorPicker({
  Name = "Box Color",
  Color = Color3.fromRGB(255, 80, 80),
  Flag = "player_box_color",
  Callback = function(value55) v1.PlayerESP.boxColor = value55 end,
})

visualsTab:CreateColorPicker({
  Name = "Tracer Color",
  Color = Color3.fromRGB(255, 80, 80),
  Flag = "player_tracer_color",
  Callback = function(value56) v1.PlayerESP.tracerColor = value56 end,
})

visualsTab:CreateSection("Guard ESP")

visualsTab:CreateToggle({
  Name = "Enable Guard ESP",
  CurrentValue = false,
  Flag = "guard_on",
  Callback = function(value57)
    v1.GuardESP.on = value57

    if value57 then
      f5("guardesp", f40)
    else
      f4("guardesp")
    end
  end,
})

visualsTab:CreateToggle({
  Name = "Show Name",
  CurrentValue = true,
  Flag = "guard_name",
  Callback = function(value58) v1.GuardESP.showName = value58 end,
})

visualsTab:CreateToggle({
  Name = "Show Distance",
  CurrentValue = true,
  Flag = "guard_dist",
  Callback = function(value59) v1.GuardESP.showDist = value59 end,
})

visualsTab:CreateSlider({
  Name = "Max Distance",
  Range = { 50, 1000 },
  Increment = 10,
  CurrentValue = 500,
  Flag = "guard_dist_max",
  Callback = function(value60) v1.GuardESP.maxDist = value60 end,
})

visualsTab:CreateColorPicker({
  Name = "Guard Color",
  Color = Color3.fromRGB(255, 50, 50),
  Flag = "guard_color",
  Callback = function(value61) v1.GuardESP.color = value61 end,
})

movementTab:CreateSection("Speed")

movementTab:CreateToggle({
  Name = "Enable Speed Mod",
  CurrentValue = false,
  Flag = "speed_on",
  Callback = function(value62)
    v1.Movement.speedOn = value62

    if value62 then
      f5("speed", f29)
    else
      f4("speed")
    end
  end,
})

movementTab:CreateSlider({
  Name = "Walk Speed",
  Range = { 16, 300 },
  Increment = 1,
  CurrentValue = 16,
  Flag = "speed_val",
  Callback = function(value63) v1.Movement.speed = value63 end,
})

movementTab:CreateSection("Jump")

movementTab:CreateToggle({
  Name = "Enable Jump Mod",
  CurrentValue = false,
  Flag = "jump_on",
  Callback = function(value64)
    v1.Movement.jumpOn = value64

    if value64 then
      f5("jump", f26)
    else
      f4("jump")
    end
  end,
})

movementTab:CreateSlider({
  Name = "Jump Power",
  Range = { 50, 400 },
  Increment = 5,
  CurrentValue = 50,
  Flag = "jump_val",
  Callback = function(value65) v1.Movement.jump = value65 end,
})

movementTab:CreateToggle({
  Name = "Infinite Jump",
  CurrentValue = false,
  Flag = "infjump",
  Callback = function(value66)
    v1.Movement.infJump = value66

    if value66 then
      f5("infjump", f28)
    else
      f4("infjump")
    end
  end,
})

movementTab:CreateSection("Fly")

movementTab:CreateToggle({
  Name = "Fly",
  CurrentValue = false,
  Flag = "fly",
  Callback = function(value67)
    v1.Movement.fly = value67

    if value67 then
      makeBodyVelocity()
    else
      f34()
    end
  end,
})

movementTab:CreateSlider({
  Name = "Fly Speed",
  Range = { 10, 300 },
  Increment = 5,
  CurrentValue = 50,
  Flag = "flyspeed",
  Callback = function(value68) v1.Movement.flySpeed = value68 end,
})

movementTab:CreateSection("Noclip")

movementTab:CreateToggle({
  Name = "Noclip",
  CurrentValue = false,
  Flag = "noclip",
  Callback = function(value69)
    v1.Movement.noclip = value69

    if value69 then
      f5("noclip", f18)
    else
      f4("noclip")
    end
  end,
})

movementTab:CreateSection("Gravity")

movementTab:CreateToggle({
  Name = "Enable Gravity Mod",
  CurrentValue = false,
  Flag = "grav_on",
  Callback = function(value70)
    v1.Movement.gravityOn = value70

    if value70 then
      f5("grav", f23)
    else
      f4("grav")
    end
  end,
})

movementTab:CreateSlider({
  Name = "Gravity",
  Range = { 0, 500 },
  Increment = 1,
  CurrentValue = 196,
  Flag = "grav_val",
  Callback = function(value71) v1.Movement.gravity = value71 end,
})

movementTab:CreateSection("Freeze")

movementTab:CreateToggle({
  Name = "Freeze Player",
  CurrentValue = false,
  Flag = "freeze",
  Callback = function(value72)
    v1.Movement.freeze = value72

    if value72 then
      f5("freeze", f35)
    else
      f4("freeze")
    end
  end,
})

playerTab:CreateSection("Godmode")

playerTab:CreateToggle({
  Name = "Godmode (Client)",
  CurrentValue = false,
  Flag = "god",
  Callback = function(value73)
    v1.Player.godmode = value73

    if value73 then
      f5("god", f19)
    else
      f4("god")
    end
  end,
})

playerTab:CreateSection("Invisibility")

playerTab:CreateToggle({
  Name = "Invisible (Client)",
  CurrentValue = false,
  Flag = "inv",
  Callback = function(value74)
    v1.Player.invisible = value74

    if value74 then
      f5("inv", f7)
    else
      f4("inv")
    end
  end,
})

playerTab:CreateSection("Protection")

playerTab:CreateToggle({
  Name = "Anti-AFK",
  CurrentValue = false,
  Flag = "afk",
  Callback = function(value75)
    v1.Player.antiAfk = value75

    if value75 then
      f5("afk", makeVirtualUser)
    else
      f4("afk")
    end
  end,
})

playerTab:CreateToggle({
  Name = "Anti-Ragdoll",
  CurrentValue = false,
  Flag = "arag",
  Callback = function(value76)
    v1.Player.antiRagdoll = value76

    if value76 then
      f5("arag", f10)
    else
      f4("arag")
    end
  end,
})

playerTab:CreateToggle({
  Name = "Anti-Trap",
  CurrentValue = false,
  Flag = "atrap",
  Callback = function(value77)
    v1.Player.antiTrap = value77

    if value77 then
      f5("atrap", f17)
    else
      f4("atrap")
    end
  end,
})

playerTab:CreateToggle({
  Name = "Anti-Guard",
  CurrentValue = false,
  Flag = "aguard",
  Callback = function(value78)
    v1.Player.antiGuard = value78

    if value78 then
      f5("aguard", f22)
    else
      f4("aguard")
    end
  end,
})

worldTab:CreateSection("Lighting")

worldTab:CreateToggle({
  Name = "Fullbright",
  CurrentValue = false,
  Flag = "fb",
  Callback = function(value79)
    v1.World.fullbright = value79
    f36()
  end,
})

worldTab:CreateToggle({
  Name = "Remove Fog",
  CurrentValue = false,
  Flag = "nofog",
  Callback = function(value80)
    v1.World.noFog = value80
    f36()
  end,
})

worldTab:CreateSection("Camera")

worldTab:CreateToggle({
  Name = "Custom FOV",
  CurrentValue = false,
  Flag = "fov_on",
  Callback = function(value81)
    v1.World.fovOn = value81
    f36()
  end,
})

worldTab:CreateSlider({
  Name = "Field of View",
  Range = { 30, 120 },
  Increment = 1,
  CurrentValue = 70,
  Flag = "fov_val",
  Callback = function(value82)
    v1.World.fov = value82
    f36()
  end,
})

interfaceTab:CreateSection("Crosshair")

interfaceTab:CreateToggle({
  Name = "Custom Crosshair",
  CurrentValue = false,
  Flag = "xhair",
  Callback = function(value83)
    v1.Interface.crosshair = value83
    makeScreenGui()
  end,
})

interfaceTab:CreateDropdown({
  Name = "Style",
  Options = { "Cross", "Dot", "Circle" },
  CurrentOption = { "Cross" },
  Flag = "xhair_style",
  Callback = function(value84)
    v1.Interface.crosshairStyle = value84[1]
    makeScreenGui()
  end,
})

interfaceTab:CreateColorPicker({
  Name = "Color",
  Color = Color3.fromRGB(0, 255, 0),
  Flag = "xhair_col",
  Callback = function(value85)
    v1.Interface.crosshairColor = value85
    makeScreenGui()
  end,
})

interfaceTab:CreateSlider({
  Name = "Size",
  Range = { 2, 30 },
  Increment = 1,
  CurrentValue = 8,
  Flag = "xhair_size",
  Callback = function(value86)
    v1.Interface.crosshairSize = value86
    makeScreenGui()
  end,
})

interfaceTab:CreateSlider({
  Name = "Thickness",
  Range = { 1, 5 },
  Increment = 1,
  CurrentValue = 1,
  Flag = "xhair_thick",
  Callback = function(value87)
    v1.Interface.crosshairThickness = value87
    makeScreenGui()
  end,
})

interfaceTab:CreateSection("Watermark")

interfaceTab:CreateToggle({
  Name = "Show Watermark",
  CurrentValue = false,
  Flag = "wm",
  Callback = function(value88)
    v1.Interface.watermark = value88

    if value88 then
      if v1.Interface.watermarkGui then
        v1.Interface.watermarkGui:Destroy()
      end

      local c6r6Wm = Instance.new("ScreenGui")
      c6r6Wm.Name = "c6r6_wm"
      c6r6Wm.IgnoreGuiInset = true
      c6r6Wm.ResetOnSpawn = false
      c6r6Wm.Parent = coreGui

      local instance8 = Instance.new("Frame", c6r6Wm)
      instance8.Size = UDim2.fromOffset(220, 60)
      instance8.Position = UDim2.fromOffset(10, 10)
      instance8.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
      instance8.BackgroundTransparency = 0.3
      instance8.BorderSizePixel = 0

      Instance.new("UICorner", instance8).CornerRadius = UDim.new(0, 6)
      Instance.new("UIStroke", instance8).Color = Color3.fromRGB(200, 60, 60)

      local instance9 = Instance.new("TextLabel", instance8)
      instance9.Size = UDim2.new(1, 0, 0, 20)
      instance9.BackgroundTransparency = 1
      instance9.Text = "c6r6 — Steal An Egg"
      instance9.TextColor3 = Color3.fromRGB(200, 60, 60)
      instance9.Font = Enum.Font.GothamBold
      instance9.TextSize = 12

      local instance10 = Instance.new("TextLabel", instance8)
      instance10.Size = UDim2.new(1, 0, 0, 16)
      instance10.Position = UDim2.fromOffset(0, 22)
      instance10.BackgroundTransparency = 1
      instance10.Text = "FPS: 60"
      instance10.TextColor3 = Color3.fromRGB(255, 255, 255)
      instance10.Font = Enum.Font.Gotham
      instance10.TextSize = 10

      local instance11 = Instance.new("TextLabel", instance8)
      instance11.Size = UDim2.new(1, 0, 0, 16)
      instance11.Position = UDim2.fromOffset(0, 38)
      instance11.BackgroundTransparency = 1
      instance11.Text = "Ping: 0ms"
      instance11.TextColor3 = Color3.fromRGB(255, 255, 255)
      instance11.Font = Enum.Font.Gotham
      instance11.TextSize = 10

      v1.Interface.watermarkGui = c6r6Wm
      v1.Interface.fpsLabel = instance10
      v1.Interface.pingLabel = instance11

      f5("wm", f41)
    else
      if v1.Interface.watermarkGui then
        v1.Interface.watermarkGui:Destroy()
        v1.Interface.watermarkGui = nil
      end

      f4("wm")
    end
  end,
})

miscTab:CreateSection("Performance")

miscTab:CreateToggle({
  Name = "FPS Boost",
  CurrentValue = false,
  Flag = "fps",
  Callback = function(value89)
    v1.Misc.fpsBoost = value89

    if value89 then
      f5("fps", f33)
    else
      f4("fps")
    end
  end,
})

miscTab:CreateToggle({
  Name = "Auto Respawn",
  CurrentValue = false,
  Flag = "respawn",
  Callback = function(value90)
    v1.Misc.autoRespawn = value90

    if value90 then
      f5("respawn", f24)
    else
      f4("respawn")
    end
  end,
})

miscTab:CreateSection("Chat")

miscTab:CreateToggle({
  Name = "Chat Spam",
  CurrentValue = false,
  Flag = "chat",
  Callback = function(value91)
    v1.Misc.chatSpam = value91

    if value91 then
      f5("chat", f27)
    else
      f4("chat")
    end
  end,
})

miscTab:CreateInput({
  Name = "Chat Message",
  CurrentValue = "c6r6",
  PlaceholderText = "message",
  RemoveTextAfterFocusLost = false,
  Flag = "chat_msg",
  Callback = function(value92) v1.Misc.chatMessage = value92 end,
})

miscTab:CreateSlider({
  Name = "Chat Rate",
  Range = { 0.5, 10 },
  Increment = 0.5,
  CurrentValue = 2,
  Flag = "chat_rate",
  Callback = function(value93) v1.Misc.chatRate = value93 end,
})

miscTab:CreateSection("Server")

miscTab:CreateButton({
  Name = "Rejoin",
  Callback = function() teleportService:Teleport(game.PlaceId, localPlayer) end,
})

miscTab:CreateButton({
  Name = "Server Hop",
  Callback = function()
    if v1.Misc.serverHopRunning then
      return
    end

    v1.Misc.serverHopRunning = true
    local list6 = {}

    local ok5, result5 = pcall(function()
      return game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId
        .. "/servers/Public?sortOrder=Asc&limit=100")
    end)

    if ok5 and result5 then
      local ok6, result6 = pcall(function() return httpService:JSONDecode(result5) end)

      if ok6 and result6 then
        for _, value94 in ipairs(result6.data or {}) do
          if value94.playing < value94.maxPlayers and value94.id ~= game.JobId then
            table.insert(list6, value94.id)
          end
        end
      end
    end

    if #list6 > 0 then
      pcall(function()
        teleportService:TeleportToPlaceInstance(
          game.PlaceId, list6[math.random(1, #list6)], localPlayer
        )
      end)
    end

    v1.Misc.serverHopRunning = false
  end,
})

miscTab:CreateSection("Session")

miscTab:CreateButton({
  Name = "Print Stats",
  Callback = function()
    local rounded = math.floor(os.clock() - v1.Session.startTime)

    print(string.format(
      "[c6r6] eggsStolen=%d eggsHatched=%d uptime=%ds", v1.Session.eggsStolen,
      v1.Session.eggsHatched, rounded
    ))
  end,
})

miscTab:CreateButton({
  Name = "Reset Stats",
  Callback = function()
    v1.Session.eggsStolen = 0
    v1.Session.eggsHatched = 0
    v1.Session.startTime = os.clock()
  end,
})

function c6r6StealEgg.Unload()
  if c6r6StealEgg.destroyed then
    return
  end

  c6r6StealEgg.destroyed = true

  for key18 in pairs(c6r6StealEgg.threads) do
    f4(key18)
  end

  for _, _ in ipairs(c6r6StealEgg.cleanups) do
  end

  for _, value95 in ipairs(c6r6StealEgg.conns) do
    pcall(function() value95:Disconnect() end)
  end

  pcall(f34)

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
    for key19, _ in pairs(v1.EggESP.objs) do
      f30(key19)
    end
  end)

  pcall(function()
    for key20, _ in pairs(v1.PlayerESP.objs) do
      f38(key20)
    end
  end)

  pcall(function()
    for key21, _ in pairs(v1.GuardESP.objs) do
      f32(key21)
    end
  end)

  pcall(f36)
  pcall(function() window:Destroy() end)

  if getgenv().c6r6StealEgg == c6r6StealEgg then
    getgenv().c6r6StealEgg = nil
  end
end

print("[c6r6] steal-an-egg ready")
-- encore j'ai deobfusquer mon script
