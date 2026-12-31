# System & Runtime Requirements

**Local Browser AI** is a zero-build, single-file web application (`local-ai.html` / `index.html`). It requires no `npm install`, bundler, or server-side database.

---

## 0. Reference Hardware & Origin Spec

This project was built and tested around constrained laptop hardware rather than multi-GPU workstations:

- **Primary Development Machine:** **Lenovo Yoga 7 2-in-1 (`16AKP10`)**
  - **System Memory:** 16 GB shared RAM
  - **Graphics:** Integrated AMD Ryzen AI iGPU (no discrete NVIDIA VRAM)
  - **OS:** Windows 11 (`ReviOS`)
- **Design Goal:** Zero background Electron/Node overhead so almost all 16 GB of shared RAM remains free for quantized LLM weights (`4B–8B` in Ollama or `1.5B–3B` in WebGPU) and context windows.

---

## 1. Browser Requirements

- **Recommended Browsers:** Google Chrome 113+, Microsoft Edge 113+, Brave, or Firefox (Ollama mode).
- **Local Storage:** Enabled (`localStorage` is used to persist per-agent chat history, custom agents, imported character cards, and edited system memories).
- **WebGPU Support *(Optional)*:** Required only when switching the engine dropdown from **Local Ollama** to **Browser WebGPU** (`@mlc-ai/web-llm`). Check `chrome://gpu` or `edge://gpu` to verify WebGPU is hardware-accelerated.

---

## 2. Local HTTP Server (Required)

Opening `local-ai.html` directly (`file:///`) breaks memory loading. The included `launch-windows.bat` / `launch-mac-linux.sh` start a server for you. Or use any static file server:

- **Python 3.x** *(used by the launchers)*: `python -m http.server 8080`
- **Node.js** *(Optional)*: `npx serve -p 8080`
- **VS Code** *(Optional)*: Live Server extension

---

## 3. Inference Backend Requirements

### Option A: Local Ollama (Default & Recommended)
- **Ollama:** v0.5.0 or newer running locally at `http://127.0.0.1:11434`.
- **Browser access:** nothing to set when you run the app on `localhost` (Ollama allows it by default). Only a hosted copy, such as GitHub Pages, needs `OLLAMA_ORIGINS` set to that site's address. See [INSTALLATION.md](INSTALLATION.md).
- **Internet Access:** None required once models are pulled.

### Option B: Browser WebGPU (`@mlc-ai/web-llm`)
- **CDN Access (First Run):** Loads `@mlc-ai/web-llm` from `https://esm.run/@mlc-ai/web-llm` and downloads model weights into browser IndexedDB/Cache Storage.
- **Offline Caching:** Once a model finishes downloading, subsequent sessions load directly from browser cache.

---

## 4. Recommended Hardware Tiers

| Tier | RAM / VRAM | Recommended Models |
| :--- | :--- | :--- |
| **Laptop with built-in graphics (reference spec)** | 8 GB – 16 GB shared RAM (e.g. Lenovo Yoga 7 `16AKP10`) | `qwen3:4b`, `Qwen2.5-1.5B-Instruct-q4f16_1-MLC` |
| **Mid-Range Desktop / Laptop GPU** | 6 GB – 8 GB VRAM + 16 GB+ RAM | `huihui_ai/dolphin3-abliterated:8b`, `qwen3:8b`, `gemma3:12b` |
| **High-VRAM Workstation** | 12 GB – 24 GB+ VRAM | `gemma3:12b`, `qwen3-coder:30b`, `qwen3:14b`, `mistral-nemo:12b` |


Full list with download commands: [MODELS.md](MODELS.md).
