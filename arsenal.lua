if getgenv().c6r6Arsenal and getgenv().c6r6Arsenal.Unload then
	pcall(getgenv().c6r6Arsenal.Unload)
end

if not game:IsLoaded() then
	game.Loaded:Wait()
end

print("[c6r6] arsenal v6 loading, PlaceId=" .. tostring(game.PlaceId))
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer
local CurrentCamera = Workspace.CurrentCamera
local v1 = (function(arg1)
	local ok, result = pcall(game.HttpGetAsync, game, arg1)

	if ok and type(result) == "string" then
		if #result > 0 then
			return result
		end
	end

	for _, v1 in
		ipairs(
			{
				getgenv().syn and getgenv().syn.request,
				getgenv().fluxus and getgenv().fluxus.request,
				getgenv().http and getgenv().http.request,
				getgenv().request
			}
		)
	do
		if type(v1) == "function" then
			local ok1, result1 = pcall(v1, {Url = arg1, Method = "GET"})
			if ok1 and result1 then
				if result1.Body then
					if #result1.Body > 0 then
						return result1.Body
					end
				end
			end
		end
	end
end)("https://sirius.menu/rayfield")

if not v1 then
	return warn("[c6r6] Rayfield fetch failed.")
end

local ok, result = pcall(loadstring(v1))

if ok then
	if result then
		local Window = result:CreateWindow(
			{
				Name = "c6r6 — Arsenal",
				LoadingTitle = "c6r6",
				LoadingSubtitle = "Arsenal v6",
				ConfigurationSaving = {
					Enabled = true,
					FolderName = "c6r6_arsenal",
					FileName = "config"
				},
				KeySystem = false
			}
		)
		local tbl = {conns = {}, cleanups = {}, threads = {}, destroyed = false, hooks = {}}
		getgenv().c6r6Arsenal = tbl

		local tbl1 = {
			on = false,
			part = "Head",
			fov = 120,
			smooth = 0.15,
			pred = 0,
			wall = false,
			sticky = false,
			react = 0,
			mode = "Toggle",
			key = "E",
			show = true,
			fovColor = Color3.fromRGB(255, 80, 80)
		}

		tbl1.circle = nil
		tbl1.current = nil
		tbl1.lastacq = 0

		local tbl2 = {
			on = false,
			part = "Head",
			fov = 150,
			wall = false,
			chance = 100,
			show = true,
			fovColor = Color3.fromRGB(80, 255, 80)
		}

		tbl2.circle = nil
		tbl2.magic = false
		tbl2.magicCooldown = 0.05
		tbl2.lastMagic = 0

		local tbl3 = {
			on = false,
			fov = 80,
			delay = 0.08,
			last = 0,
			smart = true,
			show = true,
			randomDelay = 0,
			fovColor = Color3.fromRGB(80, 80, 255)
		}

		tbl3.circle = nil

		local tbl4 = {
			on = false,
			head = true,
			body = false,
			size = 6,
			trans = 0.7,
			visual = true,
			originals = {}
		}

		local tbl5 = {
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
			chamsFill = Color3.fromRGB(255, 0, 0),
			chamsOutline = Color3.fromRGB(255, 0, 0),
			chamsTransparency = 0.6,
			chamsMaterial = "AlwaysOnTop",
			boxColor = Color3.fromRGB(255, 80, 80),
			tracerColor = Color3.fromRGB(255, 80, 80),
			nameColor = Color3.fromRGB(255, 255, 255),
			skeletonColor = Color3.fromRGB(255, 255, 255),
			filledColor = Color3.fromRGB(255, 0, 0),
			maxDist = 500,
			objs = {}
		}

		local tbl6 = {
			recoil = false,
			spread = false,
			rapid = false,
			infammo = false,
			fastreload = false,
			auto = false,
			noshake = false,
			nomuzzle = false
		}

		local tbl7 = {
			speed = 16,
			speedOn = false,
			jump = 50,
			jumpOn = false,
			fly = false,
			flySpeed = 50,
			noclip = false,
			bhop = false,
			infJump = false
		}

		tbl7.bv = nil
		tbl7.bg = nil
		local tbl8 = {godmode = false, invisible = false, antiAfk = false, antiKick = false}

		local tbl9 = {
			fullbright = false,
			noFog = false,
			fov = 70,
			fovOn = false,
			oldFov = 70,
			oldLighting = {}
		}

		local tbl10 = {arms = "", melee = "", announcer = "", camo = ""}
		tbl10.applyRemote = nil
		tbl10.loadout = nil

		local tbl11 = {
			crosshair = false,
			crosshairStyle = "Cross",
			crosshairColor = Color3.fromRGB(0, 255, 0),
			crosshairSize = 8,
			crosshairThickness = 1
		}

		tbl11.crosshairGui = nil
		tbl11.watermark = false
		tbl11.watermarkGui = nil
		tbl11.fpsLabel = nil
		tbl11.pingLabel = nil
		tbl11.lastUpdate = 0

		local tbl12 = {
			Aim = tbl1,
			Silent = tbl2,
			Trigger = tbl3,
			Hitbox = tbl4,
			ESP = tbl5,
			Gun = tbl6,
			Move = tbl7,
			Player = tbl8,
			World = tbl9,
			Skin = tbl10,
			Interface = tbl11,
			Misc = {
				hitsound = false,
				hitsoundId = "rbxassetid://4660718646",
				hitsoundVolume = 1,
				lastHealth = {},
				fpsBoost = false,
				chatSpam = false,
				chatMessage = "c6r6",
				chatRate = 2,
				modCheck = false,
				redeemCodes = false
			},
			Session = {kills = 0, deaths = 0, startTime = os.clock()}
		}

		local function func(arg1)
			if tbl.threads[arg1] then
				pcall(task.cancel, tbl.threads[arg1])
				tbl.threads[arg1] = nil
			end
		end

		local function func1()
			local Character = LocalPlayer.Character

			if not Character then
				return nil
			end

			local Humanoid = Character:FindFirstChildOfClass("Humanoid")

			if Humanoid then
				if not (Humanoid.Health <= 0) then
					return Character, Humanoid
				end
			end

			return nil
		end

		local function func2()
			local tbl = {}

			for _, player in ipairs(Players:GetPlayers()) do
				if player ~= LocalPlayer then
					local Character = player.Character
					if Character then
						local Humanoid = Character:FindFirstChildOfClass("Humanoid")
						local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

						if Humanoid and Humanoid.Health > 0 then
							if HumanoidRootPart then
								table.insert(
									tbl,
									{
										plr = player,
										char = Character,
										hum = Humanoid,
										hrp = HumanoidRootPart,
										head = Character:FindFirstChild("Head")
									}
								)
							end
						end
					end
				end
			end

			return tbl
		end

		local function func3(arg1)
			local raycastParams = RaycastParams.new()
			raycastParams.FilterType = Enum.RaycastFilterType.Exclude
			raycastParams.FilterDescendantsInstances = {LocalPlayer.Character}
			local v1 = Workspace:Raycast(
				CurrentCamera.CFrame.Position,
				arg1.Position - CurrentCamera.CFrame.Position,
				raycastParams
			)
			return not v1 or v1.Instance:IsDescendantOf(arg1.Parent)
		end

		local function func4(arg1, arg2, arg3)
			local v1 = func2()

			if #v1 == 0 then
				return nil
			end

			local MouseLocation = UserInputService:GetMouseLocation()
			local v6

			for _, v2 in ipairs(v1) do
				local head, v3, v4, v5, vector2, Magnitude

				if arg2 == "Head" then
					head = v2.head
					if head then
						v3, v4 = CurrentCamera:WorldToViewportPoint(head.Position)
						v5 = v3

						if v4 then
							if not (v5.Z <= 0) then
								vector2 = Vector2.new(v5.X, v5.Y)

								if vector2 then
									Magnitude = (vector2 - MouseLocation).Magnitude
									if Magnitude < arg1 then
										if arg3 then
											if not func3(head) then
												continue
											end
										end

										v6 = v2
										arg1 = Magnitude
									end
								end

								continue
							end
						end

						vector2 = nil

						if vector2 then
							Magnitude = (vector2 - MouseLocation).Magnitude
							if Magnitude < arg1 then
								if arg3 then
									if not func3(head) then
										continue
									end
								end

								v6 = v2
								arg1 = Magnitude
							end
						end

						continue
					end
				end

				head = v2.hrp

				if head then
					v3, v4 = CurrentCamera:WorldToViewportPoint(head.Position)
					v5 = v3

					if v4 then
						if not (v5.Z <= 0) then
							vector2 = Vector2.new(v5.X, v5.Y)

							if vector2 then
								Magnitude = (vector2 - MouseLocation).Magnitude
								if Magnitude < arg1 then
									if arg3 then
										if not func3(head) then
											continue
										end
									end

									v6 = v2
									arg1 = Magnitude
								end
							end

							continue
						end
					end

					vector2 = nil

					if vector2 then
						Magnitude = (vector2 - MouseLocation).Magnitude
						if Magnitude < arg1 then
							if arg3 then
								if not func3(head) then
									continue
								end
							end

							v6 = v2
							arg1 = Magnitude
						end
					end
				end
			end

			return v6
		end

		local function func5()
			if tbl.hooks.silent then
				return
			end

			local v1 = getrawmetatable(game)
			local __namecall = v1.__namecall
			setreadonly(v1, false)
			tbl.hooks.silentOld = __namecall
			v1.__namecall = newcclosure(function(arg1, ...)
				local v1 = getnamecallmethod()

				if v1 ~= "FindPartOnRayWithIgnoreList" then
					if v1 ~= "FindPartOnRay" then
						return __namecall(arg1, ...)
					end
				end

				if tbl12.Silent.on then
					if math.random(1, 100) > tbl12.Silent.chance then
						return __namecall(arg1, ...)
					end

					local v2 = func4(tbl12.Silent.fov, tbl12.Silent.part, tbl12.Silent.wall)

					if v2 then
						local head, v3, Origin

						if tbl12.Silent.part == "Head" then
							head = v2.head
							if head then
								v3 = table.pack(...)

								if v3[1] then
									if typeof(v3[1]) == "Ray" then
										Origin = v3[1].Origin
										v3[1] = Ray.new(Origin, head.Position - Origin)
									end
								end

								return __namecall(arg1, table.unpack(v3, 1, v3.n))
							end
						end

						head = v2.hrp

						if head then
							v3 = table.pack(...)

							if v3[1] then
								if typeof(v3[1]) == "Ray" then
									Origin = v3[1].Origin
									v3[1] = Ray.new(Origin, head.Position - Origin)
								end
							end

							return __namecall(arg1, table.unpack(v3, 1, v3.n))
						end
					end
				end

				return __namecall(arg1, ...)
			end)
			setreadonly(v1, true)
			tbl.hooks.silent = true
		end

		local function func6()
			if not tbl.hooks.silent then
				return
			end

			local v1 = getrawmetatable(game)
			setreadonly(v1, false)
			v1.__namecall = tbl.hooks.silentOld
			setreadonly(v1, true)
			tbl.hooks.silent = nil
			tbl.hooks.silentOld = nil
		end

		local function func7()
			if tbl.hooks.magic then
				return
			end

			local v1 = getrawmetatable(game)
			local __namecall = v1.__namecall
			setreadonly(v1, false)
			tbl.hooks.magicOld = __namecall
			v1.__namecall = newcclosure(function(arg1, ...)
				if getnamecallmethod() == "FireServer" and tbl12.Silent.magic then
					local v1 = os.clock()
					if v1 - tbl12.Silent.lastMagic >= tbl12.Silent.magicCooldown then
						tbl12.Silent.lastMagic = v1
						local v2 = func4(tbl12.Silent.fov * 2, "Head", false)

						if v2 and v2.head then
							local v3 = table.pack(...)
							local num = 1
							local num1 = tonumber(v3.n)

							if 1 <= num1 then
								repeat
									local v4 = v3[num]

									if typeof(v4) == "Vector3" then
										v3[num] = v2.head.Position
									elseif typeof(v4) == "CFrame" then
										v3[num] = CFrame.lookAt(v4.Position, v2.head.Position)
									end

									num = num + 1
								until not (num <= num1)
							end

							return __namecall(arg1, table.unpack(v3, 1, v3.n))
						end
					end
				end
				return __namecall(arg1, ...)
			end)
			setreadonly(v1, true)
			tbl.hooks.magic = true
		end

		local function func8()
			if not tbl.hooks.magic then
				return
			end

			local v1 = getrawmetatable(game)
			setreadonly(v1, false)
			v1.__namecall = tbl.hooks.magicOld
			setreadonly(v1, true)
			tbl.hooks.magic = nil
			tbl.hooks.magicOld = nil
		end

		local function func9()
			if tbl.hooks.antiKick then
				return
			end

			local v1 = getrawmetatable(game)
			local __namecall = v1.__namecall
			setreadonly(v1, false)
			tbl.hooks.antiKickOld = __namecall
			v1.__namecall = newcclosure(function(arg1, ...)
				if getnamecallmethod() == "Kick" then
					if tbl12.Player.antiKick then
						return nil
					end
				end
				return __namecall(arg1, ...)
			end)
			setreadonly(v1, true)
			tbl.hooks.antiKick = true
		end

		local function func10()
			if not tbl.hooks.antiKick then
				return
			end

			local v1 = getrawmetatable(game)
			setreadonly(v1, false)
			v1.__namecall = tbl.hooks.antiKickOld
			setreadonly(v1, true)
			tbl.hooks.antiKick = nil
			tbl.hooks.antiKickOld = nil
		end

		local function func11()
			while tbl12.Aim.on do
				local v1 = os.clock()

				if v1 - tbl12.Aim.lastacq >= tbl12.Aim.react then
					local current, head, lookAt, Position, hum, pred, Position1,
						AssemblyLinearVelocity, v2, currentCamera

					if tbl12.Aim.sticky then
						if tbl12.Aim.current then
							if not (tbl12.Aim.current.hum.Health <= 0) then
								current = tbl12.Aim.current

								if current and current.hum.Health > 0 then
									if tbl12.Aim.part == "Head" then
										head = current.head
										if head then
											lookAt = CFrame.lookAt
											Position = CurrentCamera.CFrame.Position
											hum = current.hum
											pred = tbl12.Aim.pred

											if pred <= 0 then
												Position1 = head.Position
											else
												if hum.RootPart then
													AssemblyLinearVelocity = hum.RootPart.AssemblyLinearVelocity
													if AssemblyLinearVelocity then
														Position1 = head.Position + AssemblyLinearVelocity * pred
														v2 = lookAt(Position, Position1)
														currentCamera = CurrentCamera
														currentCamera.CFrame = currentCamera.CFrame:Lerp(
															v2,
															tbl12.Aim.smooth
														)
														RunService.RenderStepped:Wait()
														continue
													end
												end

												AssemblyLinearVelocity = Vector3.zero
												Position1 = head.Position + AssemblyLinearVelocity * pred
											end

											v2 = lookAt(Position, Position1)
											currentCamera = CurrentCamera
											currentCamera.CFrame = currentCamera.CFrame:Lerp(
												v2,
												tbl12.Aim.smooth
											)
											RunService.RenderStepped:Wait()
											continue
										end
									end

									head = current.hrp

									if head then
										lookAt = CFrame.lookAt
										Position = CurrentCamera.CFrame.Position
										hum = current.hum
										pred = tbl12.Aim.pred

										if pred <= 0 then
											Position1 = head.Position
										else
											if hum.RootPart then
												AssemblyLinearVelocity = hum.RootPart.AssemblyLinearVelocity
												if AssemblyLinearVelocity then
													Position1 = head.Position + AssemblyLinearVelocity * pred
													v2 = lookAt(Position, Position1)
													currentCamera = CurrentCamera
													currentCamera.CFrame = currentCamera.CFrame:Lerp(
														v2,
														tbl12.Aim.smooth
													)
													RunService.RenderStepped:Wait()
													continue
												end
											end

											AssemblyLinearVelocity = Vector3.zero
											Position1 = head.Position + AssemblyLinearVelocity * pred
										end

										v2 = lookAt(Position, Position1)
										currentCamera = CurrentCamera
										currentCamera.CFrame = currentCamera.CFrame:Lerp(
											v2,
											tbl12.Aim.smooth
										)
									end
								end

								RunService.RenderStepped:Wait()
								continue
							end
						end
					end

					tbl12.Aim.current = func4(tbl12.Aim.fov, tbl12.Aim.part, tbl12.Aim.wall)
					tbl12.Aim.lastacq = v1
					current = tbl12.Aim.current

					if current and current.hum.Health > 0 then
						if tbl12.Aim.part == "Head" then
							head = current.head
							if head then
								lookAt = CFrame.lookAt
								Position = CurrentCamera.CFrame.Position
								hum = current.hum
								pred = tbl12.Aim.pred

								if pred <= 0 then
									Position1 = head.Position
								else
									if hum.RootPart then
										AssemblyLinearVelocity = hum.RootPart.AssemblyLinearVelocity
										if AssemblyLinearVelocity then
											Position1 = head.Position + AssemblyLinearVelocity * pred
											v2 = lookAt(Position, Position1)
											currentCamera = CurrentCamera
											currentCamera.CFrame = currentCamera.CFrame:Lerp(
												v2,
												tbl12.Aim.smooth
											)
											RunService.RenderStepped:Wait()
											continue
										end
									end

									AssemblyLinearVelocity = Vector3.zero
									Position1 = head.Position + AssemblyLinearVelocity * pred
								end

								v2 = lookAt(Position, Position1)
								currentCamera = CurrentCamera
								currentCamera.CFrame = currentCamera.CFrame:Lerp(
									v2,
									tbl12.Aim.smooth
								)
								RunService.RenderStepped:Wait()
								continue
							end
						end

						head = current.hrp

						if head then
							lookAt = CFrame.lookAt
							Position = CurrentCamera.CFrame.Position
							hum = current.hum
							pred = tbl12.Aim.pred

							if pred <= 0 then
								Position1 = head.Position
							else
								if hum.RootPart then
									AssemblyLinearVelocity = hum.RootPart.AssemblyLinearVelocity
									if AssemblyLinearVelocity then
										Position1 = head.Position + AssemblyLinearVelocity * pred
										v2 = lookAt(Position, Position1)
										currentCamera = CurrentCamera
										currentCamera.CFrame = currentCamera.CFrame:Lerp(
											v2,
											tbl12.Aim.smooth
										)
										RunService.RenderStepped:Wait()
										continue
									end
								end

								AssemblyLinearVelocity = Vector3.zero
								Position1 = head.Position + AssemblyLinearVelocity * pred
							end

							v2 = lookAt(Position, Position1)
							currentCamera = CurrentCamera
							currentCamera.CFrame = currentCamera.CFrame:Lerp(v2, tbl12.Aim.smooth)
						end
					end
				end

				RunService.RenderStepped:Wait()
			end
		end

		local function func12()
			while tbl12.Trigger.on do
				local v1 = os.clock()
				local delay = tbl12.Trigger.delay
				local v2, v3, MouseLocation, raycastParams, v4, v5, Model, Humanoid,
					PlayerFromCharacter, flag, State, Character, v12, v6, v7, v8, v9, v10, v11

				if tbl12.Trigger.randomDelay > 0 then
					v2 = math.random() * tbl12.Trigger.randomDelay
					if v2 then
						v3 = delay + v2

						if v1 - tbl12.Trigger.last >= v3 then
							MouseLocation = UserInputService:GetMouseLocation()
							raycastParams = RaycastParams.new()
							raycastParams.FilterType = Enum.RaycastFilterType.Exclude
							raycastParams.FilterDescendantsInstances = {LocalPlayer.Character}
							v4 = CurrentCamera:ViewportPointToRay(MouseLocation.X, MouseLocation.Y)
							v5 = Workspace:Raycast(v4.Origin, v4.Direction * 2000, raycastParams)

							if v5 then
								Model = v5.Instance:FindFirstAncestorOfClass("Model")
								if Model then
									Humanoid = Model:FindFirstChildOfClass("Humanoid")
									PlayerFromCharacter = Players:GetPlayerFromCharacter(Model)

									if Humanoid and Humanoid.Health > 0 then
										if PlayerFromCharacter then
											if PlayerFromCharacter ~= LocalPlayer then
												flag = true

												if tbl12.Trigger.smart then
													State = Humanoid:GetState()

													if State ~= Enum.HumanoidStateType.Dead then
														if State ~= Enum.HumanoidStateType.FallingDown then
															if flag then
																Character = LocalPlayer.Character

																if Character then
																	v6, v7, v8 = ipairs(Character:GetChildren())
																	v9 = v6
																	v10 = v7
																	v11 = v8
																	v12 = nil

																	for _, v13 in v9, v10, v11 do
																		if v13:IsA("Tool") then
																			v12 = v13
																			break
																		end
																	end
																else
																	v12 = nil
																end

																if v12 then
																	tbl12.Trigger.last = v1
																	pcall(function()
																		v12:Activate()
																	end)
																end
															end

															RunService.RenderStepped:Wait()
															continue
														end
													end

													flag = false
												end

												if flag then
													Character = LocalPlayer.Character

													if Character then
														v6, v7, v8 = ipairs(Character:GetChildren())
														v9 = v6
														v10 = v7
														v11 = v8
														v12 = nil

														for _, v14 in v9, v10, v11 do
															if v14:IsA("Tool") then
																v12 = v14
																break
															end
														end
													else
														v12 = nil
													end

													if v12 then
														tbl12.Trigger.last = v1
														pcall(function()
															v12:Activate()
														end)
													end
												end
											end
										end
									end
								end
							end
						end

						RunService.RenderStepped:Wait()
						continue
					end
				end

				v2 = 0
				v3 = delay + v2

				if v1 - tbl12.Trigger.last >= v3 then
					MouseLocation = UserInputService:GetMouseLocation()
					raycastParams = RaycastParams.new()
					raycastParams.FilterType = Enum.RaycastFilterType.Exclude
					raycastParams.FilterDescendantsInstances = {LocalPlayer.Character}
					v4 = CurrentCamera:ViewportPointToRay(MouseLocation.X, MouseLocation.Y)
					v5 = Workspace:Raycast(v4.Origin, v4.Direction * 2000, raycastParams)

					if v5 then
						Model = v5.Instance:FindFirstAncestorOfClass("Model")
						if Model then
							Humanoid = Model:FindFirstChildOfClass("Humanoid")
							PlayerFromCharacter = Players:GetPlayerFromCharacter(Model)

							if Humanoid and Humanoid.Health > 0 then
								if PlayerFromCharacter then
									if PlayerFromCharacter ~= LocalPlayer then
										flag = true

										if tbl12.Trigger.smart then
											State = Humanoid:GetState()

											if State ~= Enum.HumanoidStateType.Dead then
												if State ~= Enum.HumanoidStateType.FallingDown then
													if flag then
														Character = LocalPlayer.Character

														if Character then
															v6, v7, v8 = ipairs(Character:GetChildren())
															v9 = v6
															v10 = v7
															v11 = v8
															v12 = nil

															for _, v15 in v9, v10, v11 do
																if v15:IsA("Tool") then
																	v12 = v15
																	break
																end
															end
														else
															v12 = nil
														end

														if v12 then
															tbl12.Trigger.last = v1
															pcall(function()
																v12:Activate()
															end)
														end
													end

													RunService.RenderStepped:Wait()
													continue
												end
											end

											flag = false
										end

										if flag then
											Character = LocalPlayer.Character

											if Character then
												v6, v7, v8 = ipairs(Character:GetChildren())
												v9 = v6
												v10 = v7
												v11 = v8
												v12 = nil

												for _, v16 in v9, v10, v11 do
													if v16:IsA("Tool") then
														v12 = v16
														break
													end
												end
											else
												v12 = nil
											end

											if v12 then
												tbl12.Trigger.last = v1
												pcall(function()
													v12:Activate()
												end)
											end
										end
									end
								end
							end
						end
					end
				end

				RunService.RenderStepped:Wait()
			end
		end

		local function func13()
			for _, v1 in ipairs((func2())) do
				local tbl = {}

				if tbl12.Hitbox.head then
					if v1.head then
						table.insert(tbl, v1.head)
					end
				end

				if tbl12.Hitbox.body then
					table.insert(tbl, v1.hrp)
				end

				for _, v2 in ipairs(tbl) do
					if not tbl12.Hitbox.originals[v2] then
						tbl12.Hitbox.originals[v2] = {
							size = v2.Size,
							trans = v2.Transparency,
							collide = v2.CanCollide
						}
					end

					v2.Size = Vector3.new(tbl12.Hitbox.size, tbl12.Hitbox.size, tbl12.Hitbox.size)

					if tbl12.Hitbox.visual then
						v2.Transparency = tbl12.Hitbox.trans
					end

					v2.CanCollide = false
					v2.Massless = true
				end
			end
		end

		local function func14()
			for k, original in pairs(tbl12.Hitbox.originals) do
				if k then
					if k.Parent then
						pcall(function()
							k.Size = original.size
							k.Transparency = original.trans
							k.CanCollide = original.collide
							k.Massless = false
						end)
					end
				end
			end
			tbl12.Hitbox.originals = {}
		end

		tbl.cleanups[#tbl.cleanups + 1] = func14

		local function func15()
			while not tbl.destroyed do
				local Character = LocalPlayer.Character

				if Character then
					for _, child in ipairs(Character:GetChildren()) do
						if child:IsA("Tool") then
							if tbl12.Gun.spread then
								pcall(function()
									child.Spread = 0
								end)
							end

							if tbl12.Gun.recoil then
								pcall(function()
									child.Recoil = 0
								end)
							end

							if tbl12.Gun.noshake then
								pcall(function()
									child.ScreenShake = 0
								end)
							end

							if tbl12.Gun.nomuzzle then
								local ParticleEmitter = child:FindFirstChildOfClass(
									"ParticleEmitter"
								)
								if ParticleEmitter then
									pcall(function()
										ParticleEmitter.Enabled = false
									end)
								end
							end

							if tbl12.Gun.fastreload then
								local ReloadTime = child:FindFirstChild("ReloadTime")
								if ReloadTime then
									if ReloadTime:IsA("NumberValue") then
										pcall(function()
											ReloadTime.Value = 0.1
										end)
									end
								end
							end

							if tbl12.Gun.infammo then
								local Ammo = child:FindFirstChild("Ammo")

								if Ammo then
									if Ammo:IsA("NumberValue") then
										pcall(function()
											Ammo.Value = 999
										end)
									end
								end

								local MaxAmmo = child:FindFirstChild("MaxAmmo")

								if MaxAmmo then
									if MaxAmmo:IsA("NumberValue") then
										pcall(function()
											MaxAmmo.Value = 999
										end)
									end
								end
							end
						end
					end
				end

				task.wait(0.15)
			end
		end

		local function func16()
			while tbl12.Gun.rapid do
				local Character = LocalPlayer.Character
				local v4

				if Character then
					local v1, v2, v3 = ipairs(Character:GetChildren())
					v4 = nil

					for _, v5 in v1, v2, v3 do
						if v5:IsA("Tool") then
							v4 = v5
							break
						end
					end
				else
					v4 = nil
				end

				if v4 then
					pcall(function()
						v4:Activate()
					end)
				end

				task.wait(0.05)
			end
		end

		local function func17()
			while tbl12.Gun.auto do
				if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
					local Character = LocalPlayer.Character
					local v4

					if Character then
						local v1, v2, v3 = ipairs(Character:GetChildren())
						v4 = nil

						for _, v5 in v1, v2, v3 do
							if v5:IsA("Tool") then
								v4 = v5
								break
							end
						end
					else
						v4 = nil
					end

					if v4 then
						pcall(function()
							v4:Activate()
						end)
					end
				end
				task.wait(0.05)
			end
		end

		local function func18()
			local v1, v2 = func1()

			if not v1 or not v2 then
				return
			end

			local HumanoidRootPart = v1:FindFirstChild("HumanoidRootPart")

			if not HumanoidRootPart then
				return
			end

			v2.PlatformStand = true
			tbl12.Move.bv = Instance.new("BodyVelocity", HumanoidRootPart)
			tbl12.Move.bv.MaxForce = Vector3.new(100000, 100000, 100000)
			tbl12.Move.bv.Velocity = Vector3.zero
			tbl12.Move.bg = Instance.new("BodyGyro", HumanoidRootPart)
			tbl12.Move.bg.MaxTorque = Vector3.new(100000, 100000, 100000)
			tbl12.Move.bg.P = 10000

			local function func()
				while tbl12.Move.fly do
					local Character = LocalPlayer.Character
					local character, humanoid, zero

					if Character then
						local Humanoid = Character:FindFirstChildOfClass("Humanoid")

						if Humanoid then
							if not (Humanoid.Health <= 0) then
								character = Character
								humanoid = Humanoid

								if character then
									if humanoid then
										if tbl12.Move.bv then
											if tbl12.Move.bg then
												zero = Vector3.zero

												if UserInputService:IsKeyDown(Enum.KeyCode.W) then
													zero = zero + CurrentCamera.CFrame.LookVector
												end

												if UserInputService:IsKeyDown(Enum.KeyCode.S) then
													zero = zero - CurrentCamera.CFrame.LookVector
												end

												if UserInputService:IsKeyDown(Enum.KeyCode.A) then
													zero = zero - CurrentCamera.CFrame.RightVector
												end

												if UserInputService:IsKeyDown(Enum.KeyCode.D) then
													zero = zero + CurrentCamera.CFrame.RightVector
												end

												if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
													zero = zero + Vector3.yAxis
												end

												if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
													zero = zero - Vector3.yAxis
												end

												if zero.Magnitude > 0 then
													zero = zero.Unit
												end

												tbl12.Move.bv.Velocity = zero * tbl12.Move.flySpeed
												tbl12.Move.bg.CFrame = CurrentCamera.CFrame
												RunService.Heartbeat:Wait()
												continue
											end
										end
									end
								end

								break
							end
						end

						character = nil
						humanoid = nil
					else
						character = nil
						humanoid = nil
					end

					if character then
						if humanoid then
							if tbl12.Move.bv then
								if tbl12.Move.bg then
									zero = Vector3.zero

									if UserInputService:IsKeyDown(Enum.KeyCode.W) then
										zero = zero + CurrentCamera.CFrame.LookVector
									end

									if UserInputService:IsKeyDown(Enum.KeyCode.S) then
										zero = zero - CurrentCamera.CFrame.LookVector
									end

									if UserInputService:IsKeyDown(Enum.KeyCode.A) then
										zero = zero - CurrentCamera.CFrame.RightVector
									end

									if UserInputService:IsKeyDown(Enum.KeyCode.D) then
										zero = zero + CurrentCamera.CFrame.RightVector
									end

									if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
										zero = zero + Vector3.yAxis
									end

									if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
										zero = zero - Vector3.yAxis
									end

									if zero.Magnitude > 0 then
										zero = zero.Unit
									end

									tbl12.Move.bv.Velocity = zero * tbl12.Move.flySpeed
									tbl12.Move.bg.CFrame = CurrentCamera.CFrame
									RunService.Heartbeat:Wait()
									continue
								end
							end
						end
					end

					break
				end
			end

			if not tbl.threads.fly then
				tbl.threads.fly = task.spawn(func)
			end
		end

		local function func19()
			if tbl12.Move.bv then
				tbl12.Move.bv:Destroy()
				tbl12.Move.bv = nil
			end

			if tbl12.Move.bg then
				tbl12.Move.bg:Destroy()
				tbl12.Move.bg = nil
			end

			local _, v1 = func1()

			if v1 then
				v1.PlatformStand = false
			end

			func("fly")
		end

		tbl.cleanups[#tbl.cleanups + 1] = func19

		local function func20()
			while tbl12.Move.noclip do
				local Character = LocalPlayer.Character

				if Character then
					for _, descendant in ipairs(Character:GetDescendants()) do
						if descendant:IsA("BasePart") then
							if descendant.CanCollide then
								descendant.CanCollide = false
							end
						end
					end
				end

				task.wait(0.1)
			end

			local Character1 = LocalPlayer.Character

			if Character1 then
				for _, descendant1 in ipairs(Character1:GetDescendants()) do
					if descendant1:IsA("BasePart") then
						descendant1.CanCollide = true
					end
				end
			end
		end

		local function func21()
			while tbl12.Move.bhop do
				local Character = LocalPlayer.Character
				local humanoid

				if Character then
					local Humanoid = Character:FindFirstChildOfClass("Humanoid")

					if Humanoid then
						if not (Humanoid.Health <= 0) then
							humanoid = Humanoid

							if humanoid then
								if humanoid:GetState() == Enum.HumanoidStateType.Landed then
									pcall(function()
										humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
									end)
								end
							end

							RunService.RenderStepped:Wait()
							continue
						end
					end

					humanoid = nil
				else
					humanoid = nil
				end

				if humanoid then
					if humanoid:GetState() == Enum.HumanoidStateType.Landed then
						pcall(function()
							humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
						end)
					end
				end

				RunService.RenderStepped:Wait()
			end
		end

		local function func22()
			while tbl12.Move.infJump do
				if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
					local Character = LocalPlayer.Character
					local humanoid

					if Character then
						local Humanoid = Character:FindFirstChildOfClass("Humanoid")

						if Humanoid then
							if not (Humanoid.Health <= 0) then
								humanoid = Humanoid

								if humanoid then
									humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
								end

								RunService.RenderStepped:Wait()
								continue
							end
						end

						humanoid = nil
					else
						humanoid = nil
					end

					if humanoid then
						humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
					end
				end
				RunService.RenderStepped:Wait()
			end
		end

		local function func23()
			while tbl12.Move.speedOn do
				local Character = LocalPlayer.Character
				local humanoid

				if Character then
					local Humanoid = Character:FindFirstChildOfClass("Humanoid")

					if Humanoid then
						if not (Humanoid.Health <= 0) then
							humanoid = Humanoid

							if humanoid then
								humanoid.WalkSpeed = tbl12.Move.speed
							end

							task.wait(0.1)
							continue
						end
					end

					humanoid = nil
				else
					humanoid = nil
				end

				if humanoid then
					humanoid.WalkSpeed = tbl12.Move.speed
				end

				task.wait(0.1)
			end
		end

		local function func24()
			while tbl12.Move.jumpOn do
				local Character = LocalPlayer.Character
				local humanoid

				if Character then
					local Humanoid = Character:FindFirstChildOfClass("Humanoid")

					if Humanoid then
						if not (Humanoid.Health <= 0) then
							humanoid = Humanoid

							if humanoid then
								humanoid.JumpPower = tbl12.Move.jump
							end

							task.wait(0.1)
							continue
						end
					end

					humanoid = nil
				else
					humanoid = nil
				end

				if humanoid then
					humanoid.JumpPower = tbl12.Move.jump
				end

				task.wait(0.1)
			end
		end

		local function func25()
			if tbl12.World.fullbright then
				tbl12.World.oldLighting.Ambient = Lighting.Ambient
				tbl12.World.oldLighting.OutdoorAmbient = Lighting.OutdoorAmbient
				tbl12.World.oldLighting.Brightness = Lighting.Brightness
				tbl12.World.oldLighting.ClockTime = Lighting.ClockTime
				tbl12.World.oldLighting.FogEnd = Lighting.FogEnd
				Lighting.Ambient = Color3.new(1, 1, 1)
				Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
				Lighting.Brightness = 3
				Lighting.ClockTime = 14
				Lighting.FogEnd = 1000000
			else
				for k, v1 in pairs(tbl12.World.oldLighting) do
					pcall(function()
						Lighting[k] = v1
					end)
				end
				tbl12.World.oldLighting = {}
			end

			if tbl12.World.noFog then
				Lighting.FogEnd = 1000000
			end

			if tbl12.World.fovOn then
				tbl12.World.oldFov = CurrentCamera.FieldOfView
				CurrentCamera.FieldOfView = tbl12.World.fov
			else
				CurrentCamera.FieldOfView = tbl12.World.oldFov or 70
			end
		end

		tbl.cleanups[#tbl.cleanups + 1] = function()
			tbl12.World.fullbright = false
			tbl12.World.fovOn = false
			func25()
		end

		local function func26()
			while tbl12.Player.godmode do
				local Character = LocalPlayer.Character
				local humanoid

				if Character then
					local Humanoid = Character:FindFirstChildOfClass("Humanoid")

					if Humanoid then
						if not (Humanoid.Health <= 0) then
							humanoid = Humanoid

							if humanoid then
								pcall(function()
									humanoid.MaxHealth = math.huge
									humanoid.Health = math.huge
								end)
							end

							task.wait(0.5)
							continue
						end
					end

					humanoid = nil
				else
					humanoid = nil
				end

				if humanoid then
					pcall(function()
						humanoid.MaxHealth = math.huge
						humanoid.Health = math.huge
					end)
				end

				task.wait(0.5)
			end
		end

		local function func27()
			while tbl12.Player.invisible do
				local Character = LocalPlayer.Character

				if Character then
					for _, descendant in ipairs(Character:GetDescendants()) do
						if descendant:IsA("BasePart") then
							if descendant.Name ~= "HumanoidRootPart" then
								descendant.LocalTransparencyModifier = 1
							end
						end
					end
				end

				task.wait(0.1)
			end

			local Character1 = LocalPlayer.Character

			if Character1 then
				for _, descendant1 in ipairs(Character1:GetDescendants()) do
					if descendant1:IsA("BasePart") then
						descendant1.LocalTransparencyModifier = 0
					end
				end
			end
		end

		local function func28()
			while tbl12.Player.antiAfk do
				local virtualUser = Instance.new("VirtualUser")
				virtualUser.Parent = VirtualUser
				pcall(function()
					virtualUser:CaptureController()
					virtualUser:ClickButton2(Vector2.zero)
				end)
				task.wait(60)
			end
		end

		local function func29()
			if tbl12.Interface.crosshairGui then
				tbl12.Interface.crosshairGui:Destroy()
				tbl12.Interface.crosshairGui = nil
			end

			if not tbl12.Interface.crosshair then
				return
			end

			local c6r6_crosshair = Instance.new("ScreenGui")
			c6r6_crosshair.Name = "c6r6_crosshair"
			c6r6_crosshair.IgnoreGuiInset = true
			c6r6_crosshair.ResetOnSpawn = false
			c6r6_crosshair.Parent = CoreGui

			local function func(arg1, arg2, arg3, arg4)
				local frame = Instance.new("Frame", c6r6_crosshair)
				frame.Position = UDim2.fromOffset(arg1, arg2)
				frame.Size = UDim2.fromOffset(arg3, arg4)
				frame.BackgroundColor3 = tbl12.Interface.crosshairColor
				frame.BorderSizePixel = 0
			end

			local v1 = CurrentCamera.ViewportSize.X / 2
			local v2 = CurrentCamera.ViewportSize.Y / 2
			local crosshairSize = tbl12.Interface.crosshairSize
			local crosshairThickness = tbl12.Interface.crosshairThickness

			if tbl12.Interface.crosshairStyle == "Cross" then
				func(
					v1 - crosshairSize,
					v2 - crosshairThickness / 2,
					crosshairSize,
					crosshairThickness
				)
				func(v1, v2 - crosshairSize, crosshairThickness, crosshairSize)
				func(
					v1 - crosshairSize,
					v2 + crosshairThickness / 2,
					crosshairSize,
					crosshairThickness
				)
				func(v1 - crosshairThickness / 2, v2, crosshairThickness, crosshairSize)
			elseif tbl12.Interface.crosshairStyle == "Dot" then
				func(v1 - crosshairSize / 2, v2 - crosshairSize / 2, crosshairSize, crosshairSize)
			elseif tbl12.Interface.crosshairStyle == "Circle" then
				local frame = Instance.new("Frame", c6r6_crosshair)
				frame.Position = UDim2.fromOffset(v1 - crosshairSize, v2 - crosshairSize)
				frame.Size = UDim2.fromOffset(crosshairSize * 2, crosshairSize * 2)
				frame.BackgroundTransparency = 1
				local uiStroke = Instance.new("UIStroke", frame)
				uiStroke.Color = tbl12.Interface.crosshairColor
				uiStroke.Thickness = crosshairThickness
				Instance.new("UICorner", frame).CornerRadius = UDim.new(1, 0)
			end

			tbl12.Interface.crosshairGui = c6r6_crosshair
		end

		local function func30()
			while tbl12.Misc.hitsound do
				for _, v1 in ipairs((func2())) do
					local v2 = tbl12.Misc.lastHealth[v1.char]

					if v2 and v2 > v1.hum.Health then
						local sound = Instance.new("Sound", CoreGui)
						sound.SoundId = tbl12.Misc.hitsoundId
						sound.Volume = tbl12.Misc.hitsoundVolume
						sound.PlayOnRemove = true
						sound:Destroy()
					end

					tbl12.Misc.lastHealth[v1.char] = v1.hum.Health
				end
				task.wait(0.05)
			end
			tbl12.Misc.lastHealth = {}
		end

		local function func31()
			while tbl12.Misc.fpsBoost do
				pcall(function()
					for _, descendant in ipairs(Workspace:GetDescendants()) do
						if not descendant:IsA("ParticleEmitter") then
							if not descendant:IsA("Trail") then
								if not descendant:IsA("Smoke") then
									if not descendant:IsA("Fire") then
										if not descendant:IsA("Sparkles") then
											continue
										end
									end
								end
							end
						end
						descendant.Enabled = false
					end
				end)
				task.wait(2)
			end
		end

		local function func32()
			while tbl12.Misc.chatSpam do
				pcall(function()
					local DefaultChatSystemChatEvents = ReplicatedStorage:FindFirstChild(
						"DefaultChatSystemChatEvents"
					)
					if DefaultChatSystemChatEvents then
						local SayMessageRequest = DefaultChatSystemChatEvents:FindFirstChild(
							"SayMessageRequest"
						)
						if SayMessageRequest then
							SayMessageRequest:FireServer(tbl12.Misc.chatMessage, "All")
						end
					end
				end)
				task.wait(tbl12.Misc.chatRate)
			end
		end

		local function func33()
			while tbl12.Interface.watermark do
				if tbl12.Interface.watermarkGui then
					local v1 = os.clock()
					if v1 - tbl12.Interface.lastUpdate > 0.5 then
						tbl12.Interface.lastUpdate = v1
						local v2 = math.floor(
							1 / math.max(RunService.RenderStepped:Wait() + 0.001, 0.001)
						)
						tbl12.Interface.fpsLabel.Text = "FPS: " .. v2
						local v3 = LocalPlayer:GetNetworkPing() * 1000
						tbl12.Interface.pingLabel.Text = "Ping: " .. math.floor(v3) .. "ms"
					else
						task.wait(0.5)
					end
				else
					task.wait(0.1)
				end
			end
		end

		local function func34(arg1)
			local c6r6_esp = Instance.new("BillboardGui")
			c6r6_esp.Name = "c6r6_esp"
			c6r6_esp.Size = UDim2.fromOffset(1, 1)
			c6r6_esp.StudsOffset = Vector3.new(0, 0, 0)
			c6r6_esp.AlwaysOnTop = true
			c6r6_esp.Adornee = arg1.hrp
			c6r6_esp.Parent = CoreGui
			c6r6_esp.LightInfluence = 0
			local box = Instance.new("Frame", c6r6_esp)
			box.Name = "Box"
			box.BackgroundTransparency = 1
			box.BorderSizePixel = 0
			box.AnchorPoint = Vector2.new(0.5, 0.5)
			box.Position = UDim2.fromScale(0.5, 0.5)
			box.Size = UDim2.new(1, 0, 1, 0)
			local uiStroke = Instance.new("UIStroke", box)
			uiStroke.Color = tbl12.ESP.boxColor
			uiStroke.Thickness = 1
			local fill = Instance.new("Frame", box)
			fill.Name = "Fill"
			fill.Size = UDim2.fromScale(1, 1)
			fill.BackgroundColor3 = tbl12.ESP.filledColor
			fill.BackgroundTransparency = 0.6
			fill.BorderSizePixel = 0
			fill.Visible = false
			local tbl = {}
			local tbl1 = {
				Name = "CornerTL",
				Anchor = Vector2.new(0, 0),
				Pos = UDim2.new(0, 0, 0, 0)
			}
			local tbl2 = {
				Name = "CornerTR",
				Anchor = Vector2.new(1, 0),
				Pos = UDim2.new(1, 0, 0, 0)
			}
			local tbl3 = {
				Name = "CornerBL",
				Anchor = Vector2.new(0, 1),
				Pos = UDim2.new(0, 0, 1, 0)
			}
			local tbl4 = {
				Name = "CornerBR",
				Anchor = Vector2.new(1, 1),
				Pos = UDim2.new(1, 0, 1, 0)
			}

			for _, v1 in ipairs({tbl1, tbl2, tbl3, tbl4}) do
				local frame = Instance.new("Frame", box)
				frame.Name = v1.Name
				frame.AnchorPoint = v1.Anchor
				frame.Position = v1.Pos
				frame.Size = UDim2.fromOffset(6, 2)
				frame.BackgroundColor3 = tbl12.ESP.boxColor
				frame.BorderSizePixel = 0
				frame.Visible = false
				table.insert(tbl, frame)
			end

			local name = Instance.new("TextLabel", c6r6_esp)
			name.Name = "Name"
			name.BackgroundTransparency = 1
			name.Size = UDim2.new(1, 0, 0, 14)
			name.Position = UDim2.new(0, 0, 0, -18)
			name.Font = Enum.Font.GothamBold
			name.TextSize = 11
			name.TextColor3 = tbl12.ESP.nameColor
			name.TextStrokeTransparency = 0
			name.Text = arg1.plr.Name
			local healthBarOuter = Instance.new("Frame", c6r6_esp)
			healthBarOuter.Name = "HealthBarOuter"
			healthBarOuter.Size = UDim2.new(0, 3, 1, 0)
			healthBarOuter.Position = UDim2.new(0, -6, 0, 0)
			healthBarOuter.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
			healthBarOuter.BorderSizePixel = 0
			local healthBar = Instance.new("Frame", healthBarOuter)
			healthBar.Name = "HealthBar"
			healthBar.Size = UDim2.new(1, 0, 1, 0)
			healthBar.AnchorPoint = Vector2.new(0, 1)
			healthBar.Position = UDim2.new(0, 0, 1, 0)
			healthBar.BackgroundColor3 = Color3.fromRGB(80, 255, 80)
			healthBar.BorderSizePixel = 0
			local hp = Instance.new("TextLabel", c6r6_esp)
			hp.Name = "HP"
			hp.BackgroundTransparency = 1
			hp.Size = UDim2.new(1, 0, 0, 12)
			hp.Position = UDim2.new(0, 0, 1, 2)
			hp.Font = Enum.Font.Gotham
			hp.TextSize = 10
			hp.TextColor3 = Color3.fromRGB(255, 120, 120)
			hp.TextStrokeTransparency = 0
			local dist = Instance.new("TextLabel", c6r6_esp)
			dist.Name = "Dist"
			dist.BackgroundTransparency = 1
			dist.Size = UDim2.new(1, 0, 0, 12)
			dist.Position = UDim2.new(0, 0, 1, 16)
			dist.Font = Enum.Font.Gotham
			dist.TextSize = 10
			dist.TextColor3 = Color3.fromRGB(200, 200, 200)
			dist.TextStrokeTransparency = 0
			local weapon = Instance.new("TextLabel", c6r6_esp)
			weapon.Name = "Weapon"
			weapon.BackgroundTransparency = 1
			weapon.Size = UDim2.new(1, 0, 0, 12)
			weapon.Position = UDim2.new(0, 0, 1, 30)
			weapon.Font = Enum.Font.Gotham
			weapon.TextSize = 10
			weapon.TextColor3 = Color3.fromRGB(200, 200, 255)
			weapon.TextStrokeTransparency = 0
			local headDot = Instance.new("Frame", c6r6_esp)
			headDot.Name = "HeadDot"
			headDot.Size = UDim2.fromOffset(6, 6)
			headDot.AnchorPoint = Vector2.new(0.5, 0.5)
			headDot.Position = UDim2.new(0.5, 0, 0, 0)
			headDot.BackgroundColor3 = tbl12.ESP.boxColor
			headDot.BorderSizePixel = 0
			headDot.Visible = false
			local frame1 = Instance.new("Frame")
			frame1.Name = "c6r6_tracer_" .. arg1.plr.Name
			frame1.AnchorPoint = Vector2.new(0.5, 0.5)
			frame1.BorderSizePixel = 0
			frame1.BackgroundColor3 = tbl12.ESP.tracerColor
			frame1.Parent = CoreGui
			frame1.Visible = false
			local highlightRef
			local tbl5, num, frame2

			if tbl12.ESP.chams then
				local highlight = Instance.new("Highlight", arg1.char)
				highlightRef = highlight
				highlight.FillColor = tbl12.ESP.chamsFill
				highlight.FillTransparency = tbl12.ESP.chamsTransparency
				highlight.OutlineColor = tbl12.ESP.chamsOutline
				highlight.OutlineTransparency = 0
				local AlwaysOnTop

				if tbl12.ESP.chamsMaterial == "AlwaysOnTop" then
					AlwaysOnTop = Enum.HighlightDepthMode.AlwaysOnTop
					if AlwaysOnTop then
						highlight.DepthMode = AlwaysOnTop
						tbl5 = {}

						if tbl12.ESP.skeleton then
							num = 1
							repeat
								frame2 = Instance.new("Frame")
								frame2.AnchorPoint = Vector2.new(0.5, 0.5)
								frame2.BorderSizePixel = 0
								frame2.BackgroundColor3 = tbl12.ESP.skeletonColor
								frame2.Parent = CoreGui
								frame2.Visible = false
								table.insert(tbl5, frame2)
								num = num + 1
							until not (num <= 15)
						end

						tbl12.ESP.objs[arg1.char] = {
							gui = c6r6_esp,
							tracer = frame1,
							hl = highlightRef,
							corners = tbl,
							skeletonFrames = tbl5,
							head = arg1.head,
							hrp = arg1.hrp,
							plr = arg1.plr,
							last = os.clock()
						}

						return
					end
				end

				AlwaysOnTop = Enum.HighlightDepthMode.Occluded
				highlight.DepthMode = AlwaysOnTop
			end

			tbl5 = {}

			if tbl12.ESP.skeleton then
				num = 1
				repeat
					frame2 = Instance.new("Frame")
					frame2.AnchorPoint = Vector2.new(0.5, 0.5)
					frame2.BorderSizePixel = 0
					frame2.BackgroundColor3 = tbl12.ESP.skeletonColor
					frame2.Parent = CoreGui
					frame2.Visible = false
					table.insert(tbl5, frame2)
					num = num + 1
				until not (num <= 15)
			end

			tbl12.ESP.objs[arg1.char] = {
				gui = c6r6_esp,
				tracer = frame1,
				hl = highlightRef,
				corners = tbl,
				skeletonFrames = tbl5,
				head = arg1.head,
				hrp = arg1.hrp,
				plr = arg1.plr,
				last = os.clock()
			}
		end

		local function func35(arg1)
			local v1 = tbl12.ESP.objs[arg1]

			if not v1 then
				return
			end

			if v1.gui then
				if v1.gui.Parent then
					v1.gui:Destroy()
				end
			end

			if v1.tracer then
				if v1.tracer.Parent then
					v1.tracer:Destroy()
				end
			end

			if v1.hl then
				if v1.hl.Parent then
					v1.hl:Destroy()
				end
			end

			if v1.skeletonFrames then
				for _, skeletonFrame in ipairs(v1.skeletonFrames) do
					if skeletonFrame.Parent then
						skeletonFrame:Destroy()
					end
				end
			end

			tbl12.ESP.objs[arg1] = nil
		end

		local function func36(arg1, arg2)
			if not arg1.skeletonFrames or #arg1.skeletonFrames == 0 then
				return
			end

			local num = 1

			for _, v1 in
				ipairs(
					{
						{"Head", "UpperTorso"},
						{"UpperTorso", "LowerTorso"},
						{"LowerTorso", "LeftUpperLeg"},
						{"LeftUpperLeg", "LeftLowerLeg"},
						{"LeftLowerLeg", "LeftFoot"},
						{"LowerTorso", "RightUpperLeg"},
						{"RightUpperLeg", "RightLowerLeg"},
						{"RightLowerLeg", "RightFoot"},
						{"UpperTorso", "LeftUpperArm"},
						{"LeftUpperArm", "LeftLowerArm"},
						{"LeftLowerArm", "LeftHand"},
						{"UpperTorso", "RightUpperArm"},
						{"RightUpperArm", "RightLowerArm"},
						{"RightLowerArm", "RightHand"}
					}
				)
			do
				if num > #arg1.skeletonFrames then
					break
				end

				local v2 = arg2.char:FindFirstChild(v1[1])
				local v3 = arg2.char:FindFirstChild(v1[2])

				if v2 and v3 then
					if v2:IsA("BasePart") then
						if v3:IsA("BasePart") then
							local v4, v5 = CurrentCamera:WorldToViewportPoint(v2.Position)
							local vector2, v6, v7, v8, vector21, v9, v10

							if v5 then
								if not (v4.Z <= 0) then
									vector2 = Vector2.new(v4.X, v4.Y)
									v6, v7 = CurrentCamera:WorldToViewportPoint(v3.Position)
									v8 = v6

									if v7 then
										if not (v8.Z <= 0) then
											vector21 = Vector2.new(v8.X, v8.Y)

											if vector2 and vector21 then
												v9 = arg1.skeletonFrames[num]
												v10 = vector21 - vector2
												v9.Position = UDim2.fromOffset(
													(vector2.X + vector21.X) / 2,
													(vector2.Y + vector21.Y) / 2
												)
												v9.Size = UDim2.fromOffset(v10.Magnitude, 1)
												v9.Rotation = math.deg(math.atan2(v10.Y, v10.X))
												v9.BackgroundColor3 = tbl12.ESP.skeletonColor
												v9.Visible = true
												num = num + 1
											end

											continue
										end
									end

									vector21 = nil

									if vector2 and vector21 then
										v9 = arg1.skeletonFrames[num]
										v10 = vector21 - vector2
										v9.Position = UDim2.fromOffset(
											(vector2.X + vector21.X) / 2,
											(vector2.Y + vector21.Y) / 2
										)
										v9.Size = UDim2.fromOffset(v10.Magnitude, 1)
										v9.Rotation = math.deg(math.atan2(v10.Y, v10.X))
										v9.BackgroundColor3 = tbl12.ESP.skeletonColor
										v9.Visible = true
										num = num + 1
									end

									continue
								end
							end

							vector2 = nil
							v6, v7 = CurrentCamera:WorldToViewportPoint(v3.Position)
							v8 = v6

							if v7 then
								if not (v8.Z <= 0) then
									vector21 = Vector2.new(v8.X, v8.Y)

									if vector2 and vector21 then
										v9 = arg1.skeletonFrames[num]
										v10 = vector21 - vector2
										v9.Position = UDim2.fromOffset(
											(vector2.X + vector21.X) / 2,
											(vector2.Y + vector21.Y) / 2
										)
										v9.Size = UDim2.fromOffset(v10.Magnitude, 1)
										v9.Rotation = math.deg(math.atan2(v10.Y, v10.X))
										v9.BackgroundColor3 = tbl12.ESP.skeletonColor
										v9.Visible = true
										num = num + 1
									end

									continue
								end
							end

							vector21 = nil

							if vector2 and vector21 then
								v9 = arg1.skeletonFrames[num]
								v10 = vector21 - vector2
								v9.Position = UDim2.fromOffset(
									(vector2.X + vector21.X) / 2,
									(vector2.Y + vector21.Y) / 2
								)
								v9.Size = UDim2.fromOffset(v10.Magnitude, 1)
								v9.Rotation = math.deg(math.atan2(v10.Y, v10.X))
								v9.BackgroundColor3 = tbl12.ESP.skeletonColor
								v9.Visible = true
								num = num + 1
							end
						end
					end
				end
			end

			local v11 = #arg1.skeletonFrames
			local num1 = tonumber(num)
			local num2 = tonumber(v11)

			if num1 <= num2 then
				repeat
					arg1.skeletonFrames[num1].Visible = false
					num1 = num1 + 1
				until not (num1 <= num2)
			end
		end

		local function func37()
			while tbl12.ESP.on do
				local tbl = {}

				for _, v1 in ipairs((func2())) do
					tbl[v1.char] = true
					local Magnitude = (v1.hrp.Position - CurrentCamera.CFrame.Position).Magnitude

					if not (Magnitude > tbl12.ESP.maxDist) then
						if v1.hrp.Parent then
							if not tbl12.ESP.objs[v1.char] then
								func34(v1)
							end

							local v2 = tbl12.ESP.objs[v1.char]

							if v2 and v2.gui then
								if v2.gui.Parent then
									v2.gui.Enabled = true
									v2.gui.Adornee = v1.hrp
									local Position, v3, v4, v5, vector2, v6, v7, v8, v9, vector21,
										v10, v11, v12, Tool, HealthBar, UIStroke, v13, v14, v15,
										vector22, vector23, vector22Ref, v16, v17, v18, vector24,
										v19

									if v1.head then
										Position = v1.head.Position
										if Position then
											v3, v4 = CurrentCamera:WorldToViewportPoint(Position)
											v5 = v3

											if v4 then
												if not (v5.Z <= 0) then
													vector2 = Vector2.new(v5.X, v5.Y)
													v6 = v1.hrp.Position - Vector3.new(0, 2.5, 0)
													v7, v8 = CurrentCamera:WorldToViewportPoint(v6)
													v9 = v7

													if v8 then
														if not (v9.Z <= 0) then
															vector21 = Vector2.new(v9.X, v9.Y)

															if vector2 and vector21 then
																v10 = math.abs(vector21.Y - vector2.Y)
																v11 = v10 * 0.5

																if v10 < 4 then
																	v10 = 4
																end

																v2.gui.Size = UDim2.fromOffset(v11, v10)
																v2.gui.StudsOffset = Vector3.new(0, 0, 0)
															end

															v12 = math.clamp(v1.hum.Health / v1.hum.MaxHealth, 0, 1)

															for _, child in ipairs(v2.gui:GetChildren()) do
																if child.Name == "Name" then
																	child.Text = v1.plr.Name
																	child.TextColor3 = tbl12.ESP.nameColor
																	child.Visible = tbl12.ESP.name
																elseif child.Name == "HP" then
																	child.Text = "HP: " .. math.floor(v1.hum.Health)
																	child.Visible = tbl12.ESP.health
																elseif child.Name == "Dist" then
																	child.Text = math.floor(Magnitude) .. "m"
																	child.Visible = tbl12.ESP.dist
																elseif child.Name == "Weapon" then
																	Tool = v1.char:FindFirstChildOfClass("Tool")
																	if Tool then
																		child.Text = Tool.Name
																		child.Visible = tbl12.ESP.weapon
																	else
																		child.Visible = false
																	end
																elseif child.Name == "HeadDot" then
																	child.Visible = tbl12.ESP.headDot
																	child.BackgroundColor3 = tbl12.ESP.boxColor
																elseif child.Name == "HealthBarOuter" then
																	child.Visible = tbl12.ESP.healthBar
																	HealthBar = child:FindFirstChild("HealthBar")

																	if HealthBar then
																		HealthBar.Size = UDim2.new(1, 0, v12, 0)
																	end
																elseif child.Name == "Box" then
																	child.Visible =
																		tbl12.ESP.box and tbl12.ESP.boxStyle == "Full"
																	UIStroke = child:FindFirstChildOfClass("UIStroke")

																	if UIStroke then
																		UIStroke.Color = tbl12.ESP.boxColor
																	end

																	for _, child1 in ipairs(child:GetChildren()) do
																		if child1.Name == "Fill" then
																			child1.Visible = tbl12.ESP.fillBox
																			child1.BackgroundColor3 = tbl12.ESP.filledColor
																		elseif child1.Name:sub(1, 6) == "Corner" then
																			child1.Visible =
																				tbl12.ESP.box and tbl12.ESP.boxStyle == "Corner"
																			child1.BackgroundColor3 = tbl12.ESP.boxColor

																			if child1.Name ~= "CornerTL" then
																				if child1.Name ~= "CornerTR" then
																					child1.Size = UDim2.fromOffset(2, 6)
																					continue
																				end
																			end

																			child1.Size = UDim2.fromOffset(6, 2)
																		end
																	end
																end
															end

															if v2.tracer then
																if v2.tracer.Parent then
																	v13,
																	v14 = CurrentCamera:WorldToViewportPoint(v1.hrp.Position)
																	v15 = v13

																	if v14 then
																		if not (v15.Z <= 0) then
																			vector22 = Vector2.new(v15.X, v15.Y)

																			if vector22 and tbl12.ESP.tracer then
																				if tbl12.ESP.tracerOrigin == "Bottom" then
																					vector23 = Vector2.new(
																						CurrentCamera.ViewportSize.X / 2,
																						CurrentCamera.ViewportSize.Y
																					)
																				elseif tbl12.ESP.tracerOrigin == "Center" then
																					vector23 = Vector2.new(
																						CurrentCamera.ViewportSize.X / 2,
																						CurrentCamera.ViewportSize.Y / 2
																					)
																				else
																					vector23 = Vector2.new(CurrentCamera.ViewportSize.X / 2, 0)
																				end

																				vector22Ref = vector22

																				if tbl12.ESP.tracerTarget == "Head" then
																					if v1.head then
																						v16,
																						v17 = CurrentCamera:WorldToViewportPoint(v1.head.Position)
																						v18 = v16

																						if v17 then
																							if not (v18.Z <= 0) then
																								vector24 = Vector2.new(v18.X, v18.Y)

																								if vector24 then
																									vector22Ref = vector24
																								end

																								v19 = vector22Ref - vector23
																								v2.tracer.Position = UDim2.fromOffset(
																									(vector23.X + vector22Ref.X) / 2,
																									(vector23.Y + vector22Ref.Y) / 2
																								)
																								v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																								v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																								v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																								v2.tracer.Visible = true

																								if tbl12.ESP.skeleton then
																									func36(v2, v1)
																								end

																								continue
																							end
																						end

																						vector24 = nil

																						if vector24 then
																							vector22Ref = vector24
																						end
																					end
																				end

																				v19 = vector22Ref - vector23
																				v2.tracer.Position = UDim2.fromOffset(
																					(vector23.X + vector22Ref.X) / 2,
																					(vector23.Y + vector22Ref.Y) / 2
																				)
																				v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																				v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																				v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																				v2.tracer.Visible = true
																			else
																				v2.tracer.Visible = false
																			end

																			if tbl12.ESP.skeleton then
																				func36(v2, v1)
																			end

																			continue
																		end
																	end

																	vector22 = nil

																	if vector22 and tbl12.ESP.tracer then
																		if tbl12.ESP.tracerOrigin == "Bottom" then
																			vector23 = Vector2.new(
																				CurrentCamera.ViewportSize.X / 2,
																				CurrentCamera.ViewportSize.Y
																			)
																		elseif tbl12.ESP.tracerOrigin == "Center" then
																			vector23 = Vector2.new(
																				CurrentCamera.ViewportSize.X / 2,
																				CurrentCamera.ViewportSize.Y / 2
																			)
																		else
																			vector23 = Vector2.new(CurrentCamera.ViewportSize.X / 2, 0)
																		end

																		vector22Ref = vector22

																		if tbl12.ESP.tracerTarget == "Head" then
																			if v1.head then
																				v16,
																				v17 = CurrentCamera:WorldToViewportPoint(v1.head.Position)
																				v18 = v16

																				if v17 then
																					if not (v18.Z <= 0) then
																						vector24 = Vector2.new(v18.X, v18.Y)

																						if vector24 then
																							vector22Ref = vector24
																						end

																						v19 = vector22Ref - vector23
																						v2.tracer.Position = UDim2.fromOffset(
																							(vector23.X + vector22Ref.X) / 2,
																							(vector23.Y + vector22Ref.Y) / 2
																						)
																						v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																						v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																						v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																						v2.tracer.Visible = true

																						if tbl12.ESP.skeleton then
																							func36(v2, v1)
																						end

																						continue
																					end
																				end

																				vector24 = nil

																				if vector24 then
																					vector22Ref = vector24
																				end
																			end
																		end

																		v19 = vector22Ref - vector23
																		v2.tracer.Position = UDim2.fromOffset(
																			(vector23.X + vector22Ref.X) / 2,
																			(vector23.Y + vector22Ref.Y) / 2
																		)
																		v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																		v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																		v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																		v2.tracer.Visible = true
																	else
																		v2.tracer.Visible = false
																	end
																end
															end

															if tbl12.ESP.skeleton then
																func36(v2, v1)
															end

															continue
														end
													end

													vector21 = nil

													if vector2 and vector21 then
														v10 = math.abs(vector21.Y - vector2.Y)
														v11 = v10 * 0.5

														if v10 < 4 then
															v10 = 4
														end

														v2.gui.Size = UDim2.fromOffset(v11, v10)
														v2.gui.StudsOffset = Vector3.new(0, 0, 0)
													end

													v12 = math.clamp(v1.hum.Health / v1.hum.MaxHealth, 0, 1)

													for _, child2 in ipairs(v2.gui:GetChildren()) do
														if child2.Name == "Name" then
															child2.Text = v1.plr.Name
															child2.TextColor3 = tbl12.ESP.nameColor
															child2.Visible = tbl12.ESP.name
														elseif child2.Name == "HP" then
															child2.Text = "HP: " .. math.floor(v1.hum.Health)
															child2.Visible = tbl12.ESP.health
														elseif child2.Name == "Dist" then
															child2.Text = math.floor(Magnitude) .. "m"
															child2.Visible = tbl12.ESP.dist
														elseif child2.Name == "Weapon" then
															Tool = v1.char:FindFirstChildOfClass("Tool")
															if Tool then
																child2.Text = Tool.Name
																child2.Visible = tbl12.ESP.weapon
															else
																child2.Visible = false
															end
														elseif child2.Name == "HeadDot" then
															child2.Visible = tbl12.ESP.headDot
															child2.BackgroundColor3 = tbl12.ESP.boxColor
														elseif child2.Name == "HealthBarOuter" then
															child2.Visible = tbl12.ESP.healthBar
															HealthBar = child2:FindFirstChild("HealthBar")

															if HealthBar then
																HealthBar.Size = UDim2.new(1, 0, v12, 0)
															end
														elseif child2.Name == "Box" then
															child2.Visible =
																tbl12.ESP.box and tbl12.ESP.boxStyle == "Full"
															UIStroke = child2:FindFirstChildOfClass("UIStroke")

															if UIStroke then
																UIStroke.Color = tbl12.ESP.boxColor
															end

															for _, child3 in ipairs(child2:GetChildren()) do
																if child3.Name == "Fill" then
																	child3.Visible = tbl12.ESP.fillBox
																	child3.BackgroundColor3 = tbl12.ESP.filledColor
																elseif child3.Name:sub(1, 6) == "Corner" then
																	child3.Visible =
																		tbl12.ESP.box and tbl12.ESP.boxStyle == "Corner"
																	child3.BackgroundColor3 = tbl12.ESP.boxColor

																	if child3.Name ~= "CornerTL" then
																		if child3.Name ~= "CornerTR" then
																			child3.Size = UDim2.fromOffset(2, 6)
																			continue
																		end
																	end

																	child3.Size = UDim2.fromOffset(6, 2)
																end
															end
														end
													end

													if v2.tracer then
														if v2.tracer.Parent then
															v13,
															v14 = CurrentCamera:WorldToViewportPoint(v1.hrp.Position)
															v15 = v13

															if v14 then
																if not (v15.Z <= 0) then
																	vector22 = Vector2.new(v15.X, v15.Y)

																	if vector22 and tbl12.ESP.tracer then
																		if tbl12.ESP.tracerOrigin == "Bottom" then
																			vector23 = Vector2.new(
																				CurrentCamera.ViewportSize.X / 2,
																				CurrentCamera.ViewportSize.Y
																			)
																		elseif tbl12.ESP.tracerOrigin == "Center" then
																			vector23 = Vector2.new(
																				CurrentCamera.ViewportSize.X / 2,
																				CurrentCamera.ViewportSize.Y / 2
																			)
																		else
																			vector23 = Vector2.new(CurrentCamera.ViewportSize.X / 2, 0)
																		end

																		vector22Ref = vector22

																		if tbl12.ESP.tracerTarget == "Head" then
																			if v1.head then
																				v16,
																				v17 = CurrentCamera:WorldToViewportPoint(v1.head.Position)
																				v18 = v16

																				if v17 then
																					if not (v18.Z <= 0) then
																						vector24 = Vector2.new(v18.X, v18.Y)

																						if vector24 then
																							vector22Ref = vector24
																						end

																						v19 = vector22Ref - vector23
																						v2.tracer.Position = UDim2.fromOffset(
																							(vector23.X + vector22Ref.X) / 2,
																							(vector23.Y + vector22Ref.Y) / 2
																						)
																						v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																						v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																						v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																						v2.tracer.Visible = true

																						if tbl12.ESP.skeleton then
																							func36(v2, v1)
																						end

																						continue
																					end
																				end

																				vector24 = nil

																				if vector24 then
																					vector22Ref = vector24
																				end
																			end
																		end

																		v19 = vector22Ref - vector23
																		v2.tracer.Position = UDim2.fromOffset(
																			(vector23.X + vector22Ref.X) / 2,
																			(vector23.Y + vector22Ref.Y) / 2
																		)
																		v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																		v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																		v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																		v2.tracer.Visible = true
																	else
																		v2.tracer.Visible = false
																	end

																	if tbl12.ESP.skeleton then
																		func36(v2, v1)
																	end

																	continue
																end
															end

															vector22 = nil

															if vector22 and tbl12.ESP.tracer then
																if tbl12.ESP.tracerOrigin == "Bottom" then
																	vector23 = Vector2.new(
																		CurrentCamera.ViewportSize.X / 2,
																		CurrentCamera.ViewportSize.Y
																	)
																elseif tbl12.ESP.tracerOrigin == "Center" then
																	vector23 = Vector2.new(
																		CurrentCamera.ViewportSize.X / 2,
																		CurrentCamera.ViewportSize.Y / 2
																	)
																else
																	vector23 = Vector2.new(CurrentCamera.ViewportSize.X / 2, 0)
																end

																vector22Ref = vector22

																if tbl12.ESP.tracerTarget == "Head" then
																	if v1.head then
																		v16,
																		v17 = CurrentCamera:WorldToViewportPoint(v1.head.Position)
																		v18 = v16

																		if v17 then
																			if not (v18.Z <= 0) then
																				vector24 = Vector2.new(v18.X, v18.Y)

																				if vector24 then
																					vector22Ref = vector24
																				end

																				v19 = vector22Ref - vector23
																				v2.tracer.Position = UDim2.fromOffset(
																					(vector23.X + vector22Ref.X) / 2,
																					(vector23.Y + vector22Ref.Y) / 2
																				)
																				v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																				v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																				v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																				v2.tracer.Visible = true

																				if tbl12.ESP.skeleton then
																					func36(v2, v1)
																				end

																				continue
																			end
																		end

																		vector24 = nil

																		if vector24 then
																			vector22Ref = vector24
																		end
																	end
																end

																v19 = vector22Ref - vector23
																v2.tracer.Position = UDim2.fromOffset(
																	(vector23.X + vector22Ref.X) / 2,
																	(vector23.Y + vector22Ref.Y) / 2
																)
																v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																v2.tracer.Visible = true
															else
																v2.tracer.Visible = false
															end
														end
													end

													if tbl12.ESP.skeleton then
														func36(v2, v1)
													end

													continue
												end
											end

											vector2 = nil
											v6 = v1.hrp.Position - Vector3.new(0, 2.5, 0)
											v7, v8 = CurrentCamera:WorldToViewportPoint(v6)
											v9 = v7

											if v8 then
												if not (v9.Z <= 0) then
													vector21 = Vector2.new(v9.X, v9.Y)

													if vector2 and vector21 then
														v10 = math.abs(vector21.Y - vector2.Y)
														v11 = v10 * 0.5

														if v10 < 4 then
															v10 = 4
														end

														v2.gui.Size = UDim2.fromOffset(v11, v10)
														v2.gui.StudsOffset = Vector3.new(0, 0, 0)
													end

													v12 = math.clamp(v1.hum.Health / v1.hum.MaxHealth, 0, 1)

													for _, child4 in ipairs(v2.gui:GetChildren()) do
														if child4.Name == "Name" then
															child4.Text = v1.plr.Name
															child4.TextColor3 = tbl12.ESP.nameColor
															child4.Visible = tbl12.ESP.name
														elseif child4.Name == "HP" then
															child4.Text = "HP: " .. math.floor(v1.hum.Health)
															child4.Visible = tbl12.ESP.health
														elseif child4.Name == "Dist" then
															child4.Text = math.floor(Magnitude) .. "m"
															child4.Visible = tbl12.ESP.dist
														elseif child4.Name == "Weapon" then
															Tool = v1.char:FindFirstChildOfClass("Tool")
															if Tool then
																child4.Text = Tool.Name
																child4.Visible = tbl12.ESP.weapon
															else
																child4.Visible = false
															end
														elseif child4.Name == "HeadDot" then
															child4.Visible = tbl12.ESP.headDot
															child4.BackgroundColor3 = tbl12.ESP.boxColor
														elseif child4.Name == "HealthBarOuter" then
															child4.Visible = tbl12.ESP.healthBar
															HealthBar = child4:FindFirstChild("HealthBar")

															if HealthBar then
																HealthBar.Size = UDim2.new(1, 0, v12, 0)
															end
														elseif child4.Name == "Box" then
															child4.Visible =
																tbl12.ESP.box and tbl12.ESP.boxStyle == "Full"
															UIStroke = child4:FindFirstChildOfClass("UIStroke")

															if UIStroke then
																UIStroke.Color = tbl12.ESP.boxColor
															end

															for _, child5 in ipairs(child4:GetChildren()) do
																if child5.Name == "Fill" then
																	child5.Visible = tbl12.ESP.fillBox
																	child5.BackgroundColor3 = tbl12.ESP.filledColor
																elseif child5.Name:sub(1, 6) == "Corner" then
																	child5.Visible =
																		tbl12.ESP.box and tbl12.ESP.boxStyle == "Corner"
																	child5.BackgroundColor3 = tbl12.ESP.boxColor

																	if child5.Name ~= "CornerTL" then
																		if child5.Name ~= "CornerTR" then
																			child5.Size = UDim2.fromOffset(2, 6)
																			continue
																		end
																	end

																	child5.Size = UDim2.fromOffset(6, 2)
																end
															end
														end
													end

													if v2.tracer then
														if v2.tracer.Parent then
															v13,
															v14 = CurrentCamera:WorldToViewportPoint(v1.hrp.Position)
															v15 = v13

															if v14 then
																if not (v15.Z <= 0) then
																	vector22 = Vector2.new(v15.X, v15.Y)

																	if vector22 and tbl12.ESP.tracer then
																		if tbl12.ESP.tracerOrigin == "Bottom" then
																			vector23 = Vector2.new(
																				CurrentCamera.ViewportSize.X / 2,
																				CurrentCamera.ViewportSize.Y
																			)
																		elseif tbl12.ESP.tracerOrigin == "Center" then
																			vector23 = Vector2.new(
																				CurrentCamera.ViewportSize.X / 2,
																				CurrentCamera.ViewportSize.Y / 2
																			)
																		else
																			vector23 = Vector2.new(CurrentCamera.ViewportSize.X / 2, 0)
																		end

																		vector22Ref = vector22

																		if tbl12.ESP.tracerTarget == "Head" then
																			if v1.head then
																				v16,
																				v17 = CurrentCamera:WorldToViewportPoint(v1.head.Position)
																				v18 = v16

																				if v17 then
																					if not (v18.Z <= 0) then
																						vector24 = Vector2.new(v18.X, v18.Y)

																						if vector24 then
																							vector22Ref = vector24
																						end

																						v19 = vector22Ref - vector23
																						v2.tracer.Position = UDim2.fromOffset(
																							(vector23.X + vector22Ref.X) / 2,
																							(vector23.Y + vector22Ref.Y) / 2
																						)
																						v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																						v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																						v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																						v2.tracer.Visible = true

																						if tbl12.ESP.skeleton then
																							func36(v2, v1)
																						end

																						continue
																					end
																				end

																				vector24 = nil

																				if vector24 then
																					vector22Ref = vector24
																				end
																			end
																		end

																		v19 = vector22Ref - vector23
																		v2.tracer.Position = UDim2.fromOffset(
																			(vector23.X + vector22Ref.X) / 2,
																			(vector23.Y + vector22Ref.Y) / 2
																		)
																		v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																		v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																		v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																		v2.tracer.Visible = true
																	else
																		v2.tracer.Visible = false
																	end

																	if tbl12.ESP.skeleton then
																		func36(v2, v1)
																	end

																	continue
																end
															end

															vector22 = nil

															if vector22 and tbl12.ESP.tracer then
																if tbl12.ESP.tracerOrigin == "Bottom" then
																	vector23 = Vector2.new(
																		CurrentCamera.ViewportSize.X / 2,
																		CurrentCamera.ViewportSize.Y
																	)
																elseif tbl12.ESP.tracerOrigin == "Center" then
																	vector23 = Vector2.new(
																		CurrentCamera.ViewportSize.X / 2,
																		CurrentCamera.ViewportSize.Y / 2
																	)
																else
																	vector23 = Vector2.new(CurrentCamera.ViewportSize.X / 2, 0)
																end

																vector22Ref = vector22

																if tbl12.ESP.tracerTarget == "Head" then
																	if v1.head then
																		v16,
																		v17 = CurrentCamera:WorldToViewportPoint(v1.head.Position)
																		v18 = v16

																		if v17 then
																			if not (v18.Z <= 0) then
																				vector24 = Vector2.new(v18.X, v18.Y)

																				if vector24 then
																					vector22Ref = vector24
																				end

																				v19 = vector22Ref - vector23
																				v2.tracer.Position = UDim2.fromOffset(
																					(vector23.X + vector22Ref.X) / 2,
																					(vector23.Y + vector22Ref.Y) / 2
																				)
																				v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																				v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																				v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																				v2.tracer.Visible = true

																				if tbl12.ESP.skeleton then
																					func36(v2, v1)
																				end

																				continue
																			end
																		end

																		vector24 = nil

																		if vector24 then
																			vector22Ref = vector24
																		end
																	end
																end

																v19 = vector22Ref - vector23
																v2.tracer.Position = UDim2.fromOffset(
																	(vector23.X + vector22Ref.X) / 2,
																	(vector23.Y + vector22Ref.Y) / 2
																)
																v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																v2.tracer.Visible = true
															else
																v2.tracer.Visible = false
															end
														end
													end

													if tbl12.ESP.skeleton then
														func36(v2, v1)
													end

													continue
												end
											end

											vector21 = nil

											if vector2 and vector21 then
												v10 = math.abs(vector21.Y - vector2.Y)
												v11 = v10 * 0.5

												if v10 < 4 then
													v10 = 4
												end

												v2.gui.Size = UDim2.fromOffset(v11, v10)
												v2.gui.StudsOffset = Vector3.new(0, 0, 0)
											end

											v12 = math.clamp(v1.hum.Health / v1.hum.MaxHealth, 0, 1)

											for _, child6 in ipairs(v2.gui:GetChildren()) do
												if child6.Name == "Name" then
													child6.Text = v1.plr.Name
													child6.TextColor3 = tbl12.ESP.nameColor
													child6.Visible = tbl12.ESP.name
												elseif child6.Name == "HP" then
													child6.Text = "HP: " .. math.floor(v1.hum.Health)
													child6.Visible = tbl12.ESP.health
												elseif child6.Name == "Dist" then
													child6.Text = math.floor(Magnitude) .. "m"
													child6.Visible = tbl12.ESP.dist
												elseif child6.Name == "Weapon" then
													Tool = v1.char:FindFirstChildOfClass("Tool")
													if Tool then
														child6.Text = Tool.Name
														child6.Visible = tbl12.ESP.weapon
													else
														child6.Visible = false
													end
												elseif child6.Name == "HeadDot" then
													child6.Visible = tbl12.ESP.headDot
													child6.BackgroundColor3 = tbl12.ESP.boxColor
												elseif child6.Name == "HealthBarOuter" then
													child6.Visible = tbl12.ESP.healthBar
													HealthBar = child6:FindFirstChild("HealthBar")

													if HealthBar then
														HealthBar.Size = UDim2.new(1, 0, v12, 0)
													end
												elseif child6.Name == "Box" then
													child6.Visible =
														tbl12.ESP.box and tbl12.ESP.boxStyle == "Full"
													UIStroke = child6:FindFirstChildOfClass("UIStroke")

													if UIStroke then
														UIStroke.Color = tbl12.ESP.boxColor
													end

													for _, child7 in ipairs(child6:GetChildren()) do
														if child7.Name == "Fill" then
															child7.Visible = tbl12.ESP.fillBox
															child7.BackgroundColor3 = tbl12.ESP.filledColor
														elseif child7.Name:sub(1, 6) == "Corner" then
															child7.Visible =
																tbl12.ESP.box and tbl12.ESP.boxStyle == "Corner"
															child7.BackgroundColor3 = tbl12.ESP.boxColor

															if child7.Name ~= "CornerTL" then
																if child7.Name ~= "CornerTR" then
																	child7.Size = UDim2.fromOffset(2, 6)
																	continue
																end
															end

															child7.Size = UDim2.fromOffset(6, 2)
														end
													end
												end
											end

-- https://leakd.fr
											if v2.tracer then
												if v2.tracer.Parent then
													v13,
													v14 = CurrentCamera:WorldToViewportPoint(v1.hrp.Position)
													v15 = v13

													if v14 then
														if not (v15.Z <= 0) then
															vector22 = Vector2.new(v15.X, v15.Y)

															if vector22 and tbl12.ESP.tracer then
																if tbl12.ESP.tracerOrigin == "Bottom" then
																	vector23 = Vector2.new(
																		CurrentCamera.ViewportSize.X / 2,
																		CurrentCamera.ViewportSize.Y
																	)
																elseif tbl12.ESP.tracerOrigin == "Center" then
																	vector23 = Vector2.new(
																		CurrentCamera.ViewportSize.X / 2,
																		CurrentCamera.ViewportSize.Y / 2
																	)
																else
																	vector23 = Vector2.new(CurrentCamera.ViewportSize.X / 2, 0)
																end

																vector22Ref = vector22

																if tbl12.ESP.tracerTarget == "Head" then
																	if v1.head then
																		v16,
																		v17 = CurrentCamera:WorldToViewportPoint(v1.head.Position)
																		v18 = v16

																		if v17 then
																			if not (v18.Z <= 0) then
																				vector24 = Vector2.new(v18.X, v18.Y)

																				if vector24 then
																					vector22Ref = vector24
																				end

																				v19 = vector22Ref - vector23
																				v2.tracer.Position = UDim2.fromOffset(
																					(vector23.X + vector22Ref.X) / 2,
																					(vector23.Y + vector22Ref.Y) / 2
																				)
																				v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																				v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																				v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																				v2.tracer.Visible = true

																				if tbl12.ESP.skeleton then
																					func36(v2, v1)
																				end

																				continue
																			end
																		end

																		vector24 = nil

																		if vector24 then
																			vector22Ref = vector24
																		end
																	end
																end

																v19 = vector22Ref - vector23
																v2.tracer.Position = UDim2.fromOffset(
																	(vector23.X + vector22Ref.X) / 2,
																	(vector23.Y + vector22Ref.Y) / 2
																)
																v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																v2.tracer.Visible = true
															else
																v2.tracer.Visible = false
															end

															if tbl12.ESP.skeleton then
																func36(v2, v1)
															end

															continue
														end
													end

													vector22 = nil

													if vector22 and tbl12.ESP.tracer then
														if tbl12.ESP.tracerOrigin == "Bottom" then
															vector23 = Vector2.new(
																CurrentCamera.ViewportSize.X / 2,
																CurrentCamera.ViewportSize.Y
															)
														elseif tbl12.ESP.tracerOrigin == "Center" then
															vector23 = Vector2.new(
																CurrentCamera.ViewportSize.X / 2,
																CurrentCamera.ViewportSize.Y / 2
															)
														else
															vector23 = Vector2.new(CurrentCamera.ViewportSize.X / 2, 0)
														end

														vector22Ref = vector22

														if tbl12.ESP.tracerTarget == "Head" then
															if v1.head then
																v16,
																v17 = CurrentCamera:WorldToViewportPoint(v1.head.Position)
																v18 = v16

																if v17 then
																	if not (v18.Z <= 0) then
																		vector24 = Vector2.new(v18.X, v18.Y)

																		if vector24 then
																			vector22Ref = vector24
																		end

																		v19 = vector22Ref - vector23
																		v2.tracer.Position = UDim2.fromOffset(
																			(vector23.X + vector22Ref.X) / 2,
																			(vector23.Y + vector22Ref.Y) / 2
																		)
																		v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																		v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																		v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																		v2.tracer.Visible = true

																		if tbl12.ESP.skeleton then
																			func36(v2, v1)
																		end

																		continue
																	end
																end

																vector24 = nil

																if vector24 then
																	vector22Ref = vector24
																end
															end
														end

														v19 = vector22Ref - vector23
														v2.tracer.Position = UDim2.fromOffset(
															(vector23.X + vector22Ref.X) / 2,
															(vector23.Y + vector22Ref.Y) / 2
														)
														v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
														v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
														v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
														v2.tracer.Visible = true
													else
														v2.tracer.Visible = false
													end
												end
											end

											if tbl12.ESP.skeleton then
												func36(v2, v1)
											end

											continue
										end
									end

									Position = v1.hrp.Position + Vector3.new(0, 1.5, 0)
									v3, v4 = CurrentCamera:WorldToViewportPoint(Position)
									v5 = v3

									if v4 then
										if not (v5.Z <= 0) then
											vector2 = Vector2.new(v5.X, v5.Y)
											v6 = v1.hrp.Position - Vector3.new(0, 2.5, 0)
											v7, v8 = CurrentCamera:WorldToViewportPoint(v6)
											v9 = v7

											if v8 then
												if not (v9.Z <= 0) then
													vector21 = Vector2.new(v9.X, v9.Y)

													if vector2 and vector21 then
														v10 = math.abs(vector21.Y - vector2.Y)
														v11 = v10 * 0.5

														if v10 < 4 then
															v10 = 4
														end

														v2.gui.Size = UDim2.fromOffset(v11, v10)
														v2.gui.StudsOffset = Vector3.new(0, 0, 0)
													end

													v12 = math.clamp(v1.hum.Health / v1.hum.MaxHealth, 0, 1)

													for _, child8 in ipairs(v2.gui:GetChildren()) do
														if child8.Name == "Name" then
															child8.Text = v1.plr.Name
															child8.TextColor3 = tbl12.ESP.nameColor
															child8.Visible = tbl12.ESP.name
														elseif child8.Name == "HP" then
															child8.Text = "HP: " .. math.floor(v1.hum.Health)
															child8.Visible = tbl12.ESP.health
														elseif child8.Name == "Dist" then
															child8.Text = math.floor(Magnitude) .. "m"
															child8.Visible = tbl12.ESP.dist
														elseif child8.Name == "Weapon" then
															Tool = v1.char:FindFirstChildOfClass("Tool")
															if Tool then
																child8.Text = Tool.Name
																child8.Visible = tbl12.ESP.weapon
															else
																child8.Visible = false
															end
														elseif child8.Name == "HeadDot" then
															child8.Visible = tbl12.ESP.headDot
															child8.BackgroundColor3 = tbl12.ESP.boxColor
														elseif child8.Name == "HealthBarOuter" then
															child8.Visible = tbl12.ESP.healthBar
															HealthBar = child8:FindFirstChild("HealthBar")

															if HealthBar then
																HealthBar.Size = UDim2.new(1, 0, v12, 0)
															end
														elseif child8.Name == "Box" then
															child8.Visible =
																tbl12.ESP.box and tbl12.ESP.boxStyle == "Full"
															UIStroke = child8:FindFirstChildOfClass("UIStroke")

															if UIStroke then
																UIStroke.Color = tbl12.ESP.boxColor
															end

															for _, child9 in ipairs(child8:GetChildren()) do
																if child9.Name == "Fill" then
																	child9.Visible = tbl12.ESP.fillBox
																	child9.BackgroundColor3 = tbl12.ESP.filledColor
																elseif child9.Name:sub(1, 6) == "Corner" then
																	child9.Visible =
																		tbl12.ESP.box and tbl12.ESP.boxStyle == "Corner"
																	child9.BackgroundColor3 = tbl12.ESP.boxColor

																	if child9.Name ~= "CornerTL" then
																		if child9.Name ~= "CornerTR" then
																			child9.Size = UDim2.fromOffset(2, 6)
																			continue
																		end
																	end

																	child9.Size = UDim2.fromOffset(6, 2)
																end
															end
														end
													end

													if v2.tracer then
														if v2.tracer.Parent then
															v13,
															v14 = CurrentCamera:WorldToViewportPoint(v1.hrp.Position)
															v15 = v13

															if v14 then
																if not (v15.Z <= 0) then
																	vector22 = Vector2.new(v15.X, v15.Y)

																	if vector22 and tbl12.ESP.tracer then
																		if tbl12.ESP.tracerOrigin == "Bottom" then
																			vector23 = Vector2.new(
																				CurrentCamera.ViewportSize.X / 2,
																				CurrentCamera.ViewportSize.Y
																			)
																		elseif tbl12.ESP.tracerOrigin == "Center" then
																			vector23 = Vector2.new(
																				CurrentCamera.ViewportSize.X / 2,
																				CurrentCamera.ViewportSize.Y / 2
																			)
																		else
																			vector23 = Vector2.new(CurrentCamera.ViewportSize.X / 2, 0)
																		end

																		vector22Ref = vector22

																		if tbl12.ESP.tracerTarget == "Head" then
																			if v1.head then
																				v16,
																				v17 = CurrentCamera:WorldToViewportPoint(v1.head.Position)
																				v18 = v16

																				if v17 then
																					if not (v18.Z <= 0) then
																						vector24 = Vector2.new(v18.X, v18.Y)

																						if vector24 then
																							vector22Ref = vector24
																						end

																						v19 = vector22Ref - vector23
																						v2.tracer.Position = UDim2.fromOffset(
																							(vector23.X + vector22Ref.X) / 2,
																							(vector23.Y + vector22Ref.Y) / 2
																						)
																						v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																						v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																						v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																						v2.tracer.Visible = true

																						if tbl12.ESP.skeleton then
																							func36(v2, v1)
																						end

																						continue
																					end
																				end

																				vector24 = nil

																				if vector24 then
																					vector22Ref = vector24
																				end
																			end
																		end

																		v19 = vector22Ref - vector23
																		v2.tracer.Position = UDim2.fromOffset(
																			(vector23.X + vector22Ref.X) / 2,
																			(vector23.Y + vector22Ref.Y) / 2
																		)
																		v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																		v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																		v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																		v2.tracer.Visible = true
																	else
																		v2.tracer.Visible = false
																	end

																	if tbl12.ESP.skeleton then
																		func36(v2, v1)
																	end

																	continue
																end
															end

															vector22 = nil

															if vector22 and tbl12.ESP.tracer then
																if tbl12.ESP.tracerOrigin == "Bottom" then
																	vector23 = Vector2.new(
																		CurrentCamera.ViewportSize.X / 2,
																		CurrentCamera.ViewportSize.Y
																	)
																elseif tbl12.ESP.tracerOrigin == "Center" then
																	vector23 = Vector2.new(
																		CurrentCamera.ViewportSize.X / 2,
																		CurrentCamera.ViewportSize.Y / 2
																	)
																else
																	vector23 = Vector2.new(CurrentCamera.ViewportSize.X / 2, 0)
																end

																vector22Ref = vector22

																if tbl12.ESP.tracerTarget == "Head" then
																	if v1.head then
																		v16,
																		v17 = CurrentCamera:WorldToViewportPoint(v1.head.Position)
																		v18 = v16

																		if v17 then
																			if not (v18.Z <= 0) then
																				vector24 = Vector2.new(v18.X, v18.Y)

																				if vector24 then
																					vector22Ref = vector24
																				end

																				v19 = vector22Ref - vector23
																				v2.tracer.Position = UDim2.fromOffset(
																					(vector23.X + vector22Ref.X) / 2,
																					(vector23.Y + vector22Ref.Y) / 2
																				)
																				v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																				v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																				v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																				v2.tracer.Visible = true

																				if tbl12.ESP.skeleton then
																					func36(v2, v1)
																				end

																				continue
																			end
																		end

																		vector24 = nil

																		if vector24 then
																			vector22Ref = vector24
																		end
																	end
																end

																v19 = vector22Ref - vector23
																v2.tracer.Position = UDim2.fromOffset(
																	(vector23.X + vector22Ref.X) / 2,
																	(vector23.Y + vector22Ref.Y) / 2
																)
																v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																v2.tracer.Visible = true
															else
																v2.tracer.Visible = false
															end
														end
													end

													if tbl12.ESP.skeleton then
														func36(v2, v1)
													end

													continue
												end
											end

											vector21 = nil

											if vector2 and vector21 then
												v10 = math.abs(vector21.Y - vector2.Y)
												v11 = v10 * 0.5

												if v10 < 4 then
													v10 = 4
												end

												v2.gui.Size = UDim2.fromOffset(v11, v10)
												v2.gui.StudsOffset = Vector3.new(0, 0, 0)
											end

											v12 = math.clamp(v1.hum.Health / v1.hum.MaxHealth, 0, 1)

											for _, child10 in ipairs(v2.gui:GetChildren()) do
												if child10.Name == "Name" then
													child10.Text = v1.plr.Name
													child10.TextColor3 = tbl12.ESP.nameColor
													child10.Visible = tbl12.ESP.name
												elseif child10.Name == "HP" then
													child10.Text = "HP: " .. math.floor(v1.hum.Health)
													child10.Visible = tbl12.ESP.health
												elseif child10.Name == "Dist" then
													child10.Text = math.floor(Magnitude) .. "m"
													child10.Visible = tbl12.ESP.dist
												elseif child10.Name == "Weapon" then
													Tool = v1.char:FindFirstChildOfClass("Tool")
													if Tool then
														child10.Text = Tool.Name
														child10.Visible = tbl12.ESP.weapon
													else
														child10.Visible = false
													end
												elseif child10.Name == "HeadDot" then
													child10.Visible = tbl12.ESP.headDot
													child10.BackgroundColor3 = tbl12.ESP.boxColor
												elseif child10.Name == "HealthBarOuter" then
													child10.Visible = tbl12.ESP.healthBar
													HealthBar = child10:FindFirstChild("HealthBar")

													if HealthBar then
														HealthBar.Size = UDim2.new(1, 0, v12, 0)
													end
												elseif child10.Name == "Box" then
													child10.Visible =
														tbl12.ESP.box and tbl12.ESP.boxStyle == "Full"
													UIStroke = child10:FindFirstChildOfClass("UIStroke")

													if UIStroke then
														UIStroke.Color = tbl12.ESP.boxColor
													end

													for _, child11 in ipairs(child10:GetChildren()) do
														if child11.Name == "Fill" then
															child11.Visible = tbl12.ESP.fillBox
															child11.BackgroundColor3 = tbl12.ESP.filledColor
														elseif child11.Name:sub(1, 6) == "Corner" then
															child11.Visible =
																tbl12.ESP.box and tbl12.ESP.boxStyle == "Corner"
															child11.BackgroundColor3 = tbl12.ESP.boxColor

															if child11.Name ~= "CornerTL" then
																if child11.Name ~= "CornerTR" then
																	child11.Size = UDim2.fromOffset(2, 6)
																	continue
																end
															end

															child11.Size = UDim2.fromOffset(6, 2)
														end
													end
												end
											end

											if v2.tracer then
												if v2.tracer.Parent then
													v13,
													v14 = CurrentCamera:WorldToViewportPoint(v1.hrp.Position)
													v15 = v13

													if v14 then
														if not (v15.Z <= 0) then
															vector22 = Vector2.new(v15.X, v15.Y)

															if vector22 and tbl12.ESP.tracer then
																if tbl12.ESP.tracerOrigin == "Bottom" then
																	vector23 = Vector2.new(
																		CurrentCamera.ViewportSize.X / 2,
																		CurrentCamera.ViewportSize.Y
																	)
																elseif tbl12.ESP.tracerOrigin == "Center" then
																	vector23 = Vector2.new(
																		CurrentCamera.ViewportSize.X / 2,
																		CurrentCamera.ViewportSize.Y / 2
																	)
																else
																	vector23 = Vector2.new(CurrentCamera.ViewportSize.X / 2, 0)
																end

																vector22Ref = vector22

																if tbl12.ESP.tracerTarget == "Head" then
																	if v1.head then
																		v16,
																		v17 = CurrentCamera:WorldToViewportPoint(v1.head.Position)
																		v18 = v16

																		if v17 then
																			if not (v18.Z <= 0) then
																				vector24 = Vector2.new(v18.X, v18.Y)

																				if vector24 then
																					vector22Ref = vector24
																				end

																				v19 = vector22Ref - vector23
																				v2.tracer.Position = UDim2.fromOffset(
																					(vector23.X + vector22Ref.X) / 2,
																					(vector23.Y + vector22Ref.Y) / 2
																				)
																				v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																				v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																				v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																				v2.tracer.Visible = true

																				if tbl12.ESP.skeleton then
																					func36(v2, v1)
																				end

																				continue
																			end
																		end

																		vector24 = nil

																		if vector24 then
																			vector22Ref = vector24
																		end
																	end
																end

																v19 = vector22Ref - vector23
																v2.tracer.Position = UDim2.fromOffset(
																	(vector23.X + vector22Ref.X) / 2,
																	(vector23.Y + vector22Ref.Y) / 2
																)
																v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																v2.tracer.Visible = true
															else
																v2.tracer.Visible = false
															end

															if tbl12.ESP.skeleton then
																func36(v2, v1)
															end

															continue
														end
													end

													vector22 = nil

													if vector22 and tbl12.ESP.tracer then
														if tbl12.ESP.tracerOrigin == "Bottom" then
															vector23 = Vector2.new(
																CurrentCamera.ViewportSize.X / 2,
																CurrentCamera.ViewportSize.Y
															)
														elseif tbl12.ESP.tracerOrigin == "Center" then
															vector23 = Vector2.new(
																CurrentCamera.ViewportSize.X / 2,
																CurrentCamera.ViewportSize.Y / 2
															)
														else
															vector23 = Vector2.new(CurrentCamera.ViewportSize.X / 2, 0)
														end

														vector22Ref = vector22

														if tbl12.ESP.tracerTarget == "Head" then
															if v1.head then
																v16,
																v17 = CurrentCamera:WorldToViewportPoint(v1.head.Position)
																v18 = v16

																if v17 then
																	if not (v18.Z <= 0) then
																		vector24 = Vector2.new(v18.X, v18.Y)

																		if vector24 then
																			vector22Ref = vector24
																		end

																		v19 = vector22Ref - vector23
																		v2.tracer.Position = UDim2.fromOffset(
																			(vector23.X + vector22Ref.X) / 2,
																			(vector23.Y + vector22Ref.Y) / 2
																		)
																		v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																		v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																		v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																		v2.tracer.Visible = true

																		if tbl12.ESP.skeleton then
																			func36(v2, v1)
																		end

																		continue
																	end
																end

																vector24 = nil

																if vector24 then
																	vector22Ref = vector24
																end
															end
														end

														v19 = vector22Ref - vector23
														v2.tracer.Position = UDim2.fromOffset(
															(vector23.X + vector22Ref.X) / 2,
															(vector23.Y + vector22Ref.Y) / 2
														)
														v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
														v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
														v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
														v2.tracer.Visible = true
													else
														v2.tracer.Visible = false
													end
												end
											end

											if tbl12.ESP.skeleton then
												func36(v2, v1)
											end

											continue
										end
									end

									vector2 = nil
									v6 = v1.hrp.Position - Vector3.new(0, 2.5, 0)
									v7, v8 = CurrentCamera:WorldToViewportPoint(v6)
									v9 = v7

									if v8 then
										if not (v9.Z <= 0) then
											vector21 = Vector2.new(v9.X, v9.Y)

											if vector2 and vector21 then
												v10 = math.abs(vector21.Y - vector2.Y)
												v11 = v10 * 0.5

												if v10 < 4 then
													v10 = 4
												end

												v2.gui.Size = UDim2.fromOffset(v11, v10)
												v2.gui.StudsOffset = Vector3.new(0, 0, 0)
											end

											v12 = math.clamp(v1.hum.Health / v1.hum.MaxHealth, 0, 1)

											for _, child12 in ipairs(v2.gui:GetChildren()) do
												if child12.Name == "Name" then
													child12.Text = v1.plr.Name
													child12.TextColor3 = tbl12.ESP.nameColor
													child12.Visible = tbl12.ESP.name
												elseif child12.Name == "HP" then
													child12.Text = "HP: " .. math.floor(v1.hum.Health)
													child12.Visible = tbl12.ESP.health
												elseif child12.Name == "Dist" then
													child12.Text = math.floor(Magnitude) .. "m"
													child12.Visible = tbl12.ESP.dist
												elseif child12.Name == "Weapon" then
													Tool = v1.char:FindFirstChildOfClass("Tool")
													if Tool then
														child12.Text = Tool.Name
														child12.Visible = tbl12.ESP.weapon
													else
														child12.Visible = false
													end
												elseif child12.Name == "HeadDot" then
													child12.Visible = tbl12.ESP.headDot
													child12.BackgroundColor3 = tbl12.ESP.boxColor
												elseif child12.Name == "HealthBarOuter" then
													child12.Visible = tbl12.ESP.healthBar
													HealthBar = child12:FindFirstChild("HealthBar")

													if HealthBar then
														HealthBar.Size = UDim2.new(1, 0, v12, 0)
													end
												elseif child12.Name == "Box" then
													child12.Visible =
														tbl12.ESP.box and tbl12.ESP.boxStyle == "Full"
													UIStroke = child12:FindFirstChildOfClass("UIStroke")

													if UIStroke then
														UIStroke.Color = tbl12.ESP.boxColor
													end

													for _, child13 in ipairs(child12:GetChildren()) do
														if child13.Name == "Fill" then
															child13.Visible = tbl12.ESP.fillBox
															child13.BackgroundColor3 = tbl12.ESP.filledColor
														elseif child13.Name:sub(1, 6) == "Corner" then
															child13.Visible =
																tbl12.ESP.box and tbl12.ESP.boxStyle == "Corner"
															child13.BackgroundColor3 = tbl12.ESP.boxColor

															if child13.Name ~= "CornerTL" then
																if child13.Name ~= "CornerTR" then
																	child13.Size = UDim2.fromOffset(2, 6)
																	continue
																end
															end

															child13.Size = UDim2.fromOffset(6, 2)
														end
													end
												end
											end

											if v2.tracer then
												if v2.tracer.Parent then
													v13,
													v14 = CurrentCamera:WorldToViewportPoint(v1.hrp.Position)
													v15 = v13

													if v14 then
														if not (v15.Z <= 0) then
															vector22 = Vector2.new(v15.X, v15.Y)

															if vector22 and tbl12.ESP.tracer then
																if tbl12.ESP.tracerOrigin == "Bottom" then
																	vector23 = Vector2.new(
																		CurrentCamera.ViewportSize.X / 2,
																		CurrentCamera.ViewportSize.Y
																	)
																elseif tbl12.ESP.tracerOrigin == "Center" then
																	vector23 = Vector2.new(
																		CurrentCamera.ViewportSize.X / 2,
																		CurrentCamera.ViewportSize.Y / 2
																	)
																else
																	vector23 = Vector2.new(CurrentCamera.ViewportSize.X / 2, 0)
																end

																vector22Ref = vector22

																if tbl12.ESP.tracerTarget == "Head" then
																	if v1.head then
																		v16,
																		v17 = CurrentCamera:WorldToViewportPoint(v1.head.Position)
																		v18 = v16

																		if v17 then
																			if not (v18.Z <= 0) then
																				vector24 = Vector2.new(v18.X, v18.Y)

																				if vector24 then
																					vector22Ref = vector24
																				end

																				v19 = vector22Ref - vector23
																				v2.tracer.Position = UDim2.fromOffset(
																					(vector23.X + vector22Ref.X) / 2,
																					(vector23.Y + vector22Ref.Y) / 2
																				)
																				v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																				v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																				v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																				v2.tracer.Visible = true

																				if tbl12.ESP.skeleton then
																					func36(v2, v1)
																				end

																				continue
																			end
																		end

																		vector24 = nil

																		if vector24 then
																			vector22Ref = vector24
																		end
																	end
																end

																v19 = vector22Ref - vector23
																v2.tracer.Position = UDim2.fromOffset(
																	(vector23.X + vector22Ref.X) / 2,
																	(vector23.Y + vector22Ref.Y) / 2
																)
																v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																v2.tracer.Visible = true
															else
																v2.tracer.Visible = false
															end

															if tbl12.ESP.skeleton then
																func36(v2, v1)
															end

															continue
														end
													end

													vector22 = nil

													if vector22 and tbl12.ESP.tracer then
														if tbl12.ESP.tracerOrigin == "Bottom" then
															vector23 = Vector2.new(
																CurrentCamera.ViewportSize.X / 2,
																CurrentCamera.ViewportSize.Y
															)
														elseif tbl12.ESP.tracerOrigin == "Center" then
															vector23 = Vector2.new(
																CurrentCamera.ViewportSize.X / 2,
																CurrentCamera.ViewportSize.Y / 2
															)
														else
															vector23 = Vector2.new(CurrentCamera.ViewportSize.X / 2, 0)
														end

														vector22Ref = vector22

														if tbl12.ESP.tracerTarget == "Head" then
															if v1.head then
																v16,
																v17 = CurrentCamera:WorldToViewportPoint(v1.head.Position)
																v18 = v16

																if v17 then
																	if not (v18.Z <= 0) then
																		vector24 = Vector2.new(v18.X, v18.Y)

																		if vector24 then
																			vector22Ref = vector24
																		end

																		v19 = vector22Ref - vector23
																		v2.tracer.Position = UDim2.fromOffset(
																			(vector23.X + vector22Ref.X) / 2,
																			(vector23.Y + vector22Ref.Y) / 2
																		)
																		v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																		v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																		v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																		v2.tracer.Visible = true

																		if tbl12.ESP.skeleton then
																			func36(v2, v1)
																		end

																		continue
																	end
																end

																vector24 = nil

																if vector24 then
																	vector22Ref = vector24
																end
															end
														end

														v19 = vector22Ref - vector23
														v2.tracer.Position = UDim2.fromOffset(
															(vector23.X + vector22Ref.X) / 2,
															(vector23.Y + vector22Ref.Y) / 2
														)
														v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
														v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
														v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
														v2.tracer.Visible = true
													else
														v2.tracer.Visible = false
													end
												end
											end

											if tbl12.ESP.skeleton then
												func36(v2, v1)
											end

											continue
										end
									end

									vector21 = nil

									if vector2 and vector21 then
										v10 = math.abs(vector21.Y - vector2.Y)
										v11 = v10 * 0.5

										if v10 < 4 then
											v10 = 4
										end

										v2.gui.Size = UDim2.fromOffset(v11, v10)
										v2.gui.StudsOffset = Vector3.new(0, 0, 0)
									end

									v12 = math.clamp(v1.hum.Health / v1.hum.MaxHealth, 0, 1)

									for _, child14 in ipairs(v2.gui:GetChildren()) do
										if child14.Name == "Name" then
											child14.Text = v1.plr.Name
											child14.TextColor3 = tbl12.ESP.nameColor
											child14.Visible = tbl12.ESP.name
										elseif child14.Name == "HP" then
											child14.Text = "HP: " .. math.floor(v1.hum.Health)
											child14.Visible = tbl12.ESP.health
										elseif child14.Name == "Dist" then
											child14.Text = math.floor(Magnitude) .. "m"
											child14.Visible = tbl12.ESP.dist
										elseif child14.Name == "Weapon" then
											Tool = v1.char:FindFirstChildOfClass("Tool")
											if Tool then
												child14.Text = Tool.Name
												child14.Visible = tbl12.ESP.weapon
											else
												child14.Visible = false
											end
										elseif child14.Name == "HeadDot" then
											child14.Visible = tbl12.ESP.headDot
											child14.BackgroundColor3 = tbl12.ESP.boxColor
										elseif child14.Name == "HealthBarOuter" then
											child14.Visible = tbl12.ESP.healthBar
											HealthBar = child14:FindFirstChild("HealthBar")

											if HealthBar then
												HealthBar.Size = UDim2.new(1, 0, v12, 0)
											end
										elseif child14.Name == "Box" then
											child14.Visible =
												tbl12.ESP.box and tbl12.ESP.boxStyle == "Full"
											UIStroke = child14:FindFirstChildOfClass("UIStroke")

											if UIStroke then
												UIStroke.Color = tbl12.ESP.boxColor
											end

											for _, child15 in ipairs(child14:GetChildren()) do
												if child15.Name == "Fill" then
													child15.Visible = tbl12.ESP.fillBox
													child15.BackgroundColor3 = tbl12.ESP.filledColor
												elseif child15.Name:sub(1, 6) == "Corner" then
													child15.Visible =
														tbl12.ESP.box and tbl12.ESP.boxStyle == "Corner"
													child15.BackgroundColor3 = tbl12.ESP.boxColor

													if child15.Name ~= "CornerTL" then
														if child15.Name ~= "CornerTR" then
															child15.Size = UDim2.fromOffset(2, 6)
															continue
														end
													end

													child15.Size = UDim2.fromOffset(6, 2)
												end
											end
										end
									end

									if v2.tracer then
										if v2.tracer.Parent then
											v13,
											v14 = CurrentCamera:WorldToViewportPoint(v1.hrp.Position)
											v15 = v13

											if v14 then
												if not (v15.Z <= 0) then
													vector22 = Vector2.new(v15.X, v15.Y)

													if vector22 and tbl12.ESP.tracer then
														if tbl12.ESP.tracerOrigin == "Bottom" then
															vector23 = Vector2.new(
																CurrentCamera.ViewportSize.X / 2,
																CurrentCamera.ViewportSize.Y
															)
														elseif tbl12.ESP.tracerOrigin == "Center" then
															vector23 = Vector2.new(
																CurrentCamera.ViewportSize.X / 2,
																CurrentCamera.ViewportSize.Y / 2
															)
														else
															vector23 = Vector2.new(CurrentCamera.ViewportSize.X / 2, 0)
														end

														vector22Ref = vector22

														if tbl12.ESP.tracerTarget == "Head" then
															if v1.head then
																v16,
																v17 = CurrentCamera:WorldToViewportPoint(v1.head.Position)
																v18 = v16

																if v17 then
																	if not (v18.Z <= 0) then
																		vector24 = Vector2.new(v18.X, v18.Y)

																		if vector24 then
																			vector22Ref = vector24
																		end

																		v19 = vector22Ref - vector23
																		v2.tracer.Position = UDim2.fromOffset(
																			(vector23.X + vector22Ref.X) / 2,
																			(vector23.Y + vector22Ref.Y) / 2
																		)
																		v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																		v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																		v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																		v2.tracer.Visible = true

																		if tbl12.ESP.skeleton then
																			func36(v2, v1)
																		end

																		continue
																	end
																end

																vector24 = nil

																if vector24 then
																	vector22Ref = vector24
																end
															end
														end

														v19 = vector22Ref - vector23
														v2.tracer.Position = UDim2.fromOffset(
															(vector23.X + vector22Ref.X) / 2,
															(vector23.Y + vector22Ref.Y) / 2
														)
														v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
														v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
														v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
														v2.tracer.Visible = true
													else
														v2.tracer.Visible = false
													end

													if tbl12.ESP.skeleton then
														func36(v2, v1)
													end

													continue
												end
											end

											vector22 = nil

											if vector22 and tbl12.ESP.tracer then
												if tbl12.ESP.tracerOrigin == "Bottom" then
													vector23 = Vector2.new(
														CurrentCamera.ViewportSize.X / 2,
														CurrentCamera.ViewportSize.Y
													)
												elseif tbl12.ESP.tracerOrigin == "Center" then
													vector23 = Vector2.new(
														CurrentCamera.ViewportSize.X / 2,
														CurrentCamera.ViewportSize.Y / 2
													)
												else
													vector23 = Vector2.new(CurrentCamera.ViewportSize.X / 2, 0)
												end

												vector22Ref = vector22

												if tbl12.ESP.tracerTarget == "Head" then
													if v1.head then
														v16,
														v17 = CurrentCamera:WorldToViewportPoint(v1.head.Position)
														v18 = v16

														if v17 then
															if not (v18.Z <= 0) then
																vector24 = Vector2.new(v18.X, v18.Y)

																if vector24 then
																	vector22Ref = vector24
																end

																v19 = vector22Ref - vector23
																v2.tracer.Position = UDim2.fromOffset(
																	(vector23.X + vector22Ref.X) / 2,
																	(vector23.Y + vector22Ref.Y) / 2
																)
																v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
																v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
																v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
																v2.tracer.Visible = true

																if tbl12.ESP.skeleton then
																	func36(v2, v1)
																end

																continue
															end
														end

														vector24 = nil

														if vector24 then
															vector22Ref = vector24
														end
													end
												end

												v19 = vector22Ref - vector23
												v2.tracer.Position = UDim2.fromOffset(
													(vector23.X + vector22Ref.X) / 2,
													(vector23.Y + vector22Ref.Y) / 2
												)
												v2.tracer.Size = UDim2.fromOffset(v19.Magnitude, 1)
												v2.tracer.Rotation = math.deg(math.atan2(v19.Y, v19.X))
												v2.tracer.BackgroundColor3 = tbl12.ESP.tracerColor
												v2.tracer.Visible = true
											else
												v2.tracer.Visible = false
											end
										end
									end

									if tbl12.ESP.skeleton then
										func36(v2, v1)
									end
								end
							end

							continue
						end
					end

					if tbl12.ESP.objs[v1.char] then
						tbl12.ESP.objs[v1.char].gui.Enabled = false
					end
				end

				for k in pairs(tbl12.ESP.objs) do
					if not tbl[k] then
						func35(k)
					end
				end

				task.wait(0.05)
			end
			for k1 in pairs(tbl12.ESP.objs) do
				func35(k1)
			end
		end

		tbl.cleanups[#tbl.cleanups + 1] = function()
			for k in pairs(tbl12.ESP.objs) do
				func35(k)
			end
		end

		local function func38()
			if tbl12.Skin.applyRemote then
				pcall(function()
					tbl12.Skin.applyRemote:FireServer(
						{
							Type = "Skin",
							Arms = tbl12.Skin.arms,
							Melee = tbl12.Skin.melee,
							Announcer = tbl12.Skin.announcer,
							Camo = tbl12.Skin.camo
						}
					)
				end)
				return
			end

			pcall(function()
				local Menew = LocalPlayer.PlayerGui:FindFirstChild("Menew")
				if Menew then
					local v1 = getsenv(Menew.LocalScript)
					if v1 and v1.ViewItems then
						local v3

						for _, v2 in pairs(getupvalues(v1.ViewItems)) do
							if typeof(v2) == "table" then
								if v2.Skins then
									v3 = v2
									break
								end
							end
						end

						if v3 then
							if tbl12.Skin.arms ~= "" then
								v3.Skins.Arms = tbl12.Skin.arms
							end

							if tbl12.Skin.melee ~= "" then
								v3.Skins.Melee = tbl12.Skin.melee
							end

							if tbl12.Skin.announcer ~= "" then
								v3.Skins.Announcer = tbl12.Skin.announcer
							end
						end
					end
				end
			end)
			pcall(function()
				local UpdateInventory = ReplicatedStorage:FindFirstChild("UpdateInventory")
				if UpdateInventory and UpdateInventory:IsA("RemoteEvent") then
					UpdateInventory:FireServer()
				end
			end)
		end

		local function func39()
			while tbl12.Misc.modCheck do
				for _, player in ipairs(Players:GetPlayers()) do
					if player ~= LocalPlayer then
						if player.Character then
							local chatTag = player:GetAttribute("ChatTag")
							local chatTagRef = chatTag

							if chatTag then
								if chatTag:lower():find("mod") then
									pcall(function()
										LocalPlayer:Kick("Moderator detected: " .. player.Name)
									end)
									continue
								end
								chatTagRef = chatTag:lower():find("admin")
							end

							if chatTagRef then
								pcall(function()
									LocalPlayer:Kick("Moderator detected: " .. player.Name)
								end)
							end
						end
					end
				end
				task.wait(5)
			end
		end

		local function func40()
			local tbl = {
				"FAM",
				"BLXY",
				"POKE",
				"ROLVE",
				"GARCELLO",
				"ANNA",
				"CBROX",
				"D4WG",
				"COMMUNITY",
				"SANT",
				"HEART",
				"SKY",
				"PIXEL",
				"RETRO",
				"WINTER",
				"SPOOKY",
				"BLOXY",
				"GOLDEN",
				"NEON",
				"SHADOW",
				"PRIME",
				"SUMMER",
				"EASTER"
			}

			local RedeemCode = ReplicatedStorage:FindFirstChild("RedeemCode")

			if not RedeemCode then
				for _, descendant in ipairs(ReplicatedStorage:GetDescendants()) do
					if descendant:IsA("RemoteEvent") then
						if not descendant.Name:lower():find("redeem") then
							if not descendant.Name:lower():find("code") then
								continue
							end
						end

						RedeemCode = descendant
						break
					end
				end
			end

			if not RedeemCode then
				warn("[c6r6] Redeem remote not found.")
				return
			end

			for _, v1 in ipairs(tbl) do
				pcall(function()
					RedeemCode:FireServer(v1)
				end)
				task.wait(0.5)
			end
		end

		local Drawing = getgenv().Drawing

		local function func41(color)
			if not Drawing then
				return nil
			end

			local v1 = Drawing.new("Circle")
			v1.Thickness = 1
			v1.Color = color
			v1.Filled = false
			v1.Visible = false
			return v1
		end

		tbl12.Aim.circle = func41(tbl12.Aim.fovColor)
		tbl12.Silent.circle = func41(tbl12.Silent.fovColor)
		tbl12.Trigger.circle = func41(tbl12.Trigger.fovColor)

		local function func42()
			while not tbl.destroyed do
				local MouseLocation = UserInputService:GetMouseLocation()

				if tbl12.Aim.circle then
					tbl12.Aim.circle.Visible = tbl12.Aim.on and tbl12.Aim.show
					tbl12.Aim.circle.Radius = tbl12.Aim.fov
					tbl12.Aim.circle.Position = MouseLocation
					tbl12.Aim.circle.Color = tbl12.Aim.fovColor
				end

				if tbl12.Silent.circle then
					tbl12.Silent.circle.Visible = tbl12.Silent.on and tbl12.Silent.show
					tbl12.Silent.circle.Radius = tbl12.Silent.fov
					tbl12.Silent.circle.Position = MouseLocation
					tbl12.Silent.circle.Color = tbl12.Silent.fovColor
				end

				if tbl12.Trigger.circle then
					tbl12.Trigger.circle.Visible = tbl12.Trigger.on and tbl12.Trigger.show
					tbl12.Trigger.circle.Radius = tbl12.Trigger.fov
					tbl12.Trigger.circle.Position = MouseLocation
					tbl12.Trigger.circle.Color = tbl12.Trigger.fovColor
				end

				RunService.RenderStepped:Wait()
			end
		end

		if not tbl.threads.circles then
			tbl.threads.circles = task.spawn(func42)
		end

		tbl.cleanups[#tbl.cleanups + 1] = function()
			if tbl12.Aim.circle then
				tbl12.Aim.circle:Remove()
			end

			if tbl12.Silent.circle then
				tbl12.Silent.circle:Remove()
			end

			if tbl12.Trigger.circle then
				tbl12.Trigger.circle:Remove()
			end
		end

		if not tbl.threads.gunmods then
			tbl.threads.gunmods = task.spawn(func15)
		end

		local connection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
			if gameProcessed then
				return
			end
			if tbl12.Aim.mode == "Hold" then
				if input.KeyCode == Enum.KeyCode[tbl12.Aim.key] then
					if not tbl12.Aim.on then
						tbl12.Aim.on = true
						if not tbl.threads.aim then
							tbl.threads.aim = task.spawn(func11)
						end
					end
				end
			end
		end)
		tbl.conns[#tbl.conns + 1] = connection
		local connection1 = UserInputService.InputEnded:Connect(function(input)
			if tbl12.Aim.mode == "Hold" then
				if input.KeyCode == Enum.KeyCode[tbl12.Aim.key] then
					tbl12.Aim.on = false
					tbl12.Aim.current = nil
					func("aim")
				end
			end
		end)
		tbl.conns[#tbl.conns + 1] = connection1
		local connection2 = LocalPlayer.Died:Connect(function()
			local Session = tbl12.Session
			Session.deaths = Session.deaths + 1
		end)
		tbl.conns[#tbl.conns + 1] = connection2
		local combatTab = Window:CreateTab("Combat", nil)
		local visualsTab = Window:CreateTab("Visuals", nil)
		local skinChangerTab = Window:CreateTab("Skin Changer", nil)
		local movementTab = Window:CreateTab("Movement", nil)
		local worldTab = Window:CreateTab("World", nil)
		local playerTab = Window:CreateTab("Player", nil)
		local interfaceTab = Window:CreateTab("Interface", nil)
		local miscTab = Window:CreateTab("Misc", nil)
		combatTab:CreateSection("Aimbot")
		combatTab:CreateToggle(
			{
				Name = "Enable Aimbot",
				CurrentValue = false,
				Flag = "aim_on",
				Callback = function(value)
					tbl12.Aim.on = value
					if value then
						if not tbl.threads.aim then
							tbl.threads.aim = task.spawn(func11)
						end
					else
						func("aim")
						tbl12.Aim.current = nil
					end
				end,
			}
		)
		combatTab:CreateSlider(
			{
				Name = "Aimbot FOV",
				Range = {20, 800},
				Increment = 5,
				Suffix = "px",
				CurrentValue = 120,
				Flag = "aim_fov",
				Callback = function(value)
					tbl12.Aim.fov = value
				end,
			}
		)
		combatTab:CreateSlider(
			{
				Name = "Smoothness",
				Range = {0.01, 1},
				Increment = 0.01,
				CurrentValue = 0.15,
				Flag = "aim_smooth",
				Callback = function(value)
					tbl12.Aim.smooth = value
				end,
			}
		)
		combatTab:CreateDropdown(
			{
				Name = "Target Part",
				Options = {"Head", "HumanoidRootPart"},
				CurrentOption = {"Head"},
				Flag = "aim_part",
				Callback = function(value)
					tbl12.Aim.part = value[1]
				end,
			}
		)
		combatTab:CreateToggle(
			{
				Name = "Wall Check",
				CurrentValue = false,
				Flag = "aim_wall",
				Callback = function(value)
					tbl12.Aim.wall = value
				end,
			}
		)
		combatTab:CreateToggle(
			{
				Name = "Sticky Target",
				CurrentValue = false,
				Flag = "aim_sticky",
				Callback = function(value)
					tbl12.Aim.sticky = value
				end,
			}
		)
		combatTab:CreateToggle(
			{
				Name = "Show FOV Circle",
				CurrentValue = true,
				Flag = "aim_show",
				Callback = function(value)
					tbl12.Aim.show = value
				end,
			}
		)
		combatTab:CreateColorPicker(
			{
				Name = "FOV Color",
				Color = Color3.fromRGB(255, 80, 80),
				Flag = "aim_color",
				Callback = function(value)
					tbl12.Aim.fovColor = value
				end,
			}
		)
		combatTab:CreateSlider(
			{
				Name = "Prediction",
				Range = {0, 0.5},
				Increment = 0.01,
				CurrentValue = 0,
				Flag = "aim_pred",
				Callback = function(value)
					tbl12.Aim.pred = value
				end,
			}
		)
		combatTab:CreateSlider(
			{
				Name = "Reaction Delay",
				Range = {0, 0.5},
				Increment = 0.01,
				CurrentValue = 0,
				Flag = "aim_react",
				Callback = function(value)
					tbl12.Aim.react = value
				end,
			}
		)
		combatTab:CreateDropdown(
			{
				Name = "Activation",
				Options = {"Hold", "Toggle"},
				CurrentOption = {"Toggle"},
				Flag = "aim_mode",
				Callback = function(value)
					tbl12.Aim.mode = value[1]
				end,
			}
		)
		combatTab:CreateKeybind(
			{
				Name = "Aimbot Key",
				CurrentKeybind = "E",
				HoldToInteract = true,
				Flag = "aim_key",
				Callback = function(value)
					tbl12.Aim.key = value
				end,
			}
		)
		combatTab:CreateSection("Silent Aim")
		combatTab:CreateToggle(
			{
				Name = "Enable Silent Aim",
				CurrentValue = false,
				Flag = "sil_on",
				Callback = function(value)
					tbl12.Silent.on = value
					if value then
						func5()
					else
						func6()
					end
				end,
			}
		)
		combatTab:CreateSlider(
			{
				Name = "Silent FOV",
				Range = {20, 800},
				Increment = 5,
				Suffix = "px",
				CurrentValue = 150,
				Flag = "sil_fov",
				Callback = function(value)
					tbl12.Silent.fov = value
				end,
			}
		)
		combatTab:CreateDropdown(
			{
				Name = "Silent Part",
				Options = {"Head", "HumanoidRootPart"},
				CurrentOption = {"Head"},
				Flag = "sil_part",
				Callback = function(value)
					tbl12.Silent.part = value[1]
				end,
			}
		)
		combatTab:CreateToggle(
			{
				Name = "Silent Wall Check",
				CurrentValue = false,
				Flag = "sil_wall",
				Callback = function(value)
					tbl12.Silent.wall = value
				end,
			}
		)
		combatTab:CreateSlider(
			{
				Name = "Hit Chance",
				Range = {1, 100},
				Increment = 1,
				Suffix = "%",
				CurrentValue = 100,
				Flag = "sil_chance",
				Callback = function(value)
					tbl12.Silent.chance = value
				end,
			}
		)
		combatTab:CreateToggle(
			{
				Name = "Show Silent FOV",
				CurrentValue = true,
				Flag = "sil_show",
				Callback = function(value)
					tbl12.Silent.show = value
				end,
			}
		)
		combatTab:CreateColorPicker(
			{
				Name = "Silent FOV Color",
				Color = Color3.fromRGB(80, 255, 80),
				Flag = "sil_color",
				Callback = function(value)
					tbl12.Silent.fovColor = value
				end,
			}
		)
		combatTab:CreateToggle(
			{
				Name = "Magic Bullet",
				CurrentValue = false,
				Flag = "sil_magic",
				Callback = function(value)
					tbl12.Silent.magic = value
					if value then
						func7()
					else
						func8()
					end
				end,
			}
		)
		combatTab:CreateSlider(
			{
				Name = "Magic Cooldown",
				Range = {0.01, 0.5},
				Increment = 0.01,
				CurrentValue = 0.05,
				Flag = "sil_magic_cd",
				Callback = function(value)
					tbl12.Silent.magicCooldown = value
				end,
			}
		)
		combatTab:CreateSection("Triggerbot")
		combatTab:CreateToggle(
			{
				Name = "Enable Triggerbot",
				CurrentValue = false,
				Flag = "trig_on",
				Callback = function(value)
					tbl12.Trigger.on = value
					if value then
						if not tbl.threads.trig then
							tbl.threads.trig = task.spawn(func12)
						end
					else
						func("trig")
					end
				end,
			}
		)
		combatTab:CreateSlider(
			{
				Name = "Trigger FOV",
				Range = {10, 400},
				Increment = 5,
				Suffix = "px",
				CurrentValue = 80,
				Flag = "trig_fov",
				Callback = function(value)
					tbl12.Trigger.fov = value
				end,
			}
		)
		combatTab:CreateSlider(
			{
				Name = "Trigger Delay",
				Range = {0.01, 0.5},
				Increment = 0.01,
				CurrentValue = 0.08,
				Flag = "trig_delay",
				Callback = function(value)
					tbl12.Trigger.delay = value
				end,
			}
		)
		combatTab:CreateSlider(
			{
				Name = "Random Delay",
				Range = {0, 0.3},
				Increment = 0.01,
				CurrentValue = 0,
				Flag = "trig_rand",
				Callback = function(value)
					tbl12.Trigger.randomDelay = value
				end,
			}
		)
		combatTab:CreateToggle(
			{
				Name = "Smart Mode",
				CurrentValue = true,
				Flag = "trig_smart",
				Callback = function(value)
					tbl12.Trigger.smart = value
				end,
			}
		)
		combatTab:CreateSection("Hitbox")
		combatTab:CreateToggle(
			{
				Name = "Enable Hitbox",
				CurrentValue = false,
				Flag = "hb_on",
				Callback = function(value)
					tbl12.Hitbox.on = value
					if value then
						local function func1()
							while tbl12.Hitbox.on do
								func13()
								task.wait(0.1)
							end
							func14()
						end
						if not tbl.threads.hb then
							tbl.threads.hb = task.spawn(func1)
						end
					else
						func("hb")
						func14()
					end
				end,
			}
		)
		combatTab:CreateToggle(
			{
				Name = "Head Hitbox",
				CurrentValue = true,
				Flag = "hb_head",
				Callback = function(value)
					tbl12.Hitbox.head = value
				end,
			}
		)
		combatTab:CreateToggle(
			{
				Name = "Body Hitbox",
				CurrentValue = false,
				Flag = "hb_body",
				Callback = function(value)
					tbl12.Hitbox.body = value
				end,
			}
		)
		combatTab:CreateSlider(
			{
				Name = "Hitbox Size",
				Range = {2, 30},
				Increment = 1,
				CurrentValue = 6,
				Flag = "hb_size",
				Callback = function(value)
					tbl12.Hitbox.size = value
				end,
			}
		)
		combatTab:CreateSlider(
			{
				Name = "Hitbox Transparency",
				Range = {0, 1},
				Increment = 0.05,
				CurrentValue = 0.7,
				Flag = "hb_trans",
				Callback = function(value)
					tbl12.Hitbox.trans = value
				end,
			}
		)
		combatTab:CreateToggle(
			{
				Name = "Show Visual",
				CurrentValue = true,
				Flag = "hb_visual",
				Callback = function(value)
					tbl12.Hitbox.visual = value
				end,
			}
		)
		combatTab:CreateSection("Gun Mods")
		combatTab:CreateToggle(
			{
				Name = "No Recoil",
				CurrentValue = false,
				Flag = "gun_recoil",
				Callback = function(value)
					tbl12.Gun.recoil = value
				end,
			}
		)
		combatTab:CreateToggle(
			{
				Name = "No Spread",
				CurrentValue = false,
				Flag = "gun_spread",
				Callback = function(value)
					tbl12.Gun.spread = value
				end,
			}
		)
		combatTab:CreateToggle(
			{
				Name = "No Screen Shake",
				CurrentValue = false,
				Flag = "gun_shake",
				Callback = function(value)
					tbl12.Gun.noshake = value
				end,
			}
		)
		combatTab:CreateToggle(
			{
				Name = "No Muzzle Flash",
				CurrentValue = false,
				Flag = "gun_muzzle",
				Callback = function(value)
					tbl12.Gun.nomuzzle = value
				end,
			}
		)
		combatTab:CreateToggle(
			{
				Name = "Rapid Fire",
				CurrentValue = false,
				Flag = "gun_rapid",
				Callback = function(value)
					tbl12.Gun.rapid = value
					if value then
						if not tbl.threads.rapid then
							tbl.threads.rapid = task.spawn(func16)
						end
					else
						func("rapid")
					end
				end,
			}
		)
		combatTab:CreateToggle(
			{
				Name = "Infinite Ammo",
				CurrentValue = false,
				Flag = "gun_infammo",
				Callback = function(value)
					tbl12.Gun.infammo = value
				end,
			}
		)
		combatTab:CreateToggle(
			{
				Name = "Fast Reload",
				CurrentValue = false,
				Flag = "gun_fastreload",
				Callback = function(value)
					tbl12.Gun.fastreload = value
				end,
			}
		)
		combatTab:CreateToggle(
			{
				Name = "Always Auto",
				CurrentValue = false,
				Flag = "gun_auto",
				Callback = function(value)
					tbl12.Gun.auto = value
					if value then
						if not tbl.threads.auto then
							tbl.threads.auto = task.spawn(func17)
						end
					else
						func("auto")
					end
				end,
			}
		)
		visualsTab:CreateSection("ESP")
		visualsTab:CreateToggle(
			{
				Name = "Enable ESP",
				CurrentValue = false,
				Flag = "esp_on",
				Callback = function(value)
					tbl12.ESP.on = value
					if value then
						if not tbl.threads.esp then
							tbl.threads.esp = task.spawn(func37)
						end
					else
						func("esp")
					end
				end,
			}
		)
		visualsTab:CreateSlider(
			{
				Name = "Max Distance",
				Range = {50, 2000},
				Increment = 10,
				CurrentValue = 500,
				Flag = "esp_max",
				Callback = function(value)
					tbl12.ESP.maxDist = value
				end,
			}
		)
		visualsTab:CreateToggle(
			{
				Name = "Box",
				CurrentValue = true,
				Flag = "esp_box",
				Callback = function(value)
					tbl12.ESP.box = value
				end,
			}
		)
		visualsTab:CreateDropdown(
			{
				Name = "Box Style",
				Options = {"Full", "Corner"},
				CurrentOption = {"Full"},
				Flag = "esp_box_style",
				Callback = function(value)
					tbl12.ESP.boxStyle = value[1]
				end,
			}
		)
		visualsTab:CreateToggle(
			{
				Name = "Fill Box",
				CurrentValue = false,
				Flag = "esp_fill",
				Callback = function(value)
					tbl12.ESP.fillBox = value
				end,
			}
		)
		visualsTab:CreateColorPicker(
			{
				Name = "Box Color",
				Color = Color3.fromRGB(255, 80, 80),
				Flag = "esp_box_color",
				Callback = function(value)
					tbl12.ESP.boxColor = value
				end,
			}
		)
		visualsTab:CreateColorPicker(
			{
				Name = "Fill Color",
				Color = Color3.fromRGB(255, 0, 0),
				Flag = "esp_fill_color",
				Callback = function(value)
					tbl12.ESP.filledColor = value
				end,
			}
		)
		visualsTab:CreateToggle(
			{
				Name = "Name",
				CurrentValue = true,
				Flag = "esp_name",
				Callback = function(value)
					tbl12.ESP.name = value
				end,
			}
		)
		visualsTab:CreateColorPicker(
			{
				Name = "Name Color",
				Color = Color3.fromRGB(255, 255, 255),
				Flag = "esp_name_color",
				Callback = function(value)
					tbl12.ESP.nameColor = value
				end,
			}
		)
		visualsTab:CreateToggle(
			{
				Name = "Health Text",
				CurrentValue = true,
				Flag = "esp_hp",
				Callback = function(value)
					tbl12.ESP.health = value
				end,
			}
		)
		visualsTab:CreateToggle(
			{
				Name = "Health Bar",
				CurrentValue = true,
				Flag = "esp_hpbar",
				Callback = function(value)
					tbl12.ESP.healthBar = value
				end,
			}
		)
		visualsTab:CreateToggle(
			{
				Name = "Distance",
				CurrentValue = true,
				Flag = "esp_dist",
				Callback = function(value)
					tbl12.ESP.dist = value
				end,
			}
		)
		visualsTab:CreateToggle(
			{
				Name = "Weapon",
				CurrentValue = true,
				Flag = "esp_weap",
				Callback = function(value)
					tbl12.ESP.weapon = value
				end,
			}
		)
		visualsTab:CreateToggle(
			{
				Name = "Tracer",
				CurrentValue = false,
				Flag = "esp_tracer",
				Callback = function(value)
					tbl12.ESP.tracer = value
				end,
			}
		)
		visualsTab:CreateDropdown(
			{
				Name = "Tracer Origin",
				Options = {"Bottom", "Center", "Top"},
				CurrentOption = {"Bottom"},
				Flag = "esp_tracer_origin",
				Callback = function(value)
					tbl12.ESP.tracerOrigin = value[1]
				end,
			}
		)
		visualsTab:CreateDropdown(
			{
				Name = "Tracer Target",
				Options = {"Head", "HRP"},
				CurrentOption = {"Head"},
				Flag = "esp_tracer_target",
				Callback = function(value)
					tbl12.ESP.tracerTarget = value[1]
				end,
			}
		)
		visualsTab:CreateColorPicker(
			{
				Name = "Tracer Color",
				Color = Color3.fromRGB(255, 80, 80),
				Flag = "esp_tracer_color",
				Callback = function(value)
					tbl12.ESP.tracerColor = value
				end,
			}
		)
		visualsTab:CreateToggle(
			{
				Name = "Head Dot",
				CurrentValue = false,
				Flag = "esp_dot",
				Callback = function(value)
					tbl12.ESP.headDot = value
				end,
			}
		)
		visualsTab:CreateToggle(
			{
				Name = "Skeleton",
				CurrentValue = false,
				Flag = "esp_skel",
				Callback = function(value)
					tbl12.ESP.skeleton = value
					if value then
						for _, obj in pairs(tbl12.ESP.objs) do
							if obj.skeletonFrames then
								if #obj.skeletonFrames ~= 0 then
									continue
								end
							end

							local tbl = {}

							for _ = 1, 15 do
								local frame = Instance.new("Frame")
								frame.AnchorPoint = Vector2.new(0.5, 0.5)
								frame.BorderSizePixel = 0
								frame.BackgroundColor3 = tbl12.ESP.skeletonColor
								frame.Parent = CoreGui
								frame.Visible = false
								table.insert(tbl, frame)
							end

							obj.skeletonFrames = tbl
						end
					else
						for _, obj1 in pairs(tbl12.ESP.objs) do
							if obj1.skeletonFrames then
								for _, skeletonFrame in ipairs(obj1.skeletonFrames) do
									skeletonFrame:Destroy()
								end
								obj1.skeletonFrames = {}
							end
						end
					end
				end,
			}
		)
		visualsTab:CreateColorPicker(
			{
				Name = "Skeleton Color",
				Color = Color3.fromRGB(255, 255, 255),
				Flag = "esp_skel_color",
				Callback = function(value)
					tbl12.ESP.skeletonColor = value
				end,
			}
		)
		visualsTab:CreateSection("Chams")
		visualsTab:CreateToggle(
			{
				Name = "Enable Chams",
				CurrentValue = false,
				Flag = "chams_on",
				Callback = function(value)
					tbl12.ESP.chams = value
					for k, obj in pairs(tbl12.ESP.objs) do
						if value and not obj.hl then
							if k.Parent then
								local highlight = Instance.new("Highlight", k)
								highlight.FillColor = tbl12.ESP.chamsFill
								highlight.FillTransparency = tbl12.ESP.chamsTransparency
								highlight.OutlineColor = tbl12.ESP.chamsOutline
								highlight.OutlineTransparency = 0
								local AlwaysOnTop

								if tbl12.ESP.chamsMaterial == "AlwaysOnTop" then
									AlwaysOnTop = Enum.HighlightDepthMode.AlwaysOnTop
									if AlwaysOnTop then
										highlight.DepthMode = AlwaysOnTop
										obj.hl = highlight
										continue
									end
								end

								AlwaysOnTop = Enum.HighlightDepthMode.Occluded
								highlight.DepthMode = AlwaysOnTop
								obj.hl = highlight
								continue
							end
						end
						if not value then
							if obj.hl then
								obj.hl:Destroy()
								obj.hl = nil
							end
						end
					end
				end,
			}
		)
		visualsTab:CreateColorPicker(
			{
				Name = "Chams Fill",
				Color = Color3.fromRGB(255, 0, 0),
				Flag = "chams_fill",
				Callback = function(value)
					tbl12.ESP.chamsFill = value
					for _, obj in pairs(tbl12.ESP.objs) do
						if obj.hl then
							obj.hl.FillColor = value
						end
					end
				end,
			}
		)
		visualsTab:CreateColorPicker(
			{
				Name = "Chams Outline",
				Color = Color3.fromRGB(255, 0, 0),
				Flag = "chams_outline",
				Callback = function(value)
					tbl12.ESP.chamsOutline = value
					for _, obj in pairs(tbl12.ESP.objs) do
						if obj.hl then
							obj.hl.OutlineColor = value
						end
					end
				end,
			}
		)
		visualsTab:CreateSlider(
			{
				Name = "Chams Transparency",
				Range = {0, 1},
				Increment = 0.05,
				CurrentValue = 0.6,
				Flag = "chams_trans",
				Callback = function(value)
					tbl12.ESP.chamsTransparency = value
					for _, obj in pairs(tbl12.ESP.objs) do
						if obj.hl then
							obj.hl.FillTransparency = value
						end
					end
				end,
			}
		)
		skinChangerTab:CreateSection("Arms")
		skinChangerTab:CreateInput(
			{
				Name = "Arms Model ID",
				CurrentValue = "",
				PlaceholderText = "model id",
				RemoveTextAfterFocusLost = false,
				Flag = "skin_arms",
				Callback = function(value)
					tbl12.Skin.arms = value
				end,
			}
		)
		skinChangerTab:CreateSection("Melee")
		skinChangerTab:CreateInput(
			{
				Name = "Melee Model ID",
				CurrentValue = "",
				PlaceholderText = "model id",
				RemoveTextAfterFocusLost = false,
				Flag = "skin_melee",
				Callback = function(value)
					tbl12.Skin.melee = value
				end,
			}
		)
		skinChangerTab:CreateSection("Announcer")
		skinChangerTab:CreateInput(
			{
				Name = "Announcer ID",
				CurrentValue = "",
				PlaceholderText = "id",
				RemoveTextAfterFocusLost = false,
				Flag = "skin_announcer",
				Callback = function(value)
					tbl12.Skin.announcer = value
				end,
			}
		)
		skinChangerTab:CreateSection("Camo")
		skinChangerTab:CreateInput(
			{
				Name = "Camo ID",
				CurrentValue = "",
				PlaceholderText = "camo id",
				RemoveTextAfterFocusLost = false,
				Flag = "skin_camo",
				Callback = function(value)
					tbl12.Skin.camo = value
				end,
			}
		)
		skinChangerTab:CreateSection("Apply")
		skinChangerTab:CreateButton(
			{
				Name = "Apply Skins (Visual)",
				Callback = function()
					func38()
				end,
			}
		)
		skinChangerTab:CreateButton(
			{
				Name = "Find Skin Remote",
				Callback = function()
					local descendantRef

					for _, descendant in ipairs(ReplicatedStorage:GetDescendants()) do
						if descendant:IsA("RemoteEvent") then
							if not descendant.Name:lower():find("skin") then
								if not descendant.Name:lower():find("cosmetic") then
									if not descendant.Name:lower():find("inventory") then
										continue
									end
								end
							end

							descendantRef = descendant
							print("[c6r6] Found: " .. descendant:GetFullName())
						end
					end

					if descendantRef then
						tbl12.Skin.applyRemote = descendantRef
					else
						warn("[c6r6] No skin remote found. Using UpdateInventory fallback.")
					end
				end,
			}
		)
		movementTab:CreateSection("Speed")
		movementTab:CreateToggle(
			{
				Name = "Enable Speed Mod",
				CurrentValue = false,
				Flag = "speed_on",
				Callback = function(value)
					tbl12.Move.speedOn = value
					if value then
						if not tbl.threads.speed then
							tbl.threads.speed = task.spawn(func23)
						end
					else
						func("speed")
					end
				end,
			}
		)
		movementTab:CreateSlider(
			{
				Name = "Walk Speed",
				Range = {16, 300},
				Increment = 1,
				CurrentValue = 16,
				Flag = "speed_val",
				Callback = function(value)
					tbl12.Move.speed = value
				end,
			}
		)
		movementTab:CreateSection("Jump")
		movementTab:CreateToggle(
			{
				Name = "Enable Jump Mod",
				CurrentValue = false,
				Flag = "jump_on",
				Callback = function(value)
					tbl12.Move.jumpOn = value
					if value then
						if not tbl.threads.jump then
							tbl.threads.jump = task.spawn(func24)
						end
					else
						func("jump")
					end
				end,
			}
		)
		movementTab:CreateSlider(
			{
				Name = "Jump Power",
				Range = {50, 400},
				Increment = 5,
				CurrentValue = 50,
				Flag = "jump_val",
				Callback = function(value)
					tbl12.Move.jump = value
				end,
			}
		)
		movementTab:CreateToggle(
			{
				Name = "Infinite Jump",
				CurrentValue = false,
				Flag = "infjump",
				Callback = function(value)
					tbl12.Move.infJump = value
					if value then
						if not tbl.threads.infjump then
							tbl.threads.infjump = task.spawn(func22)
						end
					else
						func("infjump")
					end
				end,
			}
		)
		movementTab:CreateSection("Fly")
		movementTab:CreateToggle(
			{
				Name = "Fly",
				CurrentValue = false,
				Flag = "fly",
				Callback = function(value)
					tbl12.Move.fly = value
					if value then
						func18()
					else
						func19()
					end
				end,
			}
		)
		movementTab:CreateSlider(
			{
				Name = "Fly Speed",
				Range = {10, 300},
				Increment = 5,
				CurrentValue = 50,
				Flag = "flyspeed",
				Callback = function(value)
					tbl12.Move.flySpeed = value
				end,
			}
		)
		movementTab:CreateSection("Noclip")
		movementTab:CreateToggle(
			{
				Name = "Noclip",
				CurrentValue = false,
				Flag = "noclip",
				Callback = function(value)
					tbl12.Move.noclip = value
					if value then
						if not tbl.threads.noclip then
							tbl.threads.noclip = task.spawn(func20)
						end
					else
						func("noclip")
					end
				end,
			}
		)
		movementTab:CreateSection("Bhop")
		movementTab:CreateToggle(
			{
				Name = "Bhop",
				CurrentValue = false,
				Flag = "bhop",
				Callback = function(value)
					tbl12.Move.bhop = value
					if value then
						if not tbl.threads.bhop then
							tbl.threads.bhop = task.spawn(func21)
						end
					else
						func("bhop")
					end
				end,
			}
		)
		worldTab:CreateSection("Lighting")
		worldTab:CreateToggle(
			{
				Name = "Fullbright",
				CurrentValue = false,
				Flag = "fb",
				Callback = function(value)
					tbl12.World.fullbright = value
					func25()
				end,
			}
		)
		worldTab:CreateToggle(
			{
				Name = "Remove Fog",
				CurrentValue = false,
				Flag = "nofog",
				Callback = function(value)
					tbl12.World.noFog = value
					func25()
				end,
			}
		)
		worldTab:CreateSection("Camera")
		worldTab:CreateToggle(
			{
				Name = "Custom FOV",
				CurrentValue = false,
				Flag = "fov_on",
				Callback = function(value)
					tbl12.World.fovOn = value
					func25()
				end,
			}
		)
		worldTab:CreateSlider(
			{
				Name = "Field of View",
				Range = {30, 120},
				Increment = 1,
				CurrentValue = 70,
				Flag = "fov_val",
				Callback = function(value)
					tbl12.World.fov = value
					func25()
				end,
			}
		)
		playerTab:CreateSection("Godmode")
		playerTab:CreateToggle(
			{
				Name = "Godmode (Client)",
				CurrentValue = false,
				Flag = "god",
				Callback = function(value)
					tbl12.Player.godmode = value
					if value then
						if not tbl.threads.god then
							tbl.threads.god = task.spawn(func26)
						end
					else
						func("god")
					end
				end,
			}
		)
		playerTab:CreateSection("Invisibility")
		playerTab:CreateToggle(
			{
				Name = "Invisible (Client)",
				CurrentValue = false,
				Flag = "inv",
				Callback = function(value)
					tbl12.Player.invisible = value
					if value then
						if not tbl.threads.inv then
							tbl.threads.inv = task.spawn(func27)
						end
					else
						func("inv")
					end
				end,
			}
		)
		playerTab:CreateSection("Protection")
		playerTab:CreateToggle(
			{
				Name = "Anti-Kick",
				CurrentValue = false,
				Flag = "ak",
				Callback = function(value)
					tbl12.Player.antiKick = value
					if value then
						func9()
					else
						func10()
					end
				end,
			}
		)
		playerTab:CreateToggle(
			{
				Name = "Anti-AFK",
				CurrentValue = false,
				Flag = "afk",
				Callback = function(value)
					tbl12.Player.antiAfk = value
					if value then
						if not tbl.threads.afk then
							tbl.threads.afk = task.spawn(func28)
						end
					else
						func("afk")
					end
				end,
			}
		)
		interfaceTab:CreateSection("Crosshair")
		interfaceTab:CreateToggle(
			{
				Name = "Custom Crosshair",
				CurrentValue = false,
				Flag = "xhair",
				Callback = function(value)
					tbl12.Interface.crosshair = value
					func29()
				end,
			}
		)
		interfaceTab:CreateDropdown(
			{
				Name = "Style",
				Options = {"Cross", "Dot", "Circle"},
				CurrentOption = {"Cross"},
				Flag = "xhair_style",
				Callback = function(value)
					tbl12.Interface.crosshairStyle = value[1]
					func29()
				end,
			}
		)
		interfaceTab:CreateColorPicker(
			{
				Name = "Color",
				Color = Color3.fromRGB(0, 255, 0),
				Flag = "xhair_col",
				Callback = function(value)
					tbl12.Interface.crosshairColor = value
					func29()
				end,
			}
		)
		interfaceTab:CreateSlider(
			{
				Name = "Size",
				Range = {2, 30},
				Increment = 1,
				CurrentValue = 8,
				Flag = "xhair_size",
				Callback = function(value)
					tbl12.Interface.crosshairSize = value
					func29()
				end,
			}
		)
		interfaceTab:CreateSlider(
			{
				Name = "Thickness",
				Range = {1, 5},
				Increment = 1,
				CurrentValue = 1,
				Flag = "xhair_thick",
				Callback = function(value)
					tbl12.Interface.crosshairThickness = value
					func29()
				end,
			}
		)
		interfaceTab:CreateSection("Watermark")
		interfaceTab:CreateToggle(
			{
				Name = "Show Watermark",
				CurrentValue = false,
				Flag = "wm",
				Callback = function(value)
					tbl12.Interface.watermark = value
					if value then
						if tbl12.Interface.watermarkGui then
							tbl12.Interface.watermarkGui:Destroy()
						end

						local c6r6_wm = Instance.new("ScreenGui")
						c6r6_wm.Name = "c6r6_wm"
						c6r6_wm.IgnoreGuiInset = true
						c6r6_wm.ResetOnSpawn = false
						c6r6_wm.Parent = CoreGui
						local frame = Instance.new("Frame", c6r6_wm)
						frame.Size = UDim2.fromOffset(220, 60)
						frame.Position = UDim2.fromOffset(10, 10)
						frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
						frame.BackgroundTransparency = 0.3
						frame.BorderSizePixel = 0
						Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)
						Instance.new("UIStroke", frame).Color = Color3.fromRGB(200, 60, 60)
						local textLabel = Instance.new("TextLabel", frame)
						textLabel.Size = UDim2.new(1, 0, 0, 20)
						textLabel.BackgroundTransparency = 1
						textLabel.Text = "c6r6 — Arsenal v6"
						textLabel.TextColor3 = Color3.fromRGB(200, 60, 60)
						textLabel.Font = Enum.Font.GothamBold
						textLabel.TextSize = 12
						local textLabel1 = Instance.new("TextLabel", frame)
						textLabel1.Size = UDim2.new(1, 0, 0, 16)
						textLabel1.Position = UDim2.fromOffset(0, 22)
						textLabel1.BackgroundTransparency = 1
						textLabel1.Text = "FPS: 60"
						textLabel1.TextColor3 = Color3.fromRGB(255, 255, 255)
						textLabel1.Font = Enum.Font.Gotham
						textLabel1.TextSize = 10
						local textLabel2 = Instance.new("TextLabel", frame)
						textLabel2.Size = UDim2.new(1, 0, 0, 16)
						textLabel2.Position = UDim2.fromOffset(0, 38)
						textLabel2.BackgroundTransparency = 1
						textLabel2.Text = "Ping: 0ms"
						textLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
						textLabel2.Font = Enum.Font.Gotham
						textLabel2.TextSize = 10
						tbl12.Interface.watermarkGui = c6r6_wm
						tbl12.Interface.fpsLabel = textLabel1
						tbl12.Interface.pingLabel = textLabel2

						if not tbl.threads.wm then
							tbl.threads.wm = task.spawn(func33)
						end
					else
						if tbl12.Interface.watermarkGui then
							tbl12.Interface.watermarkGui:Destroy()
							tbl12.Interface.watermarkGui = nil
						end
						func("wm")
					end
				end,
			}
		)
		miscTab:CreateSection("Sound")
		miscTab:CreateToggle(
			{
				Name = "Hit Sound",
				CurrentValue = false,
				Flag = "hs",
				Callback = function(value)
					tbl12.Misc.hitsound = value
					if value then
						if not tbl.threads.hs then
							tbl.threads.hs = task.spawn(func30)
						end
					else
						func("hs")
					end
				end,
			}
		)
		miscTab:CreateInput(
			{
				Name = "Hit Sound ID",
				CurrentValue = "rbxassetid://4660718646",
				PlaceholderText = "rbxassetid://",
				RemoveTextAfterFocusLost = false,
				Flag = "hs_id",
				Callback = function(value)
					tbl12.Misc.hitsoundId = value
				end,
			}
		)
		miscTab:CreateSlider(
			{
				Name = "Hit Sound Volume",
				Range = {0, 5},
				Increment = 0.1,
				CurrentValue = 1,
				Flag = "hs_vol",
				Callback = function(value)
					tbl12.Misc.hitsoundVolume = value
				end,
			}
		)
		miscTab:CreateSection("Performance")
		miscTab:CreateToggle(
			{
				Name = "FPS Boost",
				CurrentValue = false,
				Flag = "fps",
				Callback = function(value)
					tbl12.Misc.fpsBoost = value
					if value then
						if not tbl.threads.fps then
							tbl.threads.fps = task.spawn(func31)
						end
					else
						func("fps")
					end
				end,
			}
		)
		miscTab:CreateSection("Chat")
		miscTab:CreateToggle(
			{
				Name = "Chat Spam",
				CurrentValue = false,
				Flag = "chat",
				Callback = function(value)
					tbl12.Misc.chatSpam = value
					if value then
						if not tbl.threads.chat then
							tbl.threads.chat = task.spawn(func32)
						end
					else
						func("chat")
					end
				end,
			}
		)
		miscTab:CreateInput(
			{
				Name = "Chat Message",
				CurrentValue = "c6r6",
				PlaceholderText = "message",
				RemoveTextAfterFocusLost = false,
				Flag = "chat_msg",
				Callback = function(value)
					tbl12.Misc.chatMessage = value
				end,
			}
		)
		miscTab:CreateSlider(
			{
				Name = "Chat Rate",
				Range = {0.5, 10},
				Increment = 0.5,
				CurrentValue = 2,
				Flag = "chat_rate",
				Callback = function(value)
					tbl12.Misc.chatRate = value
				end,
			}
		)
		miscTab:CreateSection("Mod Check")
		miscTab:CreateToggle(
			{
				Name = "Auto-Kick on Mod",
				CurrentValue = false,
				Flag = "mod_check",
				Callback = function(value)
					tbl12.Misc.modCheck = value
					if value then
						if not tbl.threads.mod then
							tbl.threads.mod = task.spawn(func39)
						end
					else
						func("mod")
					end
				end,
			}
		)
		miscTab:CreateSection("Redeem")
		miscTab:CreateButton(
			{
				Name = "Redeem All Codes",
				Callback = function()
					func40()
				end,
			}
		)
		miscTab:CreateSection("Server")
		miscTab:CreateButton(
			{
				Name = "Rejoin",
				Callback = function()
					TeleportService:Teleport(game.PlaceId, LocalPlayer)
				end,
			}
		)
		miscTab:CreateButton(
			{
				Name = "Server Hop",
				Callback = function()
					local tbl = {}
					local ok, result = pcall(function()
						return
							game:HttpGet(
								"https://games.roblox.com/v1/games/"
									.. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
							)
					end)

					if ok and result then
						local ok1, result1 = pcall(function()
							return HttpService:JSONDecode(result)
						end)
						if ok1 and result1 then
							for _, v1 in ipairs(result1.data or {}) do
								if v1.playing < v1.maxPlayers then
									if v1.id ~= game.JobId then
										table.insert(tbl, v1.id)
									end
								end
							end
						end
					end

					if #tbl > 0 then
						pcall(function()
							TeleportService:TeleportToPlaceInstance(
								game.PlaceId,
								tbl[math.random(1, #tbl)],
								LocalPlayer
							)
						end)
					end
				end,
			}
		)
		miscTab:CreateSection("Session")
		miscTab:CreateButton(
			{
				Name = "Print Stats",
				Callback = function()
					local floor = math.floor
					local v1 = os.clock()
					local v2 = floor(v1 - tbl12.Session.startTime)
					print(
						string.format(
							"[c6r6] kills=%d deaths=%d uptime=%ds",
							tbl12.Session.kills,
							tbl12.Session.deaths,
							v2
						)
					)
				end,
			}
		)
		miscTab:CreateButton(
			{
				Name = "Reset Stats",
				Callback = function()
					tbl12.Session.kills = 0
					tbl12.Session.deaths = 0
					tbl12.Session.startTime = os.clock()
				end,
			}
		)

		function tbl.Unload()
			if tbl.destroyed then
				return
			end

			tbl.destroyed = true

			for k in pairs(tbl.threads) do
				if tbl.threads[k] then
					pcall(task.cancel, tbl.threads[k])
					tbl.threads[k] = nil
				end
			end

			for _, cleanup in ipairs(tbl.cleanups) do
				pcall(cleanup)
			end

			for _, conn in ipairs(tbl.conns) do
				pcall(function()
					conn:Disconnect()
				end)
			end

			pcall(func6)
			pcall(func8)
			pcall(func10)
			pcall(func14)
			pcall(func19)
			pcall(function()
				if tbl12.Interface.crosshairGui then
					tbl12.Interface.crosshairGui:Destroy()
				end
			end)
			pcall(function()
				if tbl12.Interface.watermarkGui then
					tbl12.Interface.watermarkGui:Destroy()
				end
			end)
			pcall(function()
				for k in pairs(tbl12.ESP.objs) do
					func35(k)
				end
			end)
			pcall(func25)
			pcall(function()
				Window:Destroy()
			end)

			if getgenv().c6r6Arsenal == tbl then
				getgenv().c6r6Arsenal = nil
			end
		end

		print("[c6r6] arsenal v6 ready")
		return
	end
end

return warn("[c6r6] Rayfield load failed.")
print("tmz c un gros flockoooooooooooooooooooooooooooooooooooooooooooooooooooooo")
