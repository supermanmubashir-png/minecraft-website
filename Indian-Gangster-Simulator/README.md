# Indian Gangster Simulator

A Godot 4 Indian-inspired open-city gameplay prototype.

## Import
1. Install Godot 4.3 or newer.
2. Download/clone this repository.
3. In Godot, select **Import** and choose `Indian-Gangster-Simulator/project.godot`.
4. Press **F5** to run.

## Playable features
- Splash screen and main menu.
- Story and sandbox entry modes.
- Procedurally generated low-poly city blocks and road network.
- Third-person player movement, sprinting, jumping and mouse camera.
- Enter and drive the yellow tuk-tuk; press E again to exit.
- Repeatable city delivery/exploration objectives with a world marker.
- ₹250 reward per completed objective.
- Save button stores cash and completed objective IDs locally.
- Basic ENet host/join room connection screen.

## Controls
- WASD: move / drive
- Mouse: look
- Shift: sprint on foot
- Space: jump
- E: interact / enter or exit tuk-tuk
- Esc: release mouse

## Current scope
This is an expanding prototype, not a finished GTA-scale release. The city is procedural and low-poly. Current objectives are repeatable prototype tasks, not 120 authored story missions. The tuk-tuk has simple arcade movement. Multiplayer currently creates a connection only; it does not yet synchronize player movement or game state. NPCs, traffic, voice acting, detailed interiors, full story campaign, touch controls, audio, advanced vehicle physics, and polished assets remain future work.

## Performance
Uses the Godot Compatibility renderer and simple meshes for older PCs and integrated graphics.

## Credits
Game concept and direction: Mubashir. Planning collaborators: Noman and Izaan.
