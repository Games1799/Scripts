-- By @Games1799 or @Roblox_free_ugc_2025 in Telegram
-- https://t.me/Games1799
-- By @Games1799 or @Roblox_free_ugc_2025 in Telegram
-- https://t.me/Games1799
-- https://t.me/Roblox_free_ugc_2026

if cloneref and type(cloneref) == "function" then
   local sus, res = pcall(function()
      local Players = cloneref(game:GetService("Players"))
      if typeof(Players) == "Instance" and typeof(Players.LocalPlayer) == "Instance" then
         return true
      else
         return false
      end
   end)
   if not sus or not res then
      cloneref = nil 
   end
end
local cloneref = cloneref or clone_ref or clonereference or clone_reference or (cache and cache.cloneref) or function(Object)
   return Object
end

local setclipboard = setclipboard or toclipboard or setrbxclipboard or set_clipboard or to_clipboard or set_rbx_clipboard or (Clipboard and Clipboard.set) or writeclipboard or write_clipboard
local ProximityPromptService = cloneref(game:GetService("ProximityPromptService"))
local MarketplaceService = cloneref(game:GetService("MarketplaceService"))
local RunService = cloneref(game:GetService("RunService"))
local StarterGui = cloneref(game:GetService("StarterGui"))
local CoreGui = cloneref(game:GetService("CoreGui"))
local Players = cloneref(game:GetService("Players"))
local Player = cloneref(Players.LocalPlayer)

if type(getgenv) ~= "function" then
   getgenv = function(): nil
      return _G
   end
end

getgenv().Wevorn_Just_PP_Connect = nil
getgenv().Wevorn_Hide_Players = false
getgenv().Wevorn_Signal_Delay = 0
getgenv().Wevorn_Mouse_TP = false
getgenv().Wevorn_SignalTrue = false

local Cache = {}
local hi = false
local hi1 = false
local Id, ProductInfo

local mouse = Player:GetMouse()
mouse.Button1Down:Connect(function()
   if not getgenv().Wevorn_Mouse_TP then return end
   if not Player then return end
   if not Player.Character then return end
   if not mouse.Target then return end
   Player.Character:PivotTo(CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0)))
end)

local HidePlayers = {}
spawn(function()
   while task.wait(0.1) do
      for _, v in pairs(game.Players:GetPlayers()) do
         if v ~= Player and v.UserId ~= Player.UserId and v.Character then
            if getgenv().Wevorn_Hide_Players then
               if not HidePlayers[v] then
                  HidePlayers[v] = v.Character.Parent
               end
               v.Character.Parent = nil
            else
               if HidePlayers[v] and v.Character.Parent == nil then
                  v.Character.Parent = HidePlayers[v]
               end
            end
         end
      end
   end
end)

local Library = nil
local Wizard = true
pcall(function()
   Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Games1799/Scripts/refs/heads/main/Libary/wizard.lua"))()
end)

if not Library then
   pcall(function()
      Wizard = false
      Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Games1799/Scripts/refs/heads/main/Libary/WizardNolim.lua"))()
   end)
end

local Window = Library:NewWindow("Just script v2.5 ❄️")
local Section = Window:NewSection("Полезные скрипты")

local CopyJustScripts = false
Section:CreateToggle("Копировать скрипт", function(state)
   if state then
      CopyJustScripts = true
   else
      CopyJustScripts = false
   end
end)

Section:CreateButton("Инфернум", function()
   if CopyJustScripts then
      setclipboard("loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()")
   else
      loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
   end
end)

Section:CreateButton("Декс", function()
   if CopyJustScripts then
      setclipboard('loadstring(game:HttpGet("https://raw.githubusercontent.com/infyiff/backup/main/dex.lua"))()')
   else
      loadstring(game:HttpGet("https://raw.githubusercontent.com/infyiff/backup/main/dex.lua"))()
   end
end)

Section:CreateButton("Декс++", function()
   if CopyJustScripts then
      setclipboard('loadstring(game:HttpGet("https://github.com/AZYsGithub/DexPlusPlus/releases/latest/download/out.lua"))()')
   else
      loadstring(game:HttpGet("https://github.com/AZYsGithub/DexPlusPlus/releases/latest/download/out.lua"))()
   end
end)

Section:CreateButton("Вуверн", function()
   if CopyJustScripts then
      setclipboard('loadstring(game:HttpGet("https://raw.githubusercontent.com/Games1799/Scripts/refs/heads/main/Wevorn.lua"))()')
   else
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Games1799/Scripts/refs/heads/main/Wevorn.lua"))()
   end
end)

Section:CreateButton("Ремот спай", function()
   if CopyJustScripts then
      setclipboard('loadstring(game:HttpGet("https://raw.githubusercontent.com/infyiff/backup/main/SimpleSpyV3/main.lua"))()')
   else
      loadstring(game:HttpGet("https://raw.githubusercontent.com/infyiff/backup/main/SimpleSpyV3/main.lua"))()
   end
end)

Section:CreateButton("Ремоут браузер", function()
   if CopyJustScripts then
      setclipboard('loadstring(game:HttpGet("https://raw.githubusercontent.com/Games1799/Scripts/refs/heads/main/RemoteBrowser"))()')
   else
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Games1799/Scripts/refs/heads/main/RemoteBrowser"))()
   end
end)

Section:CreateButton("Dev Products Purchaser", function()
   if CopyJustScripts then
      setclipboard('loadstring(game:HttpGet("https://raw.githubusercontent.com/ckw69/Wyborn/refs/heads/main/Dev%20Product%20Purchase"))()')
   else
      loadstring(game:HttpGet("https://raw.githubusercontent.com/ckw69/Wyborn/refs/heads/main/Dev%20Product%20Purchase"))()
   end
end)

Section:CreateButton("Адонис байпас", function()
   if CopyJustScripts then
      setclipboard("loadstring(game:HttpGet('https://raw.githubusercontent.com/Pixeluted/adoniscries/main/Source.lua'))()")
   end
   for i, v in pairs(game:GetDescendants()) do
      if v.Name == "__FUNCTION" then
         loadstring(game:HttpGet('https://raw.githubusercontent.com/Pixeluted/adoniscries/main/Source.lua'))()
         hi = true
         break
      end
   end
   if not hi then
      StarterGui:SetCore("SendNotification", {
         Title = "Не найдено",
         Text = "Адонис не найден",
         Duration = 5,
      })
   end
end)

Section:CreateButton("Ремоут браузер v3 (бета)", function()
   if CopyJustScripts then
      setclipboard('loadstring(game:HttpGet("https://raw.githubusercontent.com/Games1799/Scripts/refs/heads/main/RemoteBrowserV3_Beta"))()')
   else
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Games1799/Scripts/refs/heads/main/RemoteBrowserV3_Beta"))()
   end
end)

Section:CreateButton("???", function()
   return
end)

local Section = Window:NewSection("Перемещение")

Section:CreateToggle("Телепорт мышкой", function(state)
   if state then
      getgenv().Wevorn_Mouse_TP = true
   else
      getgenv().Wevorn_Mouse_TP = false
   end
end)

Section:CreateButton("Скопировать координаты", function()
   local pos
   local char = Player.Character
   local hum = char and Player.Character:FindFirstChild("HumanoidRootPart")
   if hum then
      pos = hum.position
      local copy  = string.format("%f, %f, %f", pos.X, pos.Y, pos.Z)
      setclipboard(tostring(copy))
   else
      local camera = workspace.Camera
      if not camera then return end
      pos = camera.Focus.Position
      local copy  = string.format("%f, %f, %f", pos.X, pos.Y - 1.5, pos.Z)
      setclipboard(tostring(copy))
   end
end)

Section:CreateButton("Скопировать Teleport", function()
   local pos
   local char = Player.Character
   local hum = char and Player.Character:FindFirstChild("HumanoidRootPart")
   if char and hum then
      pos = hum.Position
      local copy = string.format("game.Players.LocalPlayer.Character:PivotTo(CFrame.new(Vector3.new(%f, %f, %f)))", pos.X, pos.Y, pos.Z)
      setclipboard(tostring(copy))
   else
      local camera = workspace.Camera
      if not camera then return end
      pos = camera.Focus.Position
      local copy = string.format("game.Players.LocalPlayer.Character:PivotTo(CFrame.new(Vector3.new(%f, %f, %f)))", pos.X, pos.Y - 1.5, pos.Z)
      setclipboard(tostring(copy))
   end
end)

Section:CreateButton("Скопировать TweenService", function()
   local pos
   local char = Player.Character
   local hum = char and Player.Character:FindFirstChild("HumanoidRootPart")
   if char and hum then
      pos = hum.Position
      local copy = string.format('local tweenInfo = TweenInfo.new(2)\nlocal goal = {CFrame = CFrame.new(%f, %f, %f)}\nlocal tween = game:GetService("TweenService"):Create(game.Players.LocalPlayer.Character.HumanoidRootPart, tweenInfo, goal)\ntween:Play()', pos.X, pos.Y, pos.Z)
      setclipboard(tostring(copy))
   else
      local camera = workspace.Camera
      if not camera then return end
      pos = camera.Focus.Position
      local copy = string.format('local tweenInfo = TweenInfo.new(2)\nlocal goal = {CFrame = CFrame.new(%f, %f, %f)}\nlocal tween = game:GetService("TweenService"):Create(game.Players.LocalPlayer.Character.HumanoidRootPart, tweenInfo, goal)\ntween:Play()', pos.X, pos.Y - 1.5, pos.Z)
      setclipboard(tostring(copy))
   end
end)

Section:CreateButton("Скопировать MoveTo", function()
   local pos
   local char = Player.Character
   local hum = char and Player.Character:FindFirstChild("HumanoidRootPart")
   if char and hum then
      pos = hum.Position
      local copy = string.format('local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart\nlocal position = "%f, %f, %f"\nlocal humanoid = game.Players.LocalPlayer.Character.Humanoid\nhumanoid.WalkSpeed = 16\nhumanoid.JumpPower = 19\nhumanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)\nhumanoid:MoveTo(position)', pos.X, pos.Y, pos.Z)
      setclipboard(tostring(copy))
   else
      local camera = workspace.Camera
      if not camera then return end
      pos = camera.Focus.Position
      local copy = string.format('local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart\nlocal position = "%f, %f, %f"\nlocal humanoid = game.Players.LocalPlayer.Character.Humanoid\nhumanoid.WalkSpeed = 16\nhumanoid.JumpPower = 19\nhumanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)\nhumanoid:MoveTo(position)', pos.X, pos.Y - 1.5, pos.Z)
      setclipboard(tostring(copy))
   end
end)

Section:CreateButton("Скопировать Lerp", function()
   local pos
   local char = Player.Character
   local hum = char and Player.Character:FindFirstChild("HumanoidRootPart")
   if char and hum then
      pos = hum.Position
      local copy  = string.format("local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart\nlocal goal = CFrame.new(%f, %f, %f)\nfor i = 0, 1, 0.05 do\n   hrp.CFrame = hrp.CFrame:Lerp(goal, i)\n   task.wait()\nend", pos.X, pos.Y, pos.Z)
      setclipboard(tostring(copy))
   else
      local camera = workspace.Camera
      if not camera then return end
      pos = camera.Focus.Position
      local copy  = string.format("local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart\nlocal goal = CFrame.new(%f, %f, %f)\nfor i = 0, 1, 0.05 do\n   hrp.CFrame = hrp.CFrame:Lerp(goal, i)\n   task.wait()\nend", pos.X, pos.Y - 1.5, pos.Z)
      setclipboard(tostring(copy))
   end
end)

local Section = Window:NewSection("Инструменты")

Section:CreateToggle("Скрыть игроков", function(state)
   if state then
      getgenv().Wevorn_Hide_Players = true
   else
      getgenv().Wevorn_Hide_Players = false
   end
end)

Section:CreateToggle("Hold Duration 0", function(state)
   if state then
      if getgenv().Wevorn_Just_PP_Connect then
         getgenv().Wevorn_Just_PP_Connect:Disconnect()
      end
      getgenv().Wevorn_Just_PP_Connect = ProximityPromptService.PromptButtonHoldBegan:Connect(function(Prompt)
         fireproximityprompt(Prompt)
      end)
   else
      if getgenv().Wevorn_Just_PP_Connect then
         getgenv().Wevorn_Just_PP_Connect:Disconnect()
      end
   end
end)

Section:CreateButton("FireProximityPrompt", function()
   for _, v in ipairs(workspace:GetDescendants()) do
      if v:IsA("ProximityPrompt") then
         fireproximityprompt(v)
      end
   end
end)

Section:CreateButton("FireAllClickDetectors", function()
   for _, v in ipairs(workspace:GetDescendants()) do
      if v:IsA("ClickDetector") then
         fireclickdetector(v)
      end
   end
end)

Section:CreateButton("KillAura", function()
   local range = 9999999999999
   local connection = game:GetService("RunService").RenderStepped:Connect(function()
      local Players1 = game.Players:GetPlayers()
      for i = 2, #Players1 do
         local target = Players1[i].Character
         if target and target:FindFirstChild("Humanoid") and target.Humanoid.Health > 0 and target:FindFirstChild("HumanoidRootPart") and Player:DistanceFromCharacter(target.HumanoidRootPart.Position) <= range then
            local tool = Player.Character and Player.Character:FindFirstChildOfClass("Tool")
            if tool and tool:FindFirstChild("Handle") then
               tool:Activate()
               for _, part in ipairs(target:GetChildren()) do
                  if part:IsA("BasePart") then
                     firetouchinterest(tool.Handle, part, 0)
                     firetouchinterest(tool.Handle, part, 1)
                  end
               end
            end
         end
      end
   end)
end)

Section:CreateButton("FireAllTouchinterest", function()
   local hum = game.Players.LocalPlayer.Character.HumanoidRootPart
   if not hum then return end
   if hum then
      for _, obj in ipairs(workspace:GetDescendants()) do
         if obj:IsA("TouchTransmitter") then
            local part = obj.Parent
            if part then
               firetouchinterest(part, hum, 1)
               task.wait()
               firetouchinterest(part, hum, 0)
               part.CFrame = hum.CFrame
            end
         end
      end
   end
end)

local Section = Window:NewSection("Угс лимитки")
getgenv().Wevorn_AutoClickPurchase_Just = false
getgenv().Wevorn_AutoClickCloseError_Just = false

Section:CreateToggle("Авто кликер покупки", function(state)
   local CoreGui = cloneref(game:GetService("CoreGui"))
   local GuiService = cloneref(game:GetService("GuiService"))
   getgenv().Wevorn_AutoClickPurchase_Just = state
   while getgenv().Wevorn_AutoClickPurchase_Just and task.wait(0.05) do
      task.spawn(function()
         pcall(function()
            for _, v in ipairs(CoreGui.FoundationOverlay:GetDescendants()) do
               if string.find(v.Name, "Buy") and v.Parent.Name == "1" then
                  local VirtualInputManager = cloneref(Instance.new("VirtualInputManager"))
                  VirtualInputManager:SendMouseButtonEvent(v.AbsolutePosition.X + v.AbsoluteSize.X * (0.5 - v.AnchorPoint.X), v.AbsolutePosition.Y + v.AbsoluteSize.Y * (0.5 - v.AnchorPoint.Y) + GuiService:GetGuiInset().Y, 0, true, game, 1)
                  VirtualInputManager:SendMouseButtonEvent(v.AbsolutePosition.X + v.AbsoluteSize.X * (0.5 - v.AnchorPoint.X), v.AbsolutePosition.Y + v.AbsoluteSize.Y * (0.5 - v.AnchorPoint.Y) + GuiService:GetGuiInset().Y, 0, false, game, 1)
                  VirtualInputManager:Destroy()
               end
            end 
         end)
      end)
   end
end)

Section:CreateToggle("Авто закрыть ошибку", function(state)
   local CoreGui = cloneref(game:GetService("CoreGui"))
   local GuiService = cloneref(game:GetService("GuiService"))
   getgenv().Wevorn_AutoClickCloseError_Just = state
   while getgenv().Wevorn_AutoClickCloseError_Just and task.wait(0.05) do
      task.spawn(function()
         pcall(function()
            for _, v in ipairs(CoreGui.FoundationOverlay:GetDescendants()) do
               if v.Name == "1" and not v.FindFirstChild(v, "BuyButton") then
                  local VirtualInputManager = cloneref(Instance.new("VirtualInputManager"))
                  VirtualInputManager:SendMouseButtonEvent(v.AbsolutePosition.X + v.AbsoluteSize.X * (0.5 - v.AnchorPoint.X), v.AbsolutePosition.Y + v.AbsoluteSize.Y * (0.5 - v.AnchorPoint.Y) + GuiService:GetGuiInset().Y, 0, true, game, 1)
                  VirtualInputManager:SendMouseButtonEvent(v.AbsolutePosition.X + v.AbsoluteSize.X * (0.5 - v.AnchorPoint.X), v.AbsolutePosition.Y + v.AbsoluteSize.Y * (0.5 - v.AnchorPoint.Y) + GuiService:GetGuiInset().Y, 0, false, game, 1)
                  VirtualInputManager:Destroy()
               end
            end 
         end)
      end)
   end
end)

Section:CreateButton("Проверить сигналы", function()
   if type(getconnections) == "function" then
      local Conn_Prompt = getconnections(MarketplaceService.PromptPurchaseFinished)
      local Conn_GamePass = getconnections(MarketplaceService.PromptGamePassPurchaseFinished)
      local Conn_Product = getconnections(MarketplaceService.PromptProductPurchaseFinished)
      local Conn_Bundle = getconnections(MarketplaceService.PromptBundlePurchaseFinished)
      local Conn_Bulk = getconnections(MarketplaceService.PromptBulkPurchaseFinished)
      pcall(function()
         StarterGui:SetCore("SendNotification", {
            Title = "Success",
            Text = "Prompt: " .. #Conn_Prompt .. " | GamePass: " .. #Conn_GamePass .. " | Product: " .. #Conn_Product .. "\nBundle: " .. #Conn_Bundle .. " | Bulk: " .. #Conn_Bulk,
            Duration = 5
         })
      end)
   else
      pcall(function()
         StarterGui:SetCore("SendNotification", {
            Title = "Error",
            Text = "Инжектор не поддерживает getconnections",
            Duration = 5
         })
      end)
   end
end)

local Section = Window:NewSection("Сигналы покупки")

Section:CreateToggle("Успешный сигнал", function(state7)
   getgenv().Wevorn_SignalTrue = state7
end)

getgenv().hi2 = {toggle = false}
Section:CreateToggle("Спам сигналами", function(state)
   hi2.toggle = state
   task.spawn(function()
      while hi2.toggle do
         task.wait(getgenv().Wevorn_Signal_Delay)
         if Id then
            pcall(function()
               local signal = getgenv().Wevorn_SignalTrue
               local ProductInfo = Cache[Id]
               if ProductInfo then
                  if ProductInfo.type == "GamePass" then
                     MarketplaceService:SignalPromptGamePassPurchaseFinished(Player, Id, signal)
                  elseif ProductInfo.type == "Product" then
                     MarketplaceService:SignalPromptProductPurchaseFinished(Player.UserId, Id, signal)
                  elseif ProductInfo.type == "Bundle" then
                     MarketplaceService:SignalPromptBundlePurchaseFinished(Player, Id, signal)
                   elseif ProductInfo.type == "Asset" then
                      MarketplaceService:SignalPromptPurchaseFinished(Player, Id, signal)
                   end
                end
             end)
          end
       end
   end)
end)

Section:CreateTextbox("Введите id", function(Id)
   if not Id or Id == "" then 
      return
   end
   local ProductInfo = Cache[Id]
   if not ProductInfo then
      local SuccessGamePass, GamePassInfo = pcall(MarketplaceService.GetProductInfo, MarketplaceService, Id, Enum.InfoType.GamePass)
      if SuccessGamePass then
         ProductInfo = {type = "GamePass", info = GamePassInfo}
      else
         local SuccessDevProduct, DevProductInfo = pcall(MarketplaceService.GetProductInfo, MarketplaceService, Id, Enum.InfoType.Product)
         if SuccessDevProduct then
            ProductInfo = {type = "Product", info = DevProductInfo}
         else
            local SuccessBundle, BundleInfo = pcall(MarketplaceService.GetProductInfo, MarketplaceService, Id, Enum.InfoType.Bundle)
            if SuccessBundle then
               ProductInfo = {type = "Bundle", info = BundleInfo}
            else
               local SuccessAsset, AssetInfo = pcall(MarketplaceService.GetProductInfo, MarketplaceService, Id, Enum.InfoType.Asset)
               if SuccessAsset then
                  ProductInfo = {type = "Asset", info = AssetInfo}
               end
            end
         end
      end
      if ProductInfo then
         Cache[Id] = ProductInfo
      else
         StarterGui:SetCore("SendNotification", {
            Title = "Ошибка!",
            Text = "Ошибка, этот id не существует!",
            Button1 = "Ок",
            Duration = 5,
          })
          return
       end
       getgenv().ProductInfo = ProductInfo
   end
end)

Section:CreateTextbox("Интервал сигналов", function(Time)
   getgenv().Wevorn_Signal_Delay = tonumber(Time) or 0
end)

Section:CreateButton("Использовать сигнал", function()
    pcall(function()
        local Signal = getgenv().Wevorn_SignalTrue
        local IdUsed = tonumber(Id)
        if not sus then return end
        local Info = Cache[IdUsed] or getgenv().ProductInfo
        if not Info or not Info.type then return end
        if Info.type == "GamePass" then
            MarketplaceService:SignalPromptGamePassPurchaseFinished(Player, IdUsed, Signal)
        elseif Info.type == "Product" then
            MarketplaceService:SignalPromptProductPurchaseFinished(Player.UserId, IdUsed, Signal)
        elseif Info.type == "Bundle" then
            MarketplaceService:SignalPromptBundlePurchaseFinished(Player, IdUsed, Signal)
        elseif Info.type == "Asset" then
            MarketplaceService:SignalPromptPurchaseFinished(Player, IdUsed, Signal)
        end
    end)
end)

for _, v in pairs(game:GetDescendants()) do
   if v.Name == "__FUNCTION" then
      StarterGui:SetCore("SendNotification", {
         Title = "Найден адонис!",
         Text = "Проверьте !Buyitem и !Buyasset",
         Button1 = "Ок",
         Duration = 5,
      })
      hi1 = true
      break
   end
end
