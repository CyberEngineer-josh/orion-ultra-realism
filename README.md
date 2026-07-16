# Orion Ultra-Realism — Minecraft 26.1

A hand-tuned, ultra-realistic Minecraft build: path-traced-quality shaders, 128x PBR textures, 2 km+ render distance, overhauled worldgen, villages, dungeons and strongholds — optimized to run smoothly on a single laptop GPU.

Built and verified end-to-end on a Lenovo Legion 7 (RTX 5070 Laptop, 8 GB VRAM) at 2560×1600.

---

## What's Inside

| Layer | What it does |
|---|---|
| **Performance core** | Sodium, Lithium, FerriteCore, ImmediatelyFast, Entity Culling, Krypton, BadOptimizations, Dynamic FPS |
| **Visuals** | Iris + Complementary Unbound (Euphoria Patches), Bliss & Photon shaders, Distant Horizons (2–4 km LOD), Continuity, Physics Mod, Visuality, Particle Rain, Falling Leaves, LambDynamicLights, Camera Overhaul |
| **Audio & immersion** | Sound Physics Remastered, AmbientSounds, Presence Footsteps |
| **Animations** | Fresh Animations (+ all extensions), EMF/ETF, Not Enough Animations |
| **Worldgen** | Terralith, Tectonic (+ Lithostitched), Explorify, Geophilic |
| **Structures & villages** | Towns & Towers, Structory, YUNG's Better Dungeons / Strongholds / Witch Huts / Nether Fortresses, Dungeons & Taverns |
| **Textures** | Patrix 128x PBR (basic + addon + items + mobs + bonus) — *requires your own [Patrix Patreon](https://www.patreon.com/patrix) subscription (~$2)* |

**42 mods, 3 shader packs, 7 resource packs. Every version pinned and compatibility-verified on MC 26.1 + Fabric Loader 0.19.3.**

---

## Recommended Hardware

| | Minimum | Recommended (as built) | Notes |
|---|---|---|---|
| **GPU** | RTX 3060 / RX 6700 (8 GB VRAM) | RTX 5070 Laptop or better | Shaders + 128x PBR are GPU-bound |
| **CPU** | 6 cores / 12 threads | Intel Core Ultra 9 275HX (24 threads) | Worldgen + DH LOD building love threads |
| **RAM** | 16 GB system (8 GB to game) | 32 GB system (12 GB to game) | 128x textures need headroom |
| **Storage** | 10 GB free, SSD | NVMe SSD | HDD will stutter on chunk load |
| **OS / Java** | Windows 10/11 | Windows 11 | Java 25 bundled with Prism — no separate install |

### Measured performance (RTX 5070 Laptop, 2560×1600, Complementary Ultra profile)

| Scene | DH LOD 256 | DH LOD 128 |
|---|---|---|
| Wide mountain vistas | ~27 FPS | ~50–60 FPS |
| Forests / enclosed terrain | 60–95 FPS | 90–120 FPS |

FPS levers, in order of impact: DH render distance 256 → 128, Shadow resolution 4096 → 2048, Complementary profile Ultra → High.

---

## Installation

### 1. Install Prism Launcher

Download from [prismlauncher.org](https://prismlauncher.org/download/) and log in with your Microsoft account. (You need to own Minecraft: Java Edition.)

### 2. Create the instance

In Prism: **Add Instance** → name it `Orion 26.1` → Minecraft version **26.1** → under Mod Loader pick **Fabric 0.19.3** → OK.

### 3. Run the installer

Open PowerShell and run:

```powershell
Set-ExecutionPolicy -Scope Process Bypass -Force
.\install.ps1
```

The script downloads all 42 mods, 3 shader packs, and the Fresh Animations resource packs — every file pulled directly from the official Modrinth CDN with pinned versions. Nothing is redistributed by this repo.

### 4. Allocate memory (Prism GUI — required)

Instance → **Edit** → **Settings** → **Java** tab:
- **Maximum memory allocation: 12288 MiB** (use 8192 if you have 16 GB system RAM)
- **Java arguments:** `-XX:+UseZGC`

> Do NOT add `-XX:+ZGenerational` — it was removed in modern Java and silently breaks launching. Do not edit `instance.cfg` by hand; Prism overwrites it. Use the GUI.

### 5. Patrix textures (manual, one-time)

1. Subscribe at [patreon.com/patrix](https://www.patreon.com/patrix) (128x tier)
2. Download for MC 26.1 (Update 88): `basic`, `addon`, `items`, `mobs`, `bonus`
3. Drop the five zips into `instances\Orion 26.1\minecraft\resourcepacks\`

### 6. In-game setup (first launch)

1. **Options → Resource Packs** — enable, top to bottom:
   `Continuity default` → `Fresh Animations` → `FA Extensions` → `Patrix mobs` → `Patrix items` → `Patrix addon` → `Patrix bonus` → `Patrix basic`
2. **Options → Video Settings → Shader Packs** — select `ComplementaryUnbound_r5.8.1.zip`, open **Shader Pack Settings** → Profile **Ultra** (or **High** for smoother play)
3. **Pause menu → Distant Horizons** — render distance **128** (smooth) or **256** (cinematic)

### 7. Launch anytime

```powershell
.\launch.ps1
```

Or manually: `& "$env:LOCALAPPDATA\Programs\PrismLauncher\prismlauncher.exe" -l "Orion 26.1"`

---

## Recommended Seeds

| Seed | Character |
|---|---|
| `4534091602676855432` | Terralith showcase — alpine peaks, dramatic cliff regions near spawn |
| `-4530634556500121041` | Jagged snowy peaks over open water — DH silhouette heaven |

Worldgen mods only shape **newly generated chunks** — always create a fresh world after installing.

---

## Known Compatibility Rules (do not "fix" these)

| Rule | Why |
|---|---|
| **Iris must stay 1.10.9** | Iris 1.11.x requires Sodium 0.9.x, which does not exist for MC 26.1 |
| **No Wakes mod** | 0.6.0 crashes the server thread on entity splash (BetterDynamicTexture) |
| **No Cave Dust / Tree Harvester / Collective** | They hard-require MC 26.1.2; this pack is 26.1 |
| **Physics Mod EMF mixin warning** | Non-fatal, safe to ignore |
| **Patrix `item.properties` log spam** | Normal Patrix noise, safe to ignore |

## Exact Mod Manifest

Every pinned version and its official download URL lives in [`install.ps1`](install.ps1) — that file *is* the manifest.

---

## License & Distribution

This repository contains **no mod, shader, or texture files** — only documentation and scripts that download from each project's official Modrinth CDN. All mods remain the property of their authors under their own licenses. Patrix is paid content and must be obtained through the author's Patreon.

Per the [Minecraft EULA](https://www.minecraft.net/en-us/eula) and individual mod licenses, this pack may not be sold. If it saved you hours, tip the mod authors on their Modrinth pages — they did the heavy lifting.
