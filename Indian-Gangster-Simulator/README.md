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
- Moving low-poly traffic and roaming pedestrian NPCs.\n- A 12-chapter authored story outline with named contacts, dialogue, objectives and rewards.\n- Mobile touch action buttons on mobile builds.\n- A basic community-house entrance interaction and multiplayer avatar synchronization scaffold.\n- Repeatable city delivery/exploration objectives with a world marker.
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
This is an expanding prototype, not a finished GTA-scale release. The city is procedural and low-poly. Current objectives are repeatable prototype tasks, not 120 authored story missions. The tuk-tuk has simple arcade movement. Multiplayer currently creates a connection only; it does not yet synchronize player movement or game state. The 12-chapter campaign is a first authored pass with waypoint objectives; it is not yet a cinematic, branching campaign. NPCs and traffic use simple placeholder meshes and basic movement. The interior is a simple prototype space. Multiplayer avatar synchronization is a scaffold and still needs server/client spawning, interpolation testing and reliable session management. Mobile controls are basic touch actions. Sound design, detailed vehicle models, richer interiors, traffic rules, mission cutscenes, and final environment art remain future work.

## Performance
Uses the Godot Compatibility renderer and simple meshes for older PCs and integrated graphics.

## Credits
Game concept and direction: Mubashir. Planning collaborators: Noman and Izaan.
