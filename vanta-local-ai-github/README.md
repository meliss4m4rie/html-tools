<div align="center">

<img src="assets/social-preview.png" alt="Local Browser AI Studio" width="720">

# Local Browser AI

**Chat with free AI models that run on your own computer.** One HTML file. No accounts, no cloud, no tracking.

[![License: MIT](https://img.shields.io/badge/License-MIT-9B5DE5.svg?style=flat-square)](LICENSE)
[![Engine: Ollama](https://img.shields.io/badge/Engine-Ollama-00F5D4.svg?style=flat-square)](https://ollama.com)
[![Engine: WebGPU](https://img.shields.io/badge/Engine-WebGPU-F15BB5.svg?style=flat-square)](https://webllm.mlc.ai)

</div>

---

## Install in 3 steps (Windows)

1. **Get the free tools** (skip any you already have)
   - [Ollama](https://ollama.com/download): runs the AI models
   - [Python](https://www.python.org/downloads/): tick **"Add python.exe to PATH"** when installing
2. **Download a model:** double-click **`download-models.bat`** and press **D** for the defaults, or pick a category.
3. **Start the app:** double-click **`launch-windows.bat`**. Your browser opens at `http://localhost:8080`.

That's it. Next time, just do step 3.

**Mac or Linux?** Same idea: run `./download-models.sh`, then `./launch-mac-linux.sh`. More detail is in [INSTALLATION.md](INSTALLATION.md).

> **Don't double-click `local-ai.html`.** Browsers block parts of it when it's opened as a file. Always use the launcher.

---

## What it does

- **Five ready-made agents:** Unrestricted, Roleplay, General, Coding, and Creative. Each has its own memory, model, and chat history. Make as many custom agents as you like.
- **Two engines:** **Local Ollama** (any model you download) or **Browser WebGPU** (runs small models right inside Chrome or Edge, nothing to install).
- **Character cards:** drag a SillyTavern `.png` or `.json` card onto the window. Try [`examples/nyx-sample-card.json`](examples/nyx-sample-card.json).
- **Memory editor:** change an agent's instructions any time, or load `.md` / `.txt` files into its memory.
- **Model picker:** a dropdown of the models you've downloaded (press ↻ to refresh), with a warning if a model is missing.
- **↻ Retry:** don't like a reply? Reroll it without retyping.
- **Three themes:** Vanta Neon, Cyber Neon, and Pure OLED Black.
- **Backups:** export and import chats as JSON.

Everything is saved in your browser. Nothing leaves your computer (except the one-time download of WebGPU models, if you use that engine).

---

## Why I built this

I made Local Browser AI to run local models and character cards smoothly on my **Lenovo Yoga 7 2-in-1 (16AKP10)**: 16 GB shared RAM, integrated AMD Ryzen AI graphics, no NVIDIA card, Windows 11 (ReviOS).

Heavy chat apps built on Electron or Node eat gigabytes of RAM that a 16 GB laptop needs for the model itself. Keeping the whole app in one plain HTML file leaves almost all of that memory for Ollama (4B to 8B models) or WebGPU (1.5B to 3B models). If it runs well on my laptop, it'll run on yours.

---

## Pick a model

| Your computer | Start with |
| :--- | :--- |
| 8 GB RAM | `qwen3:4b` or `llama3.2:3b` |
| 16 GB RAM | `qwen3:8b` or `huihui_ai/dolphin3-abliterated:8b` (the defaults) |
| 32 GB+ RAM | `gemma3:12b` or `mistral-nemo:12b` |

Pick it from the **Installed** dropdown in the app, or type its name in the tag box. Each agent remembers its own. The full list by category is in [MODELS.md](MODELS.md), and [MODEL_GUIDE.md](MODEL_GUIDE.md) covers Hugging Face `.gguf` files.

---

## Something not working?

| You see | Fix |
| :--- | :--- |
| "Can't reach Ollama" | Open Ollama from the Start menu, then refresh the page. |
| "isn't downloaded yet" | Run the `ollama pull ...` command it shows, or use `download-models.bat`. |
| Page is blank or stuck loading | You opened the file directly. Use `launch-windows.bat`. |
| WebGPU error | Use Chrome or Edge, or switch the engine to Local Ollama. |
| "Address already in use" | The app is already running. Go to `http://localhost:8080`. |

---

## Docs

| File | What's in it |
| :--- | :--- |
| [INSTALLATION.md](INSTALLATION.md) | Step-by-step setup for Windows, Mac, Linux, and GitHub Pages |
| [MODELS.md](MODELS.md) | Free models by category with download commands |
| [MODEL_GUIDE.md](MODEL_GUIDE.md) | Switching models, Hugging Face GGUFs, changing defaults |
| [REQUIREMENTS.md](REQUIREMENTS.md) | Hardware and software needed |
| [CONTRIBUTING.md](CONTRIBUTING.md) | How to help |
| [CHANGELOG.md](CHANGELOG.md) | What changed in each version |

## License

[MIT](LICENSE). Free to use, change, and share. Each AI model has its own license; check the model's page before commercial use.
