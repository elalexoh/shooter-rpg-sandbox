# Shooter Sandbox (Godot 4.6)

A 3D first-person shooter (FPS) sandbox prototype developed in **Godot 4.6**, featuring a retro/PSX aesthetic (low-resolution rendering, vertex jitter/retro shaders) and fluid movement and combat mechanics.

The map is structured as a testing facility divided into a central lobby and four surrounding rooms designed to test different gameplay systems.

---

## 🎮 Key Features

*   **Retro/PSX Aesthetic:** Low-resolution viewport rendering with classic retro filters to emulate the visual style of the original PlayStation era.
*   **Advanced Player Controller:**
    *   Fluid and responsive first-person movement.
    *   Dash and wall-bounce mechanics to maximize mobility.
*   **Shooting Mechanics:**
    *   First-person weapon with recoil animations and bullet impacts.
    *   Realistic impacts on surfaces and test dummies (bullet holes, sparks, and blood effects).
    *   Floating damage numbers upon hitting targets.
*   **Goblin Target Dummies:** Interactive dummies using a custom Goblin 3D model, with aligned collision detection and real-time damage feedback.
*   **Dialogue & Interaction System:** Interactive NPCs and informative signboards to guide the player or provide context.
*   **Persistent Settings Menu:** Save and load system for game configurations (resolution, audio volumes, mouse sensitivity).

---

## 🗺️ Map Layout (5 Rooms)

The testing level is divided into:
1.  **Central Lobby (Spawn):** The starting point connecting all four testing rooms.
2.  **North Room (Movement):** An area with ramps, platforms, and stairs to test jumping, physics collisions, and maneuvers.
3.  **East Room (Combat):** A firing range equipped with Goblin dummies to test weapons, register damage, and view impact effects.
4.  **South Room (Interactions):** A zone containing NPCs and signboards to validate the dialogue system.
5.  **West Room (Environment):** An interactive space featuring environment props and objects.

---

## ⌨️ Controls

*   **W, A, S, D:** Move.
*   **Space:** Jump.
*   **Shift / Left Click (based on config):** Dash.
*   **Left Click:** Shoot.
*   **E / Enter:** Interact with NPCs and signs.
*   **Escape:** Pause / Settings menu.

---

## 🛠️ Tech Stack & Architecture

*   **Engine:** Godot Engine 4.6 (GDScript).
*   **Visual Effects:** Custom retro shaders for the PSX look.
*   **Persistence:** Save/load configuration using Godot's native ConfigFile format.
*   **Web Deployment Ready:** Pre-configured with `COOP` and `COEP` headers via a custom `netlify.toml` file for seamless hosting on platforms like Netlify or itch.io.
