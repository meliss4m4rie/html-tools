# Free Local AI Models (by category)

Every model here is free and open-weights. Each one runs on your own computer through [Ollama](https://ollama.com). The easy way to get them is the downloader: run `download-models.bat` on Windows, or `./download-models.sh` on Mac or Linux. It shows a menu of these categories.

To get one model by hand, copy its command into a terminal. Then paste the model name (everything after `ollama pull`) into the **Ollama tag** box in the app.

### Which size fits your computer?

| Your computer | Pick models of about | Tier tag below |
| :--- | :--- | :--- |
| 8 GB RAM, no graphics card | 1B to 4B | 🟢 Light |
| 16 GB RAM, or a 6 GB+ graphics card | 7B to 9B | 🟡 Medium |
| 32 GB+ RAM, or a 12 GB+ graphics card | 12B to 30B | 🔴 Heavy |

The sizes listed are the download size (roughly how much memory the model also needs).

---

## 1. Unrestricted (abliterated)
For the **Unrestricted Assistant** preset: direct answers with fewer refusals.

| Model | Size | Tier | Command |
| :--- | :--- | :--- | :--- |
| Dolphin 3.0 Llama 3.1 8B, abliterated **(default)** | ~4.9 GB | 🟡 | `ollama pull huihui_ai/dolphin3-abliterated:8b` |
| Dolphin 3.0 Llama 3.1 8B | ~4.9 GB | 🟡 | `ollama pull dolphin3:8b` |
| Qwen 2.5 7B, abliterated | ~4.7 GB | 🟡 | `ollama pull huihui_ai/qwen2.5-abliterate:7b` |
| Llama 3.2 3B, abliterated | ~2.0 GB | 🟢 | `ollama pull huihui_ai/llama3.2-abliterate:3b` |
| Dolphin Mistral 24B Venice Edition | ~14 GB | 🔴 | `ollama pull hf.co/bartowski/cognitivecomputations_Dolphin-Mistral-24B-Venice-Edition-GGUF:Q4_K_M` |

In-browser (WebGPU) option: **Hermes 3 3B** or **Hermes 3 8B** from the app's model menu.

## 2. Roleplay and character cards
For the **Roleplay & Uncensored** preset and imported SillyTavern `.png` / `.json` cards.

| Model | Size | Tier | Command |
| :--- | :--- | :--- | :--- |
| Dolphin 3.0 8B, abliterated **(default)** | ~4.9 GB | 🟡 | `ollama pull huihui_ai/dolphin3-abliterated:8b` |
| Stheno v3.2 8B | ~4.9 GB | 🟡 | `ollama pull hf.co/bartowski/L3-8B-Stheno-v3.2-GGUF:Q4_K_M` |
| Lumimaid v0.2 8B | ~4.9 GB | 🟡 | `ollama pull hf.co/mradermacher/Lumimaid-v0.2-8B-GGUF:Q4_K_M` |
| NemoMix Unleashed 12B | ~7.5 GB | 🔴 | `ollama pull hf.co/bartowski/NemoMix-Unleashed-12B-GGUF:Q4_K_M` |

Model pages: [Stheno](https://huggingface.co/bartowski/L3-8B-Stheno-v3.2-GGUF) · [Lumimaid](https://huggingface.co/mradermacher/Lumimaid-v0.2-8B-GGUF) · [NemoMix](https://huggingface.co/bartowski/NemoMix-Unleashed-12B-GGUF)

## 3. General assistant
For the **General Assistant** preset: questions, summaries, brainstorming.

| Model | Size | Tier | Command |
| :--- | :--- | :--- | :--- |
| Qwen 3 8B **(default)** | ~5.2 GB | 🟡 | `ollama pull qwen3:8b` |
| Qwen 3 4B | ~2.5 GB | 🟢 | `ollama pull qwen3:4b` |
| Gemma 3 4B | ~3.3 GB | 🟢 | `ollama pull gemma3:4b` |
| Llama 3.2 3B | ~2.0 GB | 🟢 | `ollama pull llama3.2:3b` |
| Mistral 7B | ~4.1 GB | 🟡 | `ollama pull mistral:7b` |
| Gemma 3 12B | ~8.1 GB | 🔴 | `ollama pull gemma3:12b` |
| gpt-oss 20B | ~14 GB | 🔴 | `ollama pull gpt-oss:20b` |

In-browser (WebGPU) option: **Qwen 2.5 1.5B** or **Gemma 2 2B**.

## 4. Coding and scripts
For the **Code & Scripts** preset: HTML/JS, PowerShell, Python, debugging.

| Model | Size | Tier | Command |
| :--- | :--- | :--- | :--- |
| Qwen 3 8B **(default)** | ~5.2 GB | 🟡 | `ollama pull qwen3:8b` |
| Qwen 2.5 Coder 7B | ~4.7 GB | 🟡 | `ollama pull qwen2.5-coder:7b` |
| Qwen 2.5 Coder 1.5B | ~1.0 GB | 🟢 | `ollama pull qwen2.5-coder:1.5b` |
| DeepSeek R1 8B (thinks step by step) | ~5.2 GB | 🟡 | `ollama pull deepseek-r1:8b` |
| Qwen 2.5 Coder 14B | ~9.0 GB | 🔴 | `ollama pull qwen2.5-coder:14b` |
| Qwen 3 Coder 30B | ~19 GB | 🔴 | `ollama pull qwen3-coder:30b` |

In-browser (WebGPU) option: **Qwen 2.5 Coder 1.5B**.

## 5. Creative writing and worldbuilding
For the **Creative & Lore** preset: prose, lore, dialogue.

| Model | Size | Tier | Command |
| :--- | :--- | :--- | :--- |
| Dolphin 3.0 8B, abliterated **(default)** | ~4.9 GB | 🟡 | `ollama pull huihui_ai/dolphin3-abliterated:8b` |
| Llama 3.1 8B | ~4.9 GB | 🟡 | `ollama pull llama3.1:8b` |
| Mistral Nemo 12B | ~7.1 GB | 🔴 | `ollama pull mistral-nemo:12b` |
| Gemma 3 12B | ~8.1 GB | 🔴 | `ollama pull gemma3:12b` |

## 6. Tiny and fast (old laptops)
When everything else is too slow.

| Model | Size | Tier | Command |
| :--- | :--- | :--- | :--- |
| Phi-4 Mini 3.8B | ~2.5 GB | 🟢 | `ollama pull phi4-mini:3.8b` |
| Gemma 3n E4B (made for phones and laptops) | ~7.5 GB | 🟡 | `ollama pull gemma3n:e4b` |
| SmolLM2 1.7B | ~1.8 GB | 🟢 | `ollama pull smollm2:1.7b` |
| Gemma 3 1B | ~0.8 GB | 🟢 | `ollama pull gemma3:1b` |

---

## Use a model in the app
1. Download it (the downloader, or its `ollama pull` command).
2. In the app, set **Engine** to **Local Ollama**.
3. Type the model name in the **Ollama tag** box. Each agent remembers its own.

See what you've downloaded: `ollama list`. Delete one: `ollama rm <name>`.

Licenses differ by model (Llama, Gemma, Qwen, Mistral and others). Check each model's page before using it for anything commercial.
