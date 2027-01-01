-- Reusable controller for one Animator; destroy on character removal.
local Controller = {}
Controller.__index = Controller
function Controller.new(animator)
    assert(typeof(animator) == "Instance" and animator:IsA("Animator"), "Animator required")
    return setmetatable({animator = animator, tracks = {}, assets = {}, current = nil, closed = false}, Controller)
end
function Controller:Load(name, id, looped)
    assert(not self.closed, "Controller destroyed")
    assert(not self.tracks[name], "Duplicate animation name")
    local digits = tostring(id):match("^%d+$")
    assert(digits, "Numeric animation asset ID required")
    local asset = Instance.new("Animation")
    asset.AnimationId = "rbxassetid://" .. digits
    local ok, track = pcall(function() return self.animator:LoadAnimation(asset) end)
    if not ok then asset:Destroy(); error(track) end
    track.Priority = Enum.AnimationPriority.Action
    track.Looped = looped == true
    self.tracks[name] = track
    self.assets[name] = asset
    return track
end
function Controller:Stop(fade)
    if self.current then self.current:Stop(fade or 0.15); self.current = nil end
end
function Controller:Play(name, fade)
    assert(not self.closed, "Controller destroyed")
    local track = assert(self.tracks[name], "Unknown animation")
    self:Stop(fade)
    track:Play(fade or 0.15)
    self.current = track
    return track
end
function Controller:Destroy()
    if self.closed then return end
    self.closed = true
    self:Stop(0)
    for _, track in pairs(self.tracks) do track:Destroy() end
    for _, asset in pairs(self.assets) do asset:Destroy() end
    table.clear(self.tracks)
    table.clear(self.assets)
end
return Controller
