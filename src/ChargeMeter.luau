-- Pure Luau charge calculation; time is supplied by the caller.
local ChargeMeter = {}
function ChargeMeter.fraction(elapsed: number, duration: number): number
    assert(duration > 0 and duration < math.huge, "Invalid duration")
    assert(elapsed == elapsed and math.abs(elapsed) < math.huge, "Invalid elapsed time")
    return math.clamp(elapsed / duration, 0, 1)
end
return ChargeMeter
