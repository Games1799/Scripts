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

if type(getgenv) ~= "function" then
   getgenv = function()
      return _G
   end
end

local RunService = cloneref(game:GetService("RunService"))
local Workspace = cloneref(game:GetService("Workspace"))
local StarterGui = cloneref(game:GetService("StarterGui"))
local Players = cloneref(game:GetService("Players"))
local Player = cloneref(Players.LocalPlayer)

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Games1799/Scripts/refs/heads/main/Libary/Wizard.lua"))()
local Window = Library:NewWindow("Find The Seasouls")
local Section = Window:NewSection("Основное")

getgenv().CurrentDay = nil
getgenv().Noclip = false
getgenv().NoclipConnection = nil
getgenv().NoclipParts = {}

pcall(function()
   local TagoroTP = cloneref(Workspace:FindFirstChild("TagoroTP"))
   local Teleport = cloneref(Workspace:FindFirstChild("Teleport"))
   local TPDives = cloneref(Workspace:FindFirstChild("TPDives"))
   if TPDives then
      TPDives:Destroy()
   end
   if TagoroTP then
      TagoroTP:Destroy()
   end
   if Teleport then
      Teleport:Destroy()
   end
end)

Section:CreateToggle("Ноуклип", function(state)
  getgenv().Noclip = state
  if getgenv().Noclip then
     local Character = Player and Player.Character
     if not Character then
        StarterGui:SetCore("SendNotification", {
           Title = "Ошибка",
            Text = "Character не найден",
            Duration = 5,
         })
         return
      end
      getgenv().NoclipConnection = RunService.Stepped:Connect(function()
        for _, v in Character:GetDescendants() do
           if v:IsA("BasePart") and v.CanCollide == true then
              v.CanCollide = false
              getgenv().NoclipParts[v] = true
           end
        end
     end)
  else
     if getgenv().NoclipConnection then
        getgenv().NoclipConnection:Disconnect()
     end
     for v in getgenv().NoclipParts do
    	if v.Parent then 
           v.CanCollide = true 
       end
    end
    table.clear(getgenv().NoclipParts)
  end
end)

Section:CreateTextbox("Введите день (число)", function(Day)
   local Day = tonumber(Day)
   if Day then
      getgenv().CurrentDay = Day
   else
      StarterGui:SetCore("SendNotification", {
         Title = "Ошибка",
         Text = "Введите день в формате числа (1-24)",
         Duration = 5,
      })
      return
   end
   if Day and Day < 1 then
      StarterGui:SetCore("SendNotification", {
         Title = "Ошибка",
         Text = "Число меньше 0",
         Duration = 5,
      })
   end
   if Day and Day > 24 then
      StarterGui:SetCore("SendNotification", {
         Title = "Возможная ошибка",
         Text = "Число больше 24",
         Duration = 5,
      })
   end
end)

Section:CreateButton("Начать сбор", function()
   local Day = getgenv().CurrentDay
   if Day and Day < 10 then
     Day = "0" .. tostring(Day)
   else
      if Day then
         Day = tostring(Day)
      end
   end
   if not Day then
      StarterGui:SetCore("SendNotification", {
         Title = "Ошибка",
         Text = "Сначала введите день",
         Duration = 5,
      })
      return
   end
   local NAVIDAD = Workspace:FindFirstChild("NAVIDAD")
   if not NAVIDAD then
      StarterGui:SetCore("SendNotification", {
         Title = "Ошибка",
         Text = "NAVIDAD не найден",
         Duration = 5,
      })
      return
   end
   local ArbolesAdviento = NAVIDAD:FindFirstChild("ArbolesAdviento")
   if not ArbolesAdviento then
      StarterGui:SetCore("SendNotification", {
         Title = "Ошибка",
         Text = "ArbolesAdviento не найден\nВозможно ивент уже закончился",
         Duration = 5,
      })
      return
   end
   local Dia = ArbolesAdviento:FindFirstChild("Dia_" .. Day)
   if not Dia then
      StarterGui:SetCore("SendNotification", {
         Title = "Ошибка",
         Text = "Dia_" .. Day .. " не найден\nУбедитесь что вы верно ввели день",
         Duration = 5,
      })
      return
   end
   local Xmas2026_Pickups = Dia:FindFirstChild("Xmas2026_D" .. Day .. "_Pickups")
   if not Xmas2026_Pickups then
      StarterGui:SetCore("SendNotification", {
         Title = "Ошибка",
         Text = "Xmas2026_D" .. Day .. "_Pickups не найден\nУбедитесь что вы верно ввели день",
         Duration = 5,
      })
      return
   end
   local Character = Player and Player.Character
   if not Character then
      StarterGui:SetCore("SendNotification", {
         Title = "Ошибка",
         Text = "Character не найден",
         Duration = 5,
      })
      return
   end
   local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
   if not HumanoidRootPart then
      StarterGui:SetCore("SendNotification", {
         Title = "Ошибка",
         Text = "HumanoidRootPart не найден",
         Duration = 5,
      })
      return
   end
   local Xmas2026
   for _ , v in ipairs(NAVIDAD:GetDescendants()) do
      if v.Name == "Xmas2026_D" .. Day then
         Xmas2026 = v
      end
   end
   if not Xmas2026 then
      StarterGui:SetCore("SendNotification", {
         Title = "Ошибка",
         Text = "Xmas2026_D" .. Day .. " не найден",
         Duration = 5,
      })
      return
   end
   local DeliveryCircle = Xmas2026:FindFirstChild("DeliveryCircle")
   if not DeliveryCircle then
      StarterGui:SetCore("SendNotification", {
         Title = "Ошибка",
         Text = "DeliveryCircle не найден",
         Duration = 5,
      })
      return
   end
   if #Xmas2026_Pickups:GetChildren() == 0 then
      StarterGui:SetCore("SendNotification", {
         Title = "Ошибка",
         Text = "Нету предметов для сбора",
         Duration = 5,
      })
      return
   end
   while true do
      if getgenv().Wevorn_StopS then
         getgenv().Wevorn_StopS = nil
         return
      end
      local Found = false
      for _, v in ipairs(Xmas2026_Pickups:GetChildren()) do
         local Mesh = v:FindFirstChildOfClass("MeshPart")
         if not Mesh or Mesh.LocalTransparencyModifier == 1 then
            continue
         end
         Found = true
         local Direction = Mesh.Position - HumanoidRootPart.Position
         local Distance = Direction.Magnitude
         while Distance > 0.3 do
            if getgenv().Wevorn_StopS then
               getgenv().Wevorn_StopS = nil
               return
            end
            local DeltaTime = RunService.Heartbeat:Wait()
            Direction = Mesh.Position - HumanoidRootPart.Position
            Distance = Direction.Magnitude
            if Distance <= 0.3 then
               break
            end
            local Step = math.min(49 * DeltaTime, Distance - 0.3)
            Character:PivotTo(Character:GetPivot() + Direction.Unit * Step)
         end
      end
      if not Found then
         break
      end
      task.wait()
   end
   Character:PivotTo(DeliveryCircle:GetPivot() + Vector3.new(0, 3, 0))
   task.wait(1)
   local QuestStar
   for _, v in ipairs(Xmas2026_Pickups:GetDescendants()) do
      if v.Name == "QuestStar" then
         QuestStar = v
         break
      end
   end
   if QuestStar then
      local Direction = QuestStar:GetPivot().Position - HumanoidRootPart.Position
      local Distance = Direction.Magnitude
      while Distance > 1.2 do
         local DeltaTime = RunService.Heartbeat:Wait()
         Direction = QuestStar:GetPivot().Position - HumanoidRootPart.Position
         Distance = Direction.Magnitude
         if Distance <= 1.2 then
            break
         end
         local Step = math.min(39 * DeltaTime, Distance - 1.2)
         Character:PivotTo(Character:GetPivot() + Direction.Unit * Step)
      end
   end
   Character:PivotTo(DeliveryCircle:GetPivot())
end)

Section:CreateButton("Остановить сбор", function()
   getgenv().Wevorn_StopS = true
end)

Section:CreateButton("Забрать UGC", function()
   local Day = getgenv().CurrentDay
   if not Day then
      StarterGui:SetCore("SendNotification", {
         Title = "Ошибка",
         Text = "Сначала введите день",
         Duration = 5
      })
      return
   end
   if Day < 10 then
      Day = "0" .. tostring(Day)
   else
      Day = tostring(Day)
   end
   local Object = workspace.CacheFounded.ElementsSpawn.LOBBY.Lobby2.Navidad.SM_CalendarioAdviento.SM_CalendarioAdviento.SM_Puertas:FindFirstChild("SM_Puerta_" .. Day)
   for _, v in ipairs(Object:GetDescendants()) do
      if v:IsA("ProximityPrompt") then
         if fireproximityprompt then
            fireproximityprompt(v)
         end
      end
   end
end) 
