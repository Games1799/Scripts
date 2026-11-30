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

getgenv().SignalDelay = 0
getgenv().TP7 = false
getgenv().HideAll = false
getgenv().SignalTrue7 = false

local cache = {}
local hi = false
local hi1 = false
local Id, productInfo

local mouse = Player:GetMouse()
mouse.Button1Down:Connect(function()
   if not getgenv().TP7 then return end
   if not Player then return end
   if not Player.Character then return end
   if not mouse.Target then return end
   Player.Character:PivotTo(CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0)))
end)

local HidePlayers = {}
spawn(function()
   while task.wait(0.1) do
      for _, v in pairs(game.Players:GetPlayers()) do
         if v ~= Player and v.Character then
            if getgenv().HideAll then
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
   Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/wizard"))()
end)

if not Library then
   pcall(function()
      Wizard = false
      Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Games1799/Scripts/refs/heads/main/Libary/Wizard.lua"))()
   end)
end

local Window = Library:NewWindow("Just script v2.4 ❄️")

local Section = Window:NewSection("Полезные скрипты")

Section:CreateButton("Инфернум", function()
   loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
end)

Section:CreateButton("Декс", function()
   loadstring(game:HttpGet("https://raw.githubusercontent.com/infyiff/backup/main/dex.lua"))()
end)

Section:CreateButton("Декс++", function()
   loadstring(game:HttpGet("https://github.com/AZYsGithub/DexPlusPlus/releases/latest/download/out.lua"))()
end)

Section:CreateButton("Вуверн", function()
   loadstring(Game:HttpGet("https://raw.githubusercontent.com/Games1799/Scripts/refs/heads/main/Wevorn.lua"))()
end)

Section:CreateButton("Ремот спай", function()
   loadstring(game:HttpGet("https://raw.githubusercontent.com/infyiff/backup/main/SimpleSpyV3/main.lua"))()
end)

Section:CreateButton("Ремоут браузер", function()
   loadstring(game:HttpGet("https://raw.githubusercontent.com/Games1799/Scripts/refs/heads/main/RemoteBrowser"))()
end)

Section:CreateButton("Dev Products Purchaser", function()
   loadstring(game:HttpGet("https://raw.githubusercontent.com/ckw69/Wyborn/refs/heads/main/Dev%20Product%20Purchase"))()
end)

Section:CreateButton("Адонис байпас", function()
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
   loadstring(Game:HttpGet("https://raw.githubusercontent.com/Games1799/Scripts/refs/heads/main/RemoteBrowserV3_Beta"))()
end)

Section:CreateButton("???", function()
   return
end)

local Section = Window:NewSection("Перемещение")

Section:CreateToggle("Телепорт мышкой", function(state)
   if state then
      getgenv().TP7 = true
   else
      getgenv().TP7 = false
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
      pos = hum.position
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
      pos = hum.position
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
      pos = hum.position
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
      pos = hum.position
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
      getgenv().HideAll = true
   else
      getgenv().HideAll = false
   end
end)

Section:CreateButton("FireProximityPrompt", function()
   for _, v in ipairs(workspace:GetDescendants()) do
      if v:IsA("ProximityPrompt") then
         fireproximityprompt(v)
      end
   end
end)

Section:CreateButton("HoldDuration 0", function()
   for _, v in next, workspace:GetDescendants() do
      if v:IsA("ProximityPrompt") then
         v.HoldDuration = 0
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
            Text = "Your executor doesn't support getconnections",
            Duration = 5
         })
      end)
   end
end)

local Section = Window:NewSection("Сигналы покупки")

Section:CreateToggle("Сигнал true", function(state7)
   getgenv().SignalTrue7 = state7
end)

getgenv().hi2 = {toggle = false}
Section:CreateToggle("Спам сигналами", function(state)
   hi2.toggle = state
   task.spawn(function()
      while hi2.toggle do
         task.wait(getgenv().SignalDelay)
         if Id then
            pcall(function()
               local signal = getgenv().SignalTrue7
               local productInfo = cache[Id]
               if productInfo then
                  if productInfo.type == "GamePass" then
                     MarketplaceService:SignalPromptGamePassPurchaseFinished(Player, Id, signal)
                  elseif productInfo.type == "Product" then
                     MarketplaceService:SignalPromptProductPurchaseFinished(Player.UserId, Id, signal)
                  elseif productInfo.type == "Bundle" then
                     MarketplaceService:SignalPromptBundlePurchaseFinished(Player, Id, signal)
                   elseif productInfo.type == "Asset" then
                      MarketplaceService:SignalPromptPurchaseFinished(Player, Id, signal)
                   end
                end
             end)
          end
       end
   end)
end)

Section:CreateTextbox("Введите id", function(id)
   Id = (id)
   if not Id then return end
   local productInfo = cache[Id]
   if not productInfo then
      local successPass, passInfo = pcall(MarketplaceService.GetProductInfo, MarketplaceService, Id, Enum.InfoType.GamePass)
      if successPass then
         productInfo = {type = "GamePass", info = passInfo}
      else
         local successDev, devInfo = pcall(MarketplaceService.GetProductInfo, MarketplaceService, Id, Enum.InfoType.Product)
         if successDev then
            productInfo = {type = "Product", info = devInfo}
         else
            local successBundle, bundleInfo = pcall(MarketplaceService.GetProductInfo, MarketplaceService, Id, Enum.InfoType.Bundle)
            if successBundle then
               productInfo = {type = "Bundle", info = bundleInfo}
            else
               local successUGC, ugcInfo = pcall(MarketplaceService.GetProductInfo, MarketplaceService, Id, Enum.InfoType.Asset)
               if successUGC then
                  productInfo = {type = "Asset", info = ugcInfo}
               end
            end
         end
      end
      if productInfo then
          cache[Id] = productInfo
      else
         StarterGui:SetCore("SendNotification", {
            Title = "Ошибка!",
            Text = "Ошибка, этот id не существует!",
            Button1 = "Ок",
            Duration = 5,
          })
          return
       end
       getgenv().productInfo = productInfo
   end
end)

Section:CreateTextbox("Интервал сигналов", function(time)
   getgenv().SignalDelay = tonumber((time)) or 0
end)

Section:CreateButton("Использовать сигнал", function()
    pcall(function()
        local signal = getgenv().SignalTrue7
        local idUsed = tonumber(Id)
        if not idUsed then return end
        local info = cache[idUsed] or getgenv().productInfo
        if not info or not info.type then return end
        if info.type == "GamePass" then
            MarketplaceService:SignalPromptGamePassPurchaseFinished(Player, idUsed, signal)
        elseif info.type == "Product" then
            MarketplaceService:SignalPromptProductPurchaseFinished(Player.UserId, idUsed, signal)
        elseif info.type == "Bundle" then
            MarketplaceService:SignalPromptBundlePurchaseFinished(Player, idUsed, signal)
        elseif info.type == "Asset" then
            MarketplaceService:SignalPromptPurchaseFinished(Player, idUsed, signal)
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
