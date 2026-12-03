# Indian Gangster Simulator

A Godot 4 open-world city sandbox prototype set in a fictional Indian-inspired city.

## Open the project
1. Install Godot 4.3 or newer.
2. Download or clone this repository.
3. In Godot, choose **Import** and select this folder: `Indian-Gangster-Simulator/project.godot`.
4. Open the project and press **F6** for the current scene or **F5** to run the game.

## Current prototype features
- Splash screen and main menu.
- Story Mode and Sandbox Mode entry points.
- Procedurally generated low-poly city blocks and roads.
- Third-person character movement, sprinting, jumping and mouse camera.
- A decorative yellow tuk-tuk in the city.
- Local save-game scaffold.
- ENet host/join custom-room prototype on port 8910.
- 120 mission/story concepts in `data/missions.json`.

## Controls
- WASD: move
- Mouse: look around
- Shift: sprint
- Space: jump
- E: reserved interaction key
- Esc: release mouse

## Important scope note
This is a playable foundation, not a finished GTA-scale game. The 120 entries are mission concepts, not fully implemented missions. The tuk-tuk is currently a world prop, not a drivable vehicle. Multiplayer is a basic connection scaffold; player synchronization, matchmaking, security, and internet deployment are not implemented. Story progression, NPCs, traffic, audio, polished art, mobile controls, and full vehicle systems remain future work.

## Performance
The project uses Godot's Compatibility renderer and simple procedural meshes to target older PCs and integrated graphics.

## Credits
Game concept and direction: Mubashir, with Noman and Izaan as planning collaborators.
