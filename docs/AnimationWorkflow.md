# Blender to Roblox workflow

1. Inspect the actual rig in Studio. Record joint names, hierarchy and rest transforms.
2. Create a separate Blender collection. For Motor6D rigs preserve C0 and C1 and animate the local joint offset.
3. Verify one shoulder or elbow pose in both applications before animating.
4. Create ready, anticipation, release, follow-through and recovery poses from references you have permission to use.
5. Sample local transforms at 30 FPS and verify the imported animation on the same rig.
6. Publish using the Roblox animation editor with the appropriate experience permissions.
7. Load the resulting numeric asset ID with AnimationController. Use animation markers to synchronize effects.
8. Test respawn, cancellation, transitions and cleanup.

This is a manual workflow guide, not an automated MCP integration. No Blender or Studio execution has been verified by this repository.
