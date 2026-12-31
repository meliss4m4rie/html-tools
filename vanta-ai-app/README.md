# Vanta AI (Android app)

One app with three tabs, all styled in Vanta Neon, Cyber Neon or Pure OLED Black:

- **Chat**: local AI through Ollama (this phone, or another PC over Wi-Fi/Tailscale) or WebGPU in the app. Imports SillyTavern character cards (.png/.json) and lorebooks.
- **Characters**: built-in cards. TAU is included.
- **Image**: on-phone SD-Turbo (WebGPU), ComfyUI, or A1111/Forge.

## Get the APK (no Android Studio needed)

1. Make a new GitHub repo and upload everything in this folder, keeping the `.github` folder.
2. Open the **Actions** tab. "Build Android APK" runs by itself, or press **Run workflow**.
3. When it turns green (~5 min), open the run and download **Vanta-AI-apk**. Unzip it to get `Vanta-AI.apk`.
4. On your phone, open the APK and allow installing from that app if Android asks.

Push a tag like `v1.0.0` and the APK is attached to a GitHub Release too.

## Or install it as a web app (PWA)

Turn on GitHub Pages for the repo with the folder set to `/www`. If Pages only offers `/ (root)` or `/docs`, rename `www` to `docs` and change `webDir` in `capacitor.config.json`. Open the Pages link in Chrome, then use ⋮ → **Add to Home screen**.
Note: the Pages copy is https, so Chrome blocks plain `http://` addresses for Ollama or ComfyUI on your PC. The APK doesn't have that problem. With Pages, use Tailscale's https address (`tailscale serve`).

## Connecting to a PC

- Ollama: set `OLLAMA_HOST=0.0.0.0` and `OLLAMA_ORIGINS=*` on the PC, restart Ollama, then tap ⚙ in Chat and enter `http://PC-IP:11434`.
- ComfyUI: `python main.py --listen 0.0.0.0 --enable-cors-header "*"`
- Forge/A1111: `--api --listen --cors-allow-origins=*`

Only use these on your home network or Tailscale. Never port-forward them to the internet.

## Adding characters

Put a card PNG in `www/cards/` and add a line to the `CARDS` list in `www/index.html`.
