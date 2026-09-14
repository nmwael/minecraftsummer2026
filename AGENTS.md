# Summer 2026 Survival — Modpack Project

## Project Overview

A curated Minecraft 1.20.1 modpack for a parent and two children. The pack emphasizes exploration, dimension discovery, village enhancement, and decoration — with a family-friendly, cooperative experience.

## Players & Preferences

- **Child A** — Loves exploration and village enhancement. Enjoys venturing into new biomes, finding cool structures, and trading with villagers.
- **Child B** — Loves exploration and creative building with decoration. Enjoys gathering building materials, furnishing homes, and making bases look great.
- **Parent** — Wants a stable, polished pack that all three can enjoy together. Needs JourneyMap for navigation.

## Required Mod

- **JourneyMap** — essential for all players
- **Minecraft version: 1.20.1** (most mature modding version, largest ecosystem)
- **Loader: Forge 1.20.1** (or NeoForge 1.20.1 — both supported)

## Pack Design Principles

1. **Stability first** — prefer well-maintained, compatible mods. Avoid alpha/beta mods or known conflicts.
2. **Family-friendly** — no horror/gore mods, keep it age-appropriate.
3. **Performance matters** — include optimization mods (Embeddium, Radium) so it runs well on a range of hardware.
4. **Cooperative play** — prefer mods that work well in multiplayer/LAN.
5. **Vanilla-friendly dimensions** — dimension mods should not add invasive custom skill systems.

## Mod Categories

| Category | Included Mods |
|---|---|
| **Dimensions** | Twilight Forest, Astral Dimension, The Forgotten Dimensions |
| **Exploration / World Gen** | Biomes O' Plenty, Terralith, Alex's Caves, YUNG's full suite, Repurposed Structures, Towns and Towers, When Dungeons Arise (+ Seven Seas), Explorify, Dungeons and Taverns, Trek |
| **Village Enhancement** | CTOV, Lio's Overhauled Villages, Villages & Pillages, Guard Villagers, More Villagers |
| **Decoration / Building** | Quark, Supplementaries, Macaw's全套 (doors, trapdoors, fences, roofs, furniture, bridges, windows), Handcrafted, Chipped, Beautify, Decorative Blocks, Architect's Palette, Clayworks, Buzzier Bees |
| **Mobs / Pets** | Alex's Mobs, The Conjurer, Companion, Adorable Hamster Pets, Naturalist, Ecologics, Enderman Overhaul, Domestication Innovation, Critters and Companions, Artifacts |
| **Farming / Food** | Farmer's Delight, Nether's Delight, Cooking for Blockheads, RightClickHarvest |
| **Quality of Life** | JourneyMap, Waystones, JEI, Jade, AppleSkin, BetterF3, Inventory Profiles Next, Boss Checklist, FallingTree, Backpacked, Comforts, Chunky, Nature's Compass, Explorer's Compass |
| **Performance** | Embeddium, Radium, FerriteCore, ModernFix |
| **Multiplayer / Server** | *(none — FTB Chunks, FTB Teams, FTB Library banned)* |

## Dimension Mods (Vanilla-Friendly)

All dimension mods are selected for vanilla-friendly gameplay — no invasive skill systems, no custom RPG progression.

> **Removed:** The Bumblezone, Deeper and Darker, Blue Skies, and The Undergarden — already played too much on 26.1.2.

> **Banned:** The Aether, Ad Astra, Let's Do: Candlelight.

| Dimension | Theme | Bosses |
|---|---|---|
| Twilight Forest | Enchanted forest | 8 bosses |
| Astral Dimension | Broken magical world | Void Titan & dungeon bosses |
| The Forgotten Dimensions | Multiple smaller fantasy realms | Champion bosses |

## Tech Stack & Tools

- **Mod loader:** Forge 1.20.1 (or NeoForge 1.20.1)
- **Java:** 17 (required by Minecraft 1.20.x)
- **Development:** This devcontainer includes opencode.ai for AI-assisted modpack management
- **Distribution:** Can use a GitHub release with the modpack zip or point to a modrinth/packwiz pack.
- With the `AI_FUN_TOKEN` environment variable set, the `gh` CLI can be used from the AI environment to automate release creation and asset upload. For example, after tagging a new version and ensuring the `*.mrpack` files exist in the current directory, run:

```bash
export GH_TOKEN=$AI_FUN_TOKEN
gh release create v1.0.1 \
  --repo nmwael/minecraftsummer2026 \
  --notes "Release notes: bump version to 1.0.1, built client and server mrpacks." \
  --title "Summer 2026 Survival v1.0.1" \
  summer-2026-survival-client-1.0.1.mrpack summer-2026-survival-server-1.0.1.mrpack
```

The command above automatically uploads the listed mrpack files as assets, so they appear on the release page (e.g., https://github.com/nmwael/minecraftsummer2026/releases/tag/v1.0.1). No manual token configuration is needed.

## Roles and Responsibilities

**Architect**
The Architect oversees the overall design and coordination of the modpack development process. This role orchestrates the various @developer agents, ensuring their contributions align with the project vision, quality standards, and release goals. The Architect reviews contributions, validates mod compatibility, and ensures the final product is polished and ready for presentation to the family.

**Developer**
Developers focus on creating and maintaining individual mods or mod configurations. They implement new features, fix bugs, and optimize performance within their domains. Developers collaborate with the Architect to ensure their contributions meet quality standards and integration requirements.

**Quality Assurance (QA)**
The QA role verifies that all mods and configurations work correctly together, performs stability tests, and confirms that the final release meets family‑friendly criteria. QA also assists in documenting any issues and confirming that the final release is ready for distribution.

**Overall Quality Assurance**
The Architect, in collaboration with QA, ensures that the final modpack is stable, performant, and suitable for presentation to the family and potential wider audience. This includes final testing, documentation polishing, and versioning before release.

**Note:** The Architect role is read‑only. It only delegates and orchestrates tasks; it does not make direct modifications to the codebase or configuration.

## How the AI Should Help

- Research mods that fit the criteria above — check they're for 1.20.1, open-source, and actively maintained
- Suggest additions with brief reasoning for inclusion
- Resolve conflicts between mods, suggest load order, and recommend config tweaks

## Useful Commands

- Run the devcontainer to set up the environment
- Use opencode to search for mod info, compare mods, or generate configs
- Git commit messages should describe changes to the modpack (e.g., "rewrite modlist.md for Minecraft 1.20.1")

## Notes

- The repo name `minecraftsummer2026` is the pack name
- All three players will play together on a LAN world or small server
- Mods should be balanced — don't make survival too easy, but remove excessive grind
- 1.20.1 is the golden age of modding — most mods are stable and well-tested here

## Releasing the Modpack

1. **Increment the version** in `packwiz/pack.toml` (`version = "X.Y.Z"`).  
2. **Export the packs**: run `./build-mrpacks.sh`. This creates  
   `autumn2026-summer-2026-survival-client-<version>.mrpack` and  
   `autumn2026-summer-2026-survival-server-<version>.mrpack`.  
3. **Commit & tag**:  
   ```bash
   git add packwiz/*.mrpack
   git commit -m "Release vX.Y.Z"
   git tag -a vX.Y.Z -m "Release vX.Y.Z"
   git push origin main --tags
   ```  
4. **Create a GitHub Release**:  
   - Go to *Releases* on the repository page.  
   - Click *Draft a new release*, select the tag `vX.Y.Z`, fill in release notes, and publish.  
   - Upload the two `.mrpack` files as assets.  

   *(Alternatively, if the `gh` CLI is installed, run:*  
   `gh release create v2.0.0 --notes "Release notes: bump version to 2.0.0, built client and server mrpacks." --title "Summer 2026 Survival v2.0.0" autumn2026-summer-2026-survival-client-2.0.0.mrpack autumn2026-summer-2026-survival-server-2.0.0.mrpack`*  
   *to upload assets automatically.)*
