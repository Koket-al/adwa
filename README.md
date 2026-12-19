# ADWA: The Untold Story

A 3D historical action-adventure game based on Ethiopian history, built step by step with **Godot 4.8** and **GDScript**.

## Current Foundation Scope

This repository currently contains the minimal Godot 4 project foundation:

- **Main Menu (`res://scenes/ui/main_menu.tscn`)**: Displays the **ADWA: THE UNTOLD STORY** title and a **Start Game** button that loads the 3D test scene.
- **3D Test Scene (`res://scenes/world/test_scene.tscn`)**: Basic 3D scene with a ground plane, procedural sky environment, directional sunlight with shadows, camera, and simple placeholder geometry.
- **Lightweight Renderer**: Configured with Godot 4's **Compatibility (`gl_compatibility`)** renderer (`OpenGL 3.3 / GLES3`) for smooth performance on modest Linux development hardware.

## Project Structure

```text
ADWA/
├── .gitattributes
├── .gitignore
├── README.md
├── icon.svg
├── icon.svg.import
├── project.godot
├── assets/
│   └── .gitkeep
├── scenes/
│   ├── ui/
│   │   └── main_menu.tscn
│   └── world/
│       └── test_scene.tscn
└── scripts/
    └── ui/
        ├── main_menu.gd
        └── main_menu.gd.uid
```

## Opening and Running on Linux Mint

### Prerequisites

- **Godot Engine 4.8** (Standard GDScript Linux `x86_64` build)
- OpenGL 3.3+ compatible GPU drivers (standard Mesa Intel/AMD or NVIDIA drivers on Linux Mint)

### Option 1: Open in the Godot Editor

1. Launch Godot 4 (`godot4` from a terminal or via your application menu).
2. In the Godot Project Manager, click **Import** (or **Scan**).
3. Select `/home/koket/Desktop/ADWA/project.godot` (or the cloned `ADWA` folder).
4. Click **Import & Edit** (or **Edit**).
5. Press **F5** (or click the **Play** button in the top-right toolbar) to launch the main menu, then click **Start Game** to open the 3D test scene.

### Option 2: Run from the Terminal

From inside the project directory:

```bash
cd /home/koket/Desktop/ADWA
godot4 --path .
```

To open the project directly in the Godot editor from the terminal:

```bash
godot4 --editor --path /home/koket/Desktop/ADWA
```

