# MacDock — Customized Edition

<p align="center">
  <img src="docs/full.png" alt="MacDock Full Preview" width="100%">
</p>

<p align="center">
  A customized version of MacDock with a macOS-inspired dock and menu bar for Windows.
</p>

<p align="center">
  <a href="https://github.com/GodrezJr2/MacDock">Original Project</a> ·
  <a href="https://github.com/zrong-me">My GitHub</a> ·
  <a href="https://chatgpt.com/">ChatGPT</a>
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

I customized the project, its appearance, and functionality with development assistance from ChatGPT.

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

## Windows security warning

Windows Defender or SmartScreen can show a false-positive warning for an unsigned or newly released executable.
Official tagged releases are built as signed binaries through SignPath and include a SHA-256 checksum in the
GitHub release. Do not run a warning-producing copy when it cannot be verified; use the signed release or build
it locally from this source.

If a downloaded official release is still flagged, report it in Windows Security as a **false positive**:

1. Open **Windows Security → Virus & threat protection → Protection history**.
2. Select the MacDock detection and choose **Actions → Report a false positive**.
3. Submit the SHA-256 hash and the signed executable through Microsoft's submission page.

---

## Credits

| Contributor                               | Contribution                                                             |
| ----------------------------------------- | ------------------------------------------------------------------------ |
| [Zrong](https://github.com/zrong-me)      | Customization, development, testing, and project maintenance             |
| [ChatGPT](https://chatgpt.com/)           | AI development assistance, coding guidance, debugging, and documentation |
| [GodrezJr2](https://github.com/GodrezJr2) | Original MacDock project and source code                                 |

## Disclaimer

This is an unofficial customized version of the original MacDock project. It is not affiliated with or endorsed by the original developer.

All original code and third-party assets remain subject to their respective licenses. Please refer to the included `LICENSE` file.

---

<p align="center">
  Made with ❤️ by <a href="https://github.com/zrong-me">Zrong</a> and assisted by ChatGPT.
</p>
