local Script = setmetatable({}, { __index = Base })
Script.__index = Script

function Script:onBeforeAttacked(server, battle, unit, other, payload)
    local growth = unit:getBonuses({type = "TARNUM_RUINS_EVASION_GROWTH"}):totalValue()
    if growth <= 0 or not self.val then
        return Base.onBeforeAttacked(self, server, battle, unit, other, payload)
    end
    -- Keep the original single roll, damage reduction and cleanup.
    local cap = unit:getBonuses({type = "TARNUM_RUINS_EVASION_CAP"}):totalValue()
    local chance = math.min(cap > 0 and cap or 100, math.floor((self.val * (100 + growth) + 50) / 100))
    local params = setmetatable({val = chance}, {__index = self})
    return Base.onBeforeAttacked(params, server, battle, unit, other, payload)
end

return Script
