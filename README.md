# MacDock — Customized Edition

<p align="center">
  <img src="docs/full.png" alt="MacDock Full Preview" width="100%">
</p>

<p align="center">
  A customized version of MacDock with a macOS-inspired dock and menu bar for Windows.
</p>

<p align="center">
  <a href="https://github.com/GodrezJr2/MacDock">Original Project</a> ·
  <a href="https://github.com/zrong-me">My GitHub</a>
</p>

---

## Preview

### Full Desktop
![MacDock Full Preview](docs/full.png)

### Dock — Liquid Glass
![Dock Glass](docs/dock-glass.jpg)

### Battery Widget
![Battery Widget](docs/battery.png)

### Genie Effect
![Genie Effect](docs/genie.png)

### Widgets
![Widgets](docs/widgets.jpg)

---

## About

This is my customized version of **MacDock**, originally created by [GodrezJr2](https://github.com/GodrezJr2).

I customized the project and its appearance, with help from ChatGPT for development guidance, code changes, troubleshooting, and documentation.

## Features

- macOS-inspired dock and menu bar.
- Liquid Glass-inspired appearance.
- Genie animation.
- Desktop widgets.
- Battery information.
- Windows Start Menu integration.
- File Explorer integration.
- Compact menu bar adjustments.
- Rust-based Windows application.

## Project Structure

```text
MacDock/
├── .gitea/
│   └── workflows/
│       └── mirror-release.yml
├── .github/
│   └── workflows/
│       └── release.yml
├── docs/
│   ├── battery.png
│   ├── dock-glass.jpg
│   ├── full.png
│   ├── genie.png
│   └── widgets.jpg
├── tests/
│   └── fixtures/
│       └── icon-sizes.ico
├── tools/
│   ├── mirror-release.sh
│   └── release-notes.ps1
├── .gitattributes
├── .gitignore
├── AGENTS.md
├── build.rs
├── Cargo.lock
├── Cargo.toml
├── CHANGELOG.md
├── LICENSE
└── README.md
```

## Build

### Requirements

- Windows 11 (the original project targets Windows 11).
- Rust and Cargo.
- Git.

### Compile

```powershell
cargo build --release
```

The compiled application will be located at:

```text
target/release/macdock.exe
```

## Credits

| Contributor | Contribution |
|---|---|
| [GodrezJr2](https://github.com/GodrezJr2) | Original MacDock project and source code |
| [ChatGPT](https://chatgpt.com/) | Development assistance, troubleshooting, and README help |
| [Zrong](https://github.com/zrong-me) | Customization, testing, and project maintenance |

## Disclaimer

This is an unofficial customized version of the original MacDock project. It is not affiliated with or endorsed by the original developer.

All original code and third-party assets remain subject to their respective licenses. Please refer to the included `LICENSE` file.

---

<p align="center">
  Made with ❤️ by <a href="https://github.com/zrong-me">Zrong</a>
</p>