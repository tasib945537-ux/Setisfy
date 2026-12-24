# OVERGEARED: WORLD OF SATISFY

A standalone, offline-first 3D anime-fantasy RPG prototype built with Godot 4. This is a real game project, not a Minecraft world, server, mod, or add-on.

## Run
1. Install Godot 4.3 or newer.
2. Open this `game/` folder as a project.
3. Press F6/F5 (or the Run Project button).

## Prototype controls
- WASD / arrow keys: move
- Space: melee attack the training slime when nearby
- Q: cast Arcane Bolt (15 MP; target must be in range)
- E: talk to Mira the guide
- Android: on-screen directional and action buttons

## Current playable slice
- Procedurally generated low-poly meadow, path, trees and training yard
- Third-person character and follow camera
- Guide NPC with proximity interaction
- Training enemy and melee hit loop
- XP and level progression
- Melee and mana-based magic combat
- Local save for hero position, level, HP/MP, enemy health and defeated state
- Progress is saved when the app is paused or closed
- Touch-friendly directional and action buttons
- Godot Compatibility renderer for mobile-oriented testing

## Current limitations
This is the first greybox prototype, not a finished RPG. It currently uses primitive placeholder visuals, has one small test area, and has not yet been exported or device-tested as an APK. The next milestones are a touch camera/joystick, inventory and equipment, NPC schedules, quests, more regions, audio, original art, and Android performance testing.

## Performance and asset policy
The prototype uses simple geometry and the Compatibility renderer to keep the baseline lightweight. Only original or clearly licensed assets should be added; preserve required attribution and license notices.


## Android build
A GitHub Actions workflow builds a debug APK and uploads it as a workflow artifact when the Android workflow is triggered. See the Actions tab for the build result.
