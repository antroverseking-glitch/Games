# One Day Surface Ruins (Minecraft Bedrock Addon)

This addon is now organized in **Minecraft-ready pack folders** so you can directly copy/import it.

## Ready-to-use folder structure

```text
addons/one_day_surface_ruins/
├── packs/
│   ├── OneDaySurfaceRuins_BP/   # Behavior Pack (manifest at root)
│   └── OneDaySurfaceRuins_RP/   # Resource Pack (manifest at root)
├── tools/
│   └── package_addon.sh         # builds .mcpack + .mcaddon
└── dist/                        # build output
```

## Option A: Copy directly to Minecraft development folders

### Windows (Bedrock)
Copy:
- `packs/OneDaySurfaceRuins_BP` →
  `%LOCALAPPDATA%/Packages/Microsoft.MinecraftUWP_8wekyb3d8bbwe/LocalState/games/com.mojang/development_behavior_packs/`
- `packs/OneDaySurfaceRuins_RP` →
  `%LOCALAPPDATA%/Packages/Microsoft.MinecraftUWP_8wekyb3d8bbwe/LocalState/games/com.mojang/development_resource_packs/`

### Android (Bedrock)
Copy:
- `packs/OneDaySurfaceRuins_BP` →
  `games/com.mojang/development_behavior_packs/`
- `packs/OneDaySurfaceRuins_RP` →
  `games/com.mojang/development_resource_packs/`

Then enable both packs in your world settings.

## Option B: Build importable `.mcaddon`

From repo root:

```bash
bash addons/one_day_surface_ruins/tools/package_addon.sh
```

This generates in `addons/one_day_surface_ruins/dist/`:
- `OneDaySurfaceRuins_BP.mcpack`
- `OneDaySurfaceRuins_RP.mcpack`
- `OneDaySurfaceRuins.mcaddon`

Double-click `.mcaddon` to import in Bedrock.

## Structure files you still need to add

Place your exported structure files into:
- `packs/OneDaySurfaceRuins_BP/structures/surface_ruin_a.mcstructure`
- `packs/OneDaySurfaceRuins_BP/structures/surface_ruin_b.mcstructure`
- `packs/OneDaySurfaceRuins_BP/structures/surface_ruin_c.mcstructure`

And make sure in-game structure identifiers are:
- `oneday:surface_ruin_a`
- `oneday:surface_ruin_b`
- `oneday:surface_ruin_c`

## In-game testing commands
- `/function oneday/spawn_ruin`
- `/function oneday/spawn_all_ruins`

## Notes
- If natural spawn is too rare, increase `iterations` values in `packs/OneDaySurfaceRuins_BP/feature_rules/*.json`.
