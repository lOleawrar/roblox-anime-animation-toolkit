-- Run as a ModuleScript with the source module supplied by the test runner.
return function(ChargeMeter)
    assert(ChargeMeter.fraction(0, 2) == 0)
    assert(ChargeMeter.fraction(1, 2) == 0.5)
    assert(ChargeMeter.fraction(3, 2) == 1)
    assert(ChargeMeter.fraction(-1, 2) == 0)
    assert(not pcall(ChargeMeter.fraction, 1, 0))
end
