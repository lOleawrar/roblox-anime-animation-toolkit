-- Place in ServerScriptService. Copy the source modules into
-- ReplicatedStorage/AnimeToolkit and the test module into this script.
local modules = game:GetService("ReplicatedStorage"):WaitForChild("AnimeToolkit", 10)
assert(modules, "Install AnimeToolkit modules first")
local ChargeMeter = require(modules.ChargeMeter)
local Scope = require(modules.EffectScope)
assert(ChargeMeter.fraction(1, 2) == 0.5)
assert(ChargeMeter.fraction(4, 2) == 1)
assert(not pcall(ChargeMeter.fraction, 1, 0))
local scope = Scope.new()
local folder = Instance.new("Folder")
folder.Parent = workspace
scope:Add(folder)
scope:Destroy()
assert(folder.Parent == nil)
scope:Destroy()
print("AnimeToolkit smoke assertions passed")
