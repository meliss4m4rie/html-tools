# Installation

You need two free programs: **Ollama** (runs the AI) and **Python** (serves the page to your browser). The app itself needs no installing.

---

## Windows 10 / 11

1. **Install Ollama:** [ollama.com/download](https://ollama.com/download). After it installs, you'll see a llama icon in the system tray.
2. **Install Python:** [python.org/downloads](https://www.python.org/downloads/). On the first screen, tick **"Add python.exe to PATH"**.
3. **Download this repo:** click the green **Code** button on GitHub, then **Download ZIP**. Right-click the ZIP and choose **Extract All**.
4. **Get a model:** open the extracted folder and double-click **`download-models.bat`**.
   - Press **D** for the two default models (about 10 GB), or
   - Pick a category and the numbers you want. Light models suit 8 GB RAM, Medium 16 GB, Heavy 32 GB+.
5. **Start it:** double-click **`launch-windows.bat`**. Your browser opens the app.

To stop it, close the small minimized server window.

**Windows says "Windows protected your PC"?** Click **More info**, then **Run anyway**. The `.bat` files are plain text, so you can open them in Notepad to see exactly what they do.

---

## Mac

1. Install [Ollama](https://ollama.com/download) and open it once.
2. Python 3 usually comes with your Mac. If not, get it from [python.org](https://www.python.org/downloads/).
3. Download and unzip this repo, then open **Terminal** in that folder and run:
   ```bash
   chmod +x *.sh
   ./download-models.sh
   ./launch-mac-linux.sh
   ```

## Linux / WSL2

```bash
curl -fsSL https://ollama.com/install.sh | sh
git clone https://github.com/<your-username>/<repo-name>.git
cd <repo-name>
chmod +x *.sh
./download-models.sh
./launch-mac-linux.sh
```

---

## No Ollama? Use Browser WebGPU

You can skip Ollama completely. Start the app, set **Engine** to **Browser WebGPU**, and pick a model. Chrome or Edge downloads it once (1 to 5 GB) and keeps it cached. Small models only, and you need a reasonably modern graphics chip.

---

## Hosting on GitHub Pages (optional)

This gives you a link anyone can open, like `https://<your-username>.github.io/<repo-name>/`.

1. In your repo, go to **Settings → Pages**.
2. Under **Source**, choose **Deploy from a branch**, then **main** and **/ (root)**. Save.
3. Wait a minute for the link to appear at the top of that page.

The WebGPU engine works on the live link for everyone. For the Ollama engine to work from the live link, each person has to let that site talk to their own Ollama, once:

```powershell
[System.Environment]::SetEnvironmentVariable("OLLAMA_ORIGINS", "https://<your-username>.github.io", "User")
```

Then quit Ollama from the tray and open it again. (On Mac: `launchctl setenv OLLAMA_ORIGINS "https://<your-username>.github.io"`, then restart Ollama.)

Use your own site address instead of `*`. Setting it to `*` lets **any** website use your Ollama. Running the app locally with the launcher needs none of this, because Ollama already allows `localhost`.

---

## Optional: keep models on another drive

Models are big. To store them on `D:` instead of `C:`, set where Ollama keeps them, then restart Ollama:

```powershell
[System.Environment]::SetEnvironmentVariable("OLLAMA_MODELS", "D:\OllamaModels", "User")
```

Models you already downloaded stay in `%USERPROFILE%\.ollama\models` until you move them to the new folder.

---

## Manual start (if the launcher doesn't work)

Open a terminal in the folder and run:

```bash
python -m http.server 8080
```

Then open `http://localhost:8080/` in your browser.

## Troubleshooting

| Problem | Fix |
| :--- | :--- |
| "Can't reach Ollama" | Make sure Ollama is running (tray icon on Windows), then refresh. |
| "isn't downloaded yet" | Run the `ollama pull` command shown in the status bar. |
| "python is not recognized" | Reinstall Python and tick "Add python.exe to PATH". |
| Blank page or "Loading interface..." forever | You opened `local-ai.html` directly. Use the launcher. |
| "Reload ./memories/*.md" says no file | Keep the `memories` folder next to `local-ai.html`. |
| Replies are very slow | Pick a smaller model (Light tier in MODELS.md). |
| Port 8080 already in use | The app is already running. Open `http://localhost:8080/`. |
