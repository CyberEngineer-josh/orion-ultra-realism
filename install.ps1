# ============================================================
#  Orion Ultra-Realism 26.1 — Installer
#  Downloads all mods/shaders/resource packs (pinned versions)
#  directly from the official Modrinth CDN into a Prism instance.
#
#  Prereq: Prism Launcher instance named "Orion 26.1"
#          (Minecraft 26.1 + Fabric Loader 0.19.3)
#  Usage:  .\install.ps1              (default instance name)
#          .\install.ps1 -Instance "MyInstance"
# ============================================================
param([string]$Instance = "Orion 26.1")

$mc = "$env:APPDATA\PrismLauncher\instances\$Instance\minecraft"
if (-not (Test-Path "$env:APPDATA\PrismLauncher\instances\$Instance")) {
    Write-Host "ERROR: Prism instance '$Instance' not found." -ForegroundColor Red
    Write-Host "Create it first: Prism > Add Instance > MC 26.1 + Fabric 0.19.3" -ForegroundColor Yellow
    exit 1
}
New-Item -ItemType Directory -Force -Path "$mc\mods","$mc\shaderpacks","$mc\resourcepacks" | Out-Null
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$ProgressPreference = 'SilentlyContinue'
$UA = "OrionPack/1.0"

# ---------- MODS (41, pinned) ----------
$mods = [ordered]@{
# Performance core
"fabric-api-0.154.2+26.1.2.jar"              = "https://cdn.modrinth.com/data/P7dR8mSH/versions/lOQ4tyDD/fabric-api-0.154.2%2B26.1.2.jar"
"sodium-fabric-0.8.9+mc26.1.1.jar"           = "https://cdn.modrinth.com/data/AANobbMI/versions/uGvVQBnw/sodium-fabric-0.8.9%2Bmc26.1.1.jar"
"lithium-fabric-0.24.6+mc26.1.2.jar"         = "https://cdn.modrinth.com/data/gvQqBUqZ/versions/fQBdPR1m/lithium-fabric-0.24.6%2Bmc26.1.2.jar"
"ferritecore-9.0.0-fabric.jar"               = "https://cdn.modrinth.com/data/uXXizFIs/versions/d5ddUdiB/ferritecore-9.0.0-fabric.jar"
"ImmediatelyFast-Fabric-1.15.3+26.1.jar"     = "https://cdn.modrinth.com/data/5ZwdcRci/versions/xOA9hbpf/ImmediatelyFast-Fabric-1.15.3%2B26.1.jar"
"entityculling-fabric-1.10.5-mc26.1.jar"     = "https://cdn.modrinth.com/data/NNAgCjsB/versions/zAi8nQHj/entityculling-fabric-1.10.5-mc26.1.jar"
"krypton-0.3.0.jar"                          = "https://cdn.modrinth.com/data/fQEb0iXm/versions/kYAGItyj/krypton-0.3.0.jar"
"BadOptimizations-2.4.1-26.1-fabric.jar"     = "https://cdn.modrinth.com/data/g96Z4WVZ/versions/gjIvugXc/BadOptimizations-2.4.1-26.1-fabric.jar"
"dynamic-fps-3.11.7+26.1.0-fabric.jar"       = "https://cdn.modrinth.com/data/LQ3K71Q1/versions/HV67Kt1R/dynamic-fps-3.11.7%2Bminecraft-26.1.0-fabric.jar"
"sodium-extra-fabric-0.8.7+mc26.1.1.jar"     = "https://cdn.modrinth.com/data/PtjYWJkn/versions/1bz3AMCV/sodium-extra-fabric-0.8.7%2Bmc26.1.1.jar"
# Visuals / shaders infrastructure  (Iris MUST stay 1.10.9 on MC 26.1)
"iris-fabric-1.10.9+mc26.1.1.jar"            = "https://cdn.modrinth.com/data/YL57xq9U/versions/MwcLS51S/iris-fabric-1.10.9%2Bmc26.1.1.jar"
"EuphoriaPatcher-1.9.3-r5.8.1-fabric.jar"    = "https://cdn.modrinth.com/data/4H6sumDB/versions/7GNWrkGL/EuphoriaPatcher-1.9.3-r5.8.1-fabric.jar"
"DistantHorizons-3.2.0-b-26.1.2.jar"         = "https://cdn.modrinth.com/data/uCdwusMi/versions/c0SAW45X/DistantHorizons-3.2.0-b-26.1.2-fabric-neoforge.jar"
"continuity-3.0.1-beta.2+26.1.jar"           = "https://cdn.modrinth.com/data/1IjD5062/versions/l1mM6Ov7/continuity-3.0.1-beta.2%2B26.1.jar"
"visuality-0.7.13+26.1.jar"                  = "https://cdn.modrinth.com/data/rI0hvYcd/versions/rjaBaaYV/visuality-0.7.13%2B26.1.jar"
"particlerain-4.0.0-beta.10+26.1-fabric.jar" = "https://cdn.modrinth.com/data/nrikgvxm/versions/s4RPlVYL/particlerain-4.0.0-beta.10%2B26.1-fabric.jar"
"fallingleaves-2.0.7+26.1.jar"               = "https://cdn.modrinth.com/data/WhbRG4iK/versions/JYRSvzQW/fallingleaves-2.0.7%2B26.1.jar"
"CameraOverhaul-v2.1.1-fabric+mc26.1.jar"    = "https://cdn.modrinth.com/data/m0oRwcZx/versions/VDq7aIuZ/CameraOverhaul-v2.1.1-fabric%2Bmc%5B26.1-plus%5D-downgrade.jar"
"lambdynamiclights-4.11.0+26.1.2.jar"        = "https://cdn.modrinth.com/data/yBW8D80W/versions/NYmekdmx/lambdynamiclights-4.11.0%2B26.1.2.jar"
# Audio & immersion
"sound-physics-remastered-1.5.1+26.1.2.jar"  = "https://cdn.modrinth.com/data/qyVF9oeo/versions/y3vsp51g/sound-physics-remastered-fabric-1.5.1%2B26.1.2.jar"
"AmbientSounds_FABRIC_v6.3.5_mc26.1.jar"     = "https://cdn.modrinth.com/data/fM515JnW/versions/HqvKgb3J/AmbientSounds_FABRIC_v6.3.5_mc26.1.jar"
"CreativeCore_FABRIC_v2.14.13_mc26.1.jar"    = "https://cdn.modrinth.com/data/OsZiaDHq/versions/Zx1s0cYT/CreativeCore_FABRIC_v2.14.13_mc26.1.jar"
"PresenceFootsteps-1.13.3+26.1.jar"          = "https://cdn.modrinth.com/data/rcTfTZr3/versions/wpMVyDNf/PresenceFootsteps-1.13.3%2B26.1.jar"
# Animations
"entity_model_features-3.2.4-26.1-fabric.jar"= "https://cdn.modrinth.com/data/4I1XuqiY/versions/3AWXQABp/entity_model_features-3.2.4-26.1-fabric.jar"
"entity_texture_features-26.1-fabric-7.1.jar"= "https://cdn.modrinth.com/data/BVzZfTc1/versions/pzW03Rc5/entity_texture_features_26.1-fabric-7.1.jar"
"notenoughanimations-fabric-1.12.4.jar"      = "https://cdn.modrinth.com/data/MPCX6s5C/versions/f7Jte8km/notenoughanimations-fabric-1.12.4-mc26.1.jar"
# Config lib
"cloth-config-26.1.154.jar"                  = "https://cdn.modrinth.com/data/9s6osm5g/versions/GFM8zh9J/cloth-config-26.1.154.jar"
# Worldgen layer
"lithostitched-1.7.13-fabric-26.1.jar"       = "https://cdn.modrinth.com/data/XaDC71GB/versions/ynxuBCd2/lithostitched-1.7.13-fabric-26.1.jar"
"terralith-2.6.2.jar"                        = "https://cdn.modrinth.com/data/8oi3bsk5/versions/FCzSjHeG/Terralith_26.1_v2.6.2_Fabric.jar"
"tectonic-3.0.26-26.1.jar"                   = "https://cdn.modrinth.com/data/lWDHr9jE/versions/m8kKbg6R/tectonic-3.0.26-fabric-26.1.jar"
"explorify-1.6.5.jar"                        = "https://cdn.modrinth.com/data/HSfsxuTo/versions/CuBdAr31/Explorify%20v1.6.5.mod.jar"
"geophilic-3.6.jar"                          = "https://cdn.modrinth.com/data/hl5OLM95/versions/jDzSPLta/Geophilic%20v3.6.mod.jar"
"towns-and-towers-26.1.zip"                  = "https://cdn.modrinth.com/data/DjLobEOy/versions/E39wx2BN/t_and_t-datapack-26.x.zip"
"structory-1.3.7.zip"                        = "https://cdn.modrinth.com/data/aKCwCJlY/versions/OIcllpSf/Structory_v1.3.7.zip"
# Structure overhauls
"YungsApi-26.1.2-Fabric-6.1.0.jar"           = "https://cdn.modrinth.com/data/Ua7DFN59/versions/tg3ifUTK/YungsApi-26.1.2-Fabric-6.1.0.jar"
"Iceberg-26.1.2-fabric-1.4.1.1.jar"          = "https://cdn.modrinth.com/data/5faXoLqX/versions/7rUyNFgK/Iceberg-26.1.2-fabric-1.4.1.1.jar"
"YungsBetterDungeons-6.1.0.jar"              = "https://cdn.modrinth.com/data/o1C1Dkj5/versions/uDVYrK8a/YungsBetterDungeons-26.1.2-Fabric-6.1.0.jar"
"YungsBetterStrongholds-6.1.0.jar"           = "https://cdn.modrinth.com/data/kidLKymU/versions/2NIW1zHb/YungsBetterStrongholds-26.1.2-Fabric-6.1.0.jar"
"YungsBetterWitchHuts-5.1.0.jar"             = "https://cdn.modrinth.com/data/t5FRdP87/versions/9Qa0oCG4/YungsBetterWitchHuts-26.1.2-Fabric-5.1.0.jar"
"YungsBetterNetherFortresses-4.1.0.jar"      = "https://cdn.modrinth.com/data/Z2mXHnxP/versions/DwMJ0W1D/YungsBetterNetherFortresses-26.1.2-Fabric-4.1.0.jar"
"dungeons-and-taverns-5.2.0.jar"             = "https://cdn.modrinth.com/data/tpehi7ww/versions/Su1qplQ7/dungeons-and-taverns-5.2.0.jar"
}

# ---------- SHADERS ----------
$shaders = [ordered]@{
"ComplementaryUnbound_r5.8.1.zip" = "https://cdn.modrinth.com/data/R6NEzAwj/versions/VMHXIk50/ComplementaryUnbound_r5.8.1.zip"
"Bliss_v2.1.2.zip"                = "https://cdn.modrinth.com/data/ZvMtQlho/versions/kC2Y8q1P/Bliss_v2.1.2_%28Chocapic13_Shaders_edit%29.zip"
"photon_v1.3b.zip"                = "https://cdn.modrinth.com/data/lLqFfGNs/versions/gUv7fBPN/photon_v1.3b.zip"
}

# ---------- RESOURCE PACKS (free ones; Patrix is manual via Patreon) ----------
$packs = [ordered]@{
"FreshAnimations_v1.10.5.zip"  = "https://cdn.modrinth.com/data/50dA9Sha/versions/RGIzA5em/FreshAnimations_v1.10.5.zip"
"FA+All_Extensions-v1.9.2.zip" = "https://cdn.modrinth.com/data/YAVTU8mK/versions/R5ZGSF8A/FA%2BAll_Extensions-v1.9.2.zip"
}

function Get-Files($map, $dest, $label) {
    Write-Host "`n=== $label ($($map.Count)) ===" -ForegroundColor Cyan
    $i = 0; $fail = @()
    foreach ($k in $map.Keys) {
        $i++
        try {
            Invoke-WebRequest -Uri $map[$k] -OutFile "$dest\$k" -UserAgent $UA
            Write-Host ("  [{0,2}/{1}] {2}" -f $i, $map.Count, $k) -ForegroundColor Green
        } catch {
            Write-Host ("  [{0,2}/{1}] FAILED: {2}" -f $i, $map.Count, $k) -ForegroundColor Red
            $fail += $k
        }
    }
    return $fail
}

$failed = @()
$failed += Get-Files $mods    "$mc\mods"          "Mods"

# Tuned Camera Overhaul config (ships with the repo; ~1/3 default intensity)
New-Item -ItemType Directory -Force -Path "$mc\config" | Out-Null
if (Test-Path "$PSScriptRoot\config\cameraoverhaul.toml") {
    Copy-Item "$PSScriptRoot\config\cameraoverhaul.toml" "$mc\config\cameraoverhaul.toml" -Force
    Write-Host "`nApplied tuned Camera Overhaul config (smooth sway, no shake)" -ForegroundColor Green
}
$failed += Get-Files $shaders "$mc\shaderpacks"   "Shader packs"
$failed += Get-Files $packs   "$mc\resourcepacks" "Resource packs"

Write-Host "`n============================================" -ForegroundColor Cyan
if ($failed.Count -eq 0) {
    Write-Host "ALL FILES INSTALLED into '$Instance'" -ForegroundColor Green
} else {
    Write-Host "Done with $($failed.Count) failure(s): $($failed -join ', ')" -ForegroundColor Yellow
    Write-Host "Re-run the script — it will re-download only what it needs." -ForegroundColor Yellow
}
Write-Host @"

NEXT STEPS (manual, one-time):
 1. Prism > Edit > Settings > Java: Max memory 12288 MiB (8192 on 16GB PCs),
    Java arguments: -XX:+UseZGC
 2. Patrix 128x textures: subscribe at patreon.com/patrix, download the five
    MC 26.1 zips (basic/addon/items/mobs/bonus) into:
    $mc\resourcepacks
 3. Launch, then in-game: enable resource packs (Patrix basic at bottom,
    Fresh Animations near top), select ComplementaryUnbound shader, and set
    Distant Horizons render distance to 128 (smooth) or 256 (cinematic).
"@ -ForegroundColor White
