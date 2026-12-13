local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer

local function highlightPlayer(player, character)
    if player == localPlayer then
        return
    end

    local old = character:FindFirstChild("GreenHighlight")
    if old then
        old:Destroy()
    end

    local highlight = Instance.new("Highlight")
    highlight.Name = "GreenHighlight"
    highlight.Adornee = character
    highlight.FillColor = Color3.fromRGB(0, 255, 0)
    highlight.OutlineColor = Color3.fromRGB(0, 255, 0)
    highlight.FillTransparency = 0.5
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Parent = character
end

local function setupPlayer(player)
    if player == localPlayer then
        return
    end

    player.CharacterAdded:Connect(function(character)
        highlightPlayer(player, character)
    end)

    if player.Character then
        highlightPlayer(player, player.Character)
    end
end

for _, player in ipairs(Players:GetPlayers()) do
    setupPlayer(player)
end

Players.PlayerAdded:Connect(setupPlayer)

