# Indian Underworld: Rise of a Don

A Godot 4 Indian open-world adventure prototype starring Jack.

## Import
1. Open Godot 4.0 or newer.
2. Select Import and choose `Indian-Gangster-Simulator/project.godot`.
3. Open the project and press F5.

## Current prototype features
- New title, cinematic cover-art splash and cinematic menu with animated zoom, fade transitions, and original gold-accented controls.
- Original vector game icon and widescreen cinematic cover assets are included in SVG format for reliable Godot 4.0 importing.
- Story and sandbox entry modes.
- Compatibility renderer and upgraded procedural Indian-inspired city.
- Buildings with four-sided multi-mesh window grids, roof trims, entrance doors, and balcony ledges.
- Collision-backed ground plane so Jack and vehicles remain on the playable surface.
- Atmospheric sky, distance fog, warm directional sunlight, sidewalks, road markings and street lamps.
- Third-person mouse-look camera with sensitivity, vertical inversion and camera-distance settings.
- Remappable keyboard and mouse-button controls, duplicate-binding checks and reset-to-defaults.
- Jack is the named player character in the HUD.
- Enter and drive the yellow tuk-tuk; mouse-look works while driving.
- WASD movement and steering, X vehicle brake, Shift sprint, Space jump, E interact.
- Moving low-poly traffic and roaming pedestrian NPC prototypes.
- A 12-chapter authored story outline with waypoint objectives and rewards.
- Local save data for cash and completed objectives; mission IDs are converted safely from JSON arrays.

## Controls
Open Settings / Controls from the main menu to remap actions. Settings are saved in the user's local game data. Default controls: WASD move/steer, Shift sprint, Space jump, E interact/enter/exit, X brake, mouse to look, Escape to release the cursor.

## Scope and limitations
This is an actively developed prototype, not a finished commercial open-world game. The cinematic splash/menu uses the supplied game cover and original UI styling. The city visual update adds architectural detail and atmosphere, but remains far below GTA V production quality. Characters, traffic and vehicles still use simple prototype geometry. The campaign is a first authored pass with waypoint objectives, not yet a cinematic branching story. Multiplayer networking remains a connection prototype; synchronized gameplay is not complete. Sound, detailed interiors, polished character art, advanced traffic AI and further performance testing remain future work.

## Performance
Uses Godot's Compatibility renderer and lightweight procedural meshes for older PCs and integrated graphics. Shadow and city-detail performance still needs testing on the target computer.

## Credits
Game concept and direction: Mubashir. Planning collaborators: Noman and Izaan.
