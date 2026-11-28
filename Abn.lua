-- AbN v3.20+ChessLands+Fishing+Plant, no Garden (Rayfield Gen 2)
-- Nov 27: Jump tab added (Daniel's ask) — auto-farm v1.8 as Rayfield
-- controls (AUTO INCOME / AUTO PREMIUM / AUTO BONUS, PINNED SPOTS,
-- TP HOME); WalkSpeed slider, INSTANT PROMPT and ANTI-AFK removed.
-- "mods" tab renamed "Mods".
-- Nov 27: tabs reshaped (Daniel's ask) — Visuals + Combat merged
-- into Movement, renamed "mods"; Bid tab removed (bid-auto v1.5
-- core deleted, do not run standalone bid-auto-v1.5.lua); Forest
-- GRAB / PLOT / VARIANTS controls removed — the farm is chop-only
-- now, grabOn can never turn on.
-- Renamed AbN (Daniel's ask, Nov 27). Plant tab added: the plant
-- v1.4 scripts (sled-farm v1.13 + shop-auto-buy v1.13) live in the
-- Plant tab as Rayfield controls now — AUTO FARM / AUTO BUY toggles,
-- status labels, PICK ITEMS / STOCK NOW buttons. The shop picker is
-- still a custom floating panel (Rayfield dropdowns strand on Delta).
-- v3.20+ChessLands+Fishing: Fishing tab added (Nov 16) - the Gone
-- Fishing v4.33 core as 4 Rayfield toggles (AUTO FISH, FULL BRIGHT,
-- HIDE BOAT GUI, NOCLIP). Standalone Gone Fishing GUI removed;
-- the fishing core is initFishing(). Delete v3.20+ChessLands.
-- v3.20+ChessLands: Forest Zone 12 ChessLands added (probe Nov 15).
-- Zone name is ChessLands (Map.Areas.ChessLands, end Z=-4249.3, band
-- DreamLands end -3849.3 to -4249.3). Trees: Checker, Queen, Pawn,
-- King, Rook, Bishop (all Zone=ChessLands, 20 trees). Delete v3.20.
-- v3.20: Garden shop picker replaces the Rayfield
-- dropdowns (Daniel's screenshots, Nov 9). The SEEDS
-- dropdown would not collapse once opened, the EGGS
-- dropdown could not be reached, and the menu X would
-- not minimise. Cause (console + live Rayfield source):
-- Rayfield's dropdown option-click handler throws a
-- Plugin capability error on Delta at its
-- Dropdown.List:GetChildren() call, which aborts the
-- handler before its Debounce flag is reset - so the
-- dropdown is stranded open and its header tap is
-- ignored. Fix: the SEEDS/EGGS dropdowns are gone.
-- PICK SEEDS / PICK EGGS buttons open a custom picker
-- panel (plain GuiObjects in gethui, above Rayfield)
-- with tap-to-toggle rows (checkmark + green tint),
-- a DONE button and a drag-by-title bar. It never
-- calls GetChildren() on a CoreGui instance, so it
-- cannot hit that bug. refreshDropdowns is now
-- refreshShopLists (rebuilds the catalogs + the picker
-- rows). Delete v3.19 in Delta; run v3.20.
--
-- Mod Menu v3.19 (Rayfield Gen 2)
-- v3.19: Garden shop dropdowns (Daniel's report, Nov 9:
-- "dropdowns and some of the buttons are not working
-- correctly"). Root cause: the SEEDS/EGGS dropdowns were
-- created EMPTY and only filled by Refresh, and the
-- startup filled them once the shop REMOTES appeared -
-- but the catalog folders (SeedPacks/Eggs) can stream
-- in AFTER the remotes, so that one fill ran on empty
-- folders and the dropdowns stayed empty (nothing to
-- pick, so BUY SELECTED did nothing). Fix: the
-- dropdowns are now created WITH whatever the catalogs
-- already hold (the Combat target dropdown pattern),
-- and the startup keeps re-filling them every 2s for
-- up to 60s until at least one catalog is populated.
-- REFRESH SHOP LIST now logs the counts it found
-- ("Shop list refreshed - N seeds, M eggs.") so it is
-- obvious whether it worked. refreshDropdowns() returns
-- the two counts.
--
-- Delete v3.18 in Delta; run v3.19.
--
-- Mod Menu v3.18 (Rayfield Gen 2)
-- v3.18: Bid tab MAX BID (Daniel's correction, Nov 9).
-- The cap is a SAFETY cutoff only - it does NOT change
-- which option the bot picks. Bidding is exactly as
-- before (BID LEVEL option if affordable, else smallest
-- affordable); AFTER picking, if the amount reaches the
-- $10T cap it PASSES instead of bidding, so it never
-- keeps bidding up and spending all his money. The
-- BidRejected retry still never goes over the cap
-- (pickHigherOption keeps the < maxBid filter).
--
-- Delete v3.17 in Delta; run v3.18.
--
-- Mod Menu v3.17 (Rayfield Gen 2)
-- v3.17: Bid tab MAX BID (Daniel's call, Nov 9) - the
-- cap is now $10T: it passes when a bid reaches 10T or
-- more (bid only if amount < maxBid). Default maxBid =
-- 10,000,000,000,000. Buttons rescaled to the trillion
-- scale: -1T / -100B / +100B / +1T.
--
-- Delete v3.16 in Delta; run v3.17.
--
-- Mod Menu v3.16 (Rayfield Gen 2)
-- v3.16: Bid tab (Daniel's ask, Nov 9) - MAX BID cap.
-- A set amount on how high the bot bids before passing:
-- it never fires a bid over the cap. MAX BID label +
-- -1B / -100M / +100M / +1B buttons (default $1B).
-- The cap filters pickOption and the BidRejected retry
-- (pickHigherOption); when every affordable option is
-- over the cap it passes with "over the max bid".
--
-- Delete v3.15 in Delta; run v3.16.
--
-- Mod Menu v3.15 (Rayfield Gen 2)
-- v3.15: Garden shop (Daniel's ask, Nov 9) - teleport
-- to the shop to buy. Fires the shop button's own
-- remote, sniffed from Daniel's Cobalt log:
-- ReplicatedStorage.Remotes.Teleport:FireServer("Buy").
-- The server confirms with a ("Done", Vector3) push.
-- BUY SELECTED and AUTO BUY teleport to the shop first,
-- then buy, and STAY there (rake/crow paused) until all
-- picked eggs and seeds are bought. If the teleport
-- fails, it buys from where it stands (the buy remotes
-- have no proximity check). Throttled to one teleport
-- attempt per 8s.
--
-- Delete v3.14 in Delta; run v3.15.
--
-- Mod Menu v3.14 (Rayfield Gen 2)
-- v3.14: Garden (Daniel's ask, Nov 9) - when the piles
-- run dry, teleport to base instead of walking to the
-- Pin. Fires the base button's own remote, sniffed from
-- Daniel's Cobalt log: ReplicatedStorage.Remotes.Teleport
-- :FireServer("Base"); the server confirms with a
-- ("Done", Vector3) push. Waits up to 5s for Done, then
-- walks to the Pin only if still far (teleport failed or
-- base is not the Pin). One teleport attempt per 8s.
--
-- Delete v3.13 in Delta; run v3.14.
--
-- Mod Menu v3.13 (Rayfield Gen 2)
-- v3.13: Garden changes (Daniel's ask, Nov 9):
--   * Halloween shop REMOVED from the Garden tab shop.
--   * BUY SELECTED and AUTO BUY now buy ALL copies in
--     stock of each picked item, as fast as the 0.2s
--     debounce allows (not just 1 per item).
--   * Rake and crow PAUSE while the shop is buying.
--   * When both AUTO RAKE and AUTO SCARE are on, rake
--     has priority; when no leaf piles are available the
--     character goes to the pinned Pin and farms crows.
--
-- Delete v3.12 in Delta; run v3.13.
--
-- Mod Menu v3.12 (Rayfield Gen 2)
-- v3.12: Garden tab shop (Daniel's ask, Nov 9) - a
-- buy-from-shop section in the Garden tab: SEEDS / EGGS /
-- HALLOWEEN multi-pick dropdowns, BUY SELECTED button,
-- AUTO BUY toggle, REFRESH SHOP LIST button. Cash only
-- (SeedShop / EggShop FireServer("Buy", id), Halloween
-- EventShop InvokeServer("Buy", id)); NEVER Robux -
-- MainShop and the restock purchase are never touched,
-- and the rake/scarecrow shop has no buy protocol in
-- Daniel's dumps so it is not built. Catalogs are
-- discovered at runtime (SeedPacks / Eggs / Halloween
-- State), never hardcoded. AUTO BUY buys each picked
-- item once per restock cycle. The shop core lives in
-- its own initGardenShop() function.
--
-- Delete v3.11 in Delta; run v3.12.
--
-- Mod Menu v3.11 (Rayfield Gen 2)
-- v3.11: Bid tab (Daniel's ask, Nov 8) - the whole bid-auto
-- v1.5 (AUTO BID with the $/s gate Level 1 no grade, AUTO
-- COLLECT, JOIN TABLES) merged in as a Rayfield tab. The
-- standalone bid-auto-v1.5.lua is superseded by this tab;
-- do not run both. All three Bid toggles start OFF, never
-- persisted. Tables game only - in any other game the bid
-- remotes never stream in and the tab sits idle.
--
-- Delete v3.10 in Delta; run v3.11.
--
-- Mod Menu v3.10 (Rayfield Gen 2)
-- v3.7: Forest tab — the whole zone farm v1.21 (ZONE / AUTO FARM /
-- AUTO SWING / AURA / PROMPT / GRAB / PLOT / VARIANTS) merged in as a
-- Rayfield tab. Base is v3.6, which is v3.5 plus the Rayfield download
-- retry (same features). The standalone zone-farm script is superseded
-- by this tab; do not run both at once (two farmers, one character).
--
-- Delete v3.5 and v3.6 in Delta; run v3.7.
--
-- v3.8: Speed Bypass float fix (Daniel's report). The LinearVelocity
-- held Y velocity at its last sample every frame, so it fought
-- gravity whenever the character ran off a ledge or down a slope
-- and the character hovered. The Heartbeat now checks
-- humanoid.FloorMaterial: Air (airborne) turns the constraint off
-- (MaxForce 0) so gravity works normally; grounded keeps the boost.
-- Momentum is preserved in the air (velocity is not reset), so the
-- character keeps their speed through the air and just stops
-- gaining more until they land.
--
-- Delete v3.7 in Delta; run v3.8.
--
-- v3.9: tabs trimmed (Daniel's ask). Teleports, Automation and Misc
-- tabs are gone; the Forest tab moves before Settings; Anti-AFK
-- moves into the Settings tab (same Flag MM_AntiAFK, so a saved
-- Anti-AFK setting carries over). Instant Proximity, Radius
-- Multi-Pickup, Auto-Collect and Auto-Upgrade lose their toggles
-- with their tabs — their logic functions stay in the file but are
-- never triggered, and Stop Everything still turns them off.
-- Remaining tabs: Movement, Visuals, Combat, Forest, Settings.
--
-- Delete v3.9 in Delta; run v3.10.
-- Full conversion of mod-menu v2.4-fixed2: every feature carried over,
-- only the GUI layer changed - custom frames/categories replaced by a
-- Rayfield window (same library as the seed farm). Feature logic is the
-- v2.4 code verbatim wherever possible.
print("[AbN] v3.20+ChessLands+Fishing+Plant+Jump (Rayfield) loading...")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer

local Config = {
    Movement = {
        NoClip = false,
        WalkSpeed = 50,
        PhysicsSpeed = 34,
    },
    ESP = {
        Players = false,
        PlayerBases = false,
    },
    Hitbox = {
        Enabled = false,
        Size = 10,
    },
    Combat = {
        AttackCooldown = 0.05,
    },
    AutoCollect = {
        TickRate = 0.4,
    },
    UI = {
        ThemeIndex = 1,
    },
}

local featureToggles = {} -- Rayfield handles, filled by the GUI section (for Stop Everything)
local fishingStopAll = nil -- assigned by initFishing(); Stop Everything backstop
local plantStopAll = nil -- assigned at the end; Stop Everything backstop
local jumpStopAll = nil -- assigned at the end; Stop Everything backstop

local toggles = {
    speedBoost = false,
    infiniteJump = false,
    autoBatToggled = false,
    instantProximity = false,
    multiPrompt = false,
    speedBypassCFrame = false,
    antiAFK = false,
    autoCollect = false,
}

local State = {
    noClipParts = {},
    playerESPObjects = {},
    playerConnections = {},
    originalHoldDurations = {},
    savedPositions = { [1] = nil, [2] = nil, [3] = nil },
    selectedSlots = {},
    lastAttackTime = 0,
    currentTarget = "[Closest Player]",
    loops = {},
    connections = {},
}

local MONEY_TARGETS = {
    ["collectpart"] = true, ["cash"] = true, ["money"] = true, ["gold"] = true,
    ["coin"] = true, ["coins"] = true, ["diamond"] = true, ["diamonds"] = true,
    ["gem"] = true, ["gems"] = true, ["ruby"] = true, ["rubies"] = true,
    ["dollar"] = true, ["dollars"] = true, ["bill"] = true, ["bills"] = true,
    ["point"] = true, ["points"] = true, ["token"] = true, ["tokens"] = true,
    ["bag"] = true, ["briefcase"] = true, ["currency"] = true, ["loot"] = true,
    ["drop"] = true, ["crystal"] = true, ["crystals"] = true,
}

local physicsAttachment = nil
local physicsVelocityConstraint = nil

local function safeDisconnect(connection)
    if connection then
        pcall(function()
            if connection.Disconnect then
                connection:Disconnect()
            end
        end)
    end
end

local function safeDestroy(instance)
    if instance and instance.Destroy then
        pcall(function()
            instance:Destroy()
        end)
    end
end

-- Clean up a previous execution's loops/connections before starting fresh
local _envStore = (type(getgenv) == "function" and getgenv()) or _G
if _envStore.__ModMenuCleanup then
    pcall(_envStore.__ModMenuCleanup)
    _envStore.__ModMenuCleanup = nil
end

-- Settings that survive re-executes (slider values, teleport slots)
local function persistSetting(key, value)
    _envStore.__ModMenuSettings = _envStore.__ModMenuSettings or {}
    _envStore.__ModMenuSettings[key] = value
end

local function getPersistedSetting(key, fallback)
    if key == nil then return fallback end
    local s = _envStore.__ModMenuSettings
    if s and s[key] ~= nil then return s[key] end
    return fallback
end

-- restore saved teleport slots from the last run
do
    local slots = getPersistedSetting("teleportSlots", nil)
    if slots then
        for i = 1, 3 do
            if slots[i] then State.savedPositions[i] = slots[i] end
        end
    end
end

local function GetCharacter()
    return player and player.Character
end

local function GetRoot(character)
    if not character then return nil end
    return character:FindFirstChild("HumanoidRootPart")
end

local function GetHumanoid(character)
    if not character then return nil end
    return character:FindFirstChildOfClass("Humanoid")
end

local function applyNoClipPass()
    local character = GetCharacter()
    if not character then return end
    for _, object in ipairs(character:GetDescendants()) do
        if object:IsA("BasePart") then
            if State.noClipParts[object] == nil then
                State.noClipParts[object] = object.CanCollide
            end
            object.CanCollide = false
        end
    end
end

local function SetNoClip(enabled)
    Config.Movement.NoClip = enabled
    if enabled then
        applyNoClipPass() -- instant: no waiting for the first physics step
    else
        for part, originalState in pairs(State.noClipParts) do
            if part and part.Parent then
                part.CanCollide = originalState
            end
        end
        table.clear(State.noClipParts)
    end
end

local function SetupPhysicsObjects(root)
    if not root then return end

    if not physicsAttachment or physicsAttachment.Parent ~= root then
        if physicsAttachment then safeDestroy(physicsAttachment) end
        physicsAttachment = Instance.new("Attachment")
        physicsAttachment.Name = "SafeMoveAttachment"
        physicsAttachment.Parent = root
    end

    if not physicsVelocityConstraint or physicsVelocityConstraint.Parent ~= root then
        if physicsVelocityConstraint then safeDestroy(physicsVelocityConstraint) end
        physicsVelocityConstraint = Instance.new("LinearVelocity")
        physicsVelocityConstraint.Name = "SafeMoveVelocity"
        physicsVelocityConstraint.Attachment0 = physicsAttachment
        physicsVelocityConstraint.MaxForce = 0
        physicsVelocityConstraint.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
        physicsVelocityConstraint.VectorVelocity = Vector3.new(0, 0, 0)
        physicsVelocityConstraint.Parent = root
    end
end

--============================================================================
-- MOVEMENT logic
--============================================================================
local speedValueWalk = getPersistedSetting("WalkSpeed", 50)
Config.Movement.PhysicsSpeed = getPersistedSetting("PhysicsSpeed", 34)

local function resetWalkSpeed()
    local hum = GetHumanoid(GetCharacter())
    if hum then
        hum.WalkSpeed = toggles.speedBoost and speedValueWalk or 16
    end
end

-- constant loop: while Speed Boost is on, the run speed is re-applied
-- every frame, so the game (state changes, tools, scripts) can never
-- reset WalkSpeed back down in between one-shot sets
State.connections.speedLoop = RunService.Heartbeat:Connect(function()
    if not toggles.speedBoost then return end
    local hum = GetHumanoid(GetCharacter())
    if hum and hum.WalkSpeed ~= speedValueWalk then
        hum.WalkSpeed = speedValueWalk
    end
end)

State.connections.infiniteJump = UserInputService.JumpRequest:Connect(function()
    if toggles.infiniteJump then
        local character = GetCharacter()
        local humanoid = GetHumanoid(character)
        if humanoid then
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

local function setSpeedBypass(on)
    toggles.speedBypassCFrame = on
    if on then
        local root = GetRoot(GetCharacter())
        SetupPhysicsObjects(root)

        if State.connections.speedCFrame then
            State.connections.speedCFrame:Disconnect()
            State.connections.speedCFrame = nil
        end

        State.connections.speedCFrame = RunService.Heartbeat:Connect(function()
            -- the aimbot owns the shared LinearVelocity while active; don't fight it
            if toggles.autoBatToggled then return end

            local character = GetCharacter()
            local activeRoot = GetRoot(character)
            local humanoid = GetHumanoid(character)

            if activeRoot and humanoid and humanoid.MoveDirection.Magnitude > 0 then
                if humanoid.FloorMaterial == Enum.Material.Air then
                    -- Airborne: the constraint holds Y velocity at its
                    -- last sample and fights gravity, so the character
                    -- floats off ledges and slopes. Turn it off until
                    -- grounded again; momentum is preserved, so the
                    -- character keeps their speed through the air.
                    if physicsVelocityConstraint then
                        physicsVelocityConstraint.MaxForce = 0
                    end
                else
                    SetupPhysicsObjects(activeRoot)
                    if physicsVelocityConstraint then
                        physicsVelocityConstraint.MaxForce = 999999
                        local yVel = activeRoot.AssemblyLinearVelocity.Y
                        physicsVelocityConstraint.VectorVelocity = Vector3.new(
                            humanoid.MoveDirection.X * Config.Movement.PhysicsSpeed,
                            yVel,
                            humanoid.MoveDirection.Z * Config.Movement.PhysicsSpeed
                        )
                    end
                end

            elseif activeRoot and physicsVelocityConstraint then
                physicsVelocityConstraint.MaxForce = 0
            end
        end)
    else
        if State.connections.speedCFrame then
            State.connections.speedCFrame:Disconnect()
            State.connections.speedCFrame = nil
        end
        if physicsVelocityConstraint then
            physicsVelocityConstraint.MaxForce = 0
        end
    end
end

State.connections.charAdded = player.CharacterAdded:Connect(function(character)
    table.clear(State.noClipParts) -- old character's parts are gone; fresh scan repopulates
    local root = character:WaitForChild("HumanoidRootPart", 5)
    local humanoid = character:WaitForChild("Humanoid", 5)
    if root then SetupPhysicsObjects(root) end
    if humanoid then
        humanoid.WalkSpeed = toggles.speedBoost and speedValueWalk or 16
    end
end)

-- constant loop: every physics frame, so nothing (state changes, game
-- scripts, freshly streamed parts) can re-enable a collision in between
State.connections.noClipLoop = RunService.Stepped:Connect(function()
    if not Config.Movement.NoClip then return end
    applyNoClipPass()
end)

--============================================================================
-- PLAYER ESP logic
--============================================================================
local function RemovePlayerESP(playerTarget)
    local data = State.playerESPObjects[playerTarget]
    if not data then return end
    State.playerESPObjects[playerTarget] = nil
    if data.Highlight then safeDestroy(data.Highlight) end
    if data.Billboard then safeDestroy(data.Billboard) end
end

local function CreatePlayerESP(playerTarget)
    if playerTarget == player then return end

    local character = playerTarget.Character
    if not character then return end

    RemovePlayerESP(playerTarget)

    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return end

    local highlight = Instance.new("Highlight")
    highlight.Name = "CustomYellowHighlight"
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.FillColor = Color3.fromRGB(255, 255, 0)
    highlight.OutlineColor = Color3.fromRGB(255, 255, 0)
    highlight.FillTransparency = 0.25
    highlight.Parent = character

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "CustomOrangeBillboard"
    billboard.Size = UDim2.fromOffset(200, 40)
    billboard.StudsOffset = Vector3.new(0, 4.0, 0)
    billboard.AlwaysOnTop = true
    billboard.Adornee = root
    billboard.Parent = character

    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.fromRGB(255, 120, 0)
    label.TextStrokeColor3 = Color3.new(0, 0, 0)
    label.TextStrokeTransparency = 0.5
    label.Font = Enum.Font.GothamBold
    label.TextScaled = true
    label.Text = "👤 " .. playerTarget.Name
    label.Parent = billboard

    State.playerESPObjects[playerTarget] = {
        Highlight = highlight,
        Billboard = billboard,
        Label = label,
        Root = root,
        Character = character,
    }
end

local function StartESPUpdater()
    if State.loops.espUpdater then return end
    State.loops.espUpdater = task.spawn(function()
        while Config.ESP.Players do
            local myRoot = GetRoot(GetCharacter())
            for target, data in pairs(State.playerESPObjects) do
                if not target.Parent or not data.Character.Parent or not data.Root.Parent then
                    RemovePlayerESP(target)
                else
                    local txt
                    if myRoot then
                        local dist = math.floor((myRoot.Position - data.Root.Position).Magnitude)
                        txt = string.format("👤 %s [%d studs]", target.Name, dist)
                    else
                        txt = "👤 " .. target.Name
                    end
                    if data.Label.Text ~= txt then
                        data.Label.Text = txt
                    end
                end
            end
            task.wait(0.15)
        end
        State.loops.espUpdater = nil
    end)
end

local function AttachPlayerESP(playerTarget)
    if playerTarget == player then return end

    if State.playerConnections[playerTarget] then
        State.playerConnections[playerTarget]:Disconnect()
        State.playerConnections[playerTarget] = nil
    end

    if playerTarget.Character and Config.ESP.Players and not State.playerESPObjects[playerTarget] then
        task.spawn(CreatePlayerESP, playerTarget)
    end

    State.playerConnections[playerTarget] = playerTarget.CharacterAdded:Connect(function(character)
        if character:WaitForChild("HumanoidRootPart", 5) and Config.ESP.Players then
            CreatePlayerESP(playerTarget)
        end
    end)
end

for _, p in ipairs(Players:GetPlayers()) do
    AttachPlayerESP(p)
end

State.connections.playerAddedESP = Players.PlayerAdded:Connect(AttachPlayerESP)
State.connections.playerRemovingESP = Players.PlayerRemoving:Connect(function(target)
    RemovePlayerESP(target)
    if State.playerConnections[target] then
        State.playerConnections[target]:Disconnect()
        State.playerConnections[target] = nil
    end
end)

local function setPlayerESP(on)
    Config.ESP.Players = on
    if on then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= player and p.Character and not State.playerESPObjects[p] then
                task.spawn(CreatePlayerESP, p)
            end
        end
        StartESPUpdater()
    else
        for target in pairs(State.playerESPObjects) do
            RemovePlayerESP(target)
        end
    end
end

--============================================================================
-- BASE ESP logic (Base Name ESP engine - replaces the old blue
-- prompt markers. Occupied secret-room bases with the OWNER'S NAME,
-- event-driven: markers paint the frame content streams in. Markers
-- ride on each base's entrance at map level.)
--============================================================================
local baseEspOn = false
local baseMarkers = {} -- [room] = {bb, label, anchor, roomPart, ownerResolved}
local baseNameCache = {}
local baseIdChecked = {}
local baseDirty = {}
local baseRoomConns = {}
local baseLiveConns = {}
local basePg = player:WaitForChild("PlayerGui")

local function baseNameForUserId(id)
    local num = tonumber(id)
    if not num then return nil end
    if baseNameCache[num] then return baseNameCache[num] end
    local p = Players:GetPlayerByUserId(num)
    if p then
        baseNameCache[num] = p.Name
        return p.Name
    end
    local nm = nil
    pcall(function() nm = Players:GetNameByUserIdAsync(num) end)
    if nm then baseNameCache[num] = nm end
    return nm
end

local function baseOwnerText(nm)
    if nm == "NPC BASE" then return "ð  NPC BASE" end
    return "ð  " .. nm .. "'s base"
end

local function baseResolveOwner(room)
    -- the room's own name: Interior_<id>. Non-positive = NPC room;
    -- positive = the owner's UserId (live-proven).
    local nameId = room.Name:match("_(%-?%d+)$")
    if not nameId then return nil end
    if tonumber(nameId) <= 0 then return "NPC BASE" end
    local nm = baseNameForUserId(nameId)
    if not baseIdChecked[room] then
        baseIdChecked[room] = true
        print("[ModMenu] Base ESP: " .. room.Name .. " owner id " .. nameId .. " -> " .. (nm or "not resolved yet"))
    end
    return nm
end

local function baseRoomOccupied(room)
    local extras = 0
    for _, ch in ipairs(room:GetChildren()) do
        if not ch.Name:find("^Expand") then extras += 1 end
    end
    if extras > 0 then return true end
    for _, d in ipairs(room:GetDescendants()) do
        if d:IsA("ProximityPrompt") or d:IsA("SurfaceGui") or d:IsA("Humanoid") then
            return true
        end
    end
    return false
end

local function baseEntrancePart(room)
    local suffix = room.Name:match("_(%-?%d+)$")
    if not suffix then return nil end
    local sr = Workspace:FindFirstChild("SecretRooms")
    local ent = sr and sr:FindFirstChild("Entrance_" .. suffix)
    if not ent then return nil end
    return ent.PrimaryPart or ent:FindFirstChildWhichIsA("BasePart", true)
end

local function baseMarkRoom(room, pivot)
    if baseMarkers[room] then return end
    local owner = baseResolveOwner(room)
    local part = room:FindFirstChildWhichIsA("BasePart", true)
    local anchor = nil
    if not part then
        anchor = Instance.new("Part")
        anchor.Name = "BaseESPAnchor"
        anchor.Size = Vector3.new(1, 1, 1)
        anchor.Transparency = 1
        anchor.CanCollide = false
        anchor.CanQuery = false
        anchor.Anchored = true
        anchor.Position = pivot
        anchor.Parent = Workspace
        part = anchor
    end
    local bb = Instance.new("BillboardGui")
    bb.Name = "BaseMark"
    bb.Size = UDim2.new(0, 240, 0, 40)
    bb.StudsOffset = Vector3.new(0, 3, 0)
    bb.AlwaysOnTop = true
    bb.MaxDistance = 100000
    bb.Adornee = part
    local tl = Instance.new("TextLabel")
    tl.Size = UDim2.new(1, 0, 1, 0)
    tl.BackgroundColor3 = Color3.fromRGB(200, 120, 20)
    tl.BackgroundTransparency = 0.2
    tl.TextColor3 = Color3.new(1, 1, 1)
    tl.Font = Enum.Font.GothamBold
    tl.TextSize = 13
    tl.Text = owner and baseOwnerText(owner) or "ð  OCCUPIED"
    tl.Parent = bb
    Instance.new("UICorner", tl).CornerRadius = UDim.new(0, 6)
    bb.Parent = basePg
    baseMarkers[room] = { bb = bb, label = tl, anchor = anchor, roomPart = part, ownerResolved = owner ~= nil }
end

local function baseUnmarkRoom(room)
    local mk = baseMarkers[room]
    if mk then
        pcall(function() mk.bb:Destroy() end)
        if mk.anchor then pcall(function() mk.anchor:Destroy() end) end
        baseMarkers[room] = nil
    end
end

local function baseClearMarkers()
    for room in pairs(baseMarkers) do baseUnmarkRoom(room) end
end

local function baseRefreshOwner(room)
    local mk = baseMarkers[room]
    if not mk or mk.ownerResolved then return end
    local nm = baseResolveOwner(room)
    if nm then
        mk.ownerResolved = true
        mk.label.Text = baseOwnerText(nm)
    end
end

local function baseRefreshPlacement(room)
    local mk = baseMarkers[room]
    if not mk then return end
    local entPart = baseEntrancePart(room)
    local target = entPart or mk.roomPart or mk.anchor
    if target and mk.bb.Adornee ~= target then
        mk.bb.Adornee = target
    end
end

local function baseScanOnce()
    local rooms = Workspace:FindFirstChild("SecretRooms")
    if not rooms then return end
    for _, room in ipairs(rooms:GetChildren()) do
        if room.Name:sub(1, 9) ~= "Entrance_" then
            if baseRoomOccupied(room) then
                local ok, piv = pcall(function() return room:GetPivot().Position end)
                if ok then
                    baseMarkRoom(room, piv)
                    baseRefreshOwner(room)
                    baseRefreshPlacement(room)
                end
            else
                baseUnmarkRoom(room)
            end
        end
    end
    for room in pairs(baseMarkers) do
        if not room.Parent then baseUnmarkRoom(room) end
    end
end

-- streaming sweep points: housing map + the Y=10000 room grid
local basePoints = {}
for _, gx in ipairs({ -300, -100, 100, 300 }) do
    for _, gz in ipairs({ -100, 100, 300, 500, 700 }) do
        basePoints[#basePoints + 1] = Vector3.new(gx, 40, gz)
    end
end
for _, gx in ipairs({ -600, -300, 0, 300, 600 }) do
    for _, gz in ipairs({ -600, -300, 0, 300, 600 }) do
        basePoints[#basePoints + 1] = Vector3.new(gx, 10000, gz)
    end
end

local baseEspGen = 0
local function baseSweepLoop(gen)
    while baseEspOn and gen == baseEspGen do
        for i = 1, #basePoints do
            local point = basePoints[i]
            task.spawn(function()
                pcall(function()
                    player:RequestStreamAroundAsync(point, 2)
                end)
            end)
        end
        task.wait(4)
    end
end

-- zero-second refresh: events queue rooms, Heartbeat paints them
local function baseQueueRoom(room)
    if room then baseDirty[room] = true end
end

local function baseWatchRoom(room)
    if baseRoomConns[room] then return end
    baseRoomConns[room] = room.DescendantAdded:Connect(function()
        baseQueueRoom(room)
    end)
end

local function baseUnwatchRoom(room)
    local c = baseRoomConns[room]
    if c then c:Disconnect() baseRoomConns[room] = nil end
end

local function baseProcessRoom(room)
    if not room.Parent then
        baseUnwatchRoom(room)
        baseUnmarkRoom(room)
        return
    end
    baseWatchRoom(room)
    if baseRoomOccupied(room) then
        local ok, piv = pcall(function() return room:GetPivot().Position end)
        if ok then
            baseMarkRoom(room, piv)
            baseRefreshOwner(room)
            baseRefreshPlacement(room)
        end
    else
        baseUnmarkRoom(room)
    end
end

local function baseProcessQueue()
    if not baseEspOn then return end
    if next(baseDirty) == nil then return end
    local batch = baseDirty
    baseDirty = {}
    for room in pairs(batch) do
        pcall(baseProcessRoom, room)
    end
end

local function baseBindEvents()
    local rooms = Workspace:FindFirstChild("SecretRooms")
    if not rooms then
        baseLiveConns[#baseLiveConns + 1] = Workspace.ChildAdded:Connect(function(ch)
            if ch.Name == "SecretRooms" then baseBindEvents() end
        end)
        return
    end
    baseLiveConns[#baseLiveConns + 1] = rooms.ChildAdded:Connect(function(ch)
        if ch.Name:sub(1, 9) == "Entrance_" then
            baseQueueRoom(rooms:FindFirstChild("Interior_" .. ch.Name:sub(10)))
        else
            baseQueueRoom(ch)
        end
    end)
    baseLiveConns[#baseLiveConns + 1] = rooms.ChildRemoved:Connect(function(ch)
        if ch.Name:sub(1, 9) == "Entrance_" then
            baseQueueRoom(rooms:FindFirstChild("Interior_" .. ch.Name:sub(10)))
        else
            baseUnwatchRoom(ch)
            baseUnmarkRoom(ch)
        end
    end)
    baseLiveConns[#baseLiveConns + 1] = RunService.Heartbeat:Connect(baseProcessQueue)
    for _, ch in ipairs(rooms:GetChildren()) do
        if ch.Name:sub(1, 9) ~= "Entrance_" then baseQueueRoom(ch) end
    end
end

local function baseUnbindEvents()
    for _, c in ipairs(baseLiveConns) do pcall(function() c:Disconnect() end) end
    baseLiveConns = {}
    for room in pairs(baseRoomConns) do baseUnwatchRoom(room) end
    baseDirty = {}
end

local function StartPlayerBaseTracking()
    for _, d in ipairs(basePg:GetChildren()) do
        if d.Name == "BaseMark" then d:Destroy() end
    end
    for _, d in ipairs(Workspace:GetChildren()) do
        if d.Name == "BaseESPAnchor" then d:Destroy() end
    end
    baseEspGen += 1
    local gen = baseEspGen
    baseEspOn = true
    pcall(baseScanOnce)
    baseBindEvents()
    task.spawn(baseSweepLoop, gen)
    task.spawn(function()
        while baseEspOn and gen == baseEspGen do
            task.wait(30)
            if baseEspOn and gen == baseEspGen then pcall(baseScanOnce) end
        end
    end)
    return true
end

local function StopPlayerBaseTracking()
    baseEspGen += 1
    baseEspOn = false
    baseUnbindEvents()
    baseClearMarkers()
end

local baseEspToggle -- forward: set by the GUI section so failures can reset it
local function setBaseESP(on)
    Config.ESP.PlayerBases = on
    if on then
        if not StartPlayerBaseTracking() then
            Config.ESP.PlayerBases = false
            warn("[ModMenu] Base ESP unavailable on this executor")
            if baseEspToggle then pcall(function() baseEspToggle:Set(false) end) end
        end
    else
        StopPlayerBaseTracking()
    end
end

--============================================================================
-- HITBOX logic
--============================================================================
local function setPlayerHitbox(targetPlayer, expanded)
    if targetPlayer == player then return end
    local character = targetPlayer.Character
    if not character then return end
    local root = character:FindFirstChild("HumanoidRootPart")
    if root and root:IsA("BasePart") then
        if expanded then
            root.Size = Vector3.new(Config.Hitbox.Size, Config.Hitbox.Size, Config.Hitbox.Size)
            root.Transparency = 0.65
            root.CanCollide = false
        else
            root.Size = Vector3.new(2, 2, 1)
            root.Transparency = 1
            root.CanCollide = true
        end
    end
end

local function applyHitboxToPlayers(expanded)
    for _, otherPlayer in ipairs(Players:GetPlayers()) do
        setPlayerHitbox(otherPlayer, expanded)
    end
end

local hitboxRespawnConns = {}
local function hookHitboxRespawn(targetPlayer)
    if targetPlayer == player then return end
    safeDisconnect(hitboxRespawnConns[targetPlayer])
    hitboxRespawnConns[targetPlayer] = targetPlayer.CharacterAdded:Connect(function()
        if Config.Hitbox.Enabled then
            task.wait(1)
            setPlayerHitbox(targetPlayer, true)
        end
    end)
end
for _, p in ipairs(Players:GetPlayers()) do hookHitboxRespawn(p) end
State.connections.hitboxPlayerAdded = Players.PlayerAdded:Connect(function(p)
    hookHitboxRespawn(p)
    if Config.Hitbox.Enabled then
        task.wait(1)
        setPlayerHitbox(p, true)
    end
end)
State.connections.hitboxPlayerRemoving = Players.PlayerRemoving:Connect(function(p)
    safeDisconnect(hitboxRespawnConns[p])
    hitboxRespawnConns[p] = nil
end)

local function setHitbox(on)
    Config.Hitbox.Enabled = on
    applyHitboxToPlayers(on)
end

--============================================================================
-- BAT AIMBOT logic
--============================================================================
local aimbot = {
    bat = nil,
    batRemote = nil,
    target = nil,
    lastTargetScan = 0,
    lastEquipTry = 0,
    lastPos = nil,
    stuckSince = 0,
}

local AIMBOT_TARGET_SCAN = 0.25
local AIMBOT_MAX_CHASE = 1500
local AIMBOT_FACE_DEGREES = 3
local AIMBOT_STICK_DIST = 2.5
local AIMBOT_SWING_DOT = 0.7

local function aimbotIsBat(tool)
    if not tool or not tool:IsA("Tool") then return false end
    local lowerName = string.lower(tool.Name)
    return lowerName:find("bat") or lowerName:find("slap")
        or lowerName:find("glove") or lowerName:find("weapon")
end

local function findBat()
    local character = GetCharacter()
    local b = aimbot.bat
    if b and aimbotIsBat(b) then
        local bp = player:FindFirstChild("Backpack")
        if b.Parent == character or b.Parent == bp then
            return b
        end
    end
    aimbot.bat, aimbot.batRemote = nil, nil
    if not character then return nil end

    local function scan(container)
        if not container then return nil end
        for _, tool in ipairs(container:GetChildren()) do
            if aimbotIsBat(tool) then return tool end
        end
        return nil
    end

    local found = scan(character) or scan(player:FindFirstChild("Backpack"))
    if found then
        aimbot.bat = found
        aimbot.batRemote = found:FindFirstChildOfClass("RemoteEvent")
    end
    return found
end

local function aimbotValidateTarget(t)
    return t and t.Player.Parent and t.Root.Parent
        and t.Humanoid.Parent and t.Humanoid.Health > 0
end

local function getAimbotTarget(myRoot)
    local now = os.clock()

    if State.currentTarget ~= "[Closest Player]" then
        local targetPlayer = Players:FindFirstChild(State.currentTarget)
        if targetPlayer and targetPlayer.Character then
            local targetRoot = GetRoot(targetPlayer.Character)
            local humanoid = GetHumanoid(targetPlayer.Character)
            if targetRoot and humanoid and humanoid.Health > 0 then
                return targetRoot
            end
        end
        return nil
    end

    local c = aimbot.target
    if aimbotValidateTarget(c) then
        if now - aimbot.lastTargetScan < AIMBOT_TARGET_SCAN then
            return c.Root
        end
    else
        aimbot.target = nil
    end

    aimbot.lastTargetScan = now
    local best, bestDist, bestHum, bestPlayer = nil, AIMBOT_MAX_CHASE, nil, nil
    for _, otherPlayer in ipairs(Players:GetPlayers()) do
        if otherPlayer ~= player and otherPlayer.Character then
            local targetRoot = GetRoot(otherPlayer.Character)
            local humanoid = GetHumanoid(otherPlayer.Character)
            if targetRoot and humanoid and humanoid.Health > 0 then
                local dist = (targetRoot.Position - myRoot.Position).Magnitude
                if dist < bestDist then
                    best, bestDist = targetRoot, dist
                    bestHum, bestPlayer = humanoid, otherPlayer
                end
            end
        end
    end

    if best then
        aimbot.target = { Player = bestPlayer, Root = best, Humanoid = bestHum }
    end
    return best
end

local function aimbotFace(root, goalPos)
    local myPos = root.Position
    local dx, dz = goalPos.X - myPos.X, goalPos.Z - myPos.Z
    if dx * dx + dz * dz < 0.01 then return end
    local desired = Vector3.new(dx, 0, dz).Unit
    local look = root.CFrame.LookVector
    local current = Vector3.new(look.X, 0, look.Z)
    if current.Magnitude < 0.01 then return end
    local angle = math.acos(math.clamp(current.Unit:Dot(desired), -1, 1))
    if angle > math.rad(AIMBOT_FACE_DEGREES) then
        root.CFrame = CFrame.lookAt(myPos, Vector3.new(goalPos.X, myPos.Y, goalPos.Z))
    end
end

local function startBatAimbot()
    if State.connections.aimbot then
        State.connections.aimbot:Disconnect()
        State.connections.aimbot = nil
    end

    aimbot.bat, aimbot.batRemote, aimbot.target = nil, nil, nil
    aimbot.lastTargetScan, aimbot.lastEquipTry = 0, 0
    aimbot.lastPos, aimbot.stuckSince = nil, 0

    local character = GetCharacter()
    local root = GetRoot(character)
    SetupPhysicsObjects(root)

    local humanoid = GetHumanoid(character)
    if humanoid then
        humanoid.AutoRotate = false
    end

    State.connections.aimbot = RunService.RenderStepped:Connect(function()
        if not toggles.autoBatToggled then return end

        local activeCharacter = GetCharacter()
        local activeRoot = GetRoot(activeCharacter)
        local activeHumanoid = GetHumanoid(activeCharacter)
        if not activeRoot or not activeHumanoid then return end
        activeHumanoid.AutoRotate = false

        SetupPhysicsObjects(activeRoot)

        local now = os.clock()

        if not activeCharacter:FindFirstChildOfClass("Tool") then
            if now - aimbot.lastEquipTry > 0.5 then
                aimbot.lastEquipTry = now
                local bat = findBat()
                if bat and bat.Parent ~= activeCharacter then
                    pcall(activeHumanoid.EquipTool, activeHumanoid, bat)
                end
            end
        end

        local target = getAimbotTarget(activeRoot)
        if not target or not target.Parent then
            if physicsVelocityConstraint then
                physicsVelocityConstraint.MaxForce = 0
            end
            aimbot.lastPos, aimbot.stuckSince = nil, 0
            return
        end

        local targetVelocity = Vector3.new(0, 0, 0)
        pcall(function()
            targetVelocity = target.AssemblyLinearVelocity
        end)

        local myPosition = activeRoot.Position
        local targetPosition = target.Position
        local distance = (myPosition - targetPosition).Magnitude

        local pingCompensation = math.clamp(distance / 55, 0.03, 0.18)
        local predicted = targetPosition + (targetVelocity * pingCompensation)

        aimbotFace(activeRoot, predicted)

        if distance > 8 then
            local direction = Vector3.new(predicted.X - myPosition.X, 0, predicted.Z - myPosition.Z)
            if direction.Magnitude > 0.01 then
                direction = direction.Unit
                local speedMultiplier = activeHumanoid.WalkSpeed > 16 and activeHumanoid.WalkSpeed or 32
                if physicsVelocityConstraint then
                    physicsVelocityConstraint.MaxForce = 999999
                    physicsVelocityConstraint.VectorVelocity = Vector3.new(
                        direction.X * (speedMultiplier * 2),
                        activeRoot.AssemblyLinearVelocity.Y,
                        direction.Z * (speedMultiplier * 2)
                    )
                end
            end

            if not aimbot.lastPos or (myPosition - aimbot.lastPos).Magnitude > 1.5 then
                aimbot.lastPos = myPosition
                aimbot.stuckSince = now
            elseif now - aimbot.stuckSince > 1.5 then
                aimbot.stuckSince = now
                pcall(function()
                    activeHumanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                end)
            end
        else
            local combatOffset = target.CFrame.LookVector * -1.5
            local ideal = Vector3.new(
                targetPosition.X + combatOffset.X,
                myPosition.Y,
                targetPosition.Z + combatOffset.Z
            )
            if (myPosition - ideal).Magnitude > AIMBOT_STICK_DIST then
                activeRoot.CFrame = CFrame.new(ideal, Vector3.new(targetPosition.X, myPosition.Y, targetPosition.Z))
            end
            if physicsVelocityConstraint then
                physicsVelocityConstraint.MaxForce = 999999
                physicsVelocityConstraint.VectorVelocity = Vector3.new(0, activeRoot.AssemblyLinearVelocity.Y, 0)
            end
            aimbot.lastPos, aimbot.stuckSince = nil, 0
        end

        if distance < 11 and (now - State.lastAttackTime) >= Config.Combat.AttackCooldown then
            local tool = activeCharacter:FindFirstChildOfClass("Tool")
            if tool and tool == aimbot.bat then
                local look = activeRoot.CFrame.LookVector
                local toTarget = targetPosition - myPosition
                local flat = Vector3.new(toTarget.X, 0, toTarget.Z)
                if flat.Magnitude > 0.1 then
                    local flatLook = Vector3.new(look.X, 0, look.Z)
                    if flatLook.Magnitude > 0.01
                        and flatLook.Unit:Dot(flat.Unit) > AIMBOT_SWING_DOT then
                        State.lastAttackTime = now
                        pcall(function()
                            if aimbot.batRemote then aimbot.batRemote:FireServer() end
                            tool:Activate()
                        end)
                    end
                end
            end
        end
    end)
end

local function stopBatAimbot()
    if State.connections.aimbot then
        State.connections.aimbot:Disconnect()
        State.connections.aimbot = nil
    end

    if physicsVelocityConstraint then
        physicsVelocityConstraint.MaxForce = 0
    end

    aimbot.bat, aimbot.batRemote, aimbot.target = nil, nil, nil

    local humanoid = GetHumanoid(GetCharacter())
    if humanoid then
        humanoid.AutoRotate = true
    end
end

-- Aimbot floating quick-toggle bubble (own ScreenGui; Rayfield has the menu)
local playerGui = player:FindFirstChildOfClass("PlayerGui") or player:WaitForChild("PlayerGui", 10)
local oldFloat = playerGui:FindFirstChild("ModMenuFloat")
if oldFloat then oldFloat:Destroy() end
local floatGui = Instance.new("ScreenGui")
floatGui.Name = "ModMenuFloat"
floatGui.ResetOnSpawn = false
floatGui.Parent = playerGui

local aimbotFloatVisible = false

local aimFloatBtn = Instance.new("TextButton")
aimFloatBtn.Name = "AimbotFloatToggle"
aimFloatBtn.Size = UDim2.new(0, 84, 0, 84)
aimFloatBtn.Position = UDim2.new(1, -110, 0.5, -42)
aimFloatBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
aimFloatBtn.BackgroundTransparency = 0.2
aimFloatBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
aimFloatBtn.Font = Enum.Font.SourceSansBold
aimFloatBtn.TextSize = 15
aimFloatBtn.Text = "AIM\nOFF"
aimFloatBtn.Visible = false
aimFloatBtn.Parent = floatGui

local aimFloatCorner = Instance.new("UICorner")
aimFloatCorner.CornerRadius = UDim.new(1, 0)
aimFloatCorner.Parent = aimFloatBtn

local aimFloatStroke = Instance.new("UIStroke")
aimFloatStroke.Thickness = 2
aimFloatStroke.Color = Color3.fromRGB(255, 75, 75)
aimFloatStroke.Parent = aimFloatBtn

local function refreshAimbotUI()
    local on = toggles.autoBatToggled
    aimFloatBtn.Text = on and "AIM\nON" or "AIM\nOFF"
    aimFloatStroke.Color = on and Color3.fromRGB(75, 255, 75) or Color3.fromRGB(255, 75, 75)
    aimFloatBtn.Visible = aimbotFloatVisible
end

local function setAimbotEnabled(on)
    if toggles.autoBatToggled == on then
        refreshAimbotUI()
        return
    end
    toggles.autoBatToggled = on
    local ok, err = pcall(function()
        if on then
            startBatAimbot()
        else
            stopBatAimbot()
        end
    end)
    if not ok then
        warn("[ModMenu] Aimbot error: " .. tostring(err))
    end
    print("[ModMenu] Aimbot " .. (on and "ENABLED" or "DISABLED")
        .. " | float bubble visible: " .. tostring(aimbotFloatVisible))
    refreshAimbotUI()
end

do
    local dragging = false
    local moved = false
    local dragStart = Vector2.new()
    local startPos = UDim2.new()
    local endConn = nil

    aimFloatBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            moved = false
            dragStart = input.Position
            startPos = aimFloatBtn.Position
            if endConn then endConn:Disconnect() end
            endConn = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    if not moved then
                        setAimbotEnabled(not toggles.autoBatToggled)
                    end
                end
            end)
        end
    end)

    table.insert(State.connections, UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            if delta.Magnitude > 10 then
                moved = true
            end
            if moved then
                aimFloatBtn.Position = UDim2.new(
                    startPos.X.Scale, startPos.X.Offset + delta.X,
                    startPos.Y.Scale, startPos.Y.Offset + delta.Y
                )
            end
        end
    end))
end

--============================================================================
-- MISC logic: instant proximity, radius multi-pickup, anti-AFK, auto-collect
--============================================================================
local function applyPromptFix(prompt)
    if prompt:IsA("ProximityPrompt") and not State.originalHoldDurations[prompt] then
        State.originalHoldDurations[prompt] = prompt.HoldDuration
        if toggles.instantProximity then
            prompt.HoldDuration = 0
        end
    end
end

local function setInstantProximity(on)
    toggles.instantProximity = on
    if on then
        for _, prompt in ipairs(Workspace:GetDescendants()) do
            applyPromptFix(prompt)
            if State.originalHoldDurations[prompt] then
                prompt.HoldDuration = 0
            end
        end

        if not State.connections.instantPrompt then
            State.connections.instantPrompt = Workspace.DescendantAdded:Connect(function(descendant)
                if descendant:IsA("ProximityPrompt") then
                    applyPromptFix(descendant)
                end
            end)
        end
    else
        if State.connections.instantPrompt then
            State.connections.instantPrompt:Disconnect()
            State.connections.instantPrompt = nil
        end

        for prompt, duration in pairs(State.originalHoldDurations) do
            if prompt and prompt.Parent then
                prompt.HoldDuration = duration
            end
        end
        table.clear(State.originalHoldDurations)
    end
end

local promptSweepRadius = 25
local cachedPrompts = {}

local function rebuildPromptCache()
    table.clear(cachedPrompts)
    for _, d in ipairs(Workspace:GetDescendants()) do
        if d:IsA("ProximityPrompt") then
            cachedPrompts[d] = true
        end
    end
end

local function setMultiPickup(on)
    toggles.multiPrompt = on
    if on then
        rebuildPromptCache()

        safeDisconnect(State.connections.multiPromptAdded)
        safeDisconnect(State.connections.multiPromptRemoving)
        State.connections.multiPromptAdded = Workspace.DescendantAdded:Connect(function(d)
            if d:IsA("ProximityPrompt") then cachedPrompts[d] = true end
        end)
        State.connections.multiPromptRemoving = Workspace.DescendantRemoving:Connect(function(d)
            cachedPrompts[d] = nil
        end)

        State.loops.multiPrompt = task.spawn(function()
            while toggles.multiPrompt do
                local rootPart = GetRoot(GetCharacter())
                if rootPart then
                    for prompt in pairs(cachedPrompts) do
                        if prompt.Parent and prompt.Parent:IsA("BasePart") then
                            local distance = (rootPart.Position - prompt.Parent.Position).Magnitude
                            if distance <= promptSweepRadius then
                                task.spawn(function()
                                    pcall(function()
                                        prompt:InputHoldBegan()
                                        task.wait()
                                        prompt:InputHoldEnded()
                                    end)
                                end)
                            end
                        else
                            cachedPrompts[prompt] = nil
                        end
                    end
                end
                task.wait(0.2)
            end
        end)
    else
        if State.loops.multiPrompt then
            task.cancel(State.loops.multiPrompt)
            State.loops.multiPrompt = nil
        end
        safeDisconnect(State.connections.multiPromptAdded)
        State.connections.multiPromptAdded = nil
        safeDisconnect(State.connections.multiPromptRemoving)
        State.connections.multiPromptRemoving = nil
        table.clear(cachedPrompts)
    end
end

State.connections.afk = player.Idled:Connect(function()
    if toggles.antiAFK then
        local virtualUser = game:GetService("VirtualUser")
        virtualUser:CaptureController()
        virtualUser:ClickButton2(Vector2.new(0, 0))
    end
end)

local collectCache = {}
local COLLECT_COOLDOWN = 1.5
local COLLECT_PER_TICK = 12
local FALLBACK_TP_RADIUS = 50

local function handlePickup(part)
    local character = GetCharacter()
    local root = GetRoot(character)
    if not (root and part and part.Parent and part:IsA("BasePart")) then return end
    if firetouchinterest then
        pcall(function()
            firetouchinterest(root, part, 0)
            task.wait(0.01)
            if part.Parent then
                firetouchinterest(root, part, 1)
            end
        end)
    elseif (root.Position - part.Position).Magnitude <= FALLBACK_TP_RADIUS then
        local originalPosition = root.CFrame
        pcall(function()
            root.CFrame = part.CFrame
            task.wait(0.1)
        end)
        if root.Parent then
            root.CFrame = originalPosition
        end
    end
end

local function isMoneyPart(target)
    if not target or not target:IsA("BasePart") then return false end
    if target.Transparency >= 1 then return false end

    local nameLower = string.lower(target.Name)
    return MONEY_TARGETS[nameLower] or string.find(nameLower, "cash") or string.find(nameLower, "money") or string.find(nameLower, "coin")
end

local function getSortedMoneyParts(rootPart)
    local list = {}
    for part in pairs(collectCache) do
        if part.Parent and part:IsA("BasePart") then
            table.insert(list, { part = part, dist = (rootPart.Position - part.Position).Magnitude })
        else
            collectCache[part] = nil
        end
    end
    table.sort(list, function(a, b) return a.dist < b.dist end)
    return list
end

local function setAutoCollect(on)
    toggles.autoCollect = on
    if on then
        table.clear(collectCache)
        for _, d in ipairs(Workspace:GetDescendants()) do
            if isMoneyPart(d) then collectCache[d] = 0 end
        end
        safeDisconnect(State.connections.collectAdded)
        safeDisconnect(State.connections.collectRemoving)
        State.connections.collectAdded = Workspace.DescendantAdded:Connect(function(d)
            if isMoneyPart(d) then collectCache[d] = 0 end
        end)
        State.connections.collectRemoving = Workspace.DescendantRemoving:Connect(function(d)
            collectCache[d] = nil
        end)

        State.loops.autoCollect = task.spawn(function()
            while toggles.autoCollect do
                local rootPart = GetRoot(GetCharacter())
                if rootPart then
                    local now = os.clock()
                    local picked = 0
                    for _, entry in ipairs(getSortedMoneyParts(rootPart)) do
                        if not toggles.autoCollect then break end
                        if picked >= COLLECT_PER_TICK then break end
                        local part = entry.part
                        if (now - (collectCache[part] or 0)) >= COLLECT_COOLDOWN then
                            collectCache[part] = now
                            picked += 1
                            task.spawn(handlePickup, part)
                        end
                    end
                end

                task.wait(Config.AutoCollect.TickRate)
            end
        end)
    else
        if State.loops.autoCollect then
            task.cancel(State.loops.autoCollect)
            State.loops.autoCollect = nil
        end
        safeDisconnect(State.connections.collectAdded)
        State.connections.collectAdded = nil
        safeDisconnect(State.connections.collectRemoving)
        State.connections.collectRemoving = nil
        table.clear(collectCache)
    end
end

--============================================================================
-- AUTOMATION logic: auto-upgrade brainrot slots
--============================================================================
local upgradeRemote = ReplicatedStorage:FindFirstChild("Gasifier")
if upgradeRemote then
    upgradeRemote = upgradeRemote:FindFirstChild("Services")
    if upgradeRemote then
        upgradeRemote = upgradeRemote:FindFirstChild("PlotService")
        if upgradeRemote then
            upgradeRemote = upgradeRemote:FindFirstChild("RF")
            if upgradeRemote then
                upgradeRemote = upgradeRemote:FindFirstChild("UpgradeBrainrot")
            end
        end
    end
end

local TOTAL_SLOTS = 30
local COOLDOWN_RATE = 0.15

for i = 1, TOTAL_SLOTS do
    State.selectedSlots[i] = true
end

local isAutoUpgrading = false
local autoUpgradeToggle -- forward: set by the GUI section

local lastUpgradeWarn, lastUpgradeWarnAt = nil, 0
local function warnUpgradeThrottled(msg)
    local now = os.clock()
    if msg == lastUpgradeWarn and now - lastUpgradeWarnAt < 5 then return end
    lastUpgradeWarn, lastUpgradeWarnAt = msg, now
    warn(msg)
end

local function setAutoUpgrade(on)
    if not upgradeRemote then
        warn("[ModMenu] UpgradeBrainrot remote not found.")
        if autoUpgradeToggle then pcall(function() autoUpgradeToggle:Set(false) end) end
        return
    end
    isAutoUpgrading = on
    if on then
        task.spawn(function()
            while isAutoUpgrading do
                local fundsExhausted = false
                local attemptedAny = false

                for slotIndex = 1, TOTAL_SLOTS do
                    if not isAutoUpgrading then break end
                    if State.selectedSlots[slotIndex] then
                        attemptedAny = true
                        local success, response = pcall(function()
                            return upgradeRemote:InvokeServer(slotIndex)
                        end)

                        local responseStr = tostring(response or "")
                        local lowerResponse = string.lower(responseStr)
                        if string.find(lowerResponse, "money") or string.find(lowerResponse, "cash") or string.find(lowerResponse, "fund") or string.find(lowerResponse, "afford") then
                            fundsExhausted = true
                            warnUpgradeThrottled("[ModMenu] Auto-Upgrade: out of funds at Slot #" .. slotIndex)
                            break
                        end
                        if not success or response == false then
                            warnUpgradeThrottled("[ModMenu] Auto-Upgrade Slot #" .. slotIndex .. " failed | Response: " .. responseStr)
                        end
                        -- success (including a nil return) is silent now: no console flood

                        task.wait(COOLDOWN_RATE)
                    end
                end

                if not attemptedAny and isAutoUpgrading then
                    warn("No targets set!")
                    isAutoUpgrading = false
                    if autoUpgradeToggle then pcall(function() autoUpgradeToggle:Set(false) end) end
                    break
                end

                if not isAutoUpgrading then break end

                if fundsExhausted then
                    task.wait(5)
                else
                    task.wait(1)
                end
            end
        end)
    end
end

--============================================================================
-- FOREST TAB (zone farm v1.21) - zone farming merged into the mod menu
--============================================================================
-- Everything below is the zone-farm v1.21 feature logic verbatim
-- (its plain-gethui GUI replaced by the Rayfield Forest tab at the
-- bottom of this file). It walks to the chosen zone's trees and
-- chops them with the BatId axe at the manual pace — movement +
-- tool Activate only, no remotes fired. AUTO FARM / AUTO SWING /
-- AURA / PROMPT / GRAB / PLOT / VARIANTS are wired in the Forest tab.
-- All Forest toggles start OFF (no Rayfield Flags, so nothing
-- persists across loads). Stop Everything turns them off through
-- featureToggles, and stopForest() below is the direct backstop.
-- The zone-farm's own services (Players/Workspace/player/...) are
-- NOT redeclared here — the mod menu's top-level ones are reused.

local function log(msg)
	print("[FARM] " .. tostring(msg))
end

-- ---------- zones (AreaOrder from the game's zone config) ----------

local ZONES = {
	"GreenFields", "SandLands", "FrozenLands", "WildWoods", "WetLands",
	"LavaLands", "OceanDepths", "AncientLands", "CosmicLands", "TheVoid",
	"DreamLands", "ChessLands",
}

-- Tree names per zone, from the game's tree config in w5 (partial:
-- zones below only list the names the config dump showed; the Zone
-- attribute is the primary signal, this list is the fallback for
-- trees that carry no Zone attribute).
local ZONE_TREES = {
	GreenFields = { ["Apple Tree"] = true, ["Berry Tree"] = true, ["Oak Tree"] = true,
		["Birch Tree"] = true, ["Pine Tree"] = true, ["Orange Tree"] = true,
		["Willow Tree"] = true, Treehouse = true },
	SandLands = { ["Palm Tree"] = true, ["Prickly Pear"] = true, ["Joshua Tree"] = true,
		["Mirage Tree"] = true, ["Baobab Tree"] = true },
	FrozenLands = { ["Snowy Fir"] = true, ["Rowan Tree"] = true, ["Frost Birch"] = true,
		["Snowdrift Tree"] = true, ["Ice Tree"] = true },
	WildWoods = { ["Banana Tree"] = true, ["Cacao Tree"] = true, ["Mango Tree"] = true,
		["Flytrap Tree"] = true },
	WetLands = { ["Sakura Tree"] = true, ["Ginkgo Tree"] = true, ["Cloud Pine"] = true,
		["Wisteria Tree"] = true, ["Pumpkin Tree"] = true },
	LavaLands = { ["Charred Tree"] = true, ["Candy Corn Tree"] = true },
	OceanDepths = { ["Jack-o'-Lantern Tree"] = true },
	AncientLands = { ["Witch Hat Tree"] = true },
	CosmicLands = { ["Haunted Tree"] = true },
	TheVoid = { ["Shadow Tree"] = true, ["Blood Moon Tree"] = true },
	DreamLands = {},
	ChessLands = { ["Checker Tree"] = true, ["Queen Tree"] = true, ["Pawn Tree"] = true,
		["King Tree"] = true, ["Rook Tree"] = true, ["Bishop Tree"] = true },
}

-- ---------- state (setStatus/setDetail assigned after the GUI is built) ----------

local zoneIndex = 1
local farmOn = false
local farmGen = 0
local swingOn = false
local swingGen = 0
local auraOn = false
local auraGen = 0
local promptOn = false
local promptConn = nil
local grabOn = false
local grabGen = 0
local grabCount = 0
local spawnPos = nil
local HAS_FIRE_PROMPT = type(fireproximityprompt) == "function"
local VARIANTS = { "Giant", "Colossal", "UFO", "Golden" }
local variantSel = { Giant = true, Colossal = true, UFO = true, Golden = true }
local promptOriginals = setmetatable({}, { __mode = "k" })
local choppedCount = 0
local skippedUntil = {}
local setStatus = function(_) end
local setDetail = function(_) end

local function currentZone()
	return ZONES[zoneIndex]
end

local function getChar()
	local c = player.Character
	if c and c.Parent then return c end
	return nil
end

local function getHum()
	local c = getChar()
	if c then return c:FindFirstChildOfClass("Humanoid") end
	return nil
end

local function getRoot()
	local c = getChar()
	if c then return c:FindFirstChild("HumanoidRootPart") end
	return nil
end

-- Swing pace = the MANUAL rate (SwingCooldown): the fastest rate
-- the game itself allows a clicking player. 0.5s base, 0.25s with
-- the SwingSpeed2x pass (player attribute "SwingSpeed2x"), floored
-- at 0.18s. v1.1 used max(AutoSwingInterval, SwingCooldown) =
-- 0.667s, the game's slower auto-swing rate. The pass's rate stays
-- behind the pass: without it the bot swings at 0.5s, never 0.25s.
local function passOwned()
	local ok, v = pcall(function() return player:GetAttribute("SwingSpeed2x") end)
	return ok and v == true
end

local function swingPace()
	local shared = ReplicatedStorage:FindFirstChild("Shared")
	local configs = shared and shared:FindFirstChild("Configs")
	local mod = configs and configs:FindFirstChild("BatsConfig")
	if mod and mod:IsA("ModuleScript") then
		local ok, bats = pcall(require, mod)
		if ok and type(bats) == "table" and type(bats.SwingCooldown) == "function" then
			local okCd, v = pcall(bats.SwingCooldown, player)
			if okCd and type(v) == "number" then
				return math.max(v, 0.18)
			end
		end
	end
	return 0.5
end

-- The held axe: equipped Tool with a BatId attribute (the game's
-- heldAxe rule), else a BatId tool from the backpack, equipped.
local function findAxe()
	local c = getChar()
	if c then
		for _, tool in ipairs(c:GetChildren()) do
			if tool:IsA("Tool") and tool:GetAttribute("BatId") then
				return tool
			end
		end
	end
	local bp = player:FindFirstChildOfClass("Backpack")
	if bp then
		for _, tool in ipairs(bp:GetChildren()) do
			if tool:IsA("Tool") and tool:GetAttribute("BatId") then
				return tool
			end
		end
	end
	return nil
end

local function ensureAxe()
	local c = getChar()
	local tool = findAxe()
	if not tool then return nil end
	if c and tool.Parent ~= c then
		local hum = getHum()
		if hum then pcall(function() hum:EquipTool(tool) end) end
		task.wait(0.3)
		tool = findAxe()
		if not tool or tool.Parent ~= getChar() then return nil end
	end
	return tool
end

-- The Dream Bat: the game's Tier 11 DreamLands bat (batsConfig
-- key DreamLands, Name "Dream Bat"). A tool qualifies if its
-- name or its BatId contains "dream" — that covers "Dream Bat",
-- "DreamBat", and "DreamLands" as the id. Farm and swing keep
-- using any BatId axe; only the aura uses the Dream Bat.
local function isDreamBat(tool)
	if not tool:IsA("Tool") then return false end
	if string.find(string.lower(tool.Name), "dream", 1, true) then return true end
	local batId = tool:GetAttribute("BatId")
	if type(batId) == "string" and string.find(string.lower(batId), "dream", 1, true) then
		return true
	end
	return false
end

local function findDreamBat()
	local c = getChar()
	if c then
		for _, tool in ipairs(c:GetChildren()) do
			if isDreamBat(tool) then return tool end
		end
	end
	local bp = player:FindFirstChildOfClass("Backpack")
	if bp then
		for _, tool in ipairs(bp:GetChildren()) do
			if isDreamBat(tool) then return tool end
		end
	end
	return nil
end

local function ensureDreamBat()
	local c = getChar()
	local tool = findDreamBat()
	if not tool then return nil end
	if c and tool.Parent ~= c then
		local hum = getHum()
		if hum then pcall(function() hum:EquipTool(tool) end) end
		task.wait(0.3)
		tool = findDreamBat()
		if not tool or tool.Parent ~= getChar() then return nil end
	end
	return tool
end

-- Nearest unbroken tree in the zone: Zone attribute first, config
-- tree-name list second. Skipped trees (unreachable) are excluded
-- until their skip expires.
local function treeInZone(tree, zone)
	local z = tree:GetAttribute("Zone")
	if z ~= nil then
		return tostring(z) == zone
	end
	local name = tree:GetAttribute("TreeName")
	if name ~= nil then
		local list = ZONE_TREES[zone]
		if list and list[tostring(name)] then return true end
	end
	return false
end

local function findTree(zone, excludeTree)
	local functional = Workspace:FindFirstChild("Functional")
	local trees = functional and functional:FindFirstChild("Trees")
	if not trees then return nil end
	local root = getRoot()
	if not root then return nil end
	local now = os.clock()
	local best = nil
	local bestDist = math.huge
	for _, tree in ipairs(trees:GetChildren()) do
		if tree:IsA("Model") and tree ~= excludeTree and tree:GetAttribute("TreeName")
			and not tree:GetAttribute("Broken")
			and treeInZone(tree, zone) then
			if skippedUntil[tree] and skippedUntil[tree] > now then
				-- unreachable recently, skip for now
			else
				local ok, pivot = pcall(function() return tree:GetPivot() end)
				if ok and pivot then
					local d = (pivot.Position - root.Position).Magnitude
					if d < bestDist then
						best, bestDist = tree, d
					end
				end
			end
		end
	end
	return best, bestDist
end

-- Walk to a point. maxTime nil = no time cap. Stuck detection: if
-- the character barely moves for 3s, re-issue MoveTo and jump.
-- traveling = true logs progress every 15s (the run into a zone).
-- Returns true on arrival, false on tree gone / farm off / timeout.

-- Humanoid:MoveTo gives up after 8s on a long walk. Every
-- walker below re-issues MoveTo on this timer (well inside
-- 8s) so walks run continuously instead of stopping every
-- ~8s and waiting for the 3-5s stall detector to notice.
local MOVE_REISSUE = 4

local function walkTo(targetPos, tree, maxTime, arriveDist, traveling)
	local hum = getHum()
	local root = getRoot()
	if not hum or not root then return false end
	hum:MoveTo(targetPos)
	local waited = 0
	local lastIssue = 0
	local lastX, lastZ = root.Position.X, root.Position.Z
	local stall = 0
	local lastLog = 0
	while true do
		if not farmOn then return false end
		if tree and (not tree.Parent or tree:GetAttribute("Broken")) then
			return false
		end
		local r = getRoot()
		local h = getHum()
		if not r or not h then return false end
		-- Horizontal distance only: tree pivots sit high, so 3D
		-- distance never closes even standing at the trunk.
		local dx = targetPos.X - r.Position.X
		local dz = targetPos.Z - r.Position.Z
		local dist = math.sqrt(dx * dx + dz * dz)
		if dist <= arriveDist then return true end
		if maxTime and waited >= maxTime then return false end
		local movedX = r.Position.X - lastX
		local movedZ = r.Position.Z - lastZ
		if math.sqrt(movedX * movedX + movedZ * movedZ) < 1 then
			stall = stall + 0.05
			if stall >= 3 then
				stall = 0
				h:MoveTo(targetPos)
				pcall(function() h.Jump = true end)
			end
		else
			stall = 0
			lastX, lastZ = r.Position.X, r.Position.Z
		end
		-- Humanoid:MoveTo times out after 8s; re-issue well
		-- inside that window so a long walk never pauses
		-- waiting for the stall detector to notice.
		if waited - lastIssue >= MOVE_REISSUE then
			lastIssue = waited
			h:MoveTo(targetPos)
		end
		if traveling and waited - lastLog >= 15 then
			lastLog = waited
			log("Still running to " .. currentZone() .. " (" .. math.floor(dist) .. " studs away).")
		end
		task.wait(0.05)
		waited = waited + 0.05
	end
end

-- Walk to a tree, then face it (rotation only, position untouched).
-- traveling (first tree after farm start or a zone change) gets a
-- 180s walk so the bot can actually RUN across the map into the
-- zone; later trees in the same zone get 120s.
local function walkToTree(tree, traveling)
	local ok, pivot = pcall(function() return tree:GetPivot() end)
	if not ok or not pivot then return false end
	local target = pivot.Position
	local maxTime = traveling and 180 or 120
	local arriveDist = traveling and 5 or 4.5
	if not walkTo(target, tree, maxTime, arriveDist, traveling) then
		return false
	end
	local r = getRoot()
	if not r then return false end
	pcall(function()
		local pos = r.Position
		r.CFrame = CFrame.new(pos, Vector3.new(target.X, pos.Y, target.Z))
	end)
	return true
end


-- The zone's area model (workspace.Map.Areas.<Zone>): it exists
-- even when the zone's trees have not streamed in yet, so it is
-- the travel anchor for "run to the zone". Returns a Vector3 or nil.

-- The game's own zone math (from its AreasIndicator code):
-- zones are consecutive Z bands. Each zone's END is its
-- Functional.AreaEndAt part's Position.Z; a zone spans from the
-- previous zone's end Z to its own end Z. The first zone starts at
-- Functional.ZoneBorders.AnimalsBasesAreas Z (fallback -3450, the
-- game's own default). These are Functional markers, not Map
-- terrain, so they survive streaming — unlike the Map/Areas
-- models, which arrive empty from far away (v1.3's proof).
-- Returns {lo, hi, mid} or nil + reason.
local function zoneBand(zone)
	local functional = Workspace:FindFirstChild("Functional")
	local areaEndAt = functional and functional:FindFirstChild("AreaEndAt")
	if not areaEndAt then
		return nil, "Functional.AreaEndAt missing"
	end
	local borders = functional:FindFirstChild("ZoneBorders")
	local ref = borders and borders:FindFirstChild("AnimalsBasesAreas")
	local refZ = -3450
	if ref and ref:IsA("BasePart") then
		refZ = ref.Position.Z
	end
	local idx = nil
	for i, z in ipairs(ZONES) do
		if z == zone then idx = i break end
	end
	if not idx then return nil, "zone not in AreaOrder" end
	local prevZ = refZ
	local missing = {}
	for i = 1, idx - 1 do
		local p = areaEndAt:FindFirstChild(ZONES[i])
		if p and p:IsA("BasePart") then
			prevZ = p.Position.Z
		else
			missing[#missing + 1] = ZONES[i]
		end
	end
	local endPart = areaEndAt:FindFirstChild(zone)
	if not endPart or not endPart:IsA("BasePart") then
		return nil, "end part missing for " .. zone
	end
	local endZ = endPart.Position.Z
	local lo, hi = math.min(prevZ, endZ), math.max(prevZ, endZ)
	local band = { lo = lo, hi = hi, mid = (lo + hi) / 2 }
	if #missing > 0 then
		band.missing = table.concat(missing, ", ")
	end
	return band, nil
end

-- List the children of workspace.Map.Areas (for diagnostics).
local function areaNames()
	local map = Workspace:FindFirstChild("Map")
	local areas = map and map:FindFirstChild("Areas")
	if not areas then return nil end
	local names = {}
	for _, child in ipairs(areas:GetChildren()) do
		names[#names + 1] = child.Name
	end
	return names
end

-- The zone's area model (workspace.Map.Areas.<Zone>): it exists
-- even when the zone's trees have not streamed in yet, so it is
-- the travel anchor for "run to the zone". Matches the exact name
-- first, then spaceless/lowercase ("Green Fields" vs "GreenFields")
-- so a naming difference cannot silently break travel. Returns
-- the anchor position + the matched area name, or nil.
local function zoneAnchor(zone)
	local map = Workspace:FindFirstChild("Map")
	local areas = map and map:FindFirstChild("Areas")
	if not areas then return nil end
	local area = areas:FindFirstChild(zone)
	if not area then
		local want = string.lower(string.gsub(zone, "%s+", ""))
		for _, child in ipairs(areas:GetChildren()) do
			if string.lower(string.gsub(child.Name, "%s+", "")) == want then
				area = child
				break
			end
		end
	end
	if not area then return nil end
	local matched = area.Name
	if area:IsA("Model") then
		local ok, pivot = pcall(function() return area:GetPivot() end)
		if ok and pivot then return pivot.Position, matched end
	end
	local ok, part = pcall(function()
		for _, d in ipairs(area:GetDescendants()) do
			if d:IsA("BasePart") then return d end
		end
		return nil
	end)
	if ok and part then return part.Position, matched end
	return nil
end


-- March direction: zones march monotonically in Z from the
-- AnimalsBasesAreas reference, so ANY zone-named end part's Z vs
-- the reference Z gives the direction (+1 = later zones at higher
-- Z, -1 = lower Z). Only zone-named parts count, so a stray part
-- cannot flip it. Returns dir + explanation, or nil + reason.
local function marchDirection()
	local functional = Workspace:FindFirstChild("Functional")
	local areaEndAt = functional and functional:FindFirstChild("AreaEndAt")
	if not areaEndAt then
		return nil, "AreaEndAt missing"
	end
	local zoneIndex = {}
	for i, z in ipairs(ZONES) do zoneIndex[z] = i end
	local parts = {}
	for _, child in ipairs(areaEndAt:GetChildren()) do
		if child:IsA("BasePart") and zoneIndex[child.Name] then
			parts[#parts + 1] = { idx = zoneIndex[child.Name], name = child.Name, z = child.Position.Z }
		end
	end
	if #parts == 0 then
		return nil, "no zone end parts available"
	end
	table.sort(parts, function(a, b) return a.idx < b.idx end)
	local first, last = parts[1], parts[#parts]
	-- Two parts with different indices: the march direction is the
	-- sign of the higher-index zone's end Z minus the lower's.
	-- No -3450 guess anywhere: a single part without a reference
	-- cannot prove a direction, and guessing wrong marches the
	-- player AWAY from the zone forever.
	if last.idx ~= first.idx and last.z ~= first.z then
		local dir = (last.z > first.z) and 1 or -1
		return dir, last.name .. " end Z " .. math.floor(last.z) .. " vs " .. first.name .. " end Z " .. math.floor(first.z)
	end
	local borders = functional:FindFirstChild("ZoneBorders")
	local ref = borders and borders:FindFirstChild("AnimalsBasesAreas")
	if ref and ref:IsA("BasePart") and first.z ~= ref.Position.Z then
		local dir = (first.z > ref.Position.Z) and 1 or -1
		return dir, first.name .. " end Z " .. math.floor(first.z) .. " vs ref " .. math.floor(ref.Position.Z)
	end
	return nil, "cannot determine direction (only " .. first.name .. ", no reference)"
end

-- Walk along Z in the march direction until a target-zone tree
-- streams in (that is the arrival signal — trees only exist
-- client-side near the player). Stops the moment one appears, so
-- the tree phase takes over from there. 300s cap; stall re-issue
-- + jump; progress every 15s. Returns true if a tree appeared.
local function marchToZone(zone, dirZ)
	local hum = getHum()
	local root = getRoot()
	if not hum or not root then return false end
	local dest = Vector3.new(root.Position.X, root.Position.Y, root.Position.Z + dirZ * 5000)
	hum:MoveTo(dest)
	local waited = 0
	local lastIssue = 0
	local lastZ = root.Position.Z
	local stall = 0
	local lastLog = 0
	local progressZ = root.Position.Z
	local progressTimer = 0
	local blockedLogged = false
	-- No time cap: "run all the way" means keep marching until a
	-- target-zone tree streams in. Farm-off / character loss are
	-- the only exits; a 60s Z stall logs a wall/gate warning.
	while true do
		if not farmOn then return false end
		local tree = findTree(zone)
		if tree then return true end
		local r = getRoot()
		local h = getHum()
		if not r or not h then return false end
		if math.abs(r.Position.Z - lastZ) < 1 then
			stall = stall + 0.5
			if stall >= 5 then
				stall = 0
				h:MoveTo(dest)
				pcall(function() h.Jump = true end)
			end
		else
			stall = 0
			lastZ = r.Position.Z
		end
		-- Humanoid:MoveTo times out after 8s; re-issue well
		-- inside that window so a long walk never pauses
		-- waiting for the stall detector to notice.
		if waited - lastIssue >= MOVE_REISSUE then
			lastIssue = waited
			h:MoveTo(dest)
		end
		if math.abs(r.Position.Z - progressZ) >= 5 then
			progressZ = r.Position.Z
			progressTimer = 0
			blockedLogged = false
		else
			progressTimer = progressTimer + 0.5
			if progressTimer >= 60 and not blockedLogged then
				blockedLogged = true
				log("March stalled at Z " .. math.floor(r.Position.Z) .. " for 60s — possible wall/gate.")
			end
		end
		if waited - lastLog >= 15 then
			lastLog = waited
			log("Marching to " .. zone .. " (Z " .. math.floor(r.Position.Z) .. ").")
		end
		task.wait(0.5)
		waited = waited + 0.5
	end
end

-- ---------- GRAB VARIANTS (v1.13) ----------
-- A chopped variant tree leaves a pickup ProximityPrompt behind
-- (Daniel: "it is a prompt to pick up the tree"). GRAB watches
-- for that prompt at the chopped tree, fires it, then runs back
-- to spawn. The prompt appearing IS the variant signal — the
-- The game's MutationVisuals sets Mutation + MutationLook
-- leave no prompt. If a normal tree ever leaves one too, the
-- grab lines name its ActionText and the filter gets tightened.
-- The Altar is out of scope (Daniel: remove altar) — any prompt
-- named AltarPrompt is skipped outright.
local GRAB_RANGE = 25
local GRAB_WAIT = 2 -- seconds of prompt polling after a chop

local function promptPosition(prompt)
	local parent = prompt.Parent
	if not parent then return nil end
	local ok, pos = pcall(function()
		if parent:IsA("BasePart") then return parent.Position end
		if parent:IsA("Attachment") then return parent.WorldPosition end
		if parent:IsA("Model") then return parent:GetPivot().Position end
		return nil
	end)
	if ok then return pos end
	return nil
end

-- Nearest pickup prompt within GRAB_RANGE of a position.
local function findPickupPrompt(pos)
	local best = nil
	local bestDist = math.huge
	local ok, desc = pcall(function() return Workspace:GetDescendants() end)
	if not ok or not desc then return nil end
	for _, d in ipairs(desc) do
		if d:IsA("ProximityPrompt") and d.Name ~= "AltarPrompt" then
			local ppos = promptPosition(d)
			if ppos then
				-- v1.21: horizontal distance only — the prompt
				-- sits at the tree's base, but a tall tree's
				-- pivot is high up, so 3D distance misses it.
				local dx = ppos.X - pos.X
				local dz = ppos.Z - pos.Z
				local dist = math.sqrt(dx * dx + dz * dz)
				if dist <= GRAB_RANGE and dist < bestDist then
					best, bestDist = d, dist
				end
			end
		end
	end
	return best
end

-- The spawn: first SpawnLocation in the workspace. Captured
-- while it is streamed in (at load / at toggle-on) and cached
-- as a position, because from a far zone it may be streamed
-- out by grab time.
local function findSpawn()
	if spawnPos then return spawnPos end
	local ok, desc = pcall(function() return Workspace:GetDescendants() end)
	if not ok or not desc then return nil end
	for _, d in ipairs(desc) do
		if d:IsA("SpawnLocation") then
			local okP, pos = pcall(function() return d.Position end)
			if okP and pos then
				spawnPos = pos
				return pos
			end
		end
	end
	return nil
end

-- Walk to a point without the farm gate (grab runs while the
-- farm is off, and the farm's own walkTo refuses when farmOn
-- is false). Same stall re-issue + jump as walkTo. Aborts if
-- GRAB is turned off mid-walk.
local function walkToFree(targetPos, maxTime, arriveDist)
	local hum = getHum()
	local root = getRoot()
	if not hum or not root then return false end
	hum:MoveTo(targetPos)
	local waited = 0
	local lastIssue = 0
	local lastX, lastZ = root.Position.X, root.Position.Z
	local stall = 0
	while true do
		if not grabOn then return false end
		local r = getRoot()
		local h = getHum()
		if not r or not h then return false end
		local dx = targetPos.X - r.Position.X
		local dz = targetPos.Z - r.Position.Z
		if math.sqrt(dx * dx + dz * dz) <= arriveDist then return true end
		if maxTime and waited >= maxTime then return false end
		local movedX = r.Position.X - lastX
		local movedZ = r.Position.Z - lastZ
		if math.sqrt(movedX * movedX + movedZ * movedZ) < 1 then
			stall = stall + 0.05
			if stall >= 3 then
				stall = 0
				h:MoveTo(targetPos)
				pcall(function() h.Jump = true end)
			end
		else
			stall = 0
			lastX, lastZ = r.Position.X, r.Position.Z
		end
		-- Humanoid:MoveTo times out after 8s; re-issue well
		-- inside that window so a long walk never pauses
		-- waiting for the stall detector to notice.
		if waited - lastIssue >= MOVE_REISSUE then
			lastIssue = waited
			h:MoveTo(targetPos)
		end
		task.wait(0.05)
		waited = waited + 0.05
	end
end

-- Evasive run back (v1.18, target v1.20): while carrying a grabbed
-- tree, other players can steal it, so the return run weaves,
-- jumps, and steers away from anyone close — a straight-line
-- walk is an easy intercept. Waypoints snake 30 studs ahead
-- of the runner, offset sideways by turns, plus a flee offset
-- away from the nearest other live player within 20 studs.
-- Jumps every 0.8s (the carrier jumps in Daniel's own play,
-- per his Cobalt session). Same 4s MoveTo re-issue and 3s
-- stall recovery as the other walkers. Tuning here is mine,
-- not the game's: weave 12, ahead 30, flee 15, threat 20.
-- Plot pin (v1.20): the run-back target Daniel sets himself.
-- Stand on the plot (safe zone) and tap PLOT — the bot runs
-- back there after every grab instead of the SpawnLocation.
-- Session-only: set it again after re-executing.
local plotPos = nil


local EVADE_WEAVE = 12
local EVADE_AHEAD = 30
local EVADE_FLEE = 15
local EVADE_THREAT = 20
local EVADE_JUMP = 0.8

local function nearestThreatPos(range)
	local root = getRoot()
	if not root then return nil end
	local bestPos = nil
	local bestDist = range
	for _, other in ipairs(Players:GetPlayers()) do
		if other ~= player then
			local ch = other.Character
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			local hum = ch and ch:FindFirstChildOfClass("Humanoid")
			if hrp and hum and hum.Health > 0 then
				local d = (hrp.Position - root.Position).Magnitude
				if d <= bestDist then
					bestDist = d
					bestPos = hrp.Position
				end
			end
		end
	end
	return bestPos
end

local function runBackToSpawn(sp, targetName)
	local hum = getHum()
	local root = getRoot()
	if not hum or not root then return false end
	log("Running back to " .. (targetName or "spawn") .. " (evasive — jumping + weaving).")
	local waited = 0
	local lastIssue = 0
	local lastX, lastZ = root.Position.X, root.Position.Z
	local stall = 0
	local lastJump = 0
	local lastAim = 0
	local weaveSide = 1
	local waypoint = sp
	hum:MoveTo(waypoint)
	while true do
		if not grabOn then return false end
		local r = getRoot()
		local h = getHum()
		if not r or not h then return false end
		local dx = sp.X - r.Position.X
		local dz = sp.Z - r.Position.Z
		local dist = math.sqrt(dx * dx + dz * dz)
		if dist <= 10 then return true end
		if waited >= 300 then return false end
		-- Jump on a timer — a hopping carrier is harder to catch.
		if waited - lastJump >= EVADE_JUMP then
			lastJump = waited
			pcall(function() h.Jump = true end)
		end
		-- Re-aim the waypoint every second: ahead toward spawn,
		-- weaving sideways by turns, plus a flee offset away
		-- from the nearest close player. The dodging never
		-- stops until the run is over (arrival at spawn) — it
		-- only tapers as the spawn gets close, so the weave
		-- and flee shrink toward zero instead of switching
		-- off, and the run still converges.
		if waited - lastAim >= 1 then
			lastAim = waited
			weaveSide = -weaveSide
			local dirX, dirZ = dx / dist, dz / dist
			local px, pz = -dirZ, dirX
			local ahead = math.min(dist, EVADE_AHEAD)
			local weaveScale = math.max(dist / 40, 0.25)
			local fleeScale = math.min(1, dist / 20)
			local ox = dirX * ahead + px * EVADE_WEAVE * weaveSide * weaveScale
			local oz = dirZ * ahead + pz * EVADE_WEAVE * weaveSide * weaveScale
			local threat = nearestThreatPos(EVADE_THREAT)
			if threat then
				local ax, az = r.Position.X - threat.X, r.Position.Z - threat.Z
				local ad = math.sqrt(ax * ax + az * az)
				if ad > 0.1 then
					ox = ox + (ax / ad) * EVADE_FLEE * fleeScale
					oz = oz + (az / ad) * EVADE_FLEE * fleeScale
				end
			end
			waypoint = Vector3.new(r.Position.X + ox, r.Position.Y, r.Position.Z + oz)
			h:MoveTo(waypoint)
			lastIssue = waited
		end
		-- Stall recovery (same as the other walkers) + the 4s
		-- MoveTo re-issue so the run never pauses on the 8s
		-- MoveTo timeout.
		local movedX = r.Position.X - lastX
		local movedZ = r.Position.Z - lastZ
		if math.sqrt(movedX * movedX + movedZ * movedZ) < 1 then
			stall = stall + 0.05
			if stall >= 3 then
				stall = 0
				h:MoveTo(waypoint)
				pcall(function() h.Jump = true end)
			end
		else
			stall = 0
			lastX, lastZ = r.Position.X, r.Position.Z
		end
		if waited - lastIssue >= MOVE_REISSUE then
			lastIssue = waited
			h:MoveTo(waypoint)
		end
		task.wait(0.05)
		waited = waited + 0.05
	end
end


-- Fire one pickup prompt and confirm it went away. Returns true
-- on a confirmed grab.
local function firePickup(prompt, treeName)
	local actionText = ""
	pcall(function() actionText = tostring(prompt.ActionText or "") end)
	local objectText = ""
	pcall(function() objectText = tostring(prompt.ObjectText or "") end)
	local label = actionText
	if objectText ~= "" then label = label .. " " .. objectText end
	if label == "" then label = prompt.Name end
	log("Pickup prompt at " .. treeName .. ": \"" .. label .. "\" (" .. tostring(prompt.Parent and prompt.Parent.Name or "?") .. ")")
	pcall(function() prompt.HoldDuration = 0 end)
	local ok, err = pcall(function() fireproximityprompt(prompt) end)
	if not ok then
		log("Grab failed: fireproximityprompt error — " .. tostring(err))
		return false
	end
	local waited = 0
	while waited < 3 do
		local gone = false
		pcall(function()
			gone = (not prompt.Parent) or (not prompt:IsDescendantOf(Workspace))
		end)
		if gone then
			grabCount = grabCount + 1
			log("Grabbed " .. treeName .. " (\"" .. label .. "\"). Total grabbed: " .. grabCount)
			return true
		end
		task.wait(0.25)
		waited = waited + 0.25
	end
	log("Grab unclear: prompt still there after firing — continuing anyway.")
	return false
end

-- After a chop at treePos: poll briefly for the pickup prompt,
-- grab it, then run back to spawn. Returns true if a spawn run
-- happened (caller re-arms zone travel).
-- Variant detection (v1.14): a tree's variant tags come from
-- the game's own variant vocabulary — size Giant (scale 20-40)
-- / Colossal (85-105) and mutations UFO / Golden
-- (PART_SIZE_RANGE + PART_MUTATION_ORDER in the w5 dump). Tags
-- are read off the chopped tree's attributes (Mutation,
-- MutationLook, Scale), its names, and the pickup prompt's
-- text — whichever names them. A tag is a substring match, so
-- "Golden Oak" and "Giant Golden" both read correctly.
-- The game's own mutation order (w5 parts config):
-- PART_MUTATION_ORDER = { "UFO", "Golden" }.
local PART_MUTATION_ORDER = { "UFO", "Golden" }

local function treeVariants(signals, prompt)
	local found = {}
	local function addFrom(text)
		if text == nil then return end
		local low = string.lower(tostring(text))
		for _, v in ipairs(VARIANTS) do
			if string.find(low, string.lower(v), 1, true) then
				found[v] = true
			end
		end
	end
	-- A numeric Mutation is an index into the order table
	-- (1 = UFO, 2 = Golden). Only used for the Mutation /
	-- MutationLook fields themselves, never for arbitrary
	-- attributes (a stray 1 or 2 elsewhere is not a mutation).
	local function addMutationIndex(n)
		if type(n) == "number" then
			local name = PART_MUTATION_ORDER[n]
			if name then found[name] = true end
		end
	end
	local function scanAttrs(attrs)
		if type(attrs) ~= "table" then return end
		for k, val in pairs(attrs) do
			addFrom(val)
			if k == "Mutation" or k == "MutationLook" then
				addMutationIndex(val)
			end
		end
	end
	if signals then
		addFrom(signals.mutation)
		addMutationIndex(signals.mutation)
		addFrom(signals.mutationLook)
		addMutationIndex(signals.mutationLook)
		addFrom(signals.treeName)
		addFrom(signals.modelName)
		-- v1.21: scan EVERY attribute value, not just the
		-- named ones — the mutation may live under a name
		-- I didn't guess.
		scanAttrs(signals.attrs)
		if type(signals.scale) == "number" then
			-- v1.21: the game's own TierOf (STANDARD_SCALE = 3):
			-- Giant >= 12, Colossal >= 60 — not my old 20/85.
			if signals.scale >= 60 then found["Colossal"] = true
			elseif signals.scale >= 12 then found["Giant"] = true end
		end
	end
	if prompt then
		pcall(function()
			addFrom(prompt.ActionText)
			addFrom(prompt.ObjectText)
			local par = prompt.Parent
			if par then
				addFrom(par.Name)
				-- v1.21: the prompt's parent (the Pot) may carry
				-- the mutation attributes.
				scanAttrs(par:GetAttributes())
				local gp = par.Parent
				if gp then
					addFrom(gp.Name)
					scanAttrs(gp:GetAttributes())
				end
			end
		end)
	end
	return found
end


local function variantListText(found)
	local names = {}
	for _, v in ipairs(VARIANTS) do
		if found[v] then names[#names + 1] = v end
	end
	if #names == 0 then return "unknown" end
	return table.concat(names, "+")
end


-- One-line dump of everything the variant detector saw, so a
-- missed mutation shows exactly where (or whether) it lives.
local function dumpSignals(signals, prompt)
	local parts = {}
	if signals and type(signals.attrs) == "table" then
		for k, v in pairs(signals.attrs) do
			parts[#parts + 1] = tostring(k) .. "=" .. tostring(v)
		end
	end
	if signals and signals.modelName then
		parts[#parts + 1] = "model=" .. tostring(signals.modelName)
	end
	if prompt then
		pcall(function()
			parts[#parts + 1] = "prompt=\"" .. tostring(prompt.ActionText or "") .. "\""
			if prompt.Parent then
				parts[#parts + 1] = "parent=" .. tostring(prompt.Parent.Name)
			end
		end)
	end
	if #parts == 0 then return "none" end
	return table.concat(parts, ", ")
end


local function grabVariantAt(treePos, treeName, signals)
	local prompt = nil
	local waited = 0
	while waited <= GRAB_WAIT do
		prompt = findPickupPrompt(treePos)
		if prompt then break end
		task.wait(0.25)
		waited = waited + 0.25
	end
	if not prompt then
		log("No pickup prompt at " .. treeName .. " after chop.")
		return false
	end
	-- v1.14: only grab variants the dropdown has selected.
	-- A prompt with no readable variant is grabbed anyway and
	-- logged as unknown (fail-open while detection is proven).
	local variants = treeVariants(signals, prompt)
	log("Signals for " .. treeName .. ": " .. dumpSignals(signals, prompt) .. " -> " .. variantListText(variants) .. ".")
	local wanted = false
	local anyKnown = false
	for v, _ in pairs(variants) do
		anyKnown = true
		if variantSel[v] then wanted = true end
	end
	if anyKnown and not wanted then
		log("Skipped " .. treeName .. " (variants: " .. variantListText(variants) .. " — not selected).")
		return false
	end
	if not anyKnown then
		log("Pickup prompt at " .. treeName .. " (variant unknown — grabbing anyway).")
	else
		log("Pickup prompt at " .. treeName .. " (variants: " .. variantListText(variants) .. ").")
	end
	-- Walk onto the prompt if it is out of easy reach
	-- (fireproximityprompt works at any distance, but standing
	-- on it keeps the grab honest and visible).
	local ppos = promptPosition(prompt)
	if ppos then
		local root = getRoot()
		if root and (ppos - root.Position).Magnitude > 6 then
			walkToFree(ppos, 10, 4)
		end
	end
	if not firePickup(prompt, treeName) then return false end
	-- v1.20: run back to the pinned plot (the safe zone), not
	-- the SpawnLocation — the spawn is not where the carry
	-- completes. No pin yet: fall back to the SpawnLocation.
	local dest = plotPos or findSpawn()
	local destName = plotPos and "plot" or "spawn"
	if not dest then
		log("Grabbed " .. treeName .. ", but no plot set and no spawn found — staying here, resuming farm.")
		return false
	end
	if runBackToSpawn(dest, destName) then
		log("Back at " .. destName .. ". Resuming farm.")
		return true
	else
		log("Could not reach " .. destName .. " — resuming farm from here.")
		return false
	end
end

-- Background watcher: while GRAB is on and AUTO FARM is off
-- (manual chopping), grab any pickup prompt that appears near
-- the player and run back to the plot. While the farm runs, the
-- farm loop owns grabbing and this watcher sleeps.
local function grabLoop(myGen)
	while grabOn and grabGen == myGen do
		if farmOn then
			task.wait(1)
		else
			local root = getRoot()
			if root and findPickupPrompt(root.Position) then
				grabVariantAt(root.Position, "nearby tree")
			end
			task.wait(0.5)
		end
	end
end


local function farmLoop(myGen)
	local pace = swingPace()
	log("ZONE FARM started in " .. currentZone() .. " (swing pace " .. string.format("%.3f", pace) .. "s, SwingSpeed2x pass: " .. (passOwned() and "yes" or "no") .. ").")
	-- The world (Map, Functional.Trees) may still be replicating
	-- when AUTO FARM is pressed early; wait briefly for it.
	local waitedWorld = 0
	while waitedWorld < 10 and (not Workspace:FindFirstChild("Map")
		or not Workspace:FindFirstChild("Functional")) do
		task.wait(0.5)
		waitedWorld = waitedWorld + 0.5
	end
	if Workspace:FindFirstChild("Map") and Workspace:FindFirstChild("Functional") then
		log("World ready (Map + Functional present).")
	else
		log("WARNING: Map/Functional not present after 10s — travel may fail.")
	end
	local warnedNoTrees = false
	local warnedNoAxe = false
	local lastZone = nil
	local lastTravelLog = nil
	local lastAnchorLog = nil
	local travelTriedZone = nil
	local pendingTree = nil
	local lastChar = nil
	while farmOn and farmGen == myGen do
		-- A respawn during travel must re-arm travel, or the bot
		-- would stand still polling trees forever.
		local ch = player.Character
		if ch ~= lastChar then
			lastChar = ch
			travelTriedZone = nil
			lastZone = nil
		end
		local zone = currentZone()
		local traveling = zone ~= lastZone
		if traveling and zone ~= travelTriedZone then
			travelTriedZone = zone
			if zone ~= lastTravelLog then
				log("Running to " .. zone .. "...")
				lastTravelLog = zone
			end
			-- Phase 1: walk along Z into the zone's band. The band
			-- comes from Functional markers (always present),
			-- so this works from anywhere on the map. Target =
			-- current X, band-mid Z; 10 studs (XZ) counts as in.
			local band, bandErr = zoneBand(zone)
			if band then
				local root = getRoot()
				local midTxt = "Zone band for " .. zone .. ": Z " .. math.floor(band.lo) .. " to " .. math.floor(band.hi) .. " (mid " .. math.floor(band.mid) .. ")."
				if band.missing then
					midTxt = midTxt .. " (missing end parts: " .. band.missing .. ")"
				end
				log(midTxt)
				if root then
					local dest = Vector3.new(root.Position.X, root.Position.Y, band.mid)
					local okB, arrivedB = pcall(walkTo, dest, nil, 300, 10, true)
					if okB and arrivedB then
						log("In " .. zone .. " Z band, looking for trees.")
						lastZone = zone
						traveling = false
					else
						log("Could not reach " .. zone .. " Z band in 300s — trying area anchor, then trees.")
					end
				end
			else
				log("Zone band for " .. zone .. " unavailable (" .. tostring(bandErr) .. ") — trying area anchor.")
			end
			-- Phase 2: run to the zone's area model (may be
			-- streamed-out/empty from far away — the band above
			-- is the primary path now).
			if traveling then
				local anchor, matched = zoneAnchor(zone)
				if anchor then
					local root = getRoot()
					local dist = root and math.floor(math.sqrt((anchor.X - root.Position.X) ^ 2 + (anchor.Z - root.Position.Z) ^ 2)) or -1
					log("Zone anchor for " .. zone .. " (" .. tostring(matched) .. ") at (" .. math.floor(anchor.X) .. ", " .. math.floor(anchor.Z) .. "), " .. dist .. " studs away.")
					local okA, arrivedA = pcall(walkTo, anchor, nil, 300, 30, true)
					if okA and arrivedA then
						log("In " .. zone .. ", looking for trees.")
						lastZone = zone
						traveling = false
					else
						log("Could not reach " .. zone .. " area in 300s — trying its trees directly.")
					end
				elseif zone ~= lastAnchorLog then
					lastAnchorLog = zone
					local names = areaNames()
					log("Zone anchor for " .. zone .. " NOT FOUND — Map/Areas has: " .. (names and (#names > 0 and table.concat(names, ", ") or "(no children)") or "(Map/Areas missing)") .. ". Trying a Z march.")
				end
			end
			-- Phase 3: march along Z in the zone-march direction
			-- until a target-zone tree streams in. This needs no
			-- distant part at all — only the march direction,
			-- which comes from nearby end parts vs the reference.
			if traveling then
				local dir, dirInfo = marchDirection()
				if dir then
					log("Marching to " .. zone .. " (" .. dirInfo .. ").")
					if marchToZone(zone, dir) then
						log("Reached " .. zone .. " area (its trees streamed in).")
					else
						log("March to " .. zone .. " stopped (farm off or character lost).")
					end
				else
					log("March direction unknown (" .. tostring(dirInfo) .. ") — cannot march to " .. zone .. ".")
				end
			end
		end
		-- A tree pre-scanned while chopping the last one jumps
		-- the queue: no fresh scan between trees.
		local tree = nil
		if pendingTree and pendingTree.Parent and not pendingTree:GetAttribute("Broken") and treeInZone(pendingTree, zone) then
			tree = pendingTree
		else
			tree = findTree(zone)
		end
		pendingTree = nil
		if not tree then
			if not warnedNoTrees then
				log("No " .. zone .. " trees found — waiting for trees to respawn.")
				warnedNoTrees = true
			end
			task.wait(2)
		else
			warnedNoTrees = false
			local name = tostring(tree:GetAttribute("TreeName") or "?")
			if traveling then
				log("Running to " .. zone .. " (" .. name .. ").")
			else
				log("Walking to " .. name .. " (" .. zone .. ").")
			end
			setDetail("Tree: " .. name .. " (" .. zone .. ")")
			local ok, arrived = pcall(walkToTree, tree, traveling)
			if ok and arrived then
				lastZone = zone
				-- v1.13: remember where this tree stood, so the
				-- grab step can find its pickup prompt after the
				-- chop (the tree may despawn on breaking).
				local treePos = nil
				local okPiv, piv = pcall(function() return tree:GetPivot() end)
				if okPiv and piv then treePos = piv.Position end
				-- Swing until it breaks or despawns. The pace is
				-- cached per tree, the next tree is pre-scanned
				-- every second DURING the chop (so the scan never
				-- sits between trees), and the pace wait is sliced
				-- into 0.05s checks so a killing blow is noticed
				-- at once instead of after a full pace wait.
				local treePace = swingPace()
				local nextTree = nil
				local nextScan = 0
				while farmOn and farmGen == myGen and tree.Parent
					and not tree:GetAttribute("Broken") do
					local tool = ensureAxe()
					if not tool then
						if not warnedNoAxe then
							log("No axe tool found — equip a bat/axe (BatId tool) first.")
							warnedNoAxe = true
						end
						task.wait(3)
						break
					end
					warnedNoAxe = false
					if tool.Enabled then
						pcall(function() tool:Activate() end)
					end
					local now = os.clock()
					if now >= nextScan then
						nextScan = now + 1
						nextTree = findTree(zone, tree)
					end
					local waited = 0
					while waited < treePace do
						if not farmOn or farmGen ~= myGen then break end
						if not tree.Parent or tree:GetAttribute("Broken") then break end
						task.wait(0.05)
						waited = waited + 0.05
					end
				end
				if tree:GetAttribute("Broken") or not tree.Parent then
					choppedCount = choppedCount + 1
					log("Chopped " .. name .. " (" .. zone .. "). Total: " .. choppedCount)
					setStatus("Zone: " .. zone .. " | chopped: " .. choppedCount .. " | grabbed: " .. grabCount)
					pendingTree = nextTree
					-- GRAB (v1.13): a chopped variant tree leaves a
					-- pickup prompt behind. Grab it, run back to
					-- spawn, then re-arm travel so the farm marches
					-- back into the zone.
					-- v1.14: capture the tree's variant signals
					-- while it still exists (it may despawn).
					local signals = nil
					if grabOn and treePos then
						signals = {}
						pcall(function()
							signals.mutation = tree:GetAttribute("Mutation")
							signals.mutationLook = tree:GetAttribute("MutationLook")
							signals.scale = tree:GetAttribute("Scale")
							signals.treeName = tree:GetAttribute("TreeName")
							signals.modelName = tree.Name
							signals.attrs = tree:GetAttributes()
						end)
					end
					if grabOn and treePos then
						if grabVariantAt(treePos, name, signals) then
							pendingTree = nil
							lastZone = nil
							travelTriedZone = nil
						end
					end
				end
			else
				if not ok then
					log("Walk error: " .. tostring(arrived) .. " — moving to the next tree.")
				elseif tree.Parent and not tree:GetAttribute("Broken") then
					if traveling then
						log("Could not reach " .. zone .. " in 180s — trying the next tree there.")
					else
						log("Could not reach " .. name .. " in 120s, skipping it for 60s.")
						skippedUntil[tree] = os.clock() + 60
					end
				end
			end
		end
	end
	log("ZONE FARM stopped after " .. choppedCount .. " trees.")
end


-- Standalone constant swinging: equips the BatId axe and Activates
-- at the manual swing pace, independent of zones and trees. This
-- is the manual-click equivalent: the server still gates damage
-- by its cooldown and by whether a tree is in the hitbox, so
-- swinging in the air earns nothing — it just never stops.
local function swingLoop(myGen)
	local pace = swingPace()
	log("AUTO SWING on (pace " .. string.format("%.3f", pace) .. "s).")
	local warned = false
	while swingOn and swingGen == myGen do
		local tool = ensureAxe()
		if not tool then
			if not warned then
				log("AUTO SWING: no axe tool found — equip a bat/axe (BatId tool) first.")
				warned = true
			end
			task.wait(3)
		else
			warned = false
			if tool.Enabled then
				pcall(function() tool:Activate() end)
			end
			task.wait(swingPace())
		end
	end
	log("AUTO SWING off.")
end


-- AURA_RANGE: a player counts as "in range" within this distance.
local AURA_RANGE = 10

-- Nearest other live player within AURA_RANGE of the local root,
-- or nil. Skips the local player and dead/respawning characters.
local function nearestPlayerInRange()
	local root = getRoot()
	if not root then return nil, nil end
	local best = nil
	local bestDist = AURA_RANGE
	for _, other in ipairs(Players:GetPlayers()) do
		if other ~= player then
			local ch = other.Character
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			local hum = ch and ch:FindFirstChildOfClass("Humanoid")
			if hrp and hum and hum.Health > 0 then
				local d = (hrp.Position - root.Position).Magnitude
				if d <= bestDist then
					bestDist = d
					best = other
				end
			end
		end
	end
	return best, bestDist
end

-- AURA: while ON, swing the bat whenever the bat is equipped and
-- another player is in range — face them first (the hitbox is
-- directional, forward of the player) and Activate at the manual
-- pace. Nobody near: poll every 0.25s and swing nothing. The
-- server still decides whether a swing lands; if the bat does
-- not damage players in this game, this just swings air.
local function auraLoop(myGen)
	log("AURA on (Dream Bat, range " .. AURA_RANGE .. " studs).")
	local warnedNoAxe = false
	local lastTarget = nil
	while auraOn and auraGen == myGen do
		local tool = ensureDreamBat()
		if not tool then
			if not warnedNoAxe then
				log("AURA: Dream Bat not found — own/equip the Dream Bat first.")
				warnedNoAxe = true
			end
			task.wait(3)
		else
			warnedNoAxe = false
			local target, dist = nearestPlayerInRange()
			if target then
				local name = target.Name
				if name ~= lastTarget then
					lastTarget = name
					log("AURA target: " .. name .. " (" .. math.floor(dist) .. " studs).")
				end
				local ch = target.Character
				local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
				local r = getRoot()
				if hrp and r then
					pcall(function()
						local pos = r.Position
						r.CFrame = CFrame.new(pos, Vector3.new(hrp.Position.X, pos.Y, hrp.Position.Z))
					end)
					if tool.Enabled then
						pcall(function() tool:Activate() end)
					end
					task.wait(swingPace())
				else
					task.wait(0.25)
				end
			else
				lastTarget = nil
				task.wait(0.25)
			end
		end
	end
	log("AURA off.")
end


-- Instant proximity prompts: HoldDuration is a client-side
-- property, so setting it to 0 makes a prompt complete on one
-- tap instead of a hold. Nothing is fired for the player — the
-- prompt still has to be tapped, and the server still runs its
-- own checks when it triggers. Toggling off restores every
-- prompt's original hold time.
local function applyInstant(prompt)
	if prompt:IsA("ProximityPrompt") and promptOriginals[prompt] == nil then
		promptOriginals[prompt] = prompt.HoldDuration
		prompt.HoldDuration = 0
	end
end

local function setPrompts(on)
	if on then
		local count = 0
		for _, inst in ipairs(Workspace:GetDescendants()) do
			if inst:IsA("ProximityPrompt") then
				applyInstant(inst)
				count = count + 1
			end
		end
		if promptConn then promptConn:Disconnect() end
		promptConn = Workspace.DescendantAdded:Connect(function(inst)
			if promptOn then applyInstant(inst) end
		end)
		log("Instant prompts ON (" .. count .. " prompts set to 0s hold).")
	else
		if promptConn then
			promptConn:Disconnect()
			promptConn = nil
		end
		local restored = 0
		for prompt, dur in pairs(promptOriginals) do
			pcall(function()
				if prompt.Parent then
					prompt.HoldDuration = dur
					restored = restored + 1
				end
			end)
			promptOriginals[prompt] = nil
		end
		log("Instant prompts OFF (" .. restored .. " prompts restored).")
	end
end

local function variantSummaryText()
	local names = {}
	for _, v in ipairs(VARIANTS) do
		if variantSel[v] then names[#names + 1] = v end
	end
	if #names == 4 then return "All" end
	if #names == 0 then return "None" end
	return table.concat(names, "+")
end

-- Stop every Forest loop (Stop Everything backstop + re-execute
-- cleanup). The Rayfield toggles also do this through their
-- callbacks when Stop Everything :Set(false)s them; this is the
-- direct off in case a handle is missing.
local function stopForest()
	farmOn = false
	farmGen = farmGen + 1
	swingOn = false
	swingGen = swingGen + 1
	auraOn = false
	auraGen = auraGen + 1
	promptOn = false
	pcall(setPrompts, false)
	grabOn = false
	grabGen = grabGen + 1
end


-- Stop Everything (button): turn every FEATURE off through its own
-- switch so the menu's permanent infrastructure (respawn hooks,
-- jump/noclip listeners, join/leave hooks) keeps working afterwards.
-- The full cleanup() below is only for re-execute teardown.
local function stopAllFeatures()
    for _, t in pairs(featureToggles) do
        pcall(function() t:Set(false) end)
    end
    -- backstop direct offs (idempotent) in case a handle is missing
    toggles.speedBoost = false
    toggles.infiniteJump = false
    toggles.autoBatToggled = false
    toggles.instantProximity = false
    toggles.multiPrompt = false
    toggles.speedBypassCFrame = false
    toggles.antiAFK = false
    toggles.autoCollect = false
    isAutoUpgrading = false
    aimbotFloatVisible = false
    refreshAimbotUI()
    SetNoClip(false)
    setSpeedBypass(false)
    setPlayerESP(false)
    setBaseESP(false)
    setHitbox(false)
    stopBatAimbot()
    setInstantProximity(false)
    setMultiPickup(false)
    setAutoCollect(false)
    stopForest()
    if fishingStopAll then fishingStopAll() end
    if plantStopAll then plantStopAll() end
    if jumpStopAll then jumpStopAll() end
    resetWalkSpeed()
end

--============================================================================
-- CLEANUP
--============================================================================
local function cleanup()
    stopAllFeatures()
    toggles.speedBoost = false
    toggles.infiniteJump = false
    toggles.autoBatToggled = false
    toggles.instantProximity = false
    toggles.multiPrompt = false
    toggles.speedBypassCFrame = false
    toggles.antiAFK = false
    toggles.autoCollect = false
    isAutoUpgrading = false
    aimbotFloatVisible = false
    if aimFloatBtn then
        aimFloatBtn.Visible = false
    end

    SetNoClip(false)
    Config.ESP.Players = false
    Config.ESP.PlayerBases = false
    Config.Hitbox.Enabled = false

    for _, connection in pairs(State.connections) do
        safeDisconnect(connection)
    end
    table.clear(State.connections)

    for _, conn in pairs(hitboxRespawnConns) do
        safeDisconnect(conn)
    end
    table.clear(hitboxRespawnConns)

    stopBatAimbot()
    StopPlayerBaseTracking()

    if State.loops.autoCollect then
        task.cancel(State.loops.autoCollect)
        State.loops.autoCollect = nil
    end

    if State.loops.multiPrompt then
        task.cancel(State.loops.multiPrompt)
        State.loops.multiPrompt = nil
    end

    if State.loops.espUpdater then
        task.cancel(State.loops.espUpdater)
        State.loops.espUpdater = nil
    end

    if physicsVelocityConstraint then
        safeDestroy(physicsVelocityConstraint)
    end

    if physicsAttachment then
        safeDestroy(physicsAttachment)
    end

    local humanoid = GetHumanoid(GetCharacter())
    if humanoid then
        humanoid.PlatformStand = false
        humanoid.WalkSpeed = 16
    end

    for playerTarget in pairs(State.playerESPObjects) do
        RemovePlayerESP(playerTarget)
    end

    for _, connection in pairs(State.playerConnections) do
        safeDisconnect(connection)
    end
    table.clear(State.playerConnections)

    for prompt, duration in pairs(State.originalHoldDurations) do
        if prompt and prompt.Parent then
            prompt.HoldDuration = duration
        end
    end
    table.clear(State.originalHoldDurations)
end

--============================================================================
-- RAYFIELD GUI (Gen 2) - everything above is feature logic, this is the skin
--============================================================================
-- AbN-v3.20 (Nov 27, Daniel): Rayfield is now EMBEDDED — no download at load.
-- The Nov 27 ConnectFail (5 failed fetches of https://sirius.menu/rayfield,
-- same as the Nov 22 v3.6 failure) can no longer kill the menu: the verified
-- sirius.menu build 1.761 source (189,991 bytes, fetched Nov 22, 2026) is
-- pasted below and runs inline. Its icons/reporter/sia fetches are optional
-- and degrade gracefully (icons just do not render offline).
-- Window.ModifyTheme verified present in 1.761.
local Rayfield = (function()
--[[

	Rayfield Interface Suite
	by Sirius

	shlex  | Designing + Programming
	iRay   | Programming
	Max    | Programming
	Damian | Programming

]]

-- Read first, so secure mode covers Rayfield's output from its first line.
local secureMode = false
if getgenv then
	local ok, result = pcall(function() return getgenv().RAYFIELD_SECURE end)
	if ok and result then secureMode = true end
end

-- Rayfield's own console output goes through these locals. Under secure mode they are silent.
-- They are never assigned as globals: in an executor those are shared with every other script.
local warn, print, error, assert = warn, print, error, assert
if secureMode then
	local rawError = error
	local rawAssert = assert
	warn = function(...) end
	print = function(...) end
	error = function(_, level) rawError("", level) end
	assert = function(v, ...) return rawAssert(v) end
end

if debugX then
	warn('Initialising Rayfield')
end



local function getService(name)
	local service = game:GetService(name)
	return if cloneref then cloneref(service) else service
end

-- Remote modules are fetched from a fixed commit rather than a branch, so what runs is exactly what
-- was reviewed and a push to a branch can't change it under every running script. Bump this to
-- ship a new reporter or icon set. sirius-gate pins its reporter to the same commit.
local RAYFIELD_COMMIT = "435bfd9d61b59db45aad7aeb023e25710eec466a" -- SiriusSoftwareLtd/Rayfield: reporter.lua, icons.lua, sia.lua
local RAYFIELD_RAW = "https://raw.githubusercontent.com/SiriusSoftwareLtd/Rayfield/" .. RAYFIELD_COMMIT .. "/"

-- Services
local UserInputService = getService("UserInputService")
local TweenService = getService("TweenService")
local Players = getService("Players")
local CoreGui = getService("CoreGui")

-- Some executors have no task.cancel. Without it the thread is left to finish on its own.
local function cancelThread(thread: thread)
	if task.cancel then
		pcall(task.cancel, thread)
	end
end

-- Loads and executes a function hosted on a remote URL. Cancels the request if the requested URL takes too long to respond.
-- Errors with the function are caught and logged to the output
local function loadWithTimeout(url: string, timeout: number?): ...any
	assert(type(url) == "string", "Expected string, got " .. type(url))
	timeout = timeout or 5
	local requestCompleted = false
	local success, result = false, nil

	local requestThread = task.spawn(function()
		local fetchSuccess, fetchResult = pcall(game.HttpGet, game, url) -- game:HttpGet(url)
		-- If the request fails the content can be empty, even if fetchSuccess is true
		if not fetchSuccess or #fetchResult == 0 then
			if #fetchResult == 0 then
				fetchResult = "Empty response" -- Set the error message
			end
			success, result = false, fetchResult
			requestCompleted = true
			return
		end
		local content = fetchResult -- Fetched content
		local execSuccess, execResult = pcall(function()
			return loadstring(content)()
		end)
		success, result = execSuccess, execResult
		requestCompleted = true
	end)

	local timeoutThread = task.delay(timeout, function()
		if not requestCompleted then
			warn("Request for " .. url .. " timed out after " .. tostring(timeout) .. " seconds")
			cancelThread(requestThread)
			result = "Request timed out"
			requestCompleted = true
		end
	end)

	-- Wait for completion or timeout
	while not requestCompleted do
		task.wait()
	end
	-- Cancel timeout thread if still running when request completes
	if coroutine.status(timeoutThread) ~= "dead" then
		cancelThread(timeoutThread)
	end
	if not success then
		warn("Failed to process " .. tostring(url) .. ": " .. tostring(result))
	end
	return if success then result else nil
end

local requestsDisabled = false
local analyticsOptOut = false -- the player set getgenv().RAYFIELD_ANALYTICS = false
local customAssetId = nil
if getgenv then
	local ok, result = pcall(function() return getgenv().DISABLE_RAYFIELD_REQUESTS end)
	if ok and result then requestsDisabled = true end
	local ok2, result2 = pcall(function() return getgenv().RAYFIELD_ASSET_ID end)
	if ok2 and type(result2) == "number" then customAssetId = result2 end
	local ok3, result3 = pcall(function() return getgenv().RAYFIELD_ANALYTICS end)
	if ok3 and result3 == false then analyticsOptOut = true end
end

local secureWarnings = {}
local customAssets = {}

local function secureNotify(wType, title, content)
	if secureWarnings[wType] then return end
	secureWarnings[wType] = true
	task.spawn(function()
		while not RayfieldLibrary or not RayfieldLibrary.Notify do task.wait(0.5) end
		RayfieldLibrary:Notify({
			Title = title,
			Content = content,
			Duration = 8,
		})
	end)
end
local InterfaceBuild = 'UU2NX'
local Release = "Build 1.761"
local RayfieldFolder = "Rayfield"
local ConfigurationFolder = RayfieldFolder.."/Configurations"
local ConfigurationExtension = ".rfld"
local settingsTable = {
	General = {
		-- if needs be in order just make getSetting(name)
		rayfieldOpen = {Type = 'bind', Value = 'K', Name = 'Rayfield Keybind'},
		-- buildwarnings
		-- rayfieldprompts

	},
	System = {
		usageAnalytics = {
			Type = 'toggle',
			Value = true,
			Name = 'Usage analytics',
			Description = 'Sends anonymous counts of which parts of this window are used. Never your name, what you type or your messages. sirius.menu/privacy',
		},
	}
}

-- Settings that have been overridden by the developer. These will not be saved to the user's configuration file
-- Overridden settings always take precedence over settings in the configuration file, and are cleared if the user changes the setting in the UI
local overriddenSettings: { [string]: any } = {} -- For example, overriddenSettings["System.rayfieldOpen"] = "J"
local function overrideSetting(category: string, name: string, value: any)
	overriddenSettings[category .. "." .. name] = value
end

local function getSetting(category: string, name: string): any
	if overriddenSettings[category .. "." .. name] ~= nil then
		return overriddenSettings[category .. "." .. name]
	elseif settingsTable[category][name] ~= nil then
		return settingsTable[category][name].Value
	end
end

-- If requests/analytics have been disabled by the developer or the player, set the user-facing
-- setting to false as well
if requestsDisabled or analyticsOptOut then
	overrideSetting("System", "usageAnalytics", false)
end

local HttpService = getService('HttpService')
local RunService = getService('RunService')

-- Environment Check
local useStudio = RunService:IsStudio() or false

local settingsCreated = false
local settingsInitialized = false -- Whether the UI elements in the settings page have been set to the proper values
local requestFunc = (syn and syn.request) or (fluxus and fluxus.request) or (http and http.request) or http_request or request


-- The function below provides a safe alternative for calling error-prone functions
-- Especially useful for filesystem function (writefile, makefolder, etc.)
local function callSafely(func, ...)
	if func then
		local success, result = pcall(func, ...)
		if not success then
			warn("Rayfield | Function failed with error: ", result)
			return false
		else
			return result
		end
	end
end

-- Ensures a folder exists by creating it if needed
local function ensureFolder(folderPath)
	if isfolder and not callSafely(isfolder, folderPath) then
		callSafely(makefolder, folderPath)
	end
end

-- Folder and file names a hub supplies go into paths under the executor's workspace, so they can't
-- be allowed to climb out of it. Removing a character can expose a new "..", so ".:./" is cleaned
-- of the character first and the dots after, repeating until nothing changes.
local function stripTraversal(text: string): string
	local previous
	repeat
		previous = text
		text = string.gsub(text, "%.%.", "")
	until text == previous
	return text
end

-- Keeps "/" so a hub can still nest its folder, but never a leading one, a drive letter or "..".
local function sanitizeFolderName(value: any): string
	local text = string.gsub(string.gsub(tostring(value), "\\", "/"), "[:%c]", "")
	text = string.gsub(stripTraversal(text), "/+", "/")
	return (string.gsub(text, "^/+", ""))
end

-- A single file name: no slashes of either kind, control characters or "..".
local function sanitizeFileName(value: any): string
	local text = string.gsub(tostring(value), "[/\\%c]", "")
	return stripTraversal(text)
end

local function loadSettings()
	local file = nil

	local success, result =	pcall(function()
		if callSafely(isfolder, RayfieldFolder) then
			if callSafely(isfile, RayfieldFolder..'/settings'..ConfigurationExtension) then
				file = callSafely(readfile, RayfieldFolder..'/settings'..ConfigurationExtension)
			end
		end

		-- for debug in studio
		if useStudio then
			file = [[
	{"General":{"rayfieldOpen":{"Value":"K","Type":"bind","Name":"Rayfield Keybind","Element":{"HoldToInteract":false,"Ext":true,"Name":"Rayfield Keybind","Set":null,"CallOnChange":true,"Callback":null,"CurrentKeybind":"K"}}},"System":{"usageAnalytics":{"Value":false,"Type":"toggle","Name":"Usage analytics","Element":{"Ext":true,"Name":"Usage analytics","Set":null,"CurrentValue":false,"Callback":null}}}}
]]
		end

		if file then
			local decodeSuccess, decodedFile = pcall(function() return HttpService:JSONDecode(file) end)
			if decodeSuccess then
				file = decodedFile
			else
				file = {}
			end
		else
			file = {}
		end


		if not settingsCreated then
			return
		end

		-- Check if settings file has any entries
		if next(file) ~= nil then
			-- If it does, apply them
			for categoryName, categoryTable in file do
				for settingName, setting in categoryTable do
					local default = settingsTable[categoryName] and settingsTable[categoryName][settingName]
					if not default then continue end -- ignore keys not in settingsTable (old/renamed settings)
					local settingType = typeof(default.Value)
					-- Make sure setting has the correct type
					if not (settingType == typeof(setting.Value)) then
						warn("Rayfield | Error parsing settings file. '"..settingName.."' must be a "..settingType)
						continue
					end
					default.Value = setting.Value
				end
			end
		end
		-- Apply the actual setting value to UI elements
		for categoryName, categoryTable in settingsTable do
			for settingName, setting in categoryTable do
				if setting.Element then
					setting.Element:Set(getSetting(categoryName, settingName))
				end
			end
		end
		settingsInitialized = true
	end)

	if not success then 
		if writefile then
			warn('Rayfield had an issue accessing configuration saving capability.')
		end
	end
end

if debugX then
	warn('Now Loading Settings Configuration')
end

loadSettings()

if debugX then
	warn('Settings Loaded')
end

local ANALYTICS_TOKEN = "05de7f9fd320d3b8428cd1c77014a337b85b6c8efee2c5914f5ab5700c354b9a"

-- The reporter is fetched only at the moment it is about to be used, and only if the user hasn't
-- opted out and the developer hasn't set DISABLE_RAYFIELD_REQUESTS. Opting out means no request to
-- GitHub for it either, not just no event sent.
local reporter = nil
local reporterLoaded = false
local function loadReporter()
	if reporterLoaded then return reporter end
	reporterLoaded = true
	if requestsDisabled or useStudio then return nil end

	local fetchSuccess, fetchResult = pcall((game :: any).HttpGet, game, RAYFIELD_RAW .. "reporter.lua")
	if fetchSuccess and #fetchResult > 0 then
		local execSuccess, Analytics = pcall(function()
			return (loadstring(fetchResult) :: any)()
		end)
		if execSuccess and Analytics then
			pcall(function()
				reporter = Analytics.new({
					url          = "https://rayfield-collect.sirius-software-ltd.workers.dev",
					token        = ANALYTICS_TOKEN,
					product_name = "Rayfield",
					category     = "UILibrary",
				})
			end)
		end
	end
	return reporter
end

-- Whether analytics may be sent right now. A saved opt-out is only known once the settings file has
-- been applied, so until then the answer is no; an executor that can't read files has nothing saved
-- to respect, so the default applies there, and getgenv().RAYFIELD_ANALYTICS = false is the
-- player's way to opt out.
local function analyticsAllowed(): boolean
	if requestsDisabled or analyticsOptOut or useStudio then return false end
	if not getSetting("System", "usageAnalytics") then return false end
	return settingsInitialized or not (isfile and readfile)
end

-- SIA (sia.lua) counts which parts of a window players use. Like the reporter it is
-- fetched at the pinned commit, and only once analytics are allowed. It starts as a window is
-- created, before the key system and the settings page, so until the settings page has applied
-- the saved file, the file itself is read for an opt-out.
local SIA_TOKEN = "sia_rayfield_bd0f30653a58a75bac2987e3"

local sia = nil
local siaState = "off" -- "loading" while sia.lua is fetched, then "on"
local siaQueue = {} -- calls made while it loads, run in order once it has
local siaElements = {} -- every element made, registered whenever the client starts
local siaScript = nil -- the window's script details, kept for a restart from settings
local siaLoads = 0 -- counts starts, so a load the player cancelled and restarted gives way

local function savedAnalyticsChoice(): boolean?
	local ok, value = pcall(function()
		local path = RayfieldFolder .. "/settings" .. ConfigurationExtension
		if not (isfile and readfile and isfile(path)) then return nil end
		return HttpService:JSONDecode(readfile(path)).System.usageAnalytics.Value
	end)
	return if ok and type(value) == "boolean" then value else nil
end

local function siaAllowed(): boolean
	if requestsDisabled or analyticsOptOut or useStudio then return false end
	if not getSetting("System", "usageAnalytics") then return false end
	return settingsInitialized or savedAnalyticsChoice() ~= false
end

-- Runs fn(client) now, after the client loads, or not at all when SIA is off.
local function siaRun(fn: (any) -> ())
	if siaState == "on" and sia then
		pcall(fn, sia)
	elseif siaState == "loading" and #siaQueue < 500 then
		table.insert(siaQueue, fn)
	end
end

local function siaId(client: any, handle: any): string?
	handle.id = handle.id or client:element(handle.kind, handle.name, handle.tab)
	return handle.id
end

local function siaStart(info: { name: string?, id: any?, token: any?, theme: string? })
	siaScript = info
	if siaState ~= "off" or not siaAllowed() then return end
	siaState = "loading"
	siaLoads += 1
	local load = siaLoads
	task.spawn(function()
		local client = nil
		local fetched, source = pcall((game :: any).HttpGet, game, RAYFIELD_RAW .. "sia.lua")
		if fetched and type(source) == "string" and #source > 0 then
			pcall(function()
				local SIA = (loadstring(source) :: any)()
				client = SIA.new({ token = SIA_TOKEN, lib = "gen1", libVersion = Release, script = info, theme = info.theme })
			end)
		end
		-- the player may have turned it off while it loaded
		if load ~= siaLoads then return end
		if not client or siaState ~= "loading" then
			siaState, siaQueue = "off", {}
			return
		end
		sia, siaState = client, "on"
		for _, handle in siaElements do
			pcall(function()
				local id = siaId(client, handle)
				if handle.value then client:state(id, handle.value) end
			end)
		end
		local queued = siaQueue
		siaQueue = {}
		for _, fn in queued do
			pcall(fn, client)
		end
	end)
end

local function siaStop()
	if sia then pcall(sia.disable, sia) end
	sia, siaState, siaQueue = nil, "off", {}
end

local siaCurrentTab = nil -- the tab on show, whose elements count as seen as they're made

-- An element's handle, for siaUsed, siaSetState and siaError. The settings page is tab 0,
-- which is Rayfield's, not the script's. Labels stay on this side: the client sends a category
-- worked out from them.
local function siaElement(kind: string, name: any, tab: number?): any
	-- The Rayfield Settings page (no tab number) is tab 0: SIA keeps it apart from the script's tabs.
	tab = tab or 0
	local handle = { kind = kind, name = tostring(name), tab = tab }
	table.insert(siaElements, handle)
	siaRun(function(client)
		siaId(client, handle)
		if tab == siaCurrentTab then client:tab(tab) end
	end)
	return handle
end

-- A player used the element. value is 0..1 where the element has one.
local function siaUsed(handle: any, action: string, value: number?)
	if not handle then return end
	siaRun(function(client) client:used(siaId(client, handle), action, value) end)
end

-- The element's value, from the player or the script: toggles 1 or 0, sliders 0..1.
local function siaSetState(handle: any, value: number)
	if not handle then return end
	handle.value = value -- for a client that starts later
	siaRun(function(client) client:state(siaId(client, handle), value) end)
end

local function siaError(handle: any)
	if not handle then return end
	siaRun(function(client) client:error(siaId(client, handle)) end)
end

local function siaCall(method: string, ...: any)
	local args = table.pack(...)
	siaRun(function(client) client[method](client, table.unpack(args, 1, args.n)) end)
end

if debugX then
	warn('Moving on to continue initialisation')
end

local RayfieldLibrary = {
	Flags = {},
	Theme = {
		Default = {
			TextColor = Color3.fromRGB(240, 240, 240),

			Background = Color3.fromRGB(25, 25, 25),
			Topbar = Color3.fromRGB(34, 34, 34),
			Shadow = Color3.fromRGB(20, 20, 20),

			NotificationBackground = Color3.fromRGB(20, 20, 20),
			NotificationActionsBackground = Color3.fromRGB(230, 230, 230),

			TabBackground = Color3.fromRGB(80, 80, 80),
			TabStroke = Color3.fromRGB(85, 85, 85),
			TabBackgroundSelected = Color3.fromRGB(210, 210, 210),
			TabTextColor = Color3.fromRGB(240, 240, 240),
			SelectedTabTextColor = Color3.fromRGB(50, 50, 50),

			ElementBackground = Color3.fromRGB(35, 35, 35),
			ElementBackgroundHover = Color3.fromRGB(40, 40, 40),
			SecondaryElementBackground = Color3.fromRGB(25, 25, 25),
			ElementStroke = Color3.fromRGB(50, 50, 50),
			SecondaryElementStroke = Color3.fromRGB(40, 40, 40),

			SliderBackground = Color3.fromRGB(50, 138, 220),
			SliderProgress = Color3.fromRGB(50, 138, 220),
			SliderStroke = Color3.fromRGB(58, 163, 255),

			ToggleBackground = Color3.fromRGB(30, 30, 30),
			ToggleEnabled = Color3.fromRGB(0, 146, 214),
			ToggleDisabled = Color3.fromRGB(100, 100, 100),
			ToggleEnabledStroke = Color3.fromRGB(0, 170, 255),
			ToggleDisabledStroke = Color3.fromRGB(125, 125, 125),
			ToggleEnabledOuterStroke = Color3.fromRGB(100, 100, 100),
			ToggleDisabledOuterStroke = Color3.fromRGB(65, 65, 65),

			DropdownSelected = Color3.fromRGB(40, 40, 40),
			DropdownUnselected = Color3.fromRGB(30, 30, 30),

			InputBackground = Color3.fromRGB(30, 30, 30),
			InputStroke = Color3.fromRGB(65, 65, 65),
			PlaceholderColor = Color3.fromRGB(178, 178, 178)
		},

		Ocean = {
			TextColor = Color3.fromRGB(230, 240, 240),

			Background = Color3.fromRGB(20, 30, 30),
			Topbar = Color3.fromRGB(25, 40, 40),
			Shadow = Color3.fromRGB(15, 20, 20),

			NotificationBackground = Color3.fromRGB(25, 35, 35),
			NotificationActionsBackground = Color3.fromRGB(230, 240, 240),

			TabBackground = Color3.fromRGB(40, 60, 60),
			TabStroke = Color3.fromRGB(50, 70, 70),
			TabBackgroundSelected = Color3.fromRGB(100, 180, 180),
			TabTextColor = Color3.fromRGB(210, 230, 230),
			SelectedTabTextColor = Color3.fromRGB(20, 50, 50),

			ElementBackground = Color3.fromRGB(30, 50, 50),
			ElementBackgroundHover = Color3.fromRGB(40, 60, 60),
			SecondaryElementBackground = Color3.fromRGB(30, 45, 45),
			ElementStroke = Color3.fromRGB(45, 70, 70),
			SecondaryElementStroke = Color3.fromRGB(40, 65, 65),

			SliderBackground = Color3.fromRGB(0, 110, 110),
			SliderProgress = Color3.fromRGB(0, 140, 140),
			SliderStroke = Color3.fromRGB(0, 160, 160),

			ToggleBackground = Color3.fromRGB(30, 50, 50),
			ToggleEnabled = Color3.fromRGB(0, 130, 130),
			ToggleDisabled = Color3.fromRGB(70, 90, 90),
			ToggleEnabledStroke = Color3.fromRGB(0, 160, 160),
			ToggleDisabledStroke = Color3.fromRGB(85, 105, 105),
			ToggleEnabledOuterStroke = Color3.fromRGB(50, 100, 100),
			ToggleDisabledOuterStroke = Color3.fromRGB(45, 65, 65),

			DropdownSelected = Color3.fromRGB(30, 60, 60),
			DropdownUnselected = Color3.fromRGB(25, 40, 40),

			InputBackground = Color3.fromRGB(30, 50, 50),
			InputStroke = Color3.fromRGB(50, 70, 70),
			PlaceholderColor = Color3.fromRGB(140, 160, 160)
		},

		AmberGlow = {
			TextColor = Color3.fromRGB(255, 245, 230),

			Background = Color3.fromRGB(45, 30, 20),
			Topbar = Color3.fromRGB(55, 40, 25),
			Shadow = Color3.fromRGB(35, 25, 15),

			NotificationBackground = Color3.fromRGB(50, 35, 25),
			NotificationActionsBackground = Color3.fromRGB(245, 230, 215),

			TabBackground = Color3.fromRGB(75, 50, 35),
			TabStroke = Color3.fromRGB(90, 60, 45),
			TabBackgroundSelected = Color3.fromRGB(230, 180, 100),
			TabTextColor = Color3.fromRGB(250, 220, 200),
			SelectedTabTextColor = Color3.fromRGB(50, 30, 10),

			ElementBackground = Color3.fromRGB(60, 45, 35),
			ElementBackgroundHover = Color3.fromRGB(70, 50, 40),
			SecondaryElementBackground = Color3.fromRGB(55, 40, 30),
			ElementStroke = Color3.fromRGB(85, 60, 45),
			SecondaryElementStroke = Color3.fromRGB(75, 50, 35),

			SliderBackground = Color3.fromRGB(220, 130, 60),
			SliderProgress = Color3.fromRGB(250, 150, 75),
			SliderStroke = Color3.fromRGB(255, 170, 85),

			ToggleBackground = Color3.fromRGB(55, 40, 30),
			ToggleEnabled = Color3.fromRGB(240, 130, 30),
			ToggleDisabled = Color3.fromRGB(90, 70, 60),
			ToggleEnabledStroke = Color3.fromRGB(255, 160, 50),
			ToggleDisabledStroke = Color3.fromRGB(110, 85, 75),
			ToggleEnabledOuterStroke = Color3.fromRGB(200, 100, 50),
			ToggleDisabledOuterStroke = Color3.fromRGB(75, 60, 55),

			DropdownSelected = Color3.fromRGB(70, 50, 40),
			DropdownUnselected = Color3.fromRGB(55, 40, 30),

			InputBackground = Color3.fromRGB(60, 45, 35),
			InputStroke = Color3.fromRGB(90, 65, 50),
			PlaceholderColor = Color3.fromRGB(190, 150, 130)
		},

		Light = {
			TextColor = Color3.fromRGB(40, 40, 40),

			Background = Color3.fromRGB(245, 245, 245),
			Topbar = Color3.fromRGB(230, 230, 230),
			Shadow = Color3.fromRGB(200, 200, 200),

			NotificationBackground = Color3.fromRGB(250, 250, 250),
			NotificationActionsBackground = Color3.fromRGB(240, 240, 240),

			TabBackground = Color3.fromRGB(235, 235, 235),
			TabStroke = Color3.fromRGB(215, 215, 215),
			TabBackgroundSelected = Color3.fromRGB(255, 255, 255),
			TabTextColor = Color3.fromRGB(80, 80, 80),
			SelectedTabTextColor = Color3.fromRGB(0, 0, 0),

			ElementBackground = Color3.fromRGB(240, 240, 240),
			ElementBackgroundHover = Color3.fromRGB(225, 225, 225),
			SecondaryElementBackground = Color3.fromRGB(235, 235, 235),
			ElementStroke = Color3.fromRGB(210, 210, 210),
			SecondaryElementStroke = Color3.fromRGB(210, 210, 210),

			SliderBackground = Color3.fromRGB(150, 180, 220),
			SliderProgress = Color3.fromRGB(100, 150, 200), 
			SliderStroke = Color3.fromRGB(120, 170, 220),

			ToggleBackground = Color3.fromRGB(220, 220, 220),
			ToggleEnabled = Color3.fromRGB(0, 146, 214),
			ToggleDisabled = Color3.fromRGB(150, 150, 150),
			ToggleEnabledStroke = Color3.fromRGB(0, 170, 255),
			ToggleDisabledStroke = Color3.fromRGB(170, 170, 170),
			ToggleEnabledOuterStroke = Color3.fromRGB(100, 100, 100),
			ToggleDisabledOuterStroke = Color3.fromRGB(180, 180, 180),

			DropdownSelected = Color3.fromRGB(230, 230, 230),
			DropdownUnselected = Color3.fromRGB(220, 220, 220),

			InputBackground = Color3.fromRGB(240, 240, 240),
			InputStroke = Color3.fromRGB(180, 180, 180),
			PlaceholderColor = Color3.fromRGB(140, 140, 140)
		},

		Amethyst = {
			TextColor = Color3.fromRGB(240, 240, 240),

			Background = Color3.fromRGB(30, 20, 40),
			Topbar = Color3.fromRGB(40, 25, 50),
			Shadow = Color3.fromRGB(20, 15, 30),

			NotificationBackground = Color3.fromRGB(35, 20, 40),
			NotificationActionsBackground = Color3.fromRGB(240, 240, 250),

			TabBackground = Color3.fromRGB(60, 40, 80),
			TabStroke = Color3.fromRGB(70, 45, 90),
			TabBackgroundSelected = Color3.fromRGB(180, 140, 200),
			TabTextColor = Color3.fromRGB(230, 230, 240),
			SelectedTabTextColor = Color3.fromRGB(50, 20, 50),

			ElementBackground = Color3.fromRGB(45, 30, 60),
			ElementBackgroundHover = Color3.fromRGB(50, 35, 70),
			SecondaryElementBackground = Color3.fromRGB(40, 30, 55),
			ElementStroke = Color3.fromRGB(70, 50, 85),
			SecondaryElementStroke = Color3.fromRGB(65, 45, 80),

			SliderBackground = Color3.fromRGB(100, 60, 150),
			SliderProgress = Color3.fromRGB(130, 80, 180),
			SliderStroke = Color3.fromRGB(150, 100, 200),

			ToggleBackground = Color3.fromRGB(45, 30, 55),
			ToggleEnabled = Color3.fromRGB(120, 60, 150),
			ToggleDisabled = Color3.fromRGB(94, 47, 117),
			ToggleEnabledStroke = Color3.fromRGB(140, 80, 170),
			ToggleDisabledStroke = Color3.fromRGB(124, 71, 150),
			ToggleEnabledOuterStroke = Color3.fromRGB(90, 40, 120),
			ToggleDisabledOuterStroke = Color3.fromRGB(80, 50, 110),

			DropdownSelected = Color3.fromRGB(50, 35, 70),
			DropdownUnselected = Color3.fromRGB(35, 25, 50),

			InputBackground = Color3.fromRGB(45, 30, 60),
			InputStroke = Color3.fromRGB(80, 50, 110),
			PlaceholderColor = Color3.fromRGB(178, 150, 200)
		},

		Green = {
			TextColor = Color3.fromRGB(30, 60, 30),

			Background = Color3.fromRGB(235, 245, 235),
			Topbar = Color3.fromRGB(210, 230, 210),
			Shadow = Color3.fromRGB(200, 220, 200),

			NotificationBackground = Color3.fromRGB(240, 250, 240),
			NotificationActionsBackground = Color3.fromRGB(220, 235, 220),

			TabBackground = Color3.fromRGB(215, 235, 215),
			TabStroke = Color3.fromRGB(190, 210, 190),
			TabBackgroundSelected = Color3.fromRGB(245, 255, 245),
			TabTextColor = Color3.fromRGB(50, 80, 50),
			SelectedTabTextColor = Color3.fromRGB(20, 60, 20),

			ElementBackground = Color3.fromRGB(225, 240, 225),
			ElementBackgroundHover = Color3.fromRGB(210, 225, 210),
			SecondaryElementBackground = Color3.fromRGB(235, 245, 235), 
			ElementStroke = Color3.fromRGB(180, 200, 180),
			SecondaryElementStroke = Color3.fromRGB(180, 200, 180),

			SliderBackground = Color3.fromRGB(90, 160, 90),
			SliderProgress = Color3.fromRGB(70, 130, 70),
			SliderStroke = Color3.fromRGB(100, 180, 100),

			ToggleBackground = Color3.fromRGB(215, 235, 215),
			ToggleEnabled = Color3.fromRGB(60, 130, 60),
			ToggleDisabled = Color3.fromRGB(150, 175, 150),
			ToggleEnabledStroke = Color3.fromRGB(80, 150, 80),
			ToggleDisabledStroke = Color3.fromRGB(130, 150, 130),
			ToggleEnabledOuterStroke = Color3.fromRGB(100, 160, 100),
			ToggleDisabledOuterStroke = Color3.fromRGB(160, 180, 160),

			DropdownSelected = Color3.fromRGB(225, 240, 225),
			DropdownUnselected = Color3.fromRGB(210, 225, 210),

			InputBackground = Color3.fromRGB(235, 245, 235),
			InputStroke = Color3.fromRGB(180, 200, 180),
			PlaceholderColor = Color3.fromRGB(120, 140, 120)
		},

		Bloom = {
			TextColor = Color3.fromRGB(60, 40, 50),

			Background = Color3.fromRGB(255, 240, 245),
			Topbar = Color3.fromRGB(250, 220, 225),
			Shadow = Color3.fromRGB(230, 190, 195),

			NotificationBackground = Color3.fromRGB(255, 235, 240),
			NotificationActionsBackground = Color3.fromRGB(245, 215, 225),

			TabBackground = Color3.fromRGB(240, 210, 220),
			TabStroke = Color3.fromRGB(230, 200, 210),
			TabBackgroundSelected = Color3.fromRGB(255, 225, 235),
			TabTextColor = Color3.fromRGB(80, 40, 60),
			SelectedTabTextColor = Color3.fromRGB(50, 30, 50),

			ElementBackground = Color3.fromRGB(255, 235, 240),
			ElementBackgroundHover = Color3.fromRGB(245, 220, 230),
			SecondaryElementBackground = Color3.fromRGB(255, 235, 240), 
			ElementStroke = Color3.fromRGB(230, 200, 210),
			SecondaryElementStroke = Color3.fromRGB(230, 200, 210),

			SliderBackground = Color3.fromRGB(240, 130, 160),
			SliderProgress = Color3.fromRGB(250, 160, 180),
			SliderStroke = Color3.fromRGB(255, 180, 200),

			ToggleBackground = Color3.fromRGB(240, 210, 220),
			ToggleEnabled = Color3.fromRGB(255, 140, 170),
			ToggleDisabled = Color3.fromRGB(200, 180, 185),
			ToggleEnabledStroke = Color3.fromRGB(250, 160, 190),
			ToggleDisabledStroke = Color3.fromRGB(210, 180, 190),
			ToggleEnabledOuterStroke = Color3.fromRGB(220, 160, 180),
			ToggleDisabledOuterStroke = Color3.fromRGB(190, 170, 180),

			DropdownSelected = Color3.fromRGB(250, 220, 225),
			DropdownUnselected = Color3.fromRGB(240, 210, 220),

			InputBackground = Color3.fromRGB(255, 235, 240),
			InputStroke = Color3.fromRGB(220, 190, 200),
			PlaceholderColor = Color3.fromRGB(170, 130, 140)
		},

		DarkBlue = {
			TextColor = Color3.fromRGB(230, 230, 230),

			Background = Color3.fromRGB(20, 25, 30),
			Topbar = Color3.fromRGB(30, 35, 40),
			Shadow = Color3.fromRGB(15, 20, 25),

			NotificationBackground = Color3.fromRGB(25, 30, 35),
			NotificationActionsBackground = Color3.fromRGB(45, 50, 55),

			TabBackground = Color3.fromRGB(35, 40, 45),
			TabStroke = Color3.fromRGB(45, 50, 60),
			TabBackgroundSelected = Color3.fromRGB(40, 70, 100),
			TabTextColor = Color3.fromRGB(200, 200, 200),
			SelectedTabTextColor = Color3.fromRGB(255, 255, 255),

			ElementBackground = Color3.fromRGB(30, 35, 40),
			ElementBackgroundHover = Color3.fromRGB(40, 45, 50),
			SecondaryElementBackground = Color3.fromRGB(35, 40, 45), 
			ElementStroke = Color3.fromRGB(45, 50, 60),
			SecondaryElementStroke = Color3.fromRGB(40, 45, 55),

			SliderBackground = Color3.fromRGB(0, 90, 180),
			SliderProgress = Color3.fromRGB(0, 120, 210),
			SliderStroke = Color3.fromRGB(0, 150, 240),

			ToggleBackground = Color3.fromRGB(35, 40, 45),
			ToggleEnabled = Color3.fromRGB(0, 120, 210),
			ToggleDisabled = Color3.fromRGB(70, 70, 80),
			ToggleEnabledStroke = Color3.fromRGB(0, 150, 240),
			ToggleDisabledStroke = Color3.fromRGB(75, 75, 85),
			ToggleEnabledOuterStroke = Color3.fromRGB(20, 100, 180), 
			ToggleDisabledOuterStroke = Color3.fromRGB(55, 55, 65),

			DropdownSelected = Color3.fromRGB(30, 70, 90),
			DropdownUnselected = Color3.fromRGB(25, 30, 35),

			InputBackground = Color3.fromRGB(25, 30, 35),
			InputStroke = Color3.fromRGB(45, 50, 60), 
			PlaceholderColor = Color3.fromRGB(150, 150, 160)
		},

		Serenity = {
			TextColor = Color3.fromRGB(50, 55, 60),
			Background = Color3.fromRGB(240, 245, 250),
			Topbar = Color3.fromRGB(215, 225, 235),
			Shadow = Color3.fromRGB(200, 210, 220),

			NotificationBackground = Color3.fromRGB(210, 220, 230),
			NotificationActionsBackground = Color3.fromRGB(225, 230, 240),

			TabBackground = Color3.fromRGB(200, 210, 220),
			TabStroke = Color3.fromRGB(180, 190, 200),
			TabBackgroundSelected = Color3.fromRGB(175, 185, 200),
			TabTextColor = Color3.fromRGB(50, 55, 60),
			SelectedTabTextColor = Color3.fromRGB(30, 35, 40),

			ElementBackground = Color3.fromRGB(210, 220, 230),
			ElementBackgroundHover = Color3.fromRGB(220, 230, 240),
			SecondaryElementBackground = Color3.fromRGB(200, 210, 220),
			ElementStroke = Color3.fromRGB(190, 200, 210),
			SecondaryElementStroke = Color3.fromRGB(180, 190, 200),

			SliderBackground = Color3.fromRGB(200, 220, 235),  -- Lighter shade
			SliderProgress = Color3.fromRGB(70, 130, 180),
			SliderStroke = Color3.fromRGB(150, 180, 220),

			ToggleBackground = Color3.fromRGB(210, 220, 230),
			ToggleEnabled = Color3.fromRGB(70, 160, 210),
			ToggleDisabled = Color3.fromRGB(180, 180, 180),
			ToggleEnabledStroke = Color3.fromRGB(60, 150, 200),
			ToggleDisabledStroke = Color3.fromRGB(140, 140, 140),
			ToggleEnabledOuterStroke = Color3.fromRGB(100, 120, 140),
			ToggleDisabledOuterStroke = Color3.fromRGB(120, 120, 130),

			DropdownSelected = Color3.fromRGB(220, 230, 240),
			DropdownUnselected = Color3.fromRGB(200, 210, 220),

			InputBackground = Color3.fromRGB(220, 230, 240),
			InputStroke = Color3.fromRGB(180, 190, 200),
			PlaceholderColor = Color3.fromRGB(150, 150, 150)
		},
	}
}




-- Interface Management

local RayfieldAssetId = customAssetId or 10804731440
local Rayfield = useStudio and script.Parent:FindFirstChild('Rayfield') or game:GetObjects("rbxassetid://"..RayfieldAssetId)[1]
local buildAttempts = 0
local correctBuild = false
local warned
local globalLoaded
local rayfieldDestroyed = false -- True when RayfieldLibrary:Destroy() is called

repeat
	if Rayfield:FindFirstChild('Build') and Rayfield.Build.Value == InterfaceBuild then
		correctBuild = true
		break
	end

	correctBuild = false

	if not warned then
		warn('Rayfield | Build Mismatch')
		print('Rayfield may encounter issues as you are running an incompatible interface version ('.. ((Rayfield:FindFirstChild('Build') and Rayfield.Build.Value) or 'No Build') ..').\n\nThis version of Rayfield is intended for interface build '..InterfaceBuild..'.')
		warned = true
	end

	local toDestroy
	toDestroy, Rayfield = Rayfield, useStudio and script.Parent:FindFirstChild('Rayfield') or game:GetObjects("rbxassetid://"..RayfieldAssetId)[1]
	if toDestroy and not useStudio then toDestroy:Destroy() end

	buildAttempts = buildAttempts + 1
until buildAttempts >= 2

Rayfield.Enabled = false

if gethui then
	Rayfield.Parent = gethui()
elseif syn and syn.protect_gui then 
	syn.protect_gui(Rayfield)
	Rayfield.Parent = CoreGui
elseif not useStudio and CoreGui:FindFirstChild("RobloxGui") then
	Rayfield.Parent = CoreGui:FindFirstChild("RobloxGui")
elseif not useStudio then
	Rayfield.Parent = CoreGui
end

-- Running a script again loads a second copy of Rayfield. The copy it replaces is torn down through
-- this event, which calls its Destroy: that removes its interface and disconnects its input
-- listeners, which would otherwise keep answering hotkeys for a window nobody can see. Builds
-- before 1.753 have no event, so those are only hidden and renamed, as before.
local TEARDOWN_EVENT = "RayfieldTeardown"

local function retireInterface(Interface: any)
	Interface.Enabled = false
	Interface.Name = "Rayfield-Old"
	local teardown = Interface:FindFirstChild(TEARDOWN_EVENT)
	if teardown and teardown:IsA("BindableEvent") then
		pcall(function()
			teardown:Fire()
		end)
	end
end

if gethui then
	for _, Interface in ipairs(gethui():GetChildren()) do
		if Interface.Name == Rayfield.Name and Interface ~= Rayfield then
			retireInterface(Interface)
		end
	end
elseif not useStudio then
	for _, Interface in ipairs(CoreGui:GetChildren()) do
		if Interface.Name == Rayfield.Name and Interface ~= Rayfield then
			retireInterface(Interface)
		end
	end
end

do
	local teardown = Instance.new("BindableEvent")
	teardown.Name = TEARDOWN_EVENT
	teardown.Event:Connect(function()
		if not rayfieldDestroyed and type(RayfieldLibrary.Destroy) == "function" then
			RayfieldLibrary:Destroy()
		end
	end)
	teardown.Parent = Rayfield
end

if secureMode and not customAssetId then
	secureNotify("default_asset", "Secure Mode", "You are using the default Rayfield asset ID. Set RAYFIELD_ASSET_ID to a custom upload to avoid detection.")
end

do
	local AssetPath = RayfieldFolder.."/Assets"
	local AssetBaseURL = "https://github.com/SiriusSoftwareLtd/Rayfield/blob/main/assets/"

	local assetFiles = {
		["111263549366178"] = AssetBaseURL.."111263549366178.png?raw=true",
		["77891951053543"] = AssetBaseURL.."77891951053543.png?raw=true",
		["78137979054938"] = AssetBaseURL.."78137979054938.png?raw=true",
		["80503127983237"] = AssetBaseURL.."80503127983237.png?raw=true",
		["10137832201"] = AssetBaseURL.."10137832201.png?raw=true",
		["10137941941"] = AssetBaseURL.."10137941941.png?raw=true",
		["11036884234"] = AssetBaseURL.."11036884234.png?raw=true",
		["11413591840"] = AssetBaseURL.."11413591840.png?raw=true",
		["11745872910"] = AssetBaseURL.."11745872910.png?raw=true",
		["12577727209"] = AssetBaseURL.."12577727209.png?raw=true",
		["18458939117"] = AssetBaseURL.."18458939117.png?raw=true",
		["3259050989"] = AssetBaseURL.."3259050989.png?raw=true",
		["3523728077"] = AssetBaseURL.."3523728077.png?raw=true",
		["3602733521"] = AssetBaseURL.."3602733521.png?raw=true",
		["IconChevronTopMedium"] = AssetBaseURL.."IconChevronTopMedium.png?raw=true",
		["4483362458"] = AssetBaseURL.."4483362458.png?raw=true",
		["5587865193"] = AssetBaseURL.."5587865193.png?raw=true",
		["IconMagnifyingGlass2"] = AssetBaseURL.."IconMagnifyingGlass2.png?raw=true",
	}

	for id, _ in assetFiles do
		customAssets[tostring(id)] = ""
	end

	local hasCustomAsset = type(getcustomasset) == "function"
	local hasFilesystem = type(writefile) == "function" and type(makefolder) == "function" and type(isfile) == "function" and type(isfolder) == "function"

	if hasCustomAsset and hasFilesystem then
		local ok, err = pcall(function()
			ensureFolder(RayfieldFolder)
			ensureFolder(AssetPath)

			-- skip ids we've already tried so a dead asset can't loop the loader forever
			local attempted = {}
			local function nextToFetch()
				for id, _ in assetFiles do
					if not attempted[id] and not isfile(AssetPath.."/"..tostring(id)..".png") then
						return id
					end
				end
				return nil
			end

			if nextToFetch() then
				task.spawn(function()
					while true do
						local id = nextToFetch()
						if not id then break end
						-- a failed request can hand back a nil/empty Body — never pass that to writefile
						local ok, res = pcall(requestFunc, {Url = assetFiles[id], Method = "GET"})
						if ok and type(res) == "table" and type(res.Body) == "string" and #res.Body > 0 then
							pcall(writefile, AssetPath.."/"..tostring(id)..".png", res.Body)
						end
						-- mark after the attempt so the poll waits for real downloads but still skips a dead asset
						attempted[id] = true
						task.wait()
					end
				end)

				while nextToFetch() do
					task.wait(0.1)
				end
			end

			for id, _ in assetFiles do
				local success, asset = pcall(getcustomasset, AssetPath.."/"..tostring(id)..".png")
				if success then
					customAssets[tostring(id)] = asset
				else
					warn("Rayfield | Failed to load custom asset: "..tostring(id).." - "..tostring(asset))
				end
			end
		end)

		if not ok then
			warn("Rayfield | Failed to load custom assets: "..tostring(err))
			secureNotify("asset_load_fail", "Rayfield", "Failed to load custom assets. UI images may not display correctly.")
		end
	else
		secureNotify("no_getcustomasset", "Rayfield", "Your executor does not support getcustomasset. Some UI images may not render correctly.")
	end


	Rayfield.Main.Shadow.Image.Image = customAssets[tostring(5587865193)]
	Rayfield.Main.Topbar.Hide.Image = customAssets[tostring(10137832201)]
	Rayfield.Main.Topbar.ChangeSize.Image = customAssets[tostring(10137941941)]
	Rayfield.Main.Topbar.Settings.Image = customAssets[tostring(80503127983237)]
	Rayfield.Main.Topbar.Icon.Image = customAssets[tostring(78137979054938)]
	Rayfield.Main.Topbar.Search.Image = customAssets["IconMagnifyingGlass2"]
	Rayfield.Main.Topbar.Search.ImageRectOffset = Vector2.new(0, 0)
	Rayfield.Main.Topbar.Search.ImageRectSize = Vector2.new(0, 0)
	Rayfield.Main.Elements.Template.Toggle.Switch.Shadow.Image = customAssets[tostring(3602733521)]
	Rayfield.Main.Elements.Template.Slider.Main.Shadow.Image = customAssets[tostring(3602733521)]
	Rayfield.Main.Elements.Template.Dropdown.Toggle.Image = customAssets["IconChevronTopMedium"]
	Rayfield.Main.Elements.Template.Dropdown.Toggle.ImageRectOffset = Vector2.new(0, 0)
	Rayfield.Main.Elements.Template.Dropdown.Toggle.ImageRectSize = Vector2.new(0, 0)
	Rayfield.Main.Elements.Template.Label.Icon.Image = customAssets[tostring(11745872910)]
	Rayfield.Main.Elements.Template.ColorPicker.CPBackground.MainCP.Image = customAssets[tostring(11413591840)]
	Rayfield.Main.Elements.Template.ColorPicker.CPBackground.MainCP.MainPoint.Image = customAssets[tostring(3259050989)]
	Rayfield.Main.Elements.Template.ColorPicker.ColorSlider.SliderPoint.Image = customAssets[tostring(3259050989)]
	Rayfield.Main.TabList.Template.Image.Image = customAssets[tostring(4483362458)]
	Rayfield.Main.Search.Search.Image = customAssets[tostring(18458939117)]
	Rayfield.Main.Search.Shadow.Image = customAssets[tostring(5587865193)]
	Rayfield.Notifications.Template.Icon.Image = customAssets[tostring(77891951053543)]
	Rayfield.Notifications.Template.Shadow.Image = customAssets[tostring(3523728077)]
	Rayfield.Loading.Banner.Image = customAssets[tostring(111263549366178)]

end -- custom asset block

local minSize = Vector2.new(1024, 768)
local useMobileSizing

if Rayfield.AbsoluteSize.X < minSize.X and Rayfield.AbsoluteSize.Y < minSize.Y then
	useMobileSizing = true
end

local useMobilePrompt = false
if UserInputService.TouchEnabled then
	useMobilePrompt = true
end


-- Object Variables

local Main = Rayfield.Main
local MPrompt = Rayfield:FindFirstChild('Prompt')
local Topbar = Main.Topbar
local Elements = Main.Elements
local LoadingFrame = Main.LoadingFrame
local TabList = Main.TabList
local dragBar = Rayfield:FindFirstChild('Drag')
local dragInteract = dragBar and dragBar.Interact or nil
local dragBarCosmetic = dragBar and dragBar.Drag or nil

local dragOffset = 255
local dragOffsetMobile = 150

Rayfield.DisplayOrder = 100
LoadingFrame.Version.Text = Release

-- Thanks to Latte Softworks for the Lucide integration for Roblox
local Icons = useStudio and require(script.Parent.icons) or loadWithTimeout(RAYFIELD_RAW .. 'icons.lua')
-- Variables

local CFileName = nil
local CLegacyFileName = nil -- the place-only file name configs had before Build 1.753, read as a fallback
local CEnabled = false
local Minimised = false
local Hidden = false
local Debounce = false
local searchOpen = false
local Notifications = Rayfield.Notifications
local keybindConnections = {} -- For storing keybind connections to disconnect when Rayfield is destroyed

local SelectedTheme = RayfieldLibrary.Theme.Default

local function ChangeTheme(Theme)
	if typeof(Theme) == 'string' then
		SelectedTheme = RayfieldLibrary.Theme[Theme]
	elseif typeof(Theme) == 'table' then
		SelectedTheme = Theme
	end

	Rayfield.Main.BackgroundColor3 = SelectedTheme.Background
	Rayfield.Main.Topbar.BackgroundColor3 = SelectedTheme.Topbar
	Rayfield.Main.Topbar.CornerRepair.BackgroundColor3 = SelectedTheme.Topbar
	Rayfield.Main.Shadow.Image.ImageColor3 = SelectedTheme.Shadow

	Rayfield.Main.Topbar.ChangeSize.ImageColor3 = SelectedTheme.TextColor
	Rayfield.Main.Topbar.Hide.ImageColor3 = SelectedTheme.TextColor
	Rayfield.Main.Topbar.Search.ImageColor3 = SelectedTheme.TextColor
	if Topbar:FindFirstChild('Settings') then
		Rayfield.Main.Topbar.Settings.ImageColor3 = SelectedTheme.TextColor
		Rayfield.Main.Topbar.Divider.BackgroundColor3 = SelectedTheme.ElementStroke
	end

	Main.Search.BackgroundColor3 = SelectedTheme.TextColor
	Main.Search.Shadow.ImageColor3 = SelectedTheme.TextColor
	Main.Search.Search.ImageColor3 = SelectedTheme.TextColor
	Main.Search.Input.PlaceholderColor3 = SelectedTheme.TextColor
	Main.Search.UIStroke.Color = SelectedTheme.SecondaryElementStroke

	if Main:FindFirstChild('Notice') then
		Main.Notice.BackgroundColor3 = SelectedTheme.Background
	end

	for _, text in ipairs(Rayfield:GetDescendants()) do
		if text.Parent.Parent ~= Notifications then
			if text:IsA('TextLabel') or text:IsA('TextBox') then text.TextColor3 = SelectedTheme.TextColor end
		end
	end

	for _, TabPage in ipairs(Elements:GetChildren()) do
		for _, Element in ipairs(TabPage:GetChildren()) do
			if Element.ClassName == "Frame" and Element.Name ~= "Placeholder" and Element.Name ~= "SectionSpacing" and Element.Name ~= "Divider" and Element.Name ~= "SectionTitle" and Element.Name ~= "SearchTitle-fsefsefesfsefesfesfThanks" then
				Element.BackgroundColor3 = SelectedTheme.ElementBackground
				Element.UIStroke.Color = SelectedTheme.ElementStroke
			end
		end
	end
end

local function getIcon(name : string): {id: number, imageRectSize: Vector2, imageRectOffset: Vector2}
	if not Icons then
		warn("Lucide Icons: Cannot use icons as icons library is not loaded")
		return
	end
	name = string.match(string.lower(name), "^%s*(.*)%s*$") :: string
	local sizedicons = Icons['48px']
	local r = sizedicons[name]
	if not r then
		error("Lucide Icons: Failed to find icon by the name of \"" .. name .. "\"", 2)
	end

	local rirs = r[2]
	local riro = r[3]

	if type(r[1]) ~= "number" or type(rirs) ~= "table" or type(riro) ~= "table" then
		error("Lucide Icons: Internal error: Invalid auto-generated asset entry")
	end

	local irs = Vector2.new(rirs[1], rirs[2])
	local iro = Vector2.new(riro[1], riro[2])

	local asset = {
		id = r[1],
		imageRectSize = irs,
		imageRectOffset = iro,
	}

	return asset
end
local function getAssetUri(id: any): string
	local assetUri = ""
	if type(id) == "number" then
		assetUri = "rbxassetid://" .. id
	elseif type(id) == "string" and not Icons then
		warn("Rayfield | Cannot use Lucide icons as icons library is not loaded")
	else
		warn("Rayfield | The icon argument must either be an icon ID (number) or a Lucide icon name (string)")
	end
	return assetUri
end

local function isCustomAsset(value)
	return type(value) == "string" and (string.find(value, "rbxasset://") == 1 or string.find(value, "rbxthumb://") == 1)
end

local function resolveIcon(icon)
	if not icon or icon == 0 then
		return "", nil, nil
	end

	if isCustomAsset(icon) then
		return icon, nil, nil
	end

	if secureMode then
		secureNotify("icon_blocked", "Secure Mode", "Element icons using asset IDs or Lucide names are blocked. Use getcustomasset() for icons to stay undetected.")
		return "", nil, nil
	end

	if typeof(icon) == "string" and Icons then
		local asset = getIcon(icon)
		return "rbxassetid://" .. asset.id, asset.imageRectOffset, asset.imageRectSize
	else
		return getAssetUri(icon), nil, nil
	end
end

local function makeDraggable(object, dragObject, enableTaptic, tapticOffset)
	local dragging = false
	local relative = nil

	local offset = Vector2.zero
	local screenGui = object:FindFirstAncestorWhichIsA("ScreenGui")
	if screenGui and screenGui.IgnoreGuiInset then
		offset += getService('GuiService'):GetGuiInset()
	end

	local function connectFunctions()
		if dragBar and enableTaptic then
			dragBar.MouseEnter:Connect(function()
				if not dragging and not Hidden then
					TweenService:Create(dragBarCosmetic, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {BackgroundTransparency = 0.5, Size = UDim2.new(0, 120, 0, 4)}):Play()
				end
			end)

			dragBar.MouseLeave:Connect(function()
				if not dragging and not Hidden then
					TweenService:Create(dragBarCosmetic, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {BackgroundTransparency = 0.7, Size = UDim2.new(0, 100, 0, 4)}):Play()
				end
			end)
		end
	end

	connectFunctions()

	dragObject.InputBegan:Connect(function(input, processed)
		if processed then return end

		local inputType = input.UserInputType.Name
		if inputType == "MouseButton1" or inputType == "Touch" then
			dragging = true

			relative = object.AbsolutePosition + object.AbsoluteSize * object.AnchorPoint - UserInputService:GetMouseLocation()
			if enableTaptic and not Hidden then
				TweenService:Create(dragBarCosmetic, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 110, 0, 4), BackgroundTransparency = 0}):Play()
			end
		end
	end)

	local inputEnded = UserInputService.InputEnded:Connect(function(input)
		if not dragging then return end

		local inputType = input.UserInputType.Name
		if inputType == "MouseButton1" or inputType == "Touch" then
			dragging = false

			if enableTaptic and not Hidden then
				TweenService:Create(dragBarCosmetic, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 100, 0, 4), BackgroundTransparency = 0.7}):Play()
			end
		end
	end)

	local renderStepped = RunService.RenderStepped:Connect(function()
		if dragging and not Hidden then
			local position = UserInputService:GetMouseLocation() + relative + offset
			if enableTaptic and tapticOffset then
				TweenService:Create(object, TweenInfo.new(0.4, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Position = UDim2.fromOffset(position.X, position.Y)}):Play()
				TweenService:Create(dragObject.Parent, TweenInfo.new(0.05, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Position = UDim2.fromOffset(position.X, position.Y + ((useMobileSizing and tapticOffset[2]) or tapticOffset[1]))}):Play()
			else
				if dragBar and tapticOffset then
					dragBar.Position = UDim2.fromOffset(position.X, position.Y + ((useMobileSizing and tapticOffset[2]) or tapticOffset[1]))
				end
				object.Position = UDim2.fromOffset(position.X, position.Y)
			end
		end
	end)

	object.Destroying:Connect(function()
		if inputEnded then inputEnded:Disconnect() end
		if renderStepped then renderStepped:Disconnect() end
	end)
end


local function PackColor(Color)
	return {R = Color.R * 255, G = Color.G * 255, B = Color.B * 255}
end    

local function UnpackColor(Color)
	return Color3.fromRGB(Color.R, Color.G, Color.B)
end

local function LoadConfiguration(Configuration)
	local success, Data = pcall(function() return HttpService:JSONDecode(Configuration) end)
	local changed

	if not success then warn('Rayfield had an issue decoding the configuration file, please try delete the file and reopen Rayfield.') return end

	-- Iterate through current UI elements' flags
	for FlagName, Flag in pairs(RayfieldLibrary.Flags) do
		local FlagValue = Data[FlagName]

		if (typeof(FlagValue) == 'boolean' and FlagValue == false) or FlagValue then
			task.spawn(function()
				if Flag.Type == "ColorPicker" then
					changed = true
					Flag:Set(UnpackColor(FlagValue))
				else
					if (Flag.CurrentValue or Flag.CurrentKeybind or Flag.CurrentOption or Flag.Color) ~= FlagValue then 
						changed = true
						Flag:Set(FlagValue) 	
					end
				end
			end)
		else
			warn("Rayfield | Unable to find '"..FlagName.. "' in the save file.")
			print("The error above may not be an issue if new elements have been added or not been set values.")
			--RayfieldLibrary:Notify({Title = "Rayfield Flags", Content = "Rayfield was unable to find '"..FlagName.. "' in the save file. Check sirius.menu/discord for help.", Image = 3944688398})
		end
	end

	return changed
end

local function SaveConfiguration()
	if not CEnabled or not globalLoaded then return end

	if debugX then
		print('Saving')
	end

	local Data = {}
	for i, v in pairs(RayfieldLibrary.Flags) do
		if v.Type == "ColorPicker" then
			Data[i] = PackColor(v.Color)
		else
			if typeof(v.CurrentValue) == 'boolean' then
				if v.CurrentValue == false then
					Data[i] = false
				else
					Data[i] = v.CurrentValue or v.CurrentKeybind or v.CurrentOption or v.Color
				end
			else
				Data[i] = v.CurrentValue or v.CurrentKeybind or v.CurrentOption or v.Color
			end
		end
	end

	if useStudio then
		if script.Parent:FindFirstChild('configuration') then script.Parent.configuration:Destroy() end

		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = script.Parent
		ScreenGui.Name = 'configuration'

		local TextBox = Instance.new("TextBox")
		TextBox.Parent = ScreenGui
		TextBox.Size = UDim2.new(0, 800, 0, 50)
		TextBox.AnchorPoint = Vector2.new(0.5, 0)
		TextBox.Position = UDim2.new(0.5, 0, 0, 30)
		TextBox.Text = HttpService:JSONEncode(Data)
		TextBox.ClearTextOnFocus = false
	end

	if debugX then
		warn(HttpService:JSONEncode(Data))
	end


	callSafely(writefile, ConfigurationFolder .. "/" .. CFileName .. ConfigurationExtension, tostring(HttpService:JSONEncode(Data)))
end

function RayfieldLibrary:Notify(data) -- action e.g open messages
	-- a destroyed interface has no template left to clone
	if rayfieldDestroyed then return end
	task.spawn(function()

		-- Notification Object Creation
		local newNotification = Notifications.Template:Clone()
		newNotification.Name = data.Title or 'No Title Provided'
		newNotification.Parent = Notifications
		newNotification.LayoutOrder = #Notifications:GetChildren()
		newNotification.Visible = false

		-- Set Data
		newNotification.Title.Text = data.Title or "Unknown Title"
		newNotification.Description.Text = data.Content or "Unknown Content"

		if data.Image then
			local img, rectOffset, rectSize = resolveIcon(data.Image)
			newNotification.Icon.Image = img
			if rectOffset then newNotification.Icon.ImageRectOffset = rectOffset end
			if rectSize then newNotification.Icon.ImageRectSize = rectSize end
		else
			newNotification.Icon.Image = ""
		end

		-- Set initial transparency values

		newNotification.Title.TextColor3 = SelectedTheme.TextColor
		newNotification.Description.TextColor3 = SelectedTheme.TextColor
		newNotification.BackgroundColor3 = SelectedTheme.Background
		newNotification.UIStroke.Color = SelectedTheme.TextColor
		newNotification.Icon.ImageColor3 = SelectedTheme.TextColor

		newNotification.BackgroundTransparency = 1
		newNotification.Title.TextTransparency = 1
		newNotification.Description.TextTransparency = 1
		newNotification.UIStroke.Transparency = 1
		newNotification.Shadow.ImageTransparency = 1
		newNotification.Size = UDim2.new(1, 0, 0, 800)
		newNotification.Icon.ImageTransparency = 1
		newNotification.Icon.BackgroundTransparency = 1

		task.wait()

		newNotification.Visible = true

		if data.Actions then
			warn('Rayfield | Not seeing your actions in notifications?')
			print("Notification Actions are being sunset for now, keep up to date on when they're back in the discord. (sirius.menu/discord)")
		end

		-- Calculate textbounds and set initial values
		local bounds = {newNotification.Title.TextBounds.Y, newNotification.Description.TextBounds.Y}
		newNotification.Size = UDim2.new(1, -60, 0, -Notifications:FindFirstChild("UIListLayout").Padding.Offset)

		newNotification.Icon.Size = UDim2.new(0, 32, 0, 32)
		newNotification.Icon.Position = UDim2.new(0, 20, 0.5, 0)

		TweenService:Create(newNotification, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Size = UDim2.new(1, 0, 0, math.max(bounds[1] + bounds[2] + 31, 60))}):Play()

		task.wait(0.15)
		TweenService:Create(newNotification, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0.45}):Play()
		TweenService:Create(newNotification.Title, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()

		task.wait(0.05)

		TweenService:Create(newNotification.Icon, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {ImageTransparency = 0}):Play()

		task.wait(0.05)
		TweenService:Create(newNotification.Description, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 0.35}):Play()
		TweenService:Create(newNotification.UIStroke, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {Transparency = 0.95}):Play()
		TweenService:Create(newNotification.Shadow, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {ImageTransparency = 0.82}):Play()

		local waitDuration = math.min(math.max((#newNotification.Description.Text * 0.1) + 2.5, 3), 10)
		task.wait(data.Duration or waitDuration)

		newNotification.Icon.Visible = false
		TweenService:Create(newNotification, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
		TweenService:Create(newNotification.UIStroke, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
		TweenService:Create(newNotification.Shadow, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {ImageTransparency = 1}):Play()
		TweenService:Create(newNotification.Title, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
		TweenService:Create(newNotification.Description, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()

		TweenService:Create(newNotification, TweenInfo.new(1, Enum.EasingStyle.Exponential), {Size = UDim2.new(1, -90, 0, 0)}):Play()

		task.wait(1)

		TweenService:Create(newNotification, TweenInfo.new(1, Enum.EasingStyle.Exponential), {Size = UDim2.new(1, -90, 0, -Notifications:FindFirstChild("UIListLayout").Padding.Offset)}):Play()

		newNotification.Visible = false
		newNotification:Destroy()
	end)
end

local function openSearch()
	searchOpen = true

	Main.Search.BackgroundTransparency = 1
	Main.Search.Shadow.ImageTransparency = 1
	Main.Search.Input.TextTransparency = 1
	Main.Search.Search.ImageTransparency = 1
	Main.Search.UIStroke.Transparency = 1
	Main.Search.Size = UDim2.new(1, 0, 0, 80)
	Main.Search.Position = UDim2.new(0.5, 0, 0, 70)

	Main.Search.Input.Interactable = true

	Main.Search.Visible = true

	for _, tabbtn in ipairs(TabList:GetChildren()) do
		if tabbtn.ClassName == "Frame" and tabbtn.Name ~= "Placeholder" then
			tabbtn.Interact.Visible = false
			TweenService:Create(tabbtn, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
			TweenService:Create(tabbtn.Title, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
			TweenService:Create(tabbtn.Image, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {ImageTransparency = 1}):Play()
			TweenService:Create(tabbtn.UIStroke, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
		end
	end

	Main.Search.Input:CaptureFocus()
	TweenService:Create(Main.Search.Shadow, TweenInfo.new(0.05, Enum.EasingStyle.Quint), {ImageTransparency = 0.95}):Play()
	TweenService:Create(Main.Search, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {Position = UDim2.new(0.5, 0, 0, 57), BackgroundTransparency = 0.9}):Play()
	TweenService:Create(Main.Search.UIStroke, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {Transparency = 0.8}):Play()
	TweenService:Create(Main.Search.Input, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 0.2}):Play()
	TweenService:Create(Main.Search.Search, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {ImageTransparency = 0.5}):Play()
	TweenService:Create(Main.Search, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Size = UDim2.new(1, -35, 0, 35)}):Play()
end

local function closeSearch()
	searchOpen = false

	TweenService:Create(Main.Search, TweenInfo.new(0.35, Enum.EasingStyle.Quint), {BackgroundTransparency = 1, Size = UDim2.new(1, -55, 0, 30)}):Play()
	TweenService:Create(Main.Search.Search, TweenInfo.new(0.15, Enum.EasingStyle.Quint), {ImageTransparency = 1}):Play()
	TweenService:Create(Main.Search.Shadow, TweenInfo.new(0.15, Enum.EasingStyle.Quint), {ImageTransparency = 1}):Play()
	TweenService:Create(Main.Search.UIStroke, TweenInfo.new(0.15, Enum.EasingStyle.Quint), {Transparency = 1}):Play()
	TweenService:Create(Main.Search.Input, TweenInfo.new(0.15, Enum.EasingStyle.Quint), {TextTransparency = 1}):Play()

	for _, tabbtn in ipairs(TabList:GetChildren()) do
		if tabbtn.ClassName == "Frame" and tabbtn.Name ~= "Placeholder" then
			tabbtn.Interact.Visible = true
			if tostring(Elements.UIPageLayout.CurrentPage) == tabbtn.Title.Text then
				TweenService:Create(tabbtn, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
				TweenService:Create(tabbtn.Image, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {ImageTransparency = 0}):Play()
				TweenService:Create(tabbtn.Title, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
				TweenService:Create(tabbtn.UIStroke, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
			else
				TweenService:Create(tabbtn, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0.7}):Play()
				TweenService:Create(tabbtn.Image, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {ImageTransparency = 0.2}):Play()
				TweenService:Create(tabbtn.Title, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 0.2}):Play()
				TweenService:Create(tabbtn.UIStroke, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {Transparency = 0.5}):Play()
			end
		end
	end

	Main.Search.Input.Text = ''
	Main.Search.Input.Interactable = false
end

-- Sets element visibility across all tab pages (used by Hide, Unhide, Maximise, Minimise)
local function setElementsVisible(show)
	for _, tab in ipairs(Elements:GetChildren()) do
		if tab.Name ~= "Template" and tab.ClassName == "ScrollingFrame" and tab.Name ~= "Placeholder" then
			for _, element in ipairs(tab:GetChildren()) do
				if element.ClassName == "Frame" then
					if element.Name ~= "SectionSpacing" and element.Name ~= "Placeholder" then
						if element.Name == "SectionTitle" or element.Name == 'SearchTitle-fsefsefesfsefesfesfThanks' then
							TweenService:Create(element.Title, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = show and 0.4 or 1}):Play()
						elseif element.Name == 'Divider' then
							TweenService:Create(element.Divider, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {BackgroundTransparency = show and 0.85 or 1}):Play()
						else
							local bgTarget = element:GetAttribute("BackgroundTransparencyTarget") or 0
							local strokeTarget = element:GetAttribute("UIStrokeTransparencyTarget") or 0
							local titleTarget = element:GetAttribute("TitleTextTransparencyTarget") or 0
							TweenService:Create(element, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {BackgroundTransparency = show and bgTarget or 1}):Play()
							TweenService:Create(element.UIStroke, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {Transparency = show and strokeTarget or 1}):Play()
							TweenService:Create(element.Title, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = show and titleTarget or 1}):Play()
						end
						for _, child in ipairs(element:GetChildren()) do
							if child.ClassName == "Frame" or child.ClassName == "TextLabel" or child.ClassName == "TextBox" or child.ClassName == "ImageButton" or child.ClassName == "ImageLabel" then
								child.Visible = show
							end
						end
					end
				end
			end
		end
	end
end

-- Sets tab button visibility (used by Hide, Unhide, Maximise, Minimise)
local function setTabButtonsVisible(show)
	for _, tabbtn in ipairs(TabList:GetChildren()) do
		if tabbtn.ClassName == "Frame" and tabbtn.Name ~= "Placeholder" then
			if show then
				if tostring(Elements.UIPageLayout.CurrentPage) == tabbtn.Title.Text then
					TweenService:Create(tabbtn, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
					TweenService:Create(tabbtn.Image, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {ImageTransparency = 0}):Play()
					TweenService:Create(tabbtn.Title, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
					TweenService:Create(tabbtn.UIStroke, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
				else
					TweenService:Create(tabbtn, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0.7}):Play()
					TweenService:Create(tabbtn.Image, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {ImageTransparency = 0.2}):Play()
					TweenService:Create(tabbtn.Title, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 0.2}):Play()
					TweenService:Create(tabbtn.UIStroke, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {Transparency = 0.5}):Play()
				end
			else
				TweenService:Create(tabbtn, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
				TweenService:Create(tabbtn.Title, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
				TweenService:Create(tabbtn.Image, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {ImageTransparency = 1}):Play()
				TweenService:Create(tabbtn.UIStroke, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
			end
		end
	end
end

local function Hide(notify: boolean?)
	siaCall("window", "minimise")
	if MPrompt then
		MPrompt.Title.TextColor3 = Color3.fromRGB(255, 255, 255)
		MPrompt.Position = UDim2.new(0.5, 0, 0, -50)
		MPrompt.Size = UDim2.new(0, 40, 0, 10)
		MPrompt.BackgroundTransparency = 1
		MPrompt.Title.TextTransparency = 1
		MPrompt.Visible = true
	end

	task.spawn(closeSearch)

	Debounce = true
	if notify then
		if useMobilePrompt then 
			RayfieldLibrary:Notify({Title = "Interface Hidden", Content = "The interface has been hidden, you can unhide the interface by tapping 'Show'.", Duration = 7, Image = 4400697855})
		else
			RayfieldLibrary:Notify({Title = "Interface Hidden", Content = "The interface has been hidden, you can unhide the interface by tapping " .. tostring(getSetting("General", "rayfieldOpen")) .. ".", Duration = 7, Image = 4400697855})
		end
	end

	TweenService:Create(Main, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Size = UDim2.new(0, 470, 0, 0)}):Play()
	TweenService:Create(Main.Topbar, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Size = UDim2.new(0, 470, 0, 45)}):Play()
	TweenService:Create(Main, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
	TweenService:Create(Main.Topbar, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
	TweenService:Create(Main.Topbar.Divider, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
	TweenService:Create(Main.Topbar.CornerRepair, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
	TweenService:Create(Main.Topbar.Title, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
	TweenService:Create(Main.Shadow.Image, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {ImageTransparency = 1}):Play()
	TweenService:Create(Topbar.UIStroke, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
	if dragBarCosmetic then
		TweenService:Create(dragBarCosmetic, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
	end

	if useMobilePrompt and MPrompt then
		TweenService:Create(MPrompt, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Size = UDim2.new(0, 120, 0, 30), Position = UDim2.new(0.5, 0, 0, 20), BackgroundTransparency = 0.3}):Play()
		TweenService:Create(MPrompt.Title, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 0.3}):Play()
	end

	for _, TopbarButton in ipairs(Topbar:GetChildren()) do
		if TopbarButton.ClassName == "ImageButton" then
			TweenService:Create(TopbarButton, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {ImageTransparency = 1}):Play()
		end
	end

	setTabButtonsVisible(false)

	if dragInteract then dragInteract.Visible = false end

	setElementsVisible(false)

	task.wait(0.5)
	Main.Visible = false
	Debounce = false
end

local function Maximise()
	siaCall("window", "restore")
	Debounce = true
	Topbar.ChangeSize.Image = customAssets[tostring(10137941941)]

	TweenService:Create(Topbar.UIStroke, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
	TweenService:Create(Main.Shadow.Image, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {ImageTransparency = 0.6}):Play()
	TweenService:Create(Topbar.CornerRepair, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
	TweenService:Create(Topbar.Divider, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
	TweenService:Create(dragBarCosmetic, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {BackgroundTransparency = 0.7}):Play()
	TweenService:Create(Main, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Size = useMobileSizing and UDim2.new(0, 500, 0, 275) or UDim2.new(0, 500, 0, 475)}):Play()
	TweenService:Create(Topbar, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Size = UDim2.new(0, 500, 0, 45)}):Play()
	TabList.Visible = true
	task.wait(0.2)

	Elements.Visible = true

	setElementsVisible(true)

	task.wait(0.1)

	setTabButtonsVisible(true)

	task.wait(0.5)
	Debounce = false
end


local function Unhide()
	siaCall("window", "restore")
	Debounce = true
	Main.Position = UDim2.new(0.5, 0, 0.5, 0)
	Main.Visible = true
	TweenService:Create(Main, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Size = useMobileSizing and UDim2.new(0, 500, 0, 275) or UDim2.new(0, 500, 0, 475)}):Play()
	TweenService:Create(Main.Topbar, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Size = UDim2.new(0, 500, 0, 45)}):Play()
	TweenService:Create(Main.Shadow.Image, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {ImageTransparency = 0.6}):Play()
	TweenService:Create(Main, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
	TweenService:Create(Main.Topbar, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
	TweenService:Create(Main.Topbar.Divider, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
	TweenService:Create(Main.Topbar.CornerRepair, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
	TweenService:Create(Main.Topbar.Title, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()

	if MPrompt then
		TweenService:Create(MPrompt, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Size = UDim2.new(0, 40, 0, 10), Position = UDim2.new(0.5, 0, 0, -50), BackgroundTransparency = 1}):Play()
		TweenService:Create(MPrompt.Title, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()

		task.spawn(function()
			task.wait(0.5)
			MPrompt.Visible = false
		end)
	end

	if Minimised then
		task.spawn(Maximise)
	end

	dragBar.Position = useMobileSizing and UDim2.new(0.5, 0, 0.5, dragOffsetMobile) or UDim2.new(0.5, 0, 0.5, dragOffset)

	dragInteract.Visible = true

	for _, TopbarButton in ipairs(Topbar:GetChildren()) do
		if TopbarButton.ClassName == "ImageButton" then
			if TopbarButton.Name == 'Icon' then
				TweenService:Create(TopbarButton, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {ImageTransparency = 0}):Play()
			else
				TweenService:Create(TopbarButton, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {ImageTransparency = 0.8}):Play()
			end

		end
	end

	setTabButtonsVisible(true)

	setElementsVisible(true)

	TweenService:Create(dragBarCosmetic, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {BackgroundTransparency = 0.5}):Play()

	task.wait(0.5)
	Minimised = false
	Debounce = false
end

local function Minimise()
	siaCall("window", "minimise")
	Debounce = true
	Topbar.ChangeSize.Image = customAssets[tostring(11036884234)]

	Topbar.UIStroke.Color = SelectedTheme.ElementStroke

	task.spawn(closeSearch)

	setTabButtonsVisible(false)

	setElementsVisible(false)

	TweenService:Create(dragBarCosmetic, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
	TweenService:Create(Topbar.UIStroke, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
	TweenService:Create(Main.Shadow.Image, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {ImageTransparency = 1}):Play()
	TweenService:Create(Topbar.CornerRepair, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
	TweenService:Create(Topbar.Divider, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
	TweenService:Create(Main, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Size = UDim2.new(0, 495, 0, 45)}):Play()
	TweenService:Create(Topbar, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Size = UDim2.new(0, 495, 0, 45)}):Play()

	task.wait(0.3)

	Elements.Visible = false
	TabList.Visible = false

	task.wait(0.2)
	Debounce = false
end

local function saveSettings() -- Save settings to config file
	local encoded
	local success, err = pcall(function()
		encoded = HttpService:JSONEncode(settingsTable)
	end)

	if success then
		if useStudio then
			if script.Parent['get.val'] then
				script.Parent['get.val'].Value = encoded
			end
		end
		callSafely(writefile, RayfieldFolder..'/settings'..ConfigurationExtension, encoded)
	end
end

local function updateSetting(category: string, setting: string, value: any)
	if not settingsInitialized then
		return
	end
	settingsTable[category][setting].Value = value
	overriddenSettings[category .. "." .. setting] = nil -- If user changes an overriden setting, remove the override
	saveSettings()

	-- Turning analytics off mid-session also stops anything already armed, like the kick watcher.
	if category == "System" and setting == "usageAnalytics" and not value and reporter and reporter.disable then
		pcall(reporter.disable, reporter)
	end
	if category == "System" and setting == "usageAnalytics" then
		if value then
			if siaScript then siaStart(siaScript) end
		else
			siaStop()
		end
	end
end

local function createSettings(window)
	if not (writefile and isfile and readfile and isfolder and makefolder) and not useStudio then
		if Topbar['Settings'] then Topbar.Settings.Visible = false end
		Topbar['Search'].Position = UDim2.new(1, -75, 0.5, 0)
		warn('Can\'t create settings as no file-saving functionality is available.')
		return
	end

	local newTab = window:CreateTab('Rayfield Settings', 0, true)

	if TabList['Rayfield Settings'] then
		TabList['Rayfield Settings'].LayoutOrder = 1000
	end

	if Elements['Rayfield Settings'] then
		Elements['Rayfield Settings'].LayoutOrder = 1000
	end

	-- Create sections and elements
	for categoryName, settingCategory in pairs(settingsTable) do
		newTab:CreateSection(categoryName)

		for settingName, setting in pairs(settingCategory) do
			if setting.Type == 'input' then
				setting.Element = newTab:CreateInput({
					Name = setting.Name,
					CurrentValue = setting.Value,
					PlaceholderText = setting.Placeholder,
					Ext = true,
					RemoveTextAfterFocusLost = setting.ClearOnFocus,
					Callback = function(Value)
						updateSetting(categoryName, settingName, Value)
					end,
				})
			elseif setting.Type == 'toggle' then
				setting.Element = newTab:CreateToggle({
					Name = setting.Name,
					CurrentValue = setting.Value,
					Ext = true,
					Callback = function(Value)
						updateSetting(categoryName, settingName, Value)
					end,
				})
				if setting.Description then
					newTab:CreateLabel(setting.Description)
				end
			elseif setting.Type == 'bind' then
				setting.Element = newTab:CreateKeybind({
					Name = setting.Name,
					CurrentKeybind = setting.Value,
					HoldToInteract = false,
					Ext = true,
					CallOnChange = true,
					Callback = function(Value)
						updateSetting(categoryName, settingName, Value)
					end,
				})
			end
		end
	end

	settingsCreated = true
	loadSettings()
	saveSettings()
end

local function fadeOutKeyUI(KeyMain)
	TweenService:Create(KeyMain, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
	TweenService:Create(KeyMain, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Size = UDim2.new(0, 467, 0, 175)}):Play()
	TweenService:Create(KeyMain.Shadow.Image, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {ImageTransparency = 1}):Play()
	TweenService:Create(KeyMain.Title, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
	TweenService:Create(KeyMain.Subtitle, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
	TweenService:Create(KeyMain.KeyNote, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
	TweenService:Create(KeyMain.Input, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
	TweenService:Create(KeyMain.Input.UIStroke, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
	TweenService:Create(KeyMain.Input.InputBox, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
	TweenService:Create(KeyMain.NoteTitle, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
	TweenService:Create(KeyMain.NoteMessage, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
	TweenService:Create(KeyMain.Hide, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {ImageTransparency = 1}):Play()
end

function RayfieldLibrary:CreateWindow(Settings)
	if Rayfield:FindFirstChild('Loading') then
		if getgenv and not getgenv().rayfieldCached then
			Rayfield.Enabled = true
			Rayfield.Loading.Visible = true

			task.wait(1.4)
			Rayfield.Loading.Visible = false
		end
	end

	if getgenv then getgenv().rayfieldCached = true end

	if not correctBuild and not Settings.DisableBuildWarnings then
		task.delay(3, 
			function() 
				RayfieldLibrary:Notify({Title = 'Build Mismatch', Content = 'Rayfield may encounter issues as you are running an incompatible interface version ('.. ((Rayfield:FindFirstChild('Build') and Rayfield.Build.Value) or 'No Build') ..').\n\nThis version of Rayfield is intended for interface build '..InterfaceBuild..'.\n\nTry rejoining and then run the script twice.', Image = 4335487866, Duration = 15})		
			end)
	end

	if Settings.ToggleUIKeybind then -- Can either be a string or an Enum.KeyCode
		local keybind = Settings.ToggleUIKeybind
		if type(keybind) == "string" then
			keybind = string.upper(keybind)
			assert(pcall(function()
				return Enum.KeyCode[keybind]
			end), "ToggleUIKeybind must be a valid KeyCode")
			overrideSetting("General", "rayfieldOpen", keybind)
		elseif typeof(keybind) == "EnumItem" then
			assert(keybind.EnumType == Enum.KeyCode, "ToggleUIKeybind must be a KeyCode enum")
			overrideSetting("General", "rayfieldOpen", keybind.Name)
		else
			error("ToggleUIKeybind must be a string or KeyCode enum")
		end
	end

	ensureFolder(RayfieldFolder)
	pcall(siaStart, {
		name = Settings.Name, id = Settings.ScriptID, token = Settings.VerificationToken,
		theme = if type(Settings.Theme) == "string" then Settings.Theme elseif Settings.Theme then "Custom" else "Default",
	})

	local Passthrough = false
	Topbar.Title.Text = Settings.Name

	Main.Size = UDim2.new(0, 420, 0, 100)
	Main.Visible = true
	Main.BackgroundTransparency = 1
	if Main:FindFirstChild('Notice') then Main.Notice.Visible = false end
	Main.Shadow.Image.ImageTransparency = 1

	LoadingFrame.Title.TextTransparency = 1
	LoadingFrame.Subtitle.TextTransparency = 1

	if Settings.ShowText then
		MPrompt.Title.Text = 'Show '..Settings.ShowText
	end

	LoadingFrame.Version.TextTransparency = 1
	LoadingFrame.Title.Text = Settings.LoadingTitle or "Rayfield"
	LoadingFrame.Subtitle.Text = Settings.LoadingSubtitle or "Interface Suite"

	if Settings.LoadingTitle ~= "Rayfield Interface Suite" then
		LoadingFrame.Version.Text = "Rayfield UI"
	end

	if Settings.Icon and Settings.Icon ~= 0 and Topbar:FindFirstChild('Icon') then
		Topbar.Icon.Visible = true
		Topbar.Title.Position = UDim2.new(0, 47, 0.5, 0)

		if Settings.Icon then
			local img, rectOffset, rectSize = resolveIcon(Settings.Icon)
			Topbar.Icon.Image = img
			if rectOffset then Topbar.Icon.ImageRectOffset = rectOffset end
			if rectSize then Topbar.Icon.ImageRectSize = rectSize end
		else
			Topbar.Icon.Image = ""
		end
	end

	if dragBar then
		dragBar.Visible = false
		dragBarCosmetic.BackgroundTransparency = 1
		dragBar.Visible = true
	end

	if Settings.Theme then
		local success, result = pcall(ChangeTheme, Settings.Theme)
		if not success then
			local success, result2 = pcall(ChangeTheme, 'Default')
			if not success then
				warn('CRITICAL ERROR - NO DEFAULT THEME')
				print(result2)
			end
			warn('issue rendering theme. no theme on file')
			print(result)
		end
	end

	Topbar.Visible = false
	Elements.Visible = false
	LoadingFrame.Visible = true

	if not Settings.DisableRayfieldPrompts then
		task.spawn(function()
			while not rayfieldDestroyed do
				task.wait(math.random(180, 600))
				if rayfieldDestroyed then break end
				RayfieldLibrary:Notify({
					Title = "Rayfield Interface",
					Content = "Enjoying this UI library? Find it at sirius.menu/discord",
					Duration = 7,
					Image = 4370033185,
				})
			end
		end)
	end

	pcall(function()
		-- Without a FileName the config used to be named after the place alone, so every hub in the
		-- same game wrote over the others'. It's now the hub's name and the place. That older file is
		-- still read when the new one doesn't exist yet, so nobody's saved settings go missing.
		CLegacyFileName = nil
		if not Settings.ConfigurationSaving.FileName then
			local placeName = tostring(game.PlaceId)
			-- window names often carry characters Windows refuses in a file name, like "|" or ":",
			-- and a trailing dot or space that it drops
			local hubName = string.gsub(sanitizeFileName(Settings.Name or ""), '[:<>"|?*]', "")
			hubName = string.match(hubName, "^%s*(.-)[%s%.]*$") or ""
			if hubName ~= "" then
				Settings.ConfigurationSaving.FileName = hubName .. "-" .. placeName
				CLegacyFileName = placeName
			else
				Settings.ConfigurationSaving.FileName = placeName
			end
		end

		if Settings.ConfigurationSaving.Enabled == nil then
			Settings.ConfigurationSaving.Enabled = false
		end

		CFileName = sanitizeFileName(Settings.ConfigurationSaving.FileName)
		if CFileName == "" then
			CFileName = tostring(game.PlaceId)
		end
		if Settings.ConfigurationSaving.FolderName then
			local folderName = sanitizeFolderName(Settings.ConfigurationSaving.FolderName)
			if folderName ~= "" then
				ConfigurationFolder = folderName
			end
		end
		CEnabled = Settings.ConfigurationSaving.Enabled

		if Settings.ConfigurationSaving.Enabled then
			ensureFolder(ConfigurationFolder)
		end
	end)


	makeDraggable(Main, Topbar, false, {dragOffset, dragOffsetMobile})
	if dragBar then dragBar.Position = useMobileSizing and UDim2.new(0.5, 0, 0.5, dragOffsetMobile) or UDim2.new(0.5, 0, 0.5, dragOffset) makeDraggable(Main, dragInteract, true, {dragOffset, dragOffsetMobile}) end

	for _, TabButton in ipairs(TabList:GetChildren()) do
		if TabButton.ClassName == "Frame" and TabButton.Name ~= "Placeholder" then
			TabButton.BackgroundTransparency = 1
			TabButton.Title.TextTransparency = 1
			TabButton.Image.ImageTransparency = 1
			TabButton.UIStroke.Transparency = 1
		end
	end

	if Settings.Discord and Settings.Discord.Enabled and not useStudio and not secureMode then
		ensureFolder(RayfieldFolder.."/Discord Invites")
		local inviteFile = RayfieldFolder.."/Discord Invites".."/"..sanitizeFileName(Settings.Discord.Invite)..ConfigurationExtension

		if not callSafely(isfile, inviteFile) then
			if requestFunc then
				pcall(function()
					requestFunc({
						Url = 'http://127.0.0.1:6463/rpc?v=1',
						Method = 'POST',
						Headers = {
							['Content-Type'] = 'application/json',
							Origin = 'https://discord.com'
						},
						Body = HttpService:JSONEncode({
							cmd = 'INVITE_BROWSER',
							nonce = HttpService:GenerateGUID(false),
							args = {code = Settings.Discord.Invite}
						})
					})
				end)
			end

			if Settings.Discord.RememberJoins then -- We do logic this way so if the developer changes this setting, the user still won't be prompted, only new users
				callSafely(writefile, inviteFile,"Rayfield RememberJoins is true for this invite, this invite will not ask you to join again")
			end
		end
	end

	if (Settings.KeySystem) then
		if not Settings.KeySettings then
			Passthrough = true
			return
		end

		ensureFolder(RayfieldFolder.."/Key System")

		if typeof(Settings.KeySettings.Key) == "string" then Settings.KeySettings.Key = {Settings.KeySettings.Key} end

		if Settings.KeySettings.GrabKeyFromSite then
			for i, Key in ipairs(Settings.KeySettings.Key) do
				local Success, Response = pcall(function()
					Settings.KeySettings.Key[i] = tostring(game:HttpGet(Key):gsub("[\n\r]", " "))
					Settings.KeySettings.Key[i] = string.gsub(Settings.KeySettings.Key[i], " ", "")
				end)
				if not Success then
					print("Rayfield | "..Key.." Error " ..tostring(Response))
					warn('Check docs.sirius.menu for help with Rayfield specific development.')
				end
			end
		end

		if not Settings.KeySettings.FileName then
			Settings.KeySettings.FileName = "No file name specified"
		end
		local keyFileName = sanitizeFileName(Settings.KeySettings.FileName)
		if keyFileName == "" then
			keyFileName = "No file name specified"
		end
		local keyFile = RayfieldFolder.."/Key System".."/"..keyFileName..ConfigurationExtension

		if callSafely(isfile, keyFile) then
			for _, MKey in ipairs(Settings.KeySettings.Key) do
				local savedKeys = callSafely(readfile, keyFile)
				if savedKeys and string.find(savedKeys, tostring(MKey), 1, true) then
					Passthrough = true
				end
			end
		end

		if not Passthrough and secureMode then
			warn("Rayfield | Secure Mode: Key system requires a valid saved key. The key UI cannot be shown as it requires loading detectable assets.")
			Rayfield.Enabled = false
			return RayfieldLibrary
		end

		if not Passthrough then
			siaCall("keyScreen", "shown")
			local AttemptsRemaining = Settings.KeySettings.MaxAttempts or 5
			Rayfield.Enabled = false
			local KeyUI = useStudio and script.Parent:FindFirstChild('Key') or game:GetObjects("rbxassetid://11380036235")[1]

			KeyUI.Enabled = true

			if gethui then
				KeyUI.Parent = gethui()
			elseif syn and syn.protect_gui then 
				syn.protect_gui(KeyUI)
				KeyUI.Parent = CoreGui
			elseif not useStudio and CoreGui:FindFirstChild("RobloxGui") then
				KeyUI.Parent = CoreGui:FindFirstChild("RobloxGui")
			elseif not useStudio then
				KeyUI.Parent = CoreGui
			end

			if gethui then
				for _, Interface in ipairs(gethui():GetChildren()) do
					if Interface.Name == KeyUI.Name and Interface ~= KeyUI then
						Interface.Enabled = false
						Interface.Name = "KeyUI-Old"
					end
				end
			elseif not useStudio then
				for _, Interface in ipairs(CoreGui:GetChildren()) do
					if Interface.Name == KeyUI.Name and Interface ~= KeyUI then
						Interface.Enabled = false
						Interface.Name = "KeyUI-Old"
					end
				end
			end

			local KeyMain = KeyUI.Main
			KeyMain.Title.Text = Settings.KeySettings.Title or Settings.Name
			KeyMain.Subtitle.Text = Settings.KeySettings.Subtitle or "Key System"
			KeyMain.NoteMessage.Text = Settings.KeySettings.Note or "No instructions"

			KeyMain.Size = UDim2.new(0, 467, 0, 175)
			KeyMain.BackgroundTransparency = 1
			KeyMain.Shadow.Image.ImageTransparency = 1
			KeyMain.Title.TextTransparency = 1
			KeyMain.Subtitle.TextTransparency = 1
			KeyMain.KeyNote.TextTransparency = 1
			KeyMain.Input.BackgroundTransparency = 1
			KeyMain.Input.UIStroke.Transparency = 1
			KeyMain.Input.InputBox.TextTransparency = 1
			KeyMain.NoteTitle.TextTransparency = 1
			KeyMain.NoteMessage.TextTransparency = 1
			KeyMain.Hide.ImageTransparency = 1

			TweenService:Create(KeyMain, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
			TweenService:Create(KeyMain, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Size = UDim2.new(0, 500, 0, 187)}):Play()
			TweenService:Create(KeyMain.Shadow.Image, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {ImageTransparency = 0.5}):Play()
			task.wait(0.05)
			TweenService:Create(KeyMain.Title, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
			TweenService:Create(KeyMain.Subtitle, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
			task.wait(0.05)
			TweenService:Create(KeyMain.KeyNote, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
			TweenService:Create(KeyMain.Input, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
			TweenService:Create(KeyMain.Input.UIStroke, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
			TweenService:Create(KeyMain.Input.InputBox, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
			task.wait(0.05)
			TweenService:Create(KeyMain.NoteTitle, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
			TweenService:Create(KeyMain.NoteMessage, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
			task.wait(0.15)
			TweenService:Create(KeyMain.Hide, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {ImageTransparency = 0.3}):Play()


			KeyUI.Main.Input.InputBox.FocusLost:Connect(function()
				if #KeyUI.Main.Input.InputBox.Text == 0 then return end
				local KeyFound = false
				local FoundKey = ''
				for _, MKey in ipairs(Settings.KeySettings.Key) do
					--if string.find(KeyMain.Input.InputBox.Text, MKey) then
					--	KeyFound = true
					--	FoundKey = MKey
					--end


					-- stricter key check
					if KeyMain.Input.InputBox.Text == MKey then
						KeyFound = true
						FoundKey = MKey
					end
				end
				siaCall("keyScreen", "attempt")
				if KeyFound then
					siaCall("keyScreen", "accepted")
					fadeOutKeyUI(KeyMain)
					task.wait(0.51)
					Passthrough = true
					KeyMain.Visible = false
					if Settings.KeySettings.SaveKey then
						callSafely(writefile, keyFile, FoundKey)
						RayfieldLibrary:Notify({Title = "Key System", Content = "The key for this script has been saved successfully.", Image = 3605522284})
					end
				else
					if AttemptsRemaining == 0 then
						fadeOutKeyUI(KeyMain)
						task.wait(0.45)
						Players.LocalPlayer:Kick("No Attempts Remaining")
						game:Shutdown()
					end
					KeyMain.Input.InputBox.Text = ""
					AttemptsRemaining = AttemptsRemaining - 1
					TweenService:Create(KeyMain, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Size = UDim2.new(0, 467, 0, 175)}):Play()
					TweenService:Create(KeyMain, TweenInfo.new(0.4, Enum.EasingStyle.Elastic), {Position = UDim2.new(0.495,0,0.5,0)}):Play()
					task.wait(0.1)
					TweenService:Create(KeyMain, TweenInfo.new(0.4, Enum.EasingStyle.Elastic), {Position = UDim2.new(0.505,0,0.5,0)}):Play()
					task.wait(0.1)
					TweenService:Create(KeyMain, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {Position = UDim2.new(0.5,0,0.5,0)}):Play()
					TweenService:Create(KeyMain, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Size = UDim2.new(0, 500, 0, 187)}):Play()
				end
			end)

			KeyMain.Hide.MouseButton1Click:Connect(function()
				fadeOutKeyUI(KeyMain)
				task.wait(0.51)
				Passthrough = true
				RayfieldLibrary:Destroy()
				KeyUI:Destroy()
			end)
		else
			Passthrough = true
		end
	end
	if Settings.KeySystem then
		repeat task.wait() until Passthrough
		if rayfieldDestroyed then return end
	end
	siaCall("window", "open")

	Notifications.Template.Visible = false
	Notifications.Visible = true
	Rayfield.Enabled = true

	task.wait(0.5)
	TweenService:Create(Main, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
	TweenService:Create(Main.Shadow.Image, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {ImageTransparency = 0.6}):Play()
	task.wait(0.1)
	TweenService:Create(LoadingFrame.Title, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
	task.wait(0.05)
	TweenService:Create(LoadingFrame.Subtitle, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
	task.wait(0.05)
	TweenService:Create(LoadingFrame.Version, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()


	Elements.Template.LayoutOrder = 100000
	Elements.Template.Visible = false

	Elements.UIPageLayout.FillDirection = Enum.FillDirection.Horizontal
	Elements.UIPageLayout.ScrollWheelInputEnabled = false
	Elements.UIPageLayout.GamepadInputEnabled = false
	Elements.UIPageLayout.TouchInputEnabled = false
	TabList.Template.Visible = false

	-- Tab
	local FirstTab = false
	local Window = {}
	local siaTabCount = 0
	function Window:CreateTab(Name, Image, Ext)
		local siaTab = nil
		if not Ext then
			siaTabCount += 1
			siaTab = siaTabCount
			siaCall("tabName", siaTab, Name)
		end
		local SDone = false
		local TabButton = TabList.Template:Clone()
		TabButton.Name = Name
		TabButton.Title.Text = Name
		TabButton.Parent = TabList
		TabButton.Title.TextWrapped = false
		TabButton.Size = UDim2.new(0, TabButton.Title.TextBounds.X + 30, 0, 30)

		if Image and Image ~= 0 then
			local img, rectOffset, rectSize = resolveIcon(Image)
			TabButton.Image.Image = img
			if rectOffset then TabButton.Image.ImageRectOffset = rectOffset end
			if rectSize then TabButton.Image.ImageRectSize = rectSize end

			TabButton.Title.AnchorPoint = Vector2.new(0, 0.5)
			TabButton.Title.Position = UDim2.new(0, 37, 0.5, 0)
			TabButton.Image.Visible = true
			TabButton.Title.TextXAlignment = Enum.TextXAlignment.Left
			TabButton.Size = UDim2.new(0, TabButton.Title.TextBounds.X + 52, 0, 30)
		end



		TabButton.BackgroundTransparency = 1
		TabButton.Title.TextTransparency = 1
		TabButton.Image.ImageTransparency = 1
		TabButton.UIStroke.Transparency = 1

		TabButton.Visible = not Ext or false

		-- Create Elements Page
		local TabPage = Elements.Template:Clone()
		TabPage.Name = Name
		TabPage.Visible = true

		TabPage.LayoutOrder = Ext and 10000 or #Elements:GetChildren()

		for _, TemplateElement in ipairs(TabPage:GetChildren()) do
			if TemplateElement.ClassName == "Frame" and TemplateElement.Name ~= "Placeholder" then
				TemplateElement:Destroy()
			end
		end

		TabPage.Parent = Elements
		if not FirstTab and not Ext then
			Elements.UIPageLayout.Animated = false
			Elements.UIPageLayout:JumpTo(TabPage)
			Elements.UIPageLayout.Animated = true
		end

		TabButton.UIStroke.Color = SelectedTheme.TabStroke

		if Elements.UIPageLayout.CurrentPage == TabPage then
			TabButton.BackgroundColor3 = SelectedTheme.TabBackgroundSelected
			TabButton.Image.ImageColor3 = SelectedTheme.SelectedTabTextColor
			TabButton.Title.TextColor3 = SelectedTheme.SelectedTabTextColor
		else
			TabButton.BackgroundColor3 = SelectedTheme.TabBackground
			TabButton.Image.ImageColor3 = SelectedTheme.TabTextColor
			TabButton.Title.TextColor3 = SelectedTheme.TabTextColor
		end


		-- Animate
		task.wait(0.1)
		if FirstTab or Ext then
			TabButton.BackgroundColor3 = SelectedTheme.TabBackground
			TabButton.Image.ImageColor3 = SelectedTheme.TabTextColor
			TabButton.Title.TextColor3 = SelectedTheme.TabTextColor
			TweenService:Create(TabButton, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0.7}):Play()
			TweenService:Create(TabButton.Title, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextTransparency = 0.2}):Play()
			TweenService:Create(TabButton.Image, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {ImageTransparency = 0.2}):Play()
			TweenService:Create(TabButton.UIStroke, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {Transparency = 0.5}):Play()
		elseif not Ext then
			FirstTab = Name
			siaCurrentTab = siaTab
			TabButton.BackgroundColor3 = SelectedTheme.TabBackgroundSelected
			TabButton.Image.ImageColor3 = SelectedTheme.SelectedTabTextColor
			TabButton.Title.TextColor3 = SelectedTheme.SelectedTabTextColor
			TweenService:Create(TabButton.Image, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {ImageTransparency = 0}):Play()
			TweenService:Create(TabButton, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
			TweenService:Create(TabButton.Title, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
		end


		TabButton.Interact.MouseButton1Click:Connect(function()
			if Minimised then return end
			if siaTab and siaCurrentTab ~= siaTab then
				siaCurrentTab = siaTab
				siaCall("tab", siaTab)
			end
			TweenService:Create(TabButton, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
			TweenService:Create(TabButton.UIStroke, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
			TweenService:Create(TabButton.Title, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
			TweenService:Create(TabButton.Image, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {ImageTransparency = 0}):Play()
			TweenService:Create(TabButton, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.TabBackgroundSelected}):Play()
			TweenService:Create(TabButton.Title, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextColor3 = SelectedTheme.SelectedTabTextColor}):Play()
			TweenService:Create(TabButton.Image, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {ImageColor3 = SelectedTheme.SelectedTabTextColor}):Play()

			for _, OtherTabButton in ipairs(TabList:GetChildren()) do
				if OtherTabButton.Name ~= "Template" and OtherTabButton.ClassName == "Frame" and OtherTabButton ~= TabButton and OtherTabButton.Name ~= "Placeholder" then
					TweenService:Create(OtherTabButton, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.TabBackground}):Play()
					TweenService:Create(OtherTabButton.Title, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextColor3 = SelectedTheme.TabTextColor}):Play()
					TweenService:Create(OtherTabButton.Image, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {ImageColor3 = SelectedTheme.TabTextColor}):Play()
					TweenService:Create(OtherTabButton, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0.7}):Play()
					TweenService:Create(OtherTabButton.Title, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextTransparency = 0.2}):Play()
					TweenService:Create(OtherTabButton.Image, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {ImageTransparency = 0.2}):Play()
					TweenService:Create(OtherTabButton.UIStroke, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {Transparency = 0.5}):Play()
				end
			end

			if Elements.UIPageLayout.CurrentPage ~= TabPage then
				Elements.UIPageLayout:JumpTo(TabPage)
			end
		end)

		local Tab = {}

		-- Button
		function Tab:CreateButton(ButtonSettings)
			local ButtonValue = {}
			local siaHandle = siaElement("button", ButtonSettings.Name, siaTab)

			local Button = Elements.Template.Button:Clone()
			Button.Name = ButtonSettings.Name
			Button.Title.Text = ButtonSettings.Name
			Button.Visible = true
			Button.Parent = TabPage

			Button.BackgroundTransparency = 1
			Button.UIStroke.Transparency = 1
			Button.Title.TextTransparency = 1

			TweenService:Create(Button, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
			TweenService:Create(Button.UIStroke, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
			TweenService:Create(Button.Title, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()	


			Button.Interact.MouseButton1Click:Connect(function()
				siaUsed(siaHandle, "press")
				local Success, Response = pcall(ButtonSettings.Callback)
				if not Success then siaError(siaHandle) end
				-- Prevents animation from trying to play if the button's callback called RayfieldLibrary:Destroy()
				if rayfieldDestroyed then
					return
				end
				if not Success then
					TweenService:Create(Button, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = Color3.fromRGB(85, 0, 0)}):Play()
					TweenService:Create(Button.ElementIndicator, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
					TweenService:Create(Button.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
					Button.Title.Text = "Callback Error"
					print("Rayfield | "..ButtonSettings.Name.." Callback Error " ..tostring(Response))
					warn('Check docs.sirius.menu for help with Rayfield specific development.')
					task.wait(0.5)
					Button.Title.Text = ButtonSettings.Name
					TweenService:Create(Button, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
					TweenService:Create(Button.ElementIndicator, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {TextTransparency = 0.9}):Play()
					TweenService:Create(Button.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
				else
					if not ButtonSettings.Ext then
						SaveConfiguration(ButtonSettings.Name..'\n')
					end
					TweenService:Create(Button, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackgroundHover}):Play()
					TweenService:Create(Button.ElementIndicator, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
					TweenService:Create(Button.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
					task.wait(0.2)
					TweenService:Create(Button, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
					TweenService:Create(Button.ElementIndicator, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {TextTransparency = 0.9}):Play()
					TweenService:Create(Button.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
				end
			end)

			Button.MouseEnter:Connect(function()
				TweenService:Create(Button, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackgroundHover}):Play()
				TweenService:Create(Button.ElementIndicator, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {TextTransparency = 0.7}):Play()
			end)

			Button.MouseLeave:Connect(function()
				TweenService:Create(Button, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
				TweenService:Create(Button.ElementIndicator, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {TextTransparency = 0.9}):Play()
			end)

			function ButtonValue:Set(NewButton)
				Button.Title.Text = NewButton
				Button.Name = NewButton
			end

			return ButtonValue
		end

		-- ColorPicker
		function Tab:CreateColorPicker(ColorPickerSettings) -- by Throit
			ColorPickerSettings.Type = "ColorPicker"
			local siaHandle = siaElement("colorpicker", ColorPickerSettings.Name, siaTab)
			local ColorPicker = Elements.Template.ColorPicker:Clone()
			local Background = ColorPicker.CPBackground
			local Display = Background.Display
			local Main = Background.MainCP
			local Slider = ColorPicker.ColorSlider
			ColorPicker.ClipsDescendants = true
			ColorPicker.Name = ColorPickerSettings.Name
			ColorPicker.Title.Text = ColorPickerSettings.Name
			ColorPicker.Visible = true
			ColorPicker.Parent = TabPage
			ColorPicker.Size = UDim2.new(1, -10, 0, 45)
			Background.Size = UDim2.new(0, 39, 0, 22)
			Display.BackgroundTransparency = 0
			Main.MainPoint.ImageTransparency = 1
			ColorPicker.Interact.Size = UDim2.new(1, 0, 1, 0)
			ColorPicker.Interact.Position = UDim2.new(0.5, 0, 0.5, 0)
			ColorPicker.RGB.Position = UDim2.new(0, 17, 0, 70)
			ColorPicker.HexInput.Position = UDim2.new(0, 17, 0, 90)
			Main.ImageTransparency = 1
			Background.BackgroundTransparency = 1

			for _, rgbinput in ipairs(ColorPicker.RGB:GetChildren()) do
				if rgbinput:IsA("Frame") then
					rgbinput.BackgroundColor3 = SelectedTheme.InputBackground
					rgbinput.UIStroke.Color = SelectedTheme.InputStroke
				end
			end

			ColorPicker.HexInput.BackgroundColor3 = SelectedTheme.InputBackground
			ColorPicker.HexInput.UIStroke.Color = SelectedTheme.InputStroke

			local opened = false 
			local mouse = Players.LocalPlayer:GetMouse()
			local mainDragging = false 
			local sliderDragging = false 
			ColorPicker.Interact.MouseButton1Down:Connect(function()
				task.spawn(function()
					TweenService:Create(ColorPicker, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackgroundHover}):Play()
					TweenService:Create(ColorPicker.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
					task.wait(0.2)
					TweenService:Create(ColorPicker, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
					TweenService:Create(ColorPicker.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
				end)

				if not opened then
					opened = true 
					TweenService:Create(Background, TweenInfo.new(0.45, Enum.EasingStyle.Exponential), {Size = UDim2.new(0, 18, 0, 15)}):Play()
					task.wait(0.1)
					TweenService:Create(ColorPicker, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Size = UDim2.new(1, -10, 0, 120)}):Play()
					TweenService:Create(Background, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Size = UDim2.new(0, 173, 0, 86)}):Play()
					TweenService:Create(Display, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
					TweenService:Create(ColorPicker.Interact, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Position = UDim2.new(0.289, 0, 0.5, 0)}):Play()
					TweenService:Create(ColorPicker.RGB, TweenInfo.new(0.8, Enum.EasingStyle.Exponential), {Position = UDim2.new(0, 17, 0, 40)}):Play()
					TweenService:Create(ColorPicker.HexInput, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Position = UDim2.new(0, 17, 0, 73)}):Play()
					TweenService:Create(ColorPicker.Interact, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Size = UDim2.new(0.574, 0, 1, 0)}):Play()
					TweenService:Create(Main.MainPoint, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), {ImageTransparency = 0}):Play()
					TweenService:Create(Main, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), {ImageTransparency = SelectedTheme ~= RayfieldLibrary.Theme.Default and 0.25 or 0.1}):Play()
					TweenService:Create(Background, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
				else
					opened = false
					TweenService:Create(ColorPicker, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Size = UDim2.new(1, -10, 0, 45)}):Play()
					TweenService:Create(Background, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Size = UDim2.new(0, 39, 0, 22)}):Play()
					TweenService:Create(ColorPicker.Interact, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Size = UDim2.new(1, 0, 1, 0)}):Play()
					TweenService:Create(ColorPicker.Interact, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Position = UDim2.new(0.5, 0, 0.5, 0)}):Play()
					TweenService:Create(ColorPicker.RGB, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Position = UDim2.new(0, 17, 0, 70)}):Play()
					TweenService:Create(ColorPicker.HexInput, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Position = UDim2.new(0, 17, 0, 90)}):Play()
					TweenService:Create(Display, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
					TweenService:Create(Main.MainPoint, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), {ImageTransparency = 1}):Play()
					TweenService:Create(Main, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), {ImageTransparency = 1}):Play()
					TweenService:Create(Background, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
				end

			end)

			local colorPickerInputConnection = UserInputService.InputEnded:Connect(function(input, gameProcessed) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					if mainDragging or sliderDragging then siaUsed(siaHandle, "set") end
					mainDragging = false
					sliderDragging = false
				end end)
			Main.MouseButton1Down:Connect(function()
				if opened then
					mainDragging = true 
				end
			end)
			Main.MainPoint.MouseButton1Down:Connect(function()
				if opened then
					mainDragging = true 
				end
			end)
			Slider.MouseButton1Down:Connect(function()
				sliderDragging = true 
			end)
			Slider.SliderPoint.MouseButton1Down:Connect(function()
				sliderDragging = true 
			end)
			local h,s,v = ColorPickerSettings.Color:ToHSV()
			local color = Color3.fromHSV(h,s,v) 
			local hex = string.format("#%02X%02X%02X",color.R*0xFF,color.G*0xFF,color.B*0xFF)
			ColorPicker.HexInput.InputBox.Text = hex
			local function setDisplay()
				--Main
				Main.MainPoint.Position = UDim2.new(s,-Main.MainPoint.AbsoluteSize.X/2,1-v,-Main.MainPoint.AbsoluteSize.Y/2)
				Main.MainPoint.ImageColor3 = Color3.fromHSV(h,s,v)
				Background.BackgroundColor3 = Color3.fromHSV(h,1,1)
				Display.BackgroundColor3 = Color3.fromHSV(h,s,v)
				--Slider 
				local x = h * Slider.AbsoluteSize.X
				Slider.SliderPoint.Position = UDim2.new(0,x-Slider.SliderPoint.AbsoluteSize.X/2,0.5,0)
				Slider.SliderPoint.ImageColor3 = Color3.fromHSV(h,1,1)
				local color = Color3.fromHSV(h,s,v) 
				local r,g,b = math.floor((color.R*255)+0.5),math.floor((color.G*255)+0.5),math.floor((color.B*255)+0.5)
				ColorPicker.RGB.RInput.InputBox.Text = tostring(r)
				ColorPicker.RGB.GInput.InputBox.Text = tostring(g)
				ColorPicker.RGB.BInput.InputBox.Text = tostring(b)
				hex = string.format("#%02X%02X%02X",color.R*0xFF,color.G*0xFF,color.B*0xFF)
				ColorPicker.HexInput.InputBox.Text = hex
			end
			setDisplay()
			ColorPicker.HexInput.InputBox.FocusLost:Connect(function()
				siaUsed(siaHandle, "set")
				if not pcall(function()
						local r, g, b = string.match(ColorPicker.HexInput.InputBox.Text, "^#?(%w%w)(%w%w)(%w%w)$")
						local rgbColor = Color3.fromRGB(tonumber(r, 16),tonumber(g, 16), tonumber(b, 16))
						h,s,v = rgbColor:ToHSV()
						hex = ColorPicker.HexInput.InputBox.Text
						setDisplay()
						ColorPickerSettings.Color = rgbColor
					end) 
				then 
					ColorPicker.HexInput.InputBox.Text = hex 
				end
				pcall(function()ColorPickerSettings.Callback(Color3.fromHSV(h,s,v))end)
				local r,g,b = math.floor((h*255)+0.5),math.floor((s*255)+0.5),math.floor((v*255)+0.5)
				ColorPickerSettings.Color = Color3.fromRGB(r,g,b)
				if not ColorPickerSettings.Ext then
					SaveConfiguration()
				end
			end)
			--RGB
			local function rgbBoxes(box,toChange)
				local value = tonumber(box.Text) 
				local color = Color3.fromHSV(h,s,v) 
				local oldR,oldG,oldB = math.floor((color.R*255)+0.5),math.floor((color.G*255)+0.5),math.floor((color.B*255)+0.5)
				local save 
				if toChange == "R" then save = oldR;oldR = value elseif toChange == "G" then save = oldG;oldG = value else save = oldB;oldB = value end
				if value then 
					value = math.clamp(value,0,255)
					h,s,v = Color3.fromRGB(oldR,oldG,oldB):ToHSV()

					setDisplay()
				else 
					box.Text = tostring(save)
				end
				local r,g,b = math.floor((h*255)+0.5),math.floor((s*255)+0.5),math.floor((v*255)+0.5)
				ColorPickerSettings.Color = Color3.fromRGB(r,g,b)
				if not ColorPickerSettings.Ext then
					SaveConfiguration(ColorPickerSettings.Flag..'\n'..tostring(ColorPickerSettings.Color))
				end
			end
			ColorPicker.RGB.RInput.InputBox.FocusLost:connect(function()
				rgbBoxes(ColorPicker.RGB.RInput.InputBox,"R")
				siaUsed(siaHandle, "set")
				pcall(function()ColorPickerSettings.Callback(Color3.fromHSV(h,s,v))end)
			end)
			ColorPicker.RGB.GInput.InputBox.FocusLost:connect(function()
				rgbBoxes(ColorPicker.RGB.GInput.InputBox,"G")
				siaUsed(siaHandle, "set")
				pcall(function()ColorPickerSettings.Callback(Color3.fromHSV(h,s,v))end)
			end)
			ColorPicker.RGB.BInput.InputBox.FocusLost:connect(function()
				rgbBoxes(ColorPicker.RGB.BInput.InputBox,"B")
				siaUsed(siaHandle, "set")
				pcall(function()ColorPickerSettings.Callback(Color3.fromHSV(h,s,v))end)
			end)

			local colorPickerRenderConnection = RunService.RenderStepped:connect(function()
				if mainDragging then
					local localX = math.clamp(mouse.X-Main.AbsolutePosition.X,0,Main.AbsoluteSize.X)
					local localY = math.clamp(mouse.Y-Main.AbsolutePosition.Y,0,Main.AbsoluteSize.Y)
					Main.MainPoint.Position = UDim2.new(0,localX-Main.MainPoint.AbsoluteSize.X/2,0,localY-Main.MainPoint.AbsoluteSize.Y/2)
					s = localX / Main.AbsoluteSize.X
					v = 1 - (localY / Main.AbsoluteSize.Y)
					Display.BackgroundColor3 = Color3.fromHSV(h,s,v)
					Main.MainPoint.ImageColor3 = Color3.fromHSV(h,s,v)
					Background.BackgroundColor3 = Color3.fromHSV(h,1,1)
					local color = Color3.fromHSV(h,s,v) 
					local r,g,b = math.floor((color.R*255)+0.5),math.floor((color.G*255)+0.5),math.floor((color.B*255)+0.5)
					ColorPicker.RGB.RInput.InputBox.Text = tostring(r)
					ColorPicker.RGB.GInput.InputBox.Text = tostring(g)
					ColorPicker.RGB.BInput.InputBox.Text = tostring(b)
					ColorPicker.HexInput.InputBox.Text = string.format("#%02X%02X%02X",color.R*0xFF,color.G*0xFF,color.B*0xFF)
					pcall(function()ColorPickerSettings.Callback(Color3.fromHSV(h,s,v))end)
					ColorPickerSettings.Color = Color3.fromRGB(r,g,b)
					if not ColorPickerSettings.Ext then
						SaveConfiguration()
					end
				end
				if sliderDragging then 
					local localX = math.clamp(mouse.X-Slider.AbsolutePosition.X,0,Slider.AbsoluteSize.X)
					h = localX / Slider.AbsoluteSize.X
					Display.BackgroundColor3 = Color3.fromHSV(h,s,v)
					Slider.SliderPoint.Position = UDim2.new(0,localX-Slider.SliderPoint.AbsoluteSize.X/2,0.5,0)
					Slider.SliderPoint.ImageColor3 = Color3.fromHSV(h,1,1)
					Background.BackgroundColor3 = Color3.fromHSV(h,1,1)
					Main.MainPoint.ImageColor3 = Color3.fromHSV(h,s,v)
					local color = Color3.fromHSV(h,s,v) 
					local r,g,b = math.floor((color.R*255)+0.5),math.floor((color.G*255)+0.5),math.floor((color.B*255)+0.5)
					ColorPicker.RGB.RInput.InputBox.Text = tostring(r)
					ColorPicker.RGB.GInput.InputBox.Text = tostring(g)
					ColorPicker.RGB.BInput.InputBox.Text = tostring(b)
					ColorPicker.HexInput.InputBox.Text = string.format("#%02X%02X%02X",color.R*0xFF,color.G*0xFF,color.B*0xFF)
					pcall(function()ColorPickerSettings.Callback(Color3.fromHSV(h,s,v))end)
					ColorPickerSettings.Color = Color3.fromRGB(r,g,b)
					if not ColorPickerSettings.Ext then
						SaveConfiguration()
					end
				end
			end)

			ColorPicker.Destroying:Connect(function()
				if colorPickerRenderConnection then
					colorPickerRenderConnection:Disconnect()
				end
				if colorPickerInputConnection then
					colorPickerInputConnection:Disconnect()
				end
			end)

			if Settings.ConfigurationSaving then
				if Settings.ConfigurationSaving.Enabled and ColorPickerSettings.Flag then
					RayfieldLibrary.Flags[ColorPickerSettings.Flag] = ColorPickerSettings
				end
			end

			function ColorPickerSettings:Set(RGBColor)
				ColorPickerSettings.Color = RGBColor
				h,s,v = ColorPickerSettings.Color:ToHSV()
				color = Color3.fromHSV(h,s,v)
				setDisplay()
			end

			ColorPicker.MouseEnter:Connect(function()
				TweenService:Create(ColorPicker, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackgroundHover}):Play()
			end)

			ColorPicker.MouseLeave:Connect(function()
				TweenService:Create(ColorPicker, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
			end)

			Rayfield.Main:GetPropertyChangedSignal('BackgroundColor3'):Connect(function()
				for _, rgbinput in ipairs(ColorPicker.RGB:GetChildren()) do
					if rgbinput:IsA("Frame") then
						rgbinput.BackgroundColor3 = SelectedTheme.InputBackground
						rgbinput.UIStroke.Color = SelectedTheme.InputStroke
					end
				end

				ColorPicker.HexInput.BackgroundColor3 = SelectedTheme.InputBackground
				ColorPicker.HexInput.UIStroke.Color = SelectedTheme.InputStroke
			end)

			return ColorPickerSettings
		end

		-- Section
		function Tab:CreateSection(SectionName)
			siaCall("section", siaTab or 0, SectionName)

			local SectionValue = {}

			if SDone then
				local SectionSpace = Elements.Template.SectionSpacing:Clone()
				SectionSpace.Visible = true
				SectionSpace.Parent = TabPage
			end

			local Section = Elements.Template.SectionTitle:Clone()
			Section.Title.Text = SectionName
			Section.Visible = true
			Section.Parent = TabPage

			Section.Title.TextTransparency = 1
			TweenService:Create(Section.Title, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextTransparency = 0.4}):Play()

			function SectionValue:Set(NewSection)
				Section.Title.Text = NewSection
			end

			SDone = true

			return SectionValue
		end

		-- Divider
		function Tab:CreateDivider()
			local DividerValue = {}

			local Divider = Elements.Template.Divider:Clone()
			Divider.Visible = true
			Divider.Parent = TabPage

			Divider.Divider.BackgroundTransparency = 1
			TweenService:Create(Divider.Divider, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0.85}):Play()

			function DividerValue:Set(Value)
				Divider.Visible = Value
			end

			return DividerValue
		end

		-- Label
		function Tab:CreateLabel(LabelText : string, Icon: number, Color : Color3, IgnoreTheme : boolean)
			local LabelValue = {}

			local Label = Elements.Template.Label:Clone()
			Label.Title.Text = LabelText
			Label.Visible = true
			Label.Parent = TabPage

			Label.BackgroundColor3 = Color or SelectedTheme.SecondaryElementBackground
			Label.UIStroke.Color = Color or SelectedTheme.SecondaryElementStroke

			if Icon then
				local img, rectOffset, rectSize = resolveIcon(Icon)
				Label.Icon.Image = img
				if rectOffset then Label.Icon.ImageRectOffset = rectOffset end
				if rectSize then Label.Icon.ImageRectSize = rectSize end
			else
				Label.Icon.Image = ""
			end

			if Icon and Label:FindFirstChild('Icon') then
				Label.Title.Position = UDim2.new(0, 45, 0.5, 0)
				Label.Title.Size = UDim2.new(1, -100, 0, 14)
				Label.Icon.Visible = true
			end

			Label.Icon.ImageTransparency = 1
			Label.BackgroundTransparency = 1
			Label.UIStroke.Transparency = 1
			Label.Title.TextTransparency = 1

			Label:SetAttribute("BackgroundTransparencyTarget", Color and 0.8 or 0)
			Label:SetAttribute("UIStrokeTransparencyTarget", Color and 0.7 or 0)
			Label:SetAttribute("TitleTextTransparencyTarget", Color and 0.2 or 0)

			TweenService:Create(Label, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {BackgroundTransparency = Color and 0.8 or 0}):Play()
			TweenService:Create(Label.UIStroke, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {Transparency = Color and 0.7 or 0}):Play()
			TweenService:Create(Label.Icon, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {ImageTransparency = 0.2}):Play()
			TweenService:Create(Label.Title, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextTransparency = Color and 0.2 or 0}):Play()

			function LabelValue:Set(NewLabel, Icon, Color)
				Label.Title.Text = NewLabel

				if Color then
					Label.BackgroundColor3 = Color or SelectedTheme.SecondaryElementBackground
					Label.UIStroke.Color = Color or SelectedTheme.SecondaryElementStroke
				end

				if Icon and Label:FindFirstChild('Icon') then
					Label.Title.Position = UDim2.new(0, 45, 0.5, 0)
					Label.Title.Size = UDim2.new(1, -100, 0, 14)

					local img, rectOffset, rectSize = resolveIcon(Icon)
					Label.Icon.Image = img
					if rectOffset then Label.Icon.ImageRectOffset = rectOffset end
					if rectSize then Label.Icon.ImageRectSize = rectSize end

					Label.Icon.Visible = true
				end
			end

			Rayfield.Main:GetPropertyChangedSignal('BackgroundColor3'):Connect(function()
				Label.BackgroundColor3 = IgnoreTheme and (Color or Label.BackgroundColor3) or SelectedTheme.SecondaryElementBackground
				Label.UIStroke.Color = IgnoreTheme and (Color or Label.BackgroundColor3) or SelectedTheme.SecondaryElementStroke
			end)

			return LabelValue
		end

		-- Paragraph
		function Tab:CreateParagraph(ParagraphSettings)
			local ParagraphValue = {}

			local Paragraph = Elements.Template.Paragraph:Clone()
			Paragraph.Title.Text = ParagraphSettings.Title
			Paragraph.Content.Text = ParagraphSettings.Content
			Paragraph.Visible = true
			Paragraph.Parent = TabPage

			Paragraph.BackgroundTransparency = 1
			Paragraph.UIStroke.Transparency = 1
			Paragraph.Title.TextTransparency = 1
			Paragraph.Content.TextTransparency = 1

			Paragraph.BackgroundColor3 = SelectedTheme.SecondaryElementBackground
			Paragraph.UIStroke.Color = SelectedTheme.SecondaryElementStroke

			TweenService:Create(Paragraph, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
			TweenService:Create(Paragraph.UIStroke, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
			TweenService:Create(Paragraph.Title, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()	
			TweenService:Create(Paragraph.Content, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()	

			function ParagraphValue:Set(NewParagraphSettings)
				Paragraph.Title.Text = NewParagraphSettings.Title
				Paragraph.Content.Text = NewParagraphSettings.Content
			end

			Rayfield.Main:GetPropertyChangedSignal('BackgroundColor3'):Connect(function()
				Paragraph.BackgroundColor3 = SelectedTheme.SecondaryElementBackground
				Paragraph.UIStroke.Color = SelectedTheme.SecondaryElementStroke
			end)

			return ParagraphValue
		end

		-- Input
		function Tab:CreateInput(InputSettings)
			local siaHandle = siaElement("input", InputSettings.Name, siaTab)
			local Input = Elements.Template.Input:Clone()
			Input.Name = InputSettings.Name
			Input.Title.Text = InputSettings.Name
			Input.Visible = true
			Input.Parent = TabPage

			Input.BackgroundTransparency = 1
			Input.UIStroke.Transparency = 1
			Input.Title.TextTransparency = 1

			Input.InputFrame.InputBox.Text = InputSettings.CurrentValue or ''

			Input.InputFrame.BackgroundColor3 = SelectedTheme.InputBackground
			Input.InputFrame.UIStroke.Color = SelectedTheme.InputStroke

			TweenService:Create(Input, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
			TweenService:Create(Input.UIStroke, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
			TweenService:Create(Input.Title, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()	

			Input.InputFrame.InputBox.PlaceholderText = InputSettings.PlaceholderText
			Input.InputFrame.Size = UDim2.new(0, Input.InputFrame.InputBox.TextBounds.X + 24, 0, 30)

			Input.InputFrame.InputBox.FocusLost:Connect(function()
				siaUsed(siaHandle, "set")
				local Success, Response = pcall(function()
					InputSettings.Callback(Input.InputFrame.InputBox.Text)
					InputSettings.CurrentValue = Input.InputFrame.InputBox.Text
				end)

				if not Success then
					siaError(siaHandle)
					TweenService:Create(Input, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = Color3.fromRGB(85, 0, 0)}):Play()
					TweenService:Create(Input.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
					Input.Title.Text = "Callback Error"
					print("Rayfield | "..InputSettings.Name.." Callback Error " ..tostring(Response))
					warn('Check docs.sirius.menu for help with Rayfield specific development.')
					task.wait(0.5)
					Input.Title.Text = InputSettings.Name
					TweenService:Create(Input, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
					TweenService:Create(Input.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
				end

				if InputSettings.RemoveTextAfterFocusLost then
					Input.InputFrame.InputBox.Text = ""
				end

				if not InputSettings.Ext then
					SaveConfiguration()
				end
			end)

			Input.MouseEnter:Connect(function()
				TweenService:Create(Input, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackgroundHover}):Play()
			end)

			Input.MouseLeave:Connect(function()
				TweenService:Create(Input, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
			end)

			Input.InputFrame.InputBox:GetPropertyChangedSignal("Text"):Connect(function()
				TweenService:Create(Input.InputFrame, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Size = UDim2.new(0, Input.InputFrame.InputBox.TextBounds.X + 24, 0, 30)}):Play()
			end)

			function InputSettings:Set(text)
				Input.InputFrame.InputBox.Text = text
				InputSettings.CurrentValue = text

				local Success, Response = pcall(function()
					InputSettings.Callback(text)
				end)

				if not InputSettings.Ext then
					SaveConfiguration()
				end
			end

			if Settings.ConfigurationSaving then
				if Settings.ConfigurationSaving.Enabled and InputSettings.Flag then
					RayfieldLibrary.Flags[InputSettings.Flag] = InputSettings
				end
			end

			Rayfield.Main:GetPropertyChangedSignal('BackgroundColor3'):Connect(function()
				Input.InputFrame.BackgroundColor3 = SelectedTheme.InputBackground
				Input.InputFrame.UIStroke.Color = SelectedTheme.InputStroke
			end)

			return InputSettings
		end

		-- Dropdown
		function Tab:CreateDropdown(DropdownSettings)
			local siaHandle = siaElement("dropdown", DropdownSettings.Name, siaTab)
			local Dropdown = Elements.Template.Dropdown:Clone()
			if string.find(DropdownSettings.Name,"closed") then
				Dropdown.Name = "Dropdown"
			else
				Dropdown.Name = DropdownSettings.Name
			end
			Dropdown.Title.Text = DropdownSettings.Name
			Dropdown.Visible = true
			Dropdown.Parent = TabPage

			Dropdown.List.Visible = false
			if DropdownSettings.CurrentOption then
				if type(DropdownSettings.CurrentOption) == "string" then
					DropdownSettings.CurrentOption = {DropdownSettings.CurrentOption}
				end
				if not DropdownSettings.MultipleOptions and type(DropdownSettings.CurrentOption) == "table" then
					DropdownSettings.CurrentOption = {DropdownSettings.CurrentOption[1]}
				end
			else
				DropdownSettings.CurrentOption = {}
			end

			if DropdownSettings.MultipleOptions then
				if DropdownSettings.CurrentOption and type(DropdownSettings.CurrentOption) == "table" then
					if #DropdownSettings.CurrentOption == 1 then
						Dropdown.Selected.Text = DropdownSettings.CurrentOption[1]
					elseif #DropdownSettings.CurrentOption == 0 then
						Dropdown.Selected.Text = "None"
					else
						Dropdown.Selected.Text = "Various"
					end
				else
					DropdownSettings.CurrentOption = {}
					Dropdown.Selected.Text = "None"
				end
			else
				Dropdown.Selected.Text = DropdownSettings.CurrentOption[1] or "None"
			end

			Dropdown.Toggle.ImageColor3 = SelectedTheme.TextColor
			TweenService:Create(Dropdown, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()

			Dropdown.BackgroundTransparency = 1
			Dropdown.UIStroke.Transparency = 1
			Dropdown.Title.TextTransparency = 1

			Dropdown.Size = UDim2.new(1, -10, 0, 45)

			TweenService:Create(Dropdown, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
			TweenService:Create(Dropdown.UIStroke, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
			TweenService:Create(Dropdown.Title, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()	

			for _, ununusedoption in ipairs(Dropdown.List:GetChildren()) do
				if ununusedoption.ClassName == "Frame" and ununusedoption.Name ~= "Placeholder" then
					ununusedoption:Destroy()
				end
			end

			Dropdown.Toggle.Rotation = 180

			Dropdown.Interact.MouseButton1Click:Connect(function()
				TweenService:Create(Dropdown, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackgroundHover}):Play()
				TweenService:Create(Dropdown.UIStroke, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
				task.wait(0.1)
				TweenService:Create(Dropdown, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
				TweenService:Create(Dropdown.UIStroke, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
				if Debounce then return end
				if Dropdown.List.Visible then
					Debounce = true
					TweenService:Create(Dropdown, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Size = UDim2.new(1, -10, 0, 45)}):Play()
					for _, DropdownOpt in ipairs(Dropdown.List:GetChildren()) do
						if DropdownOpt.ClassName == "Frame" and DropdownOpt.Name ~= "Placeholder" then
							TweenService:Create(DropdownOpt, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
							TweenService:Create(DropdownOpt.UIStroke, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
							TweenService:Create(DropdownOpt.Title, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
						end
					end
					TweenService:Create(Dropdown.List, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {ScrollBarImageTransparency = 1}):Play()
					TweenService:Create(Dropdown.Toggle, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {Rotation = 180}):Play()	
					task.wait(0.35)
					Dropdown.List.Visible = false
					Debounce = false
				else
					TweenService:Create(Dropdown, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Size = UDim2.new(1, -10, 0, 180)}):Play()
					Dropdown.List.Visible = true
					TweenService:Create(Dropdown.List, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {ScrollBarImageTransparency = 0.7}):Play()
					TweenService:Create(Dropdown.Toggle, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {Rotation = 0}):Play()	
					for _, DropdownOpt in ipairs(Dropdown.List:GetChildren()) do
						if DropdownOpt.ClassName == "Frame" and DropdownOpt.Name ~= "Placeholder" then
							if DropdownOpt.Name ~= Dropdown.Selected.Text then
								TweenService:Create(DropdownOpt.UIStroke, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
							end
							TweenService:Create(DropdownOpt, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
							TweenService:Create(DropdownOpt.Title, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
						end
					end
				end
			end)

			Dropdown.MouseEnter:Connect(function()
				if not Dropdown.List.Visible then
					TweenService:Create(Dropdown, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackgroundHover}):Play()
				end
			end)

			Dropdown.MouseLeave:Connect(function()
				TweenService:Create(Dropdown, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
			end)

			local function SetDropdownOptions()
				for _, Option in ipairs(DropdownSettings.Options) do
					local DropdownOption = Elements.Template.Dropdown.List.Template:Clone()
					DropdownOption.Name = Option
					DropdownOption.Title.Text = Option
					DropdownOption.Parent = Dropdown.List
					DropdownOption.Visible = true

					DropdownOption.BackgroundTransparency = 1
					DropdownOption.UIStroke.Transparency = 1
					DropdownOption.Title.TextTransparency = 1

					--local Dropdown = Tab:CreateDropdown({
					--	Name = "Dropdown Example",
					--	Options = {"Option 1","Option 2"},
					--	CurrentOption = {"Option 1"},
					--  MultipleOptions = true,
					--	Flag = "Dropdown1",
					--	Callback = function(TableOfOptions)

					--	end,
					--})


					DropdownOption.Interact.ZIndex = 50
					DropdownOption.Interact.MouseButton1Click:Connect(function()
						if not DropdownSettings.MultipleOptions and table.find(DropdownSettings.CurrentOption, Option) then 
							return
						end

						if table.find(DropdownSettings.CurrentOption, Option) then
							table.remove(DropdownSettings.CurrentOption, table.find(DropdownSettings.CurrentOption, Option))
							if DropdownSettings.MultipleOptions then
								if #DropdownSettings.CurrentOption == 1 then
									Dropdown.Selected.Text = DropdownSettings.CurrentOption[1]
								elseif #DropdownSettings.CurrentOption == 0 then
									Dropdown.Selected.Text = "None"
								else
									Dropdown.Selected.Text = "Various"
								end
							else
								Dropdown.Selected.Text = DropdownSettings.CurrentOption[1]
							end
						else
							if not DropdownSettings.MultipleOptions then
								table.clear(DropdownSettings.CurrentOption)
							end
							table.insert(DropdownSettings.CurrentOption, Option)
							if DropdownSettings.MultipleOptions then
								if #DropdownSettings.CurrentOption == 1 then
									Dropdown.Selected.Text = DropdownSettings.CurrentOption[1]
								elseif #DropdownSettings.CurrentOption == 0 then
									Dropdown.Selected.Text = "None"
								else
									Dropdown.Selected.Text = "Various"
								end
							else
								Dropdown.Selected.Text = DropdownSettings.CurrentOption[1]
							end
							TweenService:Create(DropdownOption.UIStroke, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
							TweenService:Create(DropdownOption, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.DropdownSelected}):Play()
							Debounce = true
						end


						-- the option's place in the list, 0 for the first and 1 for the last
						local position = table.find(DropdownSettings.Options, Option) or 1
						siaUsed(siaHandle, "pick", (position - 1) / math.max(#DropdownSettings.Options - 1, 1))

						local Success, Response = pcall(function()
							DropdownSettings.Callback(DropdownSettings.CurrentOption)
						end)

						if not Success then
							siaError(siaHandle)
							TweenService:Create(Dropdown, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = Color3.fromRGB(85, 0, 0)}):Play()
							TweenService:Create(Dropdown.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
							Dropdown.Title.Text = "Callback Error"
							print("Rayfield | "..DropdownSettings.Name.." Callback Error " ..tostring(Response))
							warn('Check docs.sirius.menu for help with Rayfield specific development.')
							task.wait(0.5)
							Dropdown.Title.Text = DropdownSettings.Name
							TweenService:Create(Dropdown, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
							TweenService:Create(Dropdown.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
						end

						for _, droption in ipairs(Dropdown.List:GetChildren()) do
							if droption.ClassName == "Frame" and droption.Name ~= "Placeholder" and not table.find(DropdownSettings.CurrentOption, droption.Name) then
								TweenService:Create(droption, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.DropdownUnselected}):Play()
							end
						end
						if not DropdownSettings.MultipleOptions then
							task.wait(0.1)
							TweenService:Create(Dropdown, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Size = UDim2.new(1, -10, 0, 45)}):Play()
							for _, DropdownOpt in ipairs(Dropdown.List:GetChildren()) do
								if DropdownOpt.ClassName == "Frame" and DropdownOpt.Name ~= "Placeholder" then
									TweenService:Create(DropdownOpt, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
									TweenService:Create(DropdownOpt.UIStroke, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
									TweenService:Create(DropdownOpt.Title, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
								end
							end
							TweenService:Create(Dropdown.List, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {ScrollBarImageTransparency = 1}):Play()
							TweenService:Create(Dropdown.Toggle, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {Rotation = 180}):Play()	
							task.wait(0.35)
							Dropdown.List.Visible = false
						end
						Debounce = false
						if not DropdownSettings.Ext then
							SaveConfiguration()
						end
					end)

					Rayfield.Main:GetPropertyChangedSignal('BackgroundColor3'):Connect(function()
						DropdownOption.UIStroke.Color = SelectedTheme.ElementStroke
					end)
				end
			end
			SetDropdownOptions()

			for _, droption in ipairs(Dropdown.List:GetChildren()) do
				if droption.ClassName == "Frame" and droption.Name ~= "Placeholder" then
					if not table.find(DropdownSettings.CurrentOption, droption.Name) then
						droption.BackgroundColor3 = SelectedTheme.DropdownUnselected
					else
						droption.BackgroundColor3 = SelectedTheme.DropdownSelected
					end

					Rayfield.Main:GetPropertyChangedSignal('BackgroundColor3'):Connect(function()
						if not table.find(DropdownSettings.CurrentOption, droption.Name) then
							droption.BackgroundColor3 = SelectedTheme.DropdownUnselected
						else
							droption.BackgroundColor3 = SelectedTheme.DropdownSelected
						end
					end)
				end
			end

			function DropdownSettings:Set(NewOption)
				DropdownSettings.CurrentOption = NewOption

				if typeof(DropdownSettings.CurrentOption) == "string" then
					DropdownSettings.CurrentOption = {DropdownSettings.CurrentOption}
				end

				if not DropdownSettings.MultipleOptions then
					DropdownSettings.CurrentOption = {DropdownSettings.CurrentOption[1]}
				end

				if DropdownSettings.MultipleOptions then
					if #DropdownSettings.CurrentOption == 1 then
						Dropdown.Selected.Text = DropdownSettings.CurrentOption[1]
					elseif #DropdownSettings.CurrentOption == 0 then
						Dropdown.Selected.Text = "None"
					else
						Dropdown.Selected.Text = "Various"
					end
				else
					Dropdown.Selected.Text = DropdownSettings.CurrentOption[1]
				end


				local Success, Response = pcall(function()
					DropdownSettings.Callback(NewOption)
				end)
				if not Success then
					TweenService:Create(Dropdown, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = Color3.fromRGB(85, 0, 0)}):Play()
					TweenService:Create(Dropdown.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
					Dropdown.Title.Text = "Callback Error"
					print("Rayfield | "..DropdownSettings.Name.." Callback Error " ..tostring(Response))
					warn('Check docs.sirius.menu for help with Rayfield specific development.')
					task.wait(0.5)
					Dropdown.Title.Text = DropdownSettings.Name
					TweenService:Create(Dropdown, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
					TweenService:Create(Dropdown.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
				end

				for _, droption in ipairs(Dropdown.List:GetChildren()) do
					if droption.ClassName == "Frame" and droption.Name ~= "Placeholder" then
						if not table.find(DropdownSettings.CurrentOption, droption.Name) then
							droption.BackgroundColor3 = SelectedTheme.DropdownUnselected
						else
							droption.BackgroundColor3 = SelectedTheme.DropdownSelected
						end
					end
				end
				--SaveConfiguration()
			end

			function DropdownSettings:Refresh(optionsTable: table) -- updates a dropdown with new options from optionsTable
				DropdownSettings.Options = optionsTable
				for _, option in Dropdown.List:GetChildren() do
					if option.ClassName == "Frame" and option.Name ~= "Placeholder" then
						option:Destroy()
					end
				end
				SetDropdownOptions()

				-- Apply selected/unselected background colors to new options
				for _, droption in ipairs(Dropdown.List:GetChildren()) do
					if droption.ClassName == "Frame" and droption.Name ~= "Placeholder" then
						if not table.find(DropdownSettings.CurrentOption, droption.Name) then
							droption.BackgroundColor3 = SelectedTheme.DropdownUnselected
						else
							droption.BackgroundColor3 = SelectedTheme.DropdownSelected
						end
					end
				end

				-- If the dropdown is currently open, make new options visible immediately
				if Dropdown.List.Visible then
					for _, DropdownOpt in ipairs(Dropdown.List:GetChildren()) do
						if DropdownOpt.ClassName == "Frame" and DropdownOpt.Name ~= "Placeholder" then
							DropdownOpt.BackgroundTransparency = 0
							DropdownOpt.Title.TextTransparency = 0
							if not table.find(DropdownSettings.CurrentOption, DropdownOpt.Name) then
								DropdownOpt.UIStroke.Transparency = 0
							end
						end
					end
				end
			end

			if Settings.ConfigurationSaving then
				if Settings.ConfigurationSaving.Enabled and DropdownSettings.Flag then
					RayfieldLibrary.Flags[DropdownSettings.Flag] = DropdownSettings
				end
			end

			Rayfield.Main:GetPropertyChangedSignal('BackgroundColor3'):Connect(function()
				Dropdown.Toggle.ImageColor3 = SelectedTheme.TextColor
				TweenService:Create(Dropdown, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
			end)

			return DropdownSettings
		end

		-- Keybind
		function Tab:CreateKeybind(KeybindSettings)
			local siaHandle = siaElement("keybind", KeybindSettings.Name, siaTab)
			local CheckingForKey = false
			local Keybind = Elements.Template.Keybind:Clone()
			Keybind.Name = KeybindSettings.Name
			Keybind.Title.Text = KeybindSettings.Name
			Keybind.Visible = true
			Keybind.Parent = TabPage

			Keybind.BackgroundTransparency = 1
			Keybind.UIStroke.Transparency = 1
			Keybind.Title.TextTransparency = 1

			Keybind.KeybindFrame.BackgroundColor3 = SelectedTheme.InputBackground
			Keybind.KeybindFrame.UIStroke.Color = SelectedTheme.InputStroke

			TweenService:Create(Keybind, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
			TweenService:Create(Keybind.UIStroke, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
			TweenService:Create(Keybind.Title, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()	

			Keybind.KeybindFrame.KeybindBox.Text = KeybindSettings.CurrentKeybind
			Keybind.KeybindFrame.Size = UDim2.new(0, Keybind.KeybindFrame.KeybindBox.TextBounds.X + 24, 0, 30)

			Keybind.KeybindFrame.KeybindBox.Focused:Connect(function()
				CheckingForKey = true
				Keybind.KeybindFrame.KeybindBox.Text = ""
			end)
			Keybind.KeybindFrame.KeybindBox.FocusLost:Connect(function()
				CheckingForKey = false
				if Keybind.KeybindFrame.KeybindBox.Text == nil or Keybind.KeybindFrame.KeybindBox.Text == "" then
					Keybind.KeybindFrame.KeybindBox.Text = KeybindSettings.CurrentKeybind
					if not KeybindSettings.Ext then
						SaveConfiguration()
					end
				end
			end)

			Keybind.MouseEnter:Connect(function()
				TweenService:Create(Keybind, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackgroundHover}):Play()
			end)

			Keybind.MouseLeave:Connect(function()
				TweenService:Create(Keybind, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
			end)

			local connection = UserInputService.InputBegan:Connect(function(input, processed)
				if rayfieldDestroyed then return end
				if CheckingForKey then
					if input.KeyCode ~= Enum.KeyCode.Unknown then
						local SplitMessage = string.split(tostring(input.KeyCode), ".")
						local NewKeyNoEnum = SplitMessage[3]
						Keybind.KeybindFrame.KeybindBox.Text = tostring(NewKeyNoEnum)
						KeybindSettings.CurrentKeybind = tostring(NewKeyNoEnum)
						Keybind.KeybindFrame.KeybindBox:ReleaseFocus()
						siaUsed(siaHandle, "bind")
						if not KeybindSettings.Ext then
							SaveConfiguration()
						end

						if KeybindSettings.CallOnChange then
							KeybindSettings.Callback(tostring(NewKeyNoEnum))
						end
					end
				elseif not KeybindSettings.CallOnChange and KeybindSettings.CurrentKeybind ~= nil and (input.KeyCode == Enum.KeyCode[KeybindSettings.CurrentKeybind] and not processed) then -- Test
					siaUsed(siaHandle, "press")
					local Held = true
					local Connection
					Connection = input.Changed:Connect(function(prop)
						if prop == "UserInputState" then
							Connection:Disconnect()
							Held = false
						end
					end)

					if not KeybindSettings.HoldToInteract then
						local Success, Response = pcall(KeybindSettings.Callback)
						if not Success then
							siaError(siaHandle)
							TweenService:Create(Keybind, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = Color3.fromRGB(85, 0, 0)}):Play()
							TweenService:Create(Keybind.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
							Keybind.Title.Text = "Callback Error"
							print("Rayfield | "..KeybindSettings.Name.." Callback Error " ..tostring(Response))
							warn('Check docs.sirius.menu for help with Rayfield specific development.')
							task.wait(0.5)
							Keybind.Title.Text = KeybindSettings.Name
							TweenService:Create(Keybind, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
							TweenService:Create(Keybind.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
						end
					else
						task.wait(0.25)
						if Held then
							local Loop; Loop = RunService.Stepped:Connect(function()
								if not Held then
									KeybindSettings.Callback(false) -- maybe pcall this
									Loop:Disconnect()
								else
									KeybindSettings.Callback(true) -- maybe pcall this
								end
							end)
						end
					end
				end
			end)
			table.insert(keybindConnections, connection)

			Keybind.KeybindFrame.KeybindBox:GetPropertyChangedSignal("Text"):Connect(function()
				TweenService:Create(Keybind.KeybindFrame, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Size = UDim2.new(0, Keybind.KeybindFrame.KeybindBox.TextBounds.X + 24, 0, 30)}):Play()
			end)

			function KeybindSettings:Set(NewKeybind)
				Keybind.KeybindFrame.KeybindBox.Text = tostring(NewKeybind)
				KeybindSettings.CurrentKeybind = tostring(NewKeybind)
				Keybind.KeybindFrame.KeybindBox:ReleaseFocus()
				if not KeybindSettings.Ext then
					SaveConfiguration()
				end

				if KeybindSettings.CallOnChange then
					KeybindSettings.Callback(tostring(NewKeybind))
				end
			end

			if Settings.ConfigurationSaving then
				if Settings.ConfigurationSaving.Enabled and KeybindSettings.Flag then
					RayfieldLibrary.Flags[KeybindSettings.Flag] = KeybindSettings
				end
			end

			Rayfield.Main:GetPropertyChangedSignal('BackgroundColor3'):Connect(function()
				Keybind.KeybindFrame.BackgroundColor3 = SelectedTheme.InputBackground
				Keybind.KeybindFrame.UIStroke.Color = SelectedTheme.InputStroke
			end)

			return KeybindSettings
		end

		-- Toggle
		function Tab:CreateToggle(ToggleSettings)
			local ToggleValue = {}
			local siaHandle = siaElement("toggle", ToggleSettings.Name, siaTab)
			siaSetState(siaHandle, if ToggleSettings.CurrentValue == true then 1 else 0)

			local Toggle = Elements.Template.Toggle:Clone()
			Toggle.Name = ToggleSettings.Name
			Toggle.Title.Text = ToggleSettings.Name
			Toggle.Visible = true
			Toggle.Parent = TabPage

			Toggle.BackgroundTransparency = 1
			Toggle.UIStroke.Transparency = 1
			Toggle.Title.TextTransparency = 1
			Toggle.Switch.BackgroundColor3 = SelectedTheme.ToggleBackground

			if SelectedTheme ~= RayfieldLibrary.Theme.Default then
				Toggle.Switch.Shadow.Visible = false
			end

			TweenService:Create(Toggle, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
			TweenService:Create(Toggle.UIStroke, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
			TweenService:Create(Toggle.Title, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()	

			if ToggleSettings.CurrentValue == true then
				Toggle.Switch.Indicator.Position = UDim2.new(1, -20, 0.5, 0)
				Toggle.Switch.Indicator.UIStroke.Color = SelectedTheme.ToggleEnabledStroke
				Toggle.Switch.Indicator.BackgroundColor3 = SelectedTheme.ToggleEnabled
				Toggle.Switch.UIStroke.Color = SelectedTheme.ToggleEnabledOuterStroke
			else
				Toggle.Switch.Indicator.Position = UDim2.new(1, -40, 0.5, 0)
				Toggle.Switch.Indicator.UIStroke.Color = SelectedTheme.ToggleDisabledStroke
				Toggle.Switch.Indicator.BackgroundColor3 = SelectedTheme.ToggleDisabled
				Toggle.Switch.UIStroke.Color = SelectedTheme.ToggleDisabledOuterStroke
			end

			Toggle.MouseEnter:Connect(function()
				TweenService:Create(Toggle, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackgroundHover}):Play()
			end)

			Toggle.MouseLeave:Connect(function()
				TweenService:Create(Toggle, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
			end)

			Toggle.Interact.MouseButton1Click:Connect(function()
				if ToggleSettings.CurrentValue == true then
					ToggleSettings.CurrentValue = false
					TweenService:Create(Toggle, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackgroundHover}):Play()
					TweenService:Create(Toggle.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
					TweenService:Create(Toggle.Switch.Indicator, TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2.new(1, -40, 0.5, 0)}):Play()
					TweenService:Create(Toggle.Switch.Indicator.UIStroke, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Color = SelectedTheme.ToggleDisabledStroke}):Play()
					TweenService:Create(Toggle.Switch.Indicator, TweenInfo.new(0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {BackgroundColor3 = SelectedTheme.ToggleDisabled}):Play()
					TweenService:Create(Toggle.Switch.UIStroke, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Color = SelectedTheme.ToggleDisabledOuterStroke}):Play()
					TweenService:Create(Toggle, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
					TweenService:Create(Toggle.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()	
				else
					ToggleSettings.CurrentValue = true
					TweenService:Create(Toggle, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackgroundHover}):Play()
					TweenService:Create(Toggle.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
					TweenService:Create(Toggle.Switch.Indicator, TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2.new(1, -20, 0.5, 0)}):Play()
					TweenService:Create(Toggle.Switch.Indicator.UIStroke, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Color = SelectedTheme.ToggleEnabledStroke}):Play()
					TweenService:Create(Toggle.Switch.Indicator, TweenInfo.new(0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {BackgroundColor3 = SelectedTheme.ToggleEnabled}):Play()
					TweenService:Create(Toggle.Switch.UIStroke, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Color = SelectedTheme.ToggleEnabledOuterStroke}):Play()
					TweenService:Create(Toggle, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
					TweenService:Create(Toggle.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()		
				end

				siaUsed(siaHandle, if ToggleSettings.CurrentValue then "on" else "off", if ToggleSettings.CurrentValue then 1 else 0)
				local Success, Response = pcall(function()
					if debugX then warn('Running toggle \''..ToggleSettings.Name..'\' (Interact)') end

					ToggleSettings.Callback(ToggleSettings.CurrentValue)
				end)

				if not Success then
					siaError(siaHandle)
					TweenService:Create(Toggle, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = Color3.fromRGB(85, 0, 0)}):Play()
					TweenService:Create(Toggle.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
					Toggle.Title.Text = "Callback Error"
					print("Rayfield | "..ToggleSettings.Name.." Callback Error " ..tostring(Response))
					warn('Check docs.sirius.menu for help with Rayfield specific development.')
					task.wait(0.5)
					Toggle.Title.Text = ToggleSettings.Name
					TweenService:Create(Toggle, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
					TweenService:Create(Toggle.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
				end

				if not ToggleSettings.Ext then
					SaveConfiguration()
				end
			end)

			function ToggleSettings:Set(NewToggleValue)
				if NewToggleValue == true then
					ToggleSettings.CurrentValue = true
					TweenService:Create(Toggle, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackgroundHover}):Play()
					TweenService:Create(Toggle.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
					TweenService:Create(Toggle.Switch.Indicator, TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2.new(1, -20, 0.5, 0)}):Play()
					TweenService:Create(Toggle.Switch.Indicator, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(0,12,0,12)}):Play()
					TweenService:Create(Toggle.Switch.Indicator.UIStroke, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Color = SelectedTheme.ToggleEnabledStroke}):Play()
					TweenService:Create(Toggle.Switch.Indicator, TweenInfo.new(0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {BackgroundColor3 = SelectedTheme.ToggleEnabled}):Play()
					TweenService:Create(Toggle.Switch.UIStroke, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Color = SelectedTheme.ToggleEnabledOuterStroke}):Play()
					TweenService:Create(Toggle.Switch.Indicator, TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(0,17,0,17)}):Play()	
					TweenService:Create(Toggle, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
					TweenService:Create(Toggle.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()	
				else
					ToggleSettings.CurrentValue = false
					TweenService:Create(Toggle, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackgroundHover}):Play()
					TweenService:Create(Toggle.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
					TweenService:Create(Toggle.Switch.Indicator, TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2.new(1, -40, 0.5, 0)}):Play()
					TweenService:Create(Toggle.Switch.Indicator, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(0,12,0,12)}):Play()
					TweenService:Create(Toggle.Switch.Indicator.UIStroke, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Color = SelectedTheme.ToggleDisabledStroke}):Play()
					TweenService:Create(Toggle.Switch.Indicator, TweenInfo.new(0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {BackgroundColor3 = SelectedTheme.ToggleDisabled}):Play()
					TweenService:Create(Toggle.Switch.UIStroke, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Color = SelectedTheme.ToggleDisabledOuterStroke}):Play()
					TweenService:Create(Toggle.Switch.Indicator, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(0,17,0,17)}):Play()
					TweenService:Create(Toggle, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
					TweenService:Create(Toggle.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()	
				end

				siaSetState(siaHandle, if ToggleSettings.CurrentValue then 1 else 0)
				local Success, Response = pcall(function()
					if debugX then warn('Running toggle \''..ToggleSettings.Name..'\' (:Set)') end

					ToggleSettings.Callback(ToggleSettings.CurrentValue)
				end)

				if not Success then
					siaError(siaHandle)
					TweenService:Create(Toggle, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = Color3.fromRGB(85, 0, 0)}):Play()
					TweenService:Create(Toggle.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
					Toggle.Title.Text = "Callback Error"
					print("Rayfield | "..ToggleSettings.Name.." Callback Error " ..tostring(Response))
					warn('Check docs.sirius.menu for help with Rayfield specific development.')
					task.wait(0.5)
					Toggle.Title.Text = ToggleSettings.Name
					TweenService:Create(Toggle, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
					TweenService:Create(Toggle.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
				end

				if not ToggleSettings.Ext then
					SaveConfiguration()
				end
			end

			if not ToggleSettings.Ext then
				if Settings.ConfigurationSaving then
					if Settings.ConfigurationSaving.Enabled and ToggleSettings.Flag then
						RayfieldLibrary.Flags[ToggleSettings.Flag] = ToggleSettings
					end
				end
			end


			Rayfield.Main:GetPropertyChangedSignal('BackgroundColor3'):Connect(function()
				Toggle.Switch.BackgroundColor3 = SelectedTheme.ToggleBackground

				if SelectedTheme ~= RayfieldLibrary.Theme.Default then
					Toggle.Switch.Shadow.Visible = false
				end

				task.wait()

				if not ToggleSettings.CurrentValue then
					Toggle.Switch.Indicator.UIStroke.Color = SelectedTheme.ToggleDisabledStroke
					Toggle.Switch.Indicator.BackgroundColor3 = SelectedTheme.ToggleDisabled
					Toggle.Switch.UIStroke.Color = SelectedTheme.ToggleDisabledOuterStroke
				else
					Toggle.Switch.Indicator.UIStroke.Color = SelectedTheme.ToggleEnabledStroke
					Toggle.Switch.Indicator.BackgroundColor3 = SelectedTheme.ToggleEnabled
					Toggle.Switch.UIStroke.Color = SelectedTheme.ToggleEnabledOuterStroke
				end
			end)

			return ToggleSettings
		end

		-- Slider
		function Tab:CreateSlider(SliderSettings)
			local SLDragging = false
			local siaHandle = siaElement("slider", SliderSettings.Name, siaTab)
			-- where a value sits in the slider's range, 0..1
			local function siaPosition(value: number): number
				local span = SliderSettings.Range[2] - SliderSettings.Range[1]
				return if span > 0 then (value - SliderSettings.Range[1]) / span else 0
			end
			siaSetState(siaHandle, siaPosition(SliderSettings.CurrentValue))
			local Slider = Elements.Template.Slider:Clone()
			Slider.Name = SliderSettings.Name
			Slider.Title.Text = SliderSettings.Name
			Slider.Visible = true
			Slider.Parent = TabPage

			Slider.BackgroundTransparency = 1
			Slider.UIStroke.Transparency = 1
			Slider.Title.TextTransparency = 1

			if SelectedTheme ~= RayfieldLibrary.Theme.Default then
				Slider.Main.Shadow.Visible = false
			end

			Slider.Main.BackgroundColor3 = SelectedTheme.SliderBackground
			Slider.Main.UIStroke.Color = SelectedTheme.SliderStroke
			Slider.Main.Progress.UIStroke.Color = SelectedTheme.SliderStroke
			Slider.Main.Progress.BackgroundColor3 = SelectedTheme.SliderProgress

			TweenService:Create(Slider, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
			TweenService:Create(Slider.UIStroke, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
			TweenService:Create(Slider.Title, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()	

			Slider.Main.Progress.Size =	UDim2.new(0, Slider.Main.AbsoluteSize.X * ((SliderSettings.CurrentValue - SliderSettings.Range[1]) / (SliderSettings.Range[2] - SliderSettings.Range[1])) > 5 and Slider.Main.AbsoluteSize.X * ((SliderSettings.CurrentValue - SliderSettings.Range[1]) / (SliderSettings.Range[2] - SliderSettings.Range[1])) or 5, 1, 0)

			if not SliderSettings.Suffix then
				Slider.Main.Information.Text = tostring(SliderSettings.CurrentValue)
			else
				Slider.Main.Information.Text = tostring(SliderSettings.CurrentValue) .. " " .. SliderSettings.Suffix
			end

			Slider.MouseEnter:Connect(function()
				TweenService:Create(Slider, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackgroundHover}):Play()
			end)

			Slider.MouseLeave:Connect(function()
				TweenService:Create(Slider, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
			end)

			Slider.Main.Interact.InputBegan:Connect(function(Input)
				if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then 
					TweenService:Create(Slider.Main.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
					TweenService:Create(Slider.Main.Progress.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
					SLDragging = true 
				end 
			end)

			Slider.Main.Interact.InputEnded:Connect(function(Input) 
				if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then 
					if SLDragging then siaUsed(siaHandle, "set", siaPosition(SliderSettings.CurrentValue)) end
					TweenService:Create(Slider.Main.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 0.4}):Play()
					TweenService:Create(Slider.Main.Progress.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 0.3}):Play()
					SLDragging = false 
				end 
			end)

			Slider.Main.Interact.MouseButton1Down:Connect(function(X)
				local Current = Slider.Main.Progress.AbsolutePosition.X + Slider.Main.Progress.AbsoluteSize.X
				local Start = Current
				local Location = X
				local Loop; Loop = RunService.Stepped:Connect(function()
					if SLDragging then
						Location = UserInputService:GetMouseLocation().X
						Current = Current + 0.025 * (Location - Start)

						if Location < Slider.Main.AbsolutePosition.X then
							Location = Slider.Main.AbsolutePosition.X
						elseif Location > Slider.Main.AbsolutePosition.X + Slider.Main.AbsoluteSize.X then
							Location = Slider.Main.AbsolutePosition.X + Slider.Main.AbsoluteSize.X
						end

						if Current < Slider.Main.AbsolutePosition.X + 5 then
							Current = Slider.Main.AbsolutePosition.X + 5
						elseif Current > Slider.Main.AbsolutePosition.X + Slider.Main.AbsoluteSize.X then
							Current = Slider.Main.AbsolutePosition.X + Slider.Main.AbsoluteSize.X
						end

						if Current <= Location and (Location - Start) < 0 then
							Start = Location
						elseif Current >= Location and (Location - Start) > 0 then
							Start = Location
						end
						TweenService:Create(Slider.Main.Progress, TweenInfo.new(0.45, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Size = UDim2.new(0, Current - Slider.Main.AbsolutePosition.X, 1, 0)}):Play()
						local NewValue = SliderSettings.Range[1] + (Location - Slider.Main.AbsolutePosition.X) / Slider.Main.AbsoluteSize.X * (SliderSettings.Range[2] - SliderSettings.Range[1])

						NewValue = math.floor(NewValue / SliderSettings.Increment + 0.5) * (SliderSettings.Increment * 10000000) / 10000000
						NewValue = math.clamp(NewValue, SliderSettings.Range[1], SliderSettings.Range[2])

						if not SliderSettings.Suffix then
							Slider.Main.Information.Text = tostring(NewValue)
						else
							Slider.Main.Information.Text = tostring(NewValue) .. " " .. SliderSettings.Suffix
						end

						if SliderSettings.CurrentValue ~= NewValue then
							siaSetState(siaHandle, siaPosition(NewValue))
							local Success, Response = pcall(function()
								SliderSettings.Callback(NewValue)
							end)
							if not Success then
								TweenService:Create(Slider, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = Color3.fromRGB(85, 0, 0)}):Play()
								TweenService:Create(Slider.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
								Slider.Title.Text = "Callback Error"
								siaError(siaHandle)
								print("Rayfield | "..SliderSettings.Name.." Callback Error " ..tostring(Response))
								warn('Check docs.sirius.menu for help with Rayfield specific development.')
								task.wait(0.5)
								Slider.Title.Text = SliderSettings.Name
								TweenService:Create(Slider, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
								TweenService:Create(Slider.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
							end

							SliderSettings.CurrentValue = NewValue
							if not SliderSettings.Ext then
								SaveConfiguration()
							end
						end
					else
						TweenService:Create(Slider.Main.Progress, TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Size = UDim2.new(0, Location - Slider.Main.AbsolutePosition.X > 5 and Location - Slider.Main.AbsolutePosition.X or 5, 1, 0)}):Play()
						Loop:Disconnect()
					end
				end)
			end)

			function SliderSettings:Set(NewVal)
				local NewVal = math.clamp(NewVal, SliderSettings.Range[1], SliderSettings.Range[2])

				TweenService:Create(Slider.Main.Progress, TweenInfo.new(0.45, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Size = UDim2.new(0, Slider.Main.AbsoluteSize.X * ((NewVal - SliderSettings.Range[1]) / (SliderSettings.Range[2] - SliderSettings.Range[1])) > 5 and Slider.Main.AbsoluteSize.X * ((NewVal - SliderSettings.Range[1]) / (SliderSettings.Range[2] - SliderSettings.Range[1])) or 5, 1, 0)}):Play()
				Slider.Main.Information.Text = tostring(NewVal) .. " " .. (SliderSettings.Suffix or "")
				siaSetState(siaHandle, siaPosition(NewVal))

				local Success, Response = pcall(function()
					SliderSettings.Callback(NewVal)
				end)

				if not Success then
					TweenService:Create(Slider, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = Color3.fromRGB(85, 0, 0)}):Play()
					TweenService:Create(Slider.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
					Slider.Title.Text = "Callback Error"
					siaError(siaHandle)
					print("Rayfield | "..SliderSettings.Name.." Callback Error " ..tostring(Response))
					warn('Check docs.sirius.menu for help with Rayfield specific development.')
					task.wait(0.5)
					Slider.Title.Text = SliderSettings.Name
					TweenService:Create(Slider, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.ElementBackground}):Play()
					TweenService:Create(Slider.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()
				end

				SliderSettings.CurrentValue = NewVal
				if not SliderSettings.Ext then
					SaveConfiguration()
				end
			end

			if Settings.ConfigurationSaving then
				if Settings.ConfigurationSaving.Enabled and SliderSettings.Flag then
					RayfieldLibrary.Flags[SliderSettings.Flag] = SliderSettings
				end
			end

			Rayfield.Main:GetPropertyChangedSignal('BackgroundColor3'):Connect(function()
				if SelectedTheme ~= RayfieldLibrary.Theme.Default then
					Slider.Main.Shadow.Visible = false
				end

				Slider.Main.BackgroundColor3 = SelectedTheme.SliderBackground
				Slider.Main.UIStroke.Color = SelectedTheme.SliderStroke
				Slider.Main.Progress.UIStroke.Color = SelectedTheme.SliderStroke
				Slider.Main.Progress.BackgroundColor3 = SelectedTheme.SliderProgress
			end)

			return SliderSettings
		end

		Rayfield.Main:GetPropertyChangedSignal('BackgroundColor3'):Connect(function()
			TabButton.UIStroke.Color = SelectedTheme.TabStroke

			if Elements.UIPageLayout.CurrentPage == TabPage then
				TabButton.BackgroundColor3 = SelectedTheme.TabBackgroundSelected
				TabButton.Image.ImageColor3 = SelectedTheme.SelectedTabTextColor
				TabButton.Title.TextColor3 = SelectedTheme.SelectedTabTextColor
			else
				TabButton.BackgroundColor3 = SelectedTheme.TabBackground
				TabButton.Image.ImageColor3 = SelectedTheme.TabTextColor
				TabButton.Title.TextColor3 = SelectedTheme.TabTextColor
			end
		end)

		return Tab
	end

	Elements.Visible = true


	task.wait(1.1)
	TweenService:Create(Main, TweenInfo.new(0.7, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {Size = UDim2.new(0, 390, 0, 90)}):Play()
	task.wait(0.3)
	TweenService:Create(LoadingFrame.Title, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
	TweenService:Create(LoadingFrame.Subtitle, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
	TweenService:Create(LoadingFrame.Version, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
	task.wait(0.1)
	TweenService:Create(Main, TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Size = useMobileSizing and UDim2.new(0, 500, 0, 275) or UDim2.new(0, 500, 0, 475)}):Play()
	TweenService:Create(Main.Shadow.Image, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {ImageTransparency = 0.6}):Play()

	Topbar.BackgroundTransparency = 1
	Topbar.Divider.Size = UDim2.new(0, 0, 0, 1)
	Topbar.Divider.BackgroundColor3 = SelectedTheme.ElementStroke
	Topbar.CornerRepair.BackgroundTransparency = 1
	Topbar.Title.TextTransparency = 1
	Topbar.Search.ImageTransparency = 1
	if Topbar:FindFirstChild('Settings') then
		Topbar.Settings.ImageTransparency = 1
	end
	Topbar.ChangeSize.ImageTransparency = 1
	Topbar.Hide.ImageTransparency = 1


	task.wait(0.5)
	Topbar.Visible = true
	TweenService:Create(Topbar, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
	TweenService:Create(Topbar.CornerRepair, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()
	task.wait(0.1)
	TweenService:Create(Topbar.Divider, TweenInfo.new(1, Enum.EasingStyle.Exponential), {Size = UDim2.new(1, 0, 0, 1)}):Play()
	TweenService:Create(Topbar.Title, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
	task.wait(0.05)
	TweenService:Create(Topbar.Search, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {ImageTransparency = 0.8}):Play()
	task.wait(0.05)
	if Topbar:FindFirstChild('Settings') then
		TweenService:Create(Topbar.Settings, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {ImageTransparency = 0.8}):Play()
		task.wait(0.05)
	end
	TweenService:Create(Topbar.ChangeSize, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {ImageTransparency = 0.8}):Play()
	task.wait(0.05)
	TweenService:Create(Topbar.Hide, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {ImageTransparency = 0.8}):Play()
	task.wait(0.3)

	if dragBar then
		TweenService:Create(dragBarCosmetic, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0.7}):Play()
	end

	function Window.ModifyTheme(NewTheme)
		local success = pcall(ChangeTheme, NewTheme)
		if not success then
			RayfieldLibrary:Notify({Title = 'Unable to Change Theme', Content = 'We are unable find a theme on file.', Image = 4400704299})
		else
			RayfieldLibrary:Notify({Title = 'Theme Changed', Content = 'Successfully changed theme to '..(typeof(NewTheme) == 'string' and NewTheme or 'Custom Theme')..'.', Image = 4483362748})
		end
	end

	local success, result = pcall(function()
		createSettings(Window)
	end)

	if not success then warn('Rayfield had an issue creating settings.') end

	-- Report after createSettings so loadSettings() has run and usageAnalytics reflects the user's saved preference
	if analyticsAllowed() and loadReporter() then
		local themeName = "Default"
		if Settings.Theme then
			if type(Settings.Theme) == "string" then
				themeName = Settings.Theme
			elseif type(Settings.Theme) == "table" then
				themeName = "Custom"
			end
		end

		local discordInvite = nil
		if Settings.Discord and Settings.Discord.Enabled and Settings.Discord.Invite and Settings.Discord.Invite ~= "" then
			local raw = tostring(Settings.Discord.Invite)
			-- Normalize: strip URL prefixes to extract just the invite code
			discordInvite = (raw:match("discord%.gg/([%w%-]+)") or raw:match("discord%.com/invite/([%w%-]+)") or raw):sub(1, 32)
		end

		local sampleSend = false

		-- Random Sampling Test
		if not Settings.ScriptID and math.random() > 0.4 then
			sampleSend = true
		end

		--if Settings.ScriptID then
			reporter:windowCreated({
				script_name        = Settings.Name or "Unknown",
				script_version     = Release,
				interface_version  = InterfaceBuild,
				theme              = themeName,
				is_mobile          = useMobileSizing and true or false,
				has_key_system     = Settings.KeySystem and true or false,
				discord_invite     = discordInvite,
				config_saving      = (Settings.ConfigurationSaving and Settings.ConfigurationSaving.Enabled) and true or false,
				script_id          = Settings.ScriptID or sampleSend and 'sid_tzfyxawonjx9' or nil,
				verification_token = Settings.VerificationToken,
			})
		--end
	end

	return Window
end

local function setVisibility(visibility: boolean, notify: boolean?)
	if Debounce then return end
	if visibility then
		Hidden = false
		Unhide()
	else
		Hidden = true
		Hide(notify)
	end
end

function RayfieldLibrary:SetVisibility(visibility: boolean)
	setVisibility(visibility, false)
end

function RayfieldLibrary:IsVisible(): boolean
	return not Hidden
end

local hideHotkeyConnection -- Has to be initialized here since the connection is made later in the script
function RayfieldLibrary:Destroy()
	rayfieldDestroyed = true
	siaCall("window", "close")
	-- stops the kick watcher the reporter armed, so nothing is sent for a window that's gone
	if reporter and reporter.disable then
		pcall(reporter.disable, reporter)
	end
	if hideHotkeyConnection then
		hideHotkeyConnection:Disconnect()
	end
	for _, connection in keybindConnections do
		connection:Disconnect()
	end
	Rayfield:Destroy()
end

Topbar.ChangeSize.MouseButton1Click:Connect(function()
	if Debounce then return end
	if Minimised then
		Minimised = false
		Maximise()
	else
		Minimised = true
		Minimise()
	end
end)

Main.Search.Input:GetPropertyChangedSignal('Text'):Connect(function()
	if #Main.Search.Input.Text > 0 then
		if not Elements.UIPageLayout.CurrentPage:FindFirstChild('SearchTitle-fsefsefesfsefesfesfThanks') then 
			local searchTitle = Elements.Template.SectionTitle:Clone()
			searchTitle.Parent = Elements.UIPageLayout.CurrentPage
			searchTitle.Name = 'SearchTitle-fsefsefesfsefesfesfThanks'
			searchTitle.LayoutOrder = -100
			searchTitle.Title.Text = "Results from '"..Elements.UIPageLayout.CurrentPage.Name.."'"
			searchTitle.Visible = true
		end
	else
		local searchTitle = Elements.UIPageLayout.CurrentPage:FindFirstChild('SearchTitle-fsefsefesfsefesfesfThanks')

		if searchTitle then
			searchTitle:Destroy()
		end
	end

	for _, element in ipairs(Elements.UIPageLayout.CurrentPage:GetChildren()) do
		if element.ClassName ~= 'UIListLayout' and element.Name ~= 'Placeholder' and element.Name ~= 'SearchTitle-fsefsefesfsefesfesfThanks' then
			if element.Name == 'SectionTitle' then
				if #Main.Search.Input.Text == 0 then
					element.Visible = true
				else
					element.Visible = false
				end
			else
				if string.lower(element.Name):find(string.lower(Main.Search.Input.Text), 1, true) then
					element.Visible = true
				else
					element.Visible = false
				end
			end
		end
	end
end)

Main.Search.Input.FocusLost:Connect(function(enterPressed)
	if #Main.Search.Input.Text == 0 and searchOpen then
		task.wait(0.12)
		closeSearch()
	end
end)

Topbar.Search.MouseButton1Click:Connect(function()
	task.spawn(function()
		if searchOpen then
			closeSearch()
		else
			openSearch()
		end
	end)
end)

if Topbar:FindFirstChild('Settings') then
	Topbar.Settings.MouseButton1Click:Connect(function()
		task.spawn(function()
			for _, OtherTabButton in ipairs(TabList:GetChildren()) do
				if OtherTabButton.Name ~= "Template" and OtherTabButton.ClassName == "Frame" and OtherTabButton.Name ~= "Placeholder" then
					TweenService:Create(OtherTabButton, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {BackgroundColor3 = SelectedTheme.TabBackground}):Play()
					TweenService:Create(OtherTabButton.Title, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextColor3 = SelectedTheme.TabTextColor}):Play()
					TweenService:Create(OtherTabButton.Image, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {ImageColor3 = SelectedTheme.TabTextColor}):Play()
					TweenService:Create(OtherTabButton, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0.7}):Play()
					TweenService:Create(OtherTabButton.Title, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {TextTransparency = 0.2}):Play()
					TweenService:Create(OtherTabButton.Image, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {ImageTransparency = 0.2}):Play()
					TweenService:Create(OtherTabButton.UIStroke, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {Transparency = 0.5}):Play()
				end
			end

			siaCurrentTab = nil
			Elements.UIPageLayout:JumpTo(Elements['Rayfield Settings'])
		end)
	end)

end


Topbar.Hide.MouseButton1Click:Connect(function()
	setVisibility(Hidden, not useMobileSizing)
end)

hideHotkeyConnection = UserInputService.InputBegan:Connect(function(input, processed)
	if rayfieldDestroyed then return end
	if (input.KeyCode == Enum.KeyCode[getSetting("General", "rayfieldOpen")]) and not processed then
		if Debounce then return end
		if Hidden then
			Hidden = false
			Unhide()
		else
			Hidden = true
			Hide()
		end
	end
end)

if MPrompt then
	MPrompt.Interact.MouseButton1Click:Connect(function()
		if Debounce then return end
		if Hidden then
			Hidden = false
			Unhide()
		end
	end)
end

for _, TopbarButton in ipairs(Topbar:GetChildren()) do
	if TopbarButton.ClassName == "ImageButton" and TopbarButton.Name ~= 'Icon' then
		TopbarButton.MouseEnter:Connect(function()
			TweenService:Create(TopbarButton, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {ImageTransparency = 0}):Play()
		end)

		TopbarButton.MouseLeave:Connect(function()
			TweenService:Create(TopbarButton, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {ImageTransparency = 0.8}):Play()
		end)
	end
end


function RayfieldLibrary:LoadConfiguration()
	local config

	if debugX then
		warn('Loading Configuration')
	end

	if useStudio then
		config = [[{"Toggle1adwawd":true,"ColorPicker1awd":{"B":255,"G":255,"R":255},"Slider1dawd":100,"ColorPicfsefker1":{"B":255,"G":255,"R":255},"Slidefefsr1":80,"dawdawd":"","Input1":"hh","Keybind1":"B","Dropdown1":["Ocean"]}]]
	end

	if CEnabled then
		local notified
		local loaded

		local success, result = pcall(function()
			if useStudio and config then
				loaded = LoadConfiguration(config)
				return
			end

			if isfile then 
				local configPath = ConfigurationFolder .. "/" .. CFileName .. ConfigurationExtension
				if CLegacyFileName and not callSafely(isfile, configPath) then
					local legacyPath = ConfigurationFolder .. "/" .. CLegacyFileName .. ConfigurationExtension
					if callSafely(isfile, legacyPath) then
						configPath = legacyPath
					end
				end
				if callSafely(isfile, configPath) then
					loaded = LoadConfiguration(callSafely(readfile, configPath))
				end
			else
				notified = true
				RayfieldLibrary:Notify({Title = "Rayfield Configurations", Content = "We couldn't enable Configuration Saving as you are not using software with filesystem support.", Image = 4384402990})
			end
		end)

		if success and loaded and not notified then
			RayfieldLibrary:Notify({Title = "Rayfield Configurations", Content = "The configuration file for this script has been loaded from a previous session.", Image = 4384403532})
		elseif not success and not notified then
			warn('Rayfield Configurations Error | '..tostring(result))
			RayfieldLibrary:Notify({Title = "Rayfield Configurations", Content = "We've encountered an issue loading your configuration correctly.\n\nCheck the Developer Console for more information.", Image = 4384402990})
		end
	end

	globalLoaded = true
end



if useStudio then
	-- run w/ studio
	-- Feel free to place your own script here to see how it'd work in Roblox Studio before running it on your execution software.


	--local Window = RayfieldLibrary:CreateWindow({
	--	Name = "Rayfield Example Window",
	--	LoadingTitle = "Rayfield Interface Suite",
	--	Theme = 'Default',
	--	Icon = 0,
	--	LoadingSubtitle = "by Sirius",
	--	ConfigurationSaving = {
	--		Enabled = true,
	--		FolderName = nil, -- Create a custom folder for your hub/game
	--		FileName = "Big Hub52"
	--	},
	--	Discord = {
	--		Enabled = false,
	--		Invite = "noinvitelink", -- The Discord invite code, do not include discord.gg/. E.g. discord.gg/ABCD would be ABCD
	--		RememberJoins = true -- Set this to false to make them join the discord every time they load it up
	--	},
	--	KeySystem = false, -- Set this to true to use our key system
	--	KeySettings = {
	--		Title = "Untitled",
	--		Subtitle = "Key System",
	--		Note = "No method of obtaining the key is provided",
	--		FileName = "Key", -- It is recommended to use something unique as other scripts using Rayfield may overwrite your key file
	--		SaveKey = true, -- The user's key will be saved, but if you change the key, they will be unable to use your script
	--		GrabKeyFromSite = false, -- If this is true, set Key below to the RAW site you would like Rayfield to get the key from
	--		Key = {"Hello"} -- List of keys that will be accepted by the system, can be RAW file links (pastebin, github etc) or simple strings ("hello","key22")
	--	}
	--})

	--local Tab = Window:CreateTab("Tab Example", 'key-round') -- Title, Image
	--local Tab2 = Window:CreateTab("Tab Example 2", 4483362458) -- Title, Image

	--local Section = Tab2:CreateSection("Section")


	--local ColorPicker = Tab2:CreateColorPicker({
	--	Name = "Color Picker",
	--	Color = Color3.fromRGB(255,255,255),
	--	Flag = "ColorPicfsefker1", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
	--	Callback = function(Value)
	--		-- The function that takes place every time the color picker is moved/changed
	--		-- The variable (Value) is a Color3fromRGB value based on which color is selected
	--	end
	--})

	--local Slider = Tab2:CreateSlider({
	--	Name = "Slider Example",
	--	Range = {0, 100},
	--	Increment = 10,
	--	Suffix = "Bananas",
	--	CurrentValue = 40,
	--	Flag = "Slidefefsr1", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
	--	Callback = function(Value)
	--		-- The function that takes place when the slider changes
	--		-- The variable (Value) is a number which correlates to the value the slider is currently at
	--	end,
	--})

	--local Input = Tab2:CreateInput({
	--	Name = "Input Example",
	--	CurrentValue = '',
	--	PlaceholderText = "Input Placeholder",
	--	Flag = 'dawdawd',
	--	RemoveTextAfterFocusLost = false,
	--	Callback = function(Text)
	--		-- The function that takes place when the input is changed
	--		-- The variable (Text) is a string for the value in the text box
	--	end,
	--})


	----RayfieldLibrary:Notify({Title = "Rayfield Interface", Content = "Welcome to Rayfield. These - are the brand new notification design for Rayfield, with custom sizing and Rayfield calculated wait times.", Image = 4483362458})

	--local Section = Tab:CreateSection("Section Example")

	--local Button = Tab:CreateButton({
	--	Name = "Change Theme",
	--	Callback = function()
	--		-- The function that takes place when the button is pressed
	--		Window.ModifyTheme('DarkBlue')
	--	end,
	--})

	--local Toggle = Tab:CreateToggle({
	--	Name = "Toggle Example",
	--	CurrentValue = false,
	--	Flag = "Toggle1adwawd", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
	--	Callback = function(Value)
	--		-- The function that takes place when the toggle is pressed
	--		-- The variable (Value) is a boolean on whether the toggle is true or false
	--	end,
	--})

	--local ColorPicker = Tab:CreateColorPicker({
	--	Name = "Color Picker",
	--	Color = Color3.fromRGB(255,255,255),
	--	Flag = "ColorPicker1awd", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
	--	Callback = function(Value)
	--		-- The function that takes place every time the color picker is moved/changed
	--		-- The variable (Value) is a Color3fromRGB value based on which color is selected
	--	end
	--})

	--local Slider = Tab:CreateSlider({
	--	Name = "Slider Example",
	--	Range = {0, 100},
	--	Increment = 10,
	--	Suffix = "Bananas",
	--	CurrentValue = 40,
	--	Flag = "Slider1dawd", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
	--	Callback = function(Value)
	--		-- The function that takes place when the slider changes
	--		-- The variable (Value) is a number which correlates to the value the slider is currently at
	--	end,
	--})

	--local Input = Tab:CreateInput({
	--	Name = "Input Example",
	--	CurrentValue = "Helo",
	--	PlaceholderText = "Adaptive Input",
	--	RemoveTextAfterFocusLost = false,
	--	Flag = 'Input1',
	--	Callback = function(Text)
	--		-- The function that takes place when the input is changed
	--		-- The variable (Text) is a string for the value in the text box
	--	end,
	--})

	--local thoptions = {}
	--for themename, theme in pairs(RayfieldLibrary.Theme) do
	--	table.insert(thoptions, themename)
	--end

	--local Dropdown = Tab:CreateDropdown({
	--	Name = "Theme",
	--	Options = thoptions,
	--	CurrentOption = {"Default"},
	--	MultipleOptions = false,
	--	Flag = "Dropdown1", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
	--	Callback = function(Options)
	--		--Window.ModifyTheme(Options[1])
	--		-- The function that takes place when the selected option is changed
	--		-- The variable (Options) is a table of strings for the current selected options
	--	end,
	--})


	--Window.ModifyTheme({
	--	TextColor = Color3.fromRGB(50, 55, 60),
	--	Background = Color3.fromRGB(240, 245, 250),
	--	Topbar = Color3.fromRGB(215, 225, 235),
	--	Shadow = Color3.fromRGB(200, 210, 220),

	--	NotificationBackground = Color3.fromRGB(210, 220, 230),
	--	NotificationActionsBackground = Color3.fromRGB(225, 230, 240),

	--	TabBackground = Color3.fromRGB(200, 210, 220),
	--	TabStroke = Color3.fromRGB(180, 190, 200),
	--	TabBackgroundSelected = Color3.fromRGB(175, 185, 200),
	--	TabTextColor = Color3.fromRGB(50, 55, 60),
	--	SelectedTabTextColor = Color3.fromRGB(30, 35, 40),

	--	ElementBackground = Color3.fromRGB(210, 220, 230),
	--	ElementBackgroundHover = Color3.fromRGB(220, 230, 240),
	--	SecondaryElementBackground = Color3.fromRGB(200, 210, 220),
	--	ElementStroke = Color3.fromRGB(190, 200, 210),
	--	SecondaryElementStroke = Color3.fromRGB(180, 190, 200),

	--	SliderBackground = Color3.fromRGB(200, 220, 235),  -- Lighter shade
	--	SliderProgress = Color3.fromRGB(70, 130, 180),
	--	SliderStroke = Color3.fromRGB(150, 180, 220),

	--	ToggleBackground = Color3.fromRGB(210, 220, 230),
	--	ToggleEnabled = Color3.fromRGB(70, 160, 210),
	--	ToggleDisabled = Color3.fromRGB(180, 180, 180),
	--	ToggleEnabledStroke = Color3.fromRGB(60, 150, 200),
	--	ToggleDisabledStroke = Color3.fromRGB(140, 140, 140),
	--	ToggleEnabledOuterStroke = Color3.fromRGB(100, 120, 140),
	--	ToggleDisabledOuterStroke = Color3.fromRGB(120, 120, 130),

	--	DropdownSelected = Color3.fromRGB(220, 230, 240),
	--	DropdownUnselected = Color3.fromRGB(200, 210, 220),

	--	InputBackground = Color3.fromRGB(220, 230, 240),
	--	InputStroke = Color3.fromRGB(180, 190, 200),
	--	PlaceholderColor = Color3.fromRGB(150, 150, 150)
	--})

	--local Keybind = Tab:CreateKeybind({
	--	Name = "Keybind Example",
	--	CurrentKeybind = "Q",
	--	HoldToInteract = false,
	--	Flag = "Keybind1", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
	--	Callback = function(Keybind)
	--		-- The function that takes place when the keybind is pressed
	--		-- The variable (Keybind) is a boolean for whether the keybind is being held or not (HoldToInteract needs to be true)
	--	end,
	--})

	--local Label = Tab:CreateLabel("Label Example")

	--local Label2 = Tab:CreateLabel("Warning", 4483362458, Color3.fromRGB(255, 159, 49),  true)

	--local Paragraph = Tab:CreateParagraph({Title = "Paragraph Example", Content = "Paragraph ExampleParagraph ExampleParagraph ExampleParagraph ExampleParagraph ExampleParagraph ExampleParagraph ExampleParagraph ExampleParagraph ExampleParagraph ExampleParagraph ExampleParagraph ExampleParagraph ExampleParagraph Example"})
end

if CEnabled and Main:FindFirstChild('Notice') then
	Main.Notice.BackgroundTransparency = 1
	Main.Notice.Title.TextTransparency = 1
	Main.Notice.Size = UDim2.new(0, 0, 0, 0)
	Main.Notice.Position = UDim2.new(0.5, 0, 0, -100)
	Main.Notice.Visible = true


	TweenService:Create(Main.Notice, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {Size = UDim2.new(0, 280, 0, 35), Position = UDim2.new(0.5, 0, 0, -50), BackgroundTransparency = 0.5}):Play()
	TweenService:Create(Main.Notice.Title, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 0.1}):Play()
end
-- AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA why :(
--if not useStudio then
--	task.spawn(loadWithTimeout, "https://raw.githubusercontent.com/SiriusSoftwareLtd/Sirius/refs/heads/request/boost.lua")
--end

task.delay(4, function()
	RayfieldLibrary.LoadConfiguration()
	if Main:FindFirstChild('Notice') and Main.Notice.Visible then
		TweenService:Create(Main.Notice, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {Size = UDim2.new(0, 100, 0, 25), Position = UDim2.new(0.5, 0, 0, -100), BackgroundTransparency = 1}):Play()
		TweenService:Create(Main.Notice.Title, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()

		task.wait(0.5)
		Main.Notice.Visible = false
	end
end)

return RayfieldLibrary
end)()


local Window = Rayfield:CreateWindow({
    Name = "AbN",
    LoadingTitle = "AbN",
    LoadingSubtitle = "Rayfield edition",
    ShowText = "Mod Menu",
    Theme = "Default",
    ToggleUIKeybind = "K",
    DisableRayfieldPrompts = true,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "ModMenu",
        FileName = "ModMenuConfig",
    },
    KeySystem = false,
})

local MovementTab = Window:CreateTab("Mods", nil)
local ForestTab = Window:CreateTab("Forest", nil)
local FishingTab = Window:CreateTab("Fishing", nil)
local PlantTab = Window:CreateTab("Plant", nil)
local JumpTab = Window:CreateTab("Jump", nil)
local SettingsTab = Window:CreateTab("Settings", nil)

-- ---------- Movement ----------
MovementTab:CreateLabel("— Movement —")
featureToggles.noClip = MovementTab:CreateToggle({
    Name = "NoClip",
    CurrentValue = false,
    Flag = "MM_NoClip",
    Callback = function(value)
        SetNoClip(value)
    end,
})

featureToggles.infJump = MovementTab:CreateToggle({
    Name = "Infinite Jump",
    CurrentValue = false,
    Flag = "MM_InfJump",
    Callback = function(value)
        toggles.infiniteJump = value
    end,
})

featureToggles.speedBoost = MovementTab:CreateToggle({
    Name = "Speed Boost",
    CurrentValue = false,
    Flag = "MM_SpeedBoost",
    Callback = function(value)
        toggles.speedBoost = value
        resetWalkSpeed()
    end,
})

MovementTab:CreateSlider({
    Name = "Walk Speed",
    Range = { 10, 500 },
    Increment = 5,
    Suffix = " studs",
    CurrentValue = speedValueWalk,
    Flag = "MM_WalkSpeed",
    Callback = function(value)
        speedValueWalk = value
        persistSetting("WalkSpeed", value)
        if toggles.speedBoost then
            local humanoid = GetHumanoid(GetCharacter())
            if humanoid then
                humanoid.WalkSpeed = value
            end
        end
    end,
})

featureToggles.speedBypass = MovementTab:CreateToggle({
    Name = "Speed Bypass (Physics)",
    CurrentValue = false,
    Flag = "MM_SpeedBypass",
    Callback = function(value)
        setSpeedBypass(value)
    end,
})

MovementTab:CreateSlider({
    Name = "Physics Speed",
    Range = { 10, 500 },
    Increment = 5,
    Suffix = " studs",
    CurrentValue = Config.Movement.PhysicsSpeed,
    Flag = "MM_PhysicsSpeed",
    Callback = function(value)
        Config.Movement.PhysicsSpeed = value
        persistSetting("PhysicsSpeed", value)
    end,
})

MovementTab:CreateLabel("— Visuals —")
featureToggles.playerESP = MovementTab:CreateToggle({
    Name = "Player ESP",
    CurrentValue = false,
    Flag = "MM_PlayerESP",
    Callback = function(value)
        setPlayerESP(value)
    end,
})


featureToggles.hitbox = MovementTab:CreateToggle({
    Name = "Hitbox Expansion",
    CurrentValue = false,
    Flag = "MM_Hitbox",
    Callback = function(value)
        setHitbox(value)
    end,
})

MovementTab:CreateLabel("— Combat —")
featureToggles.aimbot = MovementTab:CreateToggle({
    Name = "BAT AIMBOT",
    CurrentValue = false,
    Flag = "MM_Aimbot",
    Callback = function(value)
        aimbotFloatVisible = value
        setAimbotEnabled(value)
    end,
})
local targetDropdown
local function buildTargetOptions(excludeName)
    local options = { "[Closest Player]" }
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player and p.Name ~= excludeName then
            options[#options + 1] = p.Name
        end
    end
    return options
end
local function refreshTargetDropdown(excludeName)
    if not targetDropdown then return end
    local options = buildTargetOptions(excludeName)
    pcall(function()
        if type(targetDropdown.Refresh) == "function" then
            targetDropdown:Refresh(options)
        else
            targetDropdown:Set(options)
        end
    end)
    pcall(function() targetDropdown:Set({ State.currentTarget }) end)
end

targetDropdown = MovementTab:CreateDropdown({
    Name = "Aimbot Target",
    Options = buildTargetOptions(),
    CurrentOption = { "[Closest Player]" },
    MultipleOptions = false,
    Callback = function(options)
        local name = (options and options[1]) or "[Closest Player]"
        State.currentTarget = name
        aimbot.target = nil
        print("[ModMenu] Aimbot target: " .. name)
    end,
})

-- the roster list follows joins/leaves (connections live in
-- State.connections, so only the re-execute teardown removes them)
State.connections.targetRosterAdded = Players.PlayerAdded:Connect(function()
    refreshTargetDropdown()
end)
State.connections.targetRosterRemoving = Players.PlayerRemoving:Connect(function(leaving)
    if State.currentTarget == leaving.Name then
        State.currentTarget = "[Closest Player]"
        aimbot.target = nil
    end
    refreshTargetDropdown(leaving.Name)
end)


MovementTab:CreateLabel("— Misc —")
featureToggles.forestPrompt = MovementTab:CreateToggle({
    Name = "PROMPT (instant proximity)",
    CurrentValue = false,
    Callback = function(value)
        promptOn = value
        setPrompts(value)
    end,
})

-- ---------- Settings ----------
SettingsTab:CreateDropdown({
    Name = "UI Theme",
    Options = { "Default", "AmberGlow", "Amethyst", "Bloom", "DarkBlue", "Green", "Light", "Ocean", "Serenity" },
    CurrentOption = { "Default" },
    MultipleOptions = false,
    Callback = function(options)
        local name = options and options[1]
        if name then
            pcall(function() Window.ModifyTheme(name) end)
        end
    end,
})

featureToggles.antiAFK = SettingsTab:CreateToggle({
    Name = "Anti-AFK System",
    CurrentValue = false,
    Flag = "MM_AntiAFK",
    Callback = function(value)
        toggles.antiAFK = value
    end,
})


SettingsTab:CreateButton({
    Name = "🛑 Stop Everything (Cleanup)",
    Callback = function()
        stopAllFeatures()
        print("[ModMenu] All features stopped - menu still live, toggles work")
    end,
})

-- ---------- Forest (zone farm v1.21) ----------
local forestStatusLabel = ForestTab:CreateLabel("Zone: GreenFields | chopped: 0 | grabbed: 0")
local forestDetailLabel = ForestTab:CreateLabel("Tree: -")

-- The zone-farm logic's setStatus/setDetail forward declarations
-- (no-ops until now) now write to the Forest tab's labels.
setStatus = function(text)
    pcall(function() forestStatusLabel:Set(text) end)
end
setDetail = function(text)
    pcall(function() forestDetailLabel:Set(text) end)
end

local forestZoneBtn = ForestTab:CreateButton({
    Name = "ZONE: GreenFields",
    Callback = function()
        zoneIndex = zoneIndex % #ZONES + 1
        pcall(function() forestZoneBtn:Set("ZONE: " .. currentZone()) end)
        setStatus("Zone: " .. currentZone() .. " | chopped: " .. choppedCount .. " | grabbed: " .. grabCount)
        log("Zone set to " .. currentZone() .. ".")
    end,
})

featureToggles.forestFarm = ForestTab:CreateToggle({
    Name = "AUTO FARM",
    CurrentValue = false,
    Callback = function(value)
        farmOn = value
        farmGen = farmGen + 1
        if farmOn then
            task.spawn(farmLoop, farmGen)
        else
            log("AUTO FARM off.")
        end
    end,
})

featureToggles.forestSwing = ForestTab:CreateToggle({
    Name = "AUTO SWING",
    CurrentValue = false,
    Callback = function(value)
        swingOn = value
        swingGen = swingGen + 1
        if swingOn then
            task.spawn(swingLoop, swingGen)
        end
    end,
})

featureToggles.forestAura = ForestTab:CreateToggle({
    Name = "AURA",
    CurrentValue = false,
    Callback = function(value)
        auraOn = value
        auraGen = auraGen + 1
        if auraOn then
            task.spawn(auraLoop, auraGen)
        end
    end,
})





-- ---------- Fishing (Gone Fishing v4.33) ----------
-- Daniel asked for the Gone Fishing script as a Fishing
-- tab in this menu (Nov 16). This is the v4.33 core
-- verbatim (AUTO FISH cast/catch/repeat where you stand,
-- Overhand 110, no 12s cutoff, FULL BRIGHT = game's clear
-- preset + sunny skybox, HIDE BOAT GUI keeps View + Start,
-- NOCLIP) with the standalone plain-GUI replaced by 4
-- Rayfield toggles below. The boat helpers (spawn/drive/
-- Spot-Lock) are PARKED in v4.33 and never called by AUTO
-- FISH - they are copied as-is, unwired. Lure detection
-- is EquippedLure -> LureCast -> scan (v4.32); the fight
-- loop safety excludes "lure" (v4.33); the lure re-logs
-- on every cast (v4.33).
--============================================================================
-- PLANT TAB (sled farm + shop auto-buy, from plant-v1.4.lua)
--============================================================================

local function initPlantSled(tab)
-- sled-farm v1.11
-- v1.15: ROTATION — the farm hits the top 3 nodes round-robin
-- (one fire per visit, re-firing a node only after its 0.4s gap) instead
-- of sitting on one Ruby until it pops. The server accepts one hit per
-- node every 0.35s, so the dead time between Ruby hits now goes to a
-- Diamond/Gold. Ruby is still hit whenever its gap has expired.
-- v1.16: PORTAL WALK DELAY — the walk starts 2s AFTER the portal is
-- ready (Daniel's call). The old left > 5 gate walked at ~4s left and
-- arrived before it opened; the early Enter was rejected and the farm
-- stalled. The gate is now left > 0 (sleep while any countdown
-- remains), and once an Enter has been attempted the countdown is
-- never slept on again (a countdown after opening is for the NEXT
-- opening — sleeping on it stranded the farm outside).
-- Auto node farm for the garden game's winter sled event
-- (v1.11 walks to the portal instead of teleporting there — Daniel:
-- "Walk to this spot" + "Do not teleport". The farm walks to
-- workspace.Map.XmasPortalMesh.PortalCenter on foot (MoveTo, re-issued
-- every 4s) and fires Enter once it arrives. If the walk times out it
-- fires Enter from wherever it got to and logs it. Keeps the v1.10
-- exact portal path and the v1.8 WEAK fix.)
-- (PlaceId 74641726785011). Teleports between live nodes and fires the
-- game's own Hit call. Read-only except for firing the proven Hit remote
-- and the proven portal Enter call.
--
-- v1.6 PORTAL AUTO-ENTER (Daniel pasted the entry call):
--   game:GetService("ReplicatedStorage").Remotes.XmasWorld:FireServer("Enter")
-- Turn AUTO FARM on anywhere — in the garden or in the world — and the
-- farm enters the Xmas world by itself when the portal opens, farms
-- until the world closes, then waits and re-enters at the next opening.
-- It reads the game's own "Portal opens in MM:SS" countdown and only
-- fires Enter when the portal should be open (or no countdown is
-- found), so it does not spam the call while the portal is closed.
-- After 10 failed Enters with the portal believed open it logs a loud
-- warning (the server may want you standing at the portal — walk
-- through by hand once and tell me) and slows retries to 60s.
-- Unproven: whether Enter works from anywhere, or only standing at the
-- portal — the first AFK run will show it (look for "Portal: in the
-- Xmas world!"). Also new: ANTI-AFK toggle (Idled + VirtualUser
-- right-click, the car-game pattern) so an AFK session survives the
-- 20-minute idle kick.
-- (v1.5: instant hits, fires every frame till the node pops. v1.4:
-- rapid fire at the 0.35s gap. v1.3: gsub/insert crash fix. v1.2: sub-1
-- Power falls back to Snow/Gold. v1.1: reads live Power, farms whatever
-- it can break — needs Snow 1 / Gold 1.4 / Diamond 2.9 / Ruby 5.9, best
-- value per hit first, weak-kind net.)
-- Power comes from the sled model's Power attribute when mounted,
-- else estimated from the SnowUpgPower level (1 + 0.3 x level — the
-- fit for 2.8 at level 6, unverified). Node needs (xm3): Snow 1,
-- Gold 1.4, Diamond 2.9, Ruby 5.9. Targets are picked by value per
-- hit (Ruby > Diamond > Gold > Snow), nearest within that value.
-- Safety net: if the server answers a hit with Hp unchanged twice
-- in a row on one kind, that kind is marked weak and skipped until
-- the live Power reading rises above its need.
--
-- VERIFIED (Daniel, Nov 26, 2026): teleported hits ARE accepted by
-- the server — v1.0 worked. PROVEN (Cobalt session 1795741831):
--   SnowBalls:FireServer("Hit", nodeId, speedRatio)
--   Spawn pushes carry live nodes: {radius, yaw, id, kind, scale, pos}
--   "Hp" (id, hpLeft) / "Pop" (id, payout) / "Remove" (id) replies.
--   Snow hp 1 (1 shot), Gold hp 5 (2 shots), Diamond hp 12, Ruby hp 40.
--
-- HOW TO RUN: turn AUTO FARM on anywhere. It enters the Xmas world
-- by itself when the portal opens, farms, and re-enters at the next
-- opening. ANTI-AFK on if you walk away.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local VERSION = "v1.16"
local LOG_OUT = "sled-farm-log.txt"
local HIT_RATIO = 0.99 -- his real hits run ~0.99 (FULL damage at 0.92)
-- Fire pace (v1.15): one fire per node per visit, one frame yield
-- between fires (a zero-wait loop would freeze the game). A node is only
-- re-fired after NODE_GAP below, so accepted hits are not wasted on
-- the server's 0.35s per-node gap.
local TELEPORT_SETTLE = 0.1 -- seconds after teleport before firing (was 0.25). The new position only needs ~2 network ticks to reach the server; a fire refused for a stale position just costs one server gap (0.35s), so 0.1s is the sweet spot — 0 would refuse the first fire on every node.
local NO_NODE_WAIT = 0.5 -- seconds to wait when no hittable node is live (was 2). Shorter idle keeps the combo (4.5s window) alive between spawns.
local MAX_FIRES_PER_NODE = 40 -- fires with zero answers of ANY kind -> one no-reply strike (was: fires on one node)
local ROTATION_SIZE = 3 -- nodes hit round-robin per pass: Ruby + Diamond + Gold at live Power
local NODE_GAP = 0.4 -- seconds between accepted hits on ONE node (server gap 0.35 + margin); the rotation only re-fires a node after this
local MAX_JACKPOT_FIRES = 40 -- fires per jackpot visit; the jackpot is a damage race, so fire fast and move on
local NO_REPLY_LIMIT = 3 -- whole nodes with zero replies -> stop loudly
local PORTAL_ENTER_WAIT = 5 -- seconds after firing Enter before checking InXmasWorld
local PORTAL_RETRY_WAIT = 10 -- seconds between Enter attempts
local PORTAL_WARN_AFTER = 10 -- failed Enters (portal believed open) before the loud warning
local PORTAL_SLOW_WAIT = 60 -- retry gap after the warning
local PORTAL_READY_WAIT = 2 -- seconds after the portal is ready before starting the walk (Daniel's call, Nov 27)

-- node data (xm3): need = Power required, hp, value in snowballs
local NODE_NEED = {SnowNode = 1, GoldNode = 1.4, DiamondNode = 2.9, RubyNode = 5.9}
local NODE_HP = {SnowNode = 1, GoldNode = 5, DiamondNode = 12, RubyNode = 40}
local NODE_VALUE = {SnowNode = 5, GoldNode = 15, DiamondNode = 50, RubyNode = 500}

-- state, declared BEFORE the GUI section (GUI callbacks read these)
local liveNodes = {} -- [id] = {kind=, pos=, radius=, hp=, maxHp=}
local liveJackpots = {} -- [id] = {id=, pos=, hp=, maxHp=, endsAt=}
local liveGifts = {} -- [id] = {id=, tier=, pos=, landedAt= (os.clock), expiresAt=, fired=, firedAt=}
local currentJackpot = nil
local weakKinds = {} -- [kind] = true when the server said weak twice
local noDamageCount = {} -- [kind] = consecutive no-damage replies
local powerValue = nil -- live Power (number) or nil when unknown
local powerSource = "unknown" -- "sled" | "estimate" | "unknown"
local farmOn = false
local farmThread = nil
local stats = {hits = 0, pops = 0, earned = 0, skipped = 0, jackpots = 0, gifts = 0}
local currentTarget = "none"
local pendingNodeId = nil
local pendingReply = nil -- {kind="Hp"/"Pop", hp=, id=} set by the push hook
local lastFireAt = {} -- [nodeId] = os.clock() of the last Hit fired at it
local firesSinceReply = 0 -- fires since the last Hp/Pop answer of any kind
local noReplyStreak = 0
local RESTART_DELAY = 3 -- seconds between a safety stop and the automatic retry (Daniel: 3s, Nov 27)
local restartArmed = false -- true while a retry is scheduled after a safety stop
local restartAt = 0 -- os.clock() time of the next retry
local statusLabel = nil
local targetLabel = nil
local statsLabel = nil
local powerLabel = nil
local portalLabel = nil
local farmToggle = nil -- Rayfield toggle handle (Plant tab)
local setFarm -- forward-declared: farmLoop (below) calls it, it is defined below
local farmSyncing = false -- true while setFarm is syncing the toggle (stops callback loops)
local portalCountdownLabel = nil -- cached "Portal opens in MM:SS" label

local function setText(label, text)
	pcall(function()
		if label then label:Set(text) end
	end)
end

local function breakingList()
	local open = {}
	for kind, need in pairs(NODE_NEED) do
		if powerValue and powerValue >= need and not weakKinds[kind] then
			-- gsub returns (string, count): parenthesize to keep only the string,
			-- or table.insert reads the count as the position argument and errors
			table.insert(open, (kind:gsub("Node", "")))
		end
	end
	if #open == 0 and not powerValue then
		return "Snow/Gold only (Power unknown)"
	end
	table.sort(open)
	return table.concat(open, " ")
end

local function refreshLabels()
	setText(statusLabel, farmOn and "AUTO FARM ON" or "AUTO FARM OFF")
	setText(targetLabel, "Target: " .. tostring(currentTarget))
	setText(statsLabel, "Hits: " .. tostring(stats.hits)
		.. "  Pops: " .. tostring(stats.pops)
		.. "  Earned: " .. tostring(stats.earned)
		.. "  Skipped: " .. tostring(stats.skipped)
		.. "  Jackpots: " .. tostring(stats.jackpots)
		.. "  Gifts: " .. tostring(stats.gifts))
	local pText
	if powerValue then
		local approx = powerSource == "estimate" and "~" or ""
		-- breakingList is pcall-guarded: a label error must never kill the farm loop
		local ok, blist = pcall(breakingList)
		pText = "Power: " .. approx .. string.format("%.1f", powerValue)
			.. " (" .. powerSource .. ") — breaking: " .. (ok and blist or "?")
	else
		pText = "Power: unknown — breaking: Snow/Gold only"
	end
	setText(powerLabel, pText)
end

local logLines = {}
local function logLine(msg)
	local line = "[" .. os.date("%H:%M:%S") .. "] " .. msg
	table.insert(logLines, line)
	if #logLines > 200 then
		table.remove(logLines, 1)
	end
	print("[sled-farm] " .. msg)
	pcall(function()
		writefile(LOG_OUT, table.concat(logLines, "\n"))
	end)
	pcall(refreshLabels)
end


-- find the SnowBalls + XmasWorld + SnowRush remotes (exact path first, name-scan fallback)
local snowBalls = nil
local xmasWorld = nil
local snowRush = nil
local remotesFolder = ReplicatedStorage:FindFirstChild("Remotes")
if remotesFolder then
	snowBalls = remotesFolder:FindFirstChild("SnowBalls")
	xmasWorld = remotesFolder:FindFirstChild("XmasWorld")
	snowRush = remotesFolder:FindFirstChild("SnowRush")
end
if not snowBalls or not xmasWorld or not snowRush then
	for _, d in ipairs(ReplicatedStorage:GetDescendants()) do
		if d:IsA("RemoteEvent") then
			if not snowBalls and d.Name == "SnowBalls" then
				snowBalls = d
			elseif not xmasWorld and d.Name == "XmasWorld" then
				xmasWorld = d
			elseif not snowRush and d.Name == "SnowRush" then
				snowRush = d
			end
		end
		if snowBalls and xmasWorld and snowRush then break end
	end
end

-- in the Xmas world? (player attribute InXmasWorld)
local function inWorld()
	local v = false
	pcall(function() v = LocalPlayer:GetAttribute("InXmasWorld") == true end)
	return v
end

-- seconds until the portal opens, from the game's own countdown label
-- ("Portal opens in MM:SS"). nil = no countdown found (portal may be
-- open, or the label moved). The label is cached once found.
local function portalSecondsLeft()
	local label = portalCountdownLabel
	local function readLabel(l)
		local ok, t = pcall(function() return l.Text end)
		if not ok or type(t) ~= "string" then return nil end
		local m, s = string.match(t, "Portal opens in (%d+):(%d+)")
		if m and s then
			return tonumber(m) * 60 + tonumber(s)
		end
		return nil
	end
	if label then
		local left = readLabel(label)
		if left ~= nil then return left end
		portalCountdownLabel = nil -- label changed/gone; rescan below
	end
	local pg = LocalPlayer:FindFirstChild("PlayerGui")
	if not pg then return nil end
	for _, d in ipairs(pg:GetDescendants()) do
		if d:IsA("TextLabel") then
			local left = readLabel(d)
			if left ~= nil then
				portalCountdownLabel = d
				return left
			end
		end
	end
	return nil
end

-- portal mode: wait for the portal to open, then fire Enter until
-- InXmasWorld flips true. Returns true once in the world, false if
-- the farm was turned off while waiting.
-- v1.16 (Nov 27): the walk starts 2s AFTER the portal is ready
-- (Daniel's call) — the old left > 5 gate walked at ~4s left,
-- arrived before it opened, and the early Enter was rejected.
-- Once an Enter has been attempted, the countdown is never slept
-- on again: a countdown that reappears after opening is for the
-- NEXT opening, and sleeping on it stranded the farm outside.
-- (forward declarations: portalMode runs before these are defined)
local teleportTo
local findPortalPart
local walkTo

local function portalMode()
	local attempts = 0
	local warned = false
	-- find the entry portal ONCE. The server rejects Enter fired from
	-- anywhere (proven Nov 27: portal OPEN with 9:37 left, two Enters
	-- fired, InXmasWorld never flipped) — so go stand at it first.
	local portalSpot = findPortalPart()
	if portalSpot then
		logLine("Portal part found: " .. portalSpot.name .. " — walking there before Enter")
	else
		logLine("No portal part found — firing Enter from here")
	end
	while farmOn and not inWorld() do
		local left = portalSecondsLeft()
		if attempts == 0 and left and left > 0 then
			-- portal still closed and we have not started entering:
			-- sleep in 5s chunks, stay responsive. (v1.16: the old
			-- gate was left > 5, so the walk started at ~4s left and
			-- arrived before the portal opened; the early Enter was
			-- rejected and the farm stalled. Now we wait until the
			-- countdown is gone / 0, and once an Enter has been
			-- attempted we never sleep on the countdown again.)
			setText(portalLabel, "Portal: opens in " .. tostring(math.floor(left / 60)) .. ":" .. string.format("%02d", left % 60))
			currentTarget = "waiting for the portal..."
			refreshLabels()
			task.wait(5)
		else
			-- Daniel's ask (v1.16): start walking 2s AFTER the portal
			-- is ready, not at 4-5s left. The first attempt waits out
			-- the 2s here; retries walk straight away (already at the
			-- portal, and the retry waits already pace them).
			if attempts == 0 then
				task.wait(PORTAL_READY_WAIT)
				if not farmOn then return false end
				if inWorld() then return true end
			end
			if not xmasWorld then
				setText(portalLabel, "Portal: XmasWorld remote not found — enter by hand")
				logLine("Portal: XmasWorld remote not found — walk through the portal by hand")
				task.wait(10)
			else
				if portalSpot then
					setText(portalLabel, "Portal: walking to the portal...")
					local arrived = walkTo(portalSpot.pos, 60)
					if arrived then
						logLine("Portal: arrived at the portal")
					else
						logLine("Portal: walk timed out — firing Enter from here")
					end
				end
				attempts = attempts + 1
				setText(portalLabel, "Portal: entering... (attempt " .. tostring(attempts) .. ")")
				local ok = pcall(function()
					xmasWorld:FireServer("Enter")
				end)
				if not ok then
					logLine("Portal: Enter fire FAILED")
				else
					logLine("Portal: Enter fired (attempt " .. tostring(attempts) .. ")")
				end
				task.wait(PORTAL_ENTER_WAIT)
				if inWorld() then
					logLine("Portal: in the Xmas world!")
					setText(portalLabel, "Portal: in world")
					return true
				end
				if attempts >= PORTAL_WARN_AFTER and not warned then
					warned = true
					logLine("Portal: " .. tostring(attempts) .. " Enter attempts from the portal and still outside — walk through by hand once and tell me what happened (a prompt? a touch?)")
				end
				task.wait(warned and PORTAL_SLOW_WAIT or PORTAL_RETRY_WAIT)
			end
		end
	end
	return inWorld()
end

-- Power: sled model's Power attribute when mounted (the game's own
-- number — SledFlight.power reads exactly this), else estimated from
-- the SnowUpgPower level. Logs only when the value/source changes.
local function refreshPower()
	local value, source = nil, "unknown"
	local char = LocalPlayer.Character
	if char then
		local sled = char:FindFirstChild("Sled")
		if sled then
			local p = nil
			pcall(function() p = sled:GetAttribute("Power") end)
			if type(p) == "number" then
				value, source = p, "sled"
			end
		end
	end
	if value == nil then
		local lvl = nil
		pcall(function() lvl = LocalPlayer:GetAttribute("SnowUpgPower") end)
		if type(lvl) == "number" then
			value, source = 1 + 0.3 * lvl, "estimate"
		end
	end
	-- A reading below 1 cannot be right for Daniel (proven power ~2.8),
	-- so treat it as unreliable and fall back to Snow/Gold only instead
	-- of targeting nothing at all.
	if value ~= nil and value < 1 then
		value, source = nil, "unknown"
	end
	if value ~= powerValue or source ~= powerSource then
		powerValue = value
		powerSource = source
		if value then
			local approx = source == "estimate" and "~" or ""
			logLine("Power: " .. approx .. string.format("%.1f", value) .. " (" .. source .. ") — breaking: " .. breakingList())
		else
			logLine("Power: unknown — farming Snow/Gold only")
		end
	end
	-- a higher power re-opens kinds the server once called weak. This
	-- runs on EVERY refresh, not only when the value changes — a stable
	-- Power 12.0 never re-opened a falsely-marked SnowNode before, so
	-- the farm sat idle skipping the most common node.
	if value then
		for kind, need in pairs(NODE_NEED) do
			if weakKinds[kind] and value >= need then
				weakKinds[kind] = nil
				noDamageCount[kind] = 0
				logLine(kind .. " re-opened at Power " .. string.format("%.1f", value))
			end
		end
	end
	return powerValue
end

local function hittable(kind)
	if weakKinds[kind] then return false end
	local need = NODE_NEED[kind]
	if not need then return false end
	if powerValue then
		return powerValue >= need
	end
	-- Power unknown: only the proven Snow/Gold set
	return kind == "SnowNode" or kind == "GoldNode"
end

-- value per hit at current power (damage per hit ~= power at ratio 0.99)
local function valuePerHit(kind)
	local hp = NODE_HP[kind] or 1
	local value = NODE_VALUE[kind] or 0
	if powerValue and powerValue > 0 then
		local dmg = powerValue * 0.9945
		local hits = math.max(1, math.ceil(hp / dmg))
		return value / hits
	end
	-- Power unknown: Gold beats Snow per hit (7.5 vs 5)
	return kind == "GoldNode" and 7.5 or 5
end

local function getHRP()
	local char = LocalPlayer.Character
	if not char then return nil end
	return char:FindFirstChild("HumanoidRootPart")
end

teleportTo = function(pos)
	local hrp = getHRP()
	if not hrp then return false end
	local ok = pcall(function()
		hrp.CFrame = CFrame.new(pos + Vector3.new(0, 5, 0))
	end)
	return ok
end

-- find the entry portal: Daniel's exact path first —
-- workspace.Map.XmasPortalMesh.PortalCenter — then the name scan
-- as a fallback (nearest to the player, so the garden's entry portal
-- wins over the world's exit).
findPortalPart = function()
	local center = nil
	pcall(function()
		local map = Workspace:FindFirstChild("Map")
		if map then
			local mesh = map:FindFirstChild("XmasPortalMesh")
			if mesh then center = mesh:FindFirstChild("PortalCenter") end
		end
	end)
	if center then
		local pos = nil
		if center:IsA("BasePart") then
			pos = center.Position
		else
			local ok, piv = pcall(function() return center:GetPivot() end)
			if ok and piv then pos = piv.Position end
		end
		if pos then
			return {name = "XmasPortalMesh.PortalCenter", pos = pos}
		end
	end
	local hrp = getHRP()
	local best = nil
	local bestDist = math.huge
	for _, d in ipairs(Workspace:GetDescendants()) do
		if d:IsA("BasePart") or d:IsA("Model") then
			if string.find(string.lower(d.Name), "portal") then
				local pos = nil
				if d:IsA("BasePart") then
					pos = d.Position
				else
					local ok, piv = pcall(function() return d:GetPivot() end)
					if ok and piv then pos = piv.Position end
				end
				if pos then
					local dist = hrp and (hrp.Position - pos).Magnitude or 0
					if dist < bestDist then
						bestDist = dist
						best = {name = d.Name, pos = pos}
					end
				end
			end
		end
	end
	return best
end

-- walk to a spot on foot (MoveTo, re-issued every 4s — it times out
-- after 8s). Returns true once within 8 studs, false on timeout.
walkTo = function(pos, timeout)
	local char = LocalPlayer.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local hrp = getHRP()
	if not hum or not hrp then return false end
	local t0 = os.clock()
	local lastIssue = 0
	while farmOn and (os.clock() - t0) < (timeout or 60) do
		local here = getHRP()
		if not here then return false end
		if (here.Position - pos).Magnitude <= 8 then return true end
		if os.clock() - lastIssue >= 4 then
			lastIssue = os.clock()
			pcall(function() hum:MoveTo(pos) end)
		end
		task.wait(0.25)
	end
	local here = getHRP()
	return here and (here.Position - pos).Magnitude <= 8 or false
end

local function distTo(pos)
	local hrp = getHRP()
	if not hrp then return math.huge end
	return (hrp.Position - pos).Magnitude
end

-- top ROTATION_SIZE hittable nodes, best value-per-hit first
-- (distance breaks ties). The rotation fires them round-robin
-- instead of sitting on one node until it pops.
local function pickNodes()
	local list = {}
	for id, n in pairs(liveNodes) do
		if hittable(n.kind) then
			table.insert(list, {id = id, kind = n.kind, pos = n.pos, radius = n.radius, v = valuePerHit(n.kind), d = distTo(n.pos)})
		end
	end
	table.sort(list, function(a, b)
		if a.v ~= b.v then return a.v > b.v end
		return a.d < b.d
	end)
	local out = {}
	for i = 1, math.min(ROTATION_SIZE, #list) do
		out[i] = list[i]
	end
	return out
end

-- hook the SnowBalls pushes: Spawn / Hp / Pop / Remove
if snowBalls then
	snowBalls.OnClientEvent:Connect(function(...)
		local args = {...}
		local kind = args[1]
		if kind == "Spawn" and type(args[2]) == "table" then
			for _, n in ipairs(args[2]) do
				if type(n) == "table" and n.id and n.pos and n.kind then
					liveNodes[n.id] = {
						kind = n.kind,
						pos = n.pos,
						radius = n.radius or 14,
						hp = NODE_HP[n.kind] or 1,
						maxHp = NODE_HP[n.kind] or 1,
					}
				end
			end
		elseif kind == "Remove" and type(args[2]) == "number" then
			liveNodes[args[2]] = nil
		elseif kind == "Hp" and type(args[2]) == "number" then
			local id, hp = args[2], args[3]
			if liveNodes[id] then liveNodes[id].hp = hp end
			firesSinceReply = 0 -- any answer proves the server hears us
			noReplyStreak = 0
			if pendingNodeId == id then
				pendingReply = {kind = "Hp", hp = hp, id = id}
			end
		elseif kind == "Pop" and type(args[2]) == "number" then
			local id, payout = args[2], args[3] or 0
			liveNodes[id] = nil
			stats.pops = stats.pops + 1
			stats.earned = stats.earned + payout
			firesSinceReply = 0
			noReplyStreak = 0
			if pendingNodeId == id then
				pendingReply = {kind = "Pop", payout = payout, id = id}
			end
			logLine("POP node " .. tostring(id) .. " +" .. tostring(payout) .. " (total " .. tostring(stats.earned) .. ")")
		end
	end)
end

-- hook the SnowRush jackpot pushes: "Jackpot" spawns one, "JackpotHp"
-- tracks its remaining hp, "JackpotEnd" removes it (and names the winner).
if snowRush then
	snowRush.OnClientEvent:Connect(function(...)
		local args = {...}
		local kind = args[1]
		if kind == "Jackpot" then
			local info = nil
			if type(args[2]) == "table" then
				info = args[2]
			elseif type(args[2]) == "number" then
				info = {id = args[2], hp = args[3], maxHp = args[4], pos = args[5], endsAt = args[6]}
			end
			local id = info and (info.id or info.Id)
			local pos = info and (info.pos or info.Position)
			if type(pos) == "table" and pos.x and pos.y and pos.z then
				pos = Vector3.new(pos.x, pos.y, pos.z)
			elseif typeof(pos) == "CFrame" then
				pos = pos.Position
			end
			if id ~= nil and typeof(pos) == "Vector3" then
				liveJackpots[id] = {id = id, pos = pos, hp = info.hp or info.Hp, maxHp = info.maxHp or info.MaxHp, endsAt = info.endsAt or info.EndsAt}
				logLine("JACKPOT up: #" .. tostring(id) .. " hp " .. tostring(info.hp or info.Hp) .. "/" .. tostring(info.maxHp or info.MaxHp))
			else
				-- a Jackpot push that can't be parsed used to fail
				-- silently, so the farm kept farming nodes while a
				-- jackpot was live. Say so loudly instead.
				logLine("JACKPOT push UNPARSED (id=" .. tostring(id) .. " pos=" .. tostring(typeof(pos)) .. ") — jackpot missed, tell me")
			end
		elseif kind == "JackpotHp" and type(args[2]) == "number" then
			local id, hp = args[2], args[3]
			local j = liveJackpots[id]
			if j and type(hp) == "number" then
				j.hp = hp
				if hp <= 0 then liveJackpots[id] = nil end
			end
		elseif kind == "JackpotEnd" and type(args[2]) == "number" then
			local id, winner = args[2], args[4]
			liveJackpots[id] = nil
			if type(winner) == "string" and (winner == LocalPlayer.Name or winner == LocalPlayer.DisplayName) then
				stats.jackpots = stats.jackpots + 1
				logLine("JACKPOT WON! #" .. tostring(id) .. " (total won: " .. tostring(stats.jackpots) .. ")")
				refreshLabels()
			else
				logLine("Jackpot #" .. tostring(id) .. " ended — winner: " .. tostring(winner))
			end
		elseif kind == "Santa" and type(args[2]) == "table" then
			-- Santa event: args[2] = {t0, dur, from, gifts = {{id, tier, at, pos}, ...}}.
			-- at/t0 are server-clock seconds, so land times are kept
			-- relative: landedAt = now + (at - t0) on os.clock().
			local info = args[2]
			local t0 = info.t0 or info.T0
			local gifts = info.gifts or info.Gifts
			if type(t0) == "number" and type(gifts) == "table" then
				local now = os.clock()
				local n = 0
				for _, g in ipairs(gifts) do
					local gid = g.id or g.Id
					local gpos = g.pos or g.Position
					if gid ~= nil and typeof(gpos) == "Vector3" then
						local at = g.at or g.At or t0
						local landedAt = now + ((type(at) == "number" and at - t0) or 0)
						liveGifts[gid] = {id = gid, tier = g.tier or g.Tier or "?", pos = gpos, landedAt = landedAt, expiresAt = landedAt + 50, fired = 0, firedAt = nil}
						n = n + 1
					end
				end
				if n > 0 then
					logLine("SANTA up: " .. tostring(n) .. " gift(s) falling — gifts outrank nodes")
				end
			else
				logLine("SANTA push UNPARSED — gifts missed, tell me")
			end
		elseif kind == "SantaGift" and type(args[3]) == "number" then
			-- ("SantaGift", 1, giftId, userId, payout, tier)
			local gid, uid, payout, tier = args[3], args[4], args[5], args[6]
			local g = liveGifts[gid]
			if g then liveGifts[gid] = nil end
			if uid == LocalPlayer.UserId then
				stats.gifts = stats.gifts + 1
				stats.earned = stats.earned + (type(payout) == "number" and payout or 0)
				logLine("SANTA gift #" .. tostring(gid) .. " claimed (+" .. tostring(payout) .. " " .. tostring(tier) .. ") — total gifts: " .. tostring(stats.gifts))
				refreshLabels()
			elseif g then
				logLine("SANTA gift #" .. tostring(gid) .. " taken by someone else")
			end
		elseif kind == "SantaEnd" then
			liveGifts = {}
		end
	end)
end

local function fireHit(node)
	pendingNodeId = node.id
	pendingReply = nil
	local ok, err = pcall(function()
		snowBalls:FireServer("Hit", node.id, HIT_RATIO)
	end)
	if not ok then
		logLine("Hit fire FAILED node " .. tostring(node.id) .. ": " .. tostring(err))
		pendingNodeId = nil
		return false
	end
	stats.hits = stats.hits + 1
	firesSinceReply = firesSinceReply + 1 -- the safety counts fires with zero answers
	return true
end

-- first live jackpot (soonest-ending wins if several are up)
local function pickJackpot()
	local best = nil
	for _, j in pairs(liveJackpots) do
		if not j.endsAt or j.endsAt >= os.time() then
			if not best or (j.endsAt and (not best.endsAt or j.endsAt < best.endsAt)) then
				best = j
			end
		end
	end
	return best
end

-- hit one jackpot until it ends, runs out of time, or the fire cap.
-- Same pattern as nodes: teleport to it, fire every frame. The
-- jackpot is a damage race against the other players, so fire fast.
local function hitJackpot(j)
	local id = j.id
	currentJackpot = id
	currentTarget = "JACKPOT #" .. tostring(id) .. " (hp " .. tostring(j.hp) .. ")"
	refreshLabels()
	if not teleportTo(j.pos) then
		logLine("JACKPOT #" .. tostring(id) .. ": no character — skipping")
		currentJackpot = nil
		return
	end
	task.wait(TELEPORT_SETTLE)
	local fires = 0
	while farmOn and liveJackpots[id] and fires < MAX_JACKPOT_FIRES do
		if not inWorld() then break end
		local live = liveJackpots[id]
		if not live then break end
		if live.endsAt and type(live.endsAt) == "number" and live.endsAt < os.time() then
			liveJackpots[id] = nil
			break
		end
		pcall(function()
			snowRush:FireServer("JackpotHit", id, HIT_RATIO)
		end)
		fires = fires + 1
		stats.hits = stats.hits + 1
		if fires % 10 == 0 then
			logLine("JACKPOT #" .. tostring(id) .. " hit x" .. tostring(fires) .. " (hp " .. tostring(live.hp) .. ")")
		end
		task.wait()
	end
	currentJackpot = nil
	if liveJackpots[id] then
		logLine("JACKPOT #" .. tostring(id) .. " done here after " .. tostring(fires) .. " hits (still live)")
	else
		logLine("JACKPOT #" .. tostring(id) .. " over after " .. tostring(fires) .. " hits")
	end
	refreshLabels()
end

-- next claimable Santa gift: landed (os.clock >= landedAt), not expired,
-- and either unfired or unconfirmed 3s after a fire (max 3 tries).
-- Soonest-landing first, so the gift closest to expiring goes first.
local function pickGift()
	local best = nil
	local now = os.clock()
	for _, g in pairs(liveGifts) do
		if now >= g.expiresAt then
			liveGifts[g.id] = nil
		elseif now >= g.landedAt and (g.fired or 0) < 3 and (not g.firedAt or (now - g.firedAt) >= 3) then
			if not best or g.landedAt < best.landedAt then
				best = g
			end
		end
	end
	return best
end

-- claim one Santa gift: teleport to where it landed, fire once. The
-- server answers with a ("SantaGift", 1, id, userId, payout, tier)
-- push, which the hook above counts. Same teleport-then-fire pattern
-- as nodes (teleported hits are proven); whether the server accepts a
-- teleported gift claim is the live verdict — watch for the
-- "claimed (+N)" line after the "fired" line.
local function claimGift(g)
	local id = g.id
	currentTarget = "SANTA gift #" .. tostring(id) .. " (" .. tostring(g.tier) .. ")"
	refreshLabels()
	if not teleportTo(g.pos) then
		logLine("SANTA gift #" .. tostring(id) .. ": no character — skipping")
		return
	end
	task.wait(TELEPORT_SETTLE)
	g.fired = (g.fired or 0) + 1
	g.firedAt = os.clock()
	pcall(function()
		snowRush:FireServer("SantaGift", id)
	end)
	stats.hits = stats.hits + 1
	logLine("SANTA gift #" .. tostring(id) .. " (" .. tostring(g.tier) .. ") — fired (try " .. tostring(g.fired) .. ")")
	refreshLabels()
end

-- reply bookkeeping for the rotation: a reply that arrived since
-- the last fire, for whichever node it belongs to (reply.id). Only
-- the estimate path can be genuinely weak — with live Power a
-- full-hp answer is the server's 0.35s gap ignoring a too-fast
-- repeat, not weakness. Pops need no handling here: the hook
-- already counts them and removes the node.
local function handleReplyFor(reply)
	if not reply or reply.kind ~= "Hp" then return end
	local n = liveNodes[reply.id]
	if not n then return end
	local maxHp = NODE_HP[n.kind] or 1
	if (reply.hp or 0) >= maxHp then
		if powerSource == "estimate" then
			local c = (noDamageCount[n.kind] or 0) + 1
			noDamageCount[n.kind] = c
			logLine("No damage on " .. n.kind .. " (" .. tostring(c) .. "/2) — Power " .. (powerValue and string.format("%.1f", powerValue) or "?") .. " (estimate)")
			if c >= 2 then
				weakKinds[n.kind] = true
				logLine(n.kind .. " is WEAK at current Power — skipping it until Power rises above " .. tostring(NODE_NEED[n.kind]))
			end
		else
			logLine("No damage on " .. n.kind .. " (hit ignored, Power live — not weak)")
		end
	else
		noDamageCount[n.kind] = 0
	end
end


local function farmLoop()
	while farmOn do
		-- outside the world? enter it first (portal mode blocks until
		-- in the world or the farm is turned off)
		if not inWorld() then
			liveNodes = {}
			liveJackpots = {}
			liveGifts = {}
			noReplyStreak = 0
			if not portalMode() then break end
		end
		-- JACKPOT first: a live jackpot outranks every node;
		-- SANTA GIFTS next: a landed gift outranks every node
		local jackpot = pickJackpot()
		local gift = (not jackpot) and pickGift() or nil
		if jackpot and snowRush then
			hitJackpot(jackpot)
		elseif gift and snowRush then
			claimGift(gift)
		else
			-- ROTATION (v1.15): instead of sitting on one node until it
			-- pops, hit the top ROTATION_SIZE nodes round-robin, one fire
			-- per visit. The server only accepts one hit per node every
			-- 0.35s (its own gap), so focus-firing one Ruby wastes ~0.35s
			-- between accepted hits while Diamond/Gold sit untouched.
			-- Rotating fills that dead time: by the time the loop comes
			-- back to the Ruby its gap has expired, so every fire lands.
			-- Top of the rotation is still best value-per-hit first, so
			-- the Ruby is hit whenever it is ready.
			refreshPower()
			local rotation = pickNodes()
			if #rotation == 0 then
				currentTarget = "waiting for nodes..."
				refreshLabels()
				task.wait(NO_NODE_WAIT)
			else
				-- one pass over the rotation: fire each node whose gap has
				-- expired, once. Nodes still on cooldown are skipped; if
				-- none is ready, wait for the soonest gap to expire.
				local firedAny = false
				local soonest = nil
				for _, node in ipairs(rotation) do
					if not farmOn or not inWorld() then break end
					if liveNodes[node.id] then
						local remain = NODE_GAP - (os.clock() - (lastFireAt[node.id] or 0))
						if remain <= 0 then
							-- drain any reply that landed since the last fire
							-- (weak-marking bookkeeping, estimate path only)
							if pendingReply then
								local reply = pendingReply
								pendingReply = nil
								pendingNodeId = nil
								handleReplyFor(reply)
							end
							currentTarget = node.kind .. " #" .. tostring(node.id) .. " (x" .. tostring(#rotation) .. " rotating)"
							refreshLabels()
							if teleportTo(node.pos) then
								task.wait(TELEPORT_SETTLE)
								if fireHit(node) then
									lastFireAt[node.id] = os.clock()
									firedAny = true
								end
							else
								logLine("No character — waiting...")
								task.wait(1)
								break
							end
							task.wait()
						else
							if not soonest or remain < soonest then soonest = remain end
						end
					end
				end
				if not firedAny and soonest then
					task.wait(soonest)
				end
				-- no-reply safety: MAX_FIRES_PER_NODE fires with zero
				-- answers of ANY kind means the server is not responding
				if firesSinceReply >= MAX_FIRES_PER_NODE then
					noReplyStreak = noReplyStreak + 1
					firesSinceReply = 0
					logLine("NO REPLY x" .. tostring(MAX_FIRES_PER_NODE) .. " fires (" .. tostring(noReplyStreak) .. "/" .. tostring(NO_REPLY_LIMIT) .. ")")
					if noReplyStreak >= NO_REPLY_LIMIT then
						logLine("STOPPED — server is not answering Hits. Are you in the Xmas world?")
						setFarm(false, true) -- safety stop: arm the retry, do not sit dead
						return
					end
				end
			end
			-- count skipped live nodes for the status line
			local skipped = 0
			for _, n in pairs(liveNodes) do
				if not hittable(n.kind) then skipped = skipped + 1 end
			end
			stats.skipped = skipped
			refreshLabels()
			task.wait(0.1)
		end
	end
end


setFarm = function(on, fromSafety)
	if on and farmOn then return end
	farmOn = on
	if farmToggle and not farmSyncing then
		farmSyncing = true
		pcall(function() farmToggle:Set(on) end)
		farmSyncing = false
	end
	if on then
		if not snowBalls then
			logLine("ERROR: SnowBalls remote not found — cannot farm.")
			farmOn = false
			if farmToggle then
				farmSyncing = true
				pcall(function() farmToggle:Set(false) end)
				farmSyncing = false
			end
			return
		end
		noReplyStreak = 0
		refreshPower()
		setText(portalLabel, inWorld() and "Portal: in world" or "Portal: waiting...")
		logLine("AUTO FARM ON — entering the Xmas world by itself, then farming whatever Power can break (best value first)")
		farmThread = task.spawn(farmLoop)
	else
		currentTarget = "none"
		setText(portalLabel, "Portal: —")
		if fromSafety then
			restartArmed = true
			restartAt = os.clock() + RESTART_DELAY
			logLine("AUTO FARM OFF — will retry in " .. tostring(RESTART_DELAY) .. "s (turn AUTO FARM off to stop the retries)")
		else
			restartArmed = false -- manual off (toggle / Stop Everything) cancels any pending retry
			logLine("AUTO FARM OFF")
		end
	end
	refreshLabels()
end


-- ---------- Rayfield controls (Plant tab) ----------
tab:CreateLabel("— Sled Farm " .. VERSION .. " —")
farmToggle = tab:CreateToggle({
	Name = "AUTO FARM",
	CurrentValue = false,
	Callback = function(value)
		if farmSyncing then return end
		setFarm(value)
	end,
})
statusLabel = tab:CreateLabel("AUTO FARM OFF")
targetLabel = tab:CreateLabel("Target: none")
statsLabel = tab:CreateLabel("Hits: 0  Pops: 0  Earned: 0  Skipped: 0  Jackpots: 0  Gifts: 0")
powerLabel = tab:CreateLabel("Power: unknown")
portalLabel = tab:CreateLabel("Portal: —")



refreshPower()
logLine("sled-farm " .. VERSION .. " loaded. SnowBalls remote: " .. (snowBalls and "found" or "NOT FOUND") .. ", XmasWorld remote: " .. (xmasWorld and "found" or "NOT FOUND") .. ", SnowRush remote: " .. (snowRush and "found" or "NOT FOUND"))
logLine("Turn AUTO FARM on anywhere — it enters the Xmas world by itself when the portal opens. A live jackpot outranks every node.")
refreshLabels()
-- retry watcher: after a safety stop, turn the farm back on by itself
-- every RESTART_DELAY seconds until it farms again or Daniel turns it off
task.spawn(function()
	while true do
		task.wait(1)
		if restartArmed and not farmOn and os.clock() >= restartAt then
			restartArmed = false
			logLine("Retrying AUTO FARM...")
			setFarm(true)
		end
	end
end)


	return function() setFarm(false) end
end


local function initPlantShop(tab)
-- shop-auto-buy v1.16
-- v1.16: AUTO BUY self-heal — the round-break now stops only when NO
-- buy was confirmed (a mid-round restock no longer looks like "stock
-- not dropping"); the mid-drain restock extension only fires on a
-- genuine restock (restockAt going UP); a 5s watchdog restarts a
-- stalled cycle and a 30s stock refresh corrects stale tables; the
-- cycle body runs in pcall so an error can never strand cycleRunning.
-- v1.15: a failed pet equip no longer counts as done — the set is only
-- marked equipped when both invokes return true, so a failure retries
-- next cycle (buys still proceed).
-- Garden game (PlaceId 74641726785011). Auto-buys picked seed packs
-- and eggs the moment the shop stocks them.
-- Read-only except for firing the proven Buy calls (+ the proven
-- PetAction Equip calls, see below).
--
-- v1.12 SNOW STOCK FIX (Daniel's screenshots: Fired 0 with eggs in
-- stock on screen): the SnowShop "Stock" push carries TWO tables —
-- args[2] is the seed packs, args[6] is the snow eggs {OrnamentEgg,
-- SnowGlobeEgg, KrampusEgg, GiftEgg} (Cobalt 1795741831). My first read
-- truncated before the 6th arg and missed it, so v1.2–v1.4 stored the
-- seed table as the snow stock and the snow phase never saw an egg.
-- It now reads args[6]. Also fixed: the "Picks:" line was never
-- updated after creation, so it always read none.
-- v1.14: snow phase buys DURING the Xmas event (the event pause
-- only covers garden seeds/eggs now); picks persist to shop-picks.txt.
-- (v1.11: BuyEgg call. v1.10: snow phase buys snow eggs only. v1.9:
-- snow shop eggs. v1.8: Teleport remote shop teleport. v1.7: SeedShopTP
-- button press. v1.6: no default picks. v1.5: real bug fix + phased
-- cycle. v1.4: 2-pet correction. v1.3: pets-before-buys. v1.1: picker
-- centered.
-- SnowShop not included — no Buy call ever captured.)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local VERSION = "v1.16"
local LOG_OUT = "shop-auto-buy-log.txt"
local DRAIN_GAP = 0.5 -- seconds between Buy fires while draining one item (his own buys run 0.2-0.7s apart)
local PET_WAIT = 3 -- seconds after equipping the pet pair before buying (Daniel's number)
local TP_WAIT = 2 -- seconds after the shop teleport before buying (my choice — the teleport needs a moment to land)

-- the full shop catalogs (from the Cobalt stock tables)
local SEED_ITEMS = {
	"Phoenix Seed Pack", "Void Seed Pack", "Celestial Seed Pack",
	"Dragon Seed Pack", "Frosty Seed Pack", "Graveyard Seed Pack",
	"Crystal Seed Pack", "Moonlight Seed Pack", "Cosmic Seed Pack",
	"Aurora Seed Pack", "Sunny Seed Pack", "Garden Seed Pack",
	"Golden Sun Seed Pack", "Mutant Seed Pack", "Ember Seed Pack",
	"Vortex Seed Pack", "Basic Seed Pack", "Bloom Seed Pack",
}
local EGG_ITEMS = {
	"MushroomEgg", "DaisyEgg", "SolarEgg", "GeodeEgg", "SunWingEgg",
	"StoneEgg", "AbyssEgg", "FrostEgg", "InfernoEgg", "SproutEgg",
	"SealedEyeEgg", "RoyalEgg", "TideEgg", "BudEgg",
}
-- SnowShop eggs (Daniel's screenshot, Nov 27: Ornament Egg 16K, Snow
-- Globe Egg 50K, Krampus Egg 200K snowballs; GiftEgg captured Nov 27).
-- The ids below are PROVEN — they are the keys of the egg table in
-- the SnowShop Stock push (Cobalt 1795741831, arg 6). If the server
-- ever names a new egg differently, the picker lists that key too.
local SNOW_ITEMS = {
	"OrnamentEgg", "SnowGlobeEgg", "KrampusEgg", "GiftEgg",
}

-- state, declared BEFORE the GUI section (GUI callbacks read these)
local autoBuyOn = false
local picked = {} -- [itemName] = true
local stockSeed = {} -- [packName] = count (last Stock push)
local stockEgg = {} -- [eggId] = count
local stockSnow = {} -- [eggId] = count (SnowShop stock)
local restockSeedAt = nil
local restockEggAt = nil
local restockSnowAt = nil
local snowKeysLogged = false -- log the SnowShop stock keys once, so the real egg ids are visible
local cycleRunning = false -- a phased buy cycle is in progress
local lastRefusedBreakAt = 0 -- os.clock() of the last round-break with no buys confirmed (watchdog backoff)
local lastEquipSet = nil -- "seeds" or "eggs": which pet pair was equipped last

-- pet pairs to equip before buying (GUIDs proven in Cobalt 1795749846)
local EQUIP_SETS = {
	seeds = {
		{ name = "Forest Stag", guid = "6235fd5a" },
		{ name = "Dandelion Lion", guid = "71e7bd4f" },
	},
	eggs = {
		{ name = "Lily Hydra", guid = "8eb0f7f7" },
		{ name = "Vampire Bat", guid = "b37597d0" },
	},
}
local stats = {bought = 0, fired = 0}
local buyToggle = nil -- Rayfield toggle handle (Plant tab)
local buySyncing = false -- true while setAutoBuy is syncing the toggle
local statusSeed = nil
local statusEgg = nil
local statusStats = nil
local statusEquip = nil
local pickedLabel = nil -- forward-declared: refreshLabels (above) updates it, the GUI section assigns it
local pickerFrame = nil
local pickerList = nil
local pickerLayout = nil
local refreshPicker -- forward-declared: onStock (above) calls it, it is defined below
local shopPaused = false -- forward-declared: checkPaused (below) sets it, refreshLabels reads it

-- Picks persist (Daniel, Nov 27): the picked items save to
-- shop-picks.txt on every toggle and restore on load, so he stops
-- re-picking after each execute. Only catalog items restore — a stale
-- name the server no longer sells is dropped.
local PICKS_FILE = "shop-picks.txt"
local function savePicks()
	local out = {}
	for item in pairs(picked) do table.insert(out, item) end
	table.sort(out)
	pcall(function() writefile(PICKS_FILE, table.concat(out, "\n")) end)
end
local function loadPicks()
	local ok, data = pcall(function() return readfile(PICKS_FILE) end)
	if not ok or not data or data == "" then return 0 end
	local known = {}
	for _, id in ipairs(SEED_ITEMS) do known[id] = true end
	for _, id in ipairs(EGG_ITEMS) do known[id] = true end
	for _, id in ipairs(SNOW_ITEMS) do known[id] = true end
	local n = 0
	for line in string.gmatch(data, "[^\r\n]+") do
		if known[line] then picked[line] = true n = n + 1 end
	end
	return n
end
-- No picks are hardcoded at start — they restore from shop-picks.txt
-- (or start empty the first time); he changes them in the picker panel.

local logLines = {}
local function logLine(msg)
	local line = "[" .. os.date("%H:%M:%S") .. "] " .. msg
	table.insert(logLines, line)
	if #logLines > 200 then
		table.remove(logLines, 1)
	end
	print("[shop-auto-buy] " .. msg)
	pcall(function()
		writefile(LOG_OUT, table.concat(logLines, "\n"))
	end)
end

local function setText(label, text)
	pcall(function()
		if label then label:Set(text) end
	end)
end

local function refreshLabels()
setText(statusStats, "Bought: " .. tostring(stats.bought) .. "  Fired: " .. tostring(stats.fired) .. (shopPaused and " — GARDEN PAUSED (event)" or ""))
	local petText = "Pets: —"
	if lastEquipSet == "seeds" then petText = "Pets: Stag + Lion" end
	if lastEquipSet == "eggs" then petText = "Pets: Hydra + Bat" end
	setText(statusEquip, petText)
	if pickedLabel then
		local n = 0
		for _ in pairs(picked) do n = n + 1 end
		setText(pickedLabel, n == 0 and "Picks: none" or ("Picks: " .. tostring(n) .. " item(s) picked"))
	end
end

-- find a remote by exact path, fallback to a name scan (RemoteEvent or
-- RemoteFunction — PetAction is an RF)
local function findRemote(name)
	local remotesFolder = ReplicatedStorage:FindFirstChild("Remotes")
	if remotesFolder then
		local r = remotesFolder:FindFirstChild(name)
		if r then return r end
	end
	for _, d in ipairs(ReplicatedStorage:GetDescendants()) do
		if d.Name == name and (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) then
			return d
		end
	end
	return nil
end

local seedShop = findRemote("SeedShop")
local eggShop = findRemote("EggShop")
local snowShop = findRemote("SnowShop")
local feedback = findRemote("Feedback")
local petAction = findRemote("PetAction")
local teleportRemote = findRemote("Teleport")

-- equip a pet pair before buying ("seeds" or "eggs"). No-op if that
-- set was already equipped last: both pets stay on until a type switch
-- swaps them out, so a drain equips once. A failed equip never blocks
-- a buy.
local function equipSet(kind)
	if lastEquipSet == kind then return true end
	local set = EQUIP_SETS[kind]
	if not set then return false end
	if not petAction then
		logLine("EQUIP SKIP (" .. kind .. "): PetAction remote not found — buying without equips")
		return false
	end
	local allOk = true
	for _, pet in ipairs(set) do
		local ok, reply = pcall(function()
			return petAction:InvokeServer("Equip", pet.guid)
		end)
		if ok and reply == true then
			logLine("EQUIP " .. pet.name .. " -> true")
		else
			allOk = false
			logLine("EQUIP FAILED " .. pet.name .. ": " .. tostring(reply))
		end
		task.wait(0.2)
	end
	-- Nov 27 fix: the old code marked the set equipped even when an
	-- invoke failed, so a failed equip was never retried. Only mark it
	-- when BOTH invokes returned true (the proven success reply);
	-- otherwise the next cycle retries the equip. Buys still proceed.
	if allOk then
		lastEquipSet = kind
	else
		logLine("EQUIP incomplete for " .. kind .. " — will retry next cycle (buying anyway)")
	end
	refreshLabels()
	return allOk
end

-- equip the pet pair for a buy phase, then wait 3s so the equips
-- register before buying. Skips the wait when the pair is already on
-- (equipped minutes ago = long since registered).
local function prepareBuy(kind)
	if lastEquipSet == kind then
		logLine("Pets already on for " .. kind .. " — buying now")
		return
	end
	equipSet(kind)
	logLine("Pets equipped for " .. kind .. " — waiting 3s before buying...")
	task.wait(PET_WAIT)
end

-- go to a shop before buying. dest is "Buy" (seed/egg shop) or "Snow"
-- (snow shop) — the Teleport remote takes the destination as its arg.
-- If the remote isn't found, "Buy" falls back to the SeedShopTP button
-- press; "Snow" has no known button, so it logs and buys from here.
-- Never blocks the buys.
local function goToShop(dest)
	dest = dest or "Buy"
	if teleportRemote then
		local ok = pcall(function()
			teleportRemote:FireServer(dest)
		end)
		logLine(ok and ("Shop teleport fired (" .. dest .. ")") or ("Shop teleport FAILED (" .. dest .. ")"))
		return ok
	end
	if dest == "Buy" then
		return pressSeedShopTP()
	end
	logLine("No Teleport remote — cannot go to the snow shop, buying from here")
	return false
end

-- press the SeedShop teleport button (PlayerGui > StatsGui >
-- TeleportationFrame > SeedShopTP) before shopping. Signal press
-- first — firing the button's own MouseButton1Click/Activated is the
-- method proven on the jump-power game's bonus button, where a VIM
-- screen tap never registered — VIM tap at the button's screen center
-- as fallback. Never blocks the buys if the button isn't there.
local function pressSeedShopTP()
	local btn = nil
	local pg = LocalPlayer:FindFirstChild("PlayerGui")
	local statsGui = pg and pg:FindFirstChild("StatsGui")
	local tpFrame = statsGui and statsGui:FindFirstChild("TeleportationFrame")
	if tpFrame then
		btn = tpFrame:FindFirstChild("SeedShopTP")
	end
	if not btn then
		logLine("SeedShopTP button not found — buying without it")
		return false
	end
	local pressed = false
	pcall(function()
		firesignal(btn.MouseButton1Click)
		pressed = true
	end)
	if not pressed then
		pcall(function()
			firesignal(btn.Activated)
			pressed = true
		end)
	end
	if not pressed then
		pcall(function()
			local pos = btn.AbsolutePosition
			local size = btn.AbsoluteSize
			local VIM = game:GetService("VirtualInputManager")
			local cx, cy = pos.X + size.X / 2, pos.Y + size.Y / 2
			VIM:SendMouseButtonEvent(cx, cy, 0, true, game, 0)
			VIM:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
			pressed = true
		end)
	end
	logLine(pressed and "SeedShopTP pressed — teleporting to the seed shop" or "SeedShopTP press FAILED")
	return pressed
end

local function buyItem(remote, shopName, item)
	-- SnowShop buys eggs with "BuyEgg", not "Buy" (Daniel's Cobalt
	-- capture, Nov 27: SnowShop:FireServer("BuyEgg", "GiftEgg"))
	local action = (shopName == "SnowShop") and "BuyEgg" or "Buy"
	local ok, err = pcall(function()
		remote:FireServer(action, item)
	end)
	if not ok then
		logLine("BUY FAILED " .. shopName .. " " .. item .. ": " .. tostring(err))
		return false
	end
	stats.fired = stats.fired + 1
	logLine("BUY " .. shopName .. " " .. item)
	refreshLabels()
	return true
end

-- drain ONE item to zero. The target is set ONCE from the count at
-- drain start and only extends on a genuine restock (restockAt
-- change). The v1.2-v1.4 bug was comparing fires against the LIVE
-- remaining count, which drops with every buy — so it stopped at
-- about half the stock. Post-buy pushes no longer shrink the target.
-- the Xmas event: while it is active, the GARDEN phases pause
-- (Daniel's ask, Nov 27). The SNOW phase buys any time — the snow shop
-- is always open, not just during the event (Daniel's correction, Nov
-- 27), and snow eggs are bought with snowballs earned in the event.
-- Active = he is inside the Xmas world (InXmasWorld) or the event
-- window is open (XmasOpen on ReplicatedStorage). Checked before every
-- garden buy and inside every garden drain; when the event ends, the
-- watcher below kicks off a cycle right away.
local function eventActive()
	local inWorld = false
	pcall(function()
		inWorld = LocalPlayer:GetAttribute("InXmasWorld") == true
	end)
	local open = false
	pcall(function()
		open = ReplicatedStorage:GetAttribute("XmasOpen") == true
	end)
	return inWorld or open
end

-- transition-only logging: the pause (and the resume) is logged once,
-- not on every check. Returns true while paused.
local function checkPaused()
	local active = eventActive()
	if active and not shopPaused then
		shopPaused = true
		logLine("Shop PAUSED — Xmas event active, garden seeds/eggs paused (snow still buys)")
		refreshLabels()
	elseif not active and shopPaused then
		shopPaused = false
		logLine("Event over — buying resumed")
		refreshLabels()
	end
	return shopPaused
end


local function drainOne(shopName, remote, item)
	local stock, mark
	if shopName == "SeedShop" then
		stock, mark = stockSeed, restockSeedAt
	elseif shopName == "EggShop" then
		stock, mark = stockEgg, restockEggAt
	else
		stock, mark = stockSnow, restockSnowAt
	end
	local target = stock[item] or 0
	local fired = 0
while autoBuyOn and picked[item] and fired < target and (shopName == "SnowShop" or not eventActive()) do
		if not buyItem(remote, shopName, item) then break end
		fired = fired + 1
		task.wait(DRAIN_GAP)
		-- a new restock mid-drain extends the target
		local now, s2
		if shopName == "SeedShop" then
			now, s2 = restockSeedAt, stockSeed
		elseif shopName == "EggShop" then
			now, s2 = restockEggAt, stockEgg
		else
			now, s2 = restockSnowAt, stockSnow
		end
		-- a genuine restock is the only thing that extends the target:
		-- garden restockAt is a COUNTDOWN (ticks down every push) and
		-- snow restockAt is a TIMESTAMP (unchanged between restocks),
		-- so only now > mark means a restock happened. The old
		-- now ~= mark fired on EVERY push and inflated the target
		-- with stale counts, firing refused buys.
		if now ~= nil and mark ~= nil and now > mark then
			mark = now
			target = fired + (s2[item] or 0)
			logLine("Restock mid-drain: " .. item .. " target now " .. tostring(target))
		end
	end
	if fired > 0 then
		logLine("Drained " .. item .. ": " .. tostring(fired) .. " bought")
	end
	return fired
end

-- is this item sold by the garden shops? The SnowShop stock table
-- carries seed packs too, so the snow phase must never match them:
-- a garden-shop item picked for the regular shop is NOT a snow buy.
local function isGardenItem(item)
	for _, id in ipairs(SEED_ITEMS) do
		if id == item then return true end
	end
	for _, id in ipairs(EGG_ITEMS) do
		if id == item then return true end
	end
	return false
end

-- picked snow eggs with stock, in list order first, then any other
-- picked stock-table key (covers the server naming them differently
-- from the inferred SNOW_ITEMS ids) — garden-shop items excluded
local function snowItemsInStock()
	local list = {}
	local seen = {}
	for _, item in ipairs(SNOW_ITEMS) do
		if picked[item] and (stockSnow[item] or 0) > 0 then
			table.insert(list, item)
			seen[item] = true
		end
	end
	for item, count in pairs(stockSnow) do
		if not seen[item] and not isGardenItem(item) and picked[item] and (count or 0) > 0 then
			table.insert(list, item)
		end
	end
	return list
end

local function anyPickedInStock()
	for _, item in ipairs(SEED_ITEMS) do
		if picked[item] and (stockSeed[item] or 0) > 0 then return true end
	end
	for _, item in ipairs(EGG_ITEMS) do
		if picked[item] and (stockEgg[item] or 0) > 0 then return true end
	end
	if #snowItemsInStock() > 0 then return true end
	return false
end

local function sumPickedStock()
	local total = 0
	for _, item in ipairs(SEED_ITEMS) do
		if picked[item] then total = total + (stockSeed[item] or 0) end
	end
	for _, item in ipairs(EGG_ITEMS) do
		if picked[item] then total = total + (stockEgg[item] or 0) end
	end
	for item, count in pairs(stockSnow) do
		if picked[item] and not isGardenItem(item) then total = total + (count or 0) end
	end
	return total
end

-- ONE phased buy cycle, exactly Daniel's sequence: SEEDS (equip Stag +
-- Lion, wait 3s, drain every picked pack to zero), then EGGS (equip Bat
-- + Hydra, wait 3s, drain every picked egg to zero), then SNOW (no pet
-- equips — drain every picked snow egg to zero). Each phase teleports
-- to its own shop first, only when it has stock to buy. Repeats while
-- picked stock remains (a mid-cycle restock gets picked up); a round
-- that buys nothing stops and waits for the next restock.
-- The garden phases pause while the Xmas event runs; the snow phase buys any time (Nov 27).
local function runBuyCycle()
	if cycleRunning then return end
	cycleRunning = true
	task.spawn(function()
		-- an error anywhere in the cycle must never strand
		-- cycleRunning=true (that used to wedge AUTO BUY until a
		-- manual toggle). pcall guarantees the reset below.
		local ok, err = pcall(function()
		while autoBuyOn and anyPickedInStock() do
			-- the Xmas event pauses the GARDEN phases only (Daniel's ask,
			-- Nov 27). The SNOW phase buys any time — the snow shop is
			-- always open, not just during the event.
			local paused = checkPaused()
			local snowList = snowItemsInStock()
			if paused and #snowList == 0 then
				break -- garden paused and nothing snow to buy this round
			end
			local boughtBefore = stats.bought -- buys actually confirmed ("bought!") this round
			-- GARDEN PHASE (seeds + eggs, one teleport)
			local gardenToBuy = false
			for _, item in ipairs(SEED_ITEMS) do
				if picked[item] and (stockSeed[item] or 0) > 0 then gardenToBuy = true break end
			end
			if not gardenToBuy then
				for _, item in ipairs(EGG_ITEMS) do
					if picked[item] and (stockEgg[item] or 0) > 0 then gardenToBuy = true break end
				end
			end
			if (not paused) and gardenToBuy then
				goToShop("Buy")
				task.wait(TP_WAIT)
				-- SEEDS PHASE
				local seedsToBuy = false
				for _, item in ipairs(SEED_ITEMS) do
					if picked[item] and (stockSeed[item] or 0) > 0 then seedsToBuy = true break end
				end
				if seedsToBuy then
					prepareBuy("seeds")
					for _, item in ipairs(SEED_ITEMS) do
						if not autoBuyOn then break end
						if picked[item] and (stockSeed[item] or 0) > 0 then
							drainOne("SeedShop", seedShop, item)
						end
					end
					logLine("Seed phase done")
				end
				-- EGGS PHASE
				local eggsToBuy = false
				for _, item in ipairs(EGG_ITEMS) do
					if picked[item] and (stockEgg[item] or 0) > 0 then eggsToBuy = true break end
				end
				if eggsToBuy then
					prepareBuy("eggs")
					for _, item in ipairs(EGG_ITEMS) do
						if not autoBuyOn then break end
						if picked[item] and (stockEgg[item] or 0) > 0 then
							drainOne("EggShop", eggShop, item)
						end
					end
					logLine("Egg phase done")
				end
			end
			-- SNOW PHASE (snow shop, no pet equips)
			if #snowList > 0 then
				goToShop("Snow")
				task.wait(TP_WAIT)
				for _, item in ipairs(snowList) do
					if not autoBuyOn then break end
					drainOne("SnowShop", snowShop, item)
				end
				logLine("Snow phase done")
			end
			task.wait(0.5)
			local after = sumPickedStock()
			-- stop only when NO buy was confirmed this round and stock
			-- remains (the server is refusing). The old check compared
			-- stock totals, so a restock landing mid-round (stock going
			-- UP) looked like "not dropping" and killed the cycle with
			-- stock on the shelves — and the push that restocked it had
			-- already been swallowed by the cycleRunning guard, so
			-- nothing restarted it until a manual toggle.
			if stats.bought == boughtBefore and after > 0 then
				lastRefusedBreakAt = os.clock()
				logLine("No buys confirmed this round (" .. tostring(after) .. " picked stock left) — stopping this round, waiting for the next restock")
				break
			end
		end
		end)
		cycleRunning = false
		if not ok then
			logLine("BUY CYCLE ERROR: " .. tostring(err) .. " — cycle stopped, watchdog will retry")
		end
	end)
end

local function onStock(shopName, args)
	local stockTable = nil
	local restockAt = nil
	if type(args[2]) == "table" then
		stockTable = args[2]
		restockAt = args[3]
	elseif type(args[1]) == "table" then
		stockTable = args[1]
	end
	if not stockTable then return end
	if shopName == "SeedShop" then
		stockSeed = stockTable
		if type(restockAt) == "number" then restockSeedAt = restockAt end
	elseif shopName == "EggShop" then
		stockEgg = stockTable
		if type(restockAt) == "number" then restockEggAt = restockAt end
	elseif shopName == "SnowShop" then
		-- the SnowShop Stock push carries TWO tables: args[2] is the
		-- seed packs, args[6] is the snow eggs {OrnamentEgg,
		-- SnowGlobeEgg, KrampusEgg, GiftEgg} (Cobalt 1795741831). The
		-- egg table is the snow stock — v1.2–v1.4 stored args[2], so
		-- the snow phase only ever saw seed packs.
		if type(args[6]) == "table" then
			stockSnow = args[6]
		else
			logLine("SnowShop Stock push has no egg table (arg 6) — snow stock unknown")
		end
		if type(restockAt) == "number" then restockSnowAt = restockAt end
		if not snowKeysLogged then
			snowKeysLogged = true
			local keys = {}
			for k in pairs(stockSnow) do table.insert(keys, tostring(k)) end
			logLine("SnowShop stock keys: " .. table.concat(keys, ", "))
		end
	end
	-- a fresh stock push starts a buy cycle (guarded: one at a time)
	if autoBuyOn then
		runBuyCycle()
	end
	refreshPicker()
end

local function hookStock(remote, shopName)
	if not remote then return end
	remote.OnClientEvent:Connect(function(...)
		local args = {...}
		if args[1] == "Stock" then
			onStock(shopName, args)
		end
	end)
end
hookStock(seedShop, "SeedShop")
hookStock(eggShop, "EggShop")
hookStock(snowShop, "SnowShop")

-- Feedback = buy confirmations ("X bought!") and errors
if feedback then
	feedback.OnClientEvent:Connect(function(...)
		local args = {...}
		local msg = args[1]
		if type(msg) == "string" then
			logLine("Feedback: " .. msg)
			if string.find(msg, "bought!") then
				stats.bought = stats.bought + 1
				refreshLabels()
			end
		end
	end)
end

-- Teleport answers ("Done", Vector3) when the shop teleport lands
if teleportRemote then
	teleportRemote.OnClientEvent:Connect(function(...)
		local args = {...}
		if args[1] == "Done" then
			logLine("Shop teleport done")
		end
	end)
end

local function requestStock()
	if seedShop then
		pcall(function() seedShop:FireServer("Get") end)
	end
	if eggShop then
		pcall(function() eggShop:FireServer("Get") end)
	end
	if snowShop then
		pcall(function() snowShop:FireServer("Get") end)
	end
end

local function setAutoBuy(on)
	if on and autoBuyOn then return end
	autoBuyOn = on
	if buyToggle and not buySyncing then
		buySyncing = true
		pcall(function() buyToggle:Set(on) end)
		buySyncing = false
	end
	if on then
		if not seedShop and not eggShop and not snowShop then
			logLine("ERROR: SeedShop/EggShop/SnowShop remotes not found — cannot buy.")
			autoBuyOn = false
			if buyToggle then
				buySyncing = true
				pcall(function() buyToggle:Set(false) end)
				buySyncing = false
			end
			return
		end
		logLine("AUTO BUY ON — snow eggs buy any time, seeds/eggs pause during the Xmas event; garden teleport, then seeds (Stag + Lion, 3s), eggs (Bat + Hydra, 3s), then snow teleport + snow eggs, all picked stock")
		local anyPicked = false
		for _ in pairs(picked) do anyPicked = true break end
		if not anyPicked then
			logLine("Nothing picked yet — tap PICK ITEMS to choose what to buy")
		end
		requestStock()
		task.spawn(function()
			task.wait(1)
			if autoBuyOn then runBuyCycle() end
		end)
	else
		logLine("AUTO BUY OFF")
	end
	refreshLabels()
end

-- picker: tap a row to toggle it (green = picked)
refreshPicker = function()
	if not pickerList then return end
	pcall(function()
		for _, child in ipairs(pickerList:GetChildren()) do
			if not child:IsA("UIListLayout") then child:Destroy() end
		end
		local order = 0
		local function addRow(item, stock)
			order = order + 1
			local isPicked = picked[item] == true
			local row = Instance.new("Frame")
			row.Name = "Row" .. tostring(order)
			row.Size = UDim2.new(1, 0, 0, 30)
			row.BackgroundColor3 = isPicked and Color3.fromRGB(40, 90, 50) or Color3.fromRGB(30, 34, 48)
			row.BorderSizePixel = 0
			row.LayoutOrder = order
			row.Parent = pickerList
			local label = Instance.new("TextLabel")
			label.Size = UDim2.new(1, -8, 1, 0)
			label.Position = UDim2.new(0, 6, 0, 0)
			label.BackgroundTransparency = 1
			local count = stock[item]
			label.Text = item .. (count ~= nil and ("  (" .. tostring(count) .. ")") or "")
			label.TextColor3 = isPicked and Color3.fromRGB(180, 255, 180) or Color3.fromRGB(220, 220, 220)
			label.TextSize = 13
			label.Font = Enum.Font.SourceSans
			label.TextXAlignment = Enum.TextXAlignment.Left
			label.Parent = row
			local btn = Instance.new("TextButton")
			btn.Size = UDim2.new(1, 0, 1, 0)
			btn.BackgroundTransparency = 1
			btn.Text = ""
			btn.Parent = row
			local it = item
			btn.MouseButton1Click:Connect(function()
				if picked[it] then
					picked[it] = nil
					logLine("Unpicked: " .. it)
				else
					picked[it] = true
					logLine("Picked: " .. it)
				end
				refreshPicker()
				refreshLabels()
				savePicks()
			end)
		end
		local sectionSeed = Instance.new("TextLabel")
		sectionSeed.Size = UDim2.new(1, 0, 0, 22)
		sectionSeed.BackgroundTransparency = 1
		sectionSeed.Text = "— SEED PACKS —"
		sectionSeed.TextColor3 = Color3.fromRGB(255, 220, 130)
		sectionSeed.TextSize = 13
		sectionSeed.Font = Enum.Font.SourceSansBold
		sectionSeed.LayoutOrder = 0
		sectionSeed.Parent = pickerList
		for _, item in ipairs(SEED_ITEMS) do
			addRow(item, stockSeed)
		end
		local sectionEgg = Instance.new("TextLabel")
		sectionEgg.Size = UDim2.new(1, 0, 0, 22)
		sectionEgg.BackgroundTransparency = 1
		sectionEgg.Text = "— EGGS —"
		sectionEgg.TextColor3 = Color3.fromRGB(255, 220, 130)
		sectionEgg.TextSize = 13
		sectionEgg.Font = Enum.Font.SourceSansBold
		sectionEgg.LayoutOrder = 19
		sectionEgg.Parent = pickerList
		order = 19 -- egg rows start at 20, after the header
		for _, item in ipairs(EGG_ITEMS) do
			addRow(item, stockEgg)
		end
		local sectionSnow = Instance.new("TextLabel")
		sectionSnow.Size = UDim2.new(1, 0, 0, 22)
		sectionSnow.BackgroundTransparency = 1
		sectionSnow.Text = "— SNOW EGGS —"
		sectionSnow.TextColor3 = Color3.fromRGB(255, 220, 130)
		sectionSnow.TextSize = 13
		sectionSnow.Font = Enum.Font.SourceSansBold
		sectionSnow.LayoutOrder = 34
		sectionSnow.Parent = pickerList
		order = 34 -- snow rows start at 35, after the header
		for _, item in ipairs(SNOW_ITEMS) do
			addRow(item, stockSnow)
		end
		-- any SnowShop stock key the server names differently from the
		-- inferred ids above still shows up here, pickable by that key
		-- (garden-shop items never do — the snow shop must not sell them)
		for item in pairs(stockSnow) do
			local known = false
			for _, id in ipairs(SNOW_ITEMS) do
				if id == item then known = true break end
			end
			if not known and not isGardenItem(item) then
				addRow(item, stockSnow)
			end
		end
		if pickerLayout then
			pickerList.CanvasSize = UDim2.new(0, 0, 0, pickerLayout.AbsoluteContentSize.Y)
		end
	end)
end


-- ---------- Rayfield controls (Plant tab) ----------
tab:CreateLabel("— Shop Auto-Buy " .. VERSION .. " —")
buyToggle = tab:CreateToggle({
	Name = "AUTO BUY",
	CurrentValue = false,
	Callback = function(value)
		if buySyncing then return end
		setAutoBuy(value)
	end,
})
tab:CreateButton({
	Name = "PICK ITEMS",
	Callback = function()
		if pickerFrame then
			pickerFrame.Visible = not pickerFrame.Visible
			logLine(pickerFrame.Visible and "Picker shown" or "Picker hidden")
			if pickerFrame.Visible then refreshPicker() end
		end
	end,
})
tab:CreateButton({
	Name = "STOCK NOW",
	Callback = function()
		requestStock()
		logLine("Stock requested")
	end,
})
statusSeed = tab:CreateLabel("Seed restock: —")
statusEgg = tab:CreateLabel("Egg restock: —")
statusStats = tab:CreateLabel("Bought: 0  Fired: 0")
statusEquip = tab:CreateLabel("Pets: —")
pickedLabel = tab:CreateLabel("Picks: none")



-- picker panel (centered on screen — v1.0 put it 250px below the main
-- frame, which is off the bottom on a landscape phone)
-- picker panel lives in its own ScreenGui (the Rayfield tab can't
-- host a custom frame; the panel floats centered like before)
local pickerGuiParent = nil
pcall(function() pickerGuiParent = gethui() end)
if not pickerGuiParent then pickerGuiParent = game:GetService("CoreGui") end
local pickerGui = Instance.new("ScreenGui")
pickerGui.Name = "PlantPickerGui"
pickerGui.DisplayOrder = 9999
pickerGui.Parent = pickerGuiParent
pickerFrame = Instance.new("Frame")
pickerFrame.Name = "Picker"
pickerFrame.Size = UDim2.new(0, 320, 0, 340)
pickerFrame.Position = UDim2.new(0.5, -160, 0.5, -170)
pickerFrame.BackgroundColor3 = Color3.fromRGB(24, 28, 40)
pickerFrame.BorderSizePixel = 0
pickerFrame.Visible = false
pickerFrame.Parent = pickerGui

local pickerTitle = Instance.new("TextLabel")
pickerTitle.Name = "PickerTitle"
pickerTitle.Size = UDim2.new(1, -34, 0, 30)
pickerTitle.Position = UDim2.new(0, 8, 0, 0)
pickerTitle.BackgroundTransparency = 1
pickerTitle.Text = "Pick items — tap to toggle"
pickerTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
pickerTitle.TextSize = 14
pickerTitle.Font = Enum.Font.SourceSansBold
pickerTitle.TextXAlignment = Enum.TextXAlignment.Left
pickerTitle.Parent = pickerFrame

local pickerClose = Instance.new("TextButton")
pickerClose.Name = "Close"
pickerClose.Size = UDim2.new(0, 26, 0, 26)
pickerClose.Position = UDim2.new(1, -30, 0, 2)
pickerClose.BackgroundColor3 = Color3.fromRGB(60, 66, 84)
pickerClose.Text = "X"
pickerClose.TextColor3 = Color3.fromRGB(255, 255, 255)
pickerClose.TextSize = 14
pickerClose.Font = Enum.Font.SourceSansBold
pickerClose.Parent = pickerFrame

pickerList = Instance.new("ScrollingFrame")
pickerList.Name = "PickerList"
pickerList.Size = UDim2.new(1, -16, 1, -38)
pickerList.Position = UDim2.new(0, 8, 0, 34)
pickerList.BackgroundColor3 = Color3.fromRGB(18, 21, 32)
pickerList.BorderSizePixel = 0
pickerList.ScrollBarThickness = 4
pickerList.CanvasSize = UDim2.new(0, 0, 0, 0)
pickerList.Parent = pickerFrame

pickerLayout = Instance.new("UIListLayout")
pickerLayout.SortOrder = Enum.SortOrder.LayoutOrder
pickerLayout.Parent = pickerList

pickerClose.MouseButton1Click:Connect(function()
	pickerFrame.Visible = false
end)

-- drag the picker by its title too
local pDragging = false
local pDragStart = nil
local pFrameStart = nil
pickerTitle.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		pDragging = true
		pDragStart = input.Position
		pFrameStart = pickerFrame.Position
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if pDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - pDragStart
		pickerFrame.Position = UDim2.new(pFrameStart.X.Scale, pFrameStart.X.Offset + delta.X, pFrameStart.Y.Scale, pFrameStart.Y.Offset + delta.Y)
	end
end)
UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		pDragging = false
	end
end)

-- keep the picker canvas sized to its content (no AutomaticCanvasSize on Delta)
pickerLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	pcall(function()
		pickerList.CanvasSize = UDim2.new(0, 0, 0, pickerLayout.AbsoluteContentSize.Y)
	end)
end)

-- restock countdown ticker (1s)
task.spawn(function()
	while true do
		task.wait(1)
		local now = os.time()
		if restockSeedAt then
			local left = restockSeedAt - now
			if left < 0 then left = 0 end
			setText(statusSeed, "Seed restock: " .. tostring(math.floor(left / 60)) .. ":" .. string.format("%02d", left % 60))
		end
		if restockEggAt then
			local left = restockEggAt - now
			if left < 0 then left = 0 end
			setText(statusEgg, "Egg restock: " .. tostring(math.floor(left / 60)) .. ":" .. string.format("%02d", left % 60))
		end
	end
end)

-- watcher: while AUTO BUY is on, watch the event gate. The moment the
-- event ends, kick off a buy cycle right away instead of waiting for
-- the next stock push (up to 5 min away).
task.spawn(function()
	while true do
		task.wait(5)
		if autoBuyOn and anyPickedInStock() then
			local wasPaused = shopPaused
			checkPaused()
			if wasPaused and not shopPaused then
				runBuyCycle()
			end
		end
	end
end)

-- watchdog: AUTO BUY must never sit idle with picked stock
-- available. A restock push that lands mid-round gets its cycle
-- call swallowed by the cycleRunning guard, and the round-break
-- used to exit the cycle with stock still on the shelves — the
-- only recovery was toggling off/on. Now a 5s check restarts a
-- stalled cycle, and a 30s stock refresh corrects stale tables.
-- The 60s backoff after a no-buy break keeps a persistently
-- refusing server from being hammered (a restock push still
-- retriggers normally on its own 5-min cadence).
task.spawn(function()
	local ticks = 0
	while true do
		task.wait(5)
		ticks = ticks + 1
		if autoBuyOn then
			if not cycleRunning and anyPickedInStock() and (os.clock() - lastRefusedBreakAt) > 60 then
				logLine("Watchdog: picked stock waiting, no cycle running — starting one")
				runBuyCycle()
			end
			if ticks % 6 == 0 then -- every ~30s, refresh the stock tables
				requestStock()
			end
		end
	end
end)


local restoredPicks = loadPicks()
refreshPicker()
requestStock()
logLine("shop-auto-buy " .. VERSION .. " loaded. SeedShop: " .. (seedShop and "found" or "NOT FOUND") .. ", EggShop: " .. (eggShop and "found" or "NOT FOUND") .. ", PetAction: " .. (petAction and "found" or "NOT FOUND"))
if restoredPicks > 0 then
	logLine("Restored " .. tostring(restoredPicks) .. " pick(s) from shop-picks.txt — tap PICK ITEMS to change them.")
else
	logLine("No picks yet — tap PICK ITEMS to choose, then turn AUTO BUY on.")
end
refreshLabels()
	return function() setAutoBuy(false) end
end


--============================================================================
-- JUMP TAB (auto-farm v1.8, jump-power game PlaceId 80843646346809)
--============================================================================
-- Three toggles, all OFF: AUTO INCOME (slots 1-30), AUTO PREMIUM
-- (touch on spawn from afar), AUTO BONUS (x2 at (-150, 10, 763)).
-- PINNED SPOTS + TP HOME. WalkSpeed slider, INSTANT PROMPT and
-- ANTI-AFK were removed at Daniel's ask (Nov 27) — the farm never
-- touches WalkSpeed or prompt holds now.
local function initJump(tab)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local VIM = game:GetService("VirtualInputManager")

local VERSION = "v1.8"
local SLOT_COUNT = 30 -- Daniel: 30 slots
local SLOT_GAP = 0.5 -- seconds between slot fires
local INCOME_BREATHER = 2 -- seconds between income passes (constant cycling)
local FOLDER_NAME = "PremiumCurrencyWorldObjects"
local TOUCH_HOLD = 0.2 -- seconds between touch begin and end (my number)
local VERIFY_WAIT = 1 -- seconds after the touch before checking the model is gone
local SPOT = Vector3.new(-150, 10, 763) -- AFK training spot (Daniel's pinner shot)
local SCAN_GAP = 0.5 -- seconds between bonus popup scans while ON
local RETAP_WAIT = 5 -- seconds before the same bonus button may be tried again

local incomeOn = false
local incomeClaimed = 0
local premiumOn = false
local premiumCollected = 0
local premiumQueue = {} -- WorldObject models, in arrival order
local premiumQueued = {} -- model -> true (dedupe)
local premiumHandled = {} -- uid -> true (never touch the same object twice)
local premiumFolder = nil
local premiumChildConn = nil
local bonusOn = false
local incomeToggle = nil -- Rayfield toggle handle (Jump tab)
local incomeSyncing = false -- true while setIncome is syncing the toggle
local premiumToggle = nil
local premiumSyncing = false
local bonusToggle = nil
local bonusSyncing = false
local bonusWasActive = false
local attrsDumped = false
local lastTap = {} -- bonus button -> last attempt time

-- GUI (plain gethui, Delta-safe: InputBegan + global InputEnded, tap-vs-drag)
local parent = gethui and gethui() or game:GetService("CoreGui")
for _, oldName in ipairs({"AutoFarm", "PremiumIncomeCombo", "PremiumCollect", "IncomeCollect", "TrainBonus", "TrainBonusProbe"}) do
	local oldGui = parent:FindFirstChild(oldName)
	if oldGui then pcall(function() oldGui:Destroy() end) end
end


-- picker panel lives in its own ScreenGui (the Rayfield tab can't
-- host a custom frame; the panel floats centered like before)
local pickerGuiParent = nil
pcall(function() pickerGuiParent = gethui() end)
if not pickerGuiParent then pickerGuiParent = game:GetService("CoreGui") end
local pickerGui = Instance.new("ScreenGui")
pickerGui.Name = "JumpPickerGui"
pickerGui.DisplayOrder = 9999
pickerGui.Parent = pickerGuiParent
-- Picker panel for the pinned spots (separate frame, on top of the main one)
local picker = Instance.new("Frame")
picker.Size = UDim2.new(0, 300, 0, 320)
picker.Position = UDim2.new(0.5, -150, 0.5, -160)
picker.BackgroundColor3 = Color3.fromRGB(24, 24, 34)
picker.BorderSizePixel = 0
picker.Visible = false
picker.Parent = pickerGui
Instance.new("UICorner", picker).CornerRadius = UDim.new(0, 10)

local pickerTitle = Instance.new("TextLabel")
pickerTitle.Size = UDim2.new(1, -40, 0, 30)
pickerTitle.Position = UDim2.new(0, 10, 0, 4)
pickerTitle.BackgroundTransparency = 1
pickerTitle.Text = "Pinned spots — tap one to teleport"
pickerTitle.TextColor3 = Color3.fromRGB(255, 215, 90)
pickerTitle.Font = Enum.Font.GothamBold
pickerTitle.TextSize = 15
pickerTitle.TextXAlignment = Enum.TextXAlignment.Left
pickerTitle.Parent = picker

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(1, -34, 0, 4)
closeBtn.BackgroundColor3 = Color3.fromRGB(120, 50, 50)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 15
closeBtn.Parent = picker
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

local list = Instance.new("ScrollingFrame")
list.Size = UDim2.new(1, -16, 1, -44)
list.Position = UDim2.new(0, 8, 0, 38)
list.BackgroundTransparency = 1
list.BorderSizePixel = 0
list.ScrollBarThickness = 6
list.CanvasSize = UDim2.new(0, 0, 0, 0)
list.Parent = picker

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 4)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = list
-- Delta: AutomaticCanvasSize does NOT resolve — size by hand.
layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	list.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 4)
end)


-- ================= LOG =================

local out = {}
local dirty = false

local function flush()
	if not dirty then return end
	dirty = false
	pcall(function() writefile("auto-farm-log.txt", table.concat(out, "\n")) end)
end

task.spawn(function()
	while true do
		task.wait(5)
		flush()
	end
end)

-- note(): file + console only, touches no status line.
local function note(msg)
	table.insert(out, msg)
	dirty = true
	print("[AutoFarm] " .. msg)
end

local function logIncome(msg)
	table.insert(out, "[Income] " .. msg)
	dirty = true
	print("[AutoFarm-Income] " .. msg)
end

local function logPremium(msg)
	table.insert(out, "[Premium] " .. msg)
	dirty = true
	print("[AutoFarm-Premium] " .. msg)
end

local function logBonus(msg)
	table.insert(out, "[Bonus] " .. msg)
	dirty = true
	print("[AutoFarm-Bonus] " .. msg)
end

local function logBrainrot(msg)
	table.insert(out, "[Brainrot] " .. msg)
	dirty = true
	print("[AutoFarm-Brainrot] " .. msg)
end

-- Drag with tap-vs-drag split (Delta swallows Activated / Draggable).
-- dragFrame remembers which frame the drag started on.
local dragging = false
local dragStart, frameStart, dragFrame
local function wireDrag(f)
	f.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragStart = input.Position
			frameStart = f.Position
			dragFrame = f
		end
	end)
end
wireDrag(picker)
UserInputService.InputChanged:Connect(function(input)
	if dragStart and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local d = input.Position - dragStart
		if d.Magnitude > 10 then dragging = true end
		if dragging and dragFrame and frameStart then
			dragFrame.Position = UDim2.new(frameStart.X.Scale, frameStart.X.Offset + d.X, frameStart.Y.Scale, frameStart.Y.Offset + d.Y)
		end
	end
end)
UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragStart = nil
		frameStart = nil
		dragFrame = nil
		dragging = false
	end
end)

-- Remote lookup (retry 10s; remotes may stream in late)
local function findRemote(name)
	local t0 = os.clock()
	while os.clock() - t0 < 10 do
		for _, inst in ipairs(ReplicatedStorage:GetDescendants()) do
			if inst.Name == name and inst:IsA("RemoteEvent") then return inst end
		end
		task.wait(1)
	end
	return nil
end

local incomeRemote = findRemote("reTakeIncomeAtSlot")
if incomeRemote then
	logIncome("remote found — 30 slots, 0.5s gap")
else
	logIncome("reTakeIncomeAtSlot NOT FOUND — wrong game?")
end

-- Spawn pushes are informational only (the touch watch runs off the folder).
local spawnRemote = findRemote("reSpawnPremiumCurrencyWorldObject")
if spawnRemote then
	spawnRemote.OnClientEvent:Connect(function(info)
		if typeof(info) ~= "table" then return end
		local uid = tostring(info.Uid or "")
		if uid == "" then return end
		local left = tonumber(info.EndTime) and math.max(0, math.floor(tonumber(info.EndTime) - os.time())) or -1
		logPremium("Spawn: Uid " .. uid .. " tier " .. tostring(info.Tier or "?") .. (left >= 0 and (" expires in " .. left .. "s") or "") .. (info.IsBig == true and " BIG" or ""))
	end)
end

-- Gain listener: the server's own push, so the log shows bonus gains landing.
local gained = findRemote("reJumpPowerGained")
if gained then
	gained.OnClientEvent:Connect(function(info)
		local lucky, amount = "?", "?"
		if typeof(info) == "table" then
			lucky = tostring(info.Lucky)
			amount = tostring(info.Amount)
		end
		logBonus("GAIN Lucky=" .. lucky .. " Amount=" .. amount)
		flush()
	end)
	note("Listening to reJumpPowerGained.")
else
	note("reJumpPowerGained NOT FOUND — gain logging off, bonus tap still works.")
end

-- ================= INCOME =================

local function claimPass()
	if not incomeRemote then
		logIncome("reTakeIncomeAtSlot not found — cannot claim")
		return 0
	end
	local n = 0
	for slot = 1, SLOT_COUNT do
		local ok, err = pcall(function()
			incomeRemote:FireServer(slot)
		end)
		if ok then
			n = n + 1
		else
			logIncome("Slot " .. slot .. " failed: " .. tostring(err))
		end
		task.wait(SLOT_GAP)
	end
	incomeClaimed = incomeClaimed + n
	logIncome("Pass done — " .. n .. "/" .. SLOT_COUNT .. " slots claimed. Total claimed: " .. incomeClaimed)
	return n
end

local function setIncome(on)
	if on and incomeOn then return end
	incomeOn = on
	if incomeToggle and not incomeSyncing then
		incomeSyncing = true
		pcall(function() incomeToggle:Set(on) end)
		incomeSyncing = false
	end
	if incomeOn then
		logIncome("ON — cycling slots 1-30 constantly (2s breather between passes)")
		task.spawn(function()
			while incomeOn do
				claimPass()
				local w = 0
				while incomeOn and w < INCOME_BREATHER do
					task.wait(1)
					w = w + 1
				end
			end
			logIncome("OFF")
		end)
	end
end

-- ================= PREMIUM (TOUCH ON SPAWN) =================

local function findPremiumFolder()
	local t0 = os.clock()
	while os.clock() - t0 < 10 do
		local f = workspace:FindFirstChild(FOLDER_NAME)
		if f then return f end
		task.wait(1)
	end
	return nil
end

-- The touch part: PrimaryPart, else the child named "Collider", else any
-- BasePart with CanTouch true. The Mesh has CanTouch=false and is skipped.
local function findTouchPart(model)
	local pp = model.PrimaryPart
	if pp and pp:IsA("BasePart") then return pp end
	local col = model:FindFirstChild("Collider")
	if col and col:IsA("BasePart") then return col end
	for _, d in ipairs(model:GetDescendants()) do
		if d:IsA("BasePart") and d.CanTouch then return d end
	end
	return nil
end

local function getUid(model)
	local ok, v = pcall(function() return model:GetAttribute("Uid") end)
	if ok and v ~= nil then return tostring(v) end
	return "?"
end

local function getEndTime(model)
	local ok, v = pcall(function() return model:GetAttribute("EndTime") end)
	if ok and typeof(v) == "number" then return v end
	return nil
end

local function enqueuePremium(model)
	if not model or not model.Parent then return end
	if premiumQueued[model] then return end
	local uid = getUid(model)
	if premiumHandled[uid] then return end
	premiumQueued[model] = true
	table.insert(premiumQueue, model)
end

-- Touch one object from afar (no teleport — Daniel proved the touch pays
-- from far away, Nov 26, 12:59). No remote fired: the touch runs the game's
-- own Touched handler. Collected = the model vanishes.
local function collectPremium(model)
	local uid = getUid(model)
	local touchPart = findTouchPart(model)
	if not touchPart then
		logPremium("Uid " .. uid .. ": NO touch part found — skipping.")
		return
	end
	local endTime = getEndTime(model)
	local now = 0
	pcall(function() now = workspace:GetServerTimeNow() end)
	if endTime and endTime - now < 3 then
		logPremium("Uid " .. uid .. ": expiring in " .. math.floor(math.max(0, endTime - now)) .. "s — skipping.")
		return
	end
	local char = LocalPlayer.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not root then
		logPremium("Uid " .. uid .. ": no HumanoidRootPart — skipping.")
		return
	end
	local ok, err = pcall(function()
		firetouchinterest(touchPart, root, 0)
		task.wait(TOUCH_HOLD)
		firetouchinterest(touchPart, root, 1)
	end)
	if not ok then
		logPremium("Uid " .. uid .. ": firetouchinterest FAILED — " .. tostring(err))
		return
	end
	logPremium("Uid " .. uid .. ": touch fired from afar on " .. touchPart.Name)
	task.wait(VERIFY_WAIT)
	if not model.Parent then
		premiumHandled[uid] = true
		premiumCollected = premiumCollected + 1
		logPremium("Collected Uid " .. uid .. " from afar — model vanished (total " .. premiumCollected .. ")")
	else
		premiumHandled[uid] = true
		logPremium("Uid " .. uid .. ": STILL THERE after the touch — server refused or touch missed (total " .. premiumCollected .. ")")
	end
end

local function setPremium(on)
	if on and premiumOn then return end
	premiumOn = on
	if premiumToggle and not premiumSyncing then
		premiumSyncing = true
		pcall(function() premiumToggle:Set(on) end)
		premiumSyncing = false
	end
	if premiumOn then
		logPremium("ON — touching each premium object the moment it spawns (no teleport).")
		task.spawn(function()
			if not premiumFolder then
				premiumFolder = findPremiumFolder()
				if not premiumFolder then
					logPremium("Folder " .. FOLDER_NAME .. " NOT FOUND after 10s — toggle off and rejoin?")
					setPremium(false)
					return
				end
				logPremium("Folder found: " .. premiumFolder:GetFullName())
			end
			-- Scan what is already there.
			for _, child in ipairs(premiumFolder:GetChildren()) do
				if child:IsA("Model") then enqueuePremium(child) end
			end
			-- Watch for new arrivals (connect once).
			if not premiumChildConn then
				premiumChildConn = premiumFolder.ChildAdded:Connect(function(child)
					if premiumOn and child:IsA("Model") then
						logPremium("NEW object appeared: Uid " .. getUid(child))
						enqueuePremium(child)
					end
				end)
			end
			-- Drain the queue, one object at a time.
			while premiumOn do
				local model = table.remove(premiumQueue, 1)
				if model then
					premiumQueued[model] = nil
					if model.Parent then
						local ok, err = pcall(collectPremium, model)
						if not ok then logPremium("Collect error: " .. tostring(err)) end
					end
				else
					task.wait(0.25)
				end
			end
			logPremium("OFF")
		end)
	end
end

-- ================= BONUS (X2 TRAIN BONUS) =================

-- The game's own claim timer, read straight off the player (from Daniel's
-- decompile, Nov 26, 12:48): tapping the button sets ClickBonusEnd to
-- serverNow + ClickBonusDuration (3s, proven Nov 26, 13:23). While now <
-- ClickBonusEnd the x2 is on and the popup hides. The attribute only exists
-- on the player after a first claim lands.
-- The REAL attribute name is read from the game's own Attribute enum (a
-- static table — the one case require is fine on Delta). Confirmed
-- 'ClickBonusEnd' by v1.9's enum read.
local CLICK_BONUS_ATTR = "ClickBonusEnd"
do
	local ok, mod = pcall(function()
		return require(game:GetService("ReplicatedStorage").common.Enums.Attribute)
	end)
	if ok and typeof(mod) == "table" and typeof(mod.Player) == "table" then
		local v = mod.Player.ClickBonusEnd
		if typeof(v) == "string" and v ~= "" then
			CLICK_BONUS_ATTR = v
			logBonus("Bonus timer attribute name (from the game's enum): '" .. v .. "'")
		else
			logBonus("Bonus timer enum value is not a string (" .. typeof(v) .. ") — keeping 'ClickBonusEnd'.")
		end
	else
		logBonus("Could not read the Attribute enum (" .. tostring(mod) .. ") — keeping 'ClickBonusEnd'.")
	end
	flush()
end

local function getBonusState()
	local ok, res = pcall(function()
		local v = LocalPlayer:GetAttribute(CLICK_BONUS_ATTR)
		local now = workspace:GetServerTimeNow()
		if typeof(v) == "number" then
			return {active = now < v, left = v - now, ends = v, now = now}
		end
		return {active = false, left = 0, ends = v, now = now}
	end)
	if ok then return res end
	return {active = false, left = 0, ends = nil, now = 0}
end

-- Dump every player attribute once (name=value).
local function dumpAttributes()
	if attrsDumped then return end
	attrsDumped = true
	local ok, attrs = pcall(function() return LocalPlayer:GetAttributes() end)
	if not ok or typeof(attrs) ~= "table" then
		logBonus("ATTR DUMP failed: " .. tostring(attrs))
		return
	end
	local parts = {}
	for k, v in pairs(attrs) do
		table.insert(parts, tostring(k) .. "=" .. tostring(v))
	end
	table.sort(parts)
	logBonus("ATTRS (" .. #parts .. "): " .. table.concat(parts, " | "))
	flush()
end

-- True visibility: a button can report Visible=true while a parent is hidden.
local function isTrulyVisible(guiObj)
	local cur = guiObj
	while cur and cur ~= PlayerGui do
		if cur:IsA("GuiObject") then
			local vis = true
			pcall(function() vis = cur.Visible end)
			if not vis then return false end
		end
		cur = cur.Parent
	end
	return true
end

local _badTextLogged = {}
local function isBonusButton(btn)
	local full = btn:GetFullName()
	local lowPath = string.lower(full)
	-- Never tap anything inside shop/purchase UI. (v1.4: offer/purchase/
	-- product added — Daniel's v1.3 log showed an OffersWidget purchase
	-- button, OffersWidget.JumpPower.Purchase:Product:ProgressiveJumpProduct1,
	-- that the old filter missed.)
	if string.find(lowPath, "shop") or string.find(lowPath, "store")
		or string.find(lowPath, "robux") or string.find(lowPath, "buy")
		or string.find(lowPath, "pass") or string.find(lowPath, "gamepass")
		or string.find(lowPath, "offer") or string.find(lowPath, "purchase")
		or string.find(lowPath, "product") then
		return nil
	end
	if not isTrulyVisible(btn) then return nil end
	-- 1. The known bonus widget (from Daniel's log, Nov 26, 12:28):
	-- PlayerGui.HudGui.AfkTrainingBonusWidget.Button — an ImageButton with no
	-- .Text; the "X2" is a picture/label under it. Match it by its own name,
	-- anchored to the exact Button, so a close button in the same widget is
	-- never tapped by mistake.
	if string.find(full, "AfkTrainingBonusWidget%.Button$") then
		return "AFK training bonus"
	end
	-- 2. Text buttons: x2/2x plus a bonus word. (The v1.0 crash: some element
	-- returns an Instance from .Text — pcall catches errors, not wrong types.)
	local ok, txt = pcall(function() return btn.Text or "" end)
	if ok and typeof(txt) == "string" and txt ~= "" then
		local low = string.lower(txt)
		if (string.find(low, "x2") or string.find(low, "2x"))
			and (string.find(low, "bonus") or string.find(low, "claim")
			or string.find(low, "train") or string.find(low, "collect")
			or string.find(low, "double")) then
			return txt
		end
	elseif ok and typeof(txt) ~= "string" then
		local cls = btn.ClassName or "?"
		if not _badTextLogged[cls] then
			_badTextLogged[cls] = true
			logBonus("Skipping " .. cls .. " — its .Text is an " .. typeof(txt) .. ", not a string (" .. full .. ")")
		end
	end
	-- 3. Image buttons whose label is a child TextLabel saying x2/2x.
	for _, d in ipairs(btn:GetDescendants()) do
		if d:IsA("TextLabel") then
			local ok2, t2 = pcall(function() return d.Text end)
			if ok2 and typeof(t2) == "string" then
				local l2 = string.lower(t2)
				if string.find(l2, "x2") or string.find(l2, "2x") then
					return t2
				end
			end
		end
	end
	return nil
end

-- Dump the bonus widget's readable state into the log: every text label
-- under it (timer? READY? amount?) plus the button's position.
local function dumpWidget(btn)
	local ok, line = pcall(function()
		local parts = {}
		local widget = btn
		while widget and widget.Name ~= "AfkTrainingBonusWidget" and widget.Parent do
			widget = widget.Parent
		end
		if not widget or widget.Name ~= "AfkTrainingBonusWidget" then
			return "widget not found above button"
		end
		for _, d in ipairs(widget:GetDescendants()) do
			if d:IsA("TextLabel") or d:IsA("TextButton") then
				local t = ""
				pcall(function() t = d.Text or "" end)
				if typeof(t) == "string" and t ~= "" then
					table.insert(parts, d.Name .. "='" .. t .. "'")
				end
			end
		end
		local p = btn.AbsolutePosition
		return "pos=(" .. math.floor(p.X) .. "," .. math.floor(p.Y) .. ") texts: " .. table.concat(parts, " | ")
	end)
	if ok then logBonus("WIDGET " .. tostring(line)) end
end

local function tapButtonInner(btn, txt)
	-- Record the attempt FIRST: a failed tap must wait RETAP_WAIT before the
	-- next try, not retry every 0.5s scan (v1.3 spammed the log this way).
	lastTap[btn] = os.clock()
	dumpWidget(btn)
	-- v1.8: the v1.7 log proved these reads/checks can kill the tap SILENTLY
	-- (WIDGET logged, no tap line after). Log every exit with the numbers.
	local okPos, pos = pcall(function() return btn.AbsolutePosition end)
	local okSize, size = pcall(function() return btn.AbsoluteSize end)
	if not okPos or not okSize then
		logBonus("Tap SKIP — could not read button pos/size: " .. tostring(pos) .. " / " .. tostring(size))
		flush()
		return false
	end
	if size.X <= 0 or size.Y <= 0 then
		logBonus("Tap SKIP — button size is " .. math.floor(size.X) .. "x" .. math.floor(size.Y) .. " at (" .. math.floor(pos.X) .. "," .. math.floor(pos.Y) .. ")")
		flush()
		return false
	end
	local x, y = pos.X + size.X / 2, pos.Y + size.Y / 2
	local cam = workspace.CurrentCamera
	local vp = cam and cam.ViewportSize or Vector2.new(0, 0)
	if not cam then
		logBonus("Tap NOTE — no CurrentCamera, skipping the off-screen check (tapping anyway).")
	elseif x < 0 or y < 0 or x > vp.X or y > vp.Y then
		logBonus("Tap SKIP — center (" .. math.floor(x) .. "," .. math.floor(y) .. ") off screen, viewport (" .. math.floor(vp.X) .. "," .. math.floor(vp.Y) .. "), button at (" .. math.floor(pos.X) .. "," .. math.floor(pos.Y) .. ") size " .. math.floor(size.X) .. "x" .. math.floor(size.Y))
		flush()
		return false
	end
	-- Guard observables at tap time (dead? walked off the spot?).
	local hp, dist = -1, -1
	pcall(function()
		local c = LocalPlayer.Character
		local h = c and c:FindFirstChildOfClass("Humanoid")
		if h then hp = math.floor(h.Health) end
		local r = c and c:FindFirstChild("HumanoidRootPart")
		if r then dist = math.floor((r.Position - SPOT).Magnitude) end
	end)
	logBonus("Guards at tap: Health=" .. hp .. " distFromSpot=" .. dist .. " studs")
	flush()
	-- The attribute value before this attempt, so the check after can tell a
	-- real claim (end time moved forward) from a refused one (unchanged).
	local preEnd = getBonusState().ends
	local function verifyClaim()
		task.wait(1)
		local st2 = getBonusState()
		if st2.active and (preEnd == nil or (typeof(preEnd) == "number" and typeof(st2.ends) == "number" and st2.ends > preEnd)) then
			logBonus("CLAIM LANDED — x2 bonus active, " .. math.floor(st2.left) .. "s left.")
			flush()
			return true
		elseif st2.active then
			logBonus("CLAIM? bonus active (" .. math.floor(st2.left) .. "s left) but end time unchanged — it was already on before this tap.")
			flush()
			return true
		else
			logBonus("CLAIM REFUSED — ClickBonusEnd unchanged after the tap (guard blocked it: bonus already on, not in AFK zone, menu open, or dead).")
			flush()
			return false
		end
	end
	-- Direct signal press (bypasses input entirely).
	local function fireSignals()
		local okS, errS = pcall(function()
			if firesignal then
				firesignal(btn.MouseButton1Click)
				firesignal(btn.Activated)
			end
		end)
		return okS, errS
	end
	-- v1.12: the signal press is PRIMARY — v1.11 proved it lands the claim
	-- 4/4 while the VIM screen tap refused 4/4. The VIM tap is now only a
	-- fallback if the signals refuse.
	logBonus("PRESSING via signals (primary)...")
	flush()
	local okS, errS = fireSignals()
	if okS then
		if verifyClaim() then
			logBonus("Claimed via signals.")
			flush()
			return true
		end
		logBonus("Signal press refused — falling back to the VIM screen tap...")
		flush()
	else
		logBonus("Signal press error: " .. tostring(errS) .. " — falling back to the VIM screen tap...")
		flush()
	end
	logBonus("TAP ATTEMPT (VIM fallback) '" .. txt .. "' center=(" .. math.floor(x) .. "," .. math.floor(y) .. ") size=" .. math.floor(size.X) .. "x" .. math.floor(size.Y) .. " vp=(" .. math.floor(vp.X) .. "," .. math.floor(vp.Y) .. ")")
	flush()
	-- Fallback: the proven 6-arg VIM call (SIX args; 5th is the game instance).
	-- Down/up back-to-back, NO hold — the button only moves between showings.
	local ok, err = pcall(function()
		VIM:SendMouseButtonEvent(x, y, 0, true, game, 0)
		VIM:SendMouseButtonEvent(x, y, 0, false, game, 0)
	end)
	if ok then
		local fullName = "?"
		pcall(function() fullName = btn:GetFullName() end)
		logBonus("TAPPED bonus button (VIM fallback) '" .. txt .. "' at (" .. math.floor(x) .. ", " .. math.floor(y) .. ") — " .. fullName)
		task.wait(0.3)
		local stillThere = false
		local p2 = nil
		pcall(function()
			stillThere = btn.Parent ~= nil
			if stillThere then p2 = btn.AbsolutePosition end
		end)
		if stillThere and p2 then
			logBonus("AFTER TAP button still there at (" .. math.floor(p2.X) .. "," .. math.floor(p2.Y) .. ") — expected: it cycles back while the bonus is off.")
			dumpWidget(btn)
		elseif stillThere then
			logBonus("AFTER TAP button still there (pos unreadable)")
		else
			logBonus("AFTER TAP button GONE for now — it will cycle back when the bonus ends.")
		end
		verifyClaim()
		flush()
		return true
	end
	logBonus("Tap FAILED (both methods): signals " .. tostring(errS) .. " / VIM " .. tostring(err))
	flush()
	return false
end

-- Wrapper: the scan's per-button pcall used to swallow ANY error inside the
-- tap silently (that is how v1.7/v1.8 lost every tap after the WIDGET line
-- with no trace). The wrapper catches the error and LOGS it.
local function tapButton(btn, txt)
	local ok, res = pcall(tapButtonInner, btn, txt)
	if not ok then
		logBonus("TAP ERROR — the tap died with an error: " .. tostring(res))
		flush()
		return false
	end
	return res
end

local function scanOnce()
	local now = os.clock()
	dumpAttributes()
	-- If the x2 is already on, do not tap: the game's own guard would refuse
	-- the claim anyway, and no popup should even be showing.
	local st = getBonusState()
	if st.active then
		if not bonusWasActive then
			bonusWasActive = true
			logBonus("BONUS ACTIVE — x2 on, " .. math.floor(st.left) .. "s left. Not tapping while it runs.")
			flush()
		end
		return
	end
	if bonusWasActive then
		bonusWasActive = false
		logBonus("BONUS EXPIRED — x2 off, watching for the button again.")
		flush()
	end
	for _, d in ipairs(PlayerGui:GetDescendants()) do
		if d:IsA("GuiButton") then
			-- One bad button must never kill the whole scan (v1.0 lesson).
			local okScan, errScan = pcall(function()
				local txt = isBonusButton(d)
				if txt then
					local last = lastTap[d] or 0
					if now - last >= RETAP_WAIT then
						tapButton(d, txt)
					end
				end
			end)
			if not okScan then
				logBonus("SCAN ERROR — a button check died: " .. tostring(errScan))
				flush()
			end
		end
	end
	-- Forget buttons that are gone, so a fresh popup can be tapped.
	for btn in pairs(lastTap) do
		if not btn.Parent then lastTap[btn] = nil end
	end
end

local function goToSpot()
	local char = LocalPlayer.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not root then
		logBonus("GO TO SPOT failed: no HumanoidRootPart")
		return false
	end
	root.CFrame = CFrame.new(SPOT + Vector3.new(0, 3, 0))
	logBonus("Teleported to spot (-150, 10, 763)")
	flush()
	return true
end

local function setBonus(on)
	if on and bonusOn then return end
	bonusOn = on
	if bonusToggle and not bonusSyncing then
		bonusSyncing = true
		pcall(function() bonusToggle:Set(on) end)
		bonusSyncing = false
	end
	if bonusOn then
		logBonus("AUTO BONUS ON — going to the spot, watching for the x2 bonus.")
		task.spawn(function()
			goToSpot()
			while bonusOn do
				local ok, err = pcall(scanOnce)
				if not ok then logBonus("Scan error: " .. tostring(err)) end
				task.wait(SCAN_GAP)
			end
			logBonus("AUTO BONUS OFF")
		end)
	end
end


-- ================= SPOTS + HOME (TELEPORTS) =================
-- PICK ZONE is gone (Daniel, Nov 26, 2026) — the zone farm went with it.
-- What stays: the 25 pinned spots (tap to teleport) and TP HOME (spawn).

local function getRoot()
	local char = LocalPlayer.Character
	return char and char:FindFirstChild("HumanoidRootPart") or nil
end

local function getSpawnCF()
	local m = workspace:FindFirstChild("SpawnLocationModel")
	local sl = m and m:FindFirstChild("SpawnLocation")
	return sl and sl.CFrame or nil
end

-- The 25 spots Daniel pinned himself on the old premium sweeper (Nov 25-26),
-- saved by premium-zone-pinner v1.0 to premium-zones.txt as Name|x|y|z.
-- The live file is read first (so re-pins count); the table below is the
-- fallback if the file is gone.
local PINNED_FALLBACK = {
	{"Zone_1", 4.5, 3.9, 699.9},
	{"Zone_2", -1.1, 23.9, 619.7},
	{"Zone_3", -3.1, 63.9, 542.0},
	{"Zone_4", -5.0, 128.9, 460.6},
	{"Zone_5", -1.6, 208.9, 379.4},
	{"Zone_6", 1.1, 303.9, 305.1},
	{"Zone_7", -0.1, 413.9, 220.1},
	{"Zone_8", -0.4, 538.9, 132.8},
	{"Zone_9", 5.1, 678.9, 67.0},
	{"Zone_10", 1.1, 833.9, -22.2},
	{"Zone_11", 3.3, 1003.9, -104.1},
	{"Zone_12", 3.8, 1198.9, -184.8},
	{"Zone_13", 6.3, 1408.9, -258.2},
	{"Zone_14", -1.3, 1633.9, -341.6},
	{"Zone_15", 4.0, 1873.9, -422.0},
	{"Zone_16", 5.9, 2128.9, -490.1},
	{"Zone_17", 4.3, 2398.9, -577.1},
	{"Zone_18", -0.6, 2683.9, -666.0},
	{"Zone_19", 1.2, 2983.9, -748.1},
	{"Zone_20", 4.0, 3298.9, -820.0},
	{"Zone_21", 4.4, 3628.9, -911.5},
	{"Zone_22", 0.7, 3973.9, -976.8},
	{"Zone_23", 1.5, 4333.9, -1057.1},
	{"Zone_24", -4.0, 4708.9, -1127.8},
	{"Zone_25", -3.1, 5098.9, -1206.8},
}

local function readPinnedSpots()
	local spots = {}
	local ok, data = pcall(function() return readfile("premium-zones.txt") end)
	if ok and data and data ~= "" then
		for line in string.gmatch(data, "[^\r\n]+") do
			local name, x, y, z = string.match(line, "^([^|]+)|(-?[%d%.]+)|(-?[%d%.]+)|(-?[%d%.]+)$")
			x, y, z = tonumber(x), tonumber(y), tonumber(z)
			if name and x and y and z then
				table.insert(spots, {name = name, pos = Vector3.new(x, y, z)})
			end
		end
	end
	if #spots == 0 then
		for _, s in ipairs(PINNED_FALLBACK) do
			table.insert(spots, {name = s[1], pos = Vector3.new(s[2], s[3], s[4])})
		end
		logBrainrot("Pinned spots: premium-zones.txt not found — using the 25 saved spots.")
	else
		logBrainrot("Pinned spots: " .. #spots .. " loaded from premium-zones.txt.")
	end
	return spots
end

local pinnedSpots = readPinnedSpots()

local function teleportTo(pos)
	local root = getRoot()
	if not root then
		logBrainrot("No HumanoidRootPart — cannot teleport.")
		return false
	end
	root.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0))
	return true
end

-- Pinned-spot list: the 25 saved spots, closest first. Tap one to teleport.
local function refreshList()
	for _, child in ipairs(list:GetChildren()) do
		if child:IsA("TextButton") then child:Destroy() end
	end
	if #pinnedSpots == 0 then
		pickerTitle.Text = "No pinned spots"
		return
	end
	local root = getRoot()
	local rows = {}
	for _, s in ipairs(pinnedSpots) do
		local dist = root and math.floor((root.Position - s.pos).Magnitude) or -1
		table.insert(rows, {name = s.name, pos = s.pos, dist = dist})
	end
	table.sort(rows, function(a, b)
		if a.dist < 0 then return false end
		if b.dist < 0 then return true end
		return a.dist < b.dist
	end)
	pickerTitle.Text = #pinnedSpots .. " pinned spots — tap one to teleport"
	for i, r in ipairs(rows) do
		local row = Instance.new("TextButton")
		row.Size = UDim2.new(1, -8, 0, 30)
		row.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
		row.Text = r.name .. (r.dist >= 0 and (" — " .. r.dist .. " studs") or "")
		row.TextColor3 = Color3.fromRGB(255, 255, 255)
		row.Font = Enum.Font.GothamBold
		row.TextSize = 14
		row.TextXAlignment = Enum.TextXAlignment.Left
		row.LayoutOrder = i
		row.Parent = list
		Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)
		row.MouseButton1Click:Connect(function()
			picker.Visible = false
			pickerOpen = false
			if teleportTo(r.pos) then
				logBrainrot("Teleported to pinned spot " .. r.name .. ".")
			end
		end)
	end
	task.delay(0.5, function()
		pcall(function()
			list.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 4)
		end)
	end)
end

local function openPicker()
	pickerOpen = true
	picker.Visible = true
	refreshList()
end

local function goHome()
	local spawnCF = getSpawnCF()
	if spawnCF then
		if teleportTo(spawnCF.Position) then
			logBrainrot("TP HOME — back at spawn.")
		end
	else
		logBrainrot("SpawnLocation not found — cannot TP home.")
	end
end

closeBtn.MouseButton1Click:Connect(function()
	pickerOpen = false
	picker.Visible = false
end)

-- Background: refresh the spot list while the picker is open.
task.spawn(function()
	while true do
		if pickerOpen then refreshList() end
		task.wait(5)
	end
end)



-- ---------- Rayfield controls (Jump tab) ----------
tab:CreateLabel("— Auto Farm " .. VERSION .. " —")
incomeToggle = tab:CreateToggle({
	Name = "AUTO INCOME",
	CurrentValue = false,
	Callback = function(value)
		if incomeSyncing then return end
		setIncome(value)
	end,
})
premiumToggle = tab:CreateToggle({
	Name = "AUTO PREMIUM",
	CurrentValue = false,
	Callback = function(value)
		if premiumSyncing then return end
		setPremium(value)
	end,
})
bonusToggle = tab:CreateToggle({
	Name = "AUTO BONUS",
	CurrentValue = false,
	Callback = function(value)
		if bonusSyncing then return end
		setBonus(value)
	end,
})
tab:CreateButton({
	Name = "PINNED SPOTS",
	Callback = function()
		openPicker()
	end,
})
tab:CreateButton({
	Name = "TP HOME",
	Callback = function()
		goHome()
	end,
})

note("Auto Farm " .. VERSION .. " loaded — all OFF. AUTO INCOME cycles slots 1-30; AUTO PREMIUM touches spawns from afar; AUTO BONUS claims the x2 at the spot; PINNED SPOTS + TP HOME.")
flush()
print("[AutoFarm] " .. VERSION .. " loaded — all OFF. INCOME + PREMIUM + BONUS + SPOTS + HOME.")
return function()
	setIncome(false)
	setPremium(false)
	setBonus(false)
end
end

local function initFishing()
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualInputManager = game:GetService("VirtualInputManager")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

-- Generation guard: a re-execute makes the old copy's
-- listeners and loops inert (they check this).
local scriptGen = (_G.FishingGen or 0) + 1
_G.FishingGen = scriptGen
local function isCurrent() return _G.FishingGen == scriptGen end

local function log(msg)
	print("[ROBASS] " .. tostring(msg))
end
-- ---------- remotes ----------
-- Nov 27 fix: the old code did ReplicatedStorage:WaitForChild("Fishing")
-- with NO timeout. In a game without a Fishing folder (e.g. the garden
-- game) that yields FOREVER, initFishing never returns, the Fishing
-- toggles never get created, AND the Plant inits after initFishing()
-- never run — both tabs show nothing. Bounded wait (5s) + early return.
local fishingFolder = nil
pcall(function()
	fishingFolder = ReplicatedStorage:WaitForChild("Fishing", 5)
end)
local fishingRemotes = nil
if fishingFolder then
	pcall(function()
		fishingRemotes = fishingFolder:WaitForChild("Remotes", 5)
	end)
end
local lakeTravel = nil
pcall(function()
	lakeTravel = ReplicatedStorage:FindFirstChild("LakeTravel")
end)
local castRemote = nil
if fishingRemotes then
	pcall(function()
		castRemote = fishingRemotes:WaitForChild("Cast", 5)
	end)
end
if not castRemote then log("WARNING: Fishing.Remotes.Cast not found - cast will fall back to the rod tool.") end
if not fishingRemotes then
	log("No Fishing remotes in this game — Fishing tab idle (Plant tab still loads).")
	return
end

-- Lure list from the game's own FishingConfig (28 lures).
local LURES = {
	"Crankbait", "Worm", "Frog", "ScramFrog", "Walker", "Popper",
	"Buzzbait", "Spinnerbait", "Senko", "Fluke", "Coike",
	"Chatterbait", "Jig", "ShakyHead", "Spoon", "CrappieMinnow",
	"CrappieGrub", "CrappieMarabou", "Swimbait", "Paddletail",
	"Jerkbait", "Glide", "Glide2", "Nightcrawler", "DoughBall",
	"LiveBluegill", "LiveShad", "LiveCarp",
}
local WATER_Y = 4
local CAST_DIST = 25
local OVERHAND_DIST = 110 -- MaxCast: aim at the farthest the rod can throw so the target sits well past the Overhand cutoff (82.5 studs = MinFrac 0.75 x MaxCast 110)
local CHARGE_HOLD = 0.6
-- ---------- state (declared BEFORE the GUI) ----------
local autoFish = false
local castLure = "Fluke"
-- Forward-declared: cast() is defined further down, but
-- the boat-cycle loop calls it. Without this, the loop
-- sees a nil global (v1.2 crash, line 312).
local cast
local fishState = "idle" -- idle | casting | lure | bite | fight | catch | lost
local lastCastAt = 0
local lastBiteAt = 0
local lureSince = 0
local reelHeld = false
-- Boat-only random spots: cast CASTS_PER_SPOT times at
-- a spot, then drive to a new random water spot.
local CASTS_PER_SPOT = 7 -- Daniel's number
local castCount = 0 -- casts done at the current spot
local BOAT_ID = "boat:Bass" -- Sleeter (Daniel owns this now; Langer X 500 is gone) -- Daniel's boat (Langer X 500, BassBoat) from the ppp1 shop catalog
local boatRemotes = nil -- filled lazily: BoatSpawn, EngineToggle, PowerPoleSet, TrollingMotorSet
-- ---------- helpers ----------
local function getPhase()
	return player:GetAttribute("FishingPhase")
end

local function findRod()
	local char = player.Character
	if char then
		local rod = char:FindFirstChild("Rod")
		if rod and rod:IsA("Tool") then return rod end
	end
	local bp = player:FindFirstChild("Backpack")
	if bp then
		local rod = bp:FindFirstChild("Rod")
		if rod and rod:IsA("Tool") then return rod end
	end
	return nil
end

-- Returns: rod tool, where it was found ("Character"/"Backpack"/nil).
local function locateRod()
	local char = player.Character
	if char then
		local r = char:FindFirstChild("Rod")
		if r and r:IsA("Tool") then return r, "Character" end
	end
	local bp = player:FindFirstChild("Backpack")
	if bp then
		local r = bp:FindFirstChild("Rod")
		if r and r:IsA("Tool") then return r, "Backpack" end
	end
	return nil, nil
end

local function equipRod()
	local rod = findRod()
	if not rod then return false end
	local char = player.Character
	if not char then return false end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then return false end
	if rod.Parent ~= char then
		pcall(function() hum:EquipTool(rod) end)
	end
	return true
end

-- VirtualInputManager mouse (FishReel = MouseButton1).
local function reelDown()
	if reelHeld then return end
	reelHeld = true
	pcall(function()
		VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
	end)
end
local function reelUp()
	if not reelHeld then return end
	reelHeld = false
	pcall(function()
		VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
	end)
end
local function reelTap()
	reelDown()
	task.wait(0.08)
	reelUp()
end

-- Realistic retrieve patterns per lure (v4.27). Each step is
-- {"reel", seconds} (hold the reel = pull the lure in),
-- {"twitch"} (quick tap = dart / hop / pop), or
-- {"pause", seconds} (let it sit, flutter, or sink).
-- Matched to how each bait is actually fished.
local RETRIEVES = {
	-- Jerkbaits (darts/jerk flag): twitch-twitch-pause, flutter on the pause.
	Fluke = {{"reel",0.4},{"pause",0.5},{"twitch"},{"pause",0.3},{"twitch"},{"pause",0.9}},
	Jerkbait = {{"reel",0.4},{"pause",0.5},{"twitch"},{"pause",0.3},{"twitch"},{"pause",0.9}},
	-- Senko: soft stickbait, bottom, sinks, NO jerk flag. Slow lift, long sink.
	Senko = {{"reel",0.3},{"pause",1.0},{"twitch"},{"pause",1.0}},
	-- Coike: bottom creature bait, NO jerk flag. Hop it like a jig.
	Coike = {{"reel",0.3},{"pause",0.8},{"twitch"},{"pause",0.8}},
	-- Walker: walk-the-dog, steady side-to-side twitches.
	Walker = {{"twitch"},{"pause",0.3},{"twitch"},{"pause",0.3},{"twitch"},{"pause",0.6}},
	-- Popper: pop, then a long pause for the rings to settle.
	Popper = {{"twitch"},{"pause",1.0},{"twitch"},{"pause",1.0}},
	-- Frogs: walk flag (not hop). Walk across the top, slower walk than the Walker.
	Frog = {{"twitch"},{"pause",0.4},{"twitch"},{"pause",0.4},{"twitch"},{"pause",0.6}},
	ScramFrog = {{"twitch"},{"pause",0.4},{"twitch"},{"pause",0.4},{"twitch"},{"pause",0.6}},
	-- Buzzbait: steady churn on top, needs constant speed.
	Buzzbait = {{"reel",1.5},{"pause",0.1},{"reel",1.5},{"pause",0.1}},
	-- Crankbait: steady wobble with a pause.
	Crankbait = {{"reel",1.0},{"pause",0.4},{"reel",1.0},{"pause",0.4}},
	-- Spinner / chatter: steady blade retrieve.
	Spinnerbait = {{"reel",1.2},{"pause",0.3},{"reel",1.2},{"pause",0.3}},
	Chatterbait = {{"reel",1.2},{"pause",0.3},{"reel",1.2},{"pause",0.3}},
	-- Jig / shaky: hop along the bottom (lift, drop).
	Jig = {{"reel",0.3},{"pause",0.8},{"reel",0.3},{"pause",0.8}},
	ShakyHead = {{"reel",0.3},{"twitch"},{"pause",0.8},{"reel",0.3},{"twitch"},{"pause",0.8}},
	-- Spoon: flutter on the retrieve.
	Spoon = {{"reel",0.9},{"pause",0.4},{"reel",0.9},{"pause",0.4}},
	-- Swimbait / paddletail: steady swim.
	Swimbait = {{"reel",1.0},{"pause",0.3},{"reel",1.0},{"pause",0.3}},
	Paddletail = {{"reel",1.0},{"pause",0.3},{"twitch"},{"pause",0.5}},
	-- Glide: AGGRESSIVE (Daniel Nov 16) - sharp twitches to make
	-- it dart side-to-side, short pauses, little steady reeling.
	Glide = {{"twitch"},{"pause",0.3},{"twitch"},{"pause",0.3},{"reel",0.4},{"pause",0.4}},
	Glide2 = {{"twitch"},{"pause",0.3},{"twitch"},{"pause",0.3},{"reel",0.4},{"pause",0.4}},
	-- Crappie jigs: slow, small hops.
	CrappieMinnow = {{"twitch"},{"pause",0.8},{"twitch"},{"pause",0.8}},
	CrappieGrub = {{"twitch"},{"pause",0.8},{"twitch"},{"pause",0.8}},
	CrappieMarabou = {{"twitch"},{"pause",0.8},{"twitch"},{"pause",0.8}},
	-- Worm: slow drag along the bottom.
	Worm = {{"reel",0.4},{"pause",0.8},{"reel",0.4},{"pause",0.8}},
	-- Live bait: mostly let it sit and swim on its own.
	Nightcrawler = {{"pause",1.5},{"twitch"},{"pause",1.5}},
	DoughBall = {{"pause",1.5},{"twitch"},{"pause",1.5}},
	LiveBluegill = {{"pause",1.5},{"twitch"},{"pause",1.5}},
	LiveShad = {{"pause",1.5},{"twitch"},{"pause",1.5}},
	LiveCarp = {{"pause",1.5},{"twitch"},{"pause",1.5}},
}

-- The selected lure lives on the player (an attribute whose
-- value is the lure name). Scan the attributes for a lure name
-- so the retrieve matches whatever Daniel has equipped, without
-- hardcoding the attribute name. Falls back to Fluke.
local lastLureLogged = nil
local function getCurrentLure()
	-- v4.32: the lure lives in the EquippedLure attribute
	-- (probe: EquippedLure=Glide2, LureCast=Glide2). Read it
	-- directly first. The old scan returned "Fluke" because
	-- LureSpin=Fluke is also an attribute and Fluke sorts
	-- before Glide2 in the LURES list.
	local function isLure(v)
		if type(v) ~= "string" then return nil end
		for _, name in ipairs(LURES) do
			if v == name then return name end
		end
		return nil
	end
	local eq = isLure(player:GetAttribute("EquippedLure"))
	if eq then return eq end
	local cast = isLure(player:GetAttribute("LureCast"))
	if cast then return cast end
	local function matchIn(attrs)
		if type(attrs) ~= "table" then return nil end
		for _, name in ipairs(LURES) do
			for _, v in pairs(attrs) do
				if v == name then return name end
			end
		end
		for _, name in ipairs(LURES) do
			for _, v in pairs(attrs) do
				if type(v) == "string" and string.find(string.lower(v), string.lower(name), 1, true) then
					return name
				end
			end
		end
		return nil
	end
	local found = matchIn(player:GetAttributes())
	if found then return found end
	local rod = findRod()
	if rod then
		found = matchIn(rod:GetAttributes())
		if found then return found end
	end
	return "Fluke"
end

-- Run one retrieve cycle for the equipped lure. Each step checks
-- the phase first so a bite ends the retrieve at once and the
-- fast loop can hook/fight cleanly.
local function workLure()
	local lure = getCurrentLure()
	if lure ~= lastLureLogged then
		lastLureLogged = lure
		log("Working lure: " .. lure)
	end
	local pat = RETRIEVES[lure] or RETRIEVES.Fluke
	for _, step in ipairs(pat) do
		if getPhase() ~= "lure" then return end
		local kind, t = step[1], step[2]
		if kind == "reel" then
			reelDown()
			task.wait(t)
			reelUp()
		elseif kind == "twitch" then
			reelTap()
		elseif kind == "pause" then
			task.wait(t)
		end
	end
end

-- Tension 0-1 read off the FishingHud tension bar fill.
local function readTension()
	local pg = player:FindFirstChild("PlayerGui")
	if not pg then return nil end
	local hud = pg:FindFirstChild("FishingHud")
	if not hud then return nil end
	for _, d in ipairs(hud:GetDescendants()) do
		if d:IsA("Frame") then
			local sz = d.Size
			if sz.X.Offset == 34 and sz.Y.Offset == 280 then
				for _, child in ipairs(d:GetChildren()) do
					if child:IsA("Frame") then
						return child.Size.Y.Scale
					end
				end
			end
		end
	end
	return nil
end

local function travelTo(lakeId, launchId)
	if not lakeTravel then
		log("LakeTravel remote not found.")
		return
	end
	local ok, res = pcall(function()
		return lakeTravel:InvokeServer("travel", lakeId, launchId)
	end)
	if ok and type(res) == "table" then
		if res.ok then
			log("Travelling to " .. lakeId .. " (" .. launchId .. ").")
		else
			log("Travel failed: " .. tostring(res.msg))
		end
	else
		log("Travel call failed: " .. tostring(res))
	end
end
-- ---------- full bright (weather + light, combined) ----------
local fullBrightOn = false
local savedLighting = nil -- game's own values, restored on off
local savedManual = nil -- Weather Manual + Name, restored on off
local savedCloudsEnabled = nil

-- The game's own "clear" weather preset, from
-- ReplicatedStorage.Weather.WeatherConfig (Daniel's
-- weather_18_o0gp.txt, Nov 14). "sunny" and "sun"
-- are aliases for "clear" in PresetAliases.
local WEATHER_CLEAR = { Cloud = 0, Rain = 0, Storm = 0, Fog = 0, Wind = 0.15 }

-- The game's own sunny skybox, from the sky probe
-- (Nov 14): Sky "sunflowers_puresky". FULL BRIGHT
-- pins these textures so a dark/stormy skybox the
-- controller swaps in never sticks.
local SUNNY_SKYBOX = {
	Bk = "rbxassetid://135797503528887",
	Dn = "rbxassetid://101989889392946",
	Ft = "rbxassetid://119185236369094",
	Lf = "rbxassetid://89725818405333",
	Rt = "rbxassetid://130541977744930",
	Up = "rbxassetid://90262192533927",
}

-- Set the weather state to the clear preset. The
-- weather controller reads these attributes to
-- render rain / storms / chop / wind / clouds /
-- fog. Cloud + Fog may not be attributes the game
-- reads, but SetAttribute creates them harmlessly
-- if they are not, and if it does read them it gets
-- the clear values. Chop is derived from (time,
-- Wind, Storm) by the config's chopLevel, but the
-- folder carries it as an attribute - calm water
-- for a clear day.
local function applyClearWeather()
	local w = ReplicatedStorage:FindFirstChild("Weather")
	if w then
		if savedManual == nil then
			savedManual = {
				Manual = w:GetAttribute("Manual"),
				Name = w:GetAttribute("Name"),
			}
		end
		pcall(function() w:SetAttribute("Rain", WEATHER_CLEAR.Rain) end)
		pcall(function() w:SetAttribute("Storm", WEATHER_CLEAR.Storm) end)
		pcall(function() w:SetAttribute("Wind", WEATHER_CLEAR.Wind) end)
		pcall(function() w:SetAttribute("Cloud", WEATHER_CLEAR.Cloud) end)
		pcall(function() w:SetAttribute("Fog", WEATHER_CLEAR.Fog) end)
		pcall(function() w:SetAttribute("Chop", 0) end)
		-- Manual override: tell the weather controller
		-- itself to run the clear preset, instead of
		-- re-applying the server's weather over the pin.
		-- Manual is set to the preset key "clear" (a
		-- non-empty string is truthy if Manual is a
		-- flag, and the right key if it holds the
		-- preset); Name is "Clear", the DayTypes name.
		pcall(function() w:SetAttribute("Manual", "clear") end)
		pcall(function() w:SetAttribute("Name", "Clear") end)
	end
end

local function restoreManual()
	local w = ReplicatedStorage:FindFirstChild("Weather")
	if w and savedManual then
		pcall(function()
			if savedManual.Manual == nil then
				w:SetAttribute("Manual", nil)
			else
				w:SetAttribute("Manual", savedManual.Manual)
			end
		end)
		pcall(function()
			if savedManual.Name == nil then
				w:SetAttribute("Name", nil)
			else
				w:SetAttribute("Name", savedManual.Name)
			end
		end)
		savedManual = nil
	end
end

local function applyFullBright()
	local L = game:GetService("Lighting")
	if not savedLighting then
		savedLighting = {
			Brightness = L.Brightness,
			ClockTime = L.ClockTime,
			FogEnd = L.FogEnd,
			FogStart = L.FogStart,
			GlobalShadows = L.GlobalShadows,
			OutdoorAmbient = L.OutdoorAmbient,
			Ambient = L.Ambient,
			ExposureCompensation = L.ExposureCompensation,
			ColorShift_Top = L.ColorShift_Top,
			ColorShift_Bottom = L.ColorShift_Bottom,
			EnvironmentDiffuseScale = L.EnvironmentDiffuseScale,
			EnvironmentSpecularScale = L.EnvironmentSpecularScale,
			GeographicLatitude = L.GeographicLatitude,
		}
	end
	-- Clear weather: the game's own "clear" preset,
	-- so the weather controller renders a clear day.
	applyClearWeather()
	-- Brightness 3 (above the usual 2 cap), midday sun
	-- Sunny day, middle ground (v4.17): v4.16's
	-- natural values were too dim and the dark sky
	-- showed through; v4.15's maxed values blew it
	-- out white. Now: brighter than v4.16 so the sun
	-- reads, dimmer than v4.15 so nothing clips.
	-- Shadows stay on for depth.
	L.Brightness = 2.5
	L.ClockTime = 14
	L.FogEnd = 100000
	L.FogStart = 0
	L.GlobalShadows = true
	L.OutdoorAmbient = Color3.fromRGB(215, 225, 235)
	L.Ambient = Color3.fromRGB(200, 215, 230)
	L.ExposureCompensation = 0.25
	L.ColorShift_Top = Color3.fromRGB(255, 248, 235)
	L.ColorShift_Bottom = Color3.fromRGB(60, 75, 90)
	L.EnvironmentDiffuseScale = 0.75
	L.EnvironmentSpecularScale = 1
	-- Sunny sky: clouds off, clear blue atmosphere,
	-- sun shown, no stars. (Clouds state saved once.)
	local terrain = workspace:FindFirstChild("Terrain")
	local clouds = terrain and terrain:FindFirstChildOfClass("Clouds")
	if clouds then
		if savedCloudsEnabled == nil then savedCloudsEnabled = clouds.Enabled end
		clouds.Enabled = false
	end
	local atm = L:FindFirstChildOfClass("Atmosphere")
	if atm then
		if savedLighting.Atmosphere == nil then
			savedLighting.Atmosphere = {
				Density = atm.Density,
				Haze = atm.Haze,
				Glare = atm.Glare,
				Color = atm.Color,
			}
		end
		pcall(function() atm.Density = 0 end)
		pcall(function() atm.Haze = 0 end)
		pcall(function() atm.Glare = 0 end)
		pcall(function() atm.Color = Color3.fromRGB(135, 206, 235) end)
	end
	local sky = L:FindFirstChildOfClass("Sky")
	if sky then
		if savedLighting.Sky == nil then
			savedLighting.Sky = {
				StarCount = sky.StarCount,
				CelestialBodiesShown = sky.CelestialBodiesShown,
				SkyboxBk = sky.SkyboxBk,
				SkyboxDn = sky.SkyboxDn,
				SkyboxFt = sky.SkyboxFt,
				SkyboxLf = sky.SkyboxLf,
				SkyboxRt = sky.SkyboxRt,
				SkyboxUp = sky.SkyboxUp,
			}
		end
		pcall(function() sky.StarCount = 0 end)
		pcall(function() sky.CelestialBodiesShown = true end)
		-- Pin the sunny skybox itself. The weather
		-- controller can swap these textures to a dark
		-- set, and nothing else in the pin fixes that
		-- (v4.22's dark sky with FULL BRIGHT on).
		pcall(function() sky.SkyboxBk = SUNNY_SKYBOX.Bk end)
		pcall(function() sky.SkyboxDn = SUNNY_SKYBOX.Dn end)
		pcall(function() sky.SkyboxFt = SUNNY_SKYBOX.Ft end)
		pcall(function() sky.SkyboxLf = SUNNY_SKYBOX.Lf end)
		pcall(function() sky.SkyboxRt = SUNNY_SKYBOX.Rt end)
		pcall(function() sky.SkyboxUp = SUNNY_SKYBOX.Up end)
	end
end

local function restoreLighting()
	local L = game:GetService("Lighting")
	if savedLighting then
		L.Brightness = savedLighting.Brightness
		L.ClockTime = savedLighting.ClockTime
		L.FogEnd = savedLighting.FogEnd
		L.FogStart = savedLighting.FogStart
		L.GlobalShadows = savedLighting.GlobalShadows
		L.OutdoorAmbient = savedLighting.OutdoorAmbient
		L.Ambient = savedLighting.Ambient
		pcall(function() L.ExposureCompensation = savedLighting.ExposureCompensation end)
		pcall(function() L.ColorShift_Top = savedLighting.ColorShift_Top end)
		pcall(function() L.ColorShift_Bottom = savedLighting.ColorShift_Bottom end)
		pcall(function() L.EnvironmentDiffuseScale = savedLighting.EnvironmentDiffuseScale end)
		pcall(function() L.EnvironmentSpecularScale = savedLighting.EnvironmentSpecularScale end)
		pcall(function() L.GeographicLatitude = savedLighting.GeographicLatitude end)
		if savedLighting.Atmosphere then
			local atm = L:FindFirstChildOfClass("Atmosphere")
			if atm then
				pcall(function() atm.Density = savedLighting.Atmosphere.Density end)
				pcall(function() atm.Haze = savedLighting.Atmosphere.Haze end)
				pcall(function() atm.Glare = savedLighting.Atmosphere.Glare end)
				pcall(function() atm.Color = savedLighting.Atmosphere.Color end)
			end
		end
		if savedLighting.Sky then
			local sky = L:FindFirstChildOfClass("Sky")
			if sky then
				pcall(function() sky.StarCount = savedLighting.Sky.StarCount end)
				pcall(function() sky.CelestialBodiesShown = savedLighting.Sky.CelestialBodiesShown end)
				pcall(function() sky.SkyboxBk = savedLighting.Sky.SkyboxBk end)
				pcall(function() sky.SkyboxDn = savedLighting.Sky.SkyboxDn end)
				pcall(function() sky.SkyboxFt = savedLighting.Sky.SkyboxFt end)
				pcall(function() sky.SkyboxLf = savedLighting.Sky.SkyboxLf end)
				pcall(function() sky.SkyboxRt = savedLighting.Sky.SkyboxRt end)
				pcall(function() sky.SkyboxUp = savedLighting.Sky.SkyboxUp end)
			end
		end
		-- Clouds + manual weather: FULL BRIGHT is the
		-- only weather toggle now, so turning it off
		-- hands both back to the game.
		local terrain = workspace:FindFirstChild("Terrain")
		local clouds = terrain and terrain:FindFirstChildOfClass("Clouds")
		if clouds and savedCloudsEnabled ~= nil then
			clouds.Enabled = savedCloudsEnabled
		end
		restoreManual()
	end
end

-- Rain particle emitters, every 1s while FULL
-- BRIGHT is on. A full workspace scan is too
-- expensive every frame, so this stays on a timer.
local function disableRainEmitters()
	for _, inst in ipairs(workspace:GetDescendants()) do
		if inst:IsA("ParticleEmitter") and inst.Name:lower():find("rain") then
			pcall(function() inst.Enabled = false end)
		end
	end
end

-- Pin FULL BRIGHT every frame. The game
-- fights back on its own loop, so a 1s re-apply left
-- gaps where the weather / dim light came back.
-- RenderStepped runs right before the frame renders
-- (so the frame shows our values); Heartbeat is the
-- backup. Only runs while a toggle is on.
local function pinFrame()
	if isCurrent() and fullBrightOn then pcall(applyFullBright) end
end
RunService.RenderStepped:Connect(pinFrame)
RunService.Heartbeat:Connect(pinFrame)

-- Rain emitters: re-disable every 1s.
task.spawn(function()
	while isCurrent() do
		task.wait(1)
		if fullBrightOn then pcall(disableRainEmitters) end
	end
end)
-- ---------- boat HUD hide/show ----------
-- The game's boat menu (speed, throttle slider, TRIM /
-- JACK, POLES / LIGHTS / VIEW, "START engine · Stick
-- drive + steer ..." hint) covers the screen while the
-- bot drives. Find it by its "START engine" hint text,
-- walk up to the top panel under the ScreenGui, and
-- hide just that panel. Hiding it does not affect
-- driving - the bot drives through the VehicleSeat,
-- not the menu.
local boatHudGui = nil
local boatHudHidden = false

-- Read a GuiObject's text as a guaranteed string.
-- Reading .Text off some CoreGui labels (the chat UI)
-- does not return a string in Delta, and calling
-- :find on that value crashes. This returns "" unless
-- the value really is a string, and falls back to a
-- TextLabel's text for image buttons - searched at
-- ANY depth, because the round boat buttons nest
-- their label inside a Frame, not as a direct
-- child (v4.19 left them visible for exactly this).
local function getGuiText(gui)
	local ok, v = pcall(function() return gui.Text end)
	if ok and type(v) == "string" and v ~= "" then return v end
	local found = ""
	pcall(function()
		for _, d in ipairs(gui:GetDescendants()) do
			if d:IsA("TextLabel") then
				local ok2, v2 = pcall(function() return d.Text end)
				if ok2 and type(v2) == "string" and v2 ~= "" then
					found = v2
					break
				end
			end
		end
	end)
	return found
end

-- Find every ScreenGui (PlayerGui + CoreGui) that holds
-- ANY boat HUD marker. The boat HUD is not one panel:
-- the hint bar + SpeedPanel live in PlayerGui, while
-- the round buttons are ContextActionService touch
-- buttons in their OWN CoreGui screen - so the finder
-- has to match those too, or the hide never walks
-- them (v4.20's miss).
local function findBoatHudScreens()
	local screens = {}
	local roots = {}
	local pg = player:FindFirstChild("PlayerGui")
	if pg then table.insert(roots, pg) end
	local cg = nil
	pcall(function() cg = game:GetService("CoreGui") end)
	if cg then table.insert(roots, cg) end
	-- Case-insensitive: the round buttons say "Trim",
	-- not "TRIM", and "Jack" / "Poles" have no other
	-- marker. ("view" / "start" / "stop" are left out
	-- - too generic, they would match non-boat UI.)
	local markers = { "START engine", "Jump get out", "TRIM", "MPH", "Wind", "Neutral", "jack", "poles" }
	-- Count DISTINCT markers per ScreenGui. A real boat HUD
	-- screen holds several (hint panel: START engine + MPH +
	-- Wind + Neutral; round buttons: Jack + Trim + Poles).
	-- A single coincidental match (e.g. "Wind" inside
	-- "Window" in Delta's UI) must NOT qualify a screen.
	-- So a screen only counts with 2+ distinct markers.
	-- Rayfield and Delta UI are also excluded by name.
	local hitCount = {}
	local hitList = {}
	for _, marker in ipairs(markers) do
		for _, root in ipairs(roots) do
			local ok, descs = pcall(function() return root:GetDescendants() end)
			if ok and descs then
				for _, gui in ipairs(descs) do
					if gui:IsA("TextLabel") or gui:IsA("TextButton") or gui:IsA("ImageButton") then
						local t = getGuiText(gui)
						if t:lower():find(marker:lower(), 1, true) then
							local node = gui
							while node and not node:IsA("ScreenGui") do
								node = node.Parent
							end
							if node then
								local nname = ""
								pcall(function() nname = node.Name or "" end)
								local nlow = nname:lower()
								-- NEVER treat the Rayfield menu or
								-- Delta's own UI as a boat HUD screen.
								-- Both live in CoreGui, and one of
								-- their labels can match a boat marker,
								-- which used to hide their buttons.
								if not nlow:find("rayfield", 1, true) and not nlow:find("delta", 1, true) then
									local key = tostring(node)
									if not hitCount[key] then
										hitCount[key] = {}
										table.insert(hitList, node)
									end
									hitCount[key][marker] = true
								end
							end
						end
					end
				end
			end
		end
	end
	for _, node in ipairs(hitList) do
		local n = 0
		for _ in pairs(hitCount[tostring(node)]) do n = n + 1 end
		if n >= 2 then
			table.insert(screens, node)
			local nm = ""
			pcall(function() nm = node.Name or "" end)
			log("BOAT HUD: found screen " .. nm .. " (" .. n .. " markers).")
		end
	end
	return screens
end

-- Keep the old name for the hide function: it now returns
-- the first boat HUD ScreenGui (for logging), but the
-- hide itself walks every screen found.
local function findBoatHud()
	local screens = findBoatHudScreens()
	return screens[1]
end

-- What the selective hide changed, so show restores
-- exactly that and nothing else. (The old show set
-- Visible=true on every descendant of the boat HUD
-- screens, which re-opened game menus the game itself
-- had hidden.)
local boatHudHiddenList = {}

-- Does this GuiObject (or any of its descendants) hold
-- a "keep" element - the View button or the Start
-- button? The hint text is hidden now (v4.22), so it
-- no longer counts as a keep element.
local function hudHasKeep(gui)
	for _, d in ipairs(gui:GetDescendants()) do
		if d:IsA("TextButton") or d:IsA("ImageButton") then
			local t = getGuiText(d)
			local low = t:lower()
			local nm = ""
			pcall(function() nm = d.Name or "" end)
			local nlow = nm:lower()
			if low:find("view") or low:find("start") or nlow:find("view") or nlow:find("start") then
				return true
			end
		end
	end
	return false
end

-- Selective boat HUD hide: hide every button and label
-- EXCEPT the View and Start buttons, across every
-- ScreenGui that holds a boat marker. The hint text
-- is hidden outright now (v4.22); the View and Start
-- round buttons stay.
local function setBoatHudHidden(hidden)
	local screens = findBoatHudScreens()
	if #screens == 0 then
		log("BOAT HUD: could not find the boat menu. Get in the boat first, then press again.")
		return false
	end
	if not hidden then
		-- Show: restore ONLY what the hide changed.
		-- Nothing else is touched, so no other menu
		-- can pop open.
		for _, gui in ipairs(boatHudHiddenList) do
			pcall(function() gui.Visible = true end)
		end
		boatHudHiddenList = {}
		boatHudHidden = false
		log("BOAT HUD: shown (only the hidden parts restored).")
		return true
	end
	-- Hide: walk every descendant of every boat HUD screen,
	-- recording everything we change.
	boatHudHiddenList = {}
	for _, hud in ipairs(screens) do
		for _, gui in ipairs(hud:GetDescendants()) do
			if gui:IsA("TextLabel") then
				local t = getGuiText(gui)
				if t:find("START", 1, true) and t:find("engine", 1, true) then
					-- Hide the hint text outright (v4.22).
					-- (Matches just START + engine, so a
					-- spacing difference does not miss it.)
					pcall(function() gui.Visible = false end)
					table.insert(boatHudHiddenList, gui)
				elseif t:find("MPH", 1, true) or t:find("TRIM", 1, true) or t:find("JACK", 1, true) or t:find("Wind", 1, true) or t:find("Neutral", 1, true) or t:find("Stick drive", 1, true) or t:find("Jump get out", 1, true) or t:find("POLES", 1, true) or t:find("LIGHTS", 1, true) then
					pcall(function() gui.Visible = false end)
					table.insert(boatHudHiddenList, gui)
				end
			elseif gui:IsA("TextButton") or gui:IsA("ImageButton") then
				-- Keep the View (and any Start) button; hide
				-- the rest. Kept by text OR by Name, so View
				-- survives even if its text is unreadable. A
				-- button whose text AND name say nothing is a
				-- boat control (Jack / Trim / Poles / Stop),
				-- not View, so it is hidden - the old rule
				-- left unreadable buttons alone and that is
				-- why they stayed on screen in v4.19.
				local label = getGuiText(gui)
				local low = label:lower()
				local nm = ""
				pcall(function() nm = gui.Name or "" end)
				local nlow = nm:lower()
				if not low:find("view") and not low:find("start") and not nlow:find("view") and not nlow:find("start") then
					pcall(function() gui.Visible = false end)
					table.insert(boatHudHiddenList, gui)
				end
			end
		end
		-- Hide the speed panel container by name, but only
		-- when it holds no keep element, so the View /
		-- Start button can never be hidden by accident.
		for _, gui in ipairs(hud:GetDescendants()) do
			if gui.Name == "SpeedPanel" and gui:IsA("GuiObject") and not hudHasKeep(gui) then
				pcall(function() gui.Visible = false end)
				table.insert(boatHudHiddenList, gui)
			end
		end
	end
	boatHudHidden = true
	local names = {}
	for _, h in ipairs(screens) do table.insert(names, h.Name) end
	log("BOAT HUD: hidden except View + Start buttons (" .. table.concat(names, ", ") .. ").")
	return true
end
-- ---------- NOCLIP (v4.25) ----------
-- While on, every physics step sets CanCollide=false on every
-- BasePart of the character, so you walk through walls, fences,
-- trees and the pier instead of getting stuck on them. The
-- Humanoid's own floor-following keeps you on the ground.
-- Turning it off restores normal collision.
local noclipOn = false
local noclipConn = nil
local function setNoclip(on)
	noclipOn = on
	if on then
		if noclipConn then noclipConn:Disconnect() end
		noclipConn = RunService.Stepped:Connect(function()
			local char = player.Character
			if char then
				for _, p in ipairs(char:GetDescendants()) do
					if p:IsA("BasePart") then
						p.CanCollide = false
					end
				end
			end
		end)
	else
		if noclipConn then
			noclipConn:Disconnect()
			noclipConn = nil
		end
		local char = player.Character
		if char then
			for _, p in ipairs(char:GetDescendants()) do
				if p:IsA("BasePart") then
					p.CanCollide = true
				end
			end
		end
	end
end
-- No Status / Tension / feed labels on the GUI any
-- more (v4.23 - just 3 toggles). Status and feed
-- lines still print to the Delta console via log(),
-- so debugging from a console screenshot still
-- works; the tension readout is dropped (it fired
-- every fight tick and would flood the console).
local function setStatus(text)
	log("Status: " .. tostring(text))
end
local function setTension(text)
end
local function feedAdd(text, color)
	log(tostring(text))
end
-- ---------- boat driving ----------
-- The probe proved: Workspace.PlayerBoats.Boat_<name>,
-- DriveSeat is a VehicleSeat. Casting is BLOCKED while
-- seated, so the bot boards, drives, gets out, fishes.
-- The seat is named "DriveSeat", NOT "DriverSeat" -
-- v3.6 looked for "DriverSeat" and got nil, so it
-- bailed and never boarded. Find the driver's seat by
-- class first (the boat has exactly one VehicleSeat),
-- then by name ("DriveSeat", then "DriverSeat").
local function findBoat()
	local folder = workspace:FindFirstChild("PlayerBoats")
	if not folder then return nil, nil end
	local boat = folder:FindFirstChild("Boat_" .. player.Name)
	if not boat then return nil, nil end
	local seat = nil
	for _, d in ipairs(boat:GetDescendants()) do
		if d:IsA("VehicleSeat") then seat = d break end
	end
	if not seat then seat = boat:FindFirstChild("DriveSeat") end
	if not seat then seat = boat:FindFirstChild("DriverSeat") end
	if not seat then return boat, nil end
	if not seat:IsA("Seat") then return boat, nil end
	return boat, seat
end

local function isSeatedInBoat(seat)
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not hum or not seat then return false end
	return hum.SeatPart == seat
end

local function findBoatSeatPrompt(seat)
	-- The Drive prompt is DriveSeat.SitPrompt
	-- (ActionText "Drive", Enabled = true). Do not
	-- depend on the BoatSeatPrompt tag alone: prefer
	-- ANY ProximityPrompt parented to the seat itself,
	-- then one with ActionText "Drive", then the tag.
	local boat = seat:FindFirstAncestorWhichIsA("Model")
	if not boat then return nil end
	for _, d in ipairs(boat:GetDescendants()) do
		if d:IsA("ProximityPrompt") and d.Parent == seat then
			return d
		end
	end
	for _, d in ipairs(boat:GetDescendants()) do
		if d:IsA("ProximityPrompt") and d.ActionText == "Drive" then
			return d
		end
	end
	local CollectionService = game:GetService("CollectionService")
	local prompts = {}
	pcall(function()
		prompts = CollectionService:GetTagged("BoatSeatPrompt")
	end)
	for _, pr in ipairs(prompts) do
		if pr:IsA("ProximityPrompt") then
			local pb = pr.Parent and pr.Parent:FindFirstAncestorWhichIsA("Model")
			if pb == boat then return pr end
		end
	end
	return nil
end

local function boardBoat(seat)
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not hum or not hrp or not seat then return false end
	if isSeatedInBoat(seat) then return true end
	log("BOAT: walking to the boat (" .. seat.Name .. " is " .. math.floor((hrp.Position - seat.Position).Magnitude) .. " studs away).")
	-- Walk to the boat on foot (no teleport). The boat is
	-- at the dock; walk until close to the DriverSeat
	-- (within 10 studs, inside the Drive prompt's range),
	-- then board. MoveTo is re-issued every 2s (it times
	-- out after 8s). The seat is over water, so the walk
	-- stops at the water's edge (or wades the shallows).
	local waited = 0
	while waited < 40 do
		if isSeatedInBoat(seat) then return true end
		local dist = (hrp.Position - seat.Position).Magnitude
		if dist <= 10 then break end
		pcall(function() hum:MoveTo(seat.Position) end)
		task.wait(2)
		waited = waited + 2
	end
	-- Board via the game's own Drive prompt. The spawn
	-- message says "Walk up to the wheel and use Drive
	-- to get in!" - the BoatSeatPrompt is the boarding
	-- mechanism; seat:Sit alone does not seat the
	-- humanoid in this boat.
	local prompt = findBoatSeatPrompt(seat)
	if prompt then
		log("BOAT: firing the Drive prompt to board.")
		pcall(function() fireproximityprompt(prompt) end)
		waited = 0
		while not isSeatedInBoat(seat) and waited < 3 do
			task.wait(0.2)
			waited = waited + 0.2
		end
		if isSeatedInBoat(seat) then return true end
		log("BOAT: Drive prompt did not seat - trying Sit.")
	else
		log("BOAT: no Drive prompt found on this boat - trying Sit.")
	end
	pcall(function() seat:Sit(hum) end)
	waited = 0
	while not isSeatedInBoat(seat) and waited < 3 do
		task.wait(0.2)
		waited = waited + 0.2
	end
	if isSeatedInBoat(seat) then return true end
	-- The walk did not get close enough (boat too far
	-- from shore). Step onto the seat as a fallback so
	-- the run is not stuck; the walk + Drive prompt is
	-- the normal path.
	log("BOAT: could not board - stepping onto the seat.")
	pcall(function()
		hrp.CFrame = CFrame.new(seat.Position + Vector3.new(0, 2, 0))
	end)
	task.wait(0.3)
	pcall(function() seat:Sit(hum) end)
	waited = 0
	while not isSeatedInBoat(seat) and waited < 3 do
		task.wait(0.2)
		waited = waited + 0.2
	end
	return isSeatedInBoat(seat)
end

local function leaveBoat()
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not hum then return false end
	pcall(function()
		hum.Sit = false
		hum.Jump = true
	end)
	local waited = 0
	while hum.SeatPart ~= nil and waited < 2 do
		task.wait(0.2)
		waited = waited + 0.2
	end
	return hum.SeatPart == nil
end

-- Steer the boat to a water target. Uses Humanoid:Move
-- (world-space) in a loop; the VehicleSeat turns the
-- MoveDirection into Throttle/Steer. Returns true if it
-- got within 15 studs, false on timeout (60s).
local function driveBoatTo(target)
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local _, seat = findBoat()
	if not hum or not seat then return false end
	if not isSeatedInBoat(seat) then return false end
	local start = os.clock()
	while os.clock() - start < 60 do
		if not isSeatedInBoat(seat) then return false end
		local boatPos = seat.Position
		local toTarget = target - boatPos
		toTarget = Vector3.new(toTarget.X, 0, toTarget.Z)
		local dist = toTarget.Magnitude
		if dist <= 15 then
			pcall(function() hum:Move(Vector3.new(0, 0, 0), false) end)
			return true
		end
		local dir = toTarget.Unit
		-- Boat heading and right (horizontal).
		local fwd = seat.CFrame.LookVector
		fwd = Vector3.new(fwd.X, 0, fwd.Z)
		if fwd.Magnitude < 0.01 then fwd = Vector3.new(0, 0, -1) else fwd = fwd.Unit end
		local right = Vector3.new(-fwd.Z, 0, fwd.X)
		local forwardDot = dir:Dot(fwd)
		local rightDot = dir:Dot(right)
		local steer = math.clamp(rightDot * 2, -1, 1)
		-- Keep moving forward so the boat turns; ease off
		-- when the target is behind (turn in place).
		local throttle = forwardDot >= 0 and 0.7 or 0.3
		local move = fwd * throttle + right * steer
		pcall(function() hum:Move(move, false) end)
		task.wait(0.15)
	end
	pcall(function() hum:Move(Vector3.new(0, 0, 0), false) end)
	return false
end

-- Water point 40 studs out from a land spot (for the
-- boat to stop at). Scans 8 directions for water.
local function getBoatRemotes()
	if boatRemotes then return boatRemotes end
	-- Wait for the Boats folder + remotes to stream in
	-- (FindFirstChild returns nil if they are not here
	-- yet). Direct path: ReplicatedStorage.Boats.*.
	local folder = nil
	pcall(function()
		folder = ReplicatedStorage:WaitForChild("Boats", 5)
	end)
	if not folder then
		log("BOAT: ReplicatedStorage.Boats not found after 5s.")
		return nil
	end
	local function rem(name)
		local r = nil
		pcall(function() r = folder:WaitForChild(name, 5) end)
		return r
	end
	boatRemotes = {
		spawn = rem("BoatSpawn"),
		engine = rem("EngineToggle"),
		poles = rem("PowerPoleSet"),
		tm = rem("TrollingMotorSet"),
	}
	return boatRemotes
end

-- Spawn the boat if it is not out. Returns the boat model or nil.
local function ensureBoatSpawned()
	local boat, seat = findBoat()
	if boat and seat then return boat end
	-- The game's own spawner reads the SpawnedBoat player
	-- attribute (bb9:1117) to know a boat is out - it
	-- never spawns a duplicate. If the attribute is set,
	-- the boat is already out; wait for the model + seat
	-- instead of invoking spawn again.
	local spawned = nil
	pcall(function() spawned = player:GetAttribute("SpawnedBoat") end)
	if spawned ~= nil then
		log("BOAT: SpawnedBoat is set (" .. tostring(spawned) .. ") - boat already out, waiting for it to appear.")
		local waited = 0
		while waited < 10 do
			task.wait(0.5)
			waited = waited + 0.5
			boat, seat = findBoat()
			if boat and seat then return boat end
		end
		log("BOAT: boat is out (attribute set) but no model/seat after 10s - trying spawn as a respawn.")
	end
	-- Daniel's exact spawn call (from the game's own
	-- BoatSpawnerClient):
	--   local args = { [1] = "spawn", [2] = "boat:Bass" }
	--   ReplicatedStorage.Boats.BoatSpawn:InvokeServer(unpack(args))
	local boats = ReplicatedStorage:FindFirstChild("Boats")
	local spawnRemote = boats and boats:FindFirstChild("BoatSpawn")
	if not spawnRemote then
		log("BOAT: no ReplicatedStorage.Boats.BoatSpawn - cannot spawn.")
		return nil
	end
	log("BOAT: spawning " .. BOAT_ID .. "… (BoatSpawn is a " .. tostring(spawnRemote.ClassName) .. ")")
	local args = { [1] = "spawn", [2] = BOAT_ID }
	local ok, res = pcall(function()
		return spawnRemote:InvokeServer(unpack(args))
	end)
	if ok and type(res) == "table" and res.ok then
		log("BOAT: spawn ok (" .. tostring(res.msg) .. ").")
	else
		log("BOAT: spawn failed: " .. tostring(ok and res and res.msg or res))
		return nil
	end
	-- Wait for the boat model + seat to appear.
	local waited = 0
	while waited < 10 do
		task.wait(0.5)
		waited = waited + 0.5
		boat, seat = findBoat()
		if boat and seat then return boat end
	end
	log("BOAT: spawned but no model/seat found after 10s.")
	return nil
end

-- Engine on (it is a toggle - only fire when it is off).
local function ensureEngineOn(boat)
	if not boat then return false end
	local rem = getBoatRemotes()
	if not rem or not rem.engine then return false end
	if boat:GetAttribute("EngineOn") == true then return true end
	pcall(function() rem.engine:FireServer(boat) end)
	task.wait(1)
	local on = boat:GetAttribute("EngineOn") == true
	log("BOAT: engine " .. (on and "ON." or "did NOT turn on (EngineOn still false)."))
	return on
end

-- Release any hold (poles up, TM lock off + stowed) before driving.
local function releaseBoatHold(boat)
	if not boat then return end
	local rem = getBoatRemotes()
	if not rem then return end
	if rem.poles then pcall(function() rem.poles:FireServer(boat, false) end) end
	if rem.tm then
		pcall(function() rem.tm:FireServer(boat, "lock", false) end)
		pcall(function() rem.tm:FireServer(boat, "deploy", false) end)
	end
end

-- Hold the boat on the spot with TM Spot-Lock (any depth).
-- Returns true if the TMLock attribute reads true after firing.
local function holdBoatPosition(boat)
	if not boat then return false end
	local rem = getBoatRemotes()
	if not rem or not rem.tm then return false end
	pcall(function() rem.tm:FireServer(boat, "deploy", true) end)
	task.wait(2.5) -- DeployTime 2.2s
	pcall(function() rem.tm:FireServer(boat, "lock", true) end)
	task.wait(0.5)
	local locked = boat:GetAttribute("TMLock") == true
	log("BOAT: Spot-Lock " .. (locked and "ON (holding within ~1.5 studs)." or "fired but TMLock did not read true - the boat may drift."))
	return locked
end

-- Is the point (x, z) over water? Raycast straight
-- down and accept any hit whose Material is Water.
-- This uses the rod tool's own aimPoint filter: an
-- INCLUDE filter of Terrain + Map.SneadsPark only.
-- That ignores trees, docks, roofs and anything else
-- above the water, so the ray goes straight to the
-- water surface. (v3.6 used an Exclude filter - hit
-- everything - so a tree or dock above the lake made
-- it return false even with water right underneath.)
-- The lake water is a water Part under SneadsPark, not
-- Terrain water, so both Terrain water and water Parts
-- count here, same as the rod tool's own check.
local function isWaterAt(x, z)
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Include
	local incl = { workspace.Terrain }
	local map = workspace:FindFirstChild("Map")
	local park = map and map:FindFirstChild("SneadsPark")
	if park then table.insert(incl, park) end
	params.FilterDescendantsInstances = incl
	params.IgnoreWater = false
	local hit = workspace:Raycast(Vector3.new(x, 600, z), Vector3.new(0, -1200, 0), params)
	if not hit then return false end
	if hit.Material == Enum.Material.Water then return true end
	-- Robustness: a Terrain hit right at water level is the
	-- lake surface even if the Material read is not Water.
	if hit.Instance == workspace.Terrain and hit.Position.Y <= WATER_Y + 1 then
		return true
	end
	return false
end

-- Pick a random water point on the lake. From the given
-- position, try random directions and distances (150-400
-- studs), raycasting down for Terrain Water. Returns a
-- water Vector3, or nil.
local function randomWaterPoint(fromPos)
	for _ = 1, 12 do
		local angle = math.random() * math.pi * 2
		local dist = 150 + math.random() * 250
		local dir = Vector3.new(math.cos(angle), 0, math.sin(angle))
		local point = fromPos + dir * dist
		if isWaterAt(point.X, point.Z) then
			return Vector3.new(point.X, WATER_Y, point.Z)
		end
	end
	return nil
end

-- Drive the boat to a new random spot on the lake, then
-- get out and fish from the deck. Resets castCount to 0.
-- Returns true if the boat moved, false if the move
-- failed (the bot keeps fishing from here and tries
-- again after 7 more casts).
local function moveToRandomSpot()
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local fromPos = hrp and hrp.Position or Vector3.new(0, WATER_Y, 0)
	local target = randomWaterPoint(fromPos)
	if not target then
		log("BOAT: no random water point found after 12 tries - staying here.")
		castCount = 0
		return false
	end
	setStatus("boat to a new random spot…")
	log("BOAT: driving to a random spot " .. tostring(target))
	local boat = ensureBoatSpawned()
	local _, seat = findBoat()
	if boat and seat then
		log("BOAT: boat + " .. seat.Name .. " found (seat is a " .. seat.ClassName .. ") - boarding.")
		releaseBoatHold(boat)
		if boardBoat(seat) then
			ensureEngineOn(boat)
			local arrived = driveBoatTo(target)
			log("BOAT: " .. (arrived and "arrived at the random spot." or "drive timed out / stopped early - fishing from here."))
			holdBoatPosition(boat)
			-- Get OUT of the driver seat and VERIFY it. The
			-- rod is blocked while seated, so if the player
			-- stays in the seat every cast fails. Retry the
			-- exit up to 3 times; if still seated, do NOT
			-- reset castCount - the move is retried instead
			-- of fishing from a seat.
			local out = leaveBoat()
			local tries = 0
			while not out and tries < 3 do
				tries = tries + 1
				task.wait(0.5)
				log("BOAT: still seated after getting out - retrying (" .. tries .. "/3).")
				out = leaveBoat()
			end
			if not out then
				log("BOAT: STILL SEATED after 3 tries - cannot fish from the deck. The move will be retried.")
				feedAdd("Still seated - cannot fish. Retrying the move.", Color3.fromRGB(255, 120, 120))
				return false
			end
			task.wait(0.5)
			castCount = 0
			return true
		else
			log("BOAT: could not board - staying here.")
		end
	else
		if not boat then
			log("BOAT: no boat found (not spawned?) - staying here.")
		else
			log("BOAT: boat is out but no driver seat found on it - staying here.")
		end
	end
	castCount = 0
	return false
end

-- ---------- auto-fish state machine ----------
-- Scan 8 directions around the player for water (raycast
-- down, Terrain Water check - the same check the rod tool
-- uses in aimPoint). Returns the water direction (a unit
-- horizontal Vector3) closest to the current facing, or nil.
local function findWaterDirection(dist)
	dist = dist or CAST_DIST
	local char = player.Character
	if not char then return nil end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return nil end
	local origin = hrp.Position
	-- Current facing angle, so we prefer the smallest turn.
	local fwd = hrp.CFrame.LookVector
	local baseAngle = math.atan2(-fwd.Z, fwd.X)
	local bestDir, bestDiff = nil, math.huge
	for i = 0, 7 do
		local angle = baseAngle + (i * math.pi / 4)
		local dir = Vector3.new(math.cos(angle), 0, -math.sin(angle))
		local point = origin + dir * dist
		if isWaterAt(point.X, point.Z) then
			-- Shortest turn to this direction (0..180 deg).
			local step = i * math.pi / 4
			local diff = math.min(step, 2 * math.pi - step)
			if diff < bestDiff then
				bestDiff = diff
				bestDir = dir
			end
		end
	end
	return bestDir
end

-- Is the player on (or right next to) their boat?
-- Returns the boat model, or nil. Seated in the
-- DriverSeat counts, as does standing on the deck
-- (HRP within 20 studs of the DriverSeat).
local function isOnBoat()
	local boat, seat = findBoat()
	if not boat or not seat then return nil end
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if hum and hum.SeatPart == seat then return boat end
	if hrp and (hrp.Position - seat.Position).Magnitude <= 40 then
		return boat
	end
	return nil
end

-- Turn the character AND the camera to face open water.
-- Overhand (90 studs) ALWAYS, unless the water is too
-- close to land in every direction - only then fall
-- back to the 25-stud cast. Returns the water point,
-- or nil if no water was found.
local function faceWater()
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local cam = workspace.CurrentCamera
	if not hrp then return nil end
	local onBoat = isOnBoat() ~= nil
	local dir, dist = nil, nil
	if onBoat then
		-- On a boat: prefer the bow at 90 (Overhand).
		-- Only if the bow points at land do we scan.
		local _, seat = findBoat()
		if seat then
			local fwd = seat.CFrame.LookVector
			fwd = Vector3.new(fwd.X, 0, fwd.Z)
			if fwd.Magnitude < 0.05 then fwd = Vector3.new(0, 0, -1) else fwd = fwd.Unit end
			local point = hrp.Position + fwd * OVERHAND_DIST
			if isWaterAt(point.X, point.Z) then
				dir, dist = fwd, OVERHAND_DIST
			end
		end
	end
	-- Overhand first (90 studs out) in ANY direction,
	-- fall back to 25 only if no direction has water
	-- that far (too close to land).
	if not dir then
		dir = findWaterDirection(OVERHAND_DIST)
		dist = OVERHAND_DIST
	end
	if not dir then
		dir = findWaterDirection(CAST_DIST)
		dist = CAST_DIST
	end
	if not dir then return nil end
	local water = hrp.Position + dir * dist
	water = Vector3.new(water.X, WATER_Y, water.Z)
	-- On the boat, do NOT touch the character's CFrame:
	-- setting it breaks contact with the drifting deck
	-- and he slides off into the water. The rod aims
	-- from the camera, so point the camera and leave
	-- the character exactly where he stands.
	-- On land, turn the character in place (rotation
	-- only, no walk) AND point the camera.
	if not onBoat then
		pcall(function()
			hrp.CFrame = CFrame.lookAt(hrp.Position, hrp.Position + dir)
		end)
	end
	if cam then
		pcall(function()
			cam.CFrame = CFrame.lookAt(cam.CFrame.Position, water)
		end)
	end
	return water
end

-- Point the camera at open water so the rod tool's own
-- aimPoint (screen-center ray, clamped 15-110 studs) lands
-- in water. Returns the water point, or nil.
local function aimCameraAtWater()
	local char = player.Character
	if not char then return nil end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return nil end
	local cam = workspace.CurrentCamera
	if not cam then return nil end
	-- Direction: the camera's horizontal look, else the
	-- character's facing. Aim at 110 studs (MaxCast / Overhand)
	-- so a fallback cast is a long Overhand throw, not a 25-stud
	-- Pitch (v4.28's fallback aimed at CAST_DIST 25, which is
	-- below the Sidearm cutoff - that was the Pitch bug).
	local dir = cam.CFrame.LookVector
	local flat = Vector3.new(dir.X, 0, dir.Z)
	if flat.Magnitude < 0.05 then
		local fwd = hrp.CFrame.LookVector
		flat = Vector3.new(fwd.X, 0, fwd.Z)
	end
	if flat.Magnitude < 0.05 then return nil end
	local water = hrp.Position + flat.Unit * OVERHAND_DIST
	water = Vector3.new(water.X, WATER_Y, water.Z)
	pcall(function()
		cam.CFrame = CFrame.lookAt(cam.CFrame.Position, water)
	end)
	return water
end

local castFailCount = 0
cast = function()
	-- 1) The rod MUST be equipped - verify it and say so.
	-- The RodCast action is only bound while the rod is
	-- equipped, so the VIM press does nothing without it.
	local rod, where = locateRod()
	if not rod then
		setStatus("NO Rod tool found (not in Character or Backpack).")
		log("CAST BLOCKED: no Rod tool anywhere. Equip a rod from your inventory first.")
		return false
	end
	if where == "Backpack" then
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum then
			pcall(function() hum:EquipTool(rod) end)
			task.wait(0.5)
		end
		local rod2, where2 = locateRod()
		if where2 ~= "Character" then
			setStatus("Rod equip failed - still in Backpack.")
			log("CAST BLOCKED: Rod equip failed (still in Backpack).")
			return false
		end
		log("Rod equipped from Backpack.")
	end
	-- 2) Face the water again (the character turns away
	-- during a fight / after a catch) and aim the camera
	-- at it. The rod tool aims from the screen center.
	local water = faceWater()
	if not water then
		-- No hard block: the rod tool's own aimPoint is
		-- the authority on whether the cast lands in
		-- water. Cast with the camera as aimed; the
		-- cast-fail counter + backoff catch a dry cast.
		setStatus("no water found by scan - casting as aimed…")
		log("CAST WARN: no water direction found by scan (not on a boat either). Casting with the camera as aimed - the rod tool decides if it lands in water.")
		water = aimCameraAtWater()
	end
	log("Facing water -> " .. tostring(water))
	-- 3) Drive the rod tool's own cast: hold MouseButton1
	-- (startCharge) then release it (release -> aim -> swing
	-- -> launch -> the rod tool fires Cast itself). Press at
	-- screen center so it lands on the water view, not a menu.
	local cam = workspace.CurrentCamera
	local cx, cy = 0, 0
	if cam then
		cx = cam.ViewportSize.X / 2
		cy = cam.ViewportSize.Y / 2
	end
	pcall(function()
		VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 0)
	end)
	task.wait(CHARGE_HOLD)
	-- Re-aim right before release: the rod's aimPoint reads the
	-- camera at release time, and the aim set at the start of
	-- the cast has drifted during the 0.6s charge while the
	-- boat moves. A fresh aim at the far (110-stud) water point
	-- is what puts the target past the Overhand cutoff.
	-- Fall back to aimCameraAtWater: faceWater() returns nil
	-- (and re-aims nothing) when the scan finds no water, which
	-- is exactly when the re-aim matters most.
	faceWater()
	aimCameraAtWater()
	pcall(function()
		VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
	end)
	lastCastAt = os.time()
	fishState = "casting"
	setStatus("casting " .. castLure .. " (rod tool)…")
	log("Cast pressed (VIM hold/release) -> water " .. tostring(water))
	-- 4) Did the cast take? The lure flies (~0.6s) then the
	-- session starts and phase becomes "lure".
	task.spawn(function()
		task.wait(2.5)
		if getPhase() == nil then
			castFailCount = castFailCount + 1
			setStatus("Cast pressed but NO lure (fail #" .. castFailCount .. ").")
			log("Cast pressed but phase stayed nil after 2.5s. Suspects: (a) the VIM press did not reach the rod tool's RodCast action, (b) the lure landed on land (aim the camera at open water), (c) the rod was not equipped when pressed. If it keeps failing, tell me and I will try a different press.")
			feedAdd("Cast pressed but no lure.", Color3.fromRGB(255, 120, 120))
		else
			castFailCount = 0
		end
	end)
	return true
end

-- Fast loop: phase watcher (0.05s) for the bite hook.
task.spawn(function()
	while isCurrent() do
		task.wait(0.05)
		if autoFish then
			local phase = getPhase()
			if phase == "bite" then
				-- Hook window is 0.45-1.3s - press immediately.
				lastBiteAt = os.time()
				fishState = "bite"
				setStatus("BITE! hooking…")
				reelTap()
				feedAdd("Bite - hooked.", Color3.fromRGB(120, 255, 140))
			elseif phase == "fight" and fishState ~= "fight" then
				fishState = "fight"
				setStatus("fighting…")
			elseif (phase == "catch" or phase == "flip") and fishState ~= "catch" then
				fishState = "catch"
				setStatus("caught! continuing…")
				feedAdd("Caught a fish.", Color3.fromRGB(120, 255, 140))
				-- REEL after 1s to continue, then re-cast.
				task.spawn(function()
					task.wait(1.2)
					if autoFish then reelTap() end
				end)
			elseif (phase == "lost" or phase == "done") and fishState ~= "lost" then
				fishState = "lost"
				reelUp()
				setStatus("lost/done - re-casting…")
				feedAdd("Fish lost or session done.", Color3.fromRGB(255, 180, 120))
			elseif phase == "lure" and fishState ~= "lure" then
				fishState = "lure"
				lureSince = os.time()
				setStatus("lure in the water…")
			end
		end
	end
end)

-- Fight loop: tension pulsing (0.1s).
task.spawn(function()
	while isCurrent() do
		task.wait(0.1)
		if autoFish and fishState == "fight" then
			local t = readTension()
			if t ~= nil then
				setTension(string.format("%.2f", t) .. (reelHeld and " (reeling)" or ""))
				if t < 0.55 then
					reelDown()
				elseif t > 0.75 then
					reelUp()
				end
			else
				-- No tension bar readable; pulse blind (0.4s on/off).
				setTension("unreadable - pulsing blind.")
				reelDown()
				task.wait(0.4)
				reelUp()
			end
		else
			if reelHeld and fishState ~= "fight" and fishState ~= "lure" then reelUp() end
		end
	end
end)

-- Force-end a stuck lure session: hold the reel up
-- to 10s, then unequip the rod (the RodClient session
-- ends when the rod leaves the hand) and re-equip it.
-- PARKED: the 12s no-bite re-cast is removed, so this
-- is not auto-called anymore. Kept in case a session
-- genuinely sticks and needs a manual force-end.
local function forceEndLureSession()
	setStatus("reeling in…")
	feedAdd("Reeling in - re-casting.", Color3.fromRGB(255, 180, 120))
	reelDown()
	local waited = 0
	while getPhase() == "lure" and waited < 10 do
		task.wait(0.2)
		waited = waited + 0.2
	end
	reelUp()
	if getPhase() == "lure" then
		log("No bite - reel-in did not end the session after 10s. Unequipping the rod to force it.")
		feedAdd("Reel-in stuck - forcing the session to end.", Color3.fromRGB(255, 180, 120))
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum then pcall(function() hum:UnequipTools() end) end
		task.wait(0.5)
		equipRod()
		task.wait(0.5)
	end
end

-- Cast loop: cast, catch, repeat (1s). No boat, no
-- driving, no spot moves - just fish where you are
-- until AUTO FISH is turned off.
task.spawn(function()
	while isCurrent() do
		task.wait(1)
		if autoFish then
			local phase = getPhase()
			setStatus("phase: " .. tostring(phase) .. (castFailCount > 0 and (" | cast fails: " .. castFailCount) or ""))
			if phase == nil then
				-- New cast coming: forget the last logged lure so
				-- workLure prints "Working lure: X" again for
				-- this cast (v4.33 - proves detection each cast).
				lastLureLogged = nil
				-- Not fishing: cast. Throttle to 1 cast / 3s,
				-- longer (10s) once casts have failed 3+ times.
				local gap = castFailCount >= 3 and 10 or 3
				if os.time() - lastCastAt >= gap then
					cast()
				end
			elseif phase == "lure" then
				-- No timeout: keep the lure out and work it
				-- realistically (v4.26). Daniel: do not stop
				-- reeling after 12 seconds.
				workLure()
			elseif phase == "catch" or phase == "flip" then
				-- The fast loop already tapped REEL to continue.
				-- If we are still in catch after 10s, tap again.
				if fishState == "catch" and (os.time() - lastBiteAt) > 10 then
					reelTap()
				end
			end
		end
	end
end)

log("Gone Fishing v4.33 loaded. 4 toggles: AUTO FISH, FULL BRIGHT (sunny + clear weather, combined), HIDE BOAT GUI, NOCLIP. Overhand always, no 12s cutoff, boat casts aim the camera only. AUTO FISH casts, catches, repeats where you are. Press AUTO FISH to fish.")
setStatus("loaded - AUTO FISH off.")

-- ---------- Rayfield toggles ----------
featureToggles.fishAutoFish = FishingTab:CreateToggle({
	Name = "AUTO FISH",
	CurrentValue = false,
	Callback = function(value)
		autoFish = value
		if autoFish then
			-- FishingPhase is persistent - if it is stuck
			-- non-nil from a previous session, the cast loop
			-- never casts (it only casts when the phase is
			-- nil). End that session first (unequip the rod -
			-- the RodClient session ends when the rod leaves
			-- the hand) and wait for the phase to clear.
			local phase = getPhase()
			log("AUTO FISH ON. Phase = " .. tostring(phase))
			if phase ~= nil then
				log("Phase is " .. tostring(phase) .. " - ending that fishing session first so the boat move can start.")
				local char = player.Character
				local hum = char and char:FindFirstChildOfClass("Humanoid")
				if hum then pcall(function() hum:UnequipTools() end) end
				task.spawn(function()
					local waited = 0
					while getPhase() ~= nil and waited < 5 do
						task.wait(0.2)
						waited = waited + 0.2
					end
					log("Phase after ending session = " .. tostring(getPhase()))
				end)
			end
		end
		log("AUTO FISH " .. (autoFish and "ON" or "OFF") .. ".")
		if not autoFish then
			reelUp()
			fishState = "idle"
			setStatus("idle - AUTO FISH off.")
		end
	end,
})

featureToggles.fishFullBright = FishingTab:CreateToggle({
	Name = "FULL BRIGHT",
	CurrentValue = false,
	Callback = function(value)
		fullBrightOn = value
		if fullBrightOn then
			applyFullBright()
			pcall(disableRainEmitters)
			log("FULL BRIGHT on - sunny + clear weather.")
		else
			restoreLighting()
			log("FULL BRIGHT off - game lighting restored.")
		end
	end,
})

featureToggles.fishHideBoatGui = FishingTab:CreateToggle({
	Name = "HIDE BOAT GUI",
	CurrentValue = false,
	Callback = function(value)
		if value then
			setBoatHudHidden(true)
		else
			setBoatHudHidden(false)
		end
	end,
})

featureToggles.fishNoclip = FishingTab:CreateToggle({
	Name = "NOCLIP",
	CurrentValue = false,
	Callback = function(value)
		setNoclip(value)
		log("NOCLIP " .. (noclipOn and "ON - walk through walls." or "OFF - normal collision."))
	end,
})

-- Stop Everything backstop (the featureToggles :Set(false)
-- path also turns these off through their callbacks).
fishingStopAll = function()
	autoFish = false
	if fullBrightOn then
		fullBrightOn = false
		restoreLighting()
	end
	if boatHudHidden then
		setBoatHudHidden(false)
	end
	if noclipOn then setNoclip(false) end
	reelUp()
	fishState = "idle"
end

end


local plantSledStop = initPlantSled(PlantTab)
local plantShopStop = initPlantShop(PlantTab)
plantStopAll = function()
	if plantSledStop then plantSledStop() end
	if plantShopStop then plantShopStop() end
end


local jumpStop = initJump(JumpTab)
jumpStopAll = function()
	if jumpStop then jumpStop() end
end

initFishing()



-- remember cleanup so the next execution can stop this instance's loops first
_envStore.__ModMenuCleanup = cleanup

print("[AbN] v3.20+ChessLands+Fishing+Plant+Jump, no Garden loaded - Rayfield window created")
