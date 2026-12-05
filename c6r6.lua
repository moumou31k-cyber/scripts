-- je deobfusque mon propre script et alors
if (getgenv().c6r6Loader and getgenv().c6r6Loader.Unload) then
    pcall(getgenv().c6r6Loader.Unload)
end
if not game:IsLoaded() then
    game.Loaded:Wait()
end
local v1 = {
    {
        ["id"] = "rivals",
        ["name"] = "Rivals",
        ["file"] = "rivals.lua",
        ["placeIds"] = {17625359962},
    },
    {
        ["id"] = "arsenal",
        ["name"] = "Arsenal",
        ["file"] = "arsenal.lua",
        ["placeIds"] = {286090429},
    },
    {
        ["id"] = "mm2",
        ["name"] = "MM2",
        ["file"] = "mm2.lua",
        ["placeIds"] = {142823291},
    },
    {
        ["id"] = "sniper-arena",
        ["name"] = "Sniper Arena",
        ["file"] = "sniper-arena.lua",
        ["placeIds"] = {621129760},
    },
    {
        ["id"] = "steal-egg",
        ["name"] = "Steal An Egg",
        ["file"] = "steal-an-egg.lua",
        ["placeIds"] = {107778070777162},
    },
    {
        ["id"] = "flick",
        ["name"] = "Flick",
        ["file"] = "flick.lua",
        ["placeIds"] = {136801880565837},
    },
    {
        ["id"] = "universal",
        ["name"] = "Universal",
        ["file"] = "universal.lua",
        ["placeIds"] = {},
    },
}
local function v2()
    for v13, v14 in ipairs(v1) do
        for v15, v16 in ipairs(v14.placeIds) do
            if (game.PlaceId == v16) then
                return v14
            end
        end
    end
    return nil
end
local v3 = {
    ["connections"] = {},
    ["destroyed"] = false,
    ["loaded"] = false,
}
getgenv().c6r6Loader = v3
local function v4(v17)
    local v18, v19 = pcall(game.HttpGetAsync, game, v17)
    if (v18 and (type(v19) == "string") and (#v19 > (0))) then
        return v19
    end
    for v20, v21 in ipairs({getgenv().syn and getgenv().syn.request, getgenv().fluxus and getgenv().fluxus.request, getgenv().http and getgenv().http.request, getgenv().request}) do
        if (type(v21) == "function") then
            local v22
            local v23
            v22 = nil
            v23 = nil
            v22, v23 = pcall(v21, {["Url"] = v17, ["Method"] = "GET"})
            if (v22 and v23 and v23.Body and (#v23.Body > (0))) then
                return v23.Body
            end
        end
    end
    return nil
end
local v5 = v4("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua")
if not v4("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua") then
    return warn("[c6r6] Fluent fetch failed.")
end
local v6, v7 = pcall(loadstring(v5))
if (not v6 or not v7) then
    return warn("[c6r6] Fluent load failed.")
end
local v8 = v7:CreateWindow({["Title"] = "c6r6", ["SubTitle"] = "v6.0", ["TabWidth"] = 160, ["Size"] = UDim2.fromOffset(600, 480), ["Acrylic"] = true, ["Theme"] = "Dark", ["MinimizeKey"] = Enum.KeyCode.RightShift})
local v9 = {["Load"] = v7:CreateWindow({["Title"] = "c6r6", ["SubTitle"] = "v6.0", ["TabWidth"] = 160, ["Size"] = UDim2.fromOffset(600, 480), ["Acrylic"] = true, ["Theme"] = "Dark", ["MinimizeKey"] = Enum.KeyCode.RightShift}):AddTab({["Title"] = "Load", ["Icon"] = "play"}), ["Config"] = v8:AddTab({["Title"] = "Config", ["Icon"] = "settings"}), ["Discord"] = v8:AddTab({["Title"] = "Discord", ["Icon"] = "message-circle"}), ["About"] = v8:AddTab({["Title"] = "About", ["Icon"] = "info"})}
local v10 = v2()
local function v11(v24)
    local v25
    local v26
    local v27
    local v28
    local v29
    if v3.loaded then
        v7:Notify({["Title"] = "c6r6", ["Content"] = "A module is already loaded.", ["Duration"] = 4})
        return false
    end
    v7:Notify({["Title"] = "c6r6", ["Content"] = "Loading " .. v24.name .. "...", ["Duration"] = 3})
    v25 = v4(v41 .. v24.file)
    if not v25 then
        v7:Notify({["Title"] = "c6r6", ["Content"] = "Could not fetch " .. v24.file, ["Duration"] = 5})
        return false
    end
    v26, v27 = loadstring(v25)
    if not v26 then
        v7:Notify({["Title"] = "c6r6", ["Content"] = "Syntax error in " .. v24.file, ["Duration"] = 6})
        warn("[c6r6] " .. tostring(v27))
        return false
    end
    v28, v29 = pcall(v26)
    if not v28 then
        v7:Notify({["Title"] = "c6r6", ["Content"] = v24.name .. " threw an error", ["Duration"] = 6})
        warn("[c6r6] " .. tostring(v29))
        return false
    end
    v3.loaded = true
    v8:Destroy()
    return true
end
if v2() then
    v9.Load:AddParagraph({["Title"] = "Detected Game", ["Content"] = v10.name .. " · PlaceId " .. tostring(game.PlaceId)})
    v9.Load:AddButton({
        ["Title"] = "Load " .. v10.name,
        ["Description"] = "Recommended module for this game",
        ["Callback"] = function()
            v11(v10)
        end,
    })
else
    v9.Load:AddParagraph({["Title"] = "No game detected", ["Content"] = "PlaceId " .. tostring(game.PlaceId) .. " is not mapped. Pick a module below, or use Universal."})
end
v9.Load:AddParagraph({["Title"] = (v10 and "All Modules") or "Available Modules", ["Content"] = (v10 and "Other scripts below. Loading a second module will not stack — one at a time.") or "Pick the script that matches the game you're in."})
for v30, v31 in ipairs(v1) do
    local v32
    v32 = v10 and (v31.id == v10.id)
    v9.Load:AddButton({
        ["Title"] = v31.name .. ((v32 and " (detected)") or ""),
        ["Description"] = v31.file .. ((v32 and " · recommended") or ""),
        ["Callback"] = function()
            v11(v31)
        end,
    })
end
v9.Config:AddParagraph({["Title"] = "Quick Launch", ["Content"] = "Load any module regardless of the current PlaceId."})
for v33, v34 in ipairs(v1) do
    local v35
    v35 = v10 and (v34.id == v10.id)
    v9.Config:AddButton({
        ["Title"] = "Load " .. v34.name .. ((v35 and " (detected)") or ""),
        ["Callback"] = function()
            v11(v34)
        end,
    })
end
v9.Config:AddParagraph({["Title"] = "Keybind", ["Content"] = "RightShift toggles the window."})
v9.Discord:AddButton({
    ["Title"] = "Copy Discord invite",
    ["Callback"] = function()
        if getgenv().setclipboard or getgenv().toclipboard then
            pcall(getgenv().setclipboard or getgenv().toclipboard, v42)
            v7:Notify({["Title"] = "c6r6", ["Content"] = "Invite copied.", ["Duration"] = 3})
        else
            v7:Notify({["Title"] = "c6r6", ["Content"] = v42, ["Duration"] = 6})
        end
    end,
})
v9.Discord:AddParagraph({["Title"] = "Invite", ["Content"] = "https://discord.gg/n9vcsTdce"})
v9.About:AddParagraph({["Title"] = "c6r6", ["Content"] = "Version 6.0"})
v9.About:AddParagraph({["Title"] = "Modules", ["Content"] = "rivals, arsenal, mm2, sniper-arena, steal-an-egg, flick, universal"})
v8:SelectTab(1)
local v12 = game:GetService("UserInputService")
v3.connections[#v3.connections + 1] = game:GetService("UserInputService").InputBegan:Connect(function(v36, v37)
    if ((v36.KeyCode == Enum.KeyCode.RightShift) and not v43) then
        pcall(function()
            if (v8.Enabled ~= nil) then
                v8.Enabled = not v8.Enabled
            end
        end)
    end
end)
v3.connections[#v3.connections + 1] = v12.InputEnded:Connect(function(v38)
end)
v3.Unload = function()
    if v3.destroyed then
    end
    v3.destroyed = true
    for v39, v40 in ipairs(v3.connections) do
        pcall(function()
            v40:Disconnect()
        end)
    end
    pcall(function()
        v8:Destroy()
    end)
    if (getgenv().c6r6Loader == v3) then
        getgenv().c6r6Loader = nil
    end
end
print("[c6r6] loader ready, PlaceId=" .. tostring(game.PlaceId) .. ((v10 and (" — detected: " .. v10.name)) or " — no match"))
