# Changelog

All notable changes to **Local Browser AI — Multi-Agent, Memory & Persona Studio** are documented here.

## [v11.0.0] - 2026-12-31
### Added
- **Installed models dropdown + ↻ refresh:** lists every model Ollama has pulled (`/api/tags`), next to the manual tag box.
- **↻ Retry:** reroll the latest reply (or a card greeting) without retyping.
- **Model downloader:** `download-models.bat` / `download-models.sh` with a menu by category (Unrestricted, Roleplay, General, Coding, Creative, Tiny), driven by `models.txt`.
- **Missing-model warning:** the status bar warns when a model isn't pulled yet or Ollama can't be reached.
- **One-click launchers:** `launch-windows.bat` and `launch-mac-linux.sh` start Ollama if needed, serve the folder, and open the browser.
- **Sample card:** `examples/nyx-sample-card.json`.
- Mobile layout, viewport tag, and a visible error message if the script ever fails.

### Fixed
- Ollama streaming no longer breaks when a JSON line is split across two network chunks.
- Ollama errors (missing model, bad tag) now show the real message.
- Streaming updates only the reply being written instead of redrawing the whole chat on every token.
- Corrupted saved data in `localStorage` no longer stops the app from loading.
- WebGPU mode explains when the browser has no WebGPU.

### Changed
- No more `OLLAMA_ORIGINS=*` advice. Local use needs nothing; hosted copies allow just their own address.
- Personal details removed from the default persona and memory presets.

## [v10.0.0] - 2026-12-31
### Added
- **Live UI Theme Switcher**: Added a persistent header theme selector (`localStorage`) with three color schemes powered by CSS custom properties:
  - **Vanta Neon** (`#0A0A10` dark backdrop, `#9B5DE5` purple, `#F15BB5` pink, `#00F5D4` cyan)
  - **Cyber Neon (Blue/Green)** (`#060911` dark navy backdrop, `#00A8FF` electric blue, `#39FF14` neon green, `#00E5FF` cyan)
  - **Pure OLED Black** (`#000000` true zero-nit black surfaces with `#1C1C1C` hairline borders and crisp `#E5E5E5` / `#00F5D4` accents)

## [v9.0.0] - 2026-12-31
### Added
- **SillyTavern Character Card Support**: Drag-and-drop or file-picker import for `.png` (Chara V2 & CCv3 `tEXt` metadata chunks) and `.json` character cards with automatic 96x96 WebP avatar thumbnails.
- **Char / User Persona Editor Drawer**: Dedicated fields for `{{char}}`, `{{user}}`, user appearance/persona details, scenario, and optional opening greeting (`first_mes`).
- **Disk Memory Presets (`./memories/*.md`)**: Added `Reload ./memories/*.md` button and automatic initial loading from relative Markdown files.
- **Full Session Backup & Restore**: Export and import complete JSON snapshots (chat history, core memory, model tags, and persona fields).
- **Knowledge File Loader**: Load or append `.md`, `.txt`, or `.json` files directly into an agent's Core Memory.
