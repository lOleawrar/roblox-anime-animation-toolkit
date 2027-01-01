-- Own temporary effects and connections for one attack.
local Scope = {}
Scope.__index = Scope
function Scope.new()
    return setmetatable({items = {}, closed = false}, Scope)
end
local function dispose(item)
    if typeof(item) == "RBXScriptConnection" then
        item:Disconnect()
    elseif typeof(item) == "Instance" then
        item:Destroy()
    end
end
function Scope:Add(item)
    assert(typeof(item) == "Instance" or typeof(item) == "RBXScriptConnection", "Unsupported resource")
    if self.closed then dispose(item) else table.insert(self.items, item) end
    return item
end
function Scope:Destroy()
    if self.closed then return end
    self.closed = true
    for i = #self.items, 1, -1 do dispose(self.items[i]) end
    table.clear(self.items)
end
return Scope
