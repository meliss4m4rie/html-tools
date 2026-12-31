# Model Switching & Download Guide

**Local Browser AI** supports two ways to run models: **Local Ollama** (`127.0.0.1:11434`, recommended for desktop/laptop GPUs and custom GGUF models) and **Browser WebGPU** (`@mlc-ai/web-llm`, runs inside Chrome/Edge cache with zero external backend).

---

## 1. Switching Models in the Interface

### Using Local Ollama (`Engine: Local Ollama`)
1. Select **`Engine: Local Ollama`** in the top dropdown.
2. Pick a model from the **Installed** dropdown (press **↻** after downloading a new one), or type any tag into the **`Ollama tag`** box (for example: `huihui_ai/dolphin3-abliterated:8b`, `qwen3:8b`, or `gemma3:12b`).
3. Your chosen tag is saved automatically per agent in `localStorage`.

### Using Browser WebGPU (`Engine: Browser WebGPU`)
1. Select **`Engine: Browser WebGPU`** in the top dropdown.
2. Pick a model from the built-in dropdown (such as `Hermes 3 3B`, `Qwen 2.5 1.5B`, or `Qwen 2.5 Coder 1.5B`).
3. On first selection, the quantized model weights download directly into your browser cache and load offline on future visits.

---

## 2. Downloading Free Models with Ollama

**Easiest:** double-click `download-models.bat` (Windows) or run `./download-models.sh` (Mac, Linux) and pick a category from the menu.

**By hand:** open a terminal (PowerShell on Windows, Terminal on Linux/macOS) and run `ollama pull <tag>`:

```powershell
# Uncensored / Direct Assistant
ollama pull huihui_ai/dolphin3-abliterated:8b

# General & Coding
ollama pull qwen3:8b
ollama pull qwen2.5-coder:7b

# Fast Lightweight Laptop Model
ollama pull qwen3:4b
```

Check all models currently downloaded on your machine:
```powershell
ollama list
```

---

## 3. Running Hugging Face GGUF Models in Ollama

### Option A: Pull Directly from Hugging Face (`hf.co`)
Ollama can pull any public GGUF repository directly without manual `Modelfile` setup:
```powershell
ollama pull hf.co/bartowski/MN-12B-Mag-Mell-R1-GGUF:Q4_K_M
```
Then type `hf.co/bartowski/MN-12B-Mag-Mell-R1-GGUF:Q4_K_M` into the **Ollama tag** box in **Local Browser AI**.

### Option B: Import a Local `.gguf` File from Disk
1. Download a `.gguf` file from Hugging Face into a folder.
2. Create a plain text file named `Modelfile` in that folder:
   ```dockerfile
   FROM ./your-model-file.Q4_K_M.gguf
   PARAMETER temperature 0.8
   ```
3. Register it in Ollama:
   ```powershell
   ollama create my-custom-model -f Modelfile
   ```
4. Enter `my-custom-model` in the **Ollama tag** input box.

---

## 4. Changing Default Preset Models Permanently

To change the default models assigned to the five built-in presets, open `local-ai.html` (and `index.html`) in any text editor and update `DEFAULT_AGENTS`:

```javascript
const DEFAULT_AGENTS = {
  unrestricted: {
    name: "Unrestricted Assistant",
    memoryFile: "./memories/unrestricted-memory.md",
    model: "Hermes-3-Llama-3.2-3B-q4f16_1-MLC",
    ollamaModel: "huihui_ai/dolphin3-abliterated:8b",
    temperature: 0.65,
    builtIn: true
  }
  // ...
};
```

---

## 5. Removing Unused Models to Free Disk Space

```powershell
ollama rm <model-tag>
```
