local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Leaf Collector",
   LoadingTitle = "Loading...",
   LoadingSubtitle = "by kobrafpss",
   ConfigurationSaving = {Enabled = false}
})

local Tab = Window:CreateTab("Farm", 4483362458)

_G.AutoFarm = false
_G.FarmSpeed = 0.05

local function getValidLeaves()
    local leaves = {}
    for _, v in pairs(game.Workspace:GetDescendants()) do
        if v:IsA("TouchTransmitter") then
            local part = v.Parent
            if part:IsA("BasePart") and part.CanCollide == false then 
                local name = part.Name:lower()
                local parentName = part.Parent.Name:lower()
                
                if not name:find("triple") and not name:find("cost") and not parentName:find("sign") then
                    table.insert(leaves, part)
                end
            end
        end
    end
    return leaves
end

Tab:CreateToggle({
   Name = "START AUTO FARM",
   CurrentValue = false,
   Flag = "FarmToggle",
   Callback = function(Value)
      _G.AutoFarm = Value
      task.spawn(function()
          while _G.AutoFarm do
              local targets = getValidLeaves()
              if #targets == 0 then
                  -- Se non trova nulla con i filtri sopra, prova a prendere tutto ciò che ha un TouchInterest
                  for _, v in pairs(game.Workspace:GetDescendants()) do
                      if v:IsA("TouchTransmitter") and v.Parent:IsA("BasePart") then
                          local p = v.Parent
                          if p.Name ~= "HumanoidRootPart" and p.Parent.Name ~= "Signs" then
                              local hrp = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                              if hrp then
                                  hrp.CFrame = p.CFrame
                                  task.wait(_G.FarmSpeed)
                              end
                          end
                      end
                      if not _G.AutoFarm then break end
                  end
              else
                  for _, leaf in pairs(targets) do
                      if not _G.AutoFarm then break end
                      local hrp = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                      if hrp then
                          hrp.CFrame = leaf.CFrame
                          task.wait(_G.FarmSpeed)
                      end
                  end
              end
              task.wait(0.1)
          end
      end)
   end,
})

Tab:CreateSlider({
   Name = "Speed TP",
   Range = {0, 0.5},
   Increment = 0.01,
   Suffix = "s",
   CurrentValue = 0.05,
   Flag = "Speed",
   Callback = function(Value)
      _G.FarmSpeed = Value
   end,
})