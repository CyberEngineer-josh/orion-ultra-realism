# Orion Ultra-Realism — Minecraft 26.1

A hand-tuned, ultra-realistic Minecraft build: path-traced-quality shaders, 128x PBR textures, 2 km+ render distance, overhauled worldgen, villages, dungeons and strongholds — optimized to run smoothly on a single laptop GPU.

Built and verified end-to-end on a Lenovo Legion 7 (RTX 5070 Laptop, 8 GB VRAM) at 2560×1600.

---

## What's Inside

| Layer | What it does |
|---|---|
| **Performance core** | Sodium, Lithium, FerriteCore, ImmediatelyFast, Entity Culling, Krypton, BadOptimizations, Dynamic FPS |
| **Visuals** | Iris + Complementary Unbound (Euphoria Patches), Bliss & Photon shaders, Distant Horizons (2–4 km LOD), Continuity, Visuality, Particle Rain, Falling Leaves, LambDynamicLights, Camera Overhaul (custom-tuned) |
| **Audio & immersion** | Sound Physics Remastered, AmbientSounds, Presence Footsteps |
| **Animations** | Fresh Animations (+ all extensions), EMF/ETF |
| **Worldgen** | Terralith, Tectonic (+ Lithostitched), Explorify, Geophilic |
| **Structures & villages** | Towns & Towers, Structory, YUNG's Better Dungeons / Strongholds / Witch Huts / Nether Fortresses, Dungeons & Taverns |
| **Textures** | Patrix 128x PBR (basic + addon + items + mobs + bonus) — *requires your own [Patrix Patreon](https://www.patreon.com/patrix) subscription (~$2)* |

**40 mods, 3 shader packs, 7 resource packs. Every version pinned and compatibility-verified on MC 26.1 + Fabric Loader 0.19.3.**

---

## Who This Pack Is For

This is a **no-compromise build**. It is tuned for one hardware class and is not intended to scale down to weaker machines. If your PC matches (or beats) the reference class below, you will get the experience shown — smooth, cinematic ultra-realism out of the box.

### Reference class (what it was built and verified on)

| Component | Reference build | Equivalent-or-better examples |
|---|---|---|
| **GPU** | RTX 5070 Laptop (8 GB VRAM) | Desktop: RTX 4070 / RTX 5070 / RX 7800 XT+ · Laptop: RTX 4080 / 5070 Ti / 5080 |
| **CPU** | Intel Core Ultra 9 275HX (24 threads) | Ryzen 9 7945HX / Intel i9-14900HX / any modern 16+ thread CPU |
| **RAM** | 32 GB DDR5 (12 GB allocated to the game) | 32 GB strongly recommended |
| **Storage** | NVMe SSD, ~10 GB free | Any NVMe SSD |
| **Display** | 2560×1600 | 1440p-class; at 4K expect to run the High profile |
| **OS / Java** | Windows 11 | Java 25 bundled with Prism — no separate install |

**Below this class?** The pack will run on an 8 GB-VRAM RTX 3060-class GPU with 16 GB RAM (allocate 8 GB), but expect to play on the High profile with DH 64–128 rather than the full cinematic experience. Anything weaker than that is not supported — this pack is deliberately not built for low-end scaling.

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

The script downloads all 40 mods, 3 shader packs, and the Fresh Animations resource packs — every file pulled directly from the official Modrinth CDN with pinned versions. Nothing is redistributed by this repo.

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
| **Patrix `item.properties` log spam** | Normal Patrix noise, safe to ignore |
| **Camera Overhaul must use the bundled config** | Default settings cause heavy screen shake; the installer applies [`config/cameraoverhaul.toml`](config/cameraoverhaul.toml) (~1/3 intensity) automatically |
| **No Not Enough Animations** | On MC 26.1 it breaks eating — food never finishes consuming (infinite eat loop, hunger never fills) |
| **Distant Horizons CPU Load must be lowered** | On default settings DH world-gen starves the server thread while exploring new terrain (`Can't keep up!` 20+ sec stalls — mobs freeze, hits don't register, eating won't complete). Fix: **Options → Video Settings → Distant Horizons → CPU Load → Low Impact** (or ~3 world-gen threads). LODs build slower but gameplay stays smooth; already-explored areas are cached and unaffected |

## Exact Mod Manifest

Every pinned version and its official download URL lives in [`install.ps1`](install.ps1) — that file *is* the manifest.

---

## License & Distribution

This repository contains **no mod, shader, or texture files** — only documentation and scripts that download from each project's official Modrinth CDN. All mods remain the property of their authors under their own licenses. Patrix is paid content and must be obtained through the author's Patreon.

Per the [Minecraft EULA](https://www.minecraft.net/en-us/eula) and individual mod licenses, this pack may not be sold. If it saved you hours, tip the mod authors on their Modrinth pages — they did the heavy lifting.
