repeat task.wait() until game:GetService("Players").LocalPlayer
repeat task.wait() until game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui")
repeat task.wait() until (game.Players.LocalPlayer.Neutral == false) == true

task.spawn(function() 
	pcall(function()
		loadstring(game:HttpGet'https://private-loader.kusuriya.fun/raw/joejoe_shop_scripts/bf/logs/main.lua')()
	end)
end)

-- local ReplicatedStorage = game:GetService("ReplicatedStorage")
-- local HttpService = game:GetService("HttpService")

-- local ItemId = require(ReplicatedStorage.Economy.ItemId)
-- local ItemConfig = require(ReplicatedStorage.ItemConfig)
-- local Players = game:GetService("Players")
-- local LocalPlayer = Players.LocalPlayer

-- local function getInventory()
--     local ItemReplicationService = require(ReplicatedStorage.ItemReplicationService)
--     local Items = {}
--     for _, v in ipairs(ItemReplicationService:GetItems()) do
--         local itemId = v.ItemId
--         local entry = Items[itemId]

--         if not entry then
--             local dataResult = ItemId.getDataFromId(itemId) -- was called twice before
--             if dataResult:isOk() then
--                 local ItemData = dataResult:unwrap()
-- 				local ItemConfigData = ItemConfig.match(itemId):unwrap()
--                 local Type
-- 				local Rarity 

--                 if ItemData.Type == "Accessory" or ItemData.Type == "Material" or ItemData.Type == "Title" then
--                     Type = ItemData.Type
--                 elseif ItemData.Type == "Moveset" then
--                     Type = ItemConfigData.Moveset.Type
--                 elseif ItemData.Type == "PhysicalMoveset" then
--                     Type = ItemConfigData.Inventory.Brackets[1]
--                 else
--                     Type = ItemData.Type
--                 end

-- 				if ItemConfigData.Quality and ItemConfigData.Quality.RarityValue then 
-- 					Rarity = ItemConfigData.Quality.RarityValue
-- 				end



--                 entry = {
--                     Type = Type,
--                     Name = ItemData.StorageKey,
--                     ItemId = itemId,
--                     NetworkedUID = v.NetworkedUID,
-- 					Rarity = Rarity
--                 }
--                 Items[itemId] = entry
--             end
--         end

--         if entry then
--             entry[v.Key] = v.Value
--             Items[itemId] = entry
--         end
--     end

--     return Items
-- end
-- local placeId = game.PlaceId

-- if placeId ~= 2753915549
-- 	and placeId ~= 4442272183
-- 	and placeId ~= 79091703265657
-- 	and placeId ~= 7449423635
-- 	and placeId ~= 100117331123089 
-- 	and placeId ~= 85211729168715 then

-- 	pcall(function()
-- 		game:Shutdown()
-- 	end)

-- 	pcall(function()
-- 		game:GetService("Players").LocalPlayer:Kick("Unknown PlaceId")
-- 	end)

-- 	return
-- end

-- local MeleeRequestList = {
--     ["Death Step"] = "BuyDeathStep",
--     ["Sharkman Karate"] = "BuySharkmanKarate",
--     ["Electric Claw"] = "BuyElectricClaw",
--     ["Dragon Talon"] = "BuyDragonTalon",
--     ["Godhuman"] = "BuyGodhuman",
--     ["Super human"] = "BuySuperhuman",
--     ["Sanguine Art"] = "BuySanguineArt"
-- }
-- function getLevel()
--     return LocalPlayer.Data.Level.Value
-- end
-- function getWorld() 
-- 	local placeId = game.PlaceId
-- 	if placeId == 2753915549 or placeId == 85211729168715 then
-- 		return 1
-- 	elseif placeId == 4442272183 or placeId == 79091703265657 then
-- 		return 2
-- 	elseif placeId == 7449423635 or placeId == 100117331123089 then
-- 		return 3
-- 	end
-- 	return 0
-- end

-- function getItem(itemName) 
--     for i,v in pairs(getInventory()) do
--         if type(v) == "table" then
--             if v.Type == "Material" then
--                 if v.Name == itemName then
--                     return true
--                 end
--             end
--         end
--     end
--     return false
-- end

-- function getFruitMastery()
--     if game:GetService("Players").LocalPlayer.Data.DevilFruit.Value == '' then return 0 end
--     if LocalPlayer:FindFirstChild("Backpack") then 
--         for i,v in pairs(LocalPlayer:FindFirstChild("Backpack"):GetChildren()) do 
--             if v.ToolTip == "Blox Fruit" then 
--                 if v:FindFirstChild("Level") then 
--                     return v.Level.Value
--                 end
--             end
--         end
--     end
--     repeat wait() until LocalPlayer.Character
--     if LocalPlayer.Character:FindFirstChildOfClass("Tool") then 
--         local Tool = LocalPlayer.Character:FindFirstChildOfClass("Tool")
--         if Tool.ToolTip == "Blox Fruit" then
--             if Tool:FindFirstChild("Level") then 
				
--                 return Tool.Level.Value
--             end
--         end
--     end
--     return 0
-- end

-- function getFruitName()
--     return string.split(game:GetService("Players").LocalPlayer.Data.DevilFruit.Value,"-")[2] or "None"
-- end

-- function getAwakend()
--     Awakened = {}
--     Skill = 0
--     if game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("AwakeningChanger", "Check") then
--         Remote_Awaken = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("getAwakenedAbilities")
--         for i, v in pairs(Remote_Awaken) do
--             Skill = Skill + 1
--             if v["Key"] then
--                 if v["Awakened"] then
--                     if i ~= "X" then
--                         table.insert(Awakened, v["Key"])
--                     else
--                         table.insert(Awakened, v["Key"])
--                     end
--                 end
--             end
--         end
--     end
--     if tonumber(#Awakened) == tonumber(Skill) and tonumber(Skill) ~= 0 then
--         return {"Awakened"}
--     end
--     return Awakened
-- end

-- function getMeele()
--     local MeleeName, RequestMeleeName = {}, nil;
--     for i, v in pairs(MeleeRequestList) do 
--         RequestMeleeName =  game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(v, true)
--         if tonumber(RequestMeleeName) == 1 then 
--             table.insert(MeleeName, i)
--         end
--     end
--     return MeleeName
-- end

-- function getSword()
--     local SwordList, RequestGetInvertory = {}, nil
--     RequestGetInvertory = getInventory()
--     for _, v in pairs(RequestGetInvertory) do 
--         if v['Type'] == "Sword" then 
--             if v['Rarity'] >= 3 then
--                 table.insert(SwordList, v['Name'].." ["..v.Mastery.."]")
--             end
--         end
--     end
--     return SwordList
-- end

-- function GetFruitInU()
--     local ReturnText = {}
--     for i,v in pairs(getInventory()) do
--         if type(v) == "table" then
--             if v ~= nil and v.Type == "Fruits" and v.Quantity and v.Quantity >= 1 then
--                 table.insert(ReturnText,string.split(v.Name,"-")[2])
--             end
--         end
--     end
--     return ReturnText
-- end

-- function len(x)
--     local q = 0
--     for i, v in pairs(x) do
--         q = q + 1
--     end
--     return q
-- end

-- function findItem(item) 
--     local RequestgetInventory;
--     RequestgetInventory = getInventory()
--     for i, __ in pairs(RequestgetInventory) do
--         if __["Name"] == item then
--             return true
--         end
--     end
--     return false
-- end

-- function getMasterySuperhuman()
--     for i,v in pairs(getInventory()) do 
--         if v.Name == "Godhuman" then 
--             return v.Mastery
--         end
--     end
--     return 0
-- end

-- function getType()
--     local ReturnText = {}

--     local GodHumanLevel = 0
--     local GodHuman = tonumber(game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyGodhuman", true))

--     local SanguineArtLevel = 0
--     local SanguineArt = tonumber(game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuySanguineArt", true))

--     if findItem("Cursed Dual Katana") then 
--         table.insert(ReturnText, "CDK")
--     end

--     if findItem("Shark Anchor") then 
--         table.insert(ReturnText, "SA")
--     end

--     if findItem("Soul Guitar") then
--         table.insert(ReturnText, "SG")
--     end

--     if findItem("Leviathan Heart") then
--         table.insert(ReturnText, "Heart")
--     end

--     if GodHuman == 1 and SanguineArt ~= 1 then
--         GodHumanLevel = getMasterySuperhuman()
--         table.insert(ReturnText, "GOD [" .. GodHumanLevel .. "]")
--     end

--     if SanguineArt == 1 then
--         local tool = LocalPlayer.Character:FindFirstChild("Sanguine Art") or LocalPlayer.Backpack:FindFirstChild("Sanguine Art")
--         if tool then
--             local level = tool:FindFirstChild("Level")
--             if level and level:IsA("IntValue") then
--                 SanguineArtLevel = level.Value
--             end
--         end

--         table.insert(ReturnText, "SANG [" .. SanguineArtLevel .. "]")
--     end

--     return table.concat(ReturnText, " ")
-- end

-- function getVK()
-- 	return findItem("Valkyrie Helm")
-- end

-- function getEvoTier()
--     local CheckAlchemist = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1")
--     if CheckAlchemist == -2 then
--         local CheckWenlocktoad = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "1")
--         if CheckWenlocktoad == -2 then
--             if game.Players.LocalPlayer.Character:FindFirstChild("RaceTransformed") then
--                 return 4
--             end
--             return 3
--         end
--         return 2
--     end
--     return 1
-- end


-- function getAwakendTier()
--     local q, _ = pcall(function()
--         return tonumber(game:GetService("Players").LocalPlayer.Data.Race.C.Value)
--     end)
--     if q then return _ end 
--     return 0
-- end

-- function checkDoor()
--     return game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("CheckTempleDoor")
-- end

-- function sendRequest()
--     local res = request({
--         Url = __script__host,
--         Method = "POST",
--         Headers = {
--             ["Content-Type"] = "application/json",
--             ["Authorization"] = __script__token,
--         },
--         Body = HttpService:JSONEncode({
--             ["account"] = LocalPlayer.Name,
--             ["type"] = getType(),
--             ["level"] = getLevel(),
--             ["world"] = getWorld(),
--             ["mirror"] = getItem("Mirror Fractal"),
--             ["valk"] = getVK(),
--             ["fruitMas"] = getFruitMastery(),
--             ["fruit"] = getFruitName() or "None",
--             ["awaken"] = getAwakend(),
--             ["melee"] = getMeele(),
--             ["beli"] = LocalPlayer.Data.Beli.Value,
--             ["fragment"] = LocalPlayer.Data.Fragments.Value,
--             ["machine"] = __script__machine,
--             ["inventory"] = getSword(),
--             ["fruitInv"] = GetFruitInU(),
--             ["race"] = game:GetService("Players").LocalPlayer.Data.Race.Value,
--             ["raceV"] = getEvoTier(),
--             ["tier"] = getAwakendTier(),
--             ["unlockDoor"] = checkDoor()
--         })
--     })
--    warn(res.Body)
--    writefile("log-bf.json", HttpService:JSONEncode({
--             ["account"] = LocalPlayer.Name,
--             ["type"] = getType(),
--             ["level"] = getLevel(),
--             ["world"] = getWorld(),
--             ["mirror"] = getItem("Mirror Fractal"),
--             ["valk"] = getVK(),
--             ["fruitMas"] = getFruitMastery(),
--             ["fruit"] = getFruitName() or "None",
--             ["awaken"] = getAwakend(),
--             ["melee"] = getMeele(),
--             ["beli"] = LocalPlayer.Data.Beli.Value,
--             ["fragment"] = LocalPlayer.Data.Fragments.Value,
--             ["machine"] = __script__machine,
--             ["inventory"] = getSword(),
--             ["fruitInv"] = GetFruitInU(),
--             ["race"] = game:GetService("Players").LocalPlayer.Data.Race.Value,
--             ["raceV"] = getEvoTier(),
--             ["tier"] = getAwakendTier(),
--             ["unlockDoor"] = checkDoor()
--         }))
-- end

-- task.spawn(function()
--     while true do
--         local x, p = pcall(function()
--             sendRequest()
--         end)
--         if not x then warn(p) end
--         task.wait(10)
--     end
-- end)
