local lplr = game.Players.LocalPlayer
local camera = workspace.CurrentCamera
local worldToViewportPoint = camera.worldToViewportPoint

local DrawESP = true   -- Toggle ESP on/off
local TeamCheck = false -- Toggle team check on/off

local LegOff = Vector3.new(0,3,0)

-- Function to make Distance ESP for a player
local function CreateESP(v)
    if v == lplr then return end

    -- Distance ESP
    local DistText = Drawing.new("Text")
    DistText.Visible = false
    DistText.Size = 13
    DistText.Center = true
    DistText.Outline = true
    DistText.Color = Color3.new(0.8,0.8,0.8)

    -- Update loop
    game:GetService("RunService").RenderStepped:Connect(function()
        if DrawESP then
            if TeamCheck and lplr.Team == v.Team then
                DistText.Visible = false
                return
            end

            if v.Character and v.Character:FindFirstChild("HumanoidRootPart") and v.Character:FindFirstChild("Humanoid") and v.Character.Humanoid.Health > 0 then
                local RootPart = v.Character.HumanoidRootPart
                local RootPosition, OnScreen = worldToViewportPoint(camera, RootPart.Position)
                local LegPosition = worldToViewportPoint(camera, RootPart.Position - LegOff)

                if OnScreen then
                    local distance = (lplr.Character and lplr.Character:FindFirstChild("HumanoidRootPart")) 
                        and (lplr.Character.HumanoidRootPart.Position - RootPart.Position).Magnitude or 0

                    DistText.Text = "[" .. math.floor(distance) .. "m]"
                    DistText.Position = Vector2.new(RootPosition.X, LegPosition.Y)
                    DistText.Visible = true
                else
                    DistText.Visible = false
                end
            else
                DistText.Visible = false
            end
        else
            DistText.Visible = false
        end
    end)
end

-- Apply ESP to all current players
for _,v in pairs(game.Players:GetPlayers()) do
    CreateESP(v)
end

-- Apply ESP to players who join later
game.Players.PlayerAdded:Connect(function(v)
    CreateESP(v)
end)
