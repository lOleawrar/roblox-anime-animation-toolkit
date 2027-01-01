# Getting started

This early-stage toolkit contains independent Luau utilities. Copy source files into ModuleScripts in Roblox Studio. ChargeMeter calculates normalized charge from elapsed time; EffectScope owns temporary Instances and event connections.

For multiplayer, calculate elapsed charge on the server using server-recorded start times. Never award rewards based on client-reported charge.

To test ChargeMeter, import the test file as a ModuleScript and call its returned function with the required ChargeMeter module. The assertions should complete without errors.

For effects, create a scope with EffectScope.new(), add temporary attachments or emitters with scope:Add(instance), and call scope:Destroy() on cancellation, death or completion.

## Status

These utilities and test cases are initial implementations. Roblox Studio execution, multiplayer behavior and mobile performance have not been verified. Blender integration and attack-specific effects are planned, not implemented.
