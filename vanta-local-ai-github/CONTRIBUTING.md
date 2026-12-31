# Contributing to Local Browser AI

Contributions, bug reports, and new memory presets are welcome!

## Guidelines

1. **Zero-Build Philosophy**: Keep `local-ai.html` and `index.html` strictly self-contained with vanilla HTML, CSS, and ES modules—do not introduce Node build steps, bundlers, or external CSS frameworks.
2. **Keep `index.html` and `local-ai.html` in Sync**: Both files should remain identical so static hosting (such as GitHub Pages) works automatically alongside direct `local-ai.html` bookmarks.
3. **Relative Paths Only**: Never hardcode `file:///` or OS-specific absolute paths (`C:\...`) inside JavaScript strings or HTML attributes. Always use relative paths like `./memories/...`.
4. **Test Both Engines**: Verify changes against both **Local Ollama** (`127.0.0.1:11434`) and **Browser WebGPU** before opening a pull request.

5. **New models:** add a line to `models.txt` (the downloaders read it) and a row to `MODELS.md`.

## Submitting Changes

1. Fork the repository and create a feature branch (`git checkout -b feature/your-feature`).
2. Commit your changes with clear, descriptive messages.
3. Open a Pull Request describing what was added or fixed.
