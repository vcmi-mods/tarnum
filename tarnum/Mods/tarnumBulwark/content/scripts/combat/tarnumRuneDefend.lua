-- QA03 candidate: additive specialty trigger, no Bulwark file overrides.
-- Bulwark runes.lua consumes RUNE_LEVEL_PENDING at ACTION_FINISHED.
local Base = require("battleEvent/battleEvent")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

local PENDING = "RUNE_LEVEL_PENDING"
function Script:onDefend(server, battle, unit, other)
    if not unit:isAlive() then return end
    -- Keep the largest gain for this action; normal Bulwark grants 3.
    local current = unit:getBonusesValue({type = PENDING})
    if current >= 4 then return end
    server:removeUnitBonuses(battle, unit, unit:getBonuses({type = PENDING}))
    server:addUnitBonus(battle, unit, {
        type = PENDING, sourceType = ENUM.BonusSource.other,
        val = 4, valueType = ENUM.BonusValueType.baseNumber,
        duration = ENUM.BonusDuration.oneBattle
    }, false)
end
return Script
