--ngl ts is awful

local kiryu = workspace.Bots.AI:FindFirstChild("Legendary Dragon")
local lp = game.Players.LocalPlayer
local lpc = lp.Character

if kiryu then
	local ignoreclone = kiryu.Ignore:Clone()
	ignoreclone.Parent = nil
	for _, v in pairs(ignoreclone:GetChildren()) do
	    local weld = v:FindFirstChildOfClass("Weld")
	    if weld then
	        local part = weld.Name:split(" 🡪 ")[1]
	        if part then
	            local foundpart = lpc:FindFirstChild(part)
	            if foundpart then
	                weld.Part0 = foundpart
	            end
	        end
	    end
	end
	ignoreclone.Parent = lpc
	local function changecolors()
	    for _, v in pairs(lpc:GetChildren()) do
	        if v:IsA("MeshPart") then
	            local kiryupart = kiryu:FindFirstChild(v.Name)
	            if kiryupart then
	                v.Color = kiryupart.Color
	                v.Material = kiryupart.Material
	            end
	        elseif v:IsA("Accessory") or v:IsA("Shirt") or v:IsA("Pants") then
	            v:Destroy()
	        end
	    end
	end
	changecolors()
	lpc.Head.face.Texture = kiryu.Head.face.Texture
	lpc["Body Colors"].HeadColor3 = kiryu.Head.Color
	changecolors() --idk how this solves it
	
	local function makefake(partname)
	    local part = lpc:FindFirstChild(partname)
	    if part then
	        local clone = part:Clone()
	        clone.Name = "secret"
	        clone:ClearAllChildren()
	        part.Transparency = 1
	        clone.Parent = lpc
	        local weld = Instance.new("WeldConstraint")
	        weld.Part0 = clone
	        weld.Part1 = part
	        weld.Parent = clone
	    end
	end
	
	makefake("LeftHand");makefake("LeftFoot");makefake("RightHand");makefake("RightFoot")
end
local RS = game:GetService("ReplicatedStorage")
local RF = game:GetService"ReplicatedFirst"
local moves = RF.Moves
local client = lp.PlayerGui.Interface.Client
local styles = RS.Styles
local ME = RS.Events.ME
local realbrawler = styles.Brawler
local realtiger = styles["堂島の龍"]
realtiger.H_Fallen.Value = "H_FallenBeatdown"

local mt = getrawmetatable(game)
local oldNamecall = mt.__namecall
local oldIndex = mt.__index
setreadonly(mt, false)
mt.__namecall = newcclosure(function(self, ...)
	if checkcaller() then return oldNamecall(self, ...) end
    local method = getnamecallmethod()
	if method == "FireServer" then
		if self ~= ME then return oldNamecall(self, ...) end
		local args = ...
		if args[1] == "changestyle" and args[2] == realtiger then
			return oldNamecall(self, {"changestyle", realbrawler})
		end
	--elseif method == "IsStudio" and getcallingscript() == client then
	--	return true
	end
    return oldNamecall(self, ...)
end)
local tauntmovespeed = moves.Taunt.AniSpeed
mt.__index = newcclosure(function(self, key)
	if checkcaller() then return oldIndex(self, key) end
	if oldIndex(self, "Name") == "AniSpeed" and key == "Value" and self ~= tauntmovespeed then
		return oldIndex(self, key) * 1.25
	elseif self == styles and key == "Brawler" then
		return realtiger	
	end
    return oldIndex(self, key)
end)
setreadonly(mt, true)

local ut = lpc.UpperTorso
local ca = ut.ChangeAura

local runservice = game:GetService"RunService"
local bcs = ColorSequence.new(realbrawler.Color.Value)
local dcs = ColorSequence.new(realtiger.Color.Value)
ca:GetPropertyChangedSignal("Color"):Connect(function()
	if ca.Color == bcs then
		ca.Color = dcs

		ut.RedUnusual.aura.Color = dcs
		ut.Unusual.glowylines.Color = dcs
		ut.Unusual.shinething.Color = dcs

		lpc.fx.spark.Color = dcs

		runservice.RenderStepped:Wait()
		ut.Evading.Color = dcs 
		--[[
			for some reason changing the evading color right after
			the signal doesnt do anything, so we just wait a frame
			and change it only then
		]]
	end
end)

lpc.Camera.Name = "Cameraf"
